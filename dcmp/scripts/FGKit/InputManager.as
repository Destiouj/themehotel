package FGKit
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.errors.IllegalOperationError;
   import flash.events.EventDispatcher;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   
   public class InputManager extends EventDispatcher
   {
      
      public static var ACTION_DOWN:int = 2;
      
      public static var ACTION_LEFT:int = 3;
      
      public static var ACTION_RIGHT:int = 4;
      
      public static var ACTION_RUN:int = 5;
      
      public static var ACTION_FIRE:int = 6;
      
      public static var ACTION_ACTIVATED:String = "actionActivated";
      
      public static var ACTION_DEACTIVATED:String = "actionDeactivated";
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      
      public static var ACTION_UP:int = 1;
      
      while(true)
      {
         if(!(_loc1_ && Boolean(InputManager)))
         {
            ACTION_DOWN = 2;
            if(_loc1_)
            {
               break;
            }
            ACTION_LEFT = 3;
            if(!_loc1_)
            {
               ACTION_RIGHT = 4;
            }
            ACTION_RUN = 5;
            ACTION_FIRE = 6;
            ACTION_ACTIVATED = "actionActivated";
            if(!_loc2_)
            {
               break;
            }
         }
         ACTION_DEACTIVATED = "actionDeactivated";
         break;
      }
      
      private var m_keyMap:Array;
      
      private var m_mouseAction:int = 0;
      
      private var m_root:DisplayObjectContainer;
      
      private var m_enabled:Boolean = true;
      
      protected var m_activeActions:Dictionary;
      
      public function InputManager()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            this.m_keyMap = new Array();
            if(!(_loc2_ && Boolean(_loc2_)))
            {
               this.m_activeActions = new Dictionary();
               if(_loc1_ || Boolean(this))
               {
                  super();
               }
            }
         }
      }
      
      public function Init(param1:DisplayObjectContainer) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(this.m_root != null)
         {
            if(_loc3_ || Boolean(this))
            {
               throw new IllegalOperationError("Input manager is already initialized");
            }
         }
         else
         {
            this.m_root = param1;
            while(true)
            {
               if(!(_loc2_ && _loc2_))
               {
                  param1.addEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown,false,0,true);
                  param1.addEventListener(KeyboardEvent.KEY_UP,this.OnKeyUp,false,0,true);
                  if(!_loc3_)
                  {
                     break;
                  }
               }
               param1.addEventListener(MouseEvent.MOUSE_DOWN,this.OnMouseDown,false,0,true);
               param1.addEventListener(MouseEvent.MOUSE_UP,this.OnMouseUp,false,0,true);
               break;
            }
         }
      }
      
      public function Uninit() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || Boolean(this))
            {
               this.m_root.removeEventListener(KeyboardEvent.KEY_DOWN,this.OnKeyDown);
               if(!_loc2_)
               {
                  break;
               }
               this.m_root.removeEventListener(KeyboardEvent.KEY_UP,this.OnKeyUp);
               if(!_loc1_)
               {
                  this.m_root.removeEventListener(MouseEvent.MOUSE_DOWN,this.OnMouseDown);
                  if(!_loc2_)
                  {
                     break;
                  }
               }
               this.m_root.removeEventListener(MouseEvent.MOUSE_UP,this.OnMouseUp);
               if(_loc1_)
               {
                  break;
               }
            }
            this.m_root = null;
            break;
         }
      }
      
      public function RegisterKeyboardAction(param1:int, param2:int) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            this.m_keyMap[param2] = param1;
         }
      }
      
      public function RegisterMouseAction(param1:int) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_)
         {
            this.m_mouseAction = param1;
         }
      }
      
      public function IsActionActive(param1:int) : Boolean
      {
         return this.m_activeActions[param1] > 0;
      }
      
      private function OnMouseDown(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:* = 0;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop3:
               while(true)
               {
                  while(true)
                  {
                     if(!_loc3_)
                     {
                        var _temp_4:* = this.m_enabled;
                        §§push(_temp_4);
                        §§push(_temp_4);
                        if(_loc3_ && Boolean(_loc2_))
                        {
                           break;
                        }
                        if(§§pop())
                        {
                           §§pop();
                           §§push(!(param1.target is SimpleButton));
                        }
                        if(!§§pop())
                        {
                           break loop3;
                        }
                        if(!(_loc4_ || Boolean(this)))
                        {
                           break loop1;
                        }
                        §§push(this.m_mouseAction);
                        if(!_loc4_)
                        {
                           break loop0;
                        }
                        §§push(int(§§pop()));
                        if(_loc3_ && _loc3_)
                        {
                           break loop0;
                        }
                        _loc2_ = §§pop();
                     }
                     §§push(_loc2_);
                     break loop0;
                  }
                  §§goto(addr0088);
               }
               §§goto(addr00c5);
            }
            this.m_activeActions[_loc2_] = 1;
            dispatchEvent(new ActionEvent(ACTION_ACTIVATED,_loc2_));
            break loop3;
         }
         while(true)
         {
            §§push(§§pop() != 0);
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               addr0088:
               §§push(§§pop() && this.m_activeActions[_loc2_] == 1);
            }
            §§push(!§§pop());
            break;
         }
         if(§§pop())
         {
            break loop1;
         }
         addr00c5:
      }
      
      private function OnMouseUp(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:* = 0;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     if(!this.m_enabled)
                     {
                        break;
                     }
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        §§push(this.m_mouseAction);
                        if(_loc3_ && Boolean(_loc2_))
                        {
                           break loop1;
                        }
                        §§push(int(§§pop()));
                        if(_loc3_)
                        {
                           break loop1;
                        }
                        _loc2_ = §§pop();
                        if(!_loc4_)
                        {
                           break loop0;
                        }
                     }
                  }
                  §§push(_loc2_);
                  break loop1;
               }
               §§goto(addr009e);
            }
            if(§§pop() != 0)
            {
               if(!_loc3_)
               {
                  break;
               }
            }
            break loop2;
         }
         this.m_activeActions[_loc2_] = 0;
         if(!_loc3_)
         {
            dispatchEvent(new ActionEvent(ACTION_DEACTIVATED,_loc2_));
         }
         addr009e:
      }
      
      private function OnKeyDown(param1:KeyboardEvent) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:* = 0;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               if(!_loc4_)
               {
                  while(true)
                  {
                     §§push(this.m_enabled);
                     if(!_loc4_)
                     {
                        if(!§§pop())
                        {
                           break loop1;
                        }
                        §§push(int(this.m_keyMap[param1.keyCode]));
                        if(!_loc4_)
                        {
                           _loc2_ = §§pop();
                           §§push(_loc2_);
                        }
                        §§push(§§pop() == 0);
                        if(_loc3_)
                        {
                           §§push(!§§pop());
                           if(_loc4_ && Boolean(_loc2_))
                           {
                              break;
                           }
                           var _temp_2:* = §§pop();
                           §§push(_temp_2);
                           if(!_temp_2)
                           {
                              break;
                           }
                           if(_loc4_ && Boolean(this))
                           {
                              break;
                           }
                        }
                     }
                     §§pop();
                     §§push(this.m_activeActions[_loc2_] == 1);
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(!§§pop());
                     }
                     break;
                  }
                  if(!§§pop())
                  {
                     break;
                  }
                  if(!(_loc3_ || Boolean(param1)))
                  {
                     break loop0;
                  }
               }
               this.m_activeActions[_loc2_] = 1;
               break loop0;
            }
            return;
         }
         dispatchEvent(new ActionEvent(ACTION_ACTIVATED,_loc2_));
         break loop1;
      }
      
      private function OnKeyUp(param1:KeyboardEvent) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:* = 0;
         loop0:
         while(true)
         {
            if(!(_loc4_ && _loc3_))
            {
               if(!this.m_enabled)
               {
                  break;
               }
               while(true)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(int(this.m_keyMap[param1.keyCode]));
                     if(!_loc3_)
                     {
                        break;
                     }
                     _loc2_ = §§pop();
                     if(_loc4_ && Boolean(_loc2_))
                     {
                        break loop0;
                     }
                  }
                  §§push(_loc2_);
                  break;
               }
               if(§§pop() == 0)
               {
                  break;
               }
               if(_loc4_)
               {
                  break;
               }
            }
            this.m_activeActions[_loc2_] = 0;
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               dispatchEvent(new ActionEvent(ACTION_DEACTIVATED,_loc2_));
            }
            break;
         }
      }
      
      public function SetEnabled(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || Boolean(this))
         {
            this.m_enabled = param1;
            while(true)
            {
               if(!(_loc2_ && param1))
               {
                  if(!param1)
                  {
                     break;
                  }
                  if(_loc2_ && _loc2_)
                  {
                     break;
                  }
               }
               this.m_activeActions = new Dictionary();
               break;
            }
         }
      }
   }
}

