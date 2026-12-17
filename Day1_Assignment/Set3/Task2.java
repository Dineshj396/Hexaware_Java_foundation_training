import java.util.Random;

public class Task2{
    static class Appt{
        String name;
        int urg,arr;
        Appt(String name,int urg,int arr){
            this.name=name;
            this.urg=urg;
            this.arr=arr;
        }
        public String toString(){return name+"(U"+urg+","+arr+")";}
    }

    static int cmp(Appt a,Appt b){
        if(a.urg!=b.urg)return a.urg-b.urg;
        return a.arr-b.arr;
    }

    static long selectionSort(Appt[] a){
        long swaps=0;
        for(int i=0;i<a.length-1;i++){
            int min=i;
            for(int j=i+1;j<a.length;j++){
                if(cmp(a[j],a[min])<0)min=j;
            }
            if(min!=i){
                Appt t=a[i];
                a[i]=a[min];
                a[min]=t;
                swaps++;
            }
        }
        return swaps;
    }

    static long qSwaps=0;

    static void quickSort(Appt[] a,int l,int h){
        if(l<h){
            int p=part(a,l,h);
            quickSort(a,l,p-1);
            quickSort(a,p+1,h);
        }
    }

    static int part(Appt[] a,int l,int h){
        int m=(l+h)/2;
        Appt tm=a[m];a[m]=a[h];a[h]=tm;qSwaps++;
        Appt piv=a[h];
        int i=l-1;
        for(int j=l;j<h;j++){
            if(cmp(a[j],piv)<=0){
                i++;
                Appt t=a[i];a[i]=a[j];a[j]=t;qSwaps++;
            }
        }
        Appt t=a[i+1];a[i+1]=a[h];a[h]=t;qSwaps++;
        return i+1;
    }

    public static void main(String[] args){
        Appt[] s={
            new Appt("Ravi",3,910),
            new Appt("Meena",1,930),
            new Appt("Arjun",1,905),
            new Appt("Divya",2,900)
        };
        selectionSort(s);
        for(int i=0;i<s.length;i++)System.out.print(s[i]+" ");
        System.out.println();

        int n=5000;
        Random r=new Random(12);
        Appt[] a1=new Appt[n];
        Appt[] a2=new Appt[n];
        for(int i=0;i<n;i++){
            int u=1+r.nextInt(3),t=800+r.nextInt(400);
            a1[i]=new Appt("P"+i,u,t);
            a2[i]=new Appt("P"+i,u,t);
        }

        long t1=System.nanoTime();
        long sSwaps=selectionSort(a1);
        long t2=System.nanoTime();

        qSwaps=0;
        long t3=System.nanoTime();
        quickSort(a2,0,n-1);
        long t4=System.nanoTime();

        System.out.println("Selection Swaps="+sSwaps+" Time="+(t2-t1)/1000000.0+"ms");
        System.out.println("Quick Swaps="+qSwaps+" Time="+(t4-t3)/1000000.0+"ms");
    }
}
