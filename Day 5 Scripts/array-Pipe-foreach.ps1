function List-Numbers(){
    param([int]$num)
    return $num
}

cls

$arr2 = @(1..10)

$arr2 | foreach{
    List-Numbers -num $_
}