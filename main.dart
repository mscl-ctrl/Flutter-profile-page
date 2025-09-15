import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Profile App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Profile'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView( // In case content overflows
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Profile Picture
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.red,
                    width: 4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 45,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://lh3.googleusercontent.com/a-/ALV-UjUL6jNqKnv951Lpyw-MhWj0APwnmwmHnX8avTlLgMHVbKK00cQFEgUuynqCpwA3d51MxzVK7KtAm9J1niBbBYn0MVouOgKXBAWOS0gkXSGlwN17Wv_NpqLWPKG14-puRy18wT4Q26jtOpGJCxsi8i9qfYSUGEGrN7FZrM2TM7awUjQP7L6EeFqlR23TMbN2s3rGDViBXLCJNnsk7MGuCyKB6aAD-4cgYiAIj5QwKf8iL4O--5UM-u1v-lOOmloGyjSdu2z3AgvrUTUcJ6dAfpkVXb3wnxaokjXFuLepM-D9gzHKoveHPnNgcpc23gwAORLiJuwI8N-DZSfEMEGAWJuHguFUaemLqCINJLaJe4bFkJC9oiCX6XXdeFvcqlvpjTNtWxo-iOEG07lenS_Te-tiDi_MMLkRsBuC9XeD5YVb6K3liYI6YGVFaDN54Y4VM_f2EiW14D_JwZYIN7Z5ibVylNSpvdQX_rqtUBVAuN8lf0liVT8Q1koFQDWVIw1se-cjeuuIHv_8ElNDKlc5r4wRElpC5a5AoducOwSrhAm-GEAPSJXdFxkavxQ8mYisBtYHM5GRZvCAG2xG3aWVn8H3gH_hltGfPf-svDM_7PHMInaymNsVQFLMBQDHj1H-_ndyYfD-nTFtCgkmHZAMrSZlVmBagTbbCIRpDGkwbEly2UkO8xSPbJeNmMMM0wihPWgKFp5g21A3qi1oxxpo3D3od_T6bQeMpJ2_WSd7YlK2AaUErdcjsH3fzx8NwxIeLyGgg5PFC3G-Si_vUOXoHXlepVV-GlPvpDA8IsCuzpmkXwStW22_eW5xLLvTGHTptMpZIfW13scyPoG2fW5TlnAhlDMbFODE5D7kHpWP-6tN2_rd4TssuhKGqKnqvtpBX5ERkPQUyqmdBlBB3aqnbbLUxay9Veys3J37_dZYV5Rrb3SSel_n7ptZHMSAdgm0AfrchsFNKQEY2GJ-oXgbapUaZV01_HN9=s288-c-no', // Replace with your image URL
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // Name and Degree
              SizedBox(height: 40),
              Text(
                'Niño Angelo Go',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),

              SizedBox(height: 9),
              Text(
                'BS Information Technology \n IT - 304',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.blue,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),

              // Description
              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'About Me',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Im a Third-Year IT Student studying in Global Reciprocal Colleges and currently living in Malabon City',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                        height: 1.5,
                      ),
                      textAlign: TextAlign.left,
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
