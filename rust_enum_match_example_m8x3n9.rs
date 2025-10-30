// Exemplo de uso de enum e match em Rust
use std::fs;

// Definindo um enum para representar diferentes tipos de mensagem
#[derive(Debug)]
enum Mensagem {
    Sair,
    Mover { x: i32, y: i32 },
    Escrever(String),
    AlterarCor(i32, i32, i32),
}

// Função que demonstra o uso de match com o enum
fn mostrar_tipo_mensagem(msg: Mensagem) -> String {
    match msg {
        Mensagem::Sair => String::from("Mensagem de sair"),
        Mensagem::Mover { x, y } => format!("Mensagem de mover para coordenadas ({}, {})", x, y),
        Mensagem::Escrever(texto) => format!("Mensagem de escrever: '{}'", texto),
        Mensagem::AlterarCor(r, g, b) => format!("Mensagem de alterar cor para RGB({}, {}, {})", r, g, b),
    }
}

// Outro exemplo com enum de cores
#[derive(Debug)]
enum Cor {
    Vermelho,
    Verde,
    Azul,
    Personalizado { r: u8, g: u8, b: u8 },
}

fn descricao_cor(cor: Cor) -> String {
    match cor {
        Cor::Vermelho => String::from("Vermelho"),
        Cor::Verde => String::from("Verde"),
        Cor::Azul => String::from("Azul"),
        Cor::Personalizado { r, g, b } => format!("RGB({}, {}, {})", r, g, b),
    }
}

fn main() {
    // Exemplos com o enum Mensagem
    let msg1 = Mensagem::Sair;
    let msg2 = Mensagem::Mover { x: 10, y: 20 };
    let msg3 = Mensagem::Escrever(String::from("Olá, Rust!"));
    let msg4 = Mensagem::AlterarCor(255, 128, 0);

    println!("Exemplos com enum Mensagem:");
    println!("{}", mostrar_tipo_mensagem(msg1));
    println!("{}", mostrar_tipo_mensagem(msg2));
    println!("{}", mostrar_tipo_mensagem(msg3));
    println!("{}", mostrar_tipo_mensagem(msg4));
    
    println!("\nExemplos com enum Cor:");
    println!("{}", descricao_cor(Cor::Vermelho));
    println!("{}", descricao_cor(Cor::Verde));
    println!("{}", descricao_cor(Cor::Azul));
    println!("{}", descricao_cor(Cor::Personalizado { r: 100, g: 150, b: 200 }));

    // Exemplo de uso de match com Option<T>
    let algum_numero = Some(5);
    let nenhum_numero: Option<i32> = None;

    println!("\nExemplos com Option<T>:");
    match algum_numero {
        Some(n) => println!("Tem um número: {}", n),
        None => println!("Não tem número"),
    }

    match nenhum_numero {
        Some(n) => println!("Tem um número: {}", n),
        None => println!("Não tem número"),
    }

    // Salvando conteúdo em um arquivo
    let conteudo = format!(
        "Exemplo de uso de enum e match em Rust\n\n\
         Mensagens:\n\
         - {}\n\
         - {}\n\
         - {}\n\
         - {}\n\n\
         Cores:\n\
         - {}\n\
         - {}\n\
         - {}\n\
         - {}\n\n\
         Option<T>:\n\
         - {:?}\n\
         - {:?}",
        mostrar_tipo_mensagem(Mensagem::Sair),
        mostrar_tipo_mensagem(Mensagem::Mover { x: 10, y: 20 }),
        mostrar_tipo_mensagem(Mensagem::Escrever(String::from("Olá, Rust!"))),
        mostrar_tipo_mensagem(Mensagem::AlterarCor(255, 128, 0)),
        descricao_cor(Cor::Vermelho),
        descricao_cor(Cor::Verde),
        descricao_cor(Cor::Azul),
        descricao_cor(Cor::Personalizado { r: 100, g: 150, b: 200 }),
        algum_numero,
        nenhum_numero
    );

    // Escrevendo o conteúdo em um arquivo
    match fs::write("saida_rust_enum_match.txt", conteudo) {
        Ok(()) => println!("\nConteúdo salvo no arquivo saida_rust_enum_match.txt"),
        Err(e) => eprintln!("Erro ao escrever arquivo: {}", e),
    }
}