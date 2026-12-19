package HotelCommon
{
   import FGKit.Utils;
   import FGKit.World.Behaviour;
   
   public class MainMenuGuestBehaviour extends Behaviour
   {
      
      private static const m_baseY:Number = 470;
      
      private static var s_count:int = 0;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(_loc1_ || Boolean(MainMenuGuestBehaviour))
      {
         m_baseY = 470;
         if(_loc1_ || Boolean(MainMenuGuestBehaviour))
         {
            s_count = 0;
         }
      }
      
      private var m_speed:Number;
      
      public function MainMenuGuestBehaviour()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super();
         }
      }
      
      public function Init() : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         GetEntity().SetScaleXY(1.6,1.6);
         GetEntity().SetY(475);
         this.m_speed = Utils.Random(100,150);
         while(true)
         {
            if(!_loc4_)
            {
               PersonAppearance.Randomize(GetEntity());
               GetEntity().SetLayer(Utils.RandomInt(100,500));
               if(_loc4_)
               {
                  break;
               }
            }
            GetEntity().GetGraphic().SetBoolPropertyValue("hasBag",true);
            var _loc1_:* = §§findproperty(s_count);
            §§push(_loc1_.s_count);
            if(!(_loc4_ && _loc3_))
            {
               §§push(§§pop() + 1);
            }
            var _loc2_:* = §§pop();
            if(!_loc4_)
            {
               _loc1_.s_count = _loc2_;
            }
            if(_loc3_)
            {
               §§push(s_count < 10);
               if(_loc3_)
               {
                  var _temp_3:* = §§pop();
                  §§push(_temp_3);
                  if(!_temp_3)
                  {
                     if(!(_loc4_ && Boolean(_loc1_)))
                     {
                        §§pop();
                        if(!(_loc3_ || _loc3_))
                        {
                           break;
                        }
                        §§push(Math.random() > 0.5);
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                     GetEntity().SetX(-20);
                     break;
                  }
                  addr013b:
                  GetEntity().GetGraphic().SetBoolPropertyValue("flip_x",true);
               }
               else
               {
                  GetEntity().SetX(GetEntity().GetWorld().GetWidth() + 20);
                  if(_loc3_)
                  {
                     §§push(this);
                     §§push(this.m_speed);
                     if(!_loc4_)
                     {
                        §§push(-§§pop());
                     }
                     §§pop().m_speed = §§pop();
                     §§goto(addr013b);
                  }
               }
               §§goto(addr014b);
            }
            break;
         }
         addr014b:
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:Number = GetEntity().GetX() + param1 * this.m_speed;
         while(true)
         {
            if(!_loc3_)
            {
               GetEntity().SetPositionXY(_loc2_,_loc2_ < 560 ? m_baseY : m_baseY - 5);
               if(!_loc4_)
               {
                  break;
               }
            }
            if(_loc2_ > GetEntity().GetWorld().GetWidth() + 20)
            {
               if(_loc4_)
               {
                  break;
               }
            }
            §§goto(addr008c);
         }
         GetEntity().RemoveFromWorld();
         addr008c:
      }
   }
}

