Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285871;
	b=llvleXKr/6rsyLptS+F5OitluhB/R5Ei4by7zaUFnajI54MXi6q6Cwk910ID87MmAdkd
	 yd6wIEVaJWwLKuhdWwqU4Z03FskuOTADDAfYE8U3t2m+X5xzw1ojWvxle1X44rX9nTRgb
	 Qx4l1XVZjOSPpJi7e0Y2LasPLaZDnZNizF2R00YfRtDWeXClD3w7MhVdch2sK/MjKJEd0
	 +CDI611csxjiKa3Bu2/ozCGHj66UeBwzTEksunThXI5QbvKgpMuKCiJZPw1WgokOSEeZH
	 aiU6Q1HqRdfbCP2t3IRnEKW9vyuAm9XcFxLOfNEfVKr9oi2SaAkKeIawxu51FRw6MWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285871;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fm1un2ZQ9RJnxs863/AFoDUaXUy9F9SFyPj6lORQQPE=;
	b=hHPTtTVKzOdSdjpnazz63yyINJz7MusHdRbkn5DFkmzc3mD8UDA5DNl79NKapbvv82o2
	 aJO7/WJE5nfhoteA2zA9El5+fA6Bh3Q/YnKNwJKKV15dXGkJMkbl2sCW9iYlK6T1D2XQc
	 RdwqQJG+eokpqmXeKWXtBfq1Tg8M3MLBxSuxn+66ssTiGy0eoA5jXusTlrvhqEfI/UBIL
	 H7KIRn+n2MygUeMdfX4/u2tUeW+R1pZ3jG0v4Qx0mW8v+d/HIJYCQ+kjK4A8uWgUDSxcS
	 R5Cfmzoz1LyYmjXbFW2w7C1Y6sCMXu1Wjewd/uN1wWuowbFk5aSSHOiJ7KIaIFYKybg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFuPKwbw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WEGDC/u7";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ECA6606A333
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 08:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ECA6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFuPKwbw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WEGDC/u7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kTwJ607793
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 08:17:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fm1un2ZQ9RJnxs863/AFoD
	UaXUy9F9SFyPj6lORQQPE=; b=CFuPKwbwuhZYFyp61zQlnqb7Pzh7z4SLySM3PY
	YkdFlh5XRXzt+ayF6tOJyTqhrKdV5jeROqDPKWhl8mJDeJveeWNAANYWZaMrJLyG
	FMqp7cHdIaQyaeiYWiUctb+QW4HQczp+9dvc1ThSOUnpdsWOFqz6x0SWSAFkNua5
	pr3ZHrKbCGEDS5A/q0G+ucMaQRV/qzh4vdaamActqEo5N625alAuAS+HBCYEuFo4
	kTqxsz1HMQJPRdEF/HbA7xoRLtJRZSLpx/6LQ3rS1u20HK1NrDeVWK8IsEiJ/1HG
	fW5CegDRWfG11rqcHkuQPGTjdP0vEDVUO684Ot1FluGVqNwQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdsehf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:17:49 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3aed37745bcso655120a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 00:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796285868; x=1796890668; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fm1un2ZQ9RJnxs863/AFoDUaXUy9F9SFyPj6lORQQPE=;
        b=WEGDC/u7CPyQFxuL+pt+lDKtWIrz9Ozds3Vt5UtM5dhmu7D44adcxuXLpt9N9auxSm
         6drQOko0SrGaORzuV+vwaExDNZZskmy2u2ZKX5DD5xuo4oPl/VZOqrFVfhV9z0xbav2S
         JS5Hwon7kMVxGGuh5D9xAitGrroDrtqj+CwlbH19ZBoKZ+evXGwvQr0NSQaPBNnzvdJO
         rhVqGWfT0vmPqoXhgAjt/rqzPqkraVIBDDoQfiy7CB6RGmnD4kZcmh8JdICLG2+b1HG5
         2DX/VbsP8LWbmny484emSFPBkYHVJRTMSzdESQfZTDkbiJQ0QngIb2mgKlDgrfIdyBFm
         JNOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796285868; x=1796890668;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fm1un2ZQ9RJnxs863/AFoDUaXUy9F9SFyPj6lORQQPE=;
        b=OcZmyD8/z4AtDbd4r5IMg3PY3pcBUXuhsb+T521zu02KB/b0X+AK1bLBPNeBSU+Iu2
         AvYd14FhMtJ2WaB6QZQrqgTgoa3fcmxVHXE3yKut9diCUdkErDP16llOAKJ4HHdu81t3
         H4Bzi+7K0fEWI97yoPnTivDNTEYTNM8yAVhJOBfGxF45LOEN0sRqo2wqkCRsO6yD0xyf
         FrP0tMzRNOBQdoAsSH40d8Qk294VesQPKY82eQ5bn/XkSIqYiHmR6i9otpcVA/VjcWFP
         GT/qxCjARZ/wr1yp3BlnQs0qyHvb2OM1+DJxTSv5M8hpaYiIltolpwtkR3UoJubTT/lm
         gBKw==
X-Forwarded-Encrypted: i=1; AL+hErGq5sFKmEcO7mjIUCaRdzKMcQGnDceDmwLhaufsT8O1k1iX9nJT0OD+7RDrDaVkEkiCuTgwtVVkDbOPxBiX@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ij41M7ikU+l7OQup065p6TKK0/2IQG5sM9Ix2MK1jUqACw9ZJ
	G0P/1JtJMliDQkZSivg1UV5zxMxCW+xR10Ao65vSRPCMQUube1poXOjmi1g81q5wSjv96u2QxsW
	7Z9WJjwQjQHwmxFz3Hlw0cfXFTqnRDIsd5Wlt5C43xNep4hNsPzeJIRhVLtKZr9WIQL9l
X-Gm-Gg: AZFdTZf3QDwcYzZpPNvQ10NeA00AIKVFo/DMx9q8gaj73x3kN26C4aj5e35AgmIJy27
	93HQKAxcHzUoIfQ2VknFb8bA4/jucaUbKowR88QLXmk9LyItQZ8dT/LrJQeRcW3RJYueqguG/u4
	H8JjResGFHz4eXN97TVyzi9HJxlA7TpRdX3x81rVSzJNfdvdpY3w8F72NZQxUFta+9rEK6hJ3ul
	JX0blYKkntm8Rs4G6PTfGbW4/ZLJFCbzMIzS0DQgYExDkf+miTNwDE19PpBUjBDAiREeAYlnpBp
	rJKGAi2UnThm6xNHSxS0ip3gdI83+eO409Vt7gRx7gSG2Yol0kKDYG04VFviAIUGdwH8qujWTV9
	3fP/XKIqAxGuvDkjXkxdOWRHpyatvC3kL/t/7B8MIIzsO0kVeqgr/D32hLDDdLDFNnuo2Rl/dh/
	dZ2Ihm
X-Received: by 2002:a17:90b:4c86:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b5cb6a5761mr872577a91.21.1796285867966;
        Thu, 03 Dec 2026 00:17:47 -0800 (PST)
X-Received: by 2002:a17:90b:4c86:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b5cb6a5761mr872559a91.21.1796285867428;
        Thu, 03 Dec 2026 00:17:47 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm3245530a91.0.2026.12.03.00.17.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:17:47 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v6 0/3] Add CAMSS support for Qualcomm Hawi and Maili
Date: Thu, 03 Dec 2026 13:47:40 +0530
Message-Id: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKQlEWsC/22MQQ6CMBBFr0JmbUlbW1JdeQ/DorSDTCJUO4oaw
 t2trN385P3kvQUYMyHDsVog40xMaSrQ7CoIg58uKCgWBi11o5S2YvAvEsGPzCI6qZzZh0PTKSj
 CLWNP7y12bgsPxI+UP1t7tr/3b2a2QopoXDA9dipoPCXm+v7015DGsS4D7bquX0fz48KrAAAA
X-Change-ID: 20261125-hawi-camss-d801843c96b1
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796285862; l=3517;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=LAMb2QuYvalMzob7ZbYE/clxvQJn1UpZrVlxXI3fUeI=;
 b=jeAvmHhKzmZIvjf4LAv+zxwwi4Jz3wBZIXJ9yeAON9KQCwSYrCWsr5cwkjP/31/EidE4EX1pD
 0gm1APLizXgCm2/V0w9mGlHoczw8rcpI0vGpuets4YzN+4X9Y4cQXOm
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-ORIG-GUID: PfbBafFmunnGe18izVCTiJzjh2iZonF5
X-Proofpoint-GUID: PfbBafFmunnGe18izVCTiJzjh2iZonF5
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b1125ad cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=PSXh-a3-1L_3D_hhYzAA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMiBTYWx0ZWRfXxAcDFgEwmMm6
 y6t/9xzkZGAcCHrl7HK8PQqEudC3t3Ys1i5PdLvnQU0YuPJ0dPM0/JhcWBwmu5bo+y75hECtyHa
 FulMhNwAuLWOWukumlh1KbZGEKUu4lg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMiBTYWx0ZWRfX2+TlDAbr6VK5
 TGf6oKN+Iwrj3xuqh0kX5TMuBUktRbs2Ziw5yntSnWHkN8ZutXpLAbDVZy+hHgrjrvWSs8SlfMr
 Eb8X0cwNOMyWdQOHc1itTB+5fNaZ5wxBz8tyaSgSyl6/dQQSLxeJntPF6c1Oer0rq4stICA2H3R
 3tK3GPWi/2skbQ7QNogFE/TrCnjBoaUZLbFO+8FJ/0FIaxb3wzlYH4dmm/7cTOR4ITTM0TvKqjS
 TKa1x1WkqpNqHX6AnlR9dSwKoPTCc1Fc0u1QZz9mci1Bsr89MSYEJi19uPFjb/N81pSOHfOWHcg
 B1UXkHCj1A/xB0G0jqcbr9+ujSwsLRnbjt530cOzw/sUj6da+mLqLqi10bAOcNWIvU08de/N2De
 eRwi4p0l0oXjxd1qKXGtCIkaHFEU9QmrtCpRXFKyuXFg62gnW5E7Jm9CpYCUmPi3d6qgVWu6sxu
 NvU4uyn2kuduphWQDyA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030032

Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
This series adds Camera Subsystem (CAMSS) support for the Qualcomm
Hawi and Maili SoC's.

[1] https://www.qualcomm.com/smartphones/products/8-series/snapdragon-8-elite-gen-6-mobile-platform

This is the CAMSS/media part split from the previous combined v4 series.
The I2C CCI and CSI-2 PHY patches were posted separately as v5 because
they do not depend on the Kaanapali/KNP CAMSS media patches.

This series carries the CAMSS/media patches from the previous combined v4
series: patch 3/6 (CAMSS binding), patch 5/6 (CSID clock scaling) and
patch 6/6 (Hawi CAMSS support).

Link to combined v4:
https://lore.kernel.org/r/20261106-hawi-maili-camss-v4-0-d528c7a797b4@oss.qualcomm.com

Link to split I2C/PHY v5:
https://lore.kernel.org/all/20261125-hawi-maili-camss-v5-0-1483b7f68dce@oss.qualcomm.com/

Hawi's camera hardware topology:
- 6x CSIPHY (CSI Physical Layer)
- 3x TPG (Test Pattern Generator)
- 3x CSID (CSI Decoder)
- 2x CSID Lite
- 3x VFE (Video Front End), 5 RDI per VFE
- 2x VFE Lite, 4 RDI per VFE Lite

Maili shares the same IP as Hawi. The only difference is Hawi has 6 CSIPHY
while Maili has 5.

Used following tools for the sanity check of these changes.
- make -j32 W=1
- checkpatch.pl
- make DT_CHECKER_FLAGS=-m DT_SCHEMA_FILES=media/qcom,hawi-camss.yaml dt_binding_check W=1
- make CHECK_DTBS=y W=1 dtbs

---
Changes in v6:
- Rebased on next-20261202
- Patch 1: Picked up Krzysztof's Reviewed-by tag.
- Patch 2: Reworked the CSID clock-rate cleanup path to release clock rates from
  the common regulator-disable error path.
- Patch 3:
  - Added CSID instance IDs for Hawi.
  - Used the stream PHY configuration lane count in the CSID 1190 stream
    setup path.
  - Used csid_index() for RDI buffer completion.
- Link to v5: https://lore.kernel.org/r/20261125-hawi-camss-v5-0-d48c4feb1c2e@oss.qualcomm.com

Changes in v5:
- Split out CAMSS/media patches 3/6, 5/6 and 6/6 from the previous combined v4 series.
- Drop the I2C/PHY patches; they were posted separately for I2C/PHY pickup.
- Base on Bryan's media tree where the required KNP CAMSS patches are picked.
- Link to v4: https://lore.kernel.org/r/20261106-hawi-maili-camss-v4-0-d528c7a797b4@oss.qualcomm.com

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

---
Hangxiang Ma (2):
      dt-bindings: media: Add CAMSS device for Hawi and Maili
      media: qcom: camss: Add support for Hawi

Loic Poulain (1):
      media: qcom: camss: csid: Scale the clocks with the CSI-2 link rate

 .../devicetree/bindings/media/qcom,hawi-camss.yaml | 317 ++++++++++++++++
 drivers/media/platform/qcom/camss/Makefile         |   2 +
 .../media/platform/qcom/camss/camss-csid-1190.c    | 417 +++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.c     | 206 ++++++++--
 drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-1190.c | 217 +++++++++++
 drivers/media/platform/qcom/camss/camss-vfe.c      |   1 +
 drivers/media/platform/qcom/camss/camss-vfe.h      |   1 +
 drivers/media/platform/qcom/camss/camss.c          | 233 ++++++++++++
 drivers/media/platform/qcom/camss/camss.h          |   1 +
 10 files changed, 1357 insertions(+), 39 deletions(-)
---
base-commit: 1c776b6c21f78619c639d724813c54613d8476b1
change-id: 20261125-hawi-camss-d801843c96b1

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

