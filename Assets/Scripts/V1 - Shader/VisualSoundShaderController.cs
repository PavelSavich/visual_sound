using UnityEngine;

public class VisualSoundShaderController : MonoBehaviour
{
    [SerializeField] 
    private Material material;

    [SerializeField]
    private AudioSource audioSource;

    private float[] _data;
    private float[] _dataLeftChannel;
    private float[] _dataRightChannel; 
    private float[] _frequencyBand = new float[8];


    private void Awake()
    {
        _data = new float[512];
        _dataLeftChannel = new float[512];
        _dataRightChannel = new float[512];
    }


    private void LateUpdate()
    {
        SampleAudio();
        //SetFrequencyBands();

        material.SetFloatArray("_Frequency", _data);
    }

    private void SampleAudio()
    {
        audioSource.GetSpectrumData(_dataLeftChannel, 0, FFTWindow.BlackmanHarris);     
        audioSource.GetSpectrumData(_dataRightChannel, 1, FFTWindow.BlackmanHarris);
        
        for (int i = 0; i < _data.Length; i++)
        {
            _data[i] = Mathf.Max(_dataLeftChannel[i], _dataRightChannel[i]);
        }
    }

    private void SetFrequencyBands()
    {
        int count = 0;

        for (int i = 0; i < 8; i++)
        {
            float average = 0;

            int sampleCount = (int)Mathf.Pow(2, i) * 2;

            if (i == 7)
            {
                sampleCount += 2;
            }

            for (int j = 0; j < sampleCount; j++)
            {
                average += _data[count] * (count + 1);
                count++;
            }

            average /= count;

            _frequencyBand[i] = average * 10;
            Debug.Log($"Frequency band {i}: {_frequencyBand[i]}");
        }
    }


}
