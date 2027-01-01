// 한 번 시작한 반복음을 재사용한다. 매 프레임 같은 파일을 다시 열지 않는다.
int wind = -1;

void EnterField()
{
    if (Services.Sound.IsActive(wind))
        Services.Sound.SetVolume(wind, 0.8, 0.4);
    else
        wind = Services.Sound.Play("media/wind.wav", 0.8, true, 1.0, 0.4);
}

void EnterHouse()
{
    Services.Sound.Stop(wind, 1.5);
}

bool ChangeWind(float ratio)
{
    return Services.Sound.SetPitch(wind, ratio);
}
