package HotelCommon.Tutorial.Tips
{
   import FGKit.World.Entity;
   import Hotel.Objects.Tip_05;
   import HotelCommon.CafeBehaviour;
   import HotelCommon.HotelGameLogic;
   
   public class EmptyCafeTutorialItem extends ProblemTutorialItem
   {
      
      public function EmptyCafeTutorialItem(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            super(param1);
         }
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tip_05;
      }
      
      override protected function GetTimeout() : Number
      {
         return 50;
      }
      
      private function Check(param1:String) : Boolean
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:Entity = null;
         var _loc3_:int = 0;
         var _loc4_:* = m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName(param1);
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(_loc6_)
               {
                  §§push((_loc2_.GetBehaviourByClass(CafeBehaviour) as CafeBehaviour).HasWaiters());
                  if(!_loc6_)
                  {
                     break;
                  }
                  if(!§§pop())
                  {
                     if(!_loc5_)
                     {
                        §§push(true);
                        break;
                     }
                  }
               }
            }
            return false;
         }
         return §§pop();
      }
      
      override protected function HasProblem() : Boolean
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     if(_loc2_ || _loc1_)
                     {
                        var _temp_4:* = this.Check("Cafe");
                        §§push(_temp_4);
                        §§push(_temp_4);
                        if(!_loc2_)
                        {
                           break;
                        }
                        if(§§pop())
                        {
                           break loop2;
                        }
                        if(!(_loc2_ || Boolean(this)))
                        {
                           break loop1;
                        }
                        §§pop();
                        if(!(_loc2_ || Boolean(this)))
                        {
                           break loop0;
                        }
                     }
                     §§push(this.Check("RoofCafe"));
                     break loop2;
                  }
                  if(!§§pop())
                  {
                     if(_loc2_)
                     {
                        break loop1;
                     }
                  }
                  §§goto(addr007d);
               }
               var _temp_3:* = §§pop();
               §§push(_temp_3);
               §§push(_temp_3);
               break loop3;
            }
            §§pop();
            break;
         }
         addr007d:
         return this.Check("Restaurant");
      }
   }
}

