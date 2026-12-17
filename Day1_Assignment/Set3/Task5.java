public class Task5{
    static class Slot{
        int start,end;
        Slot(int start,int end){
            this.start=start;
            this.end=end;
        }
    }

    static void sortByEnd(Slot[] a){
        for(int i=0;i<a.length-1;i++){
            for(int j=0;j<a.length-1-i;j++){
                if(a[j].end>a[j+1].end){Slot t=a[j];a[j]=a[j+1];a[j+1]=t;}
            }
        }
    }

    static void sortByStart(Slot[] a){
        for(int i=0;i<a.length-1;i++){
            for(int j=0;j<a.length-1-i;j++){
                if(a[j].start>a[j+1].start){Slot t=a[j];a[j]=a[j+1];a[j+1]=t;}
            }
        }
    }

    static int greedyStart(Slot[] a){
        Slot[] c=a.clone();
        sortByStart(c);
        int cnt=0,last=-1;
        for(int i=0;i<c.length;i++){
            if(c[i].start>=last){cnt++;last=c[i].end;}
        }
        return cnt;
    }

    static int maxDP(Slot[] a){
        Slot[] s=a.clone();
        sortByEnd(s);
        int n=s.length;
        int[] dp=new int[n];
        dp[0]=1;
        for(int i=1;i<n;i++){
            int take=1;
            for(int j=i-1;j>=0;j--){
                if(s[j].end<=s[i].start){take+=dp[j];break;}
            }
            dp[i]=take>dp[i-1]?take:dp[i-1];
        }
        return dp[n-1];
    }

    public static void main(String[] args){
        Slot[] slots={
            new Slot(0,180),
            new Slot(30,75),
            new Slot(75,120),
            new Slot(120,180),
            new Slot(150,240)
        };
        System.out.println("Greedy (earliest start): "+greedyStart(slots));
        System.out.println("DP (optimal): "+maxDP(slots));
    }
}
