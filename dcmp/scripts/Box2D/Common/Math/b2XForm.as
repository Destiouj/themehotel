package Box2D.Common.Math
{
   public class b2XForm
   {
      
      public var position:b2Vec2;
      
      public var R:b2Mat22;
      
      public function b2XForm(param1:b2Vec2 = null, param2:b2Mat22 = null)
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(!(_loc4_ && _loc3_))
         {
            this.position = new b2Vec2();
         }
         this.R = new b2Mat22();
         super();
         if(param1)
         {
            this.position.SetV(param1);
            this.R.SetM(param2);
         }
      }
      
      public function Initialize(param1:b2Vec2, param2:b2Mat22) : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_ || Boolean(param1))
         {
            this.position.SetV(param1);
            if(_loc3_ || Boolean(param1))
            {
               this.R.SetM(param2);
            }
         }
      }
      
      public function SetIdentity() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && Boolean(this)))
            {
               this.position.SetZero();
               if(!_loc2_)
               {
                  break;
               }
            }
            this.R.SetIdentity();
            break;
         }
      }
      
      public function Set(param1:b2XForm) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.position.SetV(param1.position);
            if(!(_loc3_ && Boolean(param1)))
            {
               this.R.SetM(param1.R);
            }
         }
      }
   }
}

