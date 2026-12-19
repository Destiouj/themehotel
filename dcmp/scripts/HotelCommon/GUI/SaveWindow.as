package HotelCommon.GUI
{
   import Hotel.Objects.Save_Window;
   import HotelCommon.HotelGameLogic;
   import HotelCommon.ProgressManager;
   import flash.display.MovieClip;
   
   public class SaveWindow extends SaveLoadWindow
   {
      
      private var m_gameLogic:HotelGameLogic;
      
      public function SaveWindow(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc2_)
         {
            super();
            if(_loc3_ || Boolean(param1))
            {
               this.m_gameLogic = param1;
            }
         }
      }
      
      override protected function CreateControls() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               super.CreateControls();
               if(!_loc1_)
               {
                  break;
               }
            }
            m_gui.title.text = "Save Game";
            break;
         }
      }
      
      override protected function OnSlotClicked(param1:int) : void
      {
         var slot:int;
         var pThis:SaveWindow;
         var doSave:Function;
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            §§push(§§newactivation());
            if(!_loc4_)
            {
               §§pop().§§slot[2] = null;
               loop1:
               while(true)
               {
                  while(true)
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(§§newactivation());
                        if(_loc4_)
                        {
                           break;
                        }
                        §§pop().§§slot[1] = param1;
                        if(!_loc3_)
                        {
                           break loop1;
                        }
                     }
                     §§push(§§newactivation());
                     if(!_loc4_)
                     {
                        §§pop().§§slot[2] = this;
                        §§push(§§newactivation());
                        if(_loc3_)
                        {
                           break;
                        }
                     }
                  }
                  §§pop().§§slot[3] = function():void
                  {
                     var _loc1_:Object = {};
                     m_gameLogic.Save(_loc1_);
                     ProgressManager.Instance().SaveGame(slot,_loc1_);
                     m_parent.PopDialog(pThis);
                  };
                  if(ProgressManager.Instance().GetSaves()[slot] != null)
                  {
                     break;
                  }
                  §§push(§§newactivation());
               }
               PushDialog(new YesNoWindow("This slot already contains a savegame. Overwrite it?",doSave,null));
               if(_loc4_ && Boolean(this))
               {
               }
               break;
            }
            §§pop().§§slot[3]();
            break;
         }
      }
      
      override protected function CreateGUI() : MovieClip
      {
         return new Save_Window();
      }
   }
}

