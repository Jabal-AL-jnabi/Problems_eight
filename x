#include <iostream>
using namespace std;

struct Stdate
{
 short day;
 short month;
 int year;

};
short readDay()
{
    short day;
    cout<<"please enter day\n";
    cin>>day;
    return day;
}
short readMonth()
{
    short month;
    cout<<"please enter month\n";
    cin>>month;
    return month;
}
short readYear()
{
    short year;
    cout<<"please enter year\n";
    cin>>year;
    return year;
}
Stdate readFullDate()
{
    Stdate date;

    date.day=readDay();
    date.month=readMonth();
    date.year=readYear();

    return date;
}
bool isleapYears (short year)
{
    return (year%400==0||year%100!=0&&year%4==0);
}
short dayInMonth(short year,short month)
{
   if(month==2)
   {
       return (isleapYears(year))?29:28;
   }
   short month31Days[7]={1,3,5,7,8,10,12};
   for(short i=0;i<7;++i)
   {
     if(month==month31Days[i]) 
     return 31;
   }
   return 30;
}
int totalDaysFromBeginningOfYear (short day , short month , short year )
{
    int total =0;
    for(short i=1 ;i<month;++i)
    {
      total +=dayInMonth(year, i ) ;
    }

    return total+day;
}
int differentDays(Stdate date1,Stdate date2)
{
    int differentDays=0;
    
    while(date1.year!=date2.year)
    {
       if(isleapYears(date1.year))
       differentDays += 366;
       else
       differentDays += 365;
       
       date1.year++;
    }
    
    differentDays -= totalDaysFromBeginningOfYear(date1.day,date1.month,date1.year);
    differentDays += totalDaysFromBeginningOfYear(date2.day,date2.month,date2.year);
    
    return differentDays;
}

int main()
{
 
 Stdate date1=readFullDate();   
 Stdate date2=readFullDate();    
    
 cout<<"different days btowine date1 and date2 is : "<<differentDays(date1,date2);  
    
    
    return 0;
}