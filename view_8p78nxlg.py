from django.shortcuts import render
from django.http import HttpResponse

def sample_view(request):
    # A simple Django view that renders a template
    context = {
        'title': 'Sample Page',
        'content': 'This is a sample page rendered with Django template',
        'items': ['Item 1', 'Item 2', 'Item 3']
    }
    return render(request, 'sample_template.html', context)

# Alternative view with basic response
def hello_view(request):
    return HttpResponse('<h1>Hello from Django!</h1>')
