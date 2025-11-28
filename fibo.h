#ifndef FIBO_H
#define FIBO_H

#include <QObject>
#include <vector>

class fibo : public QObject
{
    Q_OBJECT
public:
    fibo();

public slots:
    QString calculate(QString s);
};

#endif // FIBO_H
