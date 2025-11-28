#include "fibo.h"

fibo::fibo() {}


QString fibo::calculate(QString s) {
    int n = s.toInt();
    if (n <= 0){return 0;}
    int a = 0;
    int b = 1;
    QStringList list;
    list.append(QString::number(a));
    list.append(QString::number(b));
    n -= 2;
    while(n >= 0){
        int t = b;
        b = a + b;
        a = t;
        list.append(QString::number(b));
        --n;
    }

    return list.join(",");
}
