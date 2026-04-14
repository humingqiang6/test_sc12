// F# Record Type for Book Information

type Book = {
    Title: string
    Author: string
    ISBN: string
    PublishedYear: int
    Price: decimal
}

// Example usage
let sampleBook = {
    Title = "The Pragmatic Programmer"
    Author = "Andrew Hunt and David Thomas"
    ISBN = "978-0201616224"
    PublishedYear = 1999
    Price = 49.99m
}

// Function to display book information
let printBook (book: Book) =
    printfn "Title: %s" book.Title
    printfn "Author: %s" book.Author
    printfn "ISBN: %s" book.ISBN
    printfn "Published: %d" book.PublishedYear
    printfn "Price: $%.2f" book.Price
