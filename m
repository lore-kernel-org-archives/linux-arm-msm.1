Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074268;
	b=Wnsgu3nqQaaUEvBuc4FteT25uvsmbTcrJpC5Rza8/fL293vHKck30s2XQJkP7mcT+dIz
	 7fAzQzmto3+W7dj7If6J5qtGlsQ7X3W5G7CBF9ymJpXRRQpzDK8LP75+iTTJgEefv+YPd
	 fgDDrBqpGNjrbXOzLmL3SF/qPo4NG+EAaMK541FZh7g2PAwcVPWEzWwXWv6DARsjn9O2A
	 wvL4Vxh2PXE+MU3EMmPOPdWsn2S9TLbuVUf5uzOJ7uuUE7u+a4Xr2ZJXiUeYsK/X2gASU
	 m1HYHW0YLbSdW9P3OZT+amqWJJL8ZaTeorvu3o/XQjoYkkH9F5v2m/5ptMjpLyS5CHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074268;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yc045bsb0ARpDvnuw7dc0pQqaYYWLglq/FFF/oj2YxU=;
	b=WmqncWKtzJ+Ie5CU34xFeqxkezdnsIsNvXHlm0BW6HrWv2xUO/MKd83ISXPpSpdYAF+j
	 JHyCFcGQSpzszhl2+mFybPJBpbBdcZcqtPFvOrlR2ERZ2v8Rc08dNuAHPfbMwbNAQ9L3q
	 ozBNsdt9+qodcNVKNlQ5tUplxYrGueirtMVVpwvoIsWiPCkonY8gB8Vk5OeQTMtwbjdLx
	 0fUp7SNT7oRsnAYfX3S2/KN1tKPd+oVC3nz2hKTSVuCBswvqKv0qwZnIzG+M4kb5UIgmg
	 gsbDtv4hrhKWRJAUK0xfsAvpZ/9OWOcfKyF75Pi7kQqsjWyEkFJWhMd4Y9aD6k52MCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaYD5Rw4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lk1QrifI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F67606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F67606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NaYD5Rw4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lk1QrifI
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQMDO3186513
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yc045bsb0ARpDvnuw7dc0p
	QqaYYWLglq/FFF/oj2YxU=; b=NaYD5Rw4f8SOVavCTGMHZwwMHwC6gHsbp3Mmq3
	IHILo973xwSHEzRzNMetf8bMcxlofXCYZD6x0EvSNvFMfEWOvsIT73guEzZEoUFp
	r0H1BxRbsV3P3vveteNa+HpBIpRscB7oFINUY8Uo8S5iZrCvGfczjyQnoiWeFH68
	5xpnAoEtxI1kL1o9wbV7CLK1n257OkzCztNwiJmFdyinQ/hTrpMuOxkmf+pYUtUo
	UTY1a61illqnHWrzF9j9ta67Fxr6iIEP316N03zd4f4sxSYogouZOX/LECLTapLz
	tGX9OMkBpCMGlF+8iNBAv30oxtXDo3pdyQsxxZUNHFQfHAGg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfuam7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 21:31:06 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-383ec96a7deso12695567eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074266; x=1796679066; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yc045bsb0ARpDvnuw7dc0pQqaYYWLglq/FFF/oj2YxU=;
        b=Lk1QrifISQh64VGoTN12U2N9ODGiF3zB6v1g4JPfznl0sd8gaI0LRIP8cnhgPxKyvi
         JEks351V0SPuSImnsQoCOUw7YYvGXuFhU7gIbCMMwjCtR5KHuWIgVsegKvoGYtqtJK42
         wB90SPLaSnRRHdqroXMK6MAhoWyUao6TeQRCckjXxPGy6llU+1mDQUNcntL6mBEGQLHQ
         KNNJ8RbX+jt+73sUBTb6BZkg2pTUZXAhozsVEE+DZrfJZHbAmdGbKwx5TwMqmKTTzIMi
         B9uFsVBrmsJiOPnB9oG5K0w9CeMStscdSHex5CL+1vOVr9GnflabzF7BnNGxp1jufCnS
         XRTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074266; x=1796679066;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yc045bsb0ARpDvnuw7dc0pQqaYYWLglq/FFF/oj2YxU=;
        b=UyAfGF0UUKDLHerypLRC0Vh8I5BvIviNQQEuO63Q3Ry+R6knMjbLSC7XUU5Hc/Ej8H
         XO9643fAx8mx1vWc6No4V2CoKTnXBlJaXvQ8sCPbykVtbcKa8mfNz/WG4c9gtISl7DMV
         usezyrOYrM7l9IL9qoKrrbkYEhQcv2yFIrcht4dT6Zq1zcqcw1tthHAZmrbqFKaTCxHO
         r26Sv5aIZH2N8+vN13iSGUx/mAZ2eeh96pPYfdAk5KIeIq2DkfDvFQ3B8uzoT1HkqmI/
         CN5LYnwAQCAA4PZC/OOdKk8ycA838hjYVapEMDPVyI8Eimfhmfx1G5GWGaJvQZI8g/YQ
         xNaA==
X-Forwarded-Encrypted: i=1; AL+hErHdlLP9vF3sSJsm9A0IWhrdM5NgBTw+9RJhpyDN3LrTOa2iGflNzUFG6aEqi/cRviHpTWOko7PjZ7llzwkR@vger.kernel.org
X-Gm-Message-State: APuU4Z8pEnVlM2D2LOFoiVOwMrMRcwcRLavFwi3x0RNzdBdDoxoetqca
	+mzw0bG4NcWC+CTRNRvH4eAqB4h+Wo1FwDHoFCmXNmE8SkzwZF2T3MhBqf7+o89LC5FZ2VcNhEq
	Y2dr8UpuKO/iMvge5/yknKgdHNnLv51D8vFFpcE1AhvXJLMnJEYjxPWUXZRGxAPpk97Ih
X-Gm-Gg: AZFdTZfWMbqGLvRJyptXNnLjBT0EzEqsRHGl/XGWyiyxB7trmWHbfh+3JEd0bMC2hGS
	TzwHPIun1/rbjDFuE4UWCUef9j8Dx2yOniczb4MLG3vbwueJFg9EWgon4dogcz37V40nKFQ7eWQ
	pvfkiRs2zYrxVURAo6Ic0TzC0jKolhDw47qP2/FXHFjAHPjLjhV5oeqA8l1UiSnRG6R4+QWoOjO
	AB+8XXS4XMAFGwNQRFLEsuDSA2gpOuhteqknuHD8kIMiL5vKWJo6fmBLTBZ1zrq2bebaBVBqKGS
	0MzzdW11nUwvnNwcoRB5kYvW5XbzJcmn0OzIoF91pQaLm7L5pyMhGHoqdkhKNHGm6hqL1ENUaq7
	I8gr8TAz+Sf86oEgYdQozh5GdBRSYqjPEovxykefZQSR8u5zBz71yGT6i1DOR7tRWrjHUL6OC5V
	WfcGaV+lDI
X-Received: by 2002:a05:7300:1486:b0:383:6eb6:5730 with SMTP id 5a478bee46e88-38570e24c0fmr41355382eec.32.1796074265703;
        Mon, 30 Nov 2026 13:31:05 -0800 (PST)
X-Received: by 2002:a05:7300:1486:b0:383:6eb6:5730 with SMTP id 5a478bee46e88-38570e24c0fmr41355338eec.32.1796074264912;
        Mon, 30 Nov 2026 13:31:04 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:04 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: [PATCH v4 0/5] ASoC: qcom: Shikra machine driver and DT binding
 support
Date: Tue, 01 Dec 2026 03:00:33 +0530
Message-Id: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPnqDWsC/6XOwQ7CIAwG4FcxnGVhwObmyfcwHhh0grqhsBHNs
 ncXZuLB6MmkafIn7ddOyIMz4NF2NSEHwXhj+xj4eoWkFv0RsFExI0pomeeUYa/N2QncCalND1j
 JugAmq1K0DMWlq4PW3Bdwf3hlPzYnkENS0oQ2frDusVwMeZpbcFLn5BMPNBXBddOWjVBFVatqZ
 73PbqO4SNt1WWwonQnsDX37MrCoQKHIhtOSc/pL4X8r8zw/AUbgaq5UAQAA
X-Change-ID: 20261123-shikra-machine-dc95e3c86af3
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=2882;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=qjjWt8wQPtWUzZC+B8VPeyhFgqXRcwjSMGsFSQa+fPg=;
 b=tby4AtwKzQ3aZoNszFAp+Y6/fLTchlDrbjaI+wy4nv1vhNY8fq2tzcuKvkjaBqR137SPtLTat
 Nn+a8FeKQutAmPlt4pUhtFPSUZr27o5JedGfaTvPRnJDyV9+x3IHrP2
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX+kbcFJwKwGWn
 mA6pbqkfvOLXRZzQWwf0RHiCBQ+JRfG0jtdq6DsHX0m+iN/q9zDGrGUZNJu24iwKiDBL/P5tze6
 ndFBZP45RRr4KHEIvR14H2yc/EFtXPk=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0deb1a cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=iox4zFpeAAAA:8 a=UqAno8i6ua-NXsc-kb8A:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=FO4_E8m0qiDe52t0p3_H:22 a=WzC6qhA0u3u7Ye7llzcV:22
X-Proofpoint-ORIG-GUID: NbNc5NvdnPLZTo6EJKY1rOzehLiBLj9y
X-Proofpoint-GUID: NbNc5NvdnPLZTo6EJKY1rOzehLiBLj9y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5d5rzvDTGyiE
 PS2Ysd6rbWx0ZffogFsvkuCWqxatAXwYLqWIdJbVUp92NpNqQBD1wK3zBlsxiVTv6tnPO1nT9QW
 hEY57HQU1m1r0kF61xciNIW4UmKD6CbAHSl9anwIFHNq40diRpxsQCIsyKBAhjGiX2Mq266UY3D
 1S3/zspWFyKBbn1AXopdgmeURny1TXAnJD/j/HqcirNIgk2MKgQ7TW4Hg4gidtJK+5QFRs0vvGh
 Q2q3sa2CRiPHj4BYpB/CY1uYftWqPvqvPk9/TijQU4X17Lht0ozfOoYmdTnu1qHt7KYtEPaVbd0
 j+jZGENDFcXklSubvjuYlko9pa/Y3RVie6Ljoxl3dbyUe+wp1i4EVIJRglqljgir3fDEgn+KFoi
 xxd3ziup5YmD56YCyzdt9GOkb8+gCo4pe+IOolGQ/x30CfvLDEBDJoxo6X51QYqzoG1eSllVBsR
 MnBHcxn/vP9VV3o1thA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

This series adds Qualcomm Shikra sound-card variant support in DT
bindings and in the sc8280xp machine driver.

Shikra EVK variants use different audio components and processing
architectures:
- CQM/CQS use an I2S-based path with WSA885x amplifiers and
  PM4125 + Rouleur codec components.
- CQS uses modem-DSP based audio processing.
- IQS uses a third-party MAX98091 codec with modem-DSP support.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
Changes in v4:
- Fixed the issues reported on Sashiko.
- Dropped the codec_link_be_ops flag.
- Link to v3: https://patch.msgid.link/20261123-shikra-machine-v3-0-e5d074264428@oss.qualcomm.com

Changes in v3:
- Fixed the dummy codec backend ops issue reported by Prasad.
- Fixed the issues reported on Sashiko.
- Reused the existing DAPM widgets.
- Link to v2: https://lore.kernel.org/all/20260910-shikra-machine-v2-v2-0-9bf6bad589d8@oss.qualcomm.com/

Changes in v2:
- Split the single machine-driver patch into four separate patches
  as requested by Srinivas and Dmitry:
  - Patch 2/5: extend hw_params for QAIF MI2S/TDM DAI ranges,
    add cpu_dai_fmt, VA_CODEC_DMA_TX_1 and be_ops filter changes
  - Patch 3/5: CQM variant support
  - Patch 4/5: CQS variant support
  - Patch 5/5: IQS variant support
- Carry forward Reviewed-by from Krzysztof on the DT binding patch
- Use correct struct type (qcom_snd_soc_common) for all priv_data
- Link to v1: https://lore.kernel.org/all/20260611112946.954172-1-ajay.nandam@oss.qualcomm.com/

To: Srinivas Kandagatla <srini@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Ajay Kumar Nandam (5):
      ASoC: dt-bindings: qcom,sm8250: add Shikra sound card compatibles
      ASoC: qcom: sc8280xp: add backend handling for Shikra sound cards
      ASoC: qcom: sc8280xp: Add shikra-cqm-evk compatible support
      ASoC: qcom: sc8280xp: Add shikra-cqs-evk compatible support
      ASoC: qcom: sc8280xp: Add shikra-iqs-evk compatible support

 .../devicetree/bindings/sound/qcom,sm8250.yaml     |  3 +
 sound/soc/qcom/common.c                            |  1 +
 sound/soc/qcom/sc8280xp.c                          | 76 +++++++++++++++++++++-
 sound/soc/qcom/sdw.c                               |  1 +
 4 files changed, 78 insertions(+), 3 deletions(-)
---
base-commit: 8cb402ec2c746f32b17e1aab14e900e7e45cb025
change-id: 20261123-shikra-machine-dc95e3c86af3

Best regards,
--  
Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

