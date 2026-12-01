#include<iostream>
using namespace std;

struct stdate
{
    short day;
    short month;
    short year;
};
short readDay ()
{
    short day;
    cout<<"please enter day";
    cin>>day;
    return day;
}
short readMonth ()
{
    short month;
    cout<<"please enter month";
    cin>>month;
    return month;
}
short readYear ()
{
    short Year;
    cout<<"please enter Year";
    cin>>Year;
    return Year;
}
short readAddDay ()
{
    short AddDay;
    cout<<"please enter Add Day";
    cin>>AddDay;
    return AddDay;
}
bool IsLeabYears (short year)
{
    return (year%400==0||year%100!=0&&year%4==0);
}
short dayInManth(short month,short year)
{
    int month31day [70]={1,3,5,7,8,10,12};
    
    if(month==2&&IsLeabYears(year))
    {
        return 29;
    }
    if(month==2)
    {
        return 28;
    }
    for(int i=0;i<7;++i)
    {
       if(month==month31day[i])
       {
         return 31;
       } 
    }
    return 30;
}
int dayFromBigainYear(short day,short month,short year)
{
   int days=0;
    
   for(int i=1;i<month;++i)
   {
     days += dayInManth(month,year) ;
   }
   return days+day;
}
stdate sdate(short day,short year)
{
    stdate date;
    date.year=year;
    short month=1;
    short rimendDay=day;
    
    while(day>dayInManth(month,year))
    {
        rimendDay -= dayInManth(month,year);
        ++month;
    }
    
    date.month=month;
    date.day=rimendDay;
    
    return date;
}
stdate readFullDate()
{
    stdate date;
    
    date.day=readDay();
    date.month=readMonth();
    date.year=readYear();
    
    return date;
}
stdate date (short AddDay,stdate dates)
{
    stdate date;
    date.year=dates.year;
    short month=1;
    short rimendDay=dates.day+AddDay;
    
    while(dates.day>dayInManth(month,dates.year))
    {
        rimendDay -= dayInManth(month,dates.year);
        ++month;
    }
    
    date.month=month;
    date.day=rimendDay;
    
    return date;
    
}


int main()
{
    
    return 0;
}