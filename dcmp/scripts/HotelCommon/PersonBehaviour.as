package HotelCommon
{
   import FGKit.World.Behaviour;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.StrategyResult;
   
   public class PersonBehaviour extends Behaviour
   {
      
      private var m_currentStrategy:PersonStrategy;
      
      public function PersonBehaviour()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            super();
         }
      }
      
      protected function ChooseStrategy() : PersonStrategy
      {
         return null;
      }
      
      override public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(_loc3_))
         {
            loop0:
            while(true)
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_currentStrategy);
                     if(!_loc3_)
                     {
                        §§push(§§pop() == null);
                        if(_loc3_)
                        {
                           break;
                        }
                        var _temp_2:* = §§pop();
                        §§push(_temp_2);
                        if(_temp_2)
                        {
                           break;
                        }
                        if(!(_loc2_ || Boolean(param1)))
                        {
                           break loop1;
                        }
                        §§pop();
                        if(!_loc2_)
                        {
                           break loop0;
                        }
                        §§push(this.m_currentStrategy);
                     }
                     §§push(§§pop().Update(param1) == StrategyResult.ACTIVE);
                     if(_loc2_)
                     {
                        break loop1;
                     }
                     break;
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                        if(GetEntity().GetWorld() != null)
                        {
                           if(!_loc3_)
                           {
                              this.m_currentStrategy = this.ChooseStrategy();
                              if(!_loc2_)
                              {
                                 break loop0;
                              }
                           }
                           this.InitStrategy(this.m_currentStrategy);
                        }
                     }
                  }
                  break loop0;
               }
               §§push(!§§pop());
               break loop2;
            }
         }
         break loop0;
      }
      
      public function InitStrategy(param1:PersonStrategy) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(this)))
         {
            param1.SetPerson(this);
            if(!(_loc2_ && _loc3_))
            {
               param1.Init();
            }
         }
      }
      
      public function GetCurrentStrategy() : PersonStrategy
      {
         return this.m_currentStrategy;
      }
      
      public function GetMyFloor() : int
      {
         return this.GetWorldQuery().GetEntityFloor(GetEntity());
      }
      
      public function GetGameLogic() : HotelGameLogic
      {
         return GetEntity().GetWorld().GetObjectPropertyValue("gameLogic") as HotelGameLogic;
      }
      
      public function GetWorldQuery() : WorldQuery
      {
         return this.GetGameLogic().GetWorldQuery();
      }
      
      public function AdjustToFloor() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         §§push(this.GetWorldQuery().GetFloorByPosition(GetEntity().GetY()));
         if(_loc2_ || _loc2_)
         {
            §§push(int(§§pop()));
         }
         var _loc1_:* = §§pop();
         if(!(_loc3_ && Boolean(this)))
         {
            GetEntity().SetY(this.GetWorldQuery().GetPositionByFloor(_loc1_) - Config.personFloorShift);
         }
      }
      
      public function Disappear() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && Boolean(this)))
         {
            GetEntity().RemoveFromWorld();
         }
      }
      
      public function OnBeforeSave() : void
      {
      }
      
      public function OnAfterLoad() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            this.AdjustToFloor();
         }
      }
      
      public function SetAnimation(param1:String, param2:Boolean = true) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc3_ && _loc3_))
            {
               GetEntity().GetGraphic().SetStringPropertyValue("movieClip",param1);
               if(!(_loc4_ || _loc3_))
               {
                  break;
               }
            }
            GetEntity().GetGraphic().SetBoolPropertyValue("cyclic",param2);
            break;
         }
      }
      
      public function LookRight() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(this)))
         {
            GetEntity().GetGraphic().SetBoolPropertyValue("flip_x",false);
         }
      }
      
      public function LookLeft() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_ || _loc2_)
         {
            GetEntity().GetGraphic().SetBoolPropertyValue("flip_x",true);
         }
      }
      
      public function GetWalkSpeed() : Number
      {
         return 150;
      }
   }
}

