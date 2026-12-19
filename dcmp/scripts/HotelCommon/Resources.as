package HotelCommon
{
   import FGKit.Resources.MovieClipResourceManager;
   import Hotel.Objects.Anim_Bowling;
   import Hotel.Objects.Anim_Cinema;
   import Hotel.Objects.Anim_Dance_A;
   import Hotel.Objects.Anim_Dance_B;
   import Hotel.Objects.Anim_Eat;
   import Hotel.Objects.Anim_Gym;
   import Hotel.Objects.Anim_Idle;
   import Hotel.Objects.Anim_Manager;
   import Hotel.Objects.Anim_Pool;
   import Hotel.Objects.Anim_Run;
   import Hotel.Objects.Anim_Walk;
   import Hotel.Objects.Anim_Walk_Maid;
   import Hotel.Objects.Beauty_saloon;
   import Hotel.Objects.Bouling;
   import Hotel.Objects.Corridor;
   import Hotel.Objects.Elevator;
   import Hotel.Objects.Elevator_Console;
   import Hotel.Objects.Elevator_for_personal;
   import Hotel.Objects.Elevator_shaft;
   import Hotel.Objects.Elevator_shaft_for_personal;
   import Hotel.Objects.Elevator_shaft_small;
   import Hotel.Objects.Elevator_small;
   import Hotel.Objects.Internet_cafe;
   import Hotel.Objects.Kino;
   import Hotel.Objects.Laundry;
   import Hotel.Objects.Not_Enough_Money;
   import Hotel.Objects.Reception;
   import Hotel.Objects.Resto;
   import Hotel.Objects.Resto_lux;
   import Hotel.Objects.Resto_roof;
   import Hotel.Objects.Room_Lux;
   import Hotel.Objects.Room_Lux_Pr;
   import Hotel.Objects.Room_Single;
   import Hotel.Objects.Waterpool;
   import Hotel.Objects.autoplay;
   import Hotel.Objects.background;
   import Hotel.Objects.bar;
   import Hotel.Objects.ground;
   import Hotel.Objects.sport_hole;
   import flash.display.MovieClip;
   
   public class Resources
   {
      
      public function Resources()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super();
         }
      }
      
      public static function Register() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  while(true)
                  {
                     §§push(MovieClipResourceManager.Instance());
                     if(!_loc3_)
                     {
                        §§pop().RegisterResource("Cafe",Resto);
                        if(!_loc4_)
                        {
                           break;
                        }
                        §§push(MovieClipResourceManager.Instance());
                        if(_loc3_ && Boolean(_loc1_))
                        {
                           break loop1;
                        }
                        §§pop().RegisterResource("Restaurant",Resto_lux);
                        if(_loc3_ && _loc3_)
                        {
                           break loop0;
                        }
                        §§push(MovieClipResourceManager.Instance());
                        if(_loc3_)
                        {
                           break loop1;
                        }
                     }
                     §§pop().RegisterResource("Roofcafe",Resto_roof);
                     if(!(_loc3_ && _loc3_))
                     {
                        break;
                     }
                     break loop0;
                  }
               }
               §§push(MovieClipResourceManager.Instance());
               break;
            }
            §§pop().RegisterResource("Reception",Reception);
            break;
         }
         var _loc1_:MovieClip = new Laundry();
         while(true)
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               _loc1_.getChildByName("w_baraban_1").visible = false;
               if(!(_loc4_ || Boolean(_loc1_)))
               {
                  break;
               }
               _loc1_.getChildByName("w_baraban_2").visible = false;
               if(_loc3_)
               {
                  break;
               }
            }
            _loc1_.getChildByName("w_baraban_3").visible = false;
            if(_loc4_)
            {
               break;
            }
            addr010c:
            var _loc2_:MovieClip = new Room_Lux_Pr();
            _loc2_.getChildByName("fountain_1").visible = false;
            if(_loc4_ || _loc3_)
            {
               _loc2_.getChildByName("fountain_2").visible = false;
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     loop5:
                     while(true)
                     {
                        loop6:
                        while(true)
                        {
                           loop8:
                           while(true)
                           {
                              loop9:
                              while(true)
                              {
                                 §§push(MovieClipResourceManager.Instance());
                                 if(_loc4_)
                                 {
                                    §§pop().RegisterResource("Room Single",Room_Single);
                                    §§push(MovieClipResourceManager.Instance());
                                    if(_loc3_)
                                    {
                                       break loop3;
                                    }
                                    §§pop().RegisterResource("Room Lux",Room_Lux);
                                    loop10:
                                    while(true)
                                    {
                                       loop11:
                                       while(true)
                                       {
                                          loop12:
                                          while(true)
                                          {
                                             loop13:
                                             while(true)
                                             {
                                                while(true)
                                                {
                                                   §§push(MovieClipResourceManager.Instance());
                                                   if(!(_loc3_ && Boolean(Resources)))
                                                   {
                                                      §§pop().RegisterResourceObject("Room Pr",_loc2_);
                                                      MovieClipResourceManager.Instance().RegisterResource("DiscoBar",bar);
                                                      MovieClipResourceManager.Instance().RegisterResource("Arcade",autoplay);
                                                      MovieClipResourceManager.Instance().RegisterResource("Gym",sport_hole);
                                                      §§push(MovieClipResourceManager.Instance());
                                                      if(!(_loc3_ && _loc3_))
                                                      {
                                                         §§pop().RegisterResource("BeautySalon",Beauty_saloon);
                                                         §§push(MovieClipResourceManager.Instance());
                                                         if(!(_loc3_ && Boolean(_loc1_)))
                                                         {
                                                            §§pop().RegisterResource("Cinema",Kino);
                                                            MovieClipResourceManager.Instance().RegisterResource("Internet",Internet_cafe);
                                                            MovieClipResourceManager.Instance().RegisterResource("Corridor",Corridor);
                                                            loop15:
                                                            while(true)
                                                            {
                                                               while(true)
                                                               {
                                                                  if(_loc4_ || Boolean(Resources))
                                                                  {
                                                                     §§push(MovieClipResourceManager.Instance());
                                                                     if(_loc3_)
                                                                     {
                                                                        break;
                                                                     }
                                                                     §§pop().RegisterResource("Bowling",Bouling);
                                                                     if(!(_loc3_ && Boolean(Resources)))
                                                                     {
                                                                        MovieClipResourceManager.Instance().RegisterResource("Pool",Waterpool);
                                                                        §§push(MovieClipResourceManager.Instance());
                                                                        if(_loc3_ && Boolean(Resources))
                                                                        {
                                                                           break loop3;
                                                                        }
                                                                        §§pop().RegisterResource("PersonWalk",Anim_Walk);
                                                                        if(_loc3_)
                                                                        {
                                                                           break loop4;
                                                                        }
                                                                     }
                                                                     MovieClipResourceManager.Instance().RegisterResource("PersonStay",Anim_Idle);
                                                                     §§push(MovieClipResourceManager.Instance());
                                                                     if(_loc3_)
                                                                     {
                                                                        break loop15;
                                                                     }
                                                                     §§pop().RegisterResource("PersonEat",Anim_Eat);
                                                                     §§push(MovieClipResourceManager.Instance());
                                                                     if(_loc3_ && _loc3_)
                                                                     {
                                                                        break loop6;
                                                                     }
                                                                     §§pop().RegisterResource("PersonDance1",Anim_Dance_A);
                                                                     if(!(_loc4_ || Boolean(Resources)))
                                                                     {
                                                                        break loop5;
                                                                     }
                                                                  }
                                                                  §§push(MovieClipResourceManager.Instance());
                                                                  if(!_loc3_)
                                                                  {
                                                                     break loop15;
                                                                  }
                                                                  break loop11;
                                                               }
                                                               §§pop().RegisterResource("PersonGym",Anim_Gym);
                                                               if(!_loc4_)
                                                               {
                                                                  break loop13;
                                                               }
                                                               MovieClipResourceManager.Instance().RegisterResource("PersonBowl",Anim_Bowling);
                                                               if(!_loc4_)
                                                               {
                                                                  break loop12;
                                                               }
                                                               MovieClipResourceManager.Instance().RegisterResource("PersonClean",Anim_Walk_Maid);
                                                               if(!_loc4_)
                                                               {
                                                                  break loop8;
                                                               }
                                                               §§push(MovieClipResourceManager.Instance());
                                                               if(_loc3_ && Boolean(_loc2_))
                                                               {
                                                                  break loop11;
                                                               }
                                                               §§pop().RegisterResource("PersonFix",Anim_Manager);
                                                               if(_loc3_)
                                                               {
                                                                  break loop10;
                                                               }
                                                               MovieClipResourceManager.Instance().RegisterResource("PersonPool",Anim_Pool);
                                                               if(!(_loc4_ || _loc3_))
                                                               {
                                                                  break loop8;
                                                               }
                                                               §§push(MovieClipResourceManager.Instance());
                                                               if(_loc3_ && _loc3_)
                                                               {
                                                                  break loop9;
                                                               }
                                                            }
                                                            §§pop().RegisterResource("PersonDance2",Anim_Dance_B);
                                                            if(_loc4_)
                                                            {
                                                               MovieClipResourceManager.Instance().RegisterResource("PersonPlay",Anim_Manager);
                                                               MovieClipResourceManager.Instance().RegisterResource("PersonCinema",Anim_Cinema);
                                                               MovieClipResourceManager.Instance().RegisterResource("PersonRun",Anim_Run);
                                                               §§push(MovieClipResourceManager.Instance());
                                                               break loop16;
                                                            }
                                                            break;
                                                         }
                                                         break loop11;
                                                      }
                                                   }
                                                   §§pop().RegisterResource("ElevatorCabin",Elevator);
                                                   if(_loc4_ || Boolean(_loc1_))
                                                   {
                                                      break loop12;
                                                   }
                                                   break loop10;
                                                }
                                                §§goto(addr03b9);
                                             }
                                             §§goto(addr03f2);
                                          }
                                          §§push(MovieClipResourceManager.Instance());
                                          if(!_loc3_)
                                          {
                                             break;
                                          }
                                          break loop3;
                                       }
                                       §§pop().RegisterResource("ElevatorShaft",Elevator_shaft);
                                       addr03b9:
                                       MovieClipResourceManager.Instance().RegisterResource("ElevatorCabin_small",Elevator_small);
                                       if(_loc4_ || Boolean(_loc2_))
                                       {
                                          break;
                                       }
                                       break loop4;
                                    }
                                    MovieClipResourceManager.Instance().RegisterResource("ElevatorShaft_small",Elevator_shaft_small);
                                    if(_loc3_ && Boolean(Resources))
                                    {
                                       break loop4;
                                    }
                                    addr03f2:
                                    §§push(MovieClipResourceManager.Instance());
                                    if(!(_loc4_ || _loc3_))
                                    {
                                       break loop3;
                                    }
                                 }
                                 §§pop().RegisterResource("ElevatorCabin_for_personal",Elevator_for_personal);
                                 if(!_loc3_)
                                 {
                                    MovieClipResourceManager.Instance().RegisterResource("ElevatorShaft_for_personal",Elevator_shaft_for_personal);
                                    if(_loc3_ && Boolean(_loc2_))
                                    {
                                       break loop8;
                                    }
                                 }
                                 §§push(MovieClipResourceManager.Instance());
                                 break loop6;
                              }
                              §§goto(addr0477);
                           }
                        }
                        §§pop().RegisterResource("ElevatorConsole",Elevator_Console);
                        break;
                     }
                     while(true)
                     {
                        §§push(MovieClipResourceManager.Instance());
                        if(!_loc3_)
                        {
                           break loop3;
                        }
                        §§goto(addr0477);
                     }
                     §§goto(addr0486);
                  }
                  §§goto(addr0486);
               }
               §§pop().RegisterResource("background",background);
               if(_loc3_)
               {
                  break loop4;
               }
               §§push(MovieClipResourceManager.Instance());
               if(_loc4_ || Boolean(_loc2_))
               {
                  addr0477:
                  §§pop().RegisterResource("ground",ground);
                  break loop4;
               }
               addr0486:
               §§pop().RegisterResource("NoMoney",Not_Enough_Money);
            }
            break loop8;
         }
         _loc1_.getChildByName("w_baraban_4").visible = false;
         if(!(_loc3_ && Boolean(Resources)))
         {
            MovieClipResourceManager.Instance().RegisterResourceObject("Laundry",_loc1_);
         }
         §§goto(addr010c);
      }
   }
}

