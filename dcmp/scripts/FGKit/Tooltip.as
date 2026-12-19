package FGKit
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   
   public class Tooltip
   {
      
      private var m_tooltip:DisplayObject;
      
      private var m_parent:DisplayObject;
      
      private var m_displayTimer:Number = 0;
      
      private var m_timeOut:Number;
      
      public function Tooltip(param1:MovieClip, param2:DisplayObject, param3:Number = 0.3)
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         super();
         this.m_tooltip = param1;
         this.m_parent = param2;
         this.m_parent.addEventListener(MouseEvent.MOUSE_OVER,this.OnParentMouseOver,false,0,false);
         while(true)
         {
            if(_loc4_)
            {
               this.m_parent.addEventListener(MouseEvent.MOUSE_OUT,this.OnParentMouseOut,false,0,true);
               this.m_parent.addEventListener(MouseEvent.MOUSE_MOVE,this.OnParentMouseMove,false,0,true);
               this.m_parent.addEventListener(Event.REMOVED_FROM_STAGE,this.OnParentRemoved,false,0,true);
               this.m_timeOut = param3;
               param1.mouseEnabled = false;
               if(!_loc4_)
               {
                  break;
               }
            }
            param1.mouseChildren = false;
            break;
         }
      }
      
      private function OnParentRemoved(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(param1))
         {
            this.Hide();
         }
      }
      
      private function OnParentMouseMove(param1:MouseEvent) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(_loc3_))
         {
            this.m_displayTimer = 0;
         }
      }
      
      private function OnParentMouseOver(param1:MouseEvent) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!(_loc2_ && _loc2_))
         {
            MainTimer.Instance().AddHandler(this);
         }
      }
      
      private function OnParentMouseOut(param1:MouseEvent) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || _loc2_)
         {
            this.Hide();
         }
      }
      
      private function Hide() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         loop0:
         while(true)
         {
            if(!(_loc2_ && Boolean(_loc2_)))
            {
               while(true)
               {
                  if(this.m_tooltip.parent != null)
                  {
                     if(!_loc2_)
                     {
                        this.m_tooltip.parent.removeChild(this.m_tooltip);
                        if(_loc2_)
                        {
                           break;
                        }
                     }
                  }
                  this.m_displayTimer = 0;
                  if(_loc1_ || _loc1_)
                  {
                     break;
                  }
                  break loop0;
               }
            }
            MainTimer.Instance().RemoveHandler(this);
            break;
         }
      }
      
      public function OnMainTimer(param1:Number) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:Point = null;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc3_ || Boolean(this))
               {
                  if(this.m_tooltip.parent != null)
                  {
                     break;
                  }
                  if(_loc4_ && _loc3_)
                  {
                     break loop0;
                  }
                  §§push(this);
                  §§push(this.m_displayTimer);
                  if(!_loc4_)
                  {
                     §§push(§§pop() + param1);
                  }
                  §§pop().m_displayTimer = §§pop();
                  if(!(_loc3_ || _loc3_))
                  {
                     break loop0;
                  }
                  if(this.m_displayTimer <= this.m_timeOut)
                  {
                     break;
                  }
                  if(_loc4_ && Boolean(param1))
                  {
                     break loop0;
                  }
               }
               this.m_parent.stage.addChild(this.m_tooltip);
               break loop0;
            }
            return;
         }
         _loc2_ = Utils.GetAbsolutePosition(this.m_parent);
         if(_loc3_ || Boolean(_loc2_))
         {
            this.m_tooltip.x = _loc2_.x;
            if(!_loc3_)
            {
               break loop1;
            }
         }
         this.m_tooltip.y = _loc2_.y;
         break loop1;
      }
   }
}

