Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309619;
	b=mwUHqAwzhg0iTyDmi+X5LW9G2vXnD1V21x2+RG5zMWw7QudVZsT8Q/bSFYsFsbQFffp2
	 F2CwDFyiaSE1gGteVwRP9XpZXRZmHwqb/2rx0P39J4HEBS1Bn+8u8ZF+8NF3AFdkmB8lz
	 gLOC28gR1pOhxWj5bFAguDb8O/X4KRQ8+memxSxi2IEGrgYaJrH0reqAPLHNVrXLsmrQe
	 M0fdLV+Mle2SQpKfNAqvBrLfYebQiXwFnJ7urAz00iYAYhw7UaeGsH29os9Qbs7MMftr7
	 79X7uIq3Xb0iDqEo0VFi7qcOvjUHN/Q4tZVAPTECGQpeztaJmmYcfZakSXGthqz9rLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
	b=wMmkJi7XXw8EEtFQ3LYYloaKGUSsTBATXhRGUwZig3zunDsDKbNO3xarJsDg+GCIqzCS
	 fUjE+oz46XQG7lmcD6HBf3nsgI0ZRqpNPZOQNXQrIk6hYBEdSX7Ob78BqdPAMflE4Du2G
	 GLrkX15V9/Mz2pBihp1gMUA89Ic0Kwe8xsMcqkXycVBigWwVHIHB0T6eoR4mLjCgX2kIB
	 FQ32nME5EyzyZIAWOVGcYzRhnL/QG5RnatKjTtOJdWriBrSvkkp26Vs2z30T/6qVbd+/p
	 oXsT1wQ8F1ldkrMUw9QPLCqLMJ9pZWNoLuBo3h5YDVSdJz+QaQfAHMFjQhaeN8nQ3lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTb2KmHA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D+HZ61lm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDE9606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FDE9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JTb2KmHA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D+HZ61lm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYTI03664099
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:53:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KnnG26L/+GDmTnXhdXcC/9
	iOiD9cbUWaU49YCeTmuoI=; b=JTb2KmHA0MlRmmbg+dEmu3Qn4Chvgn54LovchA
	VwXY7UF1n82Bw+oPraUYwxiCdoNuoUL8k84nGtuUNw3oHtxzGVcutxHokefg8GKO
	KelbpXGXrq9JAk7OBNQtSqTrhbt/6R6DEnAovvv6LH3l2U/y1mtkQ8fuVmA26Dlp
	xTl4H8d6TQ2ihW8IlE5Kk1Gb291RpLezLmOd8FD/Nyi8uEcXG9fXdH8k/Gxs0sN+
	VcVIvnw8LRG6IPMlr2Cg7HX1wjTgCpS7L9qYL8e5b3MGWOaqsMJ+dokZezSvRlHJ
	jRYyp5vTIKjaPuOF9/87wlWrRHFZuAxTa/FPIFzdyXt+4xbw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g42169-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:53:37 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f18f603e67so8631435ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:53:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309616; x=1796914416; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
        b=D+HZ61lmwl8q5s4BhGTODRiPFZmyFpGmqTTMSF1637yCayBwT2DovGrquiRnwoKnQ2
         zwH7djY29fRhyIhEbg5lRyWY+l7ScomFkLJmelGhUP5j6zo7vIjFiL5Oo51ne4FBGgTo
         7/RzEKo1m7jJ52gyJ9OKAiVDWZwuNR5z1t5P3n36pXs9FIZWEd6nz1Kj0NaaO80+pjSm
         a84e7YD9+dv9BJnnmUoxZBFJeYRQGGY6S9w72lnGQETUh1kXseYA9StqEiGuktkXLaPe
         XzfBd+1zVpgGHta4Rc7KGLb4mvRlDSMGxUTDipgP5giZAG32dR3WwuWiKY/RQcXFyBk6
         rI2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309616; x=1796914416;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KnnG26L/+GDmTnXhdXcC/9iOiD9cbUWaU49YCeTmuoI=;
        b=Oa6XSX45JXowBCoWTGJe9ex0pfJVogMZW5Vyv+NWKOL5N4tWBWJeVHTdHwo8dmYzVO
         EWXhfUgeSeMmyN7zz4E8wMET3voUGhPAVmpzX6SiJXE4GUuk94zjFoA+Ewg2AgxfrW2X
         Hwioxrsn/cgwz/NNR8wF3Ss5tirm0fqtzqLQb0cBiqWQudGSHH5q6QQK3ocDdZA+5y24
         +vmiEWxUZfh21hH9LnCfMGW5EZQ+AijcYWQuIXTRuT7iJyzYifOqK9+3WYAaUXsWYAhd
         ul8vS0/pRDP/xcJwZqyPE/ncMdo+2PDbDvPqZBCKWcjCkKwvFdN6ou9l14PLJKqTnVaw
         8euA==
X-Gm-Message-State: APuU4Z+Sh/t4YCS3Xd2/OsFHVhwyv9J+aiae8SM0c1mOWc0CQFiGxIwb
	Nxk33YWNGJ8NOiy5zX3G8+SRu+k1WhkZPVjqJ+mjF/qPnYKN/Z/MyCk8CEB4ZQUQ4CjeUwK8qm3
	V41MQsCgv3FhiQmrsJhUerpXUrleMyt5+TEUHW2Mcl2HHtEPx3rNIoKKl09mu86PmPLNB
X-Gm-Gg: AZFdTZfEsx39EdyM7ikBcscjYOEEEBnEjOUiwvjv7T6fVIdWZUh3tJ/w/3iaW/hN3mK
	30PPOfzQlXpVxYKbcWRbj4EumBy1afGRIOuKhP2enisdp06/yrTUWLq8Be2zvPic3/97GZ/9Jl0
	PRUyvB6+TdP3rvhwvjolYUt/7PhukxwmeFvMjNlzUQfGRvSRzgYFIgnjot6Y5MBcGCh4qoqwzur
	fO4RWt3ItHUV9bX2v+Drcu73xp0JmuRAVxWUJFmFfMziyQt4IwLIZbbk5atjBDMTMi86tkszt66
	gLx/NzRp8IK3AkEE4Q0WbzcbZrEjFthTVRA5tCBD+uWvZPu2LOhO63ThQp0P8WUPu00/ZCLoFXH
	GU1z0HzOFuHeUaf1dPoZYpDzccPwQcdMITjok7nGUv+9Djv4oZyt3w3REAvjPw7pL5o5m9/jkgb
	EvTLcuqtd45A==
X-Received: by 2002:a17:903:22c3:b0:2e9:569a:214d with SMTP id d9443c01a7336-2f19711402fmr17524435ad.43.1796309616436;
        Thu, 03 Dec 2026 06:53:36 -0800 (PST)
X-Received: by 2002:a17:903:22c3:b0:2e9:569a:214d with SMTP id d9443c01a7336-2f19711402fmr17524165ad.43.1796309615929;
        Thu, 03 Dec 2026 06:53:35 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:35 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Date: Thu, 03 Dec 2026 20:23:23 +0530
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGOCEWsC/42NTQ6CMBCFr0JmbYkziKgr72FIUzqjNEGKLRIN4
 e5W4gHcvOR7eT8zRAlOIpyyGYJMLjrfJ6BNBrY1/U2U48RAW9ojYqF6H1hHb+2gpSPNo/7lGpI
 DFchimh2k+hDk6l7r9KVO3Lo4+vBenyb8un+MTqhQkamMKUs+VsxnH2P+eJrO+vs9TwL1siwfF
 ++W38cAAAA=
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b118271 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dGrySytep3mQsOnFAcYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX56oloTGdVKRt
 asI++5Uu5kp6AitCrfNMq6xmETE0E5lpU4DOez1WNh0dhlEsiRiOl7zi728uI/Qrtt4pl1s39D6
 SAMZ9M5Lo/0XHODMFmYzDjzA1Gd68qfAb6UJaxJAGkrWBY7Jb1lSdLVyg6ekEOn9rp0RPFaBsPk
 j7xRIv20BA9Yb0ZOf7Km5z4Xk05SboevasbUUFLGy6DUYvCMvkKvahBWBpWIJk4EflxhtB6BGoA
 UwfX6YT3STYurq6BxH0UVXTGcXCWGTMTEXoqb5mIeK7gU1IJ/7pqcLuT6NN6HJ4n7JT21f3hdej
 aQ1tG0QcRGtdSycy6RXBMYIJD0ayFwto23UQYsrfipF4yYfbC/E+MTtI9eqlsocvDFKJFb56fZl
 l6l9xgYYCikCffO+3IWnNeexTlNChgRDQU05uo5ShtX9YMRno1vwZX77ZKnXahxG4ClMgTI4Kur
 X91R7RLv0LnIeJk8vEA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX+RlfIy9r2ke9
 7OyetCIXJkRG1IAt+1MVADW2Ri7aihCPt46I8dOB4+kRfzgxB1T5pHJul7tokpFDoc598cEYKaQ
 5HKh3E+yytP8Oaekt3ES6laK4x2hNEg=
X-Proofpoint-GUID: eFcZFZl0Ysd711nV2gjUKPFrOjRxc0_8
X-Proofpoint-ORIG-GUID: eFcZFZl0Ysd711nV2gjUKPFrOjRxc0_8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030059

Nord boards currently boot Linux under a hypervisor that manages the
IOMMU streams of the remote processor firmware. When Linux boots
directly at EL2 without the hypervisor, it owns the SMMU and must
describe the remoteproc firmware streams itself.

Add nord-embedded-el2.dtso and use it to build nord-ride-embedded-el2.dtb
and nord-rrd-el2.dtb. The overlay describes the firmware streams of
ADSP0/1/2, CDSP0-3 and SoCCP.

Patch 1 adds the overlay and DTB build targets. 
Patch 2 adds ADSP1/ADSP2 mappings. 

Dependencies :

- Nord SoCCP binding and driver support [1], and SoCCP DTS support [2].
- SoCCP EL2 binding and driver changes [3], which allow two IOMMU
  entries and map the firmware carveout privileged-only.
- Shawn Guo's eight-patch ADSP cluster binding and driver series [4],
  providing the ADSP1/ADSP2 compatibles and coupled boot/stop support.
- The FastRPC binding update permitting the adsp1 and adsp2 labels [5].
- All three ADSP1/ADSP2 DTS patches [6], which define remoteproc_adsp1
  and remoteproc_adsp2 and enable them on RRD and Ride-Embedded.

[1] https://lore.kernel.org/all/20261014-soccp_driver_dtbinding-v2-0-09d9c1378e9e@oss.qualcomm.com/
[2] https://lore.kernel.org/all/20261112-nord-soccp-dt-v4-0-af6e44e9f397@oss.qualcomm.com/
[3] https://lore.kernel.org/all/20261113-nord_embedded_el2-v1-0-48f717e97066@oss.qualcomm.com/
[4] https://lore.kernel.org/r/20261201070137.360878-2-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201070137.360878-9-shengchao.guo@oss.qualcomm.com
[5] https://lore.kernel.org/r/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com
[6] https://lore.kernel.org/r/20261201091727.415871-2-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201091727.415871-3-shengchao.guo@oss.qualcomm.com
    https://lore.kernel.org/r/20261201091727.415871-4-shengchao.guo@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

Changes in v2:
- Add ADSP1/ADSP2 SMMU mappings along with other remoteprocs.
- Document and apply the ADSP cluster, FastRPC and DTS prerequisites.
- Collect Konrad Dybcio's Reviewed-by tag for patch 1.
- Link to v1: https://lore.kernel.org/r/20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com

---
Anurag Pateriya (2):
      arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
      arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings to EL2 overlay

 arch/arm64/boot/dts/qcom/Makefile               |  8 +++++
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 40 +++++++++++++++++++++++++
 2 files changed, 48 insertions(+)
---
base-commit: d79881de56f29eb605b879511981fb0965d40695
change-id: 20261113-nord_soccp_el2_dt_change-b2e8231deab4

Best regards,
-- 
Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

