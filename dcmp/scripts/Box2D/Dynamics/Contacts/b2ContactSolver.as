package Box2D.Dynamics.Contacts
{
   import Box2D.Collision.*;
   import Box2D.Common.*;
   import Box2D.Common.Math.*;
   import Box2D.Dynamics.*;
   
   public class b2ContactSolver
   {
      
      public var m_step:b2TimeStep;
      
      public var m_allocator:*;
      
      public var m_constraints:Array;
      
      public var m_constraintCount:int;
      
      public function b2ContactSolver(param1:b2TimeStep, param2:Array, param3:int, param4:*)
      {
         var _temp_1:* = true;
         var _loc48_:Boolean = false;
         var _loc49_:Boolean = _temp_1;
         var _loc5_:b2Contact = null;
         var _loc6_:* = 0;
         var _loc7_:b2Vec2 = null;
         var _loc8_:b2Mat22 = null;
         var _loc10_:b2Body = null;
         var _loc11_:b2Body = null;
         var _loc12_:* = 0;
         var _loc13_:Array = null;
         var _loc14_:Number = NaN;
         var _loc15_:* = NaN;
         var _loc16_:* = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:* = NaN;
         var _loc20_:Number = NaN;
         var _loc21_:* = NaN;
         var _loc22_:* = 0;
         var _loc23_:b2Manifold = null;
         var _loc24_:* = NaN;
         var _loc25_:* = NaN;
         var _loc26_:b2ContactConstraint = null;
         var _loc27_:* = 0;
         var _loc28_:b2ManifoldPoint = null;
         var _loc29_:b2ContactConstraintPoint = null;
         var _loc30_:* = NaN;
         var _loc31_:* = NaN;
         var _loc32_:* = NaN;
         var _loc33_:* = NaN;
         var _loc34_:* = NaN;
         var _loc35_:* = NaN;
         var _loc36_:Number = NaN;
         var _loc37_:* = NaN;
         var _loc38_:Number = NaN;
         var _loc39_:* = NaN;
         var _loc40_:Number = NaN;
         var _loc41_:* = NaN;
         var _loc42_:* = NaN;
         var _loc43_:* = NaN;
         var _loc44_:* = NaN;
         var _loc45_:Number = NaN;
         var _loc46_:* = NaN;
         var _loc47_:* = NaN;
         this.m_step = new b2TimeStep();
         this.m_constraints = new Array();
         loop5:
         while(true)
         {
            while(true)
            {
               if(!(_loc48_ && Boolean(param3)))
               {
                  super();
                  §§push(this.m_step);
                  if(_loc48_ && Boolean(param1))
                  {
                     break loop5;
                  }
                  §§push(param1.dt);
                  if(_loc49_ || Boolean(param1))
                  {
                     §§pop().dt = §§pop();
                     if(!(_loc49_ || Boolean(param1)))
                     {
                        break;
                     }
                     §§push(this.m_step);
                     if(!_loc49_)
                     {
                        break loop5;
                     }
                     §§push(param1.inv_dt);
                  }
                  §§pop().inv_dt = §§pop();
               }
               §§push(this.m_step);
               break loop5;
            }
            _loc6_ = 0;
            §§goto(addr014a);
         }
         §§pop().maxIterations = param1.maxIterations;
         if(_loc49_)
         {
            this.m_allocator = param4;
            if(_loc49_ || Boolean(param3))
            {
               this.m_constraintCount = 0;
            }
            break loop6;
         }
         addr014a:
         loop0:
         while(true)
         {
            §§push(_loc6_);
            if(_loc48_)
            {
               break;
            }
            §§push(param3);
            if(_loc49_ || Boolean(param3))
            {
               loop7:
               while(true)
               {
                  loop8:
                  while(true)
                  {
                     if(§§pop() >= §§pop())
                     {
                        if(!(_loc49_ || Boolean(this)))
                        {
                           break loop7;
                        }
                        §§push(0);
                        if(_loc48_)
                        {
                           break;
                        }
                        _loc6_ = §§pop();
                        if(_loc48_)
                        {
                           break loop7;
                        }
                     }
                     else
                     {
                        §§push(param2);
                        if(!(_loc48_ && Boolean(param2)))
                        {
                           §§push(_loc6_);
                           if(!(_loc48_ && Boolean(param1)))
                           {
                              _loc5_ = §§pop()[§§pop()];
                              if(_loc49_ || Boolean(this))
                              {
                                 this.m_constraintCount += _loc5_.m_manifoldCount;
                                 if(_loc48_)
                                 {
                                    continue loop0;
                                 }
                              }
                              _loc6_++;
                              continue loop0;
                           }
                           addr01dd:
                           §§pop()[§§pop()] = new b2ContactConstraint();
                           if(_loc49_)
                           {
                              _loc6_++;
                              if(!(_loc49_ || Boolean(this)))
                              {
                                 break loop7;
                              }
                           }
                           while(true)
                           {
                              §§push(_loc6_);
                              if(_loc49_ || Boolean(param3))
                              {
                                 break loop0;
                              }
                              break loop8;
                           }
                           break loop7;
                           addr01fd:
                        }
                        addr01db:
                        §§goto(addr01dd);
                        §§push(_loc6_);
                     }
                     §§goto(addr01fd);
                  }
                  var _loc9_:* = §§pop();
                  if(_loc49_ || Boolean(param1))
                  {
                     loop9:
                     while(true)
                     {
                        §§push(0);
                        if(_loc49_ || Boolean(param1))
                        {
                           _loc6_ = §§pop();
                           if(_loc48_ && Boolean(param2))
                           {
                              break;
                           }
                           while(true)
                           {
                           }
                           break;
                           addr0c56:
                        }
                        if(§§pop() >= param3)
                        {
                           break;
                        }
                        _loc5_ = param2[_loc6_];
                        _loc10_ = _loc5_.m_shape1.m_body;
                        _loc11_ = _loc5_.m_shape2.m_body;
                        if(!_loc48_)
                        {
                           §§push(_loc5_.m_manifoldCount);
                           if(!(_loc48_ && Boolean(this)))
                           {
                              §§push(int(§§pop()));
                           }
                           _loc12_ = §§pop();
                        }
                        _loc13_ = _loc5_.GetManifolds();
                        if(_loc49_ || Boolean(param1))
                        {
                           §§push(_loc5_.m_friction);
                           if(_loc49_ || Boolean(param3))
                           {
                              _loc14_ = §§pop();
                              if(_loc49_ || Boolean(this))
                              {
                                 §§push(_loc5_.m_restitution);
                                 if(_loc49_)
                                 {
                                    §§push(Number(§§pop()));
                                    if(!(_loc48_ && Boolean(param1)))
                                    {
                                       _loc15_ = §§pop();
                                       if(_loc49_)
                                       {
                                          §§push(_loc10_.m_linearVelocity);
                                          if(_loc49_)
                                          {
                                             addr02f3:
                                             §§push(Number(§§pop().x));
                                             if(_loc49_ || Boolean(param3))
                                             {
                                                _loc16_ = §§pop();
                                                if(_loc49_)
                                                {
                                                   §§push(_loc10_.m_linearVelocity);
                                                   if(_loc49_)
                                                   {
                                                      addr0317:
                                                      _loc17_ = Number(§§pop().y);
                                                      addr0314:
                                                      if(_loc49_)
                                                      {
                                                         addr0332:
                                                         §§push(_loc11_.m_linearVelocity);
                                                         if(!_loc48_)
                                                         {
                                                            _loc18_ = Number(§§pop().x);
                                                            addr032e:
                                                            §§push(_loc11_.m_linearVelocity);
                                                         }
                                                         §§push(§§pop().y);
                                                         if(_loc49_)
                                                         {
                                                            §§push(Number(§§pop()));
                                                            if(_loc49_ || Boolean(param3))
                                                            {
                                                               addr0349:
                                                               _loc19_ = §§pop();
                                                               addr034b:
                                                               §§push(_loc10_.m_angularVelocity);
                                                            }
                                                            _loc20_ = §§pop();
                                                            if(!(_loc48_ && Boolean(this)))
                                                            {
                                                               addr0373:
                                                               addr0360:
                                                               §§push(_loc11_.m_angularVelocity);
                                                               if(_loc49_ || Boolean(param1))
                                                               {
                                                                  §§push(Number(§§pop()));
                                                               }
                                                               _loc21_ = §§pop();
                                                               §§push(0);
                                                               if(!(_loc48_ && Boolean(param1)))
                                                               {
                                                                  _loc22_ = §§pop();
                                                                  if(!(_loc48_ && Boolean(param3)))
                                                                  {
                                                                     addr0395:
                                                                     while(true)
                                                                     {
                                                                        addr0c48:
                                                                        if(_loc22_ >= _loc12_)
                                                                        {
                                                                           if(_loc49_)
                                                                           {
                                                                              _loc6_++;
                                                                           }
                                                                           §§goto(addr0c56);
                                                                        }
                                                                        loop10:
                                                                        while(true)
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              _loc23_ = _loc13_[_loc22_];
                                                                              §§push(_loc23_.normal);
                                                                              if(_loc49_)
                                                                              {
                                                                                 §§push(§§pop().x);
                                                                                 if(!(_loc49_ || Boolean(param1)))
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 §§push(Number(§§pop()));
                                                                                 if(_loc48_ && Boolean(param2))
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 _loc24_ = §§pop();
                                                                                 if(!_loc49_)
                                                                                 {
                                                                                    break loop10;
                                                                                 }
                                                                                 §§push(_loc23_.normal);
                                                                              }
                                                                              §§push(§§pop().y);
                                                                              if(_loc49_ || Boolean(param1))
                                                                              {
                                                                                 §§push(Number(§§pop()));
                                                                              }
                                                                              break;
                                                                           }
                                                                           _loc25_ = §§pop();
                                                                           break;
                                                                        }
                                                                        _loc26_ = this.m_constraints[_loc9_];
                                                                        _loc26_.body1 = _loc10_;
                                                                        _loc26_.body2 = _loc11_;
                                                                        _loc26_.manifold = _loc23_;
                                                                        if(_loc49_ || Boolean(param2))
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              §§push(_loc26_.normal);
                                                                              if(!_loc48_)
                                                                              {
                                                                                 §§push(_loc24_);
                                                                                 if(_loc48_)
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 §§pop().x = §§pop();
                                                                                 §§push(_loc26_.normal);
                                                                              }
                                                                              §§push(_loc25_);
                                                                              break;
                                                                           }
                                                                           §§pop().y = §§pop();
                                                                           _loc26_.pointCount = _loc23_.pointCount;
                                                                           _loc26_.friction = _loc14_;
                                                                           while(true)
                                                                           {
                                                                              if(_loc49_)
                                                                              {
                                                                                 _loc26_.restitution = _loc15_;
                                                                                 §§push(0);
                                                                                 if(!(_loc48_ && Boolean(param3)))
                                                                                 {
                                                                                    _loc27_ = §§pop();
                                                                                    if(!(_loc49_ || Boolean(param1)))
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    while(true)
                                                                                    {
                                                                                    }
                                                                                    break loop9;
                                                                                    addr0c1c:
                                                                                 }
                                                                                 if(§§pop() < _loc26_.pointCount)
                                                                                 {
                                                                                    _loc28_ = _loc23_.points[_loc27_];
                                                                                    _loc29_ = _loc26_.points[_loc27_];
                                                                                    _loc29_.normalImpulse = _loc28_.normalImpulse;
                                                                                    if(!(_loc48_ && Boolean(param1)))
                                                                                    {
                                                                                       _loc29_.tangentImpulse = _loc28_.tangentImpulse;
                                                                                       while(true)
                                                                                       {
                                                                                          if(!_loc48_)
                                                                                          {
                                                                                             addr04c2:
                                                                                             _loc29_.separation = _loc28_.separation;
                                                                                             if(!_loc48_)
                                                                                             {
                                                                                                _loc29_.positionImpulse = 0;
                                                                                                if(_loc49_ || Boolean(param2))
                                                                                                {
                                                                                                   _loc29_.localAnchor1.SetV(_loc28_.localPoint1);
                                                                                                   if(_loc49_)
                                                                                                   {
                                                                                                      _loc29_.localAnchor2.SetV(_loc28_.localPoint2);
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          _loc8_ = _loc10_.m_xf.R;
                                                                                          if(_loc49_ || Boolean(this))
                                                                                          {
                                                                                             §§push(_loc28_.localPoint1);
                                                                                             if(_loc49_)
                                                                                             {
                                                                                                §§push(§§pop().x);
                                                                                                §§push(_loc10_.m_sweep);
                                                                                                if(!(_loc48_ && Boolean(param3)))
                                                                                                {
                                                                                                   §§push(§§pop().localCenter);
                                                                                                   if(!(_loc48_ && Boolean(param3)))
                                                                                                   {
                                                                                                      §§push(§§pop().x);
                                                                                                      if(!_loc48_)
                                                                                                      {
                                                                                                         §§push(§§pop() - §§pop());
                                                                                                         if(_loc49_)
                                                                                                         {
                                                                                                            _loc32_ = Number(§§pop());
                                                                                                            addr0565:
                                                                                                            §§push(_loc28_.localPoint1.y);
                                                                                                            if(!(_loc48_ && Boolean(param2)))
                                                                                                            {
                                                                                                               addr057b:
                                                                                                               addr0579:
                                                                                                               §§push(§§pop() - _loc10_.m_sweep.localCenter.y);
                                                                                                            }
                                                                                                         }
                                                                                                         _loc33_ = Number(§§pop());
                                                                                                         if(_loc49_ || Boolean(param2))
                                                                                                         {
                                                                                                            §§push(_loc8_.col1);
                                                                                                            if(!(_loc48_ && Boolean(this)))
                                                                                                            {
                                                                                                               §§push(§§pop().x);
                                                                                                               §§push(_loc32_);
                                                                                                               if(_loc49_ || Boolean(param2))
                                                                                                               {
                                                                                                                  §§push(§§pop() * §§pop());
                                                                                                                  if(_loc49_)
                                                                                                                  {
                                                                                                                     §§push(_loc8_.col2);
                                                                                                                     if(!_loc48_)
                                                                                                                     {
                                                                                                                        §§push(§§pop().x);
                                                                                                                        §§push(_loc33_);
                                                                                                                        if(_loc49_ || Boolean(param3))
                                                                                                                        {
                                                                                                                           §§push(§§pop() * §§pop());
                                                                                                                           if(_loc49_ || Boolean(param3))
                                                                                                                           {
                                                                                                                              _loc30_ = §§pop() + §§pop();
                                                                                                                              addr05f1:
                                                                                                                              addr05ed:
                                                                                                                              §§push(_loc8_.col1.y * _loc32_);
                                                                                                                              if(_loc49_ || Boolean(param1))
                                                                                                                              {
                                                                                                                                 addr0606:
                                                                                                                                 addr0608:
                                                                                                                                 addr0604:
                                                                                                                                 addr060a:
                                                                                                                                 §§push(§§pop() + _loc8_.col2.y * _loc33_);
                                                                                                                                 if(!_loc48_)
                                                                                                                                 {
                                                                                                                                    _loc33_ = §§pop();
                                                                                                                                    §§push(Number(_loc30_));
                                                                                                                                 }
                                                                                                                              }
                                                                                                                              _loc32_ = §§pop();
                                                                                                                              if(_loc49_ || Boolean(param3))
                                                                                                                              {
                                                                                                                                 addr0634:
                                                                                                                                 _loc29_.r1.Set(_loc32_,_loc33_);
                                                                                                                              }
                                                                                                                              addr0640:
                                                                                                                              _loc8_ = _loc11_.m_xf.R;
                                                                                                                              §§push(_loc28_.localPoint2);
                                                                                                                              if(_loc49_ || Boolean(param3))
                                                                                                                              {
                                                                                                                                 §§push(§§pop().x);
                                                                                                                                 if(!(_loc48_ && Boolean(param1)))
                                                                                                                                 {
                                                                                                                                    §§push(_loc11_.m_sweep);
                                                                                                                                    if(_loc49_ || Boolean(this))
                                                                                                                                    {
                                                                                                                                       §§push(§§pop().localCenter);
                                                                                                                                       if(_loc49_)
                                                                                                                                       {
                                                                                                                                          §§push(§§pop().x);
                                                                                                                                          if(!_loc48_)
                                                                                                                                          {
                                                                                                                                             _loc34_ = §§pop() - §§pop();
                                                                                                                                             if(!_loc48_)
                                                                                                                                             {
                                                                                                                                                addr06a6:
                                                                                                                                                addr06a4:
                                                                                                                                                addr069e:
                                                                                                                                                §§push(_loc28_.localPoint2.y - _loc11_.m_sweep.localCenter.y);
                                                                                                                                                if(_loc49_ || Boolean(this))
                                                                                                                                                {
                                                                                                                                                   _loc35_ = §§pop();
                                                                                                                                                   §§push(_loc8_.col1);
                                                                                                                                                   if(!(_loc48_ && Boolean(param2)))
                                                                                                                                                   {
                                                                                                                                                      §§push(§§pop().x);
                                                                                                                                                      §§push(_loc34_);
                                                                                                                                                      if(!(_loc48_ && Boolean(this)))
                                                                                                                                                      {
                                                                                                                                                         addr06de:
                                                                                                                                                         §§push(§§pop() * §§pop());
                                                                                                                                                         §§push(_loc8_.col2);
                                                                                                                                                         if(_loc49_ || Boolean(param2))
                                                                                                                                                         {
                                                                                                                                                            §§push(§§pop().x);
                                                                                                                                                            if(!(_loc48_ && Boolean(this)))
                                                                                                                                                            {
                                                                                                                                                               §§push(_loc35_);
                                                                                                                                                               if(_loc49_ || Boolean(param1))
                                                                                                                                                               {
                                                                                                                                                                  §§push(§§pop() * §§pop());
                                                                                                                                                                  if(_loc49_ || Boolean(this))
                                                                                                                                                                  {
                                                                                                                                                                     _loc30_ = §§pop() + §§pop();
                                                                                                                                                                     addr0728:
                                                                                                                                                                     §§push(_loc8_.col1.y * _loc34_);
                                                                                                                                                                     if(!_loc48_)
                                                                                                                                                                     {
                                                                                                                                                                        addr0737:
                                                                                                                                                                        §§push(_loc8_.col2.y);
                                                                                                                                                                        if(_loc49_)
                                                                                                                                                                        {
                                                                                                                                                                           §§push(_loc35_);
                                                                                                                                                                           if(_loc49_ || Boolean(param3))
                                                                                                                                                                           {
                                                                                                                                                                              addr0750:
                                                                                                                                                                              §§push(§§pop() + §§pop() * §§pop());
                                                                                                                                                                              if(!_loc48_)
                                                                                                                                                                              {
                                                                                                                                                                                 _loc35_ = §§pop();
                                                                                                                                                                                 §§push(_loc30_);
                                                                                                                                                                                 if(_loc49_)
                                                                                                                                                                                 {
                                                                                                                                                                                    §§push(Number(§§pop()));
                                                                                                                                                                                    if(_loc49_)
                                                                                                                                                                                    {
                                                                                                                                                                                       _loc34_ = §§pop();
                                                                                                                                                                                       addr076b:
                                                                                                                                                                                       _loc29_.r2.Set(_loc34_,_loc35_);
                                                                                                                                                                                       if(_loc49_)
                                                                                                                                                                                       {
                                                                                                                                                                                          §§push(_loc32_ * _loc32_);
                                                                                                                                                                                          if(_loc49_)
                                                                                                                                                                                          {
                                                                                                                                                                                             §§push(_loc33_ * _loc33_);
                                                                                                                                                                                             if(_loc49_ || Boolean(param2))
                                                                                                                                                                                             {
                                                                                                                                                                                                addr079d:
                                                                                                                                                                                                _loc36_ = §§pop() + §§pop();
                                                                                                                                                                                                §§push(_loc34_ * _loc34_);
                                                                                                                                                                                                if(!_loc48_)
                                                                                                                                                                                                {
                                                                                                                                                                                                   §§push(_loc35_ * _loc35_);
                                                                                                                                                                                                   if(_loc49_)
                                                                                                                                                                                                   {
                                                                                                                                                                                                      §§push(§§pop() + §§pop());
                                                                                                                                                                                                      if(!_loc48_)
                                                                                                                                                                                                      {
                                                                                                                                                                                                         _loc37_ = §§pop();
                                                                                                                                                                                                         if(_loc49_ || Boolean(param1))
                                                                                                                                                                                                         {
                                                                                                                                                                                                            §§push(_loc32_ * _loc24_);
                                                                                                                                                                                                            if(_loc49_ || Boolean(param2))
                                                                                                                                                                                                            {
                                                                                                                                                                                                               §§push(_loc33_);
                                                                                                                                                                                                               if(!_loc48_)
                                                                                                                                                                                                               {
                                                                                                                                                                                                                  §§push(§§pop() + §§pop() * _loc25_);
                                                                                                                                                                                                                  if(_loc49_ || Boolean(param3))
                                                                                                                                                                                                                  {
                                                                                                                                                                                                                     _loc38_ = §§pop();
                                                                                                                                                                                                                     if(_loc49_)
                                                                                                                                                                                                                     {
                                                                                                                                                                                                                        §§push(_loc34_);
                                                                                                                                                                                                                        if(_loc49_)
                                                                                                                                                                                                                        {
                                                                                                                                                                                                                           addr080b:
                                                                                                                                                                                                                           §§push(_loc24_);
                                                                                                                                                                                                                           if(!_loc48_)
                                                                                                                                                                                                                           {
                                                                                                                                                                                                                              §§push(§§pop() * §§pop() + _loc35_ * _loc25_);
                                                                                                                                                                                                                              if(!_loc48_)
                                                                                                                                                                                                                              {
                                                                                                                                                                                                                                 §§push(Number(§§pop()));
                                                                                                                                                                                                                                 if(!_loc48_)
                                                                                                                                                                                                                                 {
                                                                                                                                                                                                                                    addr0827:
                                                                                                                                                                                                                                    _loc39_ = §§pop();
                                                                                                                                                                                                                                    addr0833:
                                                                                                                                                                                                                                    _loc40_ = _loc10_.m_invMass + _loc11_.m_invMass;
                                                                                                                                                                                                                                    §§push(_loc40_);
                                                                                                                                                                                                                                    if(!_loc48_)
                                                                                                                                                                                                                                    {
                                                                                                                                                                                                                                       addr083c:
                                                                                                                                                                                                                                       §§push(_loc10_.m_invI);
                                                                                                                                                                                                                                       if(!(_loc48_ && Boolean(param1)))
                                                                                                                                                                                                                                       {
                                                                                                                                                                                                                                          §§push(_loc36_);
                                                                                                                                                                                                                                          §§push(_loc38_);
                                                                                                                                                                                                                                          §§push(_loc38_);
                                                                                                                                                                                                                                          if(!_loc48_)
                                                                                                                                                                                                                                          {
                                                                                                                                                                                                                                             §§push(§§pop() * (§§pop() - §§pop() * §§pop()));
                                                                                                                                                                                                                                             if(!_loc48_)
                                                                                                                                                                                                                                             {
                                                                                                                                                                                                                                                §§push(_loc11_.m_invI);
                                                                                                                                                                                                                                                §§push(_loc37_);
                                                                                                                                                                                                                                                §§push(_loc39_);
                                                                                                                                                                                                                                                §§push(_loc39_);
                                                                                                                                                                                                                                                if(!(_loc48_ && Boolean(this)))
                                                                                                                                                                                                                                                {
                                                                                                                                                                                                                                                   §§push(§§pop() - §§pop() * §§pop());
                                                                                                                                                                                                                                                   if(_loc49_ || Boolean(param3))
                                                                                                                                                                                                                                                   {
                                                                                                                                                                                                                                                      §§push(§§pop() * §§pop());
                                                                                                                                                                                                                                                      if(_loc49_)
                                                                                                                                                                                                                                                      {
                                                                                                                                                                                                                                                         §§push(§§pop() + §§pop());
                                                                                                                                                                                                                                                         if(_loc49_)
                                                                                                                                                                                                                                                         {
                                                                                                                                                                                                                                                            addr0899:
                                                                                                                                                                                                                                                            §§push(§§pop() + §§pop());
                                                                                                                                                                                                                                                            if(!_loc48_)
                                                                                                                                                                                                                                                            {
                                                                                                                                                                                                                                                               _loc40_ = §§pop();
                                                                                                                                                                                                                                                               _loc29_.normalMass = 1 / _loc40_;
                                                                                                                                                                                                                                                               addr08ad:
                                                                                                                                                                                                                                                               §§push(_loc10_.m_mass);
                                                                                                                                                                                                                                                               if(!_loc48_)
                                                                                                                                                                                                                                                               {
                                                                                                                                                                                                                                                                  §§push(§§pop() * _loc10_.m_invMass);
                                                                                                                                                                                                                                                                  if(_loc49_)
                                                                                                                                                                                                                                                                  {
                                                                                                                                                                                                                                                                     §§push(_loc11_.m_mass);
                                                                                                                                                                                                                                                                     §§push(_loc11_.m_invMass);
                                                                                                                                                                                                                                                                     if(!_loc48_)
                                                                                                                                                                                                                                                                     {
                                                                                                                                                                                                                                                                        addr08d4:
                                                                                                                                                                                                                                                                        var _temp_64:* = §§pop() + §§pop() * §§pop();
                                                                                                                                                                                                                                                                        §§push(_temp_64);
                                                                                                                                                                                                                                                                        §§push(_temp_64);
                                                                                                                                                                                                                                                                        if(!_loc48_)
                                                                                                                                                                                                                                                                        {
                                                                                                                                                                                                                                                                           _loc41_ = §§pop();
                                                                                                                                                                                                                                                                           addr08de:
                                                                                                                                                                                                                                                                           §§push(_loc10_.m_mass);
                                                                                                                                                                                                                                                                           if(!(_loc48_ && Boolean(param1)))
                                                                                                                                                                                                                                                                           {
                                                                                                                                                                                                                                                                              addr08f5:
                                                                                                                                                                                                                                                                              §§push(§§pop() * _loc10_.m_invI);
                                                                                                                                                                                                                                                                              if(!(_loc48_ && Boolean(param2)))
                                                                                                                                                                                                                                                                              {
                                                                                                                                                                                                                                                                                 addr0904:
                                                                                                                                                                                                                                                                                 §§push(_loc36_);
                                                                                                                                                                                                                                                                                 if(_loc49_)
                                                                                                                                                                                                                                                                                 {
                                                                                                                                                                                                                                                                                    §§push(_loc38_);
                                                                                                                                                                                                                                                                                    if(_loc49_ || Boolean(this))
                                                                                                                                                                                                                                                                                    {
                                                                                                                                                                                                                                                                                       §§push(§§pop() * _loc38_);
                                                                                                                                                                                                                                                                                       if(_loc49_ || Boolean(this))
                                                                                                                                                                                                                                                                                       {
                                                                                                                                                                                                                                                                                          §§push(§§pop() * (§§pop() - §§pop()));
                                                                                                                                                                                                                                                                                          if(!(_loc48_ && Boolean(param2)))
                                                                                                                                                                                                                                                                                          {
                                                                                                                                                                                                                                                                                             addr0957:
                                                                                                                                                                                                                                                                                             §§push(_loc11_.m_mass);
                                                                                                                                                                                                                                                                                             if(_loc49_ || Boolean(param2))
                                                                                                                                                                                                                                                                                             {
                                                                                                                                                                                                                                                                                                addr0950:
                                                                                                                                                                                                                                                                                                §§push(§§pop() * _loc11_.m_invI);
                                                                                                                                                                                                                                                                                             }
                                                                                                                                                                                                                                                                                             §§push(_loc37_);
                                                                                                                                                                                                                                                                                             §§push(_loc39_);
                                                                                                                                                                                                                                                                                             if(_loc49_)
                                                                                                                                                                                                                                                                                             {
                                                                                                                                                                                                                                                                                                addr095f:
                                                                                                                                                                                                                                                                                                §§push(_loc39_);
                                                                                                                                                                                                                                                                                                if(!(_loc48_ && Boolean(param2)))
                                                                                                                                                                                                                                                                                                {
                                                                                                                                                                                                                                                                                                   addr096f:
                                                                                                                                                                                                                                                                                                   §§push(§§pop() - §§pop() * §§pop());
                                                                                                                                                                                                                                                                                                   if(_loc49_ || Boolean(param1))
                                                                                                                                                                                                                                                                                                   {
                                                                                                                                                                                                                                                                                                      _loc41_ = §§pop() + (§§pop() + §§pop() * §§pop());
                                                                                                                                                                                                                                                                                                      _loc29_.equalizedMass = 1 / _loc41_;
                                                                                                                                                                                                                                                                                                      if(_loc49_ || Boolean(param2))
                                                                                                                                                                                                                                                                                                      {
                                                                                                                                                                                                                                                                                                         addr099f:
                                                                                                                                                                                                                                                                                                         §§push(Number(_loc25_));
                                                                                                                                                                                                                                                                                                         if(_loc49_)
                                                                                                                                                                                                                                                                                                         {
                                                                                                                                                                                                                                                                                                            _loc42_ = §§pop();
                                                                                                                                                                                                                                                                                                            addr09aa:
                                                                                                                                                                                                                                                                                                            §§push(-_loc24_);
                                                                                                                                                                                                                                                                                                            if(!_loc48_)
                                                                                                                                                                                                                                                                                                            {
                                                                                                                                                                                                                                                                                                               addr09b2:
                                                                                                                                                                                                                                                                                                               _loc43_ = §§pop();
                                                                                                                                                                                                                                                                                                               if(!(_loc48_ && Boolean(param3)))
                                                                                                                                                                                                                                                                                                               {
                                                                                                                                                                                                                                                                                                                  §§push(_loc32_);
                                                                                                                                                                                                                                                                                                                  §§push(_loc42_);
                                                                                                                                                                                                                                                                                                                  if(!(_loc48_ && Boolean(param3)))
                                                                                                                                                                                                                                                                                                                  {
                                                                                                                                                                                                                                                                                                                     addr09d4:
                                                                                                                                                                                                                                                                                                                     §§push(§§pop() * §§pop());
                                                                                                                                                                                                                                                                                                                     if(!(_loc48_ && Boolean(this)))
                                                                                                                                                                                                                                                                                                                     {
                                                                                                                                                                                                                                                                                                                        §§push(_loc33_);
                                                                                                                                                                                                                                                                                                                        §§push(_loc43_);
                                                                                                                                                                                                                                                                                                                        if(_loc49_ || Boolean(param2))
                                                                                                                                                                                                                                                                                                                        {
                                                                                                                                                                                                                                                                                                                           §§push(§§pop() * §§pop());
                                                                                                                                                                                                                                                                                                                           if(_loc49_ || Boolean(this))
                                                                                                                                                                                                                                                                                                                           {
                                                                                                                                                                                                                                                                                                                              §§push(§§pop() + §§pop());
                                                                                                                                                                                                                                                                                                                              if(_loc49_)
                                                                                                                                                                                                                                                                                                                              {
                                                                                                                                                                                                                                                                                                                                 _loc44_ = §§pop();
                                                                                                                                                                                                                                                                                                                                 addr0a13:
                                                                                                                                                                                                                                                                                                                                 §§push(_loc34_ * _loc42_);
                                                                                                                                                                                                                                                                                                                                 §§push(_loc35_);
                                                                                                                                                                                                                                                                                                                                 if(_loc49_)
                                                                                                                                                                                                                                                                                                                                 {
                                                                                                                                                                                                                                                                                                                                    addr0a1d:
                                                                                                                                                                                                                                                                                                                                    _loc45_ = §§pop() + §§pop() * _loc43_;
                                                                                                                                                                                                                                                                                                                                    if(!_loc48_)
                                                                                                                                                                                                                                                                                                                                    {
                                                                                                                                                                                                                                                                                                                                       addr0a43:
                                                                                                                                                                                                                                                                                                                                       addr0a47:
                                                                                                                                                                                                                                                                                                                                       §§push(_loc10_.m_invMass + _loc11_.m_invMass);
                                                                                                                                                                                                                                                                                                                                       if(!(_loc48_ && Boolean(this)))
                                                                                                                                                                                                                                                                                                                                       {
                                                                                                                                                                                                                                                                                                                                          addr0a40:
                                                                                                                                                                                                                                                                                                                                          var _temp_80:* = Number(§§pop());
                                                                                                                                                                                                                                                                                                                                          addr0a41:
                                                                                                                                                                                                                                                                                                                                          _loc46_ = Number(§§pop());
                                                                                                                                                                                                                                                                                                                                          §§push(_loc46_);
                                                                                                                                                                                                                                                                                                                                       }
                                                                                                                                                                                                                                                                                                                                       §§push(_loc10_.m_invI);
                                                                                                                                                                                                                                                                                                                                       §§push(_loc36_);
                                                                                                                                                                                                                                                                                                                                       if(_loc49_)
                                                                                                                                                                                                                                                                                                                                       {
                                                                                                                                                                                                                                                                                                                                          addr0a51:
                                                                                                                                                                                                                                                                                                                                          addr0a4f:
                                                                                                                                                                                                                                                                                                                                          §§push(_loc44_);
                                                                                                                                                                                                                                                                                                                                          §§push(_loc44_);
                                                                                                                                                                                                                                                                                                                                          if(_loc49_)
                                                                                                                                                                                                                                                                                                                                          {
                                                                                                                                                                                                                                                                                                                                             addr0a5a:
                                                                                                                                                                                                                                                                                                                                             §§push(§§pop() * (§§pop() - §§pop() * §§pop()));
                                                                                                                                                                                                                                                                                                                                             §§push(_loc11_.m_invI);
                                                                                                                                                                                                                                                                                                                                             if(_loc49_ || Boolean(param1))
                                                                                                                                                                                                                                                                                                                                             {
                                                                                                                                                                                                                                                                                                                                                addr0a84:
                                                                                                                                                                                                                                                                                                                                                addr0a6e:
                                                                                                                                                                                                                                                                                                                                                §§push(_loc37_);
                                                                                                                                                                                                                                                                                                                                                if(!(_loc48_ && Boolean(param2)))
                                                                                                                                                                                                                                                                                                                                                {
                                                                                                                                                                                                                                                                                                                                                   addr0a80:
                                                                                                                                                                                                                                                                                                                                                   addr0a82:
                                                                                                                                                                                                                                                                                                                                                   addr0a83:
                                                                                                                                                                                                                                                                                                                                                   §§push(§§pop() - _loc45_ * _loc45_);
                                                                                                                                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                                                                                                                                §§push(§§pop() + §§pop() * §§pop());
                                                                                                                                                                                                                                                                                                                                                if(!_loc48_)
                                                                                                                                                                                                                                                                                                                                                {
                                                                                                                                                                                                                                                                                                                                                   §§push(§§pop() + §§pop());
                                                                                                                                                                                                                                                                                                                                                   if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                   {
                                                                                                                                                                                                                                                                                                                                                      _loc46_ = §§pop();
                                                                                                                                                                                                                                                                                                                                                      _loc29_.tangentMass = 1 / _loc46_;
                                                                                                                                                                                                                                                                                                                                                      if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                      {
                                                                                                                                                                                                                                                                                                                                                         addr0aa6:
                                                                                                                                                                                                                                                                                                                                                         _loc29_.velocityBias = 0;
                                                                                                                                                                                                                                                                                                                                                         if(!_loc48_)
                                                                                                                                                                                                                                                                                                                                                         {
                                                                                                                                                                                                                                                                                                                                                            addr0ab3:
                                                                                                                                                                                                                                                                                                                                                            §§push(_loc29_.separation);
                                                                                                                                                                                                                                                                                                                                                            if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                            {
                                                                                                                                                                                                                                                                                                                                                               addr0ac0:
                                                                                                                                                                                                                                                                                                                                                               if(§§pop() > 0)
                                                                                                                                                                                                                                                                                                                                                               {
                                                                                                                                                                                                                                                                                                                                                                  _loc29_.velocityBias = -60 * _loc29_.separation;
                                                                                                                                                                                                                                                                                                                                                               }
                                                                                                                                                                                                                                                                                                                                                               §§push(_loc18_);
                                                                                                                                                                                                                                                                                                                                                               if(!_loc48_)
                                                                                                                                                                                                                                                                                                                                                               {
                                                                                                                                                                                                                                                                                                                                                                  addr0adc:
                                                                                                                                                                                                                                                                                                                                                                  §§push(-_loc21_);
                                                                                                                                                                                                                                                                                                                                                                  §§push(_loc35_);
                                                                                                                                                                                                                                                                                                                                                                  if(!_loc48_)
                                                                                                                                                                                                                                                                                                                                                                  {
                                                                                                                                                                                                                                                                                                                                                                     addr0ae4:
                                                                                                                                                                                                                                                                                                                                                                     §§push(§§pop() + §§pop() * §§pop());
                                                                                                                                                                                                                                                                                                                                                                     §§push(_loc16_);
                                                                                                                                                                                                                                                                                                                                                                     if(!(_loc48_ && Boolean(this)))
                                                                                                                                                                                                                                                                                                                                                                     {
                                                                                                                                                                                                                                                                                                                                                                        §§push(§§pop() - §§pop());
                                                                                                                                                                                                                                                                                                                                                                        §§push(-_loc20_ * _loc33_);
                                                                                                                                                                                                                                                                                                                                                                     }
                                                                                                                                                                                                                                                                                                                                                                     §§push(§§pop() - §§pop());
                                                                                                                                                                                                                                                                                                                                                                     if(!_loc48_)
                                                                                                                                                                                                                                                                                                                                                                     {
                                                                                                                                                                                                                                                                                                                                                                        §§push(Number(§§pop()));
                                                                                                                                                                                                                                                                                                                                                                        if(!_loc48_)
                                                                                                                                                                                                                                                                                                                                                                        {
                                                                                                                                                                                                                                                                                                                                                                           _loc30_ = §§pop();
                                                                                                                                                                                                                                                                                                                                                                           addr0b0d:
                                                                                                                                                                                                                                                                                                                                                                           addr0b0f:
                                                                                                                                                                                                                                                                                                                                                                           addr0b11:
                                                                                                                                                                                                                                                                                                                                                                           §§push(_loc19_);
                                                                                                                                                                                                                                                                                                                                                                           §§push(_loc21_);
                                                                                                                                                                                                                                                                                                                                                                           §§push(_loc34_);
                                                                                                                                                                                                                                                                                                                                                                           if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                                           {
                                                                                                                                                                                                                                                                                                                                                                              §§push(§§pop() * §§pop());
                                                                                                                                                                                                                                                                                                                                                                              if(_loc49_ || Boolean(param1))
                                                                                                                                                                                                                                                                                                                                                                              {
                                                                                                                                                                                                                                                                                                                                                                                 addr0b28:
                                                                                                                                                                                                                                                                                                                                                                                 §§push(§§pop() + §§pop());
                                                                                                                                                                                                                                                                                                                                                                                 if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                                                 {
                                                                                                                                                                                                                                                                                                                                                                                    addr0b2f:
                                                                                                                                                                                                                                                                                                                                                                                    §§push(_loc17_);
                                                                                                                                                                                                                                                                                                                                                                                    if(_loc49_ || Boolean(this))
                                                                                                                                                                                                                                                                                                                                                                                    {
                                                                                                                                                                                                                                                                                                                                                                                       addr0b40:
                                                                                                                                                                                                                                                                                                                                                                                       addr0b3f:
                                                                                                                                                                                                                                                                                                                                                                                       §§push(§§pop() - §§pop());
                                                                                                                                                                                                                                                                                                                                                                                       §§push(_loc20_);
                                                                                                                                                                                                                                                                                                                                                                                       if(!(_loc48_ && Boolean(param2)))
                                                                                                                                                                                                                                                                                                                                                                                       {
                                                                                                                                                                                                                                                                                                                                                                                          addr0b50:
                                                                                                                                                                                                                                                                                                                                                                                          addr0b52:
                                                                                                                                                                                                                                                                                                                                                                                          §§push(§§pop() * _loc32_);
                                                                                                                                                                                                                                                                                                                                                                                          if(!_loc48_)
                                                                                                                                                                                                                                                                                                                                                                                          {
                                                                                                                                                                                                                                                                                                                                                                                             §§push(§§pop() - §§pop());
                                                                                                                                                                                                                                                                                                                                                                                             if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                                                             {
                                                                                                                                                                                                                                                                                                                                                                                                addr0b60:
                                                                                                                                                                                                                                                                                                                                                                                                §§push(Number(§§pop()));
                                                                                                                                                                                                                                                                                                                                                                                                if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                                                                {
                                                                                                                                                                                                                                                                                                                                                                                                   addr0b67:
                                                                                                                                                                                                                                                                                                                                                                                                   _loc31_ = §§pop();
                                                                                                                                                                                                                                                                                                                                                                                                   §§push(_loc26_.normal.x);
                                                                                                                                                                                                                                                                                                                                                                                                   if(!(_loc48_ && Boolean(param3)))
                                                                                                                                                                                                                                                                                                                                                                                                   {
                                                                                                                                                                                                                                                                                                                                                                                                      addr0b7d:
                                                                                                                                                                                                                                                                                                                                                                                                      addr0b8c:
                                                                                                                                                                                                                                                                                                                                                                                                      addr0b8f:
                                                                                                                                                                                                                                                                                                                                                                                                      addr0b8e:
                                                                                                                                                                                                                                                                                                                                                                                                      §§push(_loc30_);
                                                                                                                                                                                                                                                                                                                                                                                                      if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                                                                      {
                                                                                                                                                                                                                                                                                                                                                                                                         addr0b86:
                                                                                                                                                                                                                                                                                                                                                                                                         addr0b85:
                                                                                                                                                                                                                                                                                                                                                                                                         §§push(§§pop() * §§pop());
                                                                                                                                                                                                                                                                                                                                                                                                         §§push(_loc26_.normal.y);
                                                                                                                                                                                                                                                                                                                                                                                                      }
                                                                                                                                                                                                                                                                                                                                                                                                      §§push(§§pop() + §§pop() * _loc31_);
                                                                                                                                                                                                                                                                                                                                                                                                      if(!(_loc48_ && Boolean(param1)))
                                                                                                                                                                                                                                                                                                                                                                                                      {
                                                                                                                                                                                                                                                                                                                                                                                                         §§push(Number(§§pop()));
                                                                                                                                                                                                                                                                                                                                                                                                         if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                                                                         {
                                                                                                                                                                                                                                                                                                                                                                                                            var _temp_89:* = §§pop();
                                                                                                                                                                                                                                                                                                                                                                                                            §§push(_temp_89);
                                                                                                                                                                                                                                                                                                                                                                                                            §§push(_temp_89);
                                                                                                                                                                                                                                                                                                                                                                                                            if(!(_loc48_ && Boolean(param1)))
                                                                                                                                                                                                                                                                                                                                                                                                            {
                                                                                                                                                                                                                                                                                                                                                                                                               addr0bb4:
                                                                                                                                                                                                                                                                                                                                                                                                               _loc47_ = §§pop();
                                                                                                                                                                                                                                                                                                                                                                                                               if(!(_loc48_ && Boolean(this)))
                                                                                                                                                                                                                                                                                                                                                                                                               {
                                                                                                                                                                                                                                                                                                                                                                                                                  addr0bca:
                                                                                                                                                                                                                                                                                                                                                                                                                  addr0bc4:
                                                                                                                                                                                                                                                                                                                                                                                                                  addr0bc9:
                                                                                                                                                                                                                                                                                                                                                                                                                  if(§§pop() < -b2Settings.b2_velocityThreshold)
                                                                                                                                                                                                                                                                                                                                                                                                                  {
                                                                                                                                                                                                                                                                                                                                                                                                                     if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                                                                                     {
                                                                                                                                                                                                                                                                                                                                                                                                                        addr0bd4:
                                                                                                                                                                                                                                                                                                                                                                                                                        §§push(_loc29_);
                                                                                                                                                                                                                                                                                                                                                                                                                        §§push(_loc29_.velocityBias);
                                                                                                                                                                                                                                                                                                                                                                                                                        if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                                                                                        {
                                                                                                                                                                                                                                                                                                                                                                                                                           §§push(_loc26_.restitution);
                                                                                                                                                                                                                                                                                                                                                                                                                           if(!(_loc48_ && Boolean(param1)))
                                                                                                                                                                                                                                                                                                                                                                                                                           {
                                                                                                                                                                                                                                                                                                                                                                                                                              addr0c07:
                                                                                                                                                                                                                                                                                                                                                                                                                              §§push(-§§pop());
                                                                                                                                                                                                                                                                                                                                                                                                                              if(!(_loc48_ && Boolean(param2)))
                                                                                                                                                                                                                                                                                                                                                                                                                              {
                                                                                                                                                                                                                                                                                                                                                                                                                                 addr0c03:
                                                                                                                                                                                                                                                                                                                                                                                                                                 §§push(§§pop() * _loc47_);
                                                                                                                                                                                                                                                                                                                                                                                                                              }
                                                                                                                                                                                                                                                                                                                                                                                                                              §§pop().velocityBias = §§pop() + §§pop();
                                                                                                                                                                                                                                                                                                                                                                                                                              if(_loc49_)
                                                                                                                                                                                                                                                                                                                                                                                                                              {
                                                                                                                                                                                                                                                                                                                                                                                                                                 addr0c10:
                                                                                                                                                                                                                                                                                                                                                                                                                                 §§push(_loc27_);
                                                                                                                                                                                                                                                                                                                                                                                                                                 if(!_loc48_)
                                                                                                                                                                                                                                                                                                                                                                                                                                 {
                                                                                                                                                                                                                                                                                                                                                                                                                                    addr0c19:
                                                                                                                                                                                                                                                                                                                                                                                                                                    §§push(uint(§§pop() + 1));
                                                                                                                                                                                                                                                                                                                                                                                                                                 }
                                                                                                                                                                                                                                                                                                                                                                                                                                 _loc27_ = §§pop();
                                                                                                                                                                                                                                                                                                                                                                                                                              }
                                                                                                                                                                                                                                                                                                                                                                                                                              §§goto(addr0c1c);
                                                                                                                                                                                                                                                                                                                                                                                                                           }
                                                                                                                                                                                                                                                                                                                                                                                                                           §§goto(addr0c03);
                                                                                                                                                                                                                                                                                                                                                                                                                        }
                                                                                                                                                                                                                                                                                                                                                                                                                        §§goto(addr0c07);
                                                                                                                                                                                                                                                                                                                                                                                                                     }
                                                                                                                                                                                                                                                                                                                                                                                                                  }
                                                                                                                                                                                                                                                                                                                                                                                                                  §§goto(addr0c10);
                                                                                                                                                                                                                                                                                                                                                                                                               }
                                                                                                                                                                                                                                                                                                                                                                                                               §§goto(addr0c19);
                                                                                                                                                                                                                                                                                                                                                                                                            }
                                                                                                                                                                                                                                                                                                                                                                                                            §§goto(addr0bca);
                                                                                                                                                                                                                                                                                                                                                                                                         }
                                                                                                                                                                                                                                                                                                                                                                                                         §§goto(addr0bc4);
                                                                                                                                                                                                                                                                                                                                                                                                      }
                                                                                                                                                                                                                                                                                                                                                                                                      §§goto(addr0c19);
                                                                                                                                                                                                                                                                                                                                                                                                   }
                                                                                                                                                                                                                                                                                                                                                                                                   §§goto(addr0b86);
                                                                                                                                                                                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                                                                                                                                                                                §§goto(addr0b7d);
                                                                                                                                                                                                                                                                                                                                                                                             }
                                                                                                                                                                                                                                                                                                                                                                                             §§goto(addr0c19);
                                                                                                                                                                                                                                                                                                                                                                                          }
                                                                                                                                                                                                                                                                                                                                                                                          §§goto(addr0bc9);
                                                                                                                                                                                                                                                                                                                                                                                       }
                                                                                                                                                                                                                                                                                                                                                                                       §§goto(addr0b8c);
                                                                                                                                                                                                                                                                                                                                                                                    }
                                                                                                                                                                                                                                                                                                                                                                                    §§goto(addr0b8f);
                                                                                                                                                                                                                                                                                                                                                                                 }
                                                                                                                                                                                                                                                                                                                                                                                 §§goto(addr0c19);
                                                                                                                                                                                                                                                                                                                                                                              }
                                                                                                                                                                                                                                                                                                                                                                              §§goto(addr0b50);
                                                                                                                                                                                                                                                                                                                                                                           }
                                                                                                                                                                                                                                                                                                                                                                           §§goto(addr0b8e);
                                                                                                                                                                                                                                                                                                                                                                        }
                                                                                                                                                                                                                                                                                                                                                                        §§goto(addr0b86);
                                                                                                                                                                                                                                                                                                                                                                     }
                                                                                                                                                                                                                                                                                                                                                                     §§goto(addr0b40);
                                                                                                                                                                                                                                                                                                                                                                  }
                                                                                                                                                                                                                                                                                                                                                                  §§goto(addr0b8e);
                                                                                                                                                                                                                                                                                                                                                               }
                                                                                                                                                                                                                                                                                                                                                               §§goto(addr0c19);
                                                                                                                                                                                                                                                                                                                                                            }
                                                                                                                                                                                                                                                                                                                                                            §§goto(addr0b67);
                                                                                                                                                                                                                                                                                                                                                         }
                                                                                                                                                                                                                                                                                                                                                         §§goto(addr0b0d);
                                                                                                                                                                                                                                                                                                                                                      }
                                                                                                                                                                                                                                                                                                                                                      §§goto(addr0c1c);
                                                                                                                                                                                                                                                                                                                                                   }
                                                                                                                                                                                                                                                                                                                                                   §§goto(addr0b0f);
                                                                                                                                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                                                                                                                                §§goto(addr0b85);
                                                                                                                                                                                                                                                                                                                                             }
                                                                                                                                                                                                                                                                                                                                             §§goto(addr0b52);
                                                                                                                                                                                                                                                                                                                                          }
                                                                                                                                                                                                                                                                                                                                          §§goto(addr0a80);
                                                                                                                                                                                                                                                                                                                                       }
                                                                                                                                                                                                                                                                                                                                       §§goto(addr0ae4);
                                                                                                                                                                                                                                                                                                                                    }
                                                                                                                                                                                                                                                                                                                                    §§goto(addr0aa6);
                                                                                                                                                                                                                                                                                                                                 }
                                                                                                                                                                                                                                                                                                                                 §§goto(addr0b28);
                                                                                                                                                                                                                                                                                                                              }
                                                                                                                                                                                                                                                                                                                              §§goto(addr0bc4);
                                                                                                                                                                                                                                                                                                                           }
                                                                                                                                                                                                                                                                                                                           §§goto(addr0b3f);
                                                                                                                                                                                                                                                                                                                        }
                                                                                                                                                                                                                                                                                                                        §§goto(addr0b8e);
                                                                                                                                                                                                                                                                                                                     }
                                                                                                                                                                                                                                                                                                                     §§goto(addr0a43);
                                                                                                                                                                                                                                                                                                                  }
                                                                                                                                                                                                                                                                                                                  §§goto(addr0b8f);
                                                                                                                                                                                                                                                                                                               }
                                                                                                                                                                                                                                                                                                               §§goto(addr0ab3);
                                                                                                                                                                                                                                                                                                            }
                                                                                                                                                                                                                                                                                                            §§goto(addr0c19);
                                                                                                                                                                                                                                                                                                         }
                                                                                                                                                                                                                                                                                                         §§goto(addr0b86);
                                                                                                                                                                                                                                                                                                      }
                                                                                                                                                                                                                                                                                                      §§goto(addr0c1c);
                                                                                                                                                                                                                                                                                                   }
                                                                                                                                                                                                                                                                                                   §§goto(addr0a84);
                                                                                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                                                                                §§goto(addr0a82);
                                                                                                                                                                                                                                                                                             }
                                                                                                                                                                                                                                                                                             §§goto(addr0a83);
                                                                                                                                                                                                                                                                                          }
                                                                                                                                                                                                                                                                                          §§goto(addr0adc);
                                                                                                                                                                                                                                                                                       }
                                                                                                                                                                                                                                                                                       §§goto(addr0a51);
                                                                                                                                                                                                                                                                                    }
                                                                                                                                                                                                                                                                                    §§goto(addr0957);
                                                                                                                                                                                                                                                                                 }
                                                                                                                                                                                                                                                                                 §§goto(addr0a6e);
                                                                                                                                                                                                                                                                              }
                                                                                                                                                                                                                                                                              §§goto(addr0b11);
                                                                                                                                                                                                                                                                           }
                                                                                                                                                                                                                                                                           §§goto(addr0a47);
                                                                                                                                                                                                                                                                        }
                                                                                                                                                                                                                                                                        §§goto(addr09d4);
                                                                                                                                                                                                                                                                     }
                                                                                                                                                                                                                                                                     §§goto(addr0a4f);
                                                                                                                                                                                                                                                                  }
                                                                                                                                                                                                                                                                  §§goto(addr099f);
                                                                                                                                                                                                                                                               }
                                                                                                                                                                                                                                                               §§goto(addr08de);
                                                                                                                                                                                                                                                            }
                                                                                                                                                                                                                                                            §§goto(addr0b60);
                                                                                                                                                                                                                                                         }
                                                                                                                                                                                                                                                         §§goto(addr0b8f);
                                                                                                                                                                                                                                                      }
                                                                                                                                                                                                                                                      §§goto(addr0950);
                                                                                                                                                                                                                                                   }
                                                                                                                                                                                                                                                   §§goto(addr0a5a);
                                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                                §§goto(addr096f);
                                                                                                                                                                                                                                             }
                                                                                                                                                                                                                                             §§goto(addr0899);
                                                                                                                                                                                                                                          }
                                                                                                                                                                                                                                          §§goto(addr095f);
                                                                                                                                                                                                                                       }
                                                                                                                                                                                                                                       §§goto(addr0adc);
                                                                                                                                                                                                                                    }
                                                                                                                                                                                                                                    §§goto(addr0b60);
                                                                                                                                                                                                                                 }
                                                                                                                                                                                                                                 §§goto(addr08d4);
                                                                                                                                                                                                                              }
                                                                                                                                                                                                                              §§goto(addr0827);
                                                                                                                                                                                                                           }
                                                                                                                                                                                                                           §§goto(addr0ac0);
                                                                                                                                                                                                                        }
                                                                                                                                                                                                                        §§goto(addr09b2);
                                                                                                                                                                                                                     }
                                                                                                                                                                                                                     §§goto(addr08ad);
                                                                                                                                                                                                                  }
                                                                                                                                                                                                                  §§goto(addr0a13);
                                                                                                                                                                                                               }
                                                                                                                                                                                                               §§goto(addr0b50);
                                                                                                                                                                                                            }
                                                                                                                                                                                                            §§goto(addr09aa);
                                                                                                                                                                                                         }
                                                                                                                                                                                                         §§goto(addr0bd4);
                                                                                                                                                                                                      }
                                                                                                                                                                                                      §§goto(addr0b0f);
                                                                                                                                                                                                   }
                                                                                                                                                                                                   §§goto(addr0bb4);
                                                                                                                                                                                                }
                                                                                                                                                                                                §§goto(addr0b2f);
                                                                                                                                                                                             }
                                                                                                                                                                                             §§goto(addr0a41);
                                                                                                                                                                                          }
                                                                                                                                                                                          §§goto(addr083c);
                                                                                                                                                                                       }
                                                                                                                                                                                       §§goto(addr0c10);
                                                                                                                                                                                    }
                                                                                                                                                                                    §§goto(addr0b67);
                                                                                                                                                                                 }
                                                                                                                                                                                 §§goto(addr0833);
                                                                                                                                                                              }
                                                                                                                                                                              §§goto(addr080b);
                                                                                                                                                                           }
                                                                                                                                                                           §§goto(addr0a1d);
                                                                                                                                                                        }
                                                                                                                                                                        §§goto(addr0b28);
                                                                                                                                                                     }
                                                                                                                                                                     §§goto(addr0a13);
                                                                                                                                                                  }
                                                                                                                                                                  §§goto(addr0750);
                                                                                                                                                               }
                                                                                                                                                               §§goto(addr08f5);
                                                                                                                                                            }
                                                                                                                                                            §§goto(addr0899);
                                                                                                                                                         }
                                                                                                                                                         §§goto(addr0737);
                                                                                                                                                      }
                                                                                                                                                      §§goto(addr0904);
                                                                                                                                                   }
                                                                                                                                                   §§goto(addr0728);
                                                                                                                                                }
                                                                                                                                                §§goto(addr0a40);
                                                                                                                                             }
                                                                                                                                             §§goto(addr076b);
                                                                                                                                          }
                                                                                                                                          §§goto(addr06de);
                                                                                                                                       }
                                                                                                                                       §§goto(addr06a6);
                                                                                                                                    }
                                                                                                                                    §§goto(addr06a4);
                                                                                                                                 }
                                                                                                                                 §§goto(addr079d);
                                                                                                                              }
                                                                                                                              §§goto(addr069e);
                                                                                                                           }
                                                                                                                           §§goto(addr0606);
                                                                                                                        }
                                                                                                                        §§goto(addr0608);
                                                                                                                     }
                                                                                                                     §§goto(addr0604);
                                                                                                                  }
                                                                                                                  §§goto(addr060a);
                                                                                                               }
                                                                                                               §§goto(addr05f1);
                                                                                                            }
                                                                                                            §§goto(addr05ed);
                                                                                                         }
                                                                                                         §§goto(addr0640);
                                                                                                      }
                                                                                                      §§goto(addr05f1);
                                                                                                   }
                                                                                                   §§goto(addr057b);
                                                                                                }
                                                                                                §§goto(addr0579);
                                                                                             }
                                                                                             §§goto(addr0565);
                                                                                          }
                                                                                          §§goto(addr0634);
                                                                                       }
                                                                                       addr0c27:
                                                                                       if(_loc49_ || Boolean(param3))
                                                                                       {
                                                                                          addr0c35:
                                                                                          _loc9_++;
                                                                                       }
                                                                                       break;
                                                                                    }
                                                                                    §§goto(addr04c2);
                                                                                 }
                                                                                 §§goto(addr0c27);
                                                                              }
                                                                              §§goto(addr0c35);
                                                                           }
                                                                           _loc22_++;
                                                                        }
                                                                     }
                                                                     break;
                                                                  }
                                                                  §§goto(addr0c56);
                                                               }
                                                               §§goto(addr0c48);
                                                            }
                                                            §§goto(addr0395);
                                                         }
                                                         §§goto(addr0349);
                                                      }
                                                      §§goto(addr0c56);
                                                   }
                                                   §§goto(addr0332);
                                                }
                                                §§goto(addr032e);
                                             }
                                             §§goto(addr0317);
                                          }
                                          §§goto(addr0314);
                                       }
                                       §§goto(addr0c56);
                                    }
                                    §§goto(addr0373);
                                 }
                                 §§goto(addr02f3);
                              }
                              §§goto(addr034b);
                           }
                           §§goto(addr0349);
                        }
                        §§goto(addr0360);
                     }
                  }
                  return;
               }
               §§push(0);
               break loop8;
            }
            if(§§pop() >= §§pop())
            {
               break loop7;
            }
            §§goto(addr01db);
            §§push(this.m_constraints);
         }
         §§goto(addr0211);
      }
      
      public function InitVelocityConstraints(param1:b2TimeStep) : void
      {
         §§push(false);
         var _loc24_:Boolean = true;
         var _loc25_:* = §§pop();
         var _loc2_:b2Vec2 = null;
         var _loc3_:b2Vec2 = null;
         var _loc4_:b2Mat22 = null;
         var _loc6_:b2ContactConstraint = null;
         var _loc7_:b2Body = null;
         var _loc8_:b2Body = null;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:* = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:* = NaN;
         var _loc15_:* = NaN;
         var _loc16_:* = NaN;
         var _loc17_:Number = NaN;
         var _loc18_:* = 0;
         var _loc19_:* = 0;
         var _loc20_:b2ContactConstraintPoint = null;
         var _loc21_:* = NaN;
         var _loc22_:* = NaN;
         var _loc23_:b2ContactConstraintPoint = null;
         var _loc5_:int = 0;
         loop0:
         while(_loc5_ < this.m_constraintCount)
         {
            _loc6_ = this.m_constraints[_loc5_];
            _loc7_ = _loc6_.body1;
            _loc8_ = _loc6_.body2;
            if(!(_loc25_ && Boolean(_loc2_)))
            {
               _loc9_ = _loc7_.m_invMass;
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     loop5:
                     while(true)
                     {
                        loop7:
                        while(true)
                        {
                           loop8:
                           while(true)
                           {
                              loop9:
                              while(true)
                              {
                                 loop10:
                                 while(true)
                                 {
                                    if(!_loc25_)
                                    {
                                       _loc10_ = _loc7_.m_invI;
                                       if(_loc24_ || Boolean(_loc3_))
                                       {
                                          _loc11_ = _loc8_.m_invMass;
                                          if(_loc25_)
                                          {
                                             break loop9;
                                          }
                                          while(true)
                                          {
                                             §§push(_loc8_.m_invI);
                                             if(_loc24_ || Boolean(this))
                                             {
                                                _loc12_ = §§pop();
                                                if(!(_loc24_ || Boolean(this)))
                                                {
                                                   break loop8;
                                                }
                                                §§push(_loc6_.normal);
                                                if(_loc24_)
                                                {
                                                   _loc13_ = Number(§§pop().x);
                                                   if(_loc25_ && Boolean(this))
                                                   {
                                                      break;
                                                   }
                                                   §§push(_loc6_.normal);
                                                }
                                                §§push(§§pop().y);
                                             }
                                             while(true)
                                             {
                                                §§push(Number(§§pop()));
                                                if(!(_loc25_ && Boolean(_loc3_)))
                                                {
                                                   _loc14_ = §§pop();
                                                   §§push(Number(_loc14_));
                                                   if(_loc25_ && Boolean(_loc3_))
                                                   {
                                                      break;
                                                   }
                                                   _loc15_ = §§pop();
                                                   if(!_loc24_)
                                                   {
                                                      break loop10;
                                                   }
                                                   §§push(-_loc13_);
                                                }
                                                §§push(Number(§§pop()));
                                                break;
                                             }
                                             _loc16_ = §§pop();
                                             if(_loc24_)
                                             {
                                                break;
                                             }
                                             break loop7;
                                          }
                                          if(param1.warmStarting)
                                          {
                                             addr0150:
                                             _loc19_ = _loc6_.pointCount;
                                             if(!(_loc25_ && Boolean(_loc3_)))
                                             {
                                                _loc18_ = 0;
                                             }
                                             break loop9;
                                          }
                                          §§push(_loc6_.pointCount);
                                          if(!_loc25_)
                                          {
                                             §§push(int(§§pop()));
                                             if(!_loc24_)
                                             {
                                                break loop5;
                                             }
                                          }
                                          _loc19_ = §§pop();
                                       }
                                       §§push(0);
                                       if(_loc24_)
                                       {
                                          break loop3;
                                       }
                                       break loop5;
                                    }
                                    §§goto(addr0150);
                                 }
                              }
                              loop1:
                              while(true)
                              {
                                 §§push(_loc18_);
                                 if(!_loc24_)
                                 {
                                    break loop3;
                                 }
                                 §§push(_loc19_);
                                 if(!(_loc24_ || Boolean(_loc2_)))
                                 {
                                    break loop4;
                                 }
                                 if(§§pop() >= §§pop())
                                 {
                                    break loop8;
                                 }
                                 §§push(_loc6_.points);
                                 if(!_loc25_)
                                 {
                                    §§push(_loc18_);
                                    if(!_loc24_)
                                    {
                                       break;
                                    }
                                    _loc20_ = §§pop()[§§pop()];
                                    §§push(_loc20_);
                                    §§push(_loc20_.normalImpulse);
                                    if(_loc24_)
                                    {
                                       §§push(§§pop() * param1.dtRatio);
                                    }
                                    §§pop().normalImpulse = §§pop();
                                    loop11:
                                    while(true)
                                    {
                                       loop12:
                                       while(true)
                                       {
                                          loop13:
                                          while(true)
                                          {
                                             loop14:
                                             while(true)
                                             {
                                                loop15:
                                                while(true)
                                                {
                                                   loop16:
                                                   while(true)
                                                   {
                                                      if(_loc24_ || Boolean(param1))
                                                      {
                                                         §§push(_loc20_);
                                                         §§push(_loc20_.tangentImpulse);
                                                         if(_loc24_)
                                                         {
                                                            §§push(§§pop() * param1.dtRatio);
                                                         }
                                                         §§pop().tangentImpulse = §§pop();
                                                         loop17:
                                                         while(true)
                                                         {
                                                            loop18:
                                                            while(true)
                                                            {
                                                               loop29:
                                                               while(true)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(_loc20_.normalImpulse);
                                                                     if(_loc24_)
                                                                     {
                                                                        §§push(_loc13_);
                                                                        if(_loc25_)
                                                                        {
                                                                           break;
                                                                        }
                                                                        §§push(§§pop() * §§pop());
                                                                        if(_loc25_ && Boolean(_loc2_))
                                                                        {
                                                                           break loop29;
                                                                        }
                                                                        §§push(_loc20_.tangentImpulse);
                                                                        if(_loc24_)
                                                                        {
                                                                           §§push(_loc15_);
                                                                           if(_loc25_ && Boolean(this))
                                                                           {
                                                                              break loop18;
                                                                           }
                                                                           §§push(§§pop() * §§pop());
                                                                           if(_loc25_ && Boolean(_loc3_))
                                                                           {
                                                                              break loop17;
                                                                           }
                                                                        }
                                                                        §§push(§§pop() + §§pop());
                                                                     }
                                                                     _loc21_ = §§pop();
                                                                     if(_loc24_ || Boolean(_loc3_))
                                                                     {
                                                                        §§push(_loc20_.normalImpulse);
                                                                        §§push(_loc14_);
                                                                        if(_loc24_ || Boolean(_loc2_))
                                                                        {
                                                                           break loop17;
                                                                        }
                                                                        §§goto(addr0247);
                                                                     }
                                                                     else
                                                                     {
                                                                        §§goto(addr030f);
                                                                     }
                                                                  }
                                                                  §§goto(addr024a);
                                                               }
                                                               §§goto(addr0268);
                                                            }
                                                            §§goto(addr024a);
                                                         }
                                                         addr024a:
                                                         addr0268:
                                                         §§push(§§pop() * §§pop());
                                                         §§push(_loc20_.tangentImpulse);
                                                         if(_loc24_ || Boolean(_loc3_))
                                                         {
                                                            addr0247:
                                                            §§push(_loc16_);
                                                            break loop18;
                                                         }
                                                         §§push(§§pop() + §§pop());
                                                         if(_loc24_ || Boolean(this))
                                                         {
                                                            §§push(Number(§§pop()));
                                                         }
                                                         _loc22_ = §§pop();
                                                         §§push(_loc7_);
                                                         §§push(_loc7_.m_angularVelocity);
                                                         if(!_loc25_)
                                                         {
                                                            §§push(_loc10_);
                                                            if(_loc24_ || Boolean(_loc2_))
                                                            {
                                                               loop19:
                                                               while(true)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     §§push(_loc20_.r1.x);
                                                                     if(!_loc25_)
                                                                     {
                                                                        §§push(_loc22_);
                                                                        if(!(_loc24_ || Boolean(_loc2_)))
                                                                        {
                                                                           break;
                                                                        }
                                                                        §§push(§§pop() * §§pop());
                                                                        if(!_loc24_)
                                                                        {
                                                                           break loop19;
                                                                        }
                                                                     }
                                                                     §§push(_loc20_.r1.y);
                                                                     if(_loc24_ || Boolean(this))
                                                                     {
                                                                        break;
                                                                     }
                                                                     addr02c2:
                                                                     §§push(§§pop() - §§pop());
                                                                     break loop19;
                                                                  }
                                                                  §§goto(addr02c2);
                                                               }
                                                            }
                                                            §§push(§§pop() - §§pop());
                                                         }
                                                         §§pop().m_angularVelocity = §§pop();
                                                         loop21:
                                                         while(true)
                                                         {
                                                            loop22:
                                                            while(true)
                                                            {
                                                               loop23:
                                                               while(true)
                                                               {
                                                                  loop24:
                                                                  while(true)
                                                                  {
                                                                     while(true)
                                                                     {
                                                                        §§push(_loc7_.m_linearVelocity);
                                                                        if(_loc24_ || Boolean(_loc2_))
                                                                        {
                                                                           §§push(_loc7_.m_linearVelocity);
                                                                           if(!_loc24_)
                                                                           {
                                                                              break;
                                                                           }
                                                                           §§push(§§pop().x);
                                                                           if(_loc25_ && Boolean(_loc2_))
                                                                           {
                                                                              break loop24;
                                                                           }
                                                                           §§push(_loc9_);
                                                                           §§push(_loc21_);
                                                                           if(!_loc24_)
                                                                           {
                                                                              break loop23;
                                                                           }
                                                                           §§pop().x = §§pop() - §§pop() * §§pop();
                                                                           if(_loc25_ && Boolean(_loc3_))
                                                                           {
                                                                              break loop22;
                                                                           }
                                                                           §§push(_loc7_.m_linearVelocity);
                                                                           if(_loc25_)
                                                                           {
                                                                              break loop21;
                                                                           }
                                                                        }
                                                                        §§push(_loc7_.m_linearVelocity);
                                                                        if(!(_loc24_ || Boolean(_loc2_)))
                                                                        {
                                                                           break;
                                                                        }
                                                                        while(true)
                                                                        {
                                                                           §§push(§§pop().y);
                                                                           §§push(_loc9_);
                                                                           if(_loc24_ || Boolean(param1))
                                                                           {
                                                                              §§push(_loc22_);
                                                                              if(_loc25_)
                                                                              {
                                                                                 break loop13;
                                                                              }
                                                                              §§push(§§pop() * §§pop());
                                                                              if(!_loc24_)
                                                                              {
                                                                                 break;
                                                                              }
                                                                           }
                                                                           §§push(§§pop() - §§pop());
                                                                           if(!(_loc25_ && Boolean(_loc3_)))
                                                                           {
                                                                              break loop24;
                                                                           }
                                                                           break loop16;
                                                                        }
                                                                        §§goto(addr03ff);
                                                                     }
                                                                     §§goto(addr03e4);
                                                                  }
                                                                  §§pop().y = §§pop();
                                                                  §§push(_loc8_);
                                                                  §§push(_loc8_.m_angularVelocity);
                                                                  if(!(_loc25_ && Boolean(_loc2_)))
                                                                  {
                                                                     §§push(_loc12_);
                                                                     if(!(_loc25_ && Boolean(_loc3_)))
                                                                     {
                                                                        loop26:
                                                                        while(true)
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              §§push(_loc20_.r2.x);
                                                                              if(!_loc25_)
                                                                              {
                                                                                 §§push(_loc22_);
                                                                                 if(_loc25_)
                                                                                 {
                                                                                    break;
                                                                                 }
                                                                                 §§push(§§pop() * §§pop());
                                                                                 if(!_loc24_)
                                                                                 {
                                                                                    break loop26;
                                                                                 }
                                                                              }
                                                                              §§push(_loc20_.r2.y);
                                                                              if(!_loc25_)
                                                                              {
                                                                                 §§push(§§pop() * _loc21_);
                                                                              }
                                                                              break;
                                                                           }
                                                                           §§push(§§pop() - §§pop());
                                                                           break;
                                                                        }
                                                                     }
                                                                     §§push(§§pop() + §§pop());
                                                                  }
                                                                  §§pop().m_angularVelocity = §§pop();
                                                                  if(!(_loc25_ && Boolean(param1)))
                                                                  {
                                                                     §§push(_loc8_.m_linearVelocity);
                                                                     if(_loc24_ || Boolean(_loc3_))
                                                                     {
                                                                        break loop21;
                                                                     }
                                                                     break loop15;
                                                                  }
                                                                  break loop11;
                                                               }
                                                               §§goto(addr03fe);
                                                            }
                                                         }
                                                         §§push(_loc8_.m_linearVelocity);
                                                         if(_loc24_ || Boolean(param1))
                                                         {
                                                            addr03e4:
                                                            §§push(§§pop().x);
                                                            if(_loc24_)
                                                            {
                                                               §§push(_loc11_);
                                                               §§push(_loc21_);
                                                               if(!(_loc24_ || Boolean(param1)))
                                                               {
                                                                  break loop13;
                                                               }
                                                               addr03fe:
                                                               addr03ff:
                                                               §§push(§§pop() + §§pop() * §§pop());
                                                               if(_loc25_)
                                                               {
                                                                  break loop12;
                                                               }
                                                            }
                                                            §§pop().x = §§pop();
                                                            if(_loc24_ || Boolean(this))
                                                            {
                                                               break loop22;
                                                            }
                                                            break loop11;
                                                         }
                                                         break loop14;
                                                      }
                                                      break loop22;
                                                   }
                                                   §§goto(addr0426);
                                                }
                                                §§push(_loc8_.m_linearVelocity);
                                                break;
                                             }
                                             §§push(§§pop().y);
                                             break loop12;
                                          }
                                          addr0426:
                                          §§pop().y = §§pop() + §§pop() * §§pop();
                                          if(_loc24_ || Boolean(param1))
                                          {
                                             break loop11;
                                          }
                                          continue loop1;
                                       }
                                       §§push(_loc11_);
                                       §§push(_loc22_);
                                       break loop13;
                                    }
                                    _loc18_++;
                                    continue;
                                 }
                                 §§goto(addr0480);
                              }
                              §§goto(addr0482);
                           }
                        }
                        §§goto(addr0476);
                     }
                     §§goto(addr04b7);
                  }
                  if(§§pop() < §§pop())
                  {
                     §§push(_loc6_.points);
                     §§push(_loc18_);
                     while(true)
                     {
                        _loc23_ = §§pop()[§§pop()];
                        _loc23_.normalImpulse = 0;
                        while(true)
                        {
                           if(_loc24_ || Boolean(param1))
                           {
                              _loc23_.tangentImpulse = 0;
                              if(!(_loc24_ || Boolean(param1)))
                              {
                                 break;
                              }
                           }
                           _loc18_++;
                           break;
                        }
                        §§goto(addr04b5);
                        §§push(_loc18_);
                     }
                     break loop0;
                     addr0482:
                  }
                  if(_loc25_ && Boolean(param1))
                  {
                     continue loop0;
                  }
               }
               _loc18_ = §§pop();
               addr04b5:
               addr04b7:
               §§push(_loc18_);
               §§push(_loc19_);
               break loop4;
               addr0476:
            }
            _loc5_++;
         }
      }
      
      public function SolveVelocityConstraints() : void
      {
         var _temp_1:* = true;
         var _loc39_:Boolean = false;
         var _loc40_:Boolean = _temp_1;
         var _loc1_:* = 0;
         var _loc2_:b2ContactConstraintPoint = null;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc11_:* = NaN;
         var _loc12_:* = NaN;
         var _loc13_:* = NaN;
         var _loc14_:* = NaN;
         var _loc15_:* = NaN;
         var _loc16_:* = NaN;
         var _loc17_:b2Mat22 = null;
         var _loc18_:b2Vec2 = null;
         var _loc20_:b2ContactConstraint = null;
         var _loc21_:b2Body = null;
         var _loc22_:b2Body = null;
         var _loc23_:* = NaN;
         var _loc24_:* = NaN;
         var _loc25_:b2Vec2 = null;
         var _loc26_:b2Vec2 = null;
         var _loc27_:* = NaN;
         var _loc28_:* = NaN;
         var _loc29_:Number = NaN;
         var _loc30_:Number = NaN;
         var _loc31_:Number = NaN;
         var _loc32_:Number = NaN;
         var _loc33_:* = NaN;
         var _loc34_:* = NaN;
         var _loc35_:Number = NaN;
         var _loc36_:Number = NaN;
         var _loc37_:* = 0;
         var _loc38_:Number = NaN;
         var _loc19_:int = 0;
         loop0:
         while(_loc19_ < this.m_constraintCount)
         {
            _loc20_ = this.m_constraints[_loc19_];
            _loc21_ = _loc20_.body1;
            _loc22_ = _loc20_.body2;
            if(!(_loc39_ && Boolean(_loc1_)))
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     §§push(_loc21_.m_angularVelocity);
                     if(!_loc39_)
                     {
                        §§push(Number(§§pop()));
                        if(_loc40_ || Boolean(_loc1_))
                        {
                           _loc23_ = §§pop();
                           if(!(_loc40_ || Boolean(_loc2_)))
                           {
                              break;
                           }
                           §§push(_loc22_.m_angularVelocity);
                           if(_loc39_ && Boolean(_loc3_))
                           {
                              break loop2;
                           }
                        }
                     }
                     §§push(Number(§§pop()));
                     break loop2;
                  }
               }
               _loc24_ = §§pop();
               break loop3;
            }
            _loc25_ = _loc21_.m_linearVelocity;
            _loc26_ = _loc22_.m_linearVelocity;
            loop4:
            while(true)
            {
               loop5:
               while(true)
               {
                  loop6:
                  while(true)
                  {
                     loop31:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(_loc21_.m_invMass);
                           if(_loc40_)
                           {
                              _loc27_ = §§pop();
                              if(_loc39_ && Boolean(_loc2_))
                              {
                                 break loop6;
                              }
                              §§push(_loc21_.m_invI);
                              if(_loc39_ && Boolean(_loc1_))
                              {
                                 break;
                              }
                              §§push(Number(§§pop()));
                              if(!_loc40_)
                              {
                                 break loop4;
                              }
                              _loc28_ = §§pop();
                              if(!(_loc40_ || Boolean(_loc2_)))
                              {
                                 break loop31;
                              }
                              _loc29_ = _loc22_.m_invMass;
                              if(!_loc40_)
                              {
                                 break loop6;
                              }
                              §§push(_loc22_.m_invI);
                              if(_loc40_)
                              {
                                 _loc30_ = §§pop();
                                 §§push(_loc20_.normal);
                                 if(!_loc39_)
                                 {
                                    _loc31_ = Number(§§pop().x);
                                    if(!_loc40_)
                                    {
                                       break loop5;
                                    }
                                    §§push(_loc20_.normal);
                                 }
                                 _loc32_ = Number(§§pop().y);
                                 §§push(_loc32_);
                                 if(!(_loc40_ || Boolean(_loc3_)))
                                 {
                                    break loop4;
                                 }
                              }
                           }
                           _loc33_ = §§pop();
                           §§push(-_loc31_);
                           if(!(_loc39_ && Boolean(this)))
                           {
                              break;
                           }
                           break loop4;
                        }
                        _loc34_ = §§pop();
                        §§push(_loc20_.friction);
                        break loop4;
                     }
                     §§goto(addr01e5);
                  }
                  _loc21_.m_angularVelocity = _loc23_;
                  if(!_loc40_)
                  {
                     continue loop0;
                  }
                  _loc22_.m_angularVelocity = _loc24_;
                  §§goto(addr06a0);
               }
               loop7:
               while(true)
               {
                  §§push(_loc20_.pointCount);
                  if(!(_loc39_ && Boolean(this)))
                  {
                     §§push(int(§§pop()));
                     if(!_loc40_)
                     {
                        break;
                     }
                     _loc37_ = §§pop();
                     if(_loc39_)
                     {
                        continue loop0;
                     }
                     §§push(0);
                     if(_loc39_)
                     {
                        break;
                     }
                  }
                  _loc1_ = §§pop();
                  if(_loc40_ || Boolean(_loc1_))
                  {
                     while(true)
                     {
                        §§push(_loc1_);
                        break loop7;
                     }
                     break loop0;
                     addr0674:
                  }
                  addr06a0:
                  _loc19_++;
                  continue loop0;
               }
               if(§§pop() < _loc37_)
               {
                  _loc2_ = _loc20_.points[_loc1_];
                  §§push(_loc26_.x);
                  if(!_loc39_)
                  {
                     addr0218:
                     while(true)
                     {
                        while(true)
                        {
                           §§push(-_loc24_);
                           if(!(_loc39_ && Boolean(_loc2_)))
                           {
                              §§push(_loc2_.r2);
                              if(!(_loc39_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop().y);
                                 if(!(_loc39_ && Boolean(_loc1_)))
                                 {
                                    loop10:
                                    while(true)
                                    {
                                       loop11:
                                       while(true)
                                       {
                                          loop12:
                                          while(true)
                                          {
                                             loop15:
                                             while(true)
                                             {
                                                loop16:
                                                while(true)
                                                {
                                                   loop17:
                                                   while(true)
                                                   {
                                                      loop18:
                                                      while(true)
                                                      {
                                                         loop19:
                                                         while(true)
                                                         {
                                                            loop20:
                                                            while(true)
                                                            {
                                                               loop21:
                                                               while(true)
                                                               {
                                                                  while(true)
                                                                  {
                                                                     loop23:
                                                                     while(true)
                                                                     {
                                                                        §§push(§§pop() + §§pop() * §§pop());
                                                                        if(_loc40_ || Boolean(this))
                                                                        {
                                                                           §§push(_loc25_.x);
                                                                           if(_loc40_ || Boolean(_loc2_))
                                                                           {
                                                                              loop28:
                                                                              while(true)
                                                                              {
                                                                                 loop29:
                                                                                 while(true)
                                                                                 {
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(§§pop() - §§pop());
                                                                                       §§push(-_loc23_);
                                                                                       §§push(_loc2_.r1);
                                                                                       if(_loc40_)
                                                                                       {
                                                                                          §§push(§§pop() - §§pop() * §§pop().y);
                                                                                          if(!(_loc40_ || Boolean(_loc1_)))
                                                                                          {
                                                                                             break;
                                                                                          }
                                                                                          _loc7_ = §§pop();
                                                                                          if(!_loc40_)
                                                                                          {
                                                                                             break loop29;
                                                                                          }
                                                                                          §§push(_loc26_.y);
                                                                                          §§push(_loc24_);
                                                                                          §§push(_loc2_.r2);
                                                                                          if(!_loc40_)
                                                                                          {
                                                                                             break loop23;
                                                                                          }
                                                                                          §§push(§§pop() + §§pop() * §§pop().x);
                                                                                          §§push(_loc25_.y);
                                                                                          if(_loc39_ && Boolean(_loc3_))
                                                                                          {
                                                                                             continue loop26;
                                                                                          }
                                                                                          §§push(§§pop() - §§pop());
                                                                                          if(_loc39_ && Boolean(_loc2_))
                                                                                          {
                                                                                             break loop28;
                                                                                          }
                                                                                          §§push(_loc23_);
                                                                                          if(!(_loc40_ || Boolean(_loc1_)))
                                                                                          {
                                                                                             break loop21;
                                                                                          }
                                                                                          §§push(_loc2_.r1);
                                                                                          if(_loc39_ && Boolean(_loc1_))
                                                                                          {
                                                                                             break loop20;
                                                                                          }
                                                                                       }
                                                                                       _loc8_ = §§pop() - §§pop() * §§pop().x;
                                                                                       §§push(_loc7_ * _loc31_);
                                                                                       §§push(_loc8_);
                                                                                       if(!(_loc39_ && Boolean(_loc1_)))
                                                                                       {
                                                                                          §§push(§§pop() * _loc32_);
                                                                                          if(!_loc39_)
                                                                                          {
                                                                                             §§push(§§pop() + §§pop());
                                                                                             if(_loc40_)
                                                                                             {
                                                                                                _loc9_ = §§pop();
                                                                                                §§push(-_loc2_.normalMass);
                                                                                                if(!(_loc39_ && Boolean(this)))
                                                                                                {
                                                                                                   break;
                                                                                                }
                                                                                                break loop16;
                                                                                             }
                                                                                             break loop17;
                                                                                          }
                                                                                          break loop18;
                                                                                       }
                                                                                       break loop19;
                                                                                    }
                                                                                    §§push(_loc9_);
                                                                                    if(!(_loc39_ && Boolean(_loc2_)))
                                                                                    {
                                                                                       §§push(_loc2_.velocityBias);
                                                                                       if(_loc40_ || Boolean(_loc3_))
                                                                                       {
                                                                                          §§push(§§pop() - §§pop());
                                                                                          if(_loc40_ || Boolean(_loc3_))
                                                                                          {
                                                                                             §§push(§§pop() * §§pop());
                                                                                             if(_loc40_)
                                                                                             {
                                                                                                break loop28;
                                                                                             }
                                                                                             break loop10;
                                                                                          }
                                                                                          break loop11;
                                                                                       }
                                                                                       break loop12;
                                                                                    }
                                                                                    break loop15;
                                                                                 }
                                                                                 §§goto(addr05f8);
                                                                              }
                                                                              _loc11_ = §§pop();
                                                                              addr037a:
                                                                              §§push(_loc7_);
                                                                              §§push(_loc33_);
                                                                              continue loop26;
                                                                           }
                                                                           §§goto(addr050c);
                                                                        }
                                                                        §§goto(addr037a);
                                                                     }
                                                                     §§goto(addr062a);
                                                                  }
                                                                  while(true)
                                                                  {
                                                                     while(true)
                                                                     {
                                                                        while(true)
                                                                        {
                                                                           while(true)
                                                                           {
                                                                              §§push(§§pop() * §§pop());
                                                                              if(!_loc39_)
                                                                              {
                                                                                 §§push(_loc8_);
                                                                                 break loop11;
                                                                              }
                                                                              §§goto(addr03ee);
                                                                           }
                                                                           §§goto(addr0410);
                                                                        }
                                                                        §§goto(addr049d);
                                                                     }
                                                                     §§goto(addr054e);
                                                                  }
                                                                  §§goto(addr04de);
                                                               }
                                                               §§goto(addr048e);
                                                            }
                                                            §§goto(addr057e);
                                                         }
                                                         §§goto(addr0388);
                                                      }
                                                      §§goto(addr057a);
                                                   }
                                                   §§goto(addr0650);
                                                }
                                                §§goto(addr0411);
                                             }
                                             §§goto(addr064e);
                                          }
                                          §§goto(addr0505);
                                       }
                                       addr0388:
                                       §§push(§§pop() + §§pop() * _loc34_);
                                       if(!_loc39_)
                                       {
                                          _loc10_ = §§pop();
                                          §§push(_loc2_.tangentMass);
                                          if(!(_loc39_ && Boolean(this)))
                                          {
                                             while(true)
                                             {
                                                §§push(-_loc10_);
                                                if(_loc40_)
                                                {
                                                   §§push(§§pop() * §§pop());
                                                   if(!(_loc39_ && Boolean(_loc1_)))
                                                   {
                                                      _loc12_ = Number(§§pop());
                                                      if(_loc40_)
                                                      {
                                                         while(true)
                                                         {
                                                            §§push(b2Math);
                                                            §§push(_loc2_.normalImpulse);
                                                            if(!_loc39_)
                                                            {
                                                               §§push(_loc11_);
                                                               if(!_loc40_)
                                                               {
                                                                  break;
                                                               }
                                                               §§push(§§pop() + §§pop());
                                                            }
                                                            §§push(0);
                                                            break;
                                                         }
                                                         §§push(§§pop().b2Max(§§pop(),§§pop()));
                                                         if(_loc40_ || Boolean(this))
                                                         {
                                                            addr03ee:
                                                            §§push(Number(§§pop()));
                                                            if(!(_loc39_ && Boolean(_loc3_)))
                                                            {
                                                               break loop10;
                                                            }
                                                            §§goto(addr0411);
                                                         }
                                                         §§goto(addr04de);
                                                      }
                                                      §§goto(addr054e);
                                                   }
                                                   §§goto(addr049d);
                                                }
                                                §§goto(addr0410);
                                             }
                                             §§goto(addr0503);
                                          }
                                          §§goto(addr04de);
                                       }
                                       §§goto(addr050d);
                                    }
                                    var _temp_13:* = §§pop();
                                    §§push(_temp_13);
                                    §§push(_temp_13);
                                    if(_loc40_)
                                    {
                                       _loc13_ = §§pop();
                                       §§push(_loc2_.normalImpulse);
                                       if(!_loc39_)
                                       {
                                          addr0411:
                                          addr0410:
                                          §§push(§§pop() - §§pop());
                                          if(!_loc39_)
                                          {
                                             _loc11_ = §§pop();
                                             if(!_loc39_)
                                             {
                                                addr0427:
                                                _loc38_ = _loc35_ * _loc2_.normalImpulse;
                                                if(!_loc39_)
                                                {
                                                   §§push(b2Math);
                                                   §§push(_loc2_.tangentImpulse);
                                                   if(_loc40_ || Boolean(_loc2_))
                                                   {
                                                      §§push(_loc12_);
                                                      if(_loc40_ || Boolean(_loc1_))
                                                      {
                                                         addr0455:
                                                         §§push(§§pop() + §§pop());
                                                         §§push(_loc38_);
                                                         if(_loc40_)
                                                         {
                                                            addr045d:
                                                            §§push(-§§pop());
                                                         }
                                                         §§push(§§pop().b2Clamp(§§pop(),§§pop(),_loc38_));
                                                         if(_loc40_)
                                                         {
                                                            var _temp_16:* = Number(§§pop());
                                                            §§push(_temp_16);
                                                            §§push(_temp_16);
                                                            if(!(_loc39_ && Boolean(_loc3_)))
                                                            {
                                                               addr047a:
                                                               _loc14_ = §§pop();
                                                               if(_loc40_ || Boolean(_loc3_))
                                                               {
                                                                  addr048e:
                                                                  §§push(§§pop() - _loc2_.tangentImpulse);
                                                                  if(!(_loc39_ && Boolean(_loc2_)))
                                                                  {
                                                                     addr049d:
                                                                     §§push(Number(§§pop()));
                                                                     if(_loc40_)
                                                                     {
                                                                        _loc12_ = §§pop();
                                                                        if(!_loc39_)
                                                                        {
                                                                           §§push(_loc11_);
                                                                           §§push(_loc31_);
                                                                           if(!_loc39_)
                                                                           {
                                                                              §§push(§§pop() * §§pop());
                                                                              §§push(_loc12_);
                                                                              if(!_loc39_)
                                                                              {
                                                                                 §§push(_loc33_);
                                                                                 if(!_loc39_)
                                                                                 {
                                                                                    §§push(§§pop() * §§pop());
                                                                                    if(_loc40_)
                                                                                    {
                                                                                       addr04de:
                                                                                       §§push(§§pop() + §§pop());
                                                                                       if(_loc40_ || Boolean(_loc2_))
                                                                                       {
                                                                                          §§push(Number(§§pop()));
                                                                                       }
                                                                                       _loc15_ = §§pop();
                                                                                       if(_loc40_ || Boolean(_loc3_))
                                                                                       {
                                                                                          addr04f2:
                                                                                          addr04f0:
                                                                                          §§push(_loc11_ * _loc32_);
                                                                                          §§push(_loc12_);
                                                                                          if(!(_loc39_ && Boolean(_loc1_)))
                                                                                          {
                                                                                             addr0503:
                                                                                             addr0505:
                                                                                             §§push(§§pop() * _loc34_);
                                                                                             if(!_loc39_)
                                                                                             {
                                                                                                addr050c:
                                                                                                addr050d:
                                                                                                §§push(§§pop() + §§pop());
                                                                                                if(!(_loc39_ && Boolean(_loc2_)))
                                                                                                {
                                                                                                   _loc16_ = §§pop();
                                                                                                   §§push(_loc25_);
                                                                                                   §§push(_loc25_.x);
                                                                                                   if(!(_loc39_ && Boolean(_loc2_)))
                                                                                                   {
                                                                                                      §§push(_loc27_);
                                                                                                      if(!_loc39_)
                                                                                                      {
                                                                                                         §§push(§§pop() * _loc15_);
                                                                                                      }
                                                                                                      §§push(§§pop() - §§pop());
                                                                                                   }
                                                                                                   §§pop().x = §§pop();
                                                                                                   if(!(_loc39_ && Boolean(_loc1_)))
                                                                                                   {
                                                                                                      addr054e:
                                                                                                      §§push(_loc25_);
                                                                                                      §§push(_loc25_.y);
                                                                                                      if(!_loc39_)
                                                                                                      {
                                                                                                         §§push(_loc27_);
                                                                                                         if(_loc40_ || Boolean(_loc3_))
                                                                                                         {
                                                                                                            §§push(§§pop() * _loc16_);
                                                                                                         }
                                                                                                         §§push(§§pop() - §§pop());
                                                                                                      }
                                                                                                      §§pop().y = §§pop();
                                                                                                      if(!_loc39_)
                                                                                                      {
                                                                                                         addr0576:
                                                                                                         addr0578:
                                                                                                         addr057a:
                                                                                                         addr0580:
                                                                                                         addr057e:
                                                                                                         §§push(_loc23_);
                                                                                                         §§push(_loc28_);
                                                                                                         §§push(_loc2_.r1.x);
                                                                                                         §§push(_loc16_);
                                                                                                         if(!(_loc39_ && Boolean(_loc3_)))
                                                                                                         {
                                                                                                            §§push(§§pop() * §§pop());
                                                                                                            §§push(_loc2_.r1.y);
                                                                                                            if(_loc40_ || Boolean(this))
                                                                                                            {
                                                                                                               §§push(_loc15_);
                                                                                                               if(_loc40_)
                                                                                                               {
                                                                                                                  §§push(§§pop() * §§pop());
                                                                                                                  if(_loc40_)
                                                                                                                  {
                                                                                                                     §§push(§§pop() - §§pop() * (§§pop() - §§pop()));
                                                                                                                     if(_loc40_)
                                                                                                                     {
                                                                                                                        addr05bd:
                                                                                                                        §§push(Number(§§pop()));
                                                                                                                     }
                                                                                                                     _loc23_ = §§pop();
                                                                                                                     addr05c0:
                                                                                                                     §§push(_loc26_);
                                                                                                                     §§push(_loc26_.x);
                                                                                                                     if(_loc40_ || Boolean(_loc1_))
                                                                                                                     {
                                                                                                                        §§push(_loc29_);
                                                                                                                        if(_loc40_ || Boolean(_loc1_))
                                                                                                                        {
                                                                                                                           §§push(§§pop() * _loc15_);
                                                                                                                        }
                                                                                                                        §§push(§§pop() + §§pop());
                                                                                                                     }
                                                                                                                     §§pop().x = §§pop();
                                                                                                                     if(_loc40_ || Boolean(this))
                                                                                                                     {
                                                                                                                        addr05f8:
                                                                                                                        §§push(_loc26_);
                                                                                                                        §§push(_loc26_.y);
                                                                                                                        if(_loc40_ || Boolean(_loc2_))
                                                                                                                        {
                                                                                                                           §§push(_loc29_);
                                                                                                                           if(!(_loc39_ && Boolean(_loc1_)))
                                                                                                                           {
                                                                                                                              §§push(§§pop() * _loc16_);
                                                                                                                           }
                                                                                                                           §§push(§§pop() + §§pop());
                                                                                                                        }
                                                                                                                        §§pop().y = §§pop();
                                                                                                                        addr0626:
                                                                                                                        addr0622:
                                                                                                                        addr062a:
                                                                                                                        §§push(_loc24_);
                                                                                                                        §§push(_loc30_);
                                                                                                                        §§push(_loc2_.r2.x);
                                                                                                                        §§push(_loc16_);
                                                                                                                        if(_loc40_)
                                                                                                                        {
                                                                                                                           addr0634:
                                                                                                                           addr064c:
                                                                                                                           addr0650:
                                                                                                                           addr064e:
                                                                                                                           §§push(§§pop() * §§pop());
                                                                                                                           §§push(_loc2_.r2.y);
                                                                                                                           if(_loc40_ || Boolean(this))
                                                                                                                           {
                                                                                                                              addr0649:
                                                                                                                              addr064b:
                                                                                                                              §§push(§§pop() * _loc15_);
                                                                                                                           }
                                                                                                                           _loc24_ = §§pop() + §§pop() * (§§pop() - §§pop());
                                                                                                                           if(_loc40_ || Boolean(_loc2_))
                                                                                                                           {
                                                                                                                              addr0660:
                                                                                                                              _loc2_.normalImpulse = _loc13_;
                                                                                                                              if(_loc40_)
                                                                                                                              {
                                                                                                                                 addr066c:
                                                                                                                                 _loc2_.tangentImpulse = _loc14_;
                                                                                                                                 _loc1_++;
                                                                                                                              }
                                                                                                                              §§goto(addr0674);
                                                                                                                           }
                                                                                                                           §§goto(addr066c);
                                                                                                                        }
                                                                                                                        §§goto(addr0649);
                                                                                                                     }
                                                                                                                     §§goto(addr0660);
                                                                                                                  }
                                                                                                                  §§goto(addr0634);
                                                                                                               }
                                                                                                               §§goto(addr064b);
                                                                                                            }
                                                                                                            §§goto(addr064c);
                                                                                                         }
                                                                                                         §§goto(addr0634);
                                                                                                      }
                                                                                                      §§goto(addr05c0);
                                                                                                   }
                                                                                                   §§goto(addr0576);
                                                                                                }
                                                                                                §§goto(addr0578);
                                                                                             }
                                                                                             §§goto(addr057a);
                                                                                          }
                                                                                          §§goto(addr0626);
                                                                                       }
                                                                                       §§goto(addr066c);
                                                                                    }
                                                                                    §§goto(addr050c);
                                                                                 }
                                                                                 §§goto(addr0580);
                                                                              }
                                                                              §§goto(addr04f2);
                                                                           }
                                                                           §§goto(addr057a);
                                                                        }
                                                                        §§goto(addr05f8);
                                                                     }
                                                                     §§goto(addr05bd);
                                                                  }
                                                                  §§goto(addr050d);
                                                               }
                                                               §§goto(addr04f0);
                                                            }
                                                            §§goto(addr0626);
                                                         }
                                                         §§goto(addr0650);
                                                      }
                                                      §§goto(addr045d);
                                                   }
                                                   §§goto(addr0455);
                                                }
                                                §§goto(addr05f8);
                                             }
                                             §§goto(addr0622);
                                          }
                                          §§goto(addr0650);
                                       }
                                       §§goto(addr0503);
                                    }
                                    §§goto(addr048e);
                                 }
                                 §§goto(addr0580);
                              }
                              §§goto(addr062a);
                           }
                           §§goto(addr047a);
                        }
                        §§goto(addr0218);
                     }
                     if(_loc40_)
                     {
                        break loop6;
                     }
                     §§goto(addr06a0);
                  }
                  §§goto(addr0427);
               }
               break loop8;
            }
            _loc35_ = §§pop();
            break loop5;
         }
      }
      
      public function FinalizeVelocityConstraints() : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc2_:b2ContactConstraint = null;
         var _loc3_:b2Manifold = null;
         var _loc4_:* = 0;
         var _loc5_:b2ManifoldPoint = null;
         var _loc6_:b2ContactConstraintPoint = null;
         var _loc1_:int = 0;
         while(_loc1_ < this.m_constraintCount)
         {
            _loc2_ = this.m_constraints[_loc1_];
            _loc3_ = _loc2_.manifold;
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               §§push(0);
               if(!_loc7_)
               {
                  _loc4_ = §§pop();
                  if(_loc7_)
                  {
                     continue;
                  }
                  while(true)
                  {
                  }
                  break;
                  addr00cf:
               }
               if(§§pop() < _loc2_.pointCount)
               {
                  _loc5_ = _loc3_.points[_loc4_];
                  _loc6_ = _loc2_.points[_loc4_];
                  if(_loc8_ || Boolean(_loc3_))
                  {
                     _loc5_.normalImpulse = _loc6_.normalImpulse;
                     if(!(_loc7_ && Boolean(this)))
                     {
                        _loc5_.tangentImpulse = _loc6_.tangentImpulse;
                        if(_loc8_)
                        {
                           addr00cd:
                           _loc4_++;
                        }
                     }
                     §§goto(addr00cf);
                  }
                  §§goto(addr00cd);
               }
               if(!(_loc7_ && Boolean(_loc3_)))
               {
                  _loc1_++;
               }
            }
         }
      }
      
      public function SolvePositionConstraints(param1:Number) : Boolean
      {
         §§push(false);
         var _loc39_:Boolean = true;
         var _loc40_:* = §§pop();
         var _loc3_:b2Mat22 = null;
         var _loc4_:b2Vec2 = null;
         var _loc6_:b2ContactConstraint = null;
         var _loc7_:b2Body = null;
         var _loc8_:b2Body = null;
         var _loc9_:b2Vec2 = null;
         var _loc10_:* = NaN;
         var _loc11_:b2Vec2 = null;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:* = NaN;
         var _loc16_:* = NaN;
         var _loc17_:* = NaN;
         var _loc18_:Number = NaN;
         var _loc19_:* = 0;
         var _loc20_:* = 0;
         var _loc21_:b2ContactConstraintPoint = null;
         var _loc22_:* = NaN;
         var _loc23_:* = NaN;
         var _loc24_:Number = NaN;
         var _loc25_:* = NaN;
         var _loc26_:* = NaN;
         var _loc27_:Number = NaN;
         var _loc28_:Number = NaN;
         var _loc29_:Number = NaN;
         var _loc30_:Number = NaN;
         var _loc31_:* = NaN;
         var _loc32_:Number = NaN;
         var _loc33_:Number = NaN;
         var _loc34_:Number = NaN;
         var _loc35_:* = NaN;
         var _loc36_:* = NaN;
         var _loc37_:* = NaN;
         var _loc38_:* = NaN;
         §§push(0);
         if(_loc39_ || Boolean(_loc2_))
         {
            §§push(Number(§§pop()));
         }
         var _loc2_:* = §§pop();
         var _loc5_:int = 0;
         loop0:
         while(_loc5_ < this.m_constraintCount)
         {
            _loc6_ = this.m_constraints[_loc5_];
            _loc7_ = _loc6_.body1;
            _loc8_ = _loc6_.body2;
            _loc9_ = _loc7_.m_sweep.c;
            while(true)
            {
               if(_loc39_)
               {
                  §§push(_loc7_.m_sweep);
                  if(_loc40_ && Boolean(this))
                  {
                     break;
                  }
                  §§push(§§pop().a);
                  if(!(_loc40_ && Boolean(_loc2_)))
                  {
                     §§push(Number(§§pop()));
                  }
                  _loc10_ = §§pop();
               }
               §§push(_loc8_.m_sweep);
               break;
            }
            _loc11_ = §§pop().c;
            if(_loc39_)
            {
               _loc12_ = _loc8_.m_sweep.a;
               loop3:
               while(true)
               {
                  loop4:
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc39_ || Boolean(_loc2_))
                        {
                           §§push(_loc7_.m_mass);
                           §§push(_loc7_.m_invMass);
                           if(_loc40_)
                           {
                              break;
                           }
                           _loc13_ = §§pop() * §§pop();
                           §§push(_loc7_.m_mass);
                           §§push(_loc7_.m_invI);
                           if(_loc40_)
                           {
                              break;
                           }
                           §§push(§§pop() * §§pop());
                           if(!(_loc40_ && Boolean(_loc3_)))
                           {
                              _loc14_ = §§pop();
                              §§push(_loc8_.m_mass);
                              §§push(_loc8_.m_invMass);
                              if(_loc40_)
                              {
                                 break;
                              }
                              §§push(§§pop() * §§pop());
                              if(_loc40_ && Boolean(_loc2_))
                              {
                                 break loop4;
                              }
                              §§push(Number(§§pop()));
                              if(!_loc39_)
                              {
                                 break loop3;
                              }
                              _loc15_ = §§pop();
                           }
                           else
                           {
                              §§goto(addr019d);
                           }
                        }
                        §§push(_loc8_.m_mass);
                        break loop3;
                     }
                     §§goto(addr018d);
                  }
                  loop6:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(Number(§§pop()));
                        if(_loc39_ || Boolean(_loc3_))
                        {
                           addr019d:
                           _loc16_ = §§pop();
                           §§push(_loc6_.normal);
                           if(_loc40_)
                           {
                              break;
                           }
                           §§push(Number(§§pop().x));
                           if(_loc40_)
                           {
                              break loop6;
                           }
                        }
                        _loc17_ = §§pop();
                        §§push(_loc6_.normal);
                        break;
                     }
                     §§push(§§pop().y);
                     break;
                  }
                  _loc18_ = §§pop();
               }
               addr018d:
               §§push(§§pop() * _loc8_.m_invI);
               break loop4;
            }
            loop8:
            while(true)
            {
               §§push(_loc6_.pointCount);
               if(_loc39_)
               {
                  §§push(int(§§pop()));
                  if(_loc40_ && Boolean(param1))
                  {
                     break;
                  }
                  _loc19_ = §§pop();
                  §§push(0);
                  if(_loc40_)
                  {
                     break;
                  }
               }
               _loc20_ = §§pop();
               if(_loc39_ || Boolean(_loc2_))
               {
                  while(true)
                  {
                     §§push(_loc20_);
                     break loop8;
                  }
                  break loop0;
                  addr0790:
               }
               continue loop0;
            }
            if(§§pop() < _loc19_)
            {
               _loc21_ = _loc6_.points[_loc20_];
               _loc3_ = _loc7_.m_xf.R;
               _loc4_ = _loc7_.m_sweep.localCenter;
               if(_loc39_ || Boolean(_loc3_))
               {
                  §§push(_loc21_.localAnchor1);
                  if(!_loc40_)
                  {
                     while(true)
                     {
                        §§push(§§pop().x - _loc4_.x);
                        if(_loc39_)
                        {
                           §§push(Number(§§pop()));
                           if(_loc39_ || Boolean(param1))
                           {
                              _loc22_ = §§pop();
                              if(!(_loc40_ && Boolean(_loc2_)))
                              {
                                 addr0262:
                                 §§push(_loc21_.localAnchor1.y);
                                 if(_loc39_ || Boolean(_loc3_))
                                 {
                                    §§push(§§pop() - _loc4_.y);
                                    if(!_loc40_)
                                    {
                                       _loc23_ = §§pop();
                                       if(!_loc40_)
                                       {
                                          §§push(_loc3_.col1);
                                          if(!_loc40_)
                                          {
                                             addr0291:
                                             addr0294:
                                             §§push(§§pop().x * _loc22_);
                                             §§push(_loc3_.col2);
                                             if(!(_loc40_ && Boolean(_loc2_)))
                                             {
                                                §§push(§§pop().x);
                                                if(_loc39_ || Boolean(param1))
                                                {
                                                   §§push(_loc23_);
                                                   if(_loc39_)
                                                   {
                                                      addr02be:
                                                      _loc26_ = §§pop() + §§pop() * §§pop();
                                                      if(_loc39_)
                                                      {
                                                         addr02cb:
                                                         addr02c8:
                                                         §§push(_loc3_.col1.y);
                                                         §§push(_loc22_);
                                                         if(!(_loc40_ && Boolean(this)))
                                                         {
                                                            §§push(§§pop() * §§pop());
                                                            if(!(_loc40_ && Boolean(this)))
                                                            {
                                                               addr02f4:
                                                               addr02f3:
                                                               addr02ef:
                                                               §§push(§§pop() + _loc3_.col2.y * _loc23_);
                                                               if(!(_loc40_ && Boolean(_loc2_)))
                                                               {
                                                                  §§push(Number(§§pop()));
                                                                  if(_loc39_)
                                                                  {
                                                                     addr030a:
                                                                     _loc23_ = §§pop();
                                                                     if(_loc39_ || Boolean(_loc2_))
                                                                     {
                                                                        addr0323:
                                                                        addr031a:
                                                                        §§push(_loc26_);
                                                                        if(!_loc40_)
                                                                        {
                                                                           addr0322:
                                                                           §§push(Number(§§pop()));
                                                                        }
                                                                        _loc22_ = §§pop();
                                                                     }
                                                                     addr0325:
                                                                     _loc3_ = _loc8_.m_xf.R;
                                                                     _loc4_ = _loc8_.m_sweep.localCenter;
                                                                     if(!(_loc40_ && Boolean(_loc3_)))
                                                                     {
                                                                        §§push(_loc21_.localAnchor2);
                                                                        if(!(_loc40_ && Boolean(_loc3_)))
                                                                        {
                                                                           §§push(§§pop().x);
                                                                           §§push(_loc4_.x);
                                                                           if(!_loc40_)
                                                                           {
                                                                              _loc24_ = §§pop() - §§pop();
                                                                              if(!(_loc40_ && Boolean(param1)))
                                                                              {
                                                                                 addr037c:
                                                                                 §§push(_loc21_.localAnchor2.y);
                                                                                 if(!_loc40_)
                                                                                 {
                                                                                    _loc25_ = §§pop() - _loc4_.y;
                                                                                    §§push(_loc3_.col1);
                                                                                    if(!(_loc40_ && Boolean(this)))
                                                                                    {
                                                                                       §§push(§§pop().x * _loc24_);
                                                                                       §§push(_loc3_.col2);
                                                                                       if(!(_loc40_ && Boolean(param1)))
                                                                                       {
                                                                                          §§push(§§pop() + §§pop().x * _loc25_);
                                                                                          if(_loc39_)
                                                                                          {
                                                                                             _loc26_ = §§pop();
                                                                                             if(!(_loc40_ && Boolean(_loc3_)))
                                                                                             {
                                                                                                addr03e0:
                                                                                                §§push(_loc3_.col1.y * _loc24_);
                                                                                                if(_loc39_)
                                                                                                {
                                                                                                   addr03eb:
                                                                                                   addr03ee:
                                                                                                   §§push(_loc3_.col2.y);
                                                                                                   §§push(_loc25_);
                                                                                                   if(_loc39_ || Boolean(_loc2_))
                                                                                                   {
                                                                                                      §§push(§§pop() * §§pop());
                                                                                                      if(!_loc40_)
                                                                                                      {
                                                                                                         §§push(§§pop() + §§pop());
                                                                                                         if(!(_loc40_ && Boolean(_loc2_)))
                                                                                                         {
                                                                                                            _loc25_ = §§pop();
                                                                                                            _loc24_ = _loc26_;
                                                                                                            §§push(_loc9_.x);
                                                                                                            if(!(_loc40_ && Boolean(this)))
                                                                                                            {
                                                                                                               §§push(§§pop() + _loc22_);
                                                                                                               if(!(_loc40_ && Boolean(_loc2_)))
                                                                                                               {
                                                                                                                  _loc27_ = §§pop();
                                                                                                                  addr044a:
                                                                                                                  _loc28_ = _loc9_.y + _loc23_;
                                                                                                                  if(_loc39_)
                                                                                                                  {
                                                                                                                     _loc29_ = _loc11_.x + _loc24_;
                                                                                                                     addr0465:
                                                                                                                     _loc30_ = _loc11_.y + _loc25_;
                                                                                                                     addr0462:
                                                                                                                     §§push(_loc29_);
                                                                                                                     §§push(_loc27_);
                                                                                                                     if(!(_loc40_ && Boolean(this)))
                                                                                                                     {
                                                                                                                        §§push(§§pop() - §§pop());
                                                                                                                        if(_loc39_)
                                                                                                                        {
                                                                                                                           addr0481:
                                                                                                                           §§push(Number(§§pop()));
                                                                                                                           if(!(_loc40_ && Boolean(_loc2_)))
                                                                                                                           {
                                                                                                                              _loc31_ = §§pop();
                                                                                                                              if(_loc39_)
                                                                                                                              {
                                                                                                                                 §§push(_loc30_);
                                                                                                                                 if(!(_loc40_ && Boolean(_loc2_)))
                                                                                                                                 {
                                                                                                                                    _loc32_ = §§pop() - _loc28_;
                                                                                                                                    if(!_loc40_)
                                                                                                                                    {
                                                                                                                                       §§push(_loc31_);
                                                                                                                                       if(_loc39_ || Boolean(_loc3_))
                                                                                                                                       {
                                                                                                                                          §§push(§§pop() * _loc17_);
                                                                                                                                          §§push(_loc32_);
                                                                                                                                          §§push(_loc18_);
                                                                                                                                          if(!_loc40_)
                                                                                                                                          {
                                                                                                                                             §§push(§§pop() + §§pop() * §§pop() + _loc21_.separation);
                                                                                                                                             if(!_loc40_)
                                                                                                                                             {
                                                                                                                                                _loc33_ = §§pop();
                                                                                                                                                if(_loc39_)
                                                                                                                                                {
                                                                                                                                                   §§push(b2Math.b2Min(_loc2_,_loc33_));
                                                                                                                                                   if(_loc39_)
                                                                                                                                                   {
                                                                                                                                                      addr04f8:
                                                                                                                                                      _loc2_ = Number(§§pop());
                                                                                                                                                      if(_loc39_ || Boolean(_loc3_))
                                                                                                                                                      {
                                                                                                                                                         §§push(param1);
                                                                                                                                                         if(_loc39_ || Boolean(_loc2_))
                                                                                                                                                         {
                                                                                                                                                            §§push(b2Math);
                                                                                                                                                            §§push(_loc33_);
                                                                                                                                                            if(!(_loc40_ && Boolean(param1)))
                                                                                                                                                            {
                                                                                                                                                               §§push(b2Settings.b2_linearSlop);
                                                                                                                                                               if(_loc39_)
                                                                                                                                                               {
                                                                                                                                                                  addr0534:
                                                                                                                                                                  §§push(§§pop() + §§pop());
                                                                                                                                                                  §§push(b2Settings.b2_maxLinearCorrection);
                                                                                                                                                                  if(_loc39_ || Boolean(param1))
                                                                                                                                                                  {
                                                                                                                                                                     addr0547:
                                                                                                                                                                     §§push(-§§pop());
                                                                                                                                                                  }
                                                                                                                                                                  §§push(§§pop().b2Clamp(§§pop(),§§pop(),0));
                                                                                                                                                                  if(_loc39_)
                                                                                                                                                                  {
                                                                                                                                                                     addr0556:
                                                                                                                                                                     _loc34_ = §§pop() * §§pop();
                                                                                                                                                                     addr0555:
                                                                                                                                                                     if(!_loc40_)
                                                                                                                                                                     {
                                                                                                                                                                        addr055e:
                                                                                                                                                                        addr0564:
                                                                                                                                                                        addr0563:
                                                                                                                                                                        §§push(-_loc21_.equalizedMass);
                                                                                                                                                                        §§push(_loc34_);
                                                                                                                                                                        if(!_loc40_)
                                                                                                                                                                        {
                                                                                                                                                                           §§push(§§pop() * §§pop());
                                                                                                                                                                           if(_loc39_ || Boolean(param1))
                                                                                                                                                                           {
                                                                                                                                                                              §§push(Number(§§pop()));
                                                                                                                                                                              if(!(_loc40_ && Boolean(_loc3_)))
                                                                                                                                                                              {
                                                                                                                                                                                 _loc35_ = §§pop();
                                                                                                                                                                                 if(_loc39_)
                                                                                                                                                                                 {
                                                                                                                                                                                    §§push(_loc21_.positionImpulse);
                                                                                                                                                                                    if(_loc39_)
                                                                                                                                                                                    {
                                                                                                                                                                                       _loc36_ = §§pop();
                                                                                                                                                                                       §§push(_loc21_);
                                                                                                                                                                                       §§push(b2Math);
                                                                                                                                                                                       §§push(_loc36_);
                                                                                                                                                                                       if(_loc39_ || Boolean(_loc2_))
                                                                                                                                                                                       {
                                                                                                                                                                                          §§push(_loc35_);
                                                                                                                                                                                          if(!_loc40_)
                                                                                                                                                                                          {
                                                                                                                                                                                             addr05bd:
                                                                                                                                                                                             §§push(§§pop() + §§pop());
                                                                                                                                                                                             §§push(0);
                                                                                                                                                                                          }
                                                                                                                                                                                          §§pop().positionImpulse = §§pop().b2Max(§§pop(),§§pop());
                                                                                                                                                                                          if(_loc39_ || Boolean(_loc3_))
                                                                                                                                                                                          {
                                                                                                                                                                                             addr05d4:
                                                                                                                                                                                             §§push(_loc21_.positionImpulse);
                                                                                                                                                                                             if(_loc39_)
                                                                                                                                                                                             {
                                                                                                                                                                                                addr05e2:
                                                                                                                                                                                                var _temp_43:* = §§pop() - _loc36_;
                                                                                                                                                                                                addr05e6:
                                                                                                                                                                                                addr05e4:
                                                                                                                                                                                                addr05e1:
                                                                                                                                                                                                _loc35_ = §§pop() - _loc36_;
                                                                                                                                                                                                §§push(_loc35_ * _loc17_);
                                                                                                                                                                                                if(_loc39_)
                                                                                                                                                                                                {
                                                                                                                                                                                                   §§push(Number(§§pop()));
                                                                                                                                                                                                   if(_loc39_)
                                                                                                                                                                                                   {
                                                                                                                                                                                                      _loc37_ = §§pop();
                                                                                                                                                                                                      §§push(_loc35_);
                                                                                                                                                                                                      if(!_loc40_)
                                                                                                                                                                                                      {
                                                                                                                                                                                                         addr060a:
                                                                                                                                                                                                         §§push(§§pop() * _loc18_);
                                                                                                                                                                                                         if(_loc39_)
                                                                                                                                                                                                         {
                                                                                                                                                                                                            addr0609:
                                                                                                                                                                                                            §§push(Number(§§pop()));
                                                                                                                                                                                                         }
                                                                                                                                                                                                         _loc38_ = §§pop();
                                                                                                                                                                                                         if(!(_loc40_ && Boolean(this)))
                                                                                                                                                                                                         {
                                                                                                                                                                                                            §§push(_loc9_);
                                                                                                                                                                                                            §§push(_loc9_.x);
                                                                                                                                                                                                            if(_loc39_ || Boolean(_loc3_))
                                                                                                                                                                                                            {
                                                                                                                                                                                                               §§push(_loc13_);
                                                                                                                                                                                                               if(_loc39_ || Boolean(this))
                                                                                                                                                                                                               {
                                                                                                                                                                                                                  §§push(§§pop() * _loc37_);
                                                                                                                                                                                                               }
                                                                                                                                                                                                               §§push(§§pop() - §§pop());
                                                                                                                                                                                                            }
                                                                                                                                                                                                            §§pop().x = §§pop();
                                                                                                                                                                                                            §§push(_loc9_);
                                                                                                                                                                                                            §§push(_loc9_.y);
                                                                                                                                                                                                            if(_loc39_)
                                                                                                                                                                                                            {
                                                                                                                                                                                                               §§push(_loc13_);
                                                                                                                                                                                                               if(_loc39_)
                                                                                                                                                                                                               {
                                                                                                                                                                                                                  §§push(§§pop() * _loc38_);
                                                                                                                                                                                                               }
                                                                                                                                                                                                               §§push(§§pop() - §§pop());
                                                                                                                                                                                                            }
                                                                                                                                                                                                            §§pop().y = §§pop();
                                                                                                                                                                                                            if(_loc39_)
                                                                                                                                                                                                            {
                                                                                                                                                                                                               addr0664:
                                                                                                                                                                                                               §§push(_loc10_);
                                                                                                                                                                                                               if(_loc39_ || Boolean(this))
                                                                                                                                                                                                               {
                                                                                                                                                                                                                  §§push(_loc14_);
                                                                                                                                                                                                                  §§push(_loc22_);
                                                                                                                                                                                                                  if(_loc39_ || Boolean(this))
                                                                                                                                                                                                                  {
                                                                                                                                                                                                                     addr0686:
                                                                                                                                                                                                                     §§push(_loc38_);
                                                                                                                                                                                                                     if(_loc39_)
                                                                                                                                                                                                                     {
                                                                                                                                                                                                                        §§push(§§pop() * §§pop());
                                                                                                                                                                                                                        §§push(_loc23_);
                                                                                                                                                                                                                        if(_loc39_ || Boolean(this))
                                                                                                                                                                                                                        {
                                                                                                                                                                                                                           §§push(_loc37_);
                                                                                                                                                                                                                           if(!(_loc40_ && Boolean(_loc2_)))
                                                                                                                                                                                                                           {
                                                                                                                                                                                                                              §§push(§§pop() * §§pop());
                                                                                                                                                                                                                              if(!(_loc40_ && Boolean(this)))
                                                                                                                                                                                                                              {
                                                                                                                                                                                                                                 addr06be:
                                                                                                                                                                                                                                 §§push(§§pop() - §§pop());
                                                                                                                                                                                                                                 if(_loc39_)
                                                                                                                                                                                                                                 {
                                                                                                                                                                                                                                    addr06c7:
                                                                                                                                                                                                                                    _loc10_ = §§pop() - §§pop() * §§pop();
                                                                                                                                                                                                                                    addr06c6:
                                                                                                                                                                                                                                    addr06c5:
                                                                                                                                                                                                                                    §§push(_loc7_.m_sweep);
                                                                                                                                                                                                                                    if(_loc39_ || Boolean(_loc2_))
                                                                                                                                                                                                                                    {
                                                                                                                                                                                                                                       §§push(_loc10_);
                                                                                                                                                                                                                                       if(!_loc40_)
                                                                                                                                                                                                                                       {
                                                                                                                                                                                                                                          §§pop().a = §§pop();
                                                                                                                                                                                                                                          if(_loc39_)
                                                                                                                                                                                                                                          {
                                                                                                                                                                                                                                             _loc7_.SynchronizeTransform();
                                                                                                                                                                                                                                             if(!_loc40_)
                                                                                                                                                                                                                                             {
                                                                                                                                                                                                                                                addr06f8:
                                                                                                                                                                                                                                                §§push(_loc11_);
                                                                                                                                                                                                                                                §§push(_loc11_.x);
                                                                                                                                                                                                                                                if(_loc39_ || Boolean(param1))
                                                                                                                                                                                                                                                {
                                                                                                                                                                                                                                                   §§push(_loc15_);
                                                                                                                                                                                                                                                   if(!(_loc40_ && Boolean(_loc3_)))
                                                                                                                                                                                                                                                   {
                                                                                                                                                                                                                                                      §§push(§§pop() * _loc37_);
                                                                                                                                                                                                                                                   }
                                                                                                                                                                                                                                                   §§push(§§pop() + §§pop());
                                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                                §§pop().x = §§pop();
                                                                                                                                                                                                                                                addr0722:
                                                                                                                                                                                                                                                §§push(_loc11_);
                                                                                                                                                                                                                                                §§push(_loc11_.y);
                                                                                                                                                                                                                                                if(_loc39_)
                                                                                                                                                                                                                                                {
                                                                                                                                                                                                                                                   §§push(_loc15_);
                                                                                                                                                                                                                                                   if(!(_loc40_ && Boolean(param1)))
                                                                                                                                                                                                                                                   {
                                                                                                                                                                                                                                                      §§push(§§pop() * _loc38_);
                                                                                                                                                                                                                                                   }
                                                                                                                                                                                                                                                   §§push(§§pop() + §§pop());
                                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                                §§pop().y = §§pop();
                                                                                                                                                                                                                                             }
                                                                                                                                                                                                                                             addr074a:
                                                                                                                                                                                                                                             addr0746:
                                                                                                                                                                                                                                             addr0744:
                                                                                                                                                                                                                                             §§push(_loc12_);
                                                                                                                                                                                                                                             §§push(_loc16_);
                                                                                                                                                                                                                                             §§push(_loc24_);
                                                                                                                                                                                                                                             §§push(_loc38_);
                                                                                                                                                                                                                                             if(_loc39_)
                                                                                                                                                                                                                                             {
                                                                                                                                                                                                                                                addr076f:
                                                                                                                                                                                                                                                addr0770:
                                                                                                                                                                                                                                                §§push(§§pop() * §§pop());
                                                                                                                                                                                                                                                if(!(_loc40_ && Boolean(param1)))
                                                                                                                                                                                                                                                {
                                                                                                                                                                                                                                                   addr076c:
                                                                                                                                                                                                                                                   addr0761:
                                                                                                                                                                                                                                                   §§push(_loc25_);
                                                                                                                                                                                                                                                   if(_loc39_)
                                                                                                                                                                                                                                                   {
                                                                                                                                                                                                                                                      addr0769:
                                                                                                                                                                                                                                                      addr076b:
                                                                                                                                                                                                                                                      §§push(§§pop() * _loc37_);
                                                                                                                                                                                                                                                   }
                                                                                                                                                                                                                                                   §§push(§§pop() - §§pop());
                                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                                _loc12_ = §§pop() + §§pop() * §§pop();
                                                                                                                                                                                                                                                if(_loc39_ || Boolean(param1))
                                                                                                                                                                                                                                                {
                                                                                                                                                                                                                                                   addr0786:
                                                                                                                                                                                                                                                   _loc8_.m_sweep.a = _loc12_;
                                                                                                                                                                                                                                                   addr0788:
                                                                                                                                                                                                                                                   _loc8_.SynchronizeTransform();
                                                                                                                                                                                                                                                   addr078e:
                                                                                                                                                                                                                                                   _loc20_++;
                                                                                                                                                                                                                                                   addr0784:
                                                                                                                                                                                                                                                   addr0780:
                                                                                                                                                                                                                                                }
                                                                                                                                                                                                                                                §§goto(addr0790);
                                                                                                                                                                                                                                             }
                                                                                                                                                                                                                                             §§goto(addr076c);
                                                                                                                                                                                                                                          }
                                                                                                                                                                                                                                          §§goto(addr06f8);
                                                                                                                                                                                                                                       }
                                                                                                                                                                                                                                       §§goto(addr0786);
                                                                                                                                                                                                                                    }
                                                                                                                                                                                                                                    §§goto(addr0784);
                                                                                                                                                                                                                                 }
                                                                                                                                                                                                                                 §§goto(addr074a);
                                                                                                                                                                                                                              }
                                                                                                                                                                                                                              §§goto(addr0769);
                                                                                                                                                                                                                           }
                                                                                                                                                                                                                           §§goto(addr076b);
                                                                                                                                                                                                                        }
                                                                                                                                                                                                                        §§goto(addr06be);
                                                                                                                                                                                                                     }
                                                                                                                                                                                                                     §§goto(addr0769);
                                                                                                                                                                                                                  }
                                                                                                                                                                                                                  §§goto(addr0761);
                                                                                                                                                                                                               }
                                                                                                                                                                                                               §§goto(addr076f);
                                                                                                                                                                                                            }
                                                                                                                                                                                                            §§goto(addr06f8);
                                                                                                                                                                                                         }
                                                                                                                                                                                                         §§goto(addr0788);
                                                                                                                                                                                                      }
                                                                                                                                                                                                      §§goto(addr076f);
                                                                                                                                                                                                   }
                                                                                                                                                                                                   §§goto(addr0609);
                                                                                                                                                                                                }
                                                                                                                                                                                                §§goto(addr060a);
                                                                                                                                                                                             }
                                                                                                                                                                                             §§goto(addr0746);
                                                                                                                                                                                          }
                                                                                                                                                                                          §§goto(addr0780);
                                                                                                                                                                                       }
                                                                                                                                                                                       §§goto(addr05bd);
                                                                                                                                                                                    }
                                                                                                                                                                                    §§goto(addr05e2);
                                                                                                                                                                                 }
                                                                                                                                                                                 §§goto(addr0722);
                                                                                                                                                                              }
                                                                                                                                                                              §§goto(addr0770);
                                                                                                                                                                           }
                                                                                                                                                                           §§goto(addr05e6);
                                                                                                                                                                        }
                                                                                                                                                                        §§goto(addr05e4);
                                                                                                                                                                     }
                                                                                                                                                                     §§goto(addr0722);
                                                                                                                                                                  }
                                                                                                                                                                  §§goto(addr05e4);
                                                                                                                                                               }
                                                                                                                                                               §§goto(addr0547);
                                                                                                                                                            }
                                                                                                                                                            §§goto(addr0534);
                                                                                                                                                         }
                                                                                                                                                         §§goto(addr05e6);
                                                                                                                                                      }
                                                                                                                                                      §§goto(addr055e);
                                                                                                                                                   }
                                                                                                                                                   §§goto(addr05e6);
                                                                                                                                                }
                                                                                                                                                §§goto(addr078e);
                                                                                                                                             }
                                                                                                                                             §§goto(addr0564);
                                                                                                                                          }
                                                                                                                                          §§goto(addr0686);
                                                                                                                                       }
                                                                                                                                       §§goto(addr0555);
                                                                                                                                    }
                                                                                                                                    §§goto(addr0790);
                                                                                                                                 }
                                                                                                                                 §§goto(addr0556);
                                                                                                                              }
                                                                                                                              §§goto(addr0664);
                                                                                                                           }
                                                                                                                           §§goto(addr04f8);
                                                                                                                        }
                                                                                                                        §§goto(addr06c7);
                                                                                                                     }
                                                                                                                     §§goto(addr05e1);
                                                                                                                  }
                                                                                                                  §§goto(addr05d4);
                                                                                                               }
                                                                                                               §§goto(addr0481);
                                                                                                            }
                                                                                                            §§goto(addr0462);
                                                                                                         }
                                                                                                         §§goto(addr0465);
                                                                                                      }
                                                                                                      §§goto(addr06c6);
                                                                                                   }
                                                                                                   §§goto(addr06c5);
                                                                                                }
                                                                                                §§goto(addr0481);
                                                                                             }
                                                                                             §§goto(addr05d4);
                                                                                          }
                                                                                          §§goto(addr03eb);
                                                                                       }
                                                                                       §§goto(addr03ee);
                                                                                    }
                                                                                    §§goto(addr03e0);
                                                                                 }
                                                                                 §§goto(addr0563);
                                                                              }
                                                                              §§goto(addr0744);
                                                                           }
                                                                           §§goto(addr044a);
                                                                        }
                                                                        §§goto(addr037c);
                                                                     }
                                                                     §§goto(addr0788);
                                                                  }
                                                                  §§goto(addr0322);
                                                               }
                                                               §§goto(addr0323);
                                                            }
                                                            §§goto(addr030a);
                                                         }
                                                         §§goto(addr02f4);
                                                      }
                                                      §§goto(addr0325);
                                                   }
                                                   §§goto(addr02f3);
                                                }
                                                §§goto(addr02be);
                                             }
                                             §§goto(addr02ef);
                                          }
                                          §§goto(addr02cb);
                                       }
                                       §§goto(addr02c8);
                                    }
                                    §§goto(addr0323);
                                 }
                                 §§goto(addr0291);
                              }
                              §§goto(addr031a);
                           }
                           §§goto(addr0291);
                        }
                        §§goto(addr0294);
                     }
                     addr0798:
                     _loc5_++;
                     continue;
                  }
                  §§goto(addr0262);
               }
               §§goto(addr0325);
            }
            §§goto(addr0798);
         }
         §§push(_loc2_);
         §§push(-1.5);
         if(!(_loc40_ && Boolean(this)))
         {
            §§push(§§pop() * b2Settings.b2_linearSlop);
         }
         return §§pop() >= §§pop();
      }
   }
}

