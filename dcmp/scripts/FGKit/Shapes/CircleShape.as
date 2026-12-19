package FGKit.Shapes
{
   import Box2D.Collision.Shapes.b2CircleDef;
   import Box2D.Collision.Shapes.b2CircleShape;
   import Box2D.Collision.Shapes.b2Shape;
   import flash.geom.Rectangle;
   
   public class CircleShape extends Shape
   {
      
      private var m_b2Shapes:Vector.<b2Shape>;
      
      private var m_localBounds:Rectangle;
      
      public function CircleShape(param1:Number = 0)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:b2CircleDef = null;
         if(!_loc3_)
         {
            this.m_b2Shapes = new Vector.<b2Shape>();
            if(_loc4_)
            {
               this.m_localBounds = new Rectangle(Number.NaN);
               if(_loc4_)
               {
                  super();
               }
            }
         }
         _loc2_ = new b2CircleDef();
         while(true)
         {
            if(!_loc3_)
            {
               _loc2_.radius = param1;
               if(_loc3_)
               {
                  break;
               }
            }
            this.m_b2Shapes.push(new b2CircleShape(_loc2_));
            break;
         }
      }
      
      public function SetRadius(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc2_)
         {
            (this.m_b2Shapes[0] as b2CircleShape).m_radius = param1;
            if(!(_loc2_ && Boolean(param1)))
            {
               this.m_localBounds.left = Number.NaN;
            }
         }
      }
      
      public function GetRadius() : Number
      {
         return (this.m_b2Shapes[0] as b2CircleShape).m_radius;
      }
      
      override public function GetLocalBounds() : Rectangle
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:b2CircleShape = null;
         while(true)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!isNaN(this.m_localBounds.left))
               {
                  break;
               }
            }
            _loc1_ = this.m_b2Shapes[0] as b2CircleShape;
            if(_loc2_)
            {
               this.m_localBounds.left = -_loc1_.m_radius;
               if(_loc3_ && Boolean(this))
               {
                  break;
               }
               this.m_localBounds.top = -_loc1_.m_radius;
               if(_loc3_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            this.m_localBounds.right = _loc1_.m_radius;
            if(_loc2_)
            {
               this.m_localBounds.bottom = _loc1_.m_radius;
            }
            break;
         }
         return this.m_localBounds;
      }
      
      override public function GetB2Shapes() : Vector.<b2Shape>
      {
         return this.m_b2Shapes;
      }
      
      override public function Clone() : Shape
      {
         return new CircleShape(this.GetRadius());
      }
   }
}

