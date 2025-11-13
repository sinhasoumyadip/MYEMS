"""
Compatibility shim for cgi module (removed in Python 3.13+)
This is a minimal implementation for basic functionality
"""
import html
import urllib.parse

def escape(s, quote=None):
    """Escape special characters for HTML"""
    if quote is None:
        quote = False
    return html.escape(str(s), quote=quote)

def parse_qs(qs, keep_blank_values=0, strict_parsing=0):
    """Parse a query string"""
    return urllib.parse.parse_qs(qs, keep_blank_values=bool(keep_blank_values), 
                                  strict_parsing=bool(strict_parsing))

def parse_qsl(qs, keep_blank_values=0, strict_parsing=0):
    """Parse a query string into a list of tuples"""
    return urllib.parse.parse_qsl(qs, keep_blank_values=bool(keep_blank_values),
                                   strict_parsing=bool(strict_parsing))

class FieldStorage:
    """Minimal FieldStorage implementation"""
    def __init__(self, fp=None, headers=None, outerboundary="", environ=None,
                 keep_blank_values=0, strict_parsing=0, limit=None, encoding='utf-8'):
        self.fp = fp
        self.headers = headers or {}
        self.list = []
        self.encoding = encoding
        
    def getvalue(self, key, default=None):
        """Get value for field"""
        for item in self.list:
            if item.name == key:
                return item.value
        return default
    
    def getfirst(self, key, default=None):
        """Get first value for field"""
        return self.getvalue(key, default)
    
    def getlist(self, key):
        """Get list of values for field"""
        values = []
        for item in self.list:
            if item.name == key:
                values.append(item.value)
        return values

class MiniFieldStorage:
    """Minimal field storage item"""
    def __init__(self, name, value):
        self.name = name
        self.value = value

# Common constants
MAXLEN = 0
MAXHEADERS = 0

