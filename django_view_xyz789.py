from django.shortcuts import render
from django.http import HttpResponse

def my_template_view(request):
    """
    A Django view function that renders a template with context
    """
    context = {
        'title': 'My Django Page',
        'description': 'This page is rendered using a Django template.',
        'features': [
            'Template rendering',
            'Context processing',
            'Dynamic content'
        ]
    }
    
    return render(request, 'my_template.html', context)

def about_view(request):
    """
    Another example view for demonstration
    """
    context = {
        'page_title': 'About Us',
        'about_content': 'Learn more about our Django application.'
    }
    
    return render(request, 'about.html', context)