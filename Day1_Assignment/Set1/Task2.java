import java.util.Arrays;
import java.util.Random;

public class Task2{
    static void bubbleSort(double[] a){
        int n=a.length;
        for(int i=0;i<n-1;i++){
            for(int j=0;j<n-1-i;j++){
                if(a[j]<a[j+1]){
                    double t=a[j];
                    a[j]=a[j+1];
                    a[j+1]=t;
                }
            }
        }
    }

    static void mergeSort(double[] a,int l,int r){
        if(l<r){
            int m=(l+r)/2;
            mergeSort(a,l,m);
            mergeSort(a,m+1,r);
            merge(a,l,m,r);
        }
    }

    static void merge(double[] a,int l,int m,int r){
        int n1=m-l+1,n2=r-m;
        double[] L=new double[n1];
        double[] R=new double[n2];
        for(int i=0;i<n1;i++)L[i]=a[l+i];
        for(int j=0;j<n2;j++)R[j]=a[m+1+j];
        int i=0,j=0,k=l;
        while(i<n1&&j<n2){
            if(L[i]>=R[j])a[k++]=L[i++];
            else a[k++]=R[j++];
        }
        while(i<n1)a[k++]=L[i++];
        while(j<n2)a[k++]=R[j++];
    }

    static void builtInSort(double[] a){
        Arrays.sort(a);
        int l=0,r=a.length-1;
        while(l<r){
            double t=a[l];
            a[l]=a[r];
            a[r]=t;
            l++;
            r--;
        }
    }

    public static void main(String[] args){
        double[] s={250,900,120,750,500};
        System.out.println("Init: "+Arrays.toString(s));
        for(int p=0;p<3;p++){
            for(int j=0;j<s.length-1-p;j++){
                if(s[j]<s[j+1]){
                    double t=s[j];
                    s[j]=s[j+1];
                    s[j+1]=t;
                }
            }
            System.out.println("Pass "+(p+1)+": "+Arrays.toString(s));
        }

        int n=10000;
        Random rand=new Random(42);
        double[] d1=new double[n];
        for(int i=0;i<n;i++)d1[i]=100+rand.nextInt(9900);
        double[] d2=Arrays.copyOf(d1,n);
        double[] d3=Arrays.copyOf(d1,n);

        long t1=System.nanoTime();
        bubbleSort(d1);
        long t2=System.nanoTime();

        long t3=System.nanoTime();
        mergeSort(d2,0,n-1);
        long t4=System.nanoTime();

        long t5=System.nanoTime();
        builtInSort(d3);
        long t6=System.nanoTime();

        System.out.println("Bubble O(n^2): "+(t2-t1)/1000000.0+"ms");
        System.out.println("Merge O(nlogn): "+(t4-t3)/1000000.0+"ms");
        System.out.println("BuiltIn: "+(t6-t5)/1000000.0+"ms");
    }
}
