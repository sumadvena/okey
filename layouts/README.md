# Creating a layout

1. Write layout to a file in this format:

```
q w e r t y u i o p [ ]
a s d f g h j k l ; '
z x c v b n m , . /
```

Make sure it has:
    - 12 chars in 1st row
    - 11 chars in 2nd row
    - 10 chars in 3rd row

2. Eliminate all whitespaces:

```
qwertyuiop[]asdfghjkl;'zxcvbnm,./
```

3. Name the file accordingly and pass it as a parameter when running `okey`.

