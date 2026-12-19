package Hotel
{
   import FGKit.Properties.ObjectWithProperties;
   import FGKit.Tracker.Tracker;
   import Hotel.Objects.Save_Load_Window;
   import HotelCommon.GUI.SaveLoadWindow;
   import HotelCommon.ProgressManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   public class LoadWindow extends SaveLoadWindow
   {
      
      public function LoadWindow()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
      
      override protected function CreateControls() : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:SimpleButton = null;
         while(true)
         {
            if(_loc5_)
            {
               super.CreateControls();
               if(!(_loc5_ || Boolean(_loc1_)))
               {
                  break;
               }
            }
            m_gui.title.text = "Load Game";
            break;
         }
         var _loc1_:Array = ProgressManager.Instance().GetSaves();
         var _loc2_:int = 0;
         while(true)
         {
            _loc3_ = m_gui.getChildByName("btn_0" + _loc2_) as SimpleButton;
            if(_loc5_ || Boolean(this))
            {
               if(_loc3_ == null)
               {
                  if(_loc5_)
                  {
                     break;
                  }
               }
               else
               {
                  _loc3_.mouseEnabled = _loc1_[_loc2_] != null;
                  if(_loc4_ && Boolean(_loc2_))
                  {
                     continue;
                  }
               }
            }
            _loc2_++;
         }
      }
      
      override protected function OnSlotClicked(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:ObjectWithProperties = new ObjectWithProperties();
         while(true)
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               Application.Instance().GetStateManager().SetCurrentState("level",{"loadSlot":param1});
               if(!(_loc4_ || _loc3_))
               {
                  break;
               }
            }
            Tracker.Message("Game loaded at slot " + param1);
            break;
         }
      }
      
      override protected function CreateGUI() : MovieClip
      {
         return new Save_Load_Window();
      }
   }
}

