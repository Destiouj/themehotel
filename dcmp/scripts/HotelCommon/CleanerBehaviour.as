package HotelCommon
{
   import FGKit.World.Entity;
   import HotelCommon.Strategies.Cleaner.CleanRoomStrategy;
   import HotelCommon.Strategies.LeaveStrategy;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.WanderStrategy;
   
   public class CleanerBehaviour extends WorkerBeaviour
   {
      
      private var m_currentRoom:RoomBehaviour;
      
      public function CleanerBehaviour()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super();
         }
      }
      
      override protected function ChooseStrategy() : PersonStrategy
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            while(true)
            {
               §§push(this.m_currentRoom);
               if(!(_loc3_ && _loc2_))
               {
                  if(§§pop() == null)
                  {
                     break;
                  }
                  if(!(_loc2_ || _loc2_))
                  {
                     break;
                  }
                  §§push(this.m_currentRoom);
               }
               §§pop().RemoveCleaner(this);
               if(_loc2_ || Boolean(_loc1_))
               {
                  this.m_currentRoom = null;
                  if(_loc2_)
                  {
                     break;
                  }
                  §§goto(addr007f);
               }
            }
            if(IsFired())
            {
               if(!_loc3_)
               {
                  return new LeaveStrategy();
                  addr006a:
               }
            }
            addr007f:
            var _loc1_:Entity = this.GetRoomToClean();
            loop1:
            while(true)
            {
               while(true)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     if(_loc1_ == null)
                     {
                        break;
                     }
                     if(!(_loc3_ && Boolean(_loc3_)))
                     {
                        this.m_currentRoom = _loc1_.GetBehaviourByClass(RoomBehaviour) as RoomBehaviour;
                        if(_loc3_ && Boolean(_loc3_))
                        {
                           break loop1;
                        }
                     }
                  }
                  this.m_currentRoom.AddCleaner(this);
                  if(_loc2_ || _loc2_)
                  {
                     break loop1;
                  }
                  break;
               }
               return new WanderStrategy();
            }
            return new CleanRoomStrategy(_loc1_);
         }
         §§goto(addr006a);
      }
      
      private function GetRoomToClean() : Entity
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc1_:Entity = null;
         var _loc3_:RoomBehaviour = null;
         var _loc4_:Number = NaN;
         var _loc5_:* = NaN;
         var _loc2_:* = -1000000;
         loop0:
         for each(_loc3_ in GetWorldQuery().GetGuestRooms())
         {
            loop1:
            while(true)
            {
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
                           if(_loc8_)
                           {
                              loop6:
                              while(true)
                              {
                                 loop7:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(_loc3_.GetCleanness());
                                       §§push(90);
                                       if(!(_loc9_ && Boolean(_loc3_)))
                                       {
                                          §§push(§§pop() < §§pop());
                                          if(!_loc8_)
                                          {
                                             break;
                                          }
                                          var _temp_3:* = §§pop();
                                          §§push(_temp_3);
                                          if(_temp_3)
                                          {
                                             if(_loc9_ && Boolean(_loc2_))
                                             {
                                                break;
                                             }
                                             §§pop();
                                             if(!_loc8_)
                                             {
                                                break loop4;
                                             }
                                             §§push(GetWorldQuery().IsReachable(GetEntity(),_loc3_.GetEntity()));
                                             if(!(_loc8_ || Boolean(_loc3_)))
                                             {
                                                break;
                                             }
                                          }
                                          if(!§§pop())
                                          {
                                             continue loop0;
                                          }
                                          if(_loc8_)
                                          {
                                             _loc4_ = GetWorldQuery().GetHeurDistance(GetEntity(),_loc3_.GetEntity());
                                             if(!_loc8_)
                                             {
                                                break loop7;
                                             }
                                          }
                                          §§push(_loc3_.GetCleanness());
                                          if(_loc9_)
                                          {
                                             break loop3;
                                          }
                                          §§push(-§§pop());
                                          §§push(50);
                                          if(_loc9_)
                                          {
                                             break loop6;
                                          }
                                       }
                                       §§push(§§pop() * §§pop());
                                       §§push(_loc4_);
                                       if(!_loc8_)
                                       {
                                          break loop2;
                                       }
                                       §§push(§§pop() - §§pop());
                                       if(_loc9_ && Boolean(_loc3_))
                                       {
                                          break loop1;
                                       }
                                       §§push(Number(§§pop()));
                                       if(_loc8_ || Boolean(_loc2_))
                                       {
                                          _loc5_ = §§pop();
                                          if(!_loc9_)
                                          {
                                             break loop7;
                                          }
                                          break loop5;
                                       }
                                       §§goto(addr0128);
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc8_)
                                       {
                                          §§push(_loc5_);
                                          §§push(4000);
                                          break loop6;
                                       }
                                       break loop5;
                                    }
                                 }
                                 §§push(_loc3_.HasCleaner());
                                 break loop8;
                              }
                              addr0128:
                              _loc5_ = §§pop() - §§pop();
                           }
                           §§push(_loc5_);
                           §§push(_loc2_);
                           break loop2;
                        }
                        §§goto(addr0140);
                     }
                     §§goto(addr0151);
                  }
                  §§push(Number(§§pop()));
                  break loop1;
               }
               if(§§pop() <= §§pop())
               {
                  continue loop0;
               }
               if(_loc8_ || Boolean(this))
               {
                  addr0140:
                  §§push(_loc5_);
                  break loop3;
               }
               §§goto(addr0151);
            }
            _loc2_ = §§pop();
            addr0151:
            _loc1_ = _loc3_.GetEntity();
         }
         return _loc1_;
      }
      
      public function GetCleanSpeed() : Number
      {
         return 10;
      }
   }
}

