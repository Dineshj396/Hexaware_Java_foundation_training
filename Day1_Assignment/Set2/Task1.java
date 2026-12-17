import java.util.Random;

public class Task1{
    static int binCount(int[] a,int t){
        int l=0,h=a.length-1,c=0;
        while(l<=h){
            int m=(l+h)/2;
            c++;
            if(a[m]==t)return c;
            else if(a[m]<t)l=m+1;
            else h=m-1;
        }
        return c;
    }

    static int linCount(int[] a,int t){
        int c=0;
        for(int i=0;i<a.length;i++){
            c++;
            if(a[i]==t)return c;
        }
        return c;
    }

    public static void main(String[] args){
        int n=100000;
        int[] ids=new int[n];
        for(int i=0;i<n;i++)ids[i]=100001+i;

        int best=ids[(0+n-1)/2];
        int worst=999999;

        System.out.println("Best -> Bin:"+binCount(ids,best)+" Lin:"+linCount(ids,best));
        System.out.println("Worst -> Bin:"+binCount(ids,worst)+" Lin:"+linCount(ids,worst));

        Random rand=new Random(10);
        long tb=0,tl=0;
        for(int i=0;i<1000;i++){
            int t=ids[rand.nextInt(n)];
            tb+=binCount(ids,t);
            tl+=linCount(ids,t);
        }
        System.out.println("Avg -> Bin:"+(tb/1000.0)+" Lin:"+(tl/1000.0));
    }
}
