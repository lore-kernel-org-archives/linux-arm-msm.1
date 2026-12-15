Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322115;
	b=1ylfZH93DSNJJDr86pYMT4foZguvO7AjNlytd/BQLuvrshOmt4/APmB1DbDyWK86Y3d2
	 8W8QbBWWeC9Kou40xjI2DfwZh4nIXnMB+aeG8i6igzxT7/VdVYqFkk4GGhD0UCMctAmZa
	 RAUzWGQfDkzH/ZdsXi/WaL0LkJn0m2OmnE/2nIeJZWtrTqHz7cm1EHbUT40VAcqT5BZh3
	 oiOfAutCJHd0gwMyOjOXtQ2r3LAQt5F7xHwosqyow5prBRnSxY+EtSe0yhwzrMECoUZQu
	 qZR/4MN5VdDN600WPMXOAz/QETd6YlAxrg4wfSO8qG5BQjBHYGhjr1/3vx4Yw1GjHCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KAU/uYYL4AfFsvK51x4YZgB5MLqW/QEKnxZj42YvDRo=;
	b=UCHkUqeznlHku6axqsW+eaG88hk53ubv6Nh7iS+jEZ927Iiycprb3v6CvSFjzrEK+xiC
	 4AImg4dwmrxUN+a8m/WfJjL72ENez24MXPdvpe/bxpxMGRIYOodEdnviJFfyBBeB7pS8s
	 YWjaJV3q0REITDdUvTaXSA8k+/jOumZAP2CxoWhE3DyLXK1VXK7SKy+XkhDwvhljGrKnp
	 NCrkHNBKdeqBsevp0XguA+dPL5lqgo+wQLaFt9rO/VXTH2vWo713385bW3WhPxQLaK5gf
	 MJBijEZ0HBMH7eJqkvqZu8zdAz1kbVLPjMpZMVUHilyB/6Iz/v/mjTJWPg37SzIqd0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="J/j2Gok6";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ejd7+8Pl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F60D606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F60D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J/j2Gok6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ejd7+8Pl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nGm11748712
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:08:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KAU/uYYL4AfFsvK51x4YZg
	B5MLqW/QEKnxZj42YvDRo=; b=J/j2Gok6Suv0y/UpFyV+EHfihbXAWvSnM/lx7p
	yTOealh+rAyvbPQmGd5683oSfSfhd02/D5lxWIyXHF9KGONtkTEYnl2RSrvIc2i+
	luOkb2FNeHwZH5a3X7nok68s9IV0p2HRT676lChAsCWZvLJwb3+q9T//r18rxoVI
	e9ABQlb1r0xgSrl/uSWJijAd1PEGMG/5dhCb1SmNYK6bM0biK/Y1qinsgA/7sa8M
	EyiHNTxwbAlo5FRblRt454NUAFs+lILsVep8hZBLHNodZ8lnDPDnsQYjypdtBMTH
	o2OQRBFh5DkrR6qZNhXdY2L4kdXOT91GzmnpBWqR4Vx/pgsg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma09r4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:08:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536778a8137so8089481cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:08:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322113; x=1797926913; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KAU/uYYL4AfFsvK51x4YZgB5MLqW/QEKnxZj42YvDRo=;
        b=ejd7+8Pl5BXiWeghzngEBPhVJlsAKcre08FAQbCneueckGVl9Bq3p1Xr7VPHi4Vf8S
         pGZjn71hV0c0c7dEaKfTnuAM9Ig27PTnqtP+No3vKIjxdIHZbrwzQJVRvS9gr9Np6w3h
         kCD16QLC0UOMzOEQAkXl72MRnZZkZ2MIHH7LaRJ0+o+p63SWcNDR4mOYM5cnfkeZaKWd
         7LWmYcnPAvjLY1ZBRde+libJhpVTaYyYW4qMWufIyUd6lgUTqpXQJSBNuaiAhG5kr+Fr
         JBq0x9toWVw1maRzpz9NgRXpeBEYOUQtUmVuIY42O8Ag/ZWnahTZOcpwo1PeMC+90TkI
         03/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322113; x=1797926913;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KAU/uYYL4AfFsvK51x4YZgB5MLqW/QEKnxZj42YvDRo=;
        b=j23+dUCO/iydowRdUv4KB4ngJxsrzDuFgxTFGvIQZ0JBOQsm3GJhjKnbAcNZB5tV3K
         CF79zGr5roDWTWDfRxGT9AMJjyPfr9XCTVnDqqtDu5sXXrF5exvmD5IirrgQxH/DI0Av
         ctLqJb9sEBsokUQC4NYZt4qw5tD1KR7f9KpMPDCZH6LuC41kGjkok/rYLgGTMxVlWeW2
         y5Um0bff2rC4LeW6ljYCoi3+4H5xCejz1M1OxI/ujt2A4AazGZwbntcxhjNMM9f7Uoio
         VcpVmMMroWRiOtosEi+47nCvFHSklqw2ebfY60BAy5lUOslOzs95ztJtVUoo5g3sMS5S
         oHVg==
X-Forwarded-Encrypted: i=1; AL+hErHThRTG1U3JLGayIPEnunFtvbbyS+pfbfD/8e/f45fqktUfYy0QXI3ZfwKhjnrmRh+0gyf9FiR3Ndh4YHp5@vger.kernel.org
X-Gm-Message-State: APuU4Z8p6cmfSKSiqtmcX4FSklqXke73k/IeAKXk8UhhU8Ux04iJT9B9
	eApKTQBRM3qySpHstZXbIfpARHNKlfPlYX1O6H3cGRkZJ7ImhLTgX6IoMn+RvxT+rSCKvQOcd3e
	g265h8U+Z7sXU5TNG9WcP33XhCgHL2n7LdeYGGpvr1cefjESFPz9EvZB4KCYETBEJCIZ/YiqLFO
	XG
X-Gm-Gg: AZFdTZcGZjPLzrLVO7zVYjv6AvdLbMffRB0jAyYQijE42aqklXBHhb4vVqpx+AZshX4
	vLP7/giMnmHSy9Ph6/tqsKfVPFKLH4X/o12LVjmO6ohauYU6n5DoN7vR7XkSNq+LuZnSJNxa7VN
	IWQFVDoQItS5ightxAlki9scqmOA6e1wQc9fZGlDRHozzBzVQfq4PRkSz9n+NnxD+VMbwYzf4oK
	w3r5nBXKCdUpSj1vayc0uJP0E6di1SA++6Dlt9pbQh8vcCqENnKdOcK7JaXc1sKsqOSq71HerFA
	N5FKyhX3oPeZUFNRo51UdU/LR1KmGo+JAMXmKKg4h+VodRhSVhPZO/7gxN7nT3qOHqbn4eUghwX
	f/W6iBRL5+FU+uWdObxDY3KtnIW/6X/42beOhVZX6YVhrBeRh3XgrSSW2scXECVepyRdMA/lt4C
	eS3w8Fdpb32uUfLNM0ld1QO5bLwnDBVbd6BUvH2TvA+SWPXne1xOVx8v3+9cThcvZePfTZ06Rv
X-Received: by 2002:ac8:6101:0:b0:560:2272:5937 with SMTP id d75a77b69052e-56022725d42mr103118151cf.31.1797322113161;
        Tue, 15 Dec 2026 00:08:33 -0800 (PST)
X-Received: by 2002:ac8:6101:0:b0:560:2272:5937 with SMTP id d75a77b69052e-56022725d42mr103117861cf.31.1797322112507;
        Tue, 15 Dec 2026 00:08:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8da83e851sm1980981fa.25.2026.12.15.00.08.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:08:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:08:27 +0200
Subject: [PATCH] ASoC: hdmi-codec: use the parameters of the backend in
 prepare()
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
Message-Id: <20261215-hdmi-codec-rate-v1-1-ab698bee5701@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHr1IGsC/yXMSwqDMBRG4a3IHfeCidTXVoqDPH71FqqSqAji3
 pva4Tc456SIIIjUZicF7BJlnhLUIyM3mmkAi08mnetSafXk0X+E3ezhOJgVbFFXGg1MAUupWgJ
 6Oe7jq/s7bvYNt/42dF1fMs4eenMAAAA=
X-Change-ID: 20261215-hdmi-codec-rate-be872e9ea3eb
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Maxime Ripard <mripard@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-sound@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3101;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=h6Df6fWJ48R88oBE9X0S5S/SiZH7rHBJNwCIer2g3xg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIPV71+iPVSOzPNGGhpWr2H7F2xvfiRbayps/I
 OFH7bRP0pmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayD1ewAKCRCLPIo+Aiko
 1QKECACBXtGqhAtKXu1ZBt2hThs3i5b2rYZ0uICWMxRIiu9scGS/fKoxV3DVYMkWKNySzfwMuCh
 73P3KfqetEDee13XM4RsR28WXhmnY/uZ34owkIZyPcFDElBH/d9ryHV+nliUKxU5wSEmnEMzEbD
 c38KeE9+i64H7mdUeyltai4mE9BDArPrTS9yyANZG8/IQTJpUE5l06/zjFJ0d7RStWw1FQ244r/
 sPqrALAeVQQcOIkhP32Fm5cXIdr4eaq4WJVjjEN4woGhklHyh5I+YWQ9aBBakOOOtrf8TMQjc2C
 JJB5i/fXRbk0yNeWe+VpQi0q7Evp4m+IaQq+7QwM3DPXYXDs
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX+FEb73BDGxX2
 jies+6N7UuWbV5tdmPmzffCoYu4QeFEXZaKNR1PVwsihPhdizG5P0g+DpDABP+EtXRyqv5twK67
 u0LMrbkFkyNY3yab5fga4MHY4lUKF/M=
X-Proofpoint-GUID: Jkhpbwui8Jng7ShI_0jsIkTq2mWjsf_w
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b20f582 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=bPoOXIvB3aJkCv9A6GEA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX4oDA6ly2t6R1
 2LqKrbgWeErQkidchBEzpDSQ/uwpeF+ijYPI+fZ5k6o6CIvqo5JXfy6CZh79DujvljI+LUk4cU8
 S1WSEkaaupycHfHoO2Pg6NQvSyudcJhWNSZ9nnz2YR+kNh2f1US0gf5mPj5wDtRzIzI2v2VCHWO
 H6PyNzv7wq3+ZyIJ6i9sLU7/4hMHs8fYjRxA00nBubtgBXC33QjiNEjkIop1QAchZpNymn8gU+9
 x3gijRTR5rkQnF1f02EcJ7hpo1mcNPtcaPcGw3LPPVcCv/LtbDRNww42mVzFbk2MWjyGT5iSyas
 l+H6W8x/0eYHo6CYetxc51s0jtKwPhn5VnZ35z8679ZcI1M8Bn8Qu3tcqS4yvaY8qvwPvbiQcF7
 qznLlk9+zNQl2r4fm/YLZU2dtCSac2SleS4AuU5qOzaRJ85Ib+4XAMJwUMRw635GoSc55Tape9v
 8IJAWsTyyhrlcOeJX5g==
X-Proofpoint-ORIG-GUID: Jkhpbwui8Jng7ShI_0jsIkTq2mWjsf_w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150032

Qualcomm DB820c plays everything but 48 kHz at a wrong speed over HDMI:
32 kHz streams at 21.3 kHz, and 96 kHz streams at 192 kHz. The ADSP
converts all streams to the 48 kHz of the backend, but the HDMI
controller gets set up for the rate of the frontend.

With DPCM, the parameters of the frontend and the backend can differ by
design, here the ADSP converts between them. But the substream of the
backend shares the runtime of the frontend, and hdmi_codec_prepare()
takes the rate, format and channels from there. The fixed up parameters
of the backend are only passed to hw_params().

Save a copy of them in hw_params(), as the parameters passed there don't
outlive the call, and use it in prepare().

Fixes: 2fef64eec23a ("ASoC: hdmi-codec: Add a prepare hook")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 sound/soc/codecs/hdmi-codec.c | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/sound/soc/codecs/hdmi-codec.c b/sound/soc/codecs/hdmi-codec.c
index d3bbca231729..d130aab72070 100644
--- a/sound/soc/codecs/hdmi-codec.c
+++ b/sound/soc/codecs/hdmi-codec.c
@@ -287,6 +287,7 @@ struct hdmi_codec_priv {
 	unsigned int chmap_idx;
 	struct mutex lock;
 	bool busy;
+	struct snd_pcm_hw_params hw_params;
 	struct snd_soc_jack *jack;
 	unsigned int jack_status;
 	u8 iec_status[AES_IEC958_STATUS_SIZE];
@@ -582,6 +583,8 @@ static int hdmi_codec_hw_params(struct snd_pcm_substream *substream,
 	};
 	int ret;
 
+	hcp->hw_params = *params;
+
 	if (!hcp->hcd.ops->hw_params)
 		return 0;
 
@@ -616,10 +619,10 @@ static int hdmi_codec_prepare(struct snd_pcm_substream *substream,
 {
 	struct hdmi_codec_priv *hcp = snd_soc_dai_get_drvdata(dai);
 	struct hdmi_codec_daifmt *cf = snd_soc_dai_dma_data_get_playback(dai);
-	struct snd_pcm_runtime *runtime = substream->runtime;
-	unsigned int channels = runtime->channels;
-	unsigned int width = snd_pcm_format_width(runtime->format);
-	unsigned int rate = runtime->rate;
+	struct snd_pcm_hw_params *params = &hcp->hw_params;
+	unsigned int channels = params_channels(params);
+	unsigned int width = params_width(params);
+	unsigned int rate = params_rate(params);
 	struct hdmi_codec_params hp;
 	int ret;
 
@@ -634,15 +637,15 @@ static int hdmi_codec_prepare(struct snd_pcm_substream *substream,
 		return ret;
 
 	memcpy(hp.iec.status, hcp->iec_status, sizeof(hp.iec.status));
-	ret = snd_pcm_fill_iec958_consumer(runtime, hp.iec.status,
-					   sizeof(hp.iec.status));
+	ret = snd_pcm_fill_iec958_consumer_hw_params(params, hp.iec.status,
+						     sizeof(hp.iec.status));
 	if (ret < 0) {
 		dev_err(dai->dev, "Creating IEC958 channel status failed %d\n",
 			ret);
 		return ret;
 	}
 
-	cf->bit_fmt = runtime->format;
+	cf->bit_fmt = params_format(params);
 	return hcp->hcd.ops->prepare(dai->dev->parent, hcp->hcd.data,
 				     cf, &hp);
 }

---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-hdmi-codec-rate-be872e9ea3eb

Best regards,
--  
With best wishes
Dmitry

