#include "Calculator.hpp"
#include <qforeach.h>
#include <algorithm>
#include <limits>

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

double Calculator::obliczSuma(QVector<Wpis> m_wpisy, QString reqType)
{
    double result = 0;

    for(int i = 0; i < m_wpisy.count(); i++)
    {
        if(reqType == m_wpisy[i].type)
        {
            result += m_wpisy[i].amount;
        }
    }

    return result;
}


double Calculator::obliczMin(QVector<Wpis> m_wpisy, QString reqType)
{
    double result = 0;
    bool found = false;

    for(int i = 0; i < m_wpisy.count(); i++)
    {
        if(reqType == m_wpisy[i].type)
        {
            if(!found || m_wpisy[i].amount < result)
            {
                result = m_wpisy[i].amount;
                found = true;
            }
        }
    }

    if(!found)
        return std::numeric_limits<double>::quiet_NaN();

    return result;
}


double Calculator::obliczMax(QVector<Wpis> m_wpisy, QString reqType)
{
    double result = 0;
    bool found = false;

    for(int i = 0; i < m_wpisy.count(); i++)
    {
        if(reqType == m_wpisy[i].type)
        {
            if(!found || m_wpisy[i].amount > result)
            {
                result = m_wpisy[i].amount;
                found = true;
            }
        }
    }

    if(!found)
        return std::numeric_limits<double>::quiet_NaN();

    return result;
}

double Calculator::obliczMediana(QVector<Wpis> m_wpisy, QString reqType)
{
    QVector<double> values;

    for(int i = 0; i < m_wpisy.count(); i++)
    {
        if(reqType == m_wpisy[i].type)
        {
            values.append(m_wpisy[i].amount);
        }
    }

    if(values.isEmpty())
        return std::numeric_limits<double>::quiet_NaN();

    std::sort(values.begin(), values.end());

    int middle = values.count() / 2;

    if(values.count() % 2 == 0)
    {
        return values[middle - 1] / 2.0 + values[middle] / 2.0;
    }

    return values[middle];
}

double Calculator::obliczBilans(QVector<Wpis> m_wpisy)
{
    double przychody = obliczSuma(m_wpisy, "Przychód");
    double wydatki = obliczSuma(m_wpisy, "Wydatek");

    return przychody - wydatki;
}

double Calculator::obliczProcentOszczednosci(QVector<Wpis> m_wpisy)
{
    double przychody = obliczSuma(m_wpisy, "Przychód");
    double wydatki = obliczSuma(m_wpisy, "Wydatek");

    if(przychody == 0)
        return std::numeric_limits<double>::quiet_NaN();

    return ((przychody - wydatki) / przychody) * 100.0;
}