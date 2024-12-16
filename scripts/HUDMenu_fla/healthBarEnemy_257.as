package HUDMenu_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.healthBarEnemy_257")]
   public dynamic class healthBarEnemy_257 extends MovieClip
   {
       
      
      public function healthBarEnemy_257()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}
