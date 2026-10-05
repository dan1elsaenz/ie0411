# =============================================================================
#
# - File        : Quine_McCluskey_C37099.py
# - Autor       : Daniel Sáenz Obando (C37099)
# - Curso       : Diseño VLSI, Universidad de Costa Rica
# - Fecha       : 04-10-2026
#
# - Descripción :
#     Implementación del algoritmo de Quine-McCluskey.
#     1) Lee N, la lista de mintérminos y la lista de condiciones no importa
#        desde un archivo de texto.
#     2) Ordena y agrupa los términos por cantidad de 1s y los combina
#        hasta obtener los implicantes primos.
#     3) Imprime los implicantes primos con los mintérminos que cubre cada uno.
#     4) Selecciona los implicantes esenciales, elimina los mintérminos que
#        cubren y repite hasta cubrirlos todos.
#     5) Imprime la expresión en forma suma de productos.
#
# - Uso         :
#     python3 Quine_McCluskey_C37099.py <archivo_entrada>
#
# =============================================================================


import sys
from itertools import combinations


def leer_lista(linea):
    """Convierte 'a, b, c' en una lista de enteros."""
    return [int(i) for i in linea.replace(",", " ").split()]


def leer_entrada(ruta):
    """Lee N, mintérminos y condiciones no importa."""
    with open(ruta) as archivo:
        lineas = [l.strip() for l in archivo]

    # Lectura
    lineas += [""] * (3 - len(lineas))  # Asegurar que existen 3 líneas
    n = int(lineas[0])
    minterminos = leer_lista(lineas[1])
    no_importa = leer_lista(lineas[2])

    # Verificaciones de error
    if n < 1:
        raise ValueError("N debe ser al menos 1")
    for t in minterminos + no_importa:
        if not 0 <= t < (1 << n):
            # Fuera de rango
            raise ValueError(f"Término {t} fuera de rango para N={n}")
    if set(minterminos) & set(no_importa):
        # Intersección de conjuntos
        raise ValueError("Un término no puede ser mintérmino y no importa")

    # Eliminar duplicados para minterminos y no_importa
    return n, sorted(set(minterminos)), sorted(set(no_importa))


def combinar(a, b):
    """Combina dos implicantes si difieren en exactamente un bit."""
    # Formato (i, (x, y))
    difs = [i for i, (x, y) in enumerate(zip(a, b)) if x != y]

    # Si no difiere en exactamente un bit, no se combina
    if len(difs) != 1:
        return None

    # Combinar
    i = difs[0]
    return a[:i] + "-" + a[i + 1 :]  # Sustituir bit combinado con '-'


def implicantes_primos(n, terminos):
    """Agrupa por cantidad de 1s y combina hasta no poder más."""
    actuales = {format(t, f"0{n}b") for t in terminos}  # Binario con n dígitos
    primos = set()  # Implicantes primos (los que no se combinaron)

    # Loop para combinar
    while actuales:
        grupos = {}  # {Número de 1s : set(implicantes)}

        for imp in actuales:
            k = imp.count("1")  # Contar 1s
            if k not in grupos:
                grupos[k] = set()
            grupos[k].add(imp)  # Agregar implicante a grupo de 1s

        siguientes = set()  # Implicantes nuevos que salen de combinar
        usados = set()  # Implicantes combinados

        for k in sorted(grupos):
            for a in grupos[k]:
                for b in grupos.get(k + 1, ()):
                    # Combinar cada pareja posible
                    c = combinar(a, b)
                    if c is not None:
                        siguientes.add(c)
                        usados.update((a, b))

        primos |= actuales - usados  # Unión de los primos nuevos
        actuales = siguientes  # Actualizar para siguiente ronda

    return primos


def cubiertos(imp):
    """Conjunto de términos que cubre un implicante."""
    resultado = {0}

    for pos, c in enumerate(reversed(imp)):  # De LSB a MSB
        bits = (0, 1) if c == "-" else (int(c),)  # Si es '-' cubre ambos
        nuevos = set()
        for r in resultado:
            for b in bits:
                nuevos.add(r | (b << pos))  # Poner el bit en su posición
        resultado = nuevos

    return resultado


def literales(imp):
    """Cantidad de variables presentes en un implicante (sin '-')."""
    return sum(c != "-" for c in imp)


def combinacion_minima(restantes, disponibles, cobertura):
    """Combinación de implicantes que cubre 'restantes' con la menor cantidad
    de implicantes. Si hay empate, la menor cantidad total de literales."""

    # Implicantes que cubren al menos un mintérmino que falta
    candidatos = sorted(p for p in disponibles if cobertura[p] & restantes)

    for tamano in range(1, len(candidatos) + 1):
        # Combinaciones de 'tamano' que cubren todos los restantes
        validas = [
            combo
            for combo in combinations(candidatos, tamano)
            # Si restantes es un subconjunto de lo cubierto en la combinación
            if restantes <= set().union(*(cobertura[p] for p in combo))
        ]
        if validas:
            # Retorna el de menos literales totales
            return list(min(validas, key=lambda c: sum(literales(p) for p in c)))
    return []


def producto(imp):
    """Transforma de representación binaria a un producto."""
    return (
        "".join(
            chr(ord("A") + i) + ("" if ch == "1" else "'")
            for i, ch in enumerate(imp)
            if ch != "-"  # Si no es '-', se coloca
        )
        or "1"  # Si está vacío (todo '-')
    )


def ancho_productos(primos):
    """Ancho de la columna de productos (el producto más largo)."""
    return max(len(producto(p)) for p in primos)


def formatear_fila(etiqueta, imp, ancho, cubre):
    """Fila de tabla: etiqueta (puede ir vacía), implicante, producto y
    mintérminos que cubre."""
    return f"  {etiqueta:<9} {imp}  {producto(imp):<{ancho}}  cubre {sorted(cubre)}"


def seleccionar_cobertura(minterminos, primos, cobertura):
    """Selecciona esenciales y elimina lo cubierto hasta cubrir todos los
    mintérminos."""
    restantes = set(minterminos)
    elegidos = []
    disponibles = set(primos)
    ancho = ancho_productos(primos)  # Mismo ancho que la tabla de primos

    while restantes:
        esenciales = set()
        for m in restantes:
            duenos = [p for p in disponibles if m in cobertura[p]]
            if len(duenos) == 1:
                # Solo tiene un dueño, es esencial
                esenciales.add(duenos[0])

        if esenciales:
            # Si es esencial
            etiqueta = "esencial"
            nuevos = sorted(esenciales)
        else:
            etiqueta = "adicional"
            # Buscar la combinación mínima que cubra los restantes
            nuevos = combinacion_minima(restantes, disponibles, cobertura)

        for p in nuevos:
            print(formatear_fila(etiqueta, p, ancho, cobertura[p] & restantes))
            elegidos.append(p)
            restantes -= cobertura[p]
            disponibles.discard(p)

    return elegidos  # Combinación final


def construir_sop(elegidos):
    if not elegidos:
        return "0"

    if any(literales(p) == 0 for p in elegidos):
        # Si el implicante es ----
        return "1"

    # Formar SOP mediante la unión de los elegidos con " + "
    return " + ".join(producto(p) for p in sorted(elegidos, reverse=True))


def main():
    # Requerir archivo de entrada
    if len(sys.argv) != 2:
        sys.exit(f"Uso: python3 {sys.argv[0]} <archivo_entrada>")

    # Lectura de datos del archivo de entrada
    n, minterminos, no_importa = leer_entrada(sys.argv[1])
    print(f"N = {n}")
    print(f"Mintérminos : {minterminos}")
    print(f"No importa  : {no_importa}")

    # Asegurarse que la lista de mintérminos no esté vacía
    if not minterminos:
        print("\nF = 0")
        return

    # Obtener implicantes primos. Los no importa se tratan como mintérminos
    # al combinar, para formar implicantes más grandes
    primos = implicantes_primos(n, minterminos + no_importa)

    # Determinar cobertura de los implicantes primos. Solo se consideran los
    # mintérminos (las no importa no es obligatorio cubrirlas)
    cobertura = {p: cubiertos(p) & set(minterminos) for p in primos}

    # Imprimir los implicantes primos
    print("\nImplicantes primos:")
    ancho = ancho_productos(primos)
    for p in sorted(primos):
        print(formatear_fila("", p, ancho, cobertura[p]))

    # Seleccionar cobertura
    print("\nSelección:")
    elegidos = seleccionar_cobertura(minterminos, primos, cobertura)

    # Imprimir función simplificada en suma de productos
    print(f"\nF = {construir_sop(elegidos)}")


if __name__ == "__main__":
    main()
