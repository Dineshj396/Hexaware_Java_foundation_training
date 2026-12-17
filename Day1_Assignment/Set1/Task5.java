import java.util.Arrays;

public class Task5{
    static int greedy(int[] c,int amt){
        int cnt=0,rem=amt;
        for(int i=0;i<c.length;i++){
            while(rem>=c[i]){
                rem-=c[i];
                cnt++;
            }
        }
        return cnt;
    }

    static int dp(int[] c,int amt){
        int[] d=new int[amt+1];
        Arrays.fill(d,amt+1);
        d[0]=0;
        for(int a=1;a<=amt;a++){
            for(int i=0;i<c.length;i++){
                if(c[i]<=a&&d[a-c[i]]+1<d[a])d[a]=d[a-c[i]]+1;
            }
        }
        return d[amt];
    }

    public static void main(String[] args){
        int[] std={500,200,100,50,20,10,5,2,1};
        System.out.println("Greedy 786: "+greedy(std,786)+" notes");

        int[] fail={4,3,1};
        System.out.println("Coins {4,3,1} Amt 6 -> Greedy: "+greedy(fail,6));
        System.out.println("Coins {4,3,1} Amt 6 -> DP: "+dp(fail,6));
    }
}
