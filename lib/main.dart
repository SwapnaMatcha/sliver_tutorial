import 'package:flutter/material.dart';

void main() {
  runApp(const EWalletApp());
}

class EWalletApp extends StatelessWidget {
  const EWalletApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                toolbarHeight: 100,
                backgroundColor: Colors.white,
                flexibleSpace: FlexibleSpaceBar(
                  background: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              children: [
                                Text(
                                  'Welcome Back!',
                                  style: TextStyle(
                                      fontSize: 18, color: Colors.grey[600]),
                                ),
                                SizedBox(
                                  height: 4,
                                ),
                                Text(
                                  'Priyanka Matcha',
                                  style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87),
                                )
                              ],
                            ),
                            IconButton(
                                onPressed: () {},
                                icon: Icon(
                                  Icons.notifications_outlined,
                                  color: Colors.deepPurple,
                                  size: 28,
                                ))
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverAppBar(
                backgroundColor: Colors.deepPurple,
                expandedHeight: 200,
                floating: true,
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  centerTitle: false,
                  background: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '\$5,270.00',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Current Balance',
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      )
                    ],
                  ),
                  title: Text('Wallet',
                      style: TextStyle(
                        color: Colors.white,
                      )),
                ),
              ),
              SliverAppBar(
                backgroundColor: Colors.white,
                expandedHeight: 170,
                toolbarHeight: 170,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  background: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Quick actions',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildQuickAction(icon: Icons.send, label: "Send"),
                            _buildQuickAction(
                                icon: Icons.receipt, label: "Request"),
                            _buildQuickAction(icon: Icons.add, label: "Top up"),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'Recent Transactions',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    return _buildTransactionTile(title: "Transaction $index", subtitle: "Details of transaction $index", amount: (index.isEven?'+':"-")+'\$${index+1}*20', isPositive: index.isEven);
                  },childCount: 20)),
              SliverFillRemaining(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lightbulb_outline,size: 64,color: Colors.deepPurple,),
                    SizedBox(
                      height: 16,
                    ),
                    Text('Explore new Features',style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                      color: Colors.black87
                    ),),
                    SizedBox(height: 8,),
                    Text('Stay tuned for exciting updates and improvements',style: TextStyle(fontSize: 16,color: Colors.grey[600],),textAlign: TextAlign.center,),SizedBox(height: 24,),ElevatedButton(onPressed: (){}, child:Text('Learn more',style: TextStyle(color: Colors.white),),style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: EdgeInsets.symmetric(horizontal: 24,vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)
                      )
                    ), )
                  ],
                ),
              ),
            ],
          ),
        ));
  }

  Widget _buildQuickAction({required IconData icon, required String label}) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.deepPurple.withOpacity(
            0.1,
          ),
          child: Icon(
            icon,
            color: Colors.deepPurple,
            size: 30,
          ),
        ),
        SizedBox(
          height: 8,
        ),
        Text(
          label,
          style: TextStyle(fontSize: 14),
        )
      ],
    );
  }

  Widget _buildTransactionTile(
      {required String title,
      required String subtitle,
      required String amount,
      required isPositive}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10)
        ),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.deepPurple.withOpacity(0.1),
            child: Icon(isPositive?Icons.arrow_upward:Icons.arrow_downward,color: isPositive?Colors.green:Colors.red,),
          ),
          title: Text(title,style: TextStyle(fontWeight: FontWeight.bold),),
          subtitle: Text(subtitle),
          trailing: Text(amount,style: TextStyle(fontWeight: FontWeight.bold,color: isPositive?Colors.green:Colors.red),),
        ),
      ),
    );
  }
}
