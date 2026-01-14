using UnityEngine;
using System.Collections;

public class Robo : MonoBehaviour {

	// Use this for initialization
	void Start () {
	
	}
	
	// Update is called once per frame
	void Update () {
		if (Input.GetKeyDown(KeyCode.Space)) {
			animCnt += 1;
			if (animCnt >= ssRoot.ListInformationPlay.Length) {
				animCnt = 0;
			}
			ssRoot.AnimationPlay(animCnt, -1);
		}
	}

	private int	animCnt = 0;

	public Script_SpriteStudio_PartsRoot ssRoot;
}
