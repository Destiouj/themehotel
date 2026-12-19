package HotelCommon.Tutorial
{
   import Hotel.Objects.Tutorial_06;
   import HotelCommon.HotelGameLogic;
   
   public class HireWaiterTutorialItem extends TutorialItem
   {
      
      public function HireWaiterTutorialItem(param1:HotelGameLogic)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(this)))
         {
            super(param1);
         }
      }
      
      override public function WantsActivation() : Boolean
      {
         return true;
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tutorial_06;
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         return m_gameLogic.GetWorldQuery().GetEntitiesByTemplateName("Waiter").length > 0;
      }
   }
}

