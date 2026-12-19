package HotelCommon.Tutorial
{
   import Hotel.Objects.Tutorial_00;
   import HotelCommon.HotelGameLogic;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class WelcomeTutorialItem extends TutorialItem
   {
      
      public function WelcomeTutorialItem(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            super(param1);
         }
      }
      
      override public function WantsActivation() : Boolean
      {
         return true;
      }
      
      override public function OnActivate() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               super.OnActivate();
               if(!_loc2_)
               {
                  break;
               }
            }
            m_gui.ok.addEventListener(MouseEvent.CLICK,this.OnOkClick,false,0,true);
            break;
         }
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tutorial_00;
      }
      
      private function OnOkClick(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            m_clicked = true;
         }
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         return false;
      }
   }
}

