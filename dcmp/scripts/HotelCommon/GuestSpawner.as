package HotelCommon
{
   import FGKit.Utils;
   import FGKit.World.Entity;
   
   public class GuestSpawner
   {
      
      private var m_gameLogic:HotelGameLogic;
      
      private var m_spawnTimer:Number = 0;
      
      public function GuestSpawner(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(param1)))
         {
            super();
            if(_loc3_ || _loc3_)
            {
               this.m_gameLogic = param1;
            }
         }
      }
      
      private function SpawnGuest() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Entity = new Entity(this.m_gameLogic.GetWorld().GetEntityTemplates().GetTemplateByFriendlyName("Guest"));
         while(true)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(_loc1_);
               §§push(Config.GetGuestAppearPosition(this.m_gameLogic));
               §§push(this.m_gameLogic.GetWorld().GetHeight() - Config.groundHeight);
               if(_loc2_ || Boolean(_loc1_))
               {
                  §§push(§§pop() - Config.personFloorShift);
               }
               §§pop().SetPositionXY(§§pop(),§§pop());
               if(_loc3_ && Boolean(this))
               {
                  break;
               }
               PersonAppearance.Randomize(_loc1_);
               if(!_loc3_)
               {
                  (_loc1_.GetBehaviourByClass(GuestBehaviour) as GuestBehaviour).RandomizeDesires();
                  if(_loc2_)
                  {
                     _loc1_.GetGraphic().SetBoolPropertyValue("hasBag",true);
                     if(!(_loc2_ || Boolean(this)))
                     {
                        break;
                     }
                  }
               }
            }
            this.m_gameLogic.GetWorld().AddEntity(_loc1_);
            break;
         }
      }
      
      public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         var _loc4_:* = NaN;
         if(!_loc5_)
         {
            §§push(this);
            §§push(this.m_spawnTimer);
            if(!_loc5_)
            {
               §§push(§§pop() - param1);
            }
            §§pop().m_spawnTimer = §§pop();
         }
         loop0:
         while(true)
         {
            §§push(this.m_spawnTimer);
            do
            {
               if(§§pop() > 0)
               {
                  break loop0;
               }
               loop2:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_gameLogic);
                     if(_loc6_ || Boolean(_loc3_))
                     {
                        §§push(§§pop().GetWorldQuery());
                        if(!_loc6_)
                        {
                           break;
                        }
                        §§push(§§pop().GetTotalGuestsCount());
                        if(!_loc6_)
                        {
                           break loop2;
                        }
                        §§push(int(§§pop()));
                        if(_loc5_ && Boolean(param1))
                        {
                           break loop2;
                        }
                        _loc2_ = §§pop();
                        §§push(this.m_gameLogic);
                     }
                     §§push(§§pop().GetWorldQuery());
                     break;
                  }
                  §§push(§§pop().GetTotalGuestRoomsCount());
                  if(!_loc5_)
                  {
                     §§push(int(§§pop()));
                     if(_loc6_)
                     {
                        break;
                     }
                  }
                  §§goto(addr009e);
               }
               _loc3_ = §§pop();
               if(!_loc5_)
               {
                  addr009e:
                  if(_loc2_ >= _loc3_)
                  {
                     this.m_spawnTimer = 2;
                     break loop0;
                  }
                  this.SpawnGuest();
               }
               §§push(this.CalcGuestInterval());
               if(_loc5_)
               {
                  break;
               }
               §§push(Number(§§pop()));
            }
            while(_loc5_);
            _loc4_ = §§pop();
            §§push(this);
            §§push(this.m_spawnTimer);
            if(_loc6_ || Boolean(param1))
            {
               §§push(§§pop() + _loc4_);
            }
            §§pop().m_spawnTimer = §§pop();
         }
      }
      
      public function CalcGuestInterval() : Number
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(this.m_gameLogic.GetWorldQuery().GetTotalGuestsCount());
         if(_loc4_)
         {
            §§push(int(§§pop()));
         }
         var _loc1_:* = §§pop();
         §§push(Config.GetGuestSpawnInterval(this.m_gameLogic.GetTargetGuestCount(),_loc1_));
         if(_loc4_ || Boolean(_loc2_))
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         §§push(Utils.Clamp(_loc2_,0.1,20));
         if(!_loc3_)
         {
            return §§pop() * Utils.Random(0.7,1.4);
         }
      }
   }
}

