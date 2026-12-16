Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408243;
	b=ByoJGrGsdXVUWL9KflIpkNSMyRmvy/LL+q+edgwyg/pysPpWmnqtc6umG1B3z4fWDT97
	 0SAcuYmoCdHVzwUtiCxtOUFLAys9FPJcP0j2Z09bbXaEpi1KSqja7BbPxhDeH0+SsEyly
	 v7isjj2ddlaxXTJcjT2cMqwiYaAVkg2YUwRvQlHcVVJvbbRHbDPAZ1fgHsMIDg8MKa8ql
	 bVjS3G23SECfRuY1menJjh9+uTh8gcjA2Qrm5sZdtMpnBMoInOdZYFsqEzUrYDYJPfmtI
	 eBz1TMMzCExguQT4/zeL2nDMBihe/CrJvrru/BKRRvGJ/jMk+QdYmz5T2xrJWV9aNPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=YvDAeR4T+Fm/tjUPiaLKIVtUe/KVMkXjW9E/+QPQNlufBaXYotGiTkIoWKzOvwJHBa8B
	 ysbtMaeNDUZq2ogneN2QDnHAgOyauVBmyw2Nxf/fV4GbEdsm0LF4dvdxgRb4+PbLIDeou
	 pL03MsWvJB/r4L78lopVS7sZzFeuJvV2QwhRvRSXSmylp4SaCCdoxUxodMfNcmXCs4w2p
	 h6fg2RovuWVbZoPQMtNahj00AdyntcVKV09ubsXFhQ+mSAFI+sbTaynyT0APc82OnIrjm
	 4/ESD+NZ76maMcbjXpIOh4rCa52DBTBpQbcLXZ5S2s5kS2dc0fmk5eBCeJoDR3ps5qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JbBE6od3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvwkIKFd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485C760A3802
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 485C760A3802
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JbBE6od3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvwkIKFd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7l4Ov1573708
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=JbBE6od3uNtdil6wxVcKS2kYKAC
	eZLoZGLcuW5bfvB80GDNnSdFUTUi6ubZ4YgRmK2DzKYUb+N4HLVZ6Y0qzwtV4ux/
	cn8c1ZA4G3OKZGWmtGAo3RtYq1cjBEeXax3GPRYc9dk+BZa20bn3JUxow3HJGH0n
	uAIWNfYW6pQrZzsSXhcbLN7ZNjI6dczbfOe84ByUPk6RXrqNVN/S+2EApB/qC5y4
	zBx91YuRXwi6XB/1wD6PThOxEYYXO8quwlU3z4ZJaMSz/seMdNvhnYUdrnJD+1Pf
	82q2lhwfmoxyQDwRwBQEwnro811JqAQICH6tc/ltsV2pJUDIbJV+x2p63pA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8upaq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 08:04:02 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a17c9364faso139593241.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:04:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408241; x=1798013041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=gvwkIKFd+I+kKfEeN20iSGJgKBOBMKWjsN7v1TG5GUf1lT+MW7liOLFN8Mmi6c3snX
         ++/foMyZg6cluF7AOVD7RBFRVToCaygG4a7Jyq0qfwHrLLiTqbXsSE7lXE16EdIoIFHy
         QrA2DX57f72YkFjjPQaeUnomhn5vC+9okTCpD4ZP8Sx7U/hpIQxCBssIvcU2EfLZxPDN
         937BqXZLnGgdFTbT0nHL3elv34tXxFEAsl3u8Of8AMyrfQXcrWNSvqkGA6ZVvXN4o024
         2eoqiRa6JThuUnzB31apsdFz2tfGwTg4A+t7bfbWgDtt8aXRa8QfdaoEP83c2z7tQ7mG
         A8Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408241; x=1798013041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=IoKwsS323AEWdc7puVNGcnWWCcrMmSDFr03Sqvl+nZ27PQ43ityyc8a5RCCPqqzv59
         YQq3JTF+kZYB7LkLhOQVhs03h3gQda/7DnGRPMJKYqE/wDDd1ex/+A/nVm3EXZkrNPkn
         UVGO9gCT1pir+OsZ5JjpLlc85rFftBY3eMV/1jrhR6oiPqs1TkXk4p1p/RTouDDbn5t8
         1pU1mc+HiPB/Iv/wbW1YYOBqaYno1xf+Yuz0QyYh9oJBhna+ArugeoCA1RKNZlEXcwOn
         rnm+jWy2ulxq/NkYKVRhl6pGnk7JqOqQG6txN+SxFZMZbRPdW0/C3uYcLFw6b8/k73Cn
         lDpQ==
X-Forwarded-Encrypted: i=1; AL+hErESJGer2dRhJQyoWGe1dd7mEA0+B7IDmG9YvhSfdbwYreoj+SWpzrtxe6jufzIoLDp61cG6Es+VywL09gro@vger.kernel.org
X-Gm-Message-State: AB4q+uEbV9aag73dh3V3b1Tyftq7TpDqsvtFQnpYb7Ij5c2qf5uzVvKi
	sJ0soUoR5sY3xxj8IYT/sZ63dV8MO3bTlWj9ukbBVU4N3bg1CvOAYLZ2mzZVNks4lCz/6blB3PC
	W6Wx8RIxAgBNqJgYg2bXPLR6fwM+Mbzone+hfv9aEXhebrmwvdX7iHUD58J5Yh+rKtFjG
X-Gm-Gg: AZFdTZfNZ+xuxfGCopUyrObaYVJ1gxHwmuXRbndQ4t7zAFnNtUJVn1u2OLjap9/D2Cp
	tFTIrLY+dW887jA98wCduVZiIefKPH/1rHY4mD53L0yomKf4uh2wxicH22Jb+r6DdC4M+1kUDn3
	PWl/WgXfbzmjHpEdNk4JbbN1oeCveE43PF1bl7rSSIudY+R9spT+n0hyEpWEIpX91Q0Imv05YB9
	TCp4oZ9YvJZe4sMITcWQ/7RsLgXMqWJIibIEqOXJd9QYf4s9l51AJBx6bcAJKOdpQ//kal0aei7
	t81VtkNbcnwiCBWbekJC21N4ZDoKOYxptbllV7JWdn4XS0CTvDdt/p/Td5gQZwcSCFGcOIpG64B
	E64BtOEpQtcVxfg2UGIL/xPU4RZCjsL0UT/cLEAIhdloHUBa0JnERl3O+oweCoTUVZ83ju0Zd5z
	M=
X-Received: by 2002:a05:6102:3e84:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dbd25a1d94mr524546137.20.1797408241513;
        Wed, 16 Dec 2026 00:04:01 -0800 (PST)
X-Received: by 2002:a05:6102:3e84:b0:7db:320c:8f1d with SMTP id ada2fe7eead31-7dbd25a1d94mr524531137.20.1797408241034;
        Wed, 16 Dec 2026 00:04:01 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:00 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 12/25] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Wed, 16 Dec 2026 08:03:10 +0000
Message-ID: <20261216080323.19893-13-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2245f2 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: 2Xww4K3xbFY14jR_GxymfF0sVIjAwf7-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX6I9hgEjuW+7B
 rejYvIyKnH6iJcUq6jBWfoJuHC+wIpDF2+0M7FxqwXiYQzUzNB3JEvxCh+WWXNdqcopPf3jnOll
 hPBSBfgwCjiDUxVdjygpDa+PeKWAcn4=
X-Proofpoint-ORIG-GUID: 2Xww4K3xbFY14jR_GxymfF0sVIjAwf7-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX8nE0r2guyqOv
 Ff13FF/E1FrbCbHpxJpLoUjhc6j7DQR5xhpdn8D16BUcL1e6422XX9URt2FtkAcCzaCoqgchjQt
 jSq6hjs4lzTQX3oPxxbDzWtiHSmQNsAnid1J+faR3oPQ6o7rKOXIdNDqxzSXPo1YRQMHadcA/fT
 ZivsE/RUpwntoFOACYnZ05jhXX9iAKD0GPjgUwDEzJg117WOHCdCLkOBOE1u17dFwKtVZnu5WwX
 CdGYPYEHtXSgZucqkH+H3SwiDPCsyv8TpQiZkvW+SDHY7I33WFwBe9ZBgPKZThIyf4emJjeCddA
 h0Kcip8CWJAlJC+7uzTLxdShJ5NCu+lHKdEUjLoYhr9Q2IRvHRA9gSttZ1uzf4hrjoolOEDmssM
 o1ZUAuEnAdls5vu8Msl+UrwGczgPba1H+5rquIzPfDUUCocAB7wKZvpAR8Ree5wMovRu2UHESqe
 p66VixYG3ux6I7EvU3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e..f7ac0b455b2d 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -205,7 +205,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -225,7 +226,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -784,6 +786,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
 	case SNDRV_PCM_FORMAT_S24_LE:
 		prtd->bits_per_sample = 24;
 		break;
+	case SNDRV_PCM_FORMAT_S32_LE:
+		prtd->bits_per_sample = 32;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

