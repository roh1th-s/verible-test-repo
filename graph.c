#include<stdio.h>
#include<stdlib.h>
void creategraph();
void dfs(int v,int n);
void display(int);
int adj[10][10];
int visit[10];
void main(){
	int n;
	
printf("Enter the number of vertices");
scanf("%d",&n);
for (int k=1;k<=n;k++){
	visit[k]=0;
}
creategraph(n);
display(n);
printf("Enter the starting vertex\n");
int v;
scanf("%d",&v);
printf("Graph Traversal.....dfs\n");
dfs(v,n);
}
void creategraph(int n){
while(1){
	int i,j;
printf("Enter the source & Destination Vertex:");
scanf("%d%d",&i,&j);
if(i==0 && j==0) break;
else{
	adj[i][j]=1;
	//adj[j][i]=1; 
}
}
}
void display(int n){
	for (int p=1;p<=n;p++){
		
		for(int q=1;q<=n;q++){
			printf("\t%d",adj[p][q]);
			
		}
		
		printf("\n");
	}
}
void dfs(int v,int n){
	int w;
	printf("\n");
	printf("\t%d",v);
	visit[v]=1;
	for (w=1;w<=n;w++){
		if(visit[w]==0 && adj[v][w]==1)
			dfs(w,n);
	}
}
		
		
