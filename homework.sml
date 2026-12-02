fun sum n =
  if n = 0
  then 0
  else n + sum (n - 1);

sum(10);

(*basic function*)

fun square x = x * x;
fun add (x, y) = x + y;

square 5;
add (3, 4);


(*curried function*)

fun addc x y = x + y;
val add10 = addc 10;

addc 3 4;
add10 5;



(*recursion*)

fun factorial 0 = 1
  | factorial n = n * factorial (n - 1);

fun fib 0 = 0
  | fib 1 = 1
  | fib n = fib (n - 1) + fib (n - 2);

factorial 5;
fib 7;




(*high order function*)

fun mymap f [] = []
  | mymap f (h :: t) = f h :: mymap f t;

fun myfilter p [] = []
  | myfilter p (h :: t) = if p h then h :: myfilter p t else myfilter p t;

mymap square [1,2,3];
myfilter (fn x => x > 2) [1,2,3,4];