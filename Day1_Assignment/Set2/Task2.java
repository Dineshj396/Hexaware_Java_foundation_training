public class Task2{
    static class Txn{
        String id,date,type;
        double amt;
        Txn(String id,String date,String type,double amt){
            this.id=id;
            this.date=date;
            this.type=type;
            this.amt=amt;
        }
        public String toString(){return id+" "+date+" "+type+" "+amt;}
    }

    static void insertionSort(Txn[] a){
        for(int i=1;i<a.length;i++){
            Txn k=a[i];
            int j=i-1;
            while(j>=0&&a[j].date.compareTo(k.date)>0){
                a[j+1]=a[j];
                j--;
            }
            a[j+1]=k;
        }
    }

    static void mergeSort(Txn[] a,int l,int r){
        if(l<r){
            int m=(l+r)/2;
            mergeSort(a,l,m);
            mergeSort(a,m+1,r);
            merge(a,l,m,r);
        }
    }

    static void merge(Txn[] a,int l,int m,int r){
        int n1=m-l+1,n2=r-m;
        Txn[] L=new Txn[n1];
        Txn[] R=new Txn[n2];
        for(int i=0;i<n1;i++)L[i]=a[l+i];
        for(int j=0;j<n2;j++)R[j]=a[m+1+j];
        int i=0,j=0,k=l;
        while(i<n1&&j<n2){
            if(L[i].date.compareTo(R[j].date)<=0)a[k++]=L[i++];
            else a[k++]=R[j++];
        }
        while(i<n1)a[k++]=L[i++];
        while(j<n2)a[k++]=R[j++];
    }

    public static void main(String[] args){
        Txn[] a1={
            new Txn("T3","2026-10-14 14:20","Shop",-150),
            new Txn("T1","2026-10-14 09:00","Salary",5000),
            new Txn("T2","2026-10-14 09:00","Rent",-3000),
            new Txn("T4","2026-10-14 08:15","ATM",1000)
        };
        Txn[] a2=a1.clone();

        insertionSort(a1);
        System.out.println("Insertion Sort:");
        for(int i=0;i<a1.length;i++)System.out.println(a1[i]);

        mergeSort(a2,0,a2.length-1);
        System.out.println("Merge Sort:");
        for(int i=0;i<a2.length;i++)System.out.println(a2[i]);

        System.out.println("Stable: T1 stays before T2 at 09:00");
    }
}
