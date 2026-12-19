package HotelCommon
{
   import FGKit.Utils;
   import flash.utils.Dictionary;
   
   public class FeedbackTexts
   {
      
      private static var m_texts:Dictionary;
      
      public function FeedbackTexts()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
      
      public static function GetText(param1:int, param2:Number) : String
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         if(m_texts == null)
         {
            while(true)
            {
               loop1:
               while(true)
               {
                  loop9:
                  while(true)
                  {
                     loop10:
                     while(true)
                     {
                        loop16:
                        while(true)
                        {
                           loop17:
                           while(true)
                           {
                              loop18:
                              while(true)
                              {
                                 loop19:
                                 while(true)
                                 {
                                    loop20:
                                    while(true)
                                    {
                                       loop26:
                                       while(true)
                                       {
                                          loop27:
                                          while(true)
                                          {
                                             loop28:
                                             while(true)
                                             {
                                                while(true)
                                                {
                                                   loop36:
                                                   while(true)
                                                   {
                                                      loop37:
                                                      while(true)
                                                      {
                                                         loop38:
                                                         while(true)
                                                         {
                                                            loop39:
                                                            while(true)
                                                            {
                                                               loop40:
                                                               while(true)
                                                               {
                                                                  loop41:
                                                                  while(true)
                                                                  {
                                                                     loop42:
                                                                     while(true)
                                                                     {
                                                                        if(_loc6_ || Boolean(param1))
                                                                        {
                                                                           m_texts = new Dictionary();
                                                                           loop43:
                                                                           while(true)
                                                                           {
                                                                              loop44:
                                                                              while(true)
                                                                              {
                                                                                 while(true)
                                                                                 {
                                                                                    if(!(_loc5_ && Boolean(param1)))
                                                                                    {
                                                                                       m_texts["waitReception_0"] = ["Reception works fine, quick check in!","Good speed of service!","Awesome hotel!!!"];
                                                                                       if(!(_loc6_ || Boolean(param2)))
                                                                                       {
                                                                                          break loop27;
                                                                                       }
                                                                                       m_texts["waitReception_25"] = ["I had to wait at the <font color=\'#FF0000\'>reception</font> for a while."];
                                                                                       if(_loc5_)
                                                                                       {
                                                                                          break loop26;
                                                                                       }
                                                                                       m_texts["waitReception_50"] = ["Friendly <font color=\'#FF0000\'>reception</font> but not very fast."];
                                                                                       m_texts["waitReception_75"] = ["I didn\'t like to wait for check in at the <font color=\'#FF0000\'>reception.</font>"];
                                                                                       m_texts["waitReception_100"] = ["Large queue at the <font color=\'#FF0000\'>reception!</font>"];
                                                                                       m_texts["waitReception_125"] = ["Too slow check in at the <font color=\'#FF0000\'>reception!</font>"];
                                                                                       m_texts["waitReception_150"] = ["Very slow <font color=\'#FF0000\'>reception</font> made me insane."];
                                                                                       if(_loc6_)
                                                                                       {
                                                                                          m_texts["waitReception_175"] = ["Terrible queue at the <font color=\'#FF0000\'>reception!!!</font>"];
                                                                                          m_texts["missingReception_0"] = ["Service is excellent!","Here is very helpful staff!","I\'ll stay here again!"];
                                                                                          if(_loc5_)
                                                                                          {
                                                                                             break loop20;
                                                                                          }
                                                                                          m_texts["missingReception_25"] = ["It would be nice to have a <font color=\'#FF0000\'>reception</font> in the hotel."];
                                                                                          m_texts["missingReception_50"] = ["No <font color=\'#FF0000\'>reception.</font> Great hotel otherwise."];
                                                                                          m_texts["missingReception_75"] = ["How about <font color=\'#FF0000\'>reception?</font> I would like check out."];
                                                                                          m_texts["missingReception_100"] = ["Hotel should have <font color=\'#FF0000\'>reception!</font>"];
                                                                                          if(!(_loc6_ || Boolean(FeedbackTexts)))
                                                                                          {
                                                                                             break loop19;
                                                                                          }
                                                                                          m_texts["missingReception_125"] = ["I was surprised to miss a <font color=\'#FF0000\'>reception</font> in the hotel!!"];
                                                                                          m_texts["missingReception_150"] = ["I won\'t stay again in the hotel without a <font color=\'#FF0000\'>reception!!</font>"];
                                                                                          m_texts["missingReception_175"] = ["Very very bad service. No <font color=\'#FF0000\'>reception</font> in the hotel!!!"];
                                                                                          if(_loc5_ && Boolean(FeedbackTexts))
                                                                                          {
                                                                                             break loop18;
                                                                                          }
                                                                                       }
                                                                                       m_texts["waitLaundry_0"] = ["Service is excellent!","Excellent hotel, comfortable rooms!","Thanks for everything. Great hotel!","Awesome stay!"];
                                                                                       m_texts["waitLaundry_25"] = ["<font color=\'#FF0000\'>Laundry</font> is good, but machines are always busy."];
                                                                                       m_texts["waitLaundry_50"] = ["Good <font color=\'#FF0000\'>laundry</font> but there is a queue."];
                                                                                       if(_loc5_)
                                                                                       {
                                                                                          break loop17;
                                                                                       }
                                                                                       m_texts["waitLaundry_75"] = ["Queue at the <font color=\'#FF0000\'>laundry</font> is disappointing."];
                                                                                       m_texts["waitLaundry_100"] = ["Large queue at the <font color=\'#FF0000\'>laundry!</font>"];
                                                                                       m_texts["waitLaundry_125"] = ["Very large queue at <font color=\'#FF0000\'>laundry!!</font>"];
                                                                                       m_texts["waitLaundry_150"] = ["It\'s so boring to stand in the waiting line to the <font color=\'#FF0000\'>laundry!!</font>"];
                                                                                       if(!(_loc6_ || Boolean(param2)))
                                                                                       {
                                                                                          break loop16;
                                                                                       }
                                                                                       m_texts["waitLaundry_175"] = ["Crazy queue at the <font color=\'#FF0000\'>laundry</font> drives me nuts."];
                                                                                       m_texts["missingLaundry_0"] = ["Service is excellent!","Here is very helpful staff!","I\'ll stay here again!"];
                                                                                       m_texts["missingLaundry_25"] = ["It would be nice to have a <font color=\'#FF0000\'>laundry</font> in the hotel."];
                                                                                       m_texts["missingLaundry_50"] = ["No <font color=\'#FF0000\'>laundry.</font> Great hotel otherwise."];
                                                                                       m_texts["missingLaundry_75"] = ["How about building a <font color=\'#FF0000\'>laundry?</font>"];
                                                                                       if(_loc5_)
                                                                                       {
                                                                                          break loop10;
                                                                                       }
                                                                                       m_texts["missingLaundry_100"] = ["Hotel should have <font color=\'#FF0000\'>laundry!</font>"];
                                                                                       m_texts["missingLaundry_125"] = ["I was surprised to miss a <font color=\'#FF0000\'>laundry</font> in the hotel!!"];
                                                                                       if(_loc5_)
                                                                                       {
                                                                                          break;
                                                                                       }
                                                                                       m_texts["missingLaundry_150"] = ["I won\'t stay again in the hotel without a <font color=\'#FF0000\'>laundry!!</font>"];
                                                                                       m_texts["missingLaundry_175"] = ["Very bad service. No <font color=\'#FF0000\'>laundry</font> in the hotel!!!"];
                                                                                       m_texts["missingCafe_0"] = ["Good speed of service!","Perfect value for money!"];
                                                                                       m_texts["missingCafe_25"] = ["Very bright and clean rooms but there is no <font color=\'#FF0000\'>cafe.</font>"];
                                                                                       if(_loc6_ || Boolean(param1))
                                                                                       {
                                                                                          m_texts["missingCafe_50"] = ["I would prefer to find a <font color=\'#FF0000\'>cafe</font> in the hotel."];
                                                                                          m_texts["missingCafe_75"] = ["Nice staff and rooms. Hotel would be better with <font color=\'#FF0000\'>cafe.</font>"];
                                                                                          if(!_loc6_)
                                                                                          {
                                                                                             break loop44;
                                                                                          }
                                                                                          m_texts["missingCafe_100"] = ["I\'d rather stay in the hotel with <font color=\'#FF0000\'>cafe!</font>"];
                                                                                          m_texts["missingCafe_125"] = ["I\'m very hungry! Нotel should have a <font color=\'#FF0000\'>cafe!!</font>"];
                                                                                          if(_loc5_ && Boolean(param2))
                                                                                          {
                                                                                             break loop38;
                                                                                          }
                                                                                          m_texts["missingCafe_150"] = ["Why there is no <font color=\'#FF0000\'>cafe?</font> Нotel must have a <font color=\'#FF0000\'>cafe!!</font>"];
                                                                                          if(!_loc6_)
                                                                                          {
                                                                                             break loop37;
                                                                                          }
                                                                                          m_texts["missingCafe_175"] = ["It\'s crazy not to have a <font color=\'#FF0000\'>cafe</font> in the hotel!!!"];
                                                                                          m_texts["waitCafe_0"] = ["Amazing cafe!","Nice place, good management!"];
                                                                                          m_texts["waitCafe_25"] = ["Lovely place but <font color=\'#FF0000\'>cafe</font> is quite crowded."];
                                                                                          m_texts["waitCafe_50"] = ["Good <font color=\'#FF0000\'>cafe</font> but waiting for a free table is disappointing."];
                                                                                          m_texts["waitCafe_75"] = ["Tasty food in the <font color=\'#FF0000\'>cafe</font>. But there is queue."];
                                                                                          while(true)
                                                                                          {
                                                                                             if(!(_loc5_ && Boolean(param1)))
                                                                                             {
                                                                                                m_texts["waitCafe_100"] = ["Large queue in the <font color=\'#FF0000\'>cafe!</font>"];
                                                                                                m_texts["waitCafe_125"] = ["Very slow service in the <font color=\'#FF0000\'>cafe!!</font>"];
                                                                                                m_texts["waitCafe_150"] = ["It\'s so boring to wait in the <font color=\'#FF0000\'>cafe!!</font>"];
                                                                                                if(_loc5_)
                                                                                                {
                                                                                                   break loop36;
                                                                                                }
                                                                                                m_texts["waitCafe_175"] = ["<font color=\'#FF0000\'>Cafe</font> is extremely crowded!!!"];
                                                                                                if(_loc6_ || Boolean(_loc3_))
                                                                                                {
                                                                                                   m_texts["missingInternet_0"] = ["Exceptional accomodation!","Best in its class!"];
                                                                                                   m_texts["missingInternet_25"] = ["It would be cool to have <font color=\'#FF0000\'>internet</font> in hotel."];
                                                                                                   if(_loc5_ && Boolean(FeedbackTexts))
                                                                                                   {
                                                                                                      break loop28;
                                                                                                   }
                                                                                                   m_texts["missingInternet_50"] = ["Comfortable hotel but there is no <font color=\'#FF0000\'>internet</font> access."];
                                                                                                   if(_loc5_ && Boolean(FeedbackTexts))
                                                                                                   {
                                                                                                      break loop43;
                                                                                                   }
                                                                                                   m_texts["missingInternet_75"] = ["Liked my stay, but I was missing the <font color=\'#FF0000\'>internet.</font>"];
                                                                                                   if(!(_loc5_ && Boolean(param2)))
                                                                                                   {
                                                                                                      m_texts["missingInternet_100"] = ["I couldn\'t imagine a modern hotel without an <font color=\'#FF0000\'>internet!</font>"];
                                                                                                      m_texts["missingInternet_125"] = ["I could not check my email. The hotel does not have an <font color=\'#FF0000\'>internet</font>"];
                                                                                                      if(!(_loc6_ || Boolean(param2)))
                                                                                                      {
                                                                                                         break loop42;
                                                                                                      }
                                                                                                      m_texts["missingInternet_150"] = ["Why no <font color=\'#FF0000\'>internet</font> access??"];
                                                                                                      m_texts["missingInternet_175"] = ["<font color=\'#FF0000\'>Internet</font> access is a must for any hotel!!!"];
                                                                                                      if(_loc5_)
                                                                                                      {
                                                                                                         break loop41;
                                                                                                      }
                                                                                                      m_texts["waitInternet_0"] = ["Infrastructure of the hotel is very good!","Beautiful hotel! Great staff!"];
                                                                                                      if(!_loc6_)
                                                                                                      {
                                                                                                         break loop40;
                                                                                                      }
                                                                                                      m_texts["waitInternet_25"] = ["Great hotel, but <font color=\'#FF0000\'>Internet</font> room is too small and crowded."];
                                                                                                      m_texts["waitInternet_50"] = ["Good <font color=\'#FF0000\'>internet</font> room with modern computers, but there is queue."];
                                                                                                      if(!_loc5_)
                                                                                                      {
                                                                                                         addr041c:
                                                                                                         m_texts["waitInternet_75"] = ["Comfortable <font color=\'#FF0000\'>internet</font> room but there is a queue."];
                                                                                                         addr0428:
                                                                                                         m_texts["waitInternet_100"] = ["Large queue in the <font color=\'#FF0000\'>internet</font> room!"];
                                                                                                         m_texts["waitInternet_125"] = ["Very long waiting line in the <font color=\'#FF0000\'>internet</font> room"];
                                                                                                         m_texts["waitInternet_150"] = ["It\'s so irritating to wait for a free computer in the <font color=\'#FF0000\'>internet</font> room!!"];
                                                                                                         if(_loc6_)
                                                                                                         {
                                                                                                            m_texts["waitInternet_175"] = ["Very crowded <font color=\'#FF0000\'>internet</font> room!!!"];
                                                                                                            break loop44;
                                                                                                         }
                                                                                                         break loop39;
                                                                                                      }
                                                                                                      §§goto(addr0c38);
                                                                                                   }
                                                                                                   else
                                                                                                   {
                                                                                                      §§goto(addr08cd);
                                                                                                   }
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   §§goto(addr06fc);
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr074e);
                                                                                          }
                                                                                          §§goto(addr08df);
                                                                                       }
                                                                                       §§goto(addr041c);
                                                                                    }
                                                                                    §§goto(addr0428);
                                                                                 }
                                                                                 §§goto(addr04a3);
                                                                              }
                                                                              m_texts["missingGym_0"] = ["High quality hotel!","Comfortable, clean, friendly hotel!"];
                                                                              if(!_loc5_)
                                                                              {
                                                                                 m_texts["missingGym_25"] = ["I suggest having a <font color=\'#FF0000\'>gym.</font>"];
                                                                                 m_texts["missingGym_50"] = ["Fine place but there is no <font color=\'#FF0000\'>gym.</font>"];
                                                                                 m_texts["missingGym_75"] = ["I have to go to the <font color=\'#FF0000\'>gym</font> across the road."];
                                                                                 break;
                                                                              }
                                                                              §§goto(addr0d13);
                                                                           }
                                                                           m_texts["missingGym_100"] = ["High quality hotel should have a <font color=\'#FF0000\'>gym!</font>"];
                                                                           addr04a3:
                                                                           m_texts["missingGym_125"] = ["I would not recommend hotel without a <font color=\'#FF0000\'>gym</font> to my friends!!"];
                                                                           m_texts["missingGym_150"] = ["The hotel must have a <font color=\'#FF0000\'>gym!!</font>"];
                                                                           if(!_loc6_)
                                                                           {
                                                                              break loop9;
                                                                           }
                                                                           m_texts["missingGym_175"] = ["Hotel without a <font color=\'#FF0000\'>gym</font> is just a guest house!!!"];
                                                                           if(!(_loc6_ || Boolean(param1)))
                                                                           {
                                                                              break loop1;
                                                                           }
                                                                           m_texts["waitGym_0"] = ["Nice charming hotel!","Perfect hotel with outstanding staff!"];
                                                                           m_texts["waitGym_25"] = ["Outstanding <font color=\'#FF0000\'>Gym</font>, but very crowded."];
                                                                           if(!(_loc6_ || Boolean(param2)))
                                                                           {
                                                                              continue loop5;
                                                                           }
                                                                        }
                                                                        m_texts["waitGym_50"] = ["Quality <font color=\'#FF0000\'>gym</font> but there is a small queue."];
                                                                        if(!(_loc5_ && Boolean(FeedbackTexts)))
                                                                        {
                                                                           m_texts["waitGym_75"] = ["I recommend to pay attention to the queue at the <font color=\'#FF0000\'>gym.</font>"];
                                                                           m_texts["waitGym_100"] = ["Large queue at the <font color=\'#FF0000\'>gym!</font>"];
                                                                           m_texts["waitGym_125"] = ["Too crowded <font color=\'#FF0000\'>gym!!</font>"];
                                                                           m_texts["waitGym_150"] = ["It\'s horrible, I can not improve your health. Extremely large queue at <font color=\'#FF0000\'>gym!!</font>"];
                                                                           break;
                                                                        }
                                                                        §§goto(addr0d42);
                                                                     }
                                                                     m_texts["waitGym_175"] = ["I could not access the <font color=\'#FF0000\'>gym!!!</font>. The queue is too large"];
                                                                     if(!(_loc5_ && Boolean(param2)))
                                                                     {
                                                                        m_texts["missingBeauty_0"] = ["Relaxing place!","Good place to stay!"];
                                                                        m_texts["missingBeauty_25"] = ["It would be cool to have <font color=\'#FF0000\'>beauty shop</font> in the hotel."];
                                                                        break loop36;
                                                                     }
                                                                     break loop22;
                                                                  }
                                                                  §§goto(addr0b36);
                                                               }
                                                               §§goto(addr0b72);
                                                            }
                                                            §§goto(addr0dd7);
                                                         }
                                                         §§goto(addr0595);
                                                      }
                                                      §§goto(addr0c90);
                                                   }
                                                   m_texts["missingBeauty_50"] = ["Relaxing hotel but there is no <font color=\'#FF0000\'>beauty shop.</font>"];
                                                   if(!_loc6_)
                                                   {
                                                      break loop30;
                                                   }
                                                   addr0595:
                                                   m_texts["missingBeauty_75"] = ["I suggest building a <font color=\'#FF0000\'>beauty shop?</font>"];
                                                   m_texts["missingBeauty_100"] = ["To my mind hotel needs of <font color=\'#FF0000\'>beauty shop!</font>"];
                                                   m_texts["missingBeauty_125"] = ["People need of <font color=\'#FF0000\'>beauty shop!!</font>"];
                                                   m_texts["missingBeauty_150"] = ["Why no <font color=\'#FF0000\'>beauty shop?</font> Нotel must have a <font color=\'#FF0000\'>beauty shop!!</font>"];
                                                   m_texts["missingBeauty_175"] = ["Good hotel must have a <font color=\'#FF0000\'>beauty shop!!!</font>"];
                                                   if(_loc6_)
                                                   {
                                                      break loop27;
                                                   }
                                                   §§goto(addr0c84);
                                                }
                                                §§goto(addr0d66);
                                             }
                                             §§goto(addr0f85);
                                          }
                                          m_texts["waitBeauty_0"] = ["Best service I found!","A really great hotel!"];
                                          m_texts["waitBeauty_25"] = ["<font color=\'#FF0000\'>Beauty shop</font> is good, but I had to wait a bit."];
                                          m_texts["waitBeauty_50"] = ["Perfect <font color=\'#FF0000\'>beauty shop</font> but there is small queue."];
                                          m_texts["waitBeauty_75"] = ["I recommend to pay attention to the queue in the <font color=\'#FF0000\'>beauty shop.</font>"];
                                          m_texts["waitBeauty_100"] = ["Large queue in the <font color=\'#FF0000\'>beauty shop!</font>"];
                                          if(_loc5_ && Boolean(param2))
                                          {
                                             break loop21;
                                          }
                                          m_texts["waitBeauty_125"] = ["I was tired to stand in waiting line to the <font color=\'#FF0000\'>beauty shop!!</font>"];
                                          m_texts["waitBeauty_150"] = ["I can not accept so long queue in the <font color=\'#FF0000\'>beauty shop!!</font>"];
                                          if(!_loc6_)
                                          {
                                             break loop13;
                                          }
                                          m_texts["waitBeauty_175"] = ["The queue in the <font color=\'#FF0000\'>beauty shop</font> is extremely long!!!"];
                                          if(!_loc6_)
                                          {
                                             break loop23;
                                          }
                                          m_texts["missingArcade_0"] = ["Wonderful hotel!","Good value, very friendly staff!"];
                                          m_texts["missingArcade_25"] = ["This great place would be even beter if it had an <font color=\'#FF0000\'>arcade.</font>"];
                                          loop29:
                                          while(true)
                                          {
                                             loop30:
                                             while(true)
                                             {
                                                loop31:
                                                while(true)
                                                {
                                                   loop32:
                                                   while(true)
                                                   {
                                                      loop33:
                                                      while(true)
                                                      {
                                                         if(!(_loc5_ && Boolean(FeedbackTexts)))
                                                         {
                                                            m_texts["missingArcade_50"] = ["<font color=\'#FF0000\'>Arcade</font> is a beneficial service for hotel."];
                                                            while(true)
                                                            {
                                                               if(!_loc5_)
                                                               {
                                                                  m_texts["missingArcade_75"] = ["How about building an <font color=\'#FF0000\'>arcade?</font>"];
                                                                  m_texts["missingArcade_100"] = ["Guests want to relax. Build an <font color=\'#FF0000\'>arcade!</font>"];
                                                                  if(!(_loc6_ || Boolean(param2)))
                                                                  {
                                                                     break loop26;
                                                                  }
                                                                  m_texts["missingArcade_125"] = ["No <font color=\'#FF0000\'>arcade</font> - no fun!!"];
                                                                  m_texts["missingArcade_150"] = ["Absolutely boring hotel. There is no <font color=\'#FF0000\'>arcade!!</font>"];
                                                                  if(_loc5_)
                                                                  {
                                                                     break loop2;
                                                                  }
                                                                  m_texts["missingArcade_175"] = ["Hotel lacks an <font color=\'#FF0000\'>arcade!!!</font>"];
                                                                  m_texts["waitArcade_0"] = ["Hotel is very fun and relaxing place!","Outstanding Service, outstanding Style!"];
                                                                  if(_loc5_ && Boolean(_loc3_))
                                                                  {
                                                                     break loop33;
                                                                  }
                                                                  m_texts["waitArcade_25"] = ["<font color=\'#FF0000\'>Arcade</font> is technically blameless. A queue is a bit disturbing tough."];
                                                                  m_texts["waitArcade_50"] = ["I had a great time in the <font color=\'#FF0000\'>arcade</font>. But it\'s too crowded."];
                                                                  if(!(_loc6_ || Boolean(param1)))
                                                                  {
                                                                     break loop32;
                                                                  }
                                                                  m_texts["waitArcade_75"] = ["It\'s cool to find an <font color=\'#FF0000\'>arcade</font> in the arcade. But the queue humped me."];
                                                                  if(_loc5_ && Boolean(FeedbackTexts))
                                                                  {
                                                                     break loop31;
                                                                  }
                                                                  m_texts["waitArcade_100"] = ["Managers of hotel should pay attention to long queue in <font color=\'#FF0000\'>arcade!</font>"];
                                                                  if(!_loc6_)
                                                                  {
                                                                     break loop30;
                                                                  }
                                                                  m_texts["waitArcade_125"] = ["I was bored to tears waiting for the <font color=\'#FF0000\'>arcade!!</font>"];
                                                                  m_texts["waitArcade_150"] = ["Too long queue in the <font color=\'#FF0000\'>arcade!!</font>"];
                                                                  m_texts["waitArcade_175"] = ["The queue in <font color=\'#FF0000\'>arcade</font> is unacceptable!!!"];
                                                                  m_texts["missingRoofResto_0"] = ["I love this hotel!","Pretty fine hotel!"];
                                                                  m_texts["missingRoofResto_25"] = ["It would be good to have a lunch in the <font color=\'#FF0000\'>open air cafe.</font>"];
                                                                  m_texts["missingRoofResto_50"] = ["Relaxing hotel but there is no <font color=\'#FF0000\'>open air cafe.</font>"];
                                                                  if(_loc5_ && Boolean(FeedbackTexts))
                                                                  {
                                                                     break loop29;
                                                                  }
                                                                  m_texts["missingRoofResto_75"] = ["Keep closer to nature! Build an <font color=\'#FF0000\'>open air cafe?</font>"];
                                                                  if(!_loc6_)
                                                                  {
                                                                     break;
                                                                  }
                                                               }
                                                               m_texts["missingRoofResto_100"] = ["All nearby hotels offer <font color=\'#FF0000\'>open air cafe!</font>"];
                                                               if(!(_loc5_ && Boolean(_loc3_)))
                                                               {
                                                                  m_texts["missingRoofResto_125"] = ["It\'s a disadvantage for hotel, that there is no <font color=\'#FF0000\'>open air cafe!!</font>"];
                                                                  m_texts["missingRoofResto_150"] = ["Guests want to eat in the <font color=\'#FF0000\'>open air cafe!!</font>"];
                                                                  m_texts["missingRoofResto_175"] = ["Good hotel must have an <font color=\'#FF0000\'>open air cafe!!!</font>"];
                                                                  break;
                                                               }
                                                            }
                                                            m_texts["waitRoofResto_0"] = ["Awesome hotel!","Cool entertainment!"];
                                                            m_texts["waitRoofResto_25"] = ["Beautiful design of the <font color=\'#FF0000\'>open air cafe</font> but there is a small queue."];
                                                            m_texts["waitRoofResto_50"] = ["Tasty food in the <font color=\'#FF0000\'>open air cafe</font> but there is queue."];
                                                            if(!(_loc5_ && Boolean(FeedbackTexts)))
                                                            {
                                                               m_texts["waitRoofResto_75"] = ["It\'s great to have breakfast in the <font color=\'#FF0000\'>open air cafe</font>. But the queue is too long."];
                                                               break loop19;
                                                            }
                                                            break loop4;
                                                         }
                                                         §§goto(addr08df);
                                                      }
                                                      §§goto(addr0991);
                                                   }
                                                   §§goto(addr0f0b);
                                                }
                                                §§goto(addr0eaa);
                                             }
                                             §§goto(addr09a9);
                                          }
                                          §§goto(addr0e66);
                                       }
                                       §§goto(addr0a56);
                                    }
                                    m_texts["waitBowling_25"] = ["I enjoyed playing <font color=\'#FF0000\'>Bowling</font>, but it would be better without a queue."];
                                    m_texts["waitBowling_50"] = ["Good <font color=\'#FF0000\'>bowling</font> except for the queue."];
                                    if(!_loc5_)
                                    {
                                       m_texts["waitBowling_75"] = ["I suggest adding more <font color=\'#FF0000\'>bowling</font> lanes. The queue is disturbing."];
                                       m_texts["waitBowling_100"] = ["Managers of hotel should pay attention to large queue in <font color=\'#FF0000\'>бbowling!</font>"];
                                       m_texts["waitBowling_125"] = ["It\'s so boring to stand in the queue to the <font color=\'#FF0000\'>bowling!!</font>"];
                                       if(_loc6_ || Boolean(FeedbackTexts))
                                       {
                                          m_texts["waitBowling_150"] = ["Very large queue in the <font color=\'#FF0000\'>bowling!!</font>"];
                                          m_texts["waitBowling_175"] = ["<font color=\'#FF0000\'>Bowling</font> is useless with such a long queue!!!"];
                                          m_texts["missingPool_0"] = ["Lovely hotel!","Clean, modern and a good place to stay!"];
                                          if(!_loc5_)
                                          {
                                             addr0991:
                                             m_texts["missingPool_25"] = ["It would be great to have <font color=\'#FF0000\'>pool</font> for guests who care about their health."];
                                             m_texts["missingPool_50"] = ["It would be great to swim and relax in the <font color=\'#FF0000\'>pool.</font>"];
                                             addr09a9:
                                             m_texts["missingPool_75"] = ["How about having a <font color=\'#FF0000\'>pool?</font> I would like to swim."];
                                             m_texts["missingPool_100"] = ["Hotel needs of <font color=\'#FF0000\'>pool!</font>"];
                                             §§goto(addr09c1);
                                          }
                                          §§goto(addr0e66);
                                       }
                                       else
                                       {
                                          §§goto(addr0bdd);
                                       }
                                    }
                                    §§goto(addr0d4e);
                                 }
                                 m_texts["waitRoofResto_100"] = ["Managers of the hotel should pay attention to large queue in <font color=\'#FF0000\'>open air cafe!</font>"];
                                 m_texts["waitRoofResto_125"] = ["It\'s so boring to stand in queue in <font color=\'#FF0000\'>open air cafe!!</font>"];
                                 m_texts["waitRoofResto_150"] = ["Queue in the <font color=\'#FF0000\'>open air cafe</font> is unacceptable!!"];
                                 m_texts["waitRoofResto_175"] = ["I\'m starving! Terrible queue in the <font color=\'#FF0000\'>open air cafe!!!</font>"];
                                 if(_loc6_ || Boolean(FeedbackTexts))
                                 {
                                    m_texts["missingBowling_0"] = ["Great hotel! I will stay here again!","Fantastic hotel!"];
                                    if(_loc6_)
                                    {
                                       m_texts["missingBowling_25"] = ["<font color=\'#FF0000\'>Bowling</font> would be a plus for reputation of the hotel."];
                                       m_texts["missingBowling_50"] = ["Super hotel but there is no <font color=\'#FF0000\'>bowling.</font>"];
                                       m_texts["missingBowling_75"] = ["Reputable hotel like this should have a <font color=\'#FF0000\'>bowling.</font>"];
                                       loop21:
                                       while(true)
                                       {
                                          loop22:
                                          while(true)
                                          {
                                             loop23:
                                             while(true)
                                             {
                                                while(true)
                                                {
                                                   if(_loc6_)
                                                   {
                                                      m_texts["missingBowling_100"] = ["To my opinion hotel needs of <font color=\'#FF0000\'>bowling!</font>"];
                                                      addr08cd:
                                                      m_texts["missingBowling_125"] = ["It\'s strange not to find a <font color=\'#FF0000\'>bowling</font> in your hotel!!"];
                                                      if(_loc5_)
                                                      {
                                                         break loop21;
                                                      }
                                                      m_texts["missingBowling_150"] = ["Lack of <font color=\'#FF0000\'>bowling</font> is the biggest drawback!!"];
                                                      m_texts["missingBowling_175"] = ["Hey, build a <font color=\'#FF0000\'>bowling!!!</font>"];
                                                      if(_loc6_ || Boolean(_loc3_))
                                                      {
                                                         m_texts["waitBowling_0"] = ["Very impressive hotel!","Definitely this hotel worth another visit!"];
                                                         break loop20;
                                                      }
                                                      m_texts["missingPool_125"] = ["High standards hotel should have a <font color=\'#FF0000\'>pool!!</font>"];
                                                      m_texts["missingPool_150"] = ["Good <font color=\'#FF0000\'>pool</font> is a must for the hotel!!"];
                                                      if(!_loc5_)
                                                      {
                                                         m_texts["missingPool_175"] = ["How did you even get three stars without having a <font color=\'#FF0000\'>pool?</font>"];
                                                         m_texts["waitPool_0"] = ["Wonderful hotel, impeccable service!","Beautiful hotel, highly recommended!"];
                                                         m_texts["waitPool_25"] = ["Classy <font color=\'#FF0000\'>pool</font> but has a small queue."];
                                                         m_texts["waitPool_50"] = ["Perfect relaxing in <font color=\'#FF0000\'>pool</font> but there is queue."];
                                                         if(!_loc6_)
                                                         {
                                                            break loop23;
                                                         }
                                                         m_texts["waitPool_75"] = ["I would go to the <font color=\'#FF0000\'>pool</font> but I don\'t like to stay in queue."];
                                                         while(true)
                                                         {
                                                            if(!(_loc5_ && Boolean(_loc3_)))
                                                            {
                                                               m_texts["waitPool_100"] = ["Long waiting line in the <font color=\'#FF0000\'>pool!!</font>"];
                                                               m_texts["waitPool_125"] = ["Necessary to solve the problem with queue in the <font color=\'#FF0000\'>pool!!</font>"];
                                                               m_texts["waitPool_150"] = ["The hotel has a <font color=\'#FF0000\'>pool</font>, but I had no chance to visit it because of the queue!!"];
                                                               addr0a56:
                                                               m_texts["waitPool_175"] = ["Terrible queue in the <font color=\'#FF0000\'>pool!!!</font>"];
                                                               m_texts["missingCinema_0"] = ["Very nice hotel! Excellent experience!","A very special place!"];
                                                               m_texts["missingCinema_25"] = ["Nice place. I\'d suggest opening a <font color=\'#FF0000\'>Cinema</font> in the hotel."];
                                                               if(!_loc5_)
                                                               {
                                                                  m_texts["missingCinema_50"] = ["I would love this hotel even more, if it had a <font color=\'#FF0000\'>cinema.</font>"];
                                                                  m_texts["missingCinema_75"] = ["Good place. Do you plan to open a <font color=\'#FF0000\'>cinema?</font>"];
                                                                  if(_loc5_)
                                                                  {
                                                                     break loop22;
                                                                  }
                                                                  m_texts["missingCinema_100"] = ["Big modern hotel should have a <font color=\'#FF0000\'>cinema!</font>"];
                                                                  if(_loc5_ && Boolean(_loc3_))
                                                                  {
                                                                     break;
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr0c5e);
                                                               }
                                                            }
                                                            m_texts["missingCinema_125"] = ["Lack of entertainment! Build a <font color=\'#FF0000\'>cinema!!</font>"];
                                                            if(_loc6_ || Boolean(FeedbackTexts))
                                                            {
                                                               break loop16;
                                                            }
                                                            §§goto(addr0d66);
                                                         }
                                                         §§goto(addr0eff);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr0b72);
                                                      }
                                                   }
                                                   §§goto(addr0c5e);
                                                }
                                                §§goto(addr0e66);
                                             }
                                             §§goto(addr0cd7);
                                          }
                                          §§goto(addr0cbd);
                                       }
                                       §§goto(addr0de9);
                                    }
                                    §§goto(addr0dcb);
                                 }
                                 else
                                 {
                                    §§goto(addr0bcb);
                                 }
                              }
                              §§goto(addr0c2c);
                           }
                           §§goto(addr0ed3);
                        }
                        m_texts["missingCinema_150"] = ["Boring hotel! Must have a <font color=\'#FF0000\'>cinema!!</font>"];
                        if(!_loc5_)
                        {
                           m_texts["missingCinema_175"] = ["<font color=\'#FF0000\'>Cinema! Cinema!! Cinema!!!</font>"];
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              m_texts["waitCinema_0"] = ["Top class hotel!","Awesome Stay!"];
                              if(_loc6_ || Boolean(param2))
                              {
                                 m_texts["waitCinema_25"] = ["Great <font color=\'#FF0000\'>Cinema</font>, but I had to wait to watch the movie."];
                                 m_texts["waitCinema_50"] = ["Perfect <font color=\'#FF0000\'>cinema</font> except for the queue."];
                                 addr0b36:
                                 m_texts["waitCinema_75"] = ["I did not expect to find a queue to the <font color=\'#FF0000\'>cinema</font>. Good hotel otherwise."];
                                 break loop9;
                              }
                              break loop1;
                           }
                           break loop9;
                        }
                        §§goto(addr0e66);
                     }
                     §§goto(addr0d84);
                  }
                  m_texts["waitCinema_100"] = ["<font color=\'#FF0000\'>Cinema</font> is cool but I don\'t like the queue!"];
                  if(!_loc5_)
                  {
                     m_texts["waitCinema_125"] = ["It\'s so sad to stand in the queue to the <font color=\'#FF0000\'>cinema!!</font>"];
                     loop11:
                     while(true)
                     {
                        loop12:
                        while(true)
                        {
                           if(_loc6_)
                           {
                              m_texts["waitCinema_150"] = ["<font color=\'#FF0000\'>Cinema</font> is very crowded!!"];
                              addr0b72:
                              m_texts["waitCinema_175"] = ["Watching the movie in the <font color=\'#FF0000\'>cinema</font> did not worth standing in the queue for an hour!!!"];
                              m_texts["missingResto_0"] = ["Love this hotel!","Gorgeous hotel!"];
                              loop13:
                              while(true)
                              {
                                 loop14:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       if(_loc6_ || Boolean(FeedbackTexts))
                                       {
                                          m_texts["missingResto_25"] = ["It would be perfect to eat in luxury <font color=\'#FF0000\'>restaurant.</font>"];
                                          m_texts["missingResto_50"] = ["Tasty breakfast in the cafe, but there is no <font color=\'#FF0000\'>restaurant.</font>"];
                                          m_texts["missingResto_75"] = ["Where is the luxury <font color=\'#FF0000\'>restaurant</font> for rich guests?"];
                                          m_texts["missingResto_100"] = ["Big hotel like this should have a <font color=\'#FF0000\'>restaurant!</font>"];
                                          addr0bcb:
                                          m_texts["missingResto_125"] = ["I would not stay in this hotel, if I knew that there is no <font color=\'#FF0000\'>restaurant!!</font>"];
                                          if(_loc5_)
                                          {
                                             break;
                                          }
                                          m_texts["missingResto_150"] = ["Four stars hotel without a <font color=\'#FF0000\'>restaurant?</font> Very strange!!"];
                                          if(!(_loc6_ || Boolean(param1)))
                                          {
                                             break loop14;
                                          }
                                          m_texts["missingResto_175"] = ["Classy hotel must has <font color=\'#FF0000\'>restaurant!!!</font>"];
                                          if(!(_loc6_ || Boolean(param2)))
                                          {
                                             break loop11;
                                          }
                                          m_texts["waitResto_0"] = ["A wonderful stay at an excellent first class hotel!","Classy hotel with perfect service!"];
                                          m_texts["waitResto_25"] = ["Wonderful design and service in <font color=\'#FF0000\'>restaurant</font> but there is a queue."];
                                          m_texts["waitResto_50"] = ["Tasty dishes in <font color=\'#FF0000\'>restaurant</font>, but it\'s a bit crowded."];
                                          m_texts["waitResto_75"] = ["Very romantic place, but entrance queue in the <font color=\'#FF0000\'>restaurant</font> is strange."];
                                          if(!(_loc6_ || Boolean(param1)))
                                          {
                                             break loop13;
                                          }
                                          m_texts["waitResto_100"] = ["Queues in the <font color=\'#FF0000\'>restaurant</font> could affect the reputation of hotel!"];
                                          m_texts["waitResto_125"] = ["It\'s so sad to stand in queue in the <font color=\'#FF0000\'>restaurant!!</font>"];
                                          if(!(_loc6_ || Boolean(FeedbackTexts)))
                                          {
                                             break loop12;
                                          }
                                          m_texts["waitResto_150"] = ["Waiting in the queue for an hour to eat in the luxury <font color=\'#FF0000\'>restaurant</font>? It\'s ridiculous!!"];
                                       }
                                       addr0c84:
                                       m_texts["waitResto_175"] = ["I\'ll keep out of this hotel. The queue in the <font color=\'#FF0000\'>restaurant</font> is absolutely unacceptable!!!"];
                                       addr0c90:
                                       m_texts["missingBar_0"] = ["Beautiful, romantic and luxurious hotel!","Lovely friendly hotel!"];
                                       if(!_loc5_)
                                       {
                                          m_texts["missingBar_25"] = ["Opening a <font color=\'#FF0000\'>disco bar</font> would make this hotel even more popular."];
                                          m_texts["missingBar_50"] = ["<font color=\'#FF0000\'>Disco bar</font> would be a beneficial service for the hotel."];
                                          addr0cbd:
                                          m_texts["missingBar_75"] = ["How about opening a <font color=\'#FF0000\'>disco bar?</font> I like dancing!"];
                                          if(!(_loc6_ || Boolean(_loc3_)))
                                          {
                                             break loop2;
                                          }
                                          m_texts["missingBar_100"] = ["I\'d suggest opening a <font color=\'#FF0000\'>disco bar!</font>"];
                                          if(!_loc6_)
                                          {
                                             break loop14;
                                          }
                                          continue loop5;
                                       }
                                       §§goto(addr0de9);
                                    }
                                    §§goto(addr0eff);
                                 }
                                 §§goto(addr0d30);
                              }
                              §§goto(addr0e07);
                           }
                           §§goto(addr0f0b);
                        }
                        §§goto(addr0f85);
                     }
                     §§goto(addr0f9d);
                  }
                  §§goto(addr0d96);
               }
               m_texts["gotNoPrLux_0"] = ["It\'s the best hotel which I have ever seen!","WOW! WOW! WOW!"];
               if(!_loc5_)
               {
                  m_texts["gotNoPrLux_25"] = ["Good enough. But I\'d prefer to rest in a <font color=\'#FF0000\'>presidential suite.</font>"];
                  if(_loc6_)
                  {
                     break loop7;
                  }
                  break loop2;
               }
               §§goto(addr0e9e);
            }
            m_texts["missingBar_125"] = ["No <font color=\'#FF0000\'>disco bar</font>, no drinking and no dancing!! Boring!!!"];
            loop2:
            while(true)
            {
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     loop5:
                     while(true)
                     {
                        while(true)
                        {
                           if(!_loc5_)
                           {
                              m_texts["missingBar_150"] = ["Why there is no <font color=\'#FF0000\'>disco bar?</font> "];
                              m_texts["missingBar_175"] = ["Hotel may lose the reputation without having a <font color=\'#FF0000\'>disco bar!!!</font>"];
                              addr0d13:
                              m_texts["waitBar_0"] = ["Pure luxury!","Absolutely brilliant!"];
                              loop7:
                              while(true)
                              {
                                 while(true)
                                 {
                                    if(_loc6_ || Boolean(_loc3_))
                                    {
                                       addr0d30:
                                       m_texts["waitBar_25"] = ["Music in <font color=\'#FF0000\'>Disco bar</font> is great. But entrance queue is irritating."];
                                       if(!_loc5_)
                                       {
                                          addr0d42:
                                          m_texts["waitBar_50"] = ["Cool <font color=\'#FF0000\'>disco bar</font> except for the queue."];
                                          addr0d4e:
                                          m_texts["waitBar_75"] = ["It\'s a super idea to open a <font color=\'#FF0000\'>disco bar</font> at the hotel. Do something with entrance queue."];
                                       }
                                       m_texts["waitBar_100"] = ["<font color=\'#FF0000\'>Disco bar</font> is awesome but I don\'t like the queue!"];
                                       addr0d66:
                                       m_texts["waitBar_125"] = ["It\'s so sad to stand in the queue to the <font color=\'#FF0000\'>disco bar!!</font>"];
                                       if(!_loc6_)
                                       {
                                          break;
                                       }
                                       m_texts["waitBar_150"] = ["Very long queue in the <font color=\'#FF0000\'>disco bar!!</font>"];
                                       m_texts["waitBar_175"] = ["Because of the queue in the <font color=\'#FF0000\'>disco bar</font> I had to dance in the hall!!!"];
                                       if(_loc5_)
                                       {
                                          break loop7;
                                       }
                                       m_texts["gotNoLux_0"] = ["Love this hotel!","I will stay here again!"];
                                       m_texts["gotNoLux_25"] = ["Great hotel but reception did not find a free <font color=\'#FF0000\'>suite</font> for me."];
                                       if(_loc6_ || Boolean(_loc3_))
                                       {
                                          m_texts["gotNoLux_50"] = ["I\'d prefer to stay in <font color=\'#FF0000\'>suite</font> room."];
                                       }
                                    }
                                    addr0dcb:
                                    m_texts["gotNoLux_75"] = ["Why you don\'t have free <font color=\'#FF0000\'>suite?</font> I prefer to relax with comfort."];
                                    break;
                                 }
                                 addr0dd7:
                                 m_texts["gotNoLux_100"] = ["Not enough <font color=\'#FF0000\'>suite</font> rooms. I had to stay standard!"];
                                 if(_loc5_)
                                 {
                                    break loop1;
                                 }
                                 m_texts["gotNoLux_125"] = ["I was disappointed to stay in standard room. Buld more <font color=\'#FF0000\'>suite</font> rooms!"];
                                 if(_loc5_)
                                 {
                                    break loop2;
                                 }
                                 m_texts["gotNoLux_150"] = ["Build more <font color=\'#FF0000\'>suite</font> rooms!!"];
                                 m_texts["gotNoLux_175"] = ["Not enough <font color=\'#FF0000\'>suite</font> rooms! Staying in standard is upsets me!!!"];
                                 if(_loc6_ || Boolean(param1))
                                 {
                                    break loop1;
                                 }
                                 §§goto(addr0ed3);
                              }
                              m_texts["gotNoPrLux_50"] = ["Can I stay in the <font color=\'#FF0000\'>presidential suite?</font>"];
                              m_texts["gotNoPrLux_75"] = ["Standard rooms are acceptable, but <font color=\'#FF0000\'>presidential suite</font> would make my stay much better."];
                              if(!_loc6_)
                              {
                                 break;
                              }
                              m_texts["gotNoPrLux_100"] = ["You should offer more <font color=\'#FF0000\'>presidential suite</font> rooms to your guests!"];
                              if(_loc5_ && Boolean(param2))
                              {
                                 break loop3;
                              }
                              m_texts["gotNoPrLux_125"] = ["You can not claim to be a high class hotel without having enough <font color=\'#FF0000\'>presidential suite</font> rooms!!"];
                              if(_loc5_)
                              {
                                 break loop4;
                              }
                              m_texts["gotNoPrLux_150"] = ["Offering me a standard room is ridiculous! I need a <font color=\'#FF0000\'>presidential suite!!</font>"];
                              m_texts["gotNoPrLux_175"] = ["Reception did not find a free <font color=\'#FF0000\'>presidential suite</font> for me!!!"];
                              m_texts["waitElevator_0"] = ["Everything is great","Super hotel!"];
                              m_texts["waitElevator_25"] = ["Good enough. I\'d suggest building more <font color=\'#FF0000\'>elevators.</font>"];
                              if(_loc5_ && Boolean(FeedbackTexts))
                              {
                                 break loop5;
                              }
                              addr0ed3:
                              m_texts["waitElevator_50"] = ["Everything is great until you need to use the <font color=\'#FF0000\'>elevator</font>. Queue is a bit disturbing."];
                              if(_loc6_)
                              {
                                 m_texts["waitElevator_75"] = ["More <font color=\'#FF0000\'>elevators</font> would be great."];
                                 if(_loc5_ && Boolean(param1))
                                 {
                                    break loop4;
                                 }
                                 m_texts["waitElevator_100"] = ["I\'d suggest building more <font color=\'#FF0000\'>elevators!</font>"];
                              }
                              m_texts["waitElevator_125"] = ["I was disappointed by waiting for the <font color=\'#FF0000\'>elevator!!</font>"];
                              m_texts["waitElevator_150"] = ["Waiting for the <font color=\'#FF0000\'>elevator</font> takes forever!!"];
                              if(!_loc6_)
                              {
                                 break loop3;
                              }
                              m_texts["waitElevator_175"] = ["Waiting the <font color=\'#FF0000\'>elevator</font> drives me mad!!!"];
                              if(_loc5_)
                              {
                                 break loop2;
                              }
                           }
                           m_texts["dirtyRoom_0"] = ["Comfortable and very clean rooms!","Comfortable rooms!","Very clean rooms!"];
                           m_texts["dirtyRoom_25"] = ["Big and bright <font color=\'#FF0000\'>rooms</font>, but not very tidy."];
                           if(_loc6_)
                           {
                              break loop5;
                           }
                           break loop3;
                        }
                        §§goto(addr0f9d);
                     }
                     m_texts["dirtyRoom_50"] = ["<font color=\'#FF0000\'>Rooms</font> might be more clean. Nice place otherwise."];
                     m_texts["dirtyRoom_75"] = ["Management should pay more attention to <font color=\'#FF0000\'>rooms</font> cleaning."];
                     if(!(_loc5_ && Boolean(param1)))
                     {
                        addr0f85:
                        m_texts["dirtyRoom_100"] = ["My <font color=\'#FF0000\'>room</font> is smoked up!"];
                        break loop3;
                     }
                     break;
                  }
                  m_texts["dirtyRoom_175"] = ["Is anybody cleaning <font color=\'#FF0000\'>rooms</font> in this hotel?"];
                  break loop2;
               }
               m_texts["dirtyRoom_125"] = ["Disgusting very dirty <font color=\'#FF0000\'>rooms!!</font>"];
               addr0f9d:
               m_texts["dirtyRoom_150"] = ["Jesus, I\'ve seen a rat in my <font color=\'#FF0000\'>room!!</font>"];
               break loop4;
            }
         }
         break loop2;
      }
   }
}

