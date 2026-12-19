package HotelCommon
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import FGKit.World.Graphic;
   
   public class PersonAppearance
   {
      
      private static var m_cleaners:Vector.<Object>;
      
      private static var m_waiters:Vector.<Object>;
      
      private static var m_guests:Vector.<Object>;
      
      private static var m_managers:Vector.<Object>;
      
      private static var m_mechanics:Vector.<Object>;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(_loc1_ || Boolean(_loc2_))
      {
         m_cleaners = new Vector.<Object>();
         while(true)
         {
            if(_loc1_)
            {
               m_waiters = new Vector.<Object>();
               if(!_loc1_)
               {
                  break;
               }
            }
            m_guests = new Vector.<Object>();
            if(_loc2_)
            {
               break;
            }
            m_managers = new Vector.<Object>();
            if(!(_loc2_ && Boolean(PersonAppearance)))
            {
               break;
            }
         }
         m_mechanics = new Vector.<Object>();
      }
      
      public function PersonAppearance()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || _loc1_)
         {
            super();
         }
      }
      
      private static function Init() : void
      {
         var _temp_1:* = true;
         var _loc11_:Boolean = false;
         var _loc12_:Boolean = _temp_1;
         if(_loc12_ || Boolean(_loc2_))
         {
            if(m_cleaners.length > 0)
            {
               if(!(_loc11_ && Boolean(PersonAppearance)))
               {
                  return;
               }
            }
         }
         var _loc1_:Object = {
            "hair":[1,3],
            "torso":[1,1],
            "calf":[1,3,"head"]
         };
         if(_loc12_)
         {
            m_cleaners.push(_loc1_);
         }
         var _loc2_:Object = {
            "hair":[15,17],
            "torso":[8,10],
            "calf":[6,6]
         };
         if(_loc12_)
         {
            m_mechanics.push(_loc2_);
         }
         var _loc3_:Object = {
            "hair":[4,6],
            "torso":[2,3],
            "calf":[1,3,"head"]
         };
         if(_loc12_)
         {
            m_waiters.push(_loc3_);
         }
         var _loc4_:Object = {
            "hair":[7,9],
            "torso":[4,5],
            "calf":[4,4]
         };
         if(!(_loc11_ && Boolean(_loc2_)))
         {
            m_waiters.push(_loc4_);
         }
         var _loc5_:Object = {
            "hair":[10,11],
            "torso":[6,6],
            "calf":[1,3,"head"]
         };
         if(!_loc11_)
         {
            m_managers.push(_loc5_);
         }
         var _loc6_:Object = {
            "hair":[12,14],
            "torso":[7,7],
            "calf":[5,5]
         };
         if(!_loc11_)
         {
            m_managers.push(_loc6_);
         }
         var _loc7_:Object = {
            "hair":[18,21],
            "torso":[11,14],
            "calf":[1,3,"head"]
         };
         if(!(_loc11_ && Boolean(_loc1_)))
         {
            m_guests.push(_loc7_);
         }
         var _loc8_:Object = {
            "hair":[22,24],
            "torso":[15,17],
            "calf":[7,7]
         };
         if(!(_loc11_ && Boolean(PersonAppearance)))
         {
            m_guests.push(_loc8_);
         }
         var _loc9_:Object = {
            "hair":[25,30],
            "torso":[18,21],
            "calf":[8,8]
         };
         while(true)
         {
            if(!_loc11_)
            {
               m_guests.push(_loc9_);
               if(_loc11_)
               {
                  break;
               }
            }
            m_guests.push(_loc9_);
            break;
         }
         var _loc10_:Object = {
            "hair":[31,35],
            "torso":[22,26],
            "calf":[1,3,"head"]
         };
         while(true)
         {
            if(!(_loc11_ && Boolean(_loc2_)))
            {
               m_guests.push(_loc10_);
               if(_loc11_ && Boolean(_loc2_))
               {
                  break;
               }
            }
            m_guests.push(_loc10_);
            break;
         }
      }
      
      private static function ChooseData(param1:Entity) : Object
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         if(_loc4_)
         {
            Init();
         }
         var _loc2_:Vector.<Object> = null;
         var _loc3_:String = param1.GetTemplate().GetFriendlyName();
         switch(_loc3_)
         {
            case "Cleaner":
               §§push(0);
               if(_loc4_ || Boolean(_loc3_))
               {
                  break;
               }
               addr00c6:
               break;
            case "Guest":
               §§push(1);
               break;
            case "MainMenuGuest":
               §§push(2);
               if(_loc5_)
               {
                  addr00fe:
                  break;
               }
               §§goto(addr00c6);
               break;
            case "Waiter":
               §§push(3);
               break;
            case "Receptionist":
               §§push(4);
               break;
            case "Mechanic":
               §§push(5);
               if(!(_loc4_ || Boolean(_loc2_)))
               {
                  break;
               }
               §§goto(addr00fe);
               break;
            default:
               §§push(6);
         }
         switch(§§pop())
         {
            case 0:
               _loc2_ = m_cleaners;
               break;
            case 1:
               _loc2_ = m_guests;
               break;
            case 2:
               _loc2_ = m_guests;
               break;
            case 3:
               _loc2_ = m_waiters;
               break;
            case 4:
               _loc2_ = m_managers;
               break;
            case 5:
               _loc2_ = m_mechanics;
         }
         return _loc2_[Utils.RandomInt(0,_loc2_.length - 1)];
      }
      
      public static function RandomizeGuestHair(param1:Entity) : void
      {
         var _temp_1:* = true;
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = _temp_1;
         var _loc3_:* = 0;
         var _loc4_:Object = null;
         var _loc5_:* = 0;
         var _loc2_:Graphic = param1.GetGraphic();
         loop1:
         while(true)
         {
            while(true)
            {
               if(!_loc8_)
               {
                  if(!(_loc2_ is PersonGraphic))
                  {
                     break;
                  }
                  if(_loc8_)
                  {
                     break loop1;
                  }
               }
               §§push(_loc2_.GetIntPropertyValue("hairType"));
               if(_loc9_ || Boolean(PersonAppearance))
               {
                  _loc3_ = §§pop();
                  break loop1;
               }
               §§goto(addr0055);
            }
            return;
         }
         addr0055:
         var _loc6_:int = 0;
         var _loc7_:* = m_guests;
         loop0:
         for each(_loc4_ in _loc7_)
         {
            loop3:
            while(true)
            {
               if(!(_loc8_ && Boolean(_loc3_)))
               {
                  loop4:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(_loc3_);
                        if(_loc9_)
                        {
                           §§push(§§pop() >= _loc4_.hair[0]);
                           if(_loc9_)
                           {
                              var _temp_6:* = §§pop();
                              §§push(_temp_6);
                              if(!_temp_6)
                              {
                                 break;
                              }
                              if(_loc8_ && Boolean(_loc3_))
                              {
                                 break;
                              }
                           }
                           §§pop();
                           if(_loc8_)
                           {
                              break loop4;
                           }
                           §§push(_loc3_);
                           if(_loc8_ && Boolean(_loc3_))
                           {
                              break loop0;
                           }
                        }
                        §§push(§§pop() <= _loc4_.hair[1]);
                        break;
                     }
                     if(§§pop())
                     {
                        if(_loc9_ || Boolean(_loc2_))
                        {
                           §§push(Utils.RandomInt(_loc4_.hair[0],_loc4_.hair[1]));
                           if(!(_loc8_ && Boolean(PersonAppearance)))
                           {
                              break loop0;
                           }
                           addr010a:
                           _loc5_ = §§pop();
                           if(!(_loc8_ && Boolean(_loc2_)))
                           {
                              break;
                           }
                        }
                        break loop3;
                     }
                     break loop3;
                  }
               }
               break loop4;
            }
         }
         break loop2;
         §§goto(addr010a);
      }
      
      public static function Randomize(param1:Entity) : void
      {
         var _temp_1:* = true;
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = _temp_1;
         var _loc3_:Object = null;
         var _loc4_:* = 0;
         var _loc5_:int = 0;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         var _loc8_:int = 0;
         var _loc2_:Graphic = param1.GetGraphic();
         while(true)
         {
            if(!_loc9_)
            {
               if(!(_loc2_ is PersonGraphic))
               {
                  break;
               }
            }
            _loc3_ = ChooseData(param1);
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  if(_loc10_ || Boolean(_loc2_))
                  {
                     loop3:
                     while(true)
                     {
                        while(true)
                        {
                           if(Math.random() < 0.7)
                           {
                              if(_loc9_ && Boolean(_loc3_))
                              {
                                 break;
                              }
                              §§push(1);
                              if(!(_loc10_ || Boolean(param1)))
                              {
                                 break loop3;
                              }
                           }
                           else
                           {
                              §§push(Utils.RandomInt(2,3));
                              if(!_loc10_)
                              {
                                 break loop2;
                              }
                           }
                           §§push(int(§§pop()));
                           if(!_loc9_)
                           {
                              _loc4_ = §§pop();
                              break;
                           }
                           break loop2;
                        }
                        §§push(Utils.RandomInt(_loc3_.hair[0],_loc3_.hair[1]));
                        break;
                     }
                     _loc5_ = §§pop();
                     if(_loc9_)
                     {
                        break loop1;
                     }
                  }
                  while(true)
                  {
                     §§push(Utils.RandomInt(_loc3_.torso[0],_loc3_.torso[1]));
                     if(_loc10_ || Boolean(_loc3_))
                     {
                        loop6:
                        while(true)
                        {
                           while(true)
                           {
                              §§push(int(§§pop()));
                              if(!(_loc9_ && Boolean(_loc2_)))
                              {
                                 break loop2;
                              }
                              addr0133:
                              §§push(int(§§pop()));
                              if(_loc10_)
                              {
                                 _loc7_ = §§pop();
                                 break loop6;
                              }
                           }
                           §§goto(addr017a);
                        }
                        break loop1;
                     }
                     §§goto(addr0179);
                  }
                  §§goto(addr018c);
               }
               _loc6_ = §§pop();
               _loc7_ = 0;
               if(!(_loc9_ && Boolean(_loc3_)))
               {
                  if(_loc3_.calf[2] == "head")
                  {
                     if(!_loc10_)
                     {
                        break loop6;
                     }
                     §§goto(addr0133);
                     §§push(_loc4_);
                  }
                  else
                  {
                     §§push(Utils.RandomInt(_loc3_.calf[0],_loc3_.calf[1]));
                     if(!_loc9_)
                     {
                        _loc7_ = §§pop();
                        while(true)
                        {
                           if(_loc10_ || Boolean(param1))
                           {
                              break loop1;
                           }
                           §§goto(addr019c);
                        }
                        §§goto(addr01c5);
                     }
                  }
                  §§goto(addr017a);
               }
               §§goto(addr018c);
            }
            addr017a:
            _loc8_ = Utils.RandomInt(1,11);
            addr0179:
            if(_loc10_)
            {
               _loc2_.SetIntPropertyValue("hairType",_loc5_);
               addr018c:
               _loc2_.SetIntPropertyValue("torsoType",_loc6_);
               if(!_loc9_)
               {
                  addr019c:
                  _loc2_.SetIntPropertyValue("calfType",_loc7_);
                  if(!_loc9_)
                  {
                     _loc2_.SetIntPropertyValue("headType",_loc4_);
                  }
               }
               addr01c5:
               _loc2_.SetIntPropertyValue("bagType",_loc8_);
            }
            break;
         }
      }
   }
}

