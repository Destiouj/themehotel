package HotelCommon.Tutorial
{
   import Hotel.Objects.Tutorial_09;
   import HotelCommon.GUI.StarsWindow;
   import HotelCommon.HotelGameLogic;
   
   public class ShowProgressTutorialItem extends TutorialItem
   {
      
      public function ShowProgressTutorialItem(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(param1))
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
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc2_)
               {
                  super.OnActivate();
                  if(!(_loc2_ || Boolean(this)))
                  {
                     break;
                  }
                  m_gui.close.visible = false;
                  if(_loc1_)
                  {
                     break loop0;
                  }
               }
               m_gui.field_02.visible = false;
               if(!(_loc1_ && Boolean(this)))
               {
                  break loop0;
               }
               break;
            }
            return;
         }
         m_gui.tutorial_text.gotoAndStop(1);
         break loop1;
      }
      
      override protected function GetGUIClass() : Class
      {
         return Tutorial_09;
      }
      
      override protected function Update(param1:Number) : Boolean
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               §§push(m_gameLogic.GetGUI().GetDialog() is StarsWindow);
               if(_loc3_)
               {
                  break;
               }
               if(§§pop())
               {
                  m_gui.close.visible = true;
                  m_gui.close_tut.visible = false;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     m_gui.field_01.visible = false;
                     m_gui.field_02.visible = true;
                     if(_loc2_)
                     {
                        m_gui.tutorial_text.gotoAndStop(2);
                     }
                  }
               }
            }
            return false;
         }
         return §§pop();
      }
   }
}

