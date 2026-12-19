package HotelCommon.GUI
{
   import FGKit.Utils;
   import HotelCommon.ProgressManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.errors.IllegalOperationError;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   
   public class SaveLoadWindow extends Window
   {
      
      protected var m_gui:MovieClip;
      
      public function SaveLoadWindow()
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
         §§push(false);
         var _loc10_:Boolean = true;
         var _loc11_:* = §§pop();
         var _loc3_:TextField = null;
         var _loc4_:MovieClip = null;
         var _loc5_:TextField = null;
         var _loc6_:TextField = null;
         var _loc7_:TextField = null;
         var _loc8_:Object = null;
         var _loc9_:Date = null;
         while(true)
         {
            if(_loc10_)
            {
               this.m_gui = this.CreateGUI();
               if(!(_loc10_ || Boolean(_loc1_)))
               {
                  break;
               }
            }
            this.m_gui.exit.addEventListener(MouseEvent.CLICK,DefaultCloseHandler,false,0,true);
            break;
         }
         var _loc1_:Array = ProgressManager.Instance().GetSaves();
         var _loc2_:int = 0;
         loop0:
         while(true)
         {
            _loc3_ = this.m_gui.getChildByName("name_0" + _loc2_) as TextField;
            _loc4_ = this.m_gui.getChildByName("stars_0" + _loc2_) as MovieClip;
            _loc5_ = this.m_gui.getChildByName("day_0" + _loc2_) as TextField;
            _loc6_ = this.m_gui.getChildByName("money_0" + _loc2_) as TextField;
            _loc7_ = this.m_gui.getChildByName("empty_0" + _loc2_) as TextField;
            while(true)
            {
               if(_loc3_ == null)
               {
                  if(_loc10_)
                  {
                     m_container.addChild(this.m_gui);
                     break loop0;
                  }
               }
               else if(_loc1_[_loc2_] != null)
               {
                  _loc8_ = _loc1_[_loc2_].metaData || {};
                  if(!_loc11_)
                  {
                     _loc3_.text = new String(_loc8_.saveName);
                     while(true)
                     {
                        if(!(_loc11_ && Boolean(this)))
                        {
                           _loc3_.mouseEnabled = false;
                           if(_loc11_)
                           {
                              break;
                           }
                        }
                        _loc4_.gotoAndStop(_loc8_.stars + 1);
                        if(!(_loc11_ && Boolean(_loc2_)))
                        {
                           _loc4_.mouseEnabled = false;
                           if(_loc10_ || Boolean(this))
                           {
                              break;
                           }
                        }
                     }
                     _loc4_.mouseChildren = false;
                  }
                  _loc9_ = new Date();
                  _loc9_.setTime(_loc8_.gameTime || 0);
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     _loc5_.text = Utils.FormatDate(_loc9_);
                     _loc5_.mouseEnabled = false;
                     if(!(_loc11_ && Boolean(_loc1_)))
                     {
                        _loc6_.text = "$" + int(_loc8_.money);
                        if(!(_loc10_ || Boolean(_loc3_)))
                        {
                           break;
                        }
                        _loc6_.mouseEnabled = false;
                     }
                  }
                  _loc7_.visible = false;
                  if(!(_loc10_ || Boolean(this)))
                  {
                     break;
                  }
               }
               else
               {
                  _loc3_.visible = false;
                  _loc4_.visible = false;
                  _loc6_.visible = false;
                  if(_loc11_)
                  {
                     break loop0;
                  }
                  _loc5_.visible = false;
                  _loc7_.mouseEnabled = false;
               }
               this.m_gui.getChildByName("btn_0" + _loc2_).addEventListener(MouseEvent.CLICK,this.OnButtonClicked,false,0,true);
               if(_loc10_)
               {
                  break;
               }
               continue loop0;
            }
            _loc2_++;
         }
      }
      
      private function OnButtonClicked(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc2_:String = (param1.target as SimpleButton).name;
         var _loc3_:int = int(_loc2_.charAt(_loc2_.length - 1));
         if(_loc5_ || Boolean(_loc3_))
         {
            this.OnSlotClicked(_loc3_);
         }
      }
      
      protected function OnSlotClicked(param1:int) : void
      {
      }
      
      override protected function DestroyControls() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            this.m_gui.parent.removeChild(this.m_gui);
            if(_loc2_)
            {
               this.m_gui = null;
            }
         }
      }
      
      protected function CreateGUI() : MovieClip
      {
         throw new IllegalOperationError();
      }
   }
}

