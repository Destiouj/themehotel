package HotelCommon.Tutorial.Tips
{
   import FGKit.World.Entity;
   import Hotel.Objects.Tip_06;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.ReceptionBehaviour;
   
   public class EmptyReceptionTutorialItem extends ProblemTutorialItem
   {
      
      public function EmptyReceptionTutorialItem(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(_loc3_))
         {
            super(param1);
         }
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tip_06;
      }
      
      override protected function GetTimeout() : Number
      {
         return 50;
      }
      
      override protected function HasProblem() : Boolean
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc1_:Entity = null;
         var _loc2_:int = 0;
         var _loc3_:* = m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Reception");
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!(_loc5_ || Boolean(this)))
               {
                  break;
               }
               if((_loc1_.GetBehaviourByClass(ReceptionBehaviour) as ReceptionBehaviour).GetReceptionist() == null)
               {
                  if(!_loc4_)
                  {
                     break;
                  }
               }
            }
            return false;
         }
         return true;
      }
   }
}

