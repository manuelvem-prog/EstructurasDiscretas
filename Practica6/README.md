## Diagramas


1) AB 4 Vacio (AB 3 Vacio (AB 5 Vacio Vacio))
``` mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
  A((4))---B(( ))
  A---C((3))
  C---D(( ))
  C---E((5))
  E---F(( ))
  E---G(( ))
  ```
2) AB 3 (AB 7 (AB 12 Vacio Vacio) Vacio) (AB 6 (AB 11 Vacio Vacio)(Ab 10 Vacio))
``` mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
 A((3))---B((7))
  A---C((6))
  B---D((12))
  B---E(( ))
  D---F(( ))
  D---G(( ))
  C---H((11))
  C---I((10))
  H---J(( ))
  H---K(( ))
  I---L(( ))
  I---M(( ))
```
3) AB 8 (AB 6 (AB 1 Vacio (AB 4 (AB 2 Vacio Vacio) Vacio)) (AB 7 Vacio Vacio)) (AB 15 Vacio Vacio)
``` mermaid
%%{init: {'flowchart': {'curve': 'linear'}}}%%
graph TB
  A((8))---B((6))
  A---C((15))
  B---D((1))
  B---E((7))
  D---F(( ))
  D---G((4))
  G---H((2))
  G---I(( ))
  H---J(( ))
  H---K(( ))
  E---L(( ))
  E---M(( ))
  C---N(( ))
  C---O(( ))
  ```


## Preguntas
1) De acuerdo con el ejemplo de la función foldl o foldr, ¿el árbol resultante
es un BST balanceado? si, porque la funcion foldl toma la lista hasta reducirlo, y lo hace procesando los elemtos de izquierda a derecha por un acumulador.
2) De manera conceptual, ¿cuál sería la idea para que foldr o foldl nos ayude a insertar BST balanceados? La idea es que foldl seleccione entre el subárbol izquierdo o derecho" o "seleccione el elemento central (la mediana) y segun la lista de elementos va estructurandolo de forma ordenada 
3) ¿Cuáles son las ventajas que tienen las funciones foldl sobre foldr? Mantiene un codigo mas limpio y los elemntos los procesa de derecha a izquierda
4) ¿Cuáles son las desventajas que tienen las funciones foldr sobre foldl? consume un excesivo almacenamiento
