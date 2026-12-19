package HotelCommon.Tutorial
{
   import FGKit.Tracker.Tracker;
   import FGKit.Utils;
   import HotelCommon.GUI.YesNoWindow;
   import HotelCommon.HotelGameLogic;
   import flash.display.MovieClip;
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.events.MouseEvent;
   
   public class TutorialItem
   {
      
      protected var m_gameLogic:HotelGameLogic;
      
      protected var m_gui:MovieClip;
      
      protected var m_clicked:Boolean = false;
      
      public function TutorialItem(param1:HotelGameLogic)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            super();
            if(!_loc2_)
            {
               this.m_gameLogic = param1;
            }
         }
      }
      
      public function WantsActivation() : Boolean
      {
         throw new IllegalOperationError();
      }
      
      protected function GetGUIClass() : Class
      {
         throw new IllegalOperationError();
      }
      
      protected function SkipTutorial() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            this.m_gameLogic.GetGUI().PushDialog(new YesNoWindow("Skip tutorial and continue building on your own?",this.DoSkipTutorial,null));
         }
      }
      
      public function ShowOnce() : Boolean
      {
         return true;
      }
      
      public function UpdateHidden(param1:Number) : void
      {
      }
      
      protected function DoSkipTutorial() : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         var _loc1_:int = 0;
         loop0:
         while(true)
         {
            if(_loc1_ >= Tutorial.m_firstStepsCount)
            {
               while(true)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     break loop0;
                  }
                  addr0087:
                  Tracker.Message("Tutorial skipped " + Utils.GetShortClassName(this));
                  break;
               }
               §§goto(addr0099);
            }
            this.m_gameLogic.GetGameStatus().shownTutorials[_loc1_] = true;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_++;
               if(!(_loc3_ || _loc3_))
               {
                  break;
               }
            }
         }
         this.m_clicked = true;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr0087);
         }
         addr0099:
      }
      
      public function OnActivate() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:MovieClip = null;
         this.m_gui = new (this.GetGUIClass())();
         if(_loc4_ || _loc3_)
         {
            while(true)
            {
               if(this.m_gui.close != null)
               {
                  this.m_gui.close.addEventListener(MouseEvent.CLICK,this.OnCloseClick,false,0,true);
                  if(!_loc4_)
                  {
                     break;
                  }
               }
               if(this.m_gui.close_tut == null)
               {
                  break;
               }
               if(_loc3_ && Boolean(_loc2_))
               {
                  break;
               }
               this.m_gui.close_tut.addEventListener(MouseEvent.CLICK,this.OnSkipClick,false,0,true);
               if(!(_loc3_ && _loc3_))
               {
                  break;
               }
            }
            this.m_gui.mouseEnabled = false;
         }
         var _loc1_:int = 0;
         loop0:
         while(_loc1_ < this.m_gui.numChildren)
         {
            _loc2_ = this.m_gui.getChildAt(_loc1_) as MovieClip;
            if(_loc4_ || Boolean(this))
            {
               if(_loc2_ != null)
               {
                  while(true)
                  {
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        _loc2_.mouseEnabled = false;
                        if(!_loc4_)
                        {
                           break;
                        }
                     }
                     _loc2_.mouseChildren = false;
                     if(!_loc3_)
                     {
                        break;
                     }
                     continue loop0;
                  }
               }
               _loc1_++;
            }
         }
         while(true)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               this.m_gameLogic.ShowTutorial(this.m_gui);
               if(_loc3_ && _loc3_)
               {
                  break;
               }
               this.m_clicked = false;
               if(!(_loc4_ || Boolean(_loc2_)))
               {
                  break;
               }
            }
            Tracker.Message("Tutorial shown " + Utils.GetShortClassName(this));
            break;
         }
      }
      
      private function OnSkipClick(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && Boolean(param1)))
         {
            this.SkipTutorial();
         }
      }
      
      private function OnCloseClick(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || Boolean(param1))
            {
               Tracker.Message("Tutorial closed " + Utils.GetShortClassName(this));
               if(_loc2_ && Boolean(this))
               {
                  break;
               }
            }
            this.m_clicked = true;
            break;
         }
      }
      
      public function OnDeactivate() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            this.m_gameLogic.HideTutorial();
            if(_loc1_)
            {
               this.m_gui = null;
            }
         }
      }
      
      protected function Update(param1:Number) : Boolean
      {
         throw new IllegalOperationError();
      }
      
      public function SUpdate(param1:Number) : Boolean
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(this.m_clicked);
                  if(!_loc3_)
                  {
                     break loop0;
                  }
                  §§push(Boolean(§§pop()));
                  if(!(_loc3_ || Boolean(param1)))
                  {
                     break loop0;
                  }
                  var _temp_4:* = §§pop();
                  §§push(_temp_4);
                  if(_temp_4)
                  {
                     break;
                  }
                  if(_loc2_ && _loc2_)
                  {
                     break loop0;
                  }
                  §§pop();
               }
               §§push(this.Update(param1));
               if(!(_loc2_ && Boolean(this)))
               {
                  break loop0;
               }
               break;
            }
            return §§pop();
         }
         §§push(Boolean(§§pop()));
         break loop1;
      }
   }
}

