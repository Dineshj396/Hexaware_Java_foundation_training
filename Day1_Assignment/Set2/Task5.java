import java.util.Random;

public class Task5{
    static int dcComp=0;

    static double[] dcMinMax(double[] a,int l,int h){
        if(l==h)return new double[]{a[l],a[l]};
        if(h==l+1){
            dcComp++;
            if(a[l]<a[h])return new double[]{a[l],a[h]};
            return new double[]{a[h],a[l]};
        }
        int m=(l+h)/2;
        double[] left=dcMinMax(a,l,m);
        double[] right=dcMinMax(a,m+1,h);
        dcComp+=2;
        double min=left[0]<right[0]?left[0]:right[0];
        double max=left[1]>right[1]?left[1]:right[1];
        return new double[]{min,max};
    }

    static double[] bruteMinMax(double[] a,int[] comp){
        double min=a[0],max=a[0];
        for(int i=1;i<a.length;i++){
            comp[0]++;
            if(a[i]<min)min=a[i];
            comp[0]++;
            if(a[i]>max)max=a[i];
        }
        return new double[]{min,max};
    }

    public static void main(String[] args){
        int n=10000;
        double[] amt=new double[n];
        Random r=new Random(7);
        for(int i=0;i<n;i++)amt[i]=50+r.nextInt(50000);

        dcComp=0;
        long t1=System.nanoTime();
        double[] d=dcMinMax(amt,0,n-1);
        long t2=System.nanoTime();

        int[] bc={0};
        long t3=System.nanoTime();
        double[] b=bruteMinMax(amt,bc);
        long t4=System.nanoTime();

        System.out.println("DC Min="+d[0]+" Max="+d[1]+" Comp="+dcComp+" Time="+(t2-t1)+"ns");
        System.out.println("Brute Min="+b[0]+" Max="+b[1]+" Comp="+bc[0]+" Time="+(t4-t3)+"ns");
    }
}
