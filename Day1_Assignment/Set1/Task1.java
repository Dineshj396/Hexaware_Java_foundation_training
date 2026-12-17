import java.io.File;
import java.util.Scanner;

public class Task1{
    static int linearSearch(int[] ids,int n,int target){
        for(int i=0;i<n;i++){
            if(ids[i]==target)return i;
        }
        return -1;
    }

    static int binarySearch(int[] ids,int n,int target){
        int low=0,high=n-1;
        while(low<=high){
            int mid=(low+high)/2;
            if(ids[mid]==target)return mid;
            else if(ids[mid]<target)low=mid+1;
            else high=mid-1;
        }
        return -1;
    }

    public static void main(String[] args)throws Exception{
        int[] orderIds=new int[100];
        String[] custIds=new String[100];
        double[] amounts=new double[100];
        String[] times=new String[100];
        int count=0;

        Scanner sc=new Scanner(new File("orders.csv"));
        if(sc.hasNextLine())sc.nextLine();
        while(sc.hasNextLine()){
            String line=sc.nextLine();
            if(line.trim().isEmpty())continue;
            String[] p=line.split(",");
            orderIds[count]=Integer.parseInt(p[0]);
            custIds[count]=p[1];
            amounts[count]=Double.parseDouble(p[2]);
            times[count]=p[3];
            count++;
        }
        sc.close();

        System.out.println("Loaded: "+count);
        int idx1=linearSearch(orderIds,count,1007);
        int idx2=binarySearch(orderIds,count,1007);
        System.out.println("CSV Linear idx: "+idx1+" Amt: "+amounts[idx1]);
        System.out.println("CSV Binary idx: "+idx2+" Amt: "+amounts[idx2]);

        int size=50000;
        int[] bigIds=new int[size];
        for(int i=0;i<size;i++)bigIds[i]=1001+i;

        long t1=System.nanoTime();
        int r1=linearSearch(bigIds,size,50500);
        long t2=System.nanoTime();

        long t3=System.nanoTime();
        int r2=binarySearch(bigIds,size,50500);
        long t4=System.nanoTime();

        System.out.println("50k Linear idx="+r1+" time="+(t2-t1)+"ns");
        System.out.println("50k Binary idx="+r2+" time="+(t4-t3)+"ns");
        System.out.println("Diff: Linear O(n), Binary O(log n)");
    }
}
