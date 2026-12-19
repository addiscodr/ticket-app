import 'package:flutter/material.dart';
import 'package:ticket_app/core/res/styles/app_styles.dart';
import 'package:ticket_app/core/utils/all_json.dart';

class HotelsGridView extends StatelessWidget {
  final Map<String, dynamic> hotel;
  const HotelsGridView({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {    

    return Container(
      padding: EdgeInsets.all(8.0),    
      height: 380,
      margin: EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: AppStyles.primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1.2,
            child: Container(              
              decoration: BoxDecoration(
                color: AppStyles.primaryColor,
                borderRadius: BorderRadius.circular(18),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("assets/images/${hotel['image']}"),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              hotel['hotel_name'],
              style: AppStyles.headLineStyle3.copyWith(
                color: AppStyles.khakiColor,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Row(
            children: [
              Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              hotel['city'],
              style: AppStyles.headLineStyle3.copyWith(color: Colors.white),
            ),
          ),
          
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Text(
              "\$${hotel['price']}/night",
              style: AppStyles.headLineStyle4.copyWith(
                color: AppStyles.khakiColor,
              ),
            ),
          ),
            ],
          )
        ],
      ),
    );
  }
}




class AllHotels extends StatelessWidget {
  const AllHotels({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.bgColor,

      appBar: AppBar(
        backgroundColor: AppStyles.bgColor,
        elevation: 0,
        title: const Text("All Hotels"),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back_ios_new),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: GridView.builder(
          itemCount: hotelList.length,

          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 16,
            childAspectRatio: 0.72,
          ),

          itemBuilder: (context, index) {
            final singleHotel = hotelList[index];

            return HotelGridView(
              hotel: singleHotel,
            );
          },
        ),
      ),
    );
  }
}

class HotelGridView extends StatelessWidget {
  final Map<String, dynamic> hotel;

  const HotelGridView({
    super.key,
    required this.hotel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),

      decoration: BoxDecoration(
        color: AppStyles.primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Hotel image
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),

              child: Image.asset(
                "assets/images/${hotel['image']}",
                width: double.infinity,
                fit: BoxFit.cover,

                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey.shade300,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.hotel,
                      size: 40,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Hotel name
          Text(
            hotel['hotel_name']?.toString() ?? 'Unknown Hotel',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.headLineStyle3.copyWith(
              color: AppStyles.khakiColor,
            ),
          ),

          const SizedBox(height: 5),

          // City
          Text(
            hotel['city']?.toString() ?? 'Unknown City',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.headLineStyle4.copyWith(
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 5),

          // Price
          Text(
            "\$${hotel['price']}/night",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.headLineStyle4.copyWith(
              color: AppStyles.khakiColor,
            ),
          ),
        ],
      ),
    );
  }
}


