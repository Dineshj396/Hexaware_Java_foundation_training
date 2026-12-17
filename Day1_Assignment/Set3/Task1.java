import java.util.Random;

public class Task1{
    static int linear(int[] a,int t){
        for(int i=0;i<a.length;i++){
            if(a[i]==t)return i;
        }
        return -1;
    }

    static int binary(int[] a,int t){
        int l=0,h=a.length-1;
        while(l<=h){
            int m=(l+h)/2;
            if(a[m]==t)return m;
            else if(a[m]<t)l=m+1;
            else h=m-1;
        }
        return -1;
    }

    public static void main(String[] args){
        int n=20000;
        int[] ids=new int[n];
        for(int i=0;i<n;i++)ids[i]=1001+i;

        int[] targets=new int[1000];
        Random r=new Random(5);
        for(int i=0;i<1000;i++)targets[i]=ids[r.nextInt(n)];

        long t1=System.nanoTime();
        for(int i=0;i<1000;i++)linear(ids,targets[i]);
        long t2=System.nanoTime();

        long t3=System.nanoTime();
        for(int i=0;i<1000;i++)binary(ids,targets[i]);
        long t4=System.nanoTime();

        System.out.println("Linear 1000: "+(t2-t1)/1000000.0+"ms");
        System.out.println("Binary 1000: "+(t4-t3)/1000000.0+"ms");
        System.out.println("Binary is faster: O(log n) vs O(n)");
    }
}
