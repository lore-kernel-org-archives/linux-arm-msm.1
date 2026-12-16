Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422292;
	b=o3hrOOFmmjaxxXkY7UD3D4lJ1MRZwFTYR4bug5UhiMjfVE8SRyiMJiNY2Pp41nwMEwjo
	 Goow5QVKWuYoxEcy5wTGNcvYv7PaA1X3yb9Y7zcpqCHk2MMuzRUjmORG6KFwJpumV6dwB
	 OivWI6dJB/cq10h34DqFBM3K0drKX0GpfD2b2w+qzFQyf51Xhpj82vnkt9P4lH1UIDRSw
	 ZRI+OWhHGWqelqvFS422HWybkJwLdmj+F1utWaI2/c07sBjOR8X60XzJvFhP9pVJum7Un
	 PpDM4HhQ98Qjq3tPvsdF4WBeoykb7is3iOcTrKyWbmjmcJc9Cix+VVLHibTIQztIHhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AwyhrVDQEXIr1NUxwhycKKOksKNm3ZeJaw7M3GI4NmA=;
	b=vshORYjAh43tfc/GEO9ClHiv4I0QP2N1hHDpn9+AuAl+i6WIqEBXwmMUT5g2PwGokDfr
	 yhzkvKFzawhUzzs3oSy4ExdMhbkyJt81n9qpIatu51dvXC1ZS+HmQzaTah6y8UwXSOyR4
	 jIpDCKohdPCG4VLynwHNMJYDp1Nm2BP+E5zz0WoGV7yKOGtazrWwS3LNOzwSvmemh8FE6
	 Yw/Ia5owYiJuh09vfzd7gOgclKsxdArEZU5sxaVH4uX7kAnsP04aiQb1cflEKCG5jHCIz
	 dDT0tsrishxs/YS0ddiVkh5v0OMoNVIlUbJCamqOh5S6IrFFT0w/yABYVz6YhHbLmNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XKT4g4Pa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CovOl2PP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F678606A32C
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F678606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XKT4g4Pa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CovOl2PP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb1Hd1449314
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:58:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AwyhrVDQEXIr1NUxwhycKKOksKNm3ZeJaw7M3GI4NmA=; b=XKT4g4PasRpnK3ra
	FNA6HFTL0KMtAh/tH3OgcwRRZV78sIzfAhVrHgZdC9Qxm2gW3+vERgoOIumAzcfR
	Eq8M51h+Bi0QFEVDQnJYqw3rLKYaDuU6gGRkHDAcbKqMEFkfIvlbXEvZySQvezfX
	qH25/AHkdJhFxQInTKlm+xbzNobr5f5K7XTiqE27uCSP+Auzns7AUDWoFEdrGS6l
	ub6x462sJCRqSh3jIZvBer866WwyYQ3uWjWVxvOOPUZOFsLU5qpEyaPcFyQjTnHi
	2k5JeYFhRpQKJiWCNkZnGjKCpqQkvm1ai1oSWoo+THb2q3A80icBQmw3NzL1AgEc
	EPYjyg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse7073h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:58:10 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5364f562140so35792531cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422290; x=1798027090; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwyhrVDQEXIr1NUxwhycKKOksKNm3ZeJaw7M3GI4NmA=;
        b=CovOl2PPrUtNLxPxTngxfYoVxcEcY6J3jz+m4iNO4uv4rYBt1p0OtZXfoLSi0uEKCy
         EFRdXjEHI1wDbf6m9a+bUsiUhdBVc7qztV0xiuw+W61WqpSI1el9Lv+JiARB/NKrPU9+
         Djznk+zXyFKUEu3niCRy3UMl5IXClCcuGddXJAIdsH8uHxIViyeM6YUxaBYQpbVgBfkF
         7orCWkK/1YRMmtpcWdWgaSCR/5BdlBlozZP2s6XsxCAOFj8Xc4ReKUnxc3aaAT0ncaFi
         IeIW9MYM94+CgQqZ+ntJk/LQaYBDKFXoBQj8dMQ7+XJD8hAfuUrgJZUbM21qXAfrw6+D
         S7lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422290; x=1798027090;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwyhrVDQEXIr1NUxwhycKKOksKNm3ZeJaw7M3GI4NmA=;
        b=rJlH70IzuHf2O51e10TAaUlYoaLlAguY1ggxEfmWVU3cfret6hvkiJ22gt1ReOBfmJ
         uQNuXIt9V9lyiau/IO+k4j+xNUrncAXOUiH0mxxADa870LzlpDDUvUZrnlGlIdP7NxAk
         ksxp/iUmtzA2fFnJkhIw6H29axdlFn/VnLqFv+6/urvaCmXZKeYPrASQfyDOD0nkersN
         GXVWgyxgCjZKxrk6Zd1zZA/qnQXGC16l1DndbrQLViLrjV+G4Xc+W8i8vgL6Xet4We6K
         yDlsZpP5sU6C/YThOiJMpjyVlkb2LVkR1SwpNQPgHPbsIua/lsf9JK2Tx+0XDYZVLEqd
         eQkw==
X-Forwarded-Encrypted: i=1; AL+hErHRVRcef0vZeJLEfxpTMgY8Z9aJQ7QKKO/eEwdxRZYJ2vISO4Mtq+8ioCQSirIj4vQdyfgGhWMHNRTlGS1T@vger.kernel.org
X-Gm-Message-State: AB4q+uEM0NwZIMMZZytfcwqIbOPuJU5nfN28RdT7r7Xbkiy4ww1+WDXh
	EkrvfXlyJg21cKGESui3NoHL4w9QtSSr3yV7azoOEpSGlVehg1uEudNG1qzn/K6giAMQQ+G/psB
	/v3ErRYLRLnfNpIGPXJTg6CiSBh75QvVF6a/TLCzMExr9vx9mOGEYlAj6lcb+M0qJ9BOx
X-Gm-Gg: AZFdTZe9RZdXkuVauN81JENGqojssD7DysXA1aUJSmm2Oura2/BMvkvJjA5zuuPyxzu
	IR9yQG5Jhj9B5VPetNcqLB/DekYki2ClUvj1nNGgmLH2DxLGvO1c+Lek9qnOIoJ33mOmvhD71S9
	BtEfQTzAVZkRKvSBjDpUwKUtB+WBTNLvPF4WeVhSKtyi+AoMRCxYuUoflje/y1gAxtxs1otqaLU
	n+6hBJenVbnowZz8sqAZLWrKYC8kgy5dkHrY2plL/NJT3TsgO8fKxyM4q7llu02CmG2CLlfgaFc
	irfwLeqa7rIgB4rBVnEe5XeHATg0d8rAUEAlx2jfmaGWixpLNVEJu1lgLWmpfn9ZAOfUOeGdfRR
	XhDP4bFCJaBln6VvhISgCnOGzLWNOz4jXJU+nYx9fBuQRIT8qNGMfL9lWAPxaqii2cghsZnkoI+
	kfc+GUnnzelVfcRbMrNTrpHw/gSvqM/i/6ClME7jAyFr3uNZu0Tm79L6+JQZi6ukjkJxJdTjZs
X-Received: by 2002:a05:622a:590b:b0:560:495:1dda with SMTP id d75a77b69052e-5603fdde414mr26559801cf.21.1797422290064;
        Wed, 16 Dec 2026 03:58:10 -0800 (PST)
X-Received: by 2002:a05:622a:590b:b0:560:495:1dda with SMTP id d75a77b69052e-5603fdde414mr26559661cf.21.1797422289678;
        Wed, 16 Dec 2026 03:58:09 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040cbb2sm1150222e87.60.2026.12.16.03.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:58:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:58:02 +0200
Subject: [PATCH 2/2] ASoC: codecs: wsa881x: keep the PA gain across speaker
 power-up
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-wsa881x-pa-gain-v1-2-4508f1e8322b@oss.qualcomm.com>
References: <20261216-wsa881x-pa-gain-v1-0-4508f1e8322b@oss.qualcomm.com>
In-Reply-To: <20261216-wsa881x-pa-gain-v1-0-4508f1e8322b@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3361;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=G0ixGnohVrxSeVW4rtLEFsZIASlbFpL1XAUTRIqhAIM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrInzM0sfcCbqVKBm+3ITHeuWFle4EktSV3KCNZ
 fayp8SoQoeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayJ8zAAKCRCLPIo+Aiko
 1VZfCACWaVOTxw4fHkEDn6+zbF2+Tq0fCNcVxwbHjC7DD2emysQCzvVInm7ZSNQBejCRZj1EHoB
 LCruZ74CgaMjRPqGvok51sVsqxR8xXlXc229nDdO5B6eT5eDzhTFXNk0Abl+AS0MKyx8mS1TIrX
 qJnWzq9XZQh4tVKG4mm1/lPnorrKb15dLlDr3yHXuYnehA3uCfzLOyCIb/Caeqc1p2xCoxh5Wgc
 tnJsh7QIu3vhOEIZ6BmkAPZoID1Odt4dCUpbSAdWf0wY6juHSp7HlMeCkE9qTgX5LjmNjyNcYKT
 XhK133dgRhmKMPfzchBMfOVUKGQMdD+fys27KAlGuHRZ4s6v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX9rtM/3wyqSI4
 2cFE2cJdjwFm0C9VI/hZAobKJJ4kjyjf0d39cMvGmx3VULBNXZ1LGgh6UYtrKnQoCDokUuPw0ld
 V7jM2cPoDJ2YD9S++AmEOwH7oYH6AcE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXyveTmz3E6sgH
 NsfYGuEQa0kTfeACZ0eusKKUDcDIiJA+qv00M/oHX+XuahxsH1EaWhhLoTKvnNFRFUqbteUt0uL
 jdLR4R+gD0IvwSjbxeslNu9j9n1iXySaP+Ox/KnprTTphvOHpExcbA4bVbpmE4EC0DDCo38uJaR
 6MW1dp4P66qPkJvoGnePyfw9/e0HltF/cgvQTVcIEaHFCr8Y2ZADPa1gccwdeL8AEfx6ePnAVAA
 rIN1UP97lamOkNHVl5PTOMi+Jg0C2gCZpWWjIzqPwbnnCODCCXXaopvSts9uKWw1AAnS0kC8uW7
 +ys99uBLEfqmaEtyv3bVMFKjFRl6ygKbtvmuYmCTrpXVoSGMyGpcmncMBdHwWenqbOrHEbMxTlx
 iBpKfgqiywFvlGCZrhEMCvX6IUHorEz3C7cN1qYUSCZegSdz6V2xar0NJMaLiWPWPbyCosU9lQe
 LImw14Un0wcMm499WeA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b227cd2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=Ngq--OICQLjwbbbXlwMA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: TT_hCf_Vj-9oxqU0T4rJbC86OFjB7OJP
X-Proofpoint-GUID: TT_hCf_Vj-9oxqU0T4rJbC86OFjB7OJP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

The power-up sequence of the speaker PA writes 0x41 to SPKR_DRV_GAIN,
which sets the PA gain to 12 dB. Each playback then runs at 12 dB, and
"PA Volume" reads back 12 dB, whatever was set before.

Save the gain before the sequence and ramp back to it once the PA is
powered up, the same way a change of "PA Volume" ramps the gain.

Fixes: a0aab9e1404a ("ASoC: codecs: add wsa881x amplifier support")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 sound/soc/codecs/wsa881x.c | 38 +++++++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/sound/soc/codecs/wsa881x.c b/sound/soc/codecs/wsa881x.c
index d88adf2d0c6f..dff53953ccd3 100644
--- a/sound/soc/codecs/wsa881x.c
+++ b/sound/soc/codecs/wsa881x.c
@@ -673,6 +673,7 @@ struct wsa881x_priv {
 	int active_ports;
 	bool hw_init;
 	bool drv_gain_init;
+	unsigned int pa_gain;
 	bool port_prepared[WSA881X_MAX_SWR_PORTS];
 	bool port_enable[WSA881X_MAX_SWR_PORTS];
 };
@@ -740,21 +741,10 @@ static int wsa881x_component_probe(struct snd_soc_component *comp)
 	return 0;
 }
 
-static int wsa881x_put_pa_gain(struct snd_kcontrol *kc,
-			       struct snd_ctl_elem_value *ucontrol)
+static void wsa881x_ramp_pa_gain(struct snd_soc_component *comp, int max_gain)
 {
-	struct snd_soc_component *comp = snd_kcontrol_chip(kc);
-	struct soc_mixer_control *mc =
-			(struct soc_mixer_control *)kc->private_value;
-	int max = mc->max;
-	unsigned int mask = (1 << fls(max)) - 1;
-	int val, ret, min_gain, max_gain;
+	int val, ret, min_gain;
 
-	ret = pm_runtime_resume_and_get(comp->dev);
-	if (ret < 0 && ret != -EACCES)
-		return ret;
-
-	max_gain = (max - ucontrol->value.integer.value[0]) & mask;
 	/*
 	 * Gain has to set incrementally in 4 steps
 	 * as per HW sequence
@@ -779,6 +769,23 @@ static int wsa881x_put_pa_gain(struct snd_kcontrol *kc,
 
 		usleep_range(1000, 1010);
 	}
+}
+
+static int wsa881x_put_pa_gain(struct snd_kcontrol *kc,
+			       struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *comp = snd_kcontrol_chip(kc);
+	struct soc_mixer_control *mc =
+			(struct soc_mixer_control *)kc->private_value;
+	int max = mc->max;
+	unsigned int mask = (1 << fls(max)) - 1;
+	int ret;
+
+	ret = pm_runtime_resume_and_get(comp->dev);
+	if (ret < 0 && ret != -EACCES)
+		return ret;
+
+	wsa881x_ramp_pa_gain(comp, (max - ucontrol->value.integer.value[0]) & mask);
 
 	pm_runtime_put_autosuspend(comp->dev);
 
@@ -925,6 +932,9 @@ static int wsa881x_spkr_pa_event(struct snd_soc_dapm_widget *w,
 		snd_soc_component_update_bits(comp, WSA881X_SPKR_OCP_CTL,
 					      WSA881X_SPKR_OCP_MASK,
 					      WSA881X_SPKR_OCP_EN);
+		wsa881x->pa_gain = snd_soc_component_read_field(comp,
+						WSA881X_SPKR_DRV_GAIN,
+						WSA881X_SPKR_PAG_GAIN_MASK);
 		regmap_multi_reg_write(wsa881x->regmap, wsa881x_pre_pmu_pa_2_0,
 				       ARRAY_SIZE(wsa881x_pre_pmu_pa_2_0));
 
@@ -933,6 +943,8 @@ static int wsa881x_spkr_pa_event(struct snd_soc_dapm_widget *w,
 					      WSA881X_PA_GAIN_SEL_REG);
 		break;
 	case SND_SOC_DAPM_POST_PMU:
+		wsa881x_ramp_pa_gain(comp, wsa881x->pa_gain);
+
 		if (wsa881x->port_prepared[WSA881X_PORT_VISENSE]) {
 			wsa881x_visense_txfe_ctrl(comp, true);
 			snd_soc_component_update_bits(comp,

-- 
2.47.3

