from transformers import AutoModelForCausalLM, AutoTokenizer, AutoConfig
from transformers import pipeline
import torch
import os
from pathlib import Path

def load_model(model_path):
    try:
        # Verificar si hay GPU disponible
        device = 'cuda' if torch.cuda.is_available() else 'cpu'
        print(f"Using device: {device}")
        
        # Convertir a Path para manejo de rutas más fácil
        model_path = Path(model_path)
        model_dir = model_path.parent
        
        # Verificar si el directorio del modelo existe
        if not model_path.exists():
            print(f"Error: No se encontró el archivo del modelo en {model_path}")
            return None
            
        print(f"Cargando modelo desde: {model_path}")
        
        try:
            # Primero intentamos cargar el modelo directamente usando from_pretrained
            print("Intentando cargar con from_pretrained...")
            model = AutoModelForCausalLM.from_pretrained(
                str(model_dir),
                local_files_only=True,
                torch_dtype=torch.float16 if device == 'cuda' else torch.float32,
                device_map='auto'
            )
            model.eval()
            
            # Cargar el tokenizador
            print("Cargando tokenizador...")
            tokenizer = AutoTokenizer.from_pretrained(str(model_dir))
            
        except Exception as e:
            print(f"Error al cargar con from_pretrained: {str(e)}")
            print("Intentando cargar manualmente...")
            
            # Si falla, intentamos cargar manualmente
            checkpoint = torch.load(model_path, map_location=device)
            
            # Si el checkpoint es un diccionario con 'model_state_dict'
            if isinstance(checkpoint, dict) and 'model_state_dict' in checkpoint:
                print("Cargando desde model_state_dict...")
                # Buscar config.json en el directorio del modelo
                config_path = model_dir / 'config.json'
                if config_path.exists():
                    config = AutoConfig.from_pretrained(str(model_dir))
                    model = AutoModelForCausalLM.from_config(config)
                    model.load_state_dict(checkpoint['model_state_dict'])
                    model = model.to(device)
                    model.eval()
                else:
                    print("Error: No se encontró config.json en el directorio del modelo")
                    return None
            else:
                print("Formato de checkpoint no reconocido")
                return None
                
            # Cargar tokenizador
            tokenizer = AutoTokenizer.from_pretrained(str(model_dir))
            
        return model, tokenizer
        
    except Exception as e:
        print(f"Error al cargar el modelo: {str(e)}")
        import traceback
        traceback.print_exc()
        return None, None
        
        # Crear el pipeline con configuraciones optimizadas
        pipe = pipeline(
            'text-generation',
            model=model,
            tokenizer=tokenizer,
            device=0 if device == 'cuda' else -1,
            max_new_tokens=100,
            temperature=0.7,
            top_p=0.9,
            repetition_penalty=1.1,
            pad_token_id=tokenizer.eos_token_id
        )
        
        return pipe
    except Exception as e:
        print(f"Error al cargar el modelo: {str(e)}")
        return None

def main():
    # Ruta al directorio del modelo
    model_dir = r"D:\behavior-logical-language\hml"
    model_path = os.path.join(model_dir, "local_training_state.pt")
    
    print(f"Cargando el modelo local desde: {model_path}...")
    
    model, tokenizer = load_model(model_path)
    if model is None or tokenizer is None:
        print("No se pudo cargar el modelo o el tokenizador. Saliendo...")
        return
    
    print("\n¡Modelo cargado exitosamente! Escribe 'salir' para terminar.")
    
    while True:
        try:
            user_input = input("\nTú: ")
            if user_input.lower() in ["salir", "exit", "quit"]:
                print("¡Hasta luego!")
                break
                
            if not user_input.strip():
                print("Por favor, escribe algo.")
                continue
                
            # Generar respuesta
            inputs = tokenizer(user_input, return_tensors="pt").to(device)
            outputs = model.generate(
                **inputs,
                max_new_tokens=150,
                do_sample=True,
                temperature=0.7,
                top_p=0.9,
                pad_token_id=tokenizer.eos_token_id
            )
            
            # Decodificar y mostrar la respuesta
            response = tokenizer.decode(outputs[0], skip_special_tokens=True)
            print("\nAI:", response)
            
        except KeyboardInterrupt:
            print("\n¡Hasta luego!")
            break
        except Exception as e:
            print(f"\nOcurrió un error: {str(e)}")

if __name__ == "__main__":
    main()
