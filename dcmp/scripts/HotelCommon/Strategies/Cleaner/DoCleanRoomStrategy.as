package HotelCommon.Strategies.Cleaner
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   import HotelCommon.CleanerBehaviour;
   import HotelCommon.RoomBehaviour;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.StrategyResult;
   
   public class DoCleanRoomStrategy extends PersonStrategy
   {
      
      private var m_room:RoomBehaviour;
      
      private var m_targetCleanPos:Number = NaN;
      
      public function DoCleanRoomStrategy(param1:Entity)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               super();
               if(_loc3_)
               {
                  break;
               }
            }
            this.m_room = param1.GetBehaviourByClass(RoomBehaviour) as RoomBehaviour;
            break;
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            m_person.SetAnimation("PersonClean");
         }
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         if(_loc4_)
         {
            §§push(this.m_room);
            §§push(param1);
            if(!_loc5_)
            {
               §§push(§§pop() * (m_person as CleanerBehaviour).GetCleanSpeed());
            }
            §§pop().AddCleanness(§§pop());
         }
         var _loc2_:Number = m_person.GetEntity().GetX();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     while(true)
                     {
                        if(!_loc5_)
                        {
                           §§push(isNaN(this.m_targetCleanPos));
                           if(_loc5_ && Boolean(this))
                           {
                              break loop1;
                           }
                           var _temp_5:* = §§pop();
                           §§push(_temp_5);
                           if(!_temp_5)
                           {
                              if(_loc5_ && Boolean(param1))
                              {
                                 break loop1;
                              }
                              §§pop();
                              if(!_loc4_)
                              {
                                 break;
                              }
                              §§push(_loc2_);
                              if(!_loc4_)
                              {
                                 break loop4;
                              }
                              §§push(this.m_targetCleanPos);
                              if(_loc5_ && Boolean(_loc3_))
                              {
                                 break loop3;
                              }
                              §§push(§§pop() == §§pop());
                              if(!_loc4_)
                              {
                                 break loop1;
                              }
                           }
                           if(!§§pop())
                           {
                              break loop0;
                           }
                           if(!(_loc5_ && Boolean(param1)))
                           {
                              this.m_targetCleanPos = this.m_room.GetEntity().GetX() + Utils.Random(20,this.m_room.GetEntity().GetGraphic().GetLocalBounds().width - 20);
                           }
                        }
                        §§push(this.m_targetCleanPos);
                        if(!_loc5_)
                        {
                           break loop4;
                        }
                        §§goto(addr012b);
                     }
                     §§goto(addr00fd);
                  }
                  §§push(_loc2_);
                  break;
               }
               §§push(§§pop() > §§pop());
               break;
            }
            if(§§pop())
            {
               m_person.LookRight();
               if(!_loc5_)
               {
                  addr00fd:
               }
               break;
            }
            m_person.LookLeft();
            break;
         }
         addr012b:
         §§push(Utils);
         §§push(_loc2_);
         §§push(this.m_targetCleanPos);
         §§push(param1);
         if(_loc4_ || Boolean(this))
         {
            §§push(§§pop() * 70);
         }
         §§push(§§pop().AdvanceNumber(§§pop(),§§pop(),§§pop()));
         if(!_loc5_)
         {
            §§push(Number(§§pop()));
         }
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc5_)
            {
               m_person.GetEntity().SetX(_loc3_);
               if(_loc4_ || Boolean(param1))
               {
                  if(this.m_room.GetCleanness() < 99)
                  {
                     §§push(StrategyResult.ACTIVE);
                     if(!_loc5_)
                     {
                        §§push(int(§§pop()));
                     }
                     break;
                  }
               }
            }
            §§push(StrategyResult.FINISHED);
            if(!_loc5_)
            {
               §§push(int(§§pop()));
               if(_loc4_ || Boolean(_loc3_))
               {
               }
            }
            break;
         }
         return §§pop();
      }
   }
}

