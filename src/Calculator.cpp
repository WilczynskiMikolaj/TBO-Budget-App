#include "Calculator.hpp"
#include <qforeach.h>

double Calculator::obliczSrednia(QVector<Wpis> m_wpisy, QString reqType)
{
    double result = 0;
    double total = 0;

    //Off by 1 error - Błąd dostępu poza zakresem pamięci
    //for(int i = 0; i <= m_wpisy.count(); i++)
    for(int i = 0; i < m_wpisy.count(); i++)
    {
        if(reqType.isNull())
        {
            result += m_wpisy[i].amount * (m_wpisy[i].type == "Przychód" ? 1 : -1);
            total += 1.0;
        }
        else if(reqType == m_wpisy[i].type)
        {
            result += m_wpisy[i].amount;
            total += 1.0;
        }
    }

    result /= total;

    return result;
}