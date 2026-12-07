Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666583;
	b=r9iMLtRnZ2u7vUsmDRn48wr0pv8rBFRyIkb2dImq90UBsgQaZ2C42akpRHGIxnk1gsVR
	 zTJC9D8rVijOSDjNUZdyVsp1W4CiYyaWgKe5Jxdqj9lyS9m/VIX7YDbVDgvxLkIBTT166
	 0MuUshrXdGZNsm4baPFIuYhaU9meUcSENkbHa6/RQewunG/PMxheqbr+LoPYz5knh1cwI
	 7JfF3+mIVRIrqTw0SoY9mCYZ51P5ZmWshc0Jg3iFcFl+Yu0MkT4B5Gf+owG1P3BesWZQZ
	 msc1tnNs91m0iMZ80CNNl4DQAuB085+pTLuCvuXF7i4I6PWx5bSEl4j7bpg1AQCNfuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hmPRH8GSeRM1yvb9/D/H9ohkjIMe53MsvIzNenB5J9o=;
	b=4gTsOcdyqDInEkMGh+PvxQpuRxuhBubut7uGhYZ1IShlgB4QG8BEl7paIlidXr+tv292
	 J/qG39Ie09ceUrwBFggqay+CXO8keLjBATuHJLCuF+PBfBfiBLYVBiLBaW/+o3cOjK098
	 xaTylYtIB/fhfz/wgsxNAohrF6YCbst1D3MWpGK6vbF5PBgxD+QGat4ULE4HC9L7bE+1/
	 RJJPQRjizisKruJKmVEIbztzlUDBW4zdmIEgJgiztTRR3ZzubsZSAy2ek/lRvhBeZ02Gr
	 /zLFDeAD+H30OZDFapda6vH/nvwcUXYja/p94FLS7a51p4QuUIK8B6SGHDeazHY0+jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pQ9Ke0FC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XinSvgjZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96498606A684
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 18:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96498606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pQ9Ke0FC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XinSvgjZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVaP51656289
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 18:03:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hmPRH8GSeRM1yvb9/D/H9ohkjIMe53MsvIzNenB5J9o=; b=pQ9Ke0FCrtNIY4N5
	Unp5BVpG4VlV2qK90lqDhul/pzz/1uuN9CLcTPm0z8hGAhN+mQoSq2i6qW/uaAL4
	YI0oBXkXnnsPXBXoxRJavgi8WjFxQ7ECq9x3SzzXIjbwtHobdTrjZe6m6b2xcbGG
	+bbwRcTnDHSJWwsPfnH6yg8+u2KfV+9rv0dDnTMb+um7cPixbZiRjSRtjY/TAOkk
	Fp03K/zrs6SQcI4YNXajxTO55NBYGIWao8S5+hSM5qGetxuZkCv/lvOsTTN1rLzP
	1k2HbiK8C5V2Rt1i3pYhQCh47UUVplof0DbCNDb2mCMRmRMeKL0VDEMxGFWdJMyT
	5ex3TQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9k2s0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 18:03:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b45655b428so5159901a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666580; x=1797271380; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hmPRH8GSeRM1yvb9/D/H9ohkjIMe53MsvIzNenB5J9o=;
        b=XinSvgjZp6JAuKx8tT265mLsdZvzukU2yImS+jApO2h199csKiyN5AP18lhhUGjRDM
         Onqz67OkiF41/lxqB4ej7wiPtYJyGCS1Nr8XAVa/Iz+YE4KAAm0O2F7QXYSqq57tGa/z
         3MqjkkrL+hyDhn0mBUkjsOBPPznfegSBR+yxlQDeH51FcKeQMrzMXWWideDPYS8gyTNI
         9+FnvjbrJMxs7t7EYtNNVu+Nh3kWTse3i2x6EOS/NTvdmHaqozcfNoP6vyi+H9iKrxfh
         ZuwKq8+qIWrFmqM4m44gHnAcgqJkHxDvndhyxS59DbkKI9r8VH5F8RJrC0QwFPO7Hpah
         p/xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666580; x=1797271380;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hmPRH8GSeRM1yvb9/D/H9ohkjIMe53MsvIzNenB5J9o=;
        b=0aQnoUfnuGDAMYGZJbUdIc8S+BF3pfaEFt40pWGGOj3e41lwtwtWYQGsf4tQtVWX89
         os+A+llGU4QiOEpnOEImKUyfIIBfwpQbgJUR9k3HtkzUWtgcd4ypTRgz2N5psXVkC2vo
         KfTs6nfPc6X96cmF642oltpo0/slpDuoZtkv8LeqsMmCRhyEt19EKALG/kKSG5vG44go
         FzVG9fXT7EZqciqiD5kFSnRl0gTFLZOHPDwXcgBbH5YZ7NMXnEUAnt2QaWmbq7GVOeGn
         gAV3vQrN7JffYuUxtnvg1WOugmHXdRSJrOMFxePJFXb8xbQU9h7TJDDSux8q/WG7IEbg
         vJFg==
X-Forwarded-Encrypted: i=1; AL+hErHo3VJ3Qepo64hH8YkrCRTqEnB2ZAsNtInCRhUp2TUQBF+SIElS7iZqp4IWKH3dvcIXxfRUT/eZdiRhOZf2@vger.kernel.org
X-Gm-Message-State: AB4q+uEE5yYWbrVUZTGxqTZCDE7RUwFBvhLUFk7/YYQiI+1HaRRvZG/5
	e4JTF9jdMlA3FdzLwUQuHmzN9xdQynvtui8deWItO5CBUnuHKrZWaqIXeT55jQE6PoB1V2ZuLXl
	QnuPvsxKH5kXgY0EQ8nOmSncIpSglGZWEmItqFAwKvmTKIyXb189Me70XLAC3sQfJQPzM
X-Gm-Gg: AZFdTZctFp/IN7FA2o0al8nspe7bLU9eX68g1FbOCemJU4aK0jx3r/HwyUpL4CGAvo9
	8PIL+kNRcsFA1u8oE/KVEE75bD1Cf2tjGZdewmE/ID/0Jmkl8qsdlWxUl76lyGIIIX87VBUMhWW
	4se4eaKoG0AMxbaidh0bVDcGU/bDQUhKCMKdCQyzugGVujMbSZI2WBtII2sEDLZN5jf6G9GyNoq
	4Cy7HYnJN1zzS9hcJvrDHQ93mqWRbbGIdhFOyzBFMXQT2jTVv2MIasDiIb6AAl0v/BtDKf44LP/
	BrtIkMpAKe+LIPpE9V4UYms5mSHJosqN9xjtRKeYAcq2YkMfnFonFZMyly/I7Ux9nDFkGQRJHC0
	Jg0P+IXplzGWwHT+QgPsa6+4WAp5sqtMrlwMCpvkHm59reNKa6Iyc4pet/99oOJlAgJqDlh/t0L
	a4mC83u5ya5A==
X-Received: by 2002:a17:90a:c88f:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b5e0553becmr10542160a91.8.1796666580092;
        Mon, 07 Dec 2026 10:03:00 -0800 (PST)
X-Received: by 2002:a17:90a:c88f:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b5e0553becmr10542113a91.8.1796666579501;
        Mon, 07 Dec 2026 10:02:59 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:59 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:47 +0530
Subject: [PATCH v9 9/9] ASoC: qcom: lpass: Add support for Hawi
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
Message-Id: <20261207-add_shikra_support-v9-9-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=6157;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=bJRCZClajDKMLRr6LALO+5Yzd3SNvYrjHjv/XQJYpE0=;
 b=oQA4AfyaTS2BBTJwS0Ihjhpmkq8WO2lQNH4wVpGD0ioZuS6eP/prrAV6c+bytYYDDFQfoJpzo
 mJLYuNKJZ+qBOiHtdQYwHnY6uFpSfWZ65O83MCD3n6X9+9jYs0vCEus
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX+WOYJLjnBQuR
 yGVuCty/3huuUsKtzmDIoM+n5KD1ZJe8DHEDbleQMgnw9tEqfBdONdHSIOX/wfyBiIyOI2wiNL7
 k12N1ckt6Fe6FZvCYJdcvTfF6A2opP1YJSc3GevJJEpFgjcen1nLBa0M9QbP1ucZ3SSSj6s3d3a
 t8KfUoIbJ4CyvCUSwOB1lbx7e80HPbZl8l+0npjve7t38y8Vs+r5PNdzTESqeM8eRAOM4RF0olG
 Dz+0maQBCVOKH1cQF3UOL4yZxVD3iH+Omj137fKh7Y9fxAvt8X/Y/9DIx95CS/RB+XcMsmrsKhY
 9NMYdiJaU47mEmG2dcW1UC1zNu+Fb6712nmZmzzMmSaNZY1fzAbifJLiUJ+8y4facZ3aeWf50j2
 XW5F/k67q+TQA9Ae0cruZkjOLnS27otHuwEDfnGNzoEbcfbaIZcUqkDF2bbp01y7soEQ0RXJYCC
 lPqhS88OImwQy5Rv/XQ==
X-Proofpoint-ORIG-GUID: ERFdN7vd7gLKFu7b4q6jZHvcJ3SmFvU3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX4Qd34jcXB8n+
 R17rFs4rNyfmpoPmvEcLII0fp/t3BHKxZSzIv9DBG5i+QvCYyScQpr8Ljdp1yVxzg8JCq6kopRE
 ynyeNaouOn/tNMknnhKnrZD8fwX8+H0=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16f4d5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=8Ji4m8gvLLuqn69EFJwA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: ERFdN7vd7gLKFu7b4q6jZHvcJ3SmFvU3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Hawi and Maili use the LPASS codec v4.0, RX macro register layout
of LPASS codec v4.0 matches the v2.5+ layout, so reuse the existing
v2.5 register access helpers, controls, widgets and register defaults
for it. Unlike Shikra, Hawi does not require FS counter bypass or
adaptive filter blocks.

Add the "qcom,hawi-lpass-rx-macro" and "qcom,hawi-lpass-va-macro"
compatibles, both pointing at the sm8550 match data, so the version is
read back from the hardware at probe.

Enable the VA macro heartbeat pulse and the RX/VA macro LPR clocks on Hawi.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Tested-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/codecs/lpass-rx-macro.c | 14 ++++++++++++++
 sound/soc/codecs/lpass-va-macro.c | 25 +++++++++++++++++++++++++
 2 files changed, 39 insertions(+)

diff --git a/sound/soc/codecs/lpass-rx-macro.c b/sound/soc/codecs/lpass-rx-macro.c
index cdfa87eac1b5..ded0cb1c2dfb 100644
--- a/sound/soc/codecs/lpass-rx-macro.c
+++ b/sound/soc/codecs/lpass-rx-macro.c
@@ -665,6 +665,7 @@ struct rx_macro {
 	struct clk *mclk;
 	struct clk *npl;
 	struct clk *macro;
+	struct clk *lpr;
 	struct clk *dcodec;
 	struct clk *fsgen;
 	struct clk_hw hw;
@@ -677,6 +678,7 @@ static void rx_macro_disable_clocks(struct rx_macro *rx)
 	clk_disable_unprepare(rx->npl);
 	clk_disable_unprepare(rx->mclk);
 	clk_disable_unprepare(rx->dcodec);
+	clk_disable_unprepare(rx->lpr);
 	clk_disable_unprepare(rx->macro);
 }
 
@@ -688,6 +690,10 @@ static int rx_macro_enable_clocks(struct rx_macro *rx)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(rx->lpr);
+	if (ret)
+		goto err_lpr;
+
 	ret = clk_prepare_enable(rx->dcodec);
 	if (ret)
 		goto err_dcodec;
@@ -713,6 +719,8 @@ static int rx_macro_enable_clocks(struct rx_macro *rx)
 err_mclk:
 	clk_disable_unprepare(rx->dcodec);
 err_dcodec:
+	clk_disable_unprepare(rx->lpr);
+err_lpr:
 	clk_disable_unprepare(rx->macro);
 
 	return ret;
@@ -3843,6 +3851,10 @@ static int rx_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(rx->macro))
 		return dev_err_probe(dev, PTR_ERR(rx->macro), "unable to get macro clock\n");
 
+	rx->lpr = devm_clk_get_optional(dev, "lpr");
+	if (IS_ERR(rx->lpr))
+		return dev_err_probe(dev, PTR_ERR(rx->lpr), "unable to get lpr clock\n");
+
 	rx->dcodec = devm_clk_get_optional(dev, "dcodec");
 	if (IS_ERR(rx->dcodec))
 		return dev_err_probe(dev, PTR_ERR(rx->dcodec), "unable to get dcodec clock\n");
@@ -4000,6 +4012,8 @@ static const struct of_device_id rx_macro_dt_match[] = {
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
 	}, {
 		.compatible = "qcom,sm8550-lpass-rx-macro",
+	}, {
+		.compatible = "qcom,hawi-lpass-rx-macro",
 	}, {
 		.compatible = "qcom,sc8280xp-lpass-rx-macro",
 		.data = (void *)LPASS_MACRO_FLAG_HAS_NPL_CLOCK,
diff --git a/sound/soc/codecs/lpass-va-macro.c b/sound/soc/codecs/lpass-va-macro.c
index 75944b5c1e95..ee279a21afe1 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -266,7 +266,9 @@ struct va_macro {
 	struct clk *mclk;
 	struct clk *npl;
 	struct clk *macro;
+	struct clk *lpr;
 	struct clk *dcodec;
+	struct clk *hb;
 	struct clk *fsgen;
 	struct clk_hw hw;
 	struct lpass_macro *pds;
@@ -315,8 +317,10 @@ static const struct va_macro_data sm8550_va_data = {
 static void va_macro_disable_clocks(struct va_macro *va)
 {
 	clk_disable_unprepare(va->npl);
+	clk_disable_unprepare(va->hb);
 	clk_disable_unprepare(va->mclk);
 	clk_disable_unprepare(va->dcodec);
+	clk_disable_unprepare(va->lpr);
 	clk_disable_unprepare(va->macro);
 }
 
@@ -328,6 +332,10 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	if (ret)
 		return ret;
 
+	ret = clk_prepare_enable(va->lpr);
+	if (ret)
+		goto err_lpr;
+
 	ret = clk_prepare_enable(va->dcodec);
 	if (ret)
 		goto err_dcodec;
@@ -336,6 +344,10 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	if (ret)
 		goto err_mclk;
 
+	ret = clk_prepare_enable(va->hb);
+	if (ret)
+		goto err_hb;
+
 	ret = clk_prepare_enable(va->npl);
 	if (ret)
 		goto err_npl;
@@ -343,10 +355,14 @@ static int va_macro_enable_clocks(struct va_macro *va)
 	return 0;
 
 err_npl:
+	clk_disable_unprepare(va->hb);
+err_hb:
 	clk_disable_unprepare(va->mclk);
 err_mclk:
 	clk_disable_unprepare(va->dcodec);
 err_dcodec:
+	clk_disable_unprepare(va->lpr);
+err_lpr:
 	clk_disable_unprepare(va->macro);
 
 	return ret;
@@ -2032,10 +2048,18 @@ static int va_macro_probe(struct platform_device *pdev)
 	if (IS_ERR(va->macro))
 		return dev_err_probe(dev, PTR_ERR(va->macro), "unable to get macro clock\n");
 
+	va->lpr = devm_clk_get_optional(dev, "lpr");
+	if (IS_ERR(va->lpr))
+		return dev_err_probe(dev, PTR_ERR(va->lpr), "unable to get lpr clock\n");
+
 	va->dcodec = devm_clk_get_optional(dev, "dcodec");
 	if (IS_ERR(va->dcodec))
 		return dev_err_probe(dev, PTR_ERR(va->dcodec), "unable to get dcodec clock\n");
 
+	va->hb = devm_clk_get_optional(dev, "heartbeatpulse");
+	if (IS_ERR(va->hb))
+		return dev_err_probe(dev, PTR_ERR(va->hb), "unable to get heartbeatpulse clock\n");
+
 	va->mclk = devm_clk_get(dev, "mclk");
 	if (IS_ERR(va->mclk))
 		return dev_err_probe(dev, PTR_ERR(va->mclk), "unable to get mclk clock\n");
@@ -2223,6 +2247,7 @@ static const struct of_device_id va_macro_dt_match[] = {
 	{ .compatible = "qcom,sm8250-lpass-va-macro", .data = &sm8250_va_data },
 	{ .compatible = "qcom,sm8450-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,sm8550-lpass-va-macro", .data = &sm8550_va_data },
+	{ .compatible = "qcom,hawi-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,sc8280xp-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,shikra-lpass-va-macro", .data = &shikra_va_data },
 	{}

-- 
2.34.1

