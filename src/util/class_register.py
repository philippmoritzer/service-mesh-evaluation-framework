options_registry = {}

def register_class(cls):
    options_registry[cls.__name__.lower()] = cls 
    return cls