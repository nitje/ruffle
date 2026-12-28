package {
    import flash.display.MovieClip;
    import flash.events.Event;
    import flash.events.SampleDataEvent;
    import flash.media.Sound;
    import flash.media.SoundChannel;
    import flash.media.SoundMixer;

    [SWF(frameRate="24")]
    public class Test extends MovieClip {

        private var sound:Sound = new Sound();
        private var channel:SoundChannel;
        private var calls:int = 0;
        private var complete:int = 0;
        private var ticks:int = 0;
        public function Test() {
            sound.addEventListener(SampleDataEvent.SAMPLE_DATA, fill);
            channel = sound.play();
            trace("channel: " + (channel != null));
            if (channel) channel.addEventListener(Event.SOUND_COMPLETE, function(e:Event):void { complete++; });
            addEventListener(Event.ENTER_FRAME, step);
        }
        private function fill(e:SampleDataEvent):void {
            calls++;
            if (calls == 2) channel.stop();
            for (var i:int = 0; i < 2048; i++) {
                e.data.writeFloat(0.25); e.data.writeFloat(-0.25);
            }
        }
        private function step(e:Event):void {
            if (++ticks == 16) {
                trace("stopped in callback: " + (calls == 2));
                trace("no completion after stop: " + (complete == 0));
                removeEventListener(Event.ENTER_FRAME, step);
            }
        }
    }
}
