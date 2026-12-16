Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422291;
	b=Z7kxveqChyoNF/Va8ZEF6u+HiwXElQ38Ia8fzf+q1DYYiIAX2l0KLFptpUfMJobL91VY
	 SflHwCLrFvz0dVuJkLm5Fd9ynqTJwn9tWUrWOZOC1MjYswwqLooY4bcp3oR+BGcvzSF8N
	 3Gd83oxOGYXF6EMEg/6sWV7R3j7ZeA0ODcc7yhfqWl9MQBsGquXujvrXzizyk4tZrv9cH
	 8Y907vKDFN+uSwCltMeEyiUHSYg5y7/v8MRIQOfZ7vIjYi+U+Eu80beEGcxeIlna7Fxfp
	 ydl9Sa4rBKQMGxLR5rGQXfN0yqOvy7ddn+XEN1nUmR++tkxH+NFqqZLaZ9+FpLsSkow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xXGMWBF04Lh/OFpiv2FxSA3aRIf7B3S/6zZlDwz6++w=;
	b=3RVM0w4tRzHQCkhaCgE+yXlJCLQkWe6O1MCZXUmai+u+QphWYLb+GgDoH2t8nGBISyf3
	 w7dOu1gFnxD5QxqjFpG/BvK+xLzwilu34xm1lWJMNEw0d0nM5yEsgH2nvZsedyHnr5eVp
	 TiWH8mTm/FNpeq8aUMNyRKArv+MehB9qBhWP+rYsCUhC1j+H9/dPS64cn0Glqkm59gJsO
	 b4SYlgp5cMWMVXc26pa3m/s8Gbff13X1WiE4XNtbeYKif0ugKfk0TlrkpSjHWEh0bl4dJ
	 4mUN3p4qNEud19ucovnd+dxMyMDeuczQ1/aZ9/6ra5q1/o5XfvqYzoQBrwcx+8urD3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JgX9Azj9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMi9sOEB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC64F606A327
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC64F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JgX9Azj9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WMi9sOEB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbNTm2030888
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:58:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xXGMWBF04Lh/OFpiv2FxSA3aRIf7B3S/6zZlDwz6++w=; b=JgX9Azj9/NQnXKeE
	/89V6D8A7oQvUeJQ1UgiARU4kcTCVJcqKWDseRKGf3k/4HPgKV9ynm5+FbFQx9hk
	fPDY437uNl12X5lf0Aj+xe53LxYWSDDDcBjv07vwMgI1oijk92KUehVkMNdimPFd
	WJoCZq33euxjkoTAc9rj7bls8opT3MjsUhQEkaNaQxmBQnGpuRNH9DItH+k3cT6L
	7u2eYKPDezH7kBSTQ9aL41x5S6m/h2B1DGIn5ocjIIqDn8gfY7tuijf8eeP5a0i5
	V5xzrzJuEUWfwgjEMUa6XnU29FmQ3VN9U/x/qLMRmmTMZoK8+nSUNQwA+UDdWTX/
	5NbJsQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjbfx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:58:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so316224185a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422289; x=1798027089; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xXGMWBF04Lh/OFpiv2FxSA3aRIf7B3S/6zZlDwz6++w=;
        b=WMi9sOEBF0d2xWqWatux+Dm8yuD1xdkINbsL0MZE0gsBzk2RpFaAFpEtrETA91il1O
         uYP13RFvKw/hv0MWUKicbnc6YLBTxdUlPO+G2xbfQsJ8pqSwCgSOCme/AyJRaDWCQXw5
         SICbRaejo69pXFRW+ELa6XEFzfIqSsADera0w5npwoC40IlmJkoXELO2S/wnFL3MCo/F
         J31CzCZUyIEOGUaHKEnKgU1YHfEeYeKd8l7FIHmHddfKN1NoEbw+Mb464mVZ9BCognXl
         QN4AR13R3KAy/mBx7fgqH1BopXGtAKfcoabrclYsT29GD11R0A8l9qevC87kgZKvCpgY
         SwWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422289; x=1798027089;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xXGMWBF04Lh/OFpiv2FxSA3aRIf7B3S/6zZlDwz6++w=;
        b=1hJgVds9ya01zzVbQe7amVFmvFEo7tw11NXMJu4TAGxd20Nk8hf2LIm9M2QNa4enur
         +RVq5UTqlGO8kikoqG/TJjLZivCYLmHY5zy/foz+2achc+/i2+hh4usuyt4jN1f8zr97
         /sNmjCAtC9/qABjyRrnFW3R4GkTxhcJz11K8Iz1Ls9jokzoHV6TczFbGv8xudLZYPvkZ
         msKLeMMlM5lIGJcj/yw3zsvKttqlIBeeai4urLAR+1WytRNXcLvRKyrII9n7u60MLdyx
         9ktJugpBXPiq3Zh+anLnMSy6AXdi6UhTYzMeBCMTIRN0GHq5segNK4tUawdr7zOw/qQ/
         ma+A==
X-Forwarded-Encrypted: i=1; AL+hErFJWWyUF7NJ+2eoTG5rEIi0tg7Y7/1DnT4o8JDXY+kIOA+xyk4SyYbsSUJDeVNJ4XKvxhej7VbSXQcvhlyC@vger.kernel.org
X-Gm-Message-State: AB4q+uGTNnGO9Ky4unf4kOFKFzuCwFmzPmAHq8MZoDc6ySCGRPr0BGPF
	kPlcvlkcCb7buSDNsCYoB5q+bkvN9wD3SRqIsWWsq5cL/A2qmkK3IA1Tjc+IYxFOF98zXEPxZYN
	LnD6/x8185uyhQRjjqmRHm9X9N8wUQVMqHv3rJvLfpnzTZ3GvJBW62unKjaMTAyKaih2FPAxU42
	Rv
X-Gm-Gg: AZFdTZfBneMY1h+nBXSwObBeF1+9tMSd3i0aQVuTU//S/RJPeMkvjCQCWRy8Iq4le5I
	kCWvFsVeFddvz3k4yYse8cQv/xquHCxdD2tKVEyeG7Y1xt6qyunzPDV/BleMEvt2vAYyziFzTS7
	gzQ/Nh/DXonoZCGAWVsf8xMBbFkS4bILJmxHxXmxq3ZKmJbBzhlW2FRCIRpYR5pWRUBJAOx1vNt
	ObCqM99HApXDmmBomkkxPORzwWY7IqO4U2G1nGZhukbenovz+oonuJ+jDcQ5gEMCHa+Z4LxGTY+
	9XMVUU2Myp0zJp/4UskoPPg7aO/M0ot0kvOh5h7Kz7j0G4DEVFofkO4FPioDCzXkodwjCuh9g1M
	FOckmH5JcxWdgHIGmyCfCRA8GqMHPes3R22fy3QNyjSpRhacR3wJTt/7iSJtY2QeUKzI5Os7Kct
	ppWAeENEIOixhxTMo90LRGLZkLOyXM45GRAf3mRxyhud5M+v1dFqkmPloObM1L+4jp5Dor0Hhn
X-Received: by 2002:a05:622a:1a8d:b0:55d:3508:e7e1 with SMTP id d75a77b69052e-5603d959f25mr49501701cf.0.1797422288852;
        Wed, 16 Dec 2026 03:58:08 -0800 (PST)
X-Received: by 2002:a05:622a:1a8d:b0:55d:3508:e7e1 with SMTP id d75a77b69052e-5603d959f25mr49501411cf.0.1797422288246;
        Wed, 16 Dec 2026 03:58:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040cbb2sm1150222e87.60.2026.12.16.03.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:58:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:58:01 +0200
Subject: [PATCH 1/2] ASoC: codecs: wsa881x: keep SPKR_DRV_GAIN in the
 register cache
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
Message-Id: <20261216-wsa881x-pa-gain-v1-1-4508f1e8322b@oss.qualcomm.com>
References: <20261216-wsa881x-pa-gain-v1-0-4508f1e8322b@oss.qualcomm.com>
In-Reply-To: <20261216-wsa881x-pa-gain-v1-0-4508f1e8322b@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2284;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=S5/xBbZof7TnsQAa1esQtC9HwzN8zytpYgm9pEMvnA0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrInzLwQsd3tHex0EH7G1ef4hY83QJfWb44w52s
 Qk8JPDQpI2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayJ8ywAKCRCLPIo+Aiko
 1VZBCACXPcirQVPqwpgxZwhtyTEAKfXfIbutMuXBtpuOFXfScUqaS1pqWugyJEUV7OxUPpdA/fv
 6FH8Em+1Is2OOk7y4vunxEcByh/F0Bc9xsLKsQ7LnJj8YpyaohMseO60eKZcg6hh1WOuK5eY8tS
 p4NSuJsK7+Dzc5d2wEGk0xhXLCDDu+3CTvAuK9M0gMGGsoxMOEjklOKRS9R2zNGEDN1HQ+10Axf
 hFYlNoWfpljjuWQYioQi1QWUZWo9U1D8SKq54Ezu22TpD3v3WebPRx5IhLDVt/CRlkDUv9bI7l7
 P9dLbx9Kg1yBj5aTG7imRr8f4jAuyGreswINZCiqsipYtef4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: l3tVby8139z1u20vbxuckr8EYQ33lwij
X-Proofpoint-ORIG-GUID: l3tVby8139z1u20vbxuckr8EYQ33lwij
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX1WvKJDiWCMSh
 u2tooKbyoGh8GxMKNpqNR/RCZTc6OMhODXH7TsFWf80Gve0B0GZj2lFp0+OYDeBJl0rhZs9P1JR
 uVMoBWLUipAGD6oh+JeD5p32s6IjJl4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX9z2KB3oCVvR5
 qLLOHmocl4YWF88Ypj/vo0SJuXLxUuUfrfbHOso+mW9rqLlUsInsUFCGuPMhIZuGXUFk4SQei52
 mNhCmKVA05DSq1iWvlP7uqN74GA3jix3D6XX39Qr0ZMfeoH03JoyK2WV9KCt/OG3SY+zU+y5lTs
 7g5YZ90W7VmtR+NPxwBjTu6NpIxem6s0RMnil5w0UxOU+ZTfX/rRmXQZkDZXEWLudzmNo1L426U
 taECpDI1bml56fH8sd8F+UdOpBfbBpz3IDXKiWSTeQUquiRr0wH0OB0wODc9NPzClWZdVWH47kg
 5sp+f1G6bQWncBQ9yogbbxnHt7EL5xUVIOtCWw9owmwkGW0t1Pexr9CXXHY8bHKB/nnyDhKoQVT
 Lsa9uAe6rgjO6VUimXIyOB8Jfm2DbQwaGM9PzBoRRoQSqg22eYKfSrB0rPdgufYyrUnPJmQ8yQP
 d3jAVfvgWFWwGwLO8/g==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b227cd2 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=r7ilvAtBpXjVeeRAtLQA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

Reading the "PA Volume" control while the amplifier is runtime suspended
fails with -EBUSY:

  wsa881x-codec sdw:1:0:0217:2110:00:3: ASoC error (-16): at soc_component_read_no_lock() on sdw:1:0:0217:2110:00:3 for register: [0x0000311b]

The control is backed by WSA881X_SPKR_DRV_GAIN, which is set by the rev 2.0
register patch. The patch bypasses the cache, so the register is cached
only after something has read it from the hardware, and once the
amplifier suspends the regmap is cache-only.

Write the value with a regular write on the first attach instead, so
that it is cached. The register has no default, so regcache_sync()
restores whatever value the cache then holds. Do it only on the first
attach, as the amplifier attaches again on each resume and the write
would replace the volume set by the user.

Fixes: 8dd552458361 ("ASoC: codecs: wsa881x: add runtime pm support")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 sound/soc/codecs/wsa881x.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wsa881x.c b/sound/soc/codecs/wsa881x.c
index d2599b142199..d88adf2d0c6f 100644
--- a/sound/soc/codecs/wsa881x.c
+++ b/sound/soc/codecs/wsa881x.c
@@ -356,7 +356,6 @@ static const struct reg_sequence wsa881x_rev_2_0[] = {
 	{ WSA881X_OTP_REG_31, 0x01, 0x00 },
 	{ WSA881X_TEMP_ADC_CTRL, 0x03, 0x00 },
 	{ WSA881X_ADC_SEL_IBIAS, 0x45, 0x00 },
-	{ WSA881X_SPKR_DRV_GAIN, 0xC1, 0x00 },
 	{ WSA881X_SPKR_DAC_CTL, 0x42, 0x00 },
 	{ WSA881X_SPKR_BBM_CTL, 0x02, 0x00 },
 	{ WSA881X_SPKR_MISC_CTL1, 0x40, 0x00 },
@@ -673,6 +672,7 @@ struct wsa881x_priv {
 	struct gpio_desc *sd_n;
 	int active_ports;
 	bool hw_init;
+	bool drv_gain_init;
 	bool port_prepared[WSA881X_MAX_SWR_PORTS];
 	bool port_enable[WSA881X_MAX_SWR_PORTS];
 };
@@ -688,6 +688,11 @@ static void wsa881x_init(struct wsa881x_priv *wsa881x)
 	regmap_register_patch(wsa881x->regmap, wsa881x_rev_2_0,
 			      ARRAY_SIZE(wsa881x_rev_2_0));
 
+	if (!wsa881x->drv_gain_init) {
+		regmap_write(rm, WSA881X_SPKR_DRV_GAIN, 0xC1);
+		wsa881x->drv_gain_init = true;
+	}
+
 	/* Enable software reset output from soundwire slave */
 	regmap_update_bits(rm, WSA881X_SWR_RESET_EN, 0x07, 0x07);
 

-- 
2.47.3

