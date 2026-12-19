package HotelCommon.GUI
{
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   
   public class Window
   {
      
      protected var m_dialog:Window;
      
      protected var m_parent:Window;
      
      protected var m_container:DisplayObjectContainer;
      
      public function Window()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || _loc1_)
         {
            super();
         }
      }
      
      public function PushDialog(param1:Window) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               while(true)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this.m_dialog);
                     if(_loc2_)
                     {
                        break;
                     }
                     if(§§pop() == null)
                     {
                        if(!_loc3_)
                        {
                           break loop0;
                        }
                     }
                     else
                     {
                        §§goto(addr0084);
                        §§push(this.m_dialog);
                     }
                  }
                  this.m_dialog = param1;
                  if(_loc3_ || _loc2_)
                  {
                     break loop0;
                  }
                  §§goto(addr007c);
               }
               §§goto(addr0078);
            }
            return;
         }
         param1.m_parent = this;
         if(!_loc2_)
         {
            param1.m_container = this.m_container;
            §§push(this.m_dialog);
            if(_loc3_)
            {
               addr0078:
               §§pop().CreateControls();
               addr007c:
               break loop1;
            }
            addr0084:
            §§pop().PushDialog(param1);
         }
         break loop1;
      }
      
      public function SetDialog(param1:Window) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(param1))
         {
            while(true)
            {
               if(this.m_dialog != null)
               {
                  if(!(_loc3_ || Boolean(this)))
                  {
                     break;
                  }
                  this.PopDialog(this.m_dialog);
                  if(_loc2_ && _loc2_)
                  {
                     break;
                  }
               }
               this.PushDialog(param1);
               break;
            }
         }
      }
      
      public function PopDialog(param1:Window) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc2_ && _loc3_))
            {
               §§push(this.m_dialog);
               if(_loc3_)
               {
                  if(§§pop() == param1)
                  {
                     if(!_loc2_)
                     {
                        §§push(this.m_dialog);
                        if(!(_loc3_ || Boolean(param1)))
                        {
                           addr008c:
                           if(§§pop() != null)
                           {
                              if(!_loc2_)
                              {
                                 addr009a:
                                 this.m_dialog.PopDialog(param1);
                              }
                           }
                           break;
                        }
                        §§pop().Dispose();
                        if(!(_loc2_ && Boolean(param1)))
                        {
                           this.m_dialog = null;
                           if(!(_loc3_ || Boolean(param1)))
                           {
                              break;
                           }
                        }
                     }
                     addr0072:
                     break;
                  }
                  §§push(this.m_dialog);
                  if(!_loc2_)
                  {
                     §§goto(addr008c);
                  }
               }
               §§goto(addr009a);
            }
            §§goto(addr0072);
         }
      }
      
      public function Update(param1:Number) : void
      {
      }
      
      protected function DefaultCloseHandler(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_parent.PopDialog(this);
         }
      }
      
      public function GetParent() : Window
      {
         return this.m_parent;
      }
      
      public function InitAsRoot(param1:DisplayObjectContainer) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(_loc3_)))
         {
            this.m_container = param1;
            if(!(_loc3_ && Boolean(this)))
            {
               this.CreateControls();
            }
         }
      }
      
      public function DestroyAsRoot() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            this.Dispose();
         }
      }
      
      protected function CreateControls() : void
      {
      }
      
      protected function DestroyControls() : void
      {
      }
      
      public function HasDialog() : Boolean
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         §§push(this.m_dialog == null);
         if(!_loc1_)
         {
            return !§§pop();
         }
      }
      
      public function GetDialog() : Window
      {
         return this.m_dialog;
      }
      
      private function Dispose() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            this.DestroyControls();
            if(_loc1_ || _loc1_)
            {
               loop0:
               while(true)
               {
                  while(true)
                  {
                     §§push(this.m_dialog);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        if(§§pop() == null)
                        {
                           break;
                        }
                        if(!_loc1_)
                        {
                           break loop0;
                        }
                        §§push(this.m_dialog);
                     }
                     §§pop().Dispose();
                     if(!(_loc2_ && Boolean(_loc2_)))
                     {
                        this.m_dialog = null;
                        if(_loc1_)
                        {
                           break;
                        }
                        break loop0;
                     }
                     break;
                  }
                  this.m_parent = null;
                  break;
               }
            }
         }
         break loop0;
      }
   }
}

