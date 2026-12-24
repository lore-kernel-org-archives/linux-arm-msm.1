Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083149;
	b=iskAukKuqdv00ey9lzaMtnFau4WLAq5Efnr85zUaLqe9P0Sx0mO3P3UF2o/Dn0nki76y
	 qIoG7IiTjF+aYfnzJqMioUb94+MwPWsI1Ol80dhgA3/1lvdXOMqQTu7MT/pzW9v8mgLM+
	 plh0k4Qc5j8OI4YGqlHeDle9GakJ5ClYYPIJAwKaYGfyl0I776zdJB0JzAPaMz9Yt4MJ0
	 NzJ/1uVAW7kWRYE0dhBl+FxHRO564hyzza7a9I1ESQF56QINeLtMRIyjK67VIhGtt53wz
	 /n95KZZJPq90hfKov4+TdqDD+Ci3ckz8b2IxBp2rI4CyUCG9na8A8napFZ8/7tdkDfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
	b=O9Iw7NKzjNxLI/qdmwZDXE/P4kF6890mRIZDYlTDOyIglU7uXCjQ68lv75tLyF3szFwu
	 jYCZSqpNPv7NYqmwqxCwfPWueXrBcY9Lb48eA8tIIa37mqnorZIJNAJejQOpHMHgqVxN0
	 4WV32RgerkwTAtGtscf6I/pdFg4U1z2b5pubWcnLjqEh2qWh00vLX4vPYX+oC20+ocNx0
	 09VUd3vnkpsF1Q2RLM5soDZhhOiGv4MGONvPW7yXKjZx7lQNlbs04dRXIY+1bsQlQYie2
	 3upFYVHU9wYN7GZCv7dxxrqQrImX1bUVZueSkiXX10wT+2q+Gs1hQvnjs19+V2ZLa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=edM0prFp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LecyRCZq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED77A606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:32:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED77A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=edM0prFp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LecyRCZq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1a915236792
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:32:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=; b=edM0prFpb7mzRKm0
	0Vd/7wlSmCJgY5P2svdijil7OsFLsmd3R1KP2rFvjjy+OR867aeemUFamRVX8kMk
	8RszrJ2MCVpG8kxuDlQHGCA4DOIFKEYqL4u7LD7sSpPDcI5j/1G6zyBA1bHJF61n
	SUIp+o1fZzSDBZDkGm95c5dxlSZJk4ujb7elcfKlO0FR8Ms2SkW11u4N7lqOVTcY
	Oguhu5LhRh/JlAFNvGtK/Y/UtkVnBXjoSXqfLjmFl8TTLu6pmE9Ln/djRz+AjlvT
	glHxauoxnK4pi+6mxLX41NJ2Ic88G1D6W7CLjY63yOx2H5B9wvIZZuZBS9+tnwlO
	bpMLPQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnj0m8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:32:28 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c91069873so458456285a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798083147; x=1798687947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
        b=LecyRCZqV0qPPfg2q3G7uRZP+cVvUN4uPX7426Or0Khz1eYq2KfAHbwBn8HcN3b88R
         rLdpmdTqng/dZdhabDKdVuZw+lHfg8Ca4w8rcarLaBXWtIwnS4d/p2cv5L8n7n/WiUrS
         5kDP8O1MPeczFV2rS5cHb5tm3sfgNXfUZIBJuKZnlG6G7eVMX3WPGBBo8arp3XPjhncb
         o/+Udxt/fITAM37vROEa9QDj9pf1gABhACTcHP6+Zh6IpyPNcIhFebuZ4ZD25i15/+ew
         /kSUOV1b6NKz2eRejwn4hTAku080XXve23FlMRkgA+nY9vyo1QkrM6FWixwjyxtyn8sN
         4jGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798083147; x=1798687947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISPRZXbVZJnmxW3RIa0vjGtky6pDqaC9bsv65sfY0T4=;
        b=JPu/G0JzsUpiIQ9iY9vYGBUweLPmlOHpsziBmEI0JpBGu7GdaliTjHP8OvR3b8nyKn
         Ud4hS0RxdpyPKx3SmVRxg1Gn7so1nPuOb76qkNLuUZ22bnCvSFxOus1CQBNqHjNU7pgD
         KdPAuPcqkyj0OUYZVr0zz8lfYLrqLVq47g6u0YFR/gieBgy1owNFiaNmuUxdfFNpRDQr
         OvTS9uVmUqAUAzH1b3iYve/FLxqCRoVplLL+W3rdAfHs0hscp715p3eygGO6THOeTiPa
         XYBp4jf1i50ZuHJ1FJ/Fb34cctgTEbNpGYvrm5h9kilC0cQyzsygP/iLCT8iAQaD0ggb
         NXIA==
X-Forwarded-Encrypted: i=1; AL+hErEVNw+WMy98ceAmrbL/mWU996Lz9hEQ46Wcv5fAqYVhFLOPqMw9f9RpGUdHRjWYIM759SqHQvQ7D4tD+xx9@vger.kernel.org
X-Gm-Message-State: AB4q+uGe1btbowP7PF1vwi3X+xALPR2NMGhgYWFSEqV9x2q54zSfDfN1
	3dnqb8C5wMcqRecyIPg0mnbM+0ohTnFg5oc+jJK9m8Q6DaTnvmbYzVmtHAA/KLHxoqrk47afRGZ
	5tQZT2mEKI7ST4/1TFzoekgkxp7yUbzzCAm7uLsPD/jGHzSrv4VrhL1AyZZuqERdvh2pI
X-Gm-Gg: AZFdTZfv5Xug8JTsN7vFklKQ8HMzqzoHPn5L+oaWrZofeELQm0VYz7AHm0XZhd4RlnL
	hkfXniQ6cT6yeHgs4P2n3uD1HmIyzMX2AOwIpXCPldrsa0BZAHmOFWHwq4qKdD7ePiM2stz25TU
	H2jM62ZMqAK4F+VQ7m8oEeXQtSddGPdUUDWkK97OJZk/NQCbYl4jMTVfEO8gqE/aRP4GCpecft2
	8oTg6rDQK8cAY7Tk54Xl3kWVslAM70FXVaoUTK0xTYNhTiSOhY6Z45JXTIidd05nEIx+RjWxkvL
	0BD5ISO7j/mJir+33ShTbAg4YXIa2jNavpLfP7kp/O9H8FQm0b/hFxjOFznAatyIr9RLeFiZEVz
	nUlwk4mQnUZRaLaOFZ26fvIPkFLNc0BLRJfjrcp1/HtJ4Et9FXp34kZjgBaP5k+tmyJLqCivn/n
	tetcVOTa7wUniQFKegQgMrlbxue3lo52Xh8zXVnALHzU1KDuU2z8EGVSEmUDzsASaMNhG0TGPR
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr1443645285a.63.1798083147108;
        Wed, 23 Dec 2026 19:32:27 -0800 (PST)
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr1443642385a.63.1798083146633;
        Wed, 23 Dec 2026 19:32:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8b3fsm2833270e87.27.2026.12.23.19.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:32:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 05:32:19 +0200
Subject: [PATCH 1/2] arm64: dts: qcom: qcs8550-rb5gen2: drop the second
 PMR735D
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
Message-Id: <20261224-rb5gen2-absent-pmics-v1-1-70304eb7c0dd@oss.qualcomm.com>
References: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
In-Reply-To: <20261224-rb5gen2-absent-pmics-v1-0-70304eb7c0dd@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Joe Sandom <jsandom@axon.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=952;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=tIvKwma+wRsJh6Y3PgfEizefjASb8jNzgHAavpx+/qQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLJJGTd/ihMoPjHEOMAiU6imOk5PHtHZ0eCNSX
 bgoXMuIg/uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayySRgAKCRCLPIo+Aiko
 1cstB/9T90DIn79stsJb/Z8z2C9vu92iyIrjkkdLZ2ISdI3088Y4hXM/v0iJeezmDPhILgg9RaY
 HlEfwmrVr2KiTEH+6laONoNMzTOz+DvpEO8lEhWQnjuUC7MWeQKriiwzuYfbn9bgzQu5MEZZSO8
 3cjyE7MRiSWvupzwgn533LyCokhUyyLAKoRrreeTz7V0Szqesp935b25WKLBGxClGubw3j9bbdV
 7YBQDC5j56hmTZ0gVbv+TZxnYoFUD6k0U50op2IyWeKfM2hz83eOMWowNvNr9VTuhFgV/0v2AiA
 L3qVJFBfudrDZ3lHiBGyxgDx1Vj/3elRA2D67ifvYr0BM1Ow
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: q7kDCTou-kbSTfc3LD5Veai1pKaIjH9W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX3AaFSAGKd2Vi
 +uoXMUmHssB4VBE3ULx2LrKqTcKA4blE8AvQ/J9RagPtVfvyG9gbOc1LTUmqGgY+ptX1Fy3yrYI
 HKpmCNLHyEv/TojebaIZMyvd6d/5dP+Bp6WF/dIbjNFmKvlWOxifDaRjaObucBr8ircMP56qYfU
 4YgK2RGSx+MKieS6nGuYnnMOFqEW4jEJxMyI2AW2L22F6BjJhbEtckVzabrsW0n0H2pcRsAmg15
 Ws06EiEcbNljwB4klnWGzg6CHXzdeojOVoXXAV40OdwUDdY0t2sJJxkTfY42oZLOrjh/3BHuXgU
 bz+wvK6LXvfUUa0Oz3twEt3snEakxwBt8/QiRdIn/hurMt/Etato2v90ZtGGMewTL2LLl0j64wD
 gtTTLMbv4i6XVjbSysYPA43nVnFT2XODrQTsqenxB+4ISAOpU5Jxalxu2gbbp8gsWqQkQRxkj6d
 WkvrZ6fmx0rI/a8UHhg==
X-Proofpoint-ORIG-GUID: q7kDCTou-kbSTfc3LD5Veai1pKaIjH9W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMyBTYWx0ZWRfX/ReRJ2YG/SUU
 ZGSLolwuAn5RksAsXKhd8Wzn3uAZOXBVJ0Anv34LHKBVxn5P2MFWYOftyn4DziF7FuyoCyuaVkv
 +bmjU6NG+WGd2CmDVKhGAFG/C1o/hao=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2c924c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZSQtjwXpMXXlUVmjzNQA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240013

The RB5 Gen 2 has no PMR735D at SPMI SID 0xb: every SPMI transaction to
it fails, the arbiter warns at boot, and pmic@b and its GPIO and
temperature alarm don't probe.

Drop the include of the second PMR735D.

Fixes: 33cae252054a ("arm64: dts: qcom: qcs8550: add QCS8550 RB5Gen2 board support")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts | 1 -
 1 file changed, 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
index b7ee1573cf67..336ec6eaf97d 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
@@ -17,7 +17,6 @@
 #include "pm8550vs.dtsi"
 #include "pmk8550.dtsi"
 #include "pmr735d_a.dtsi"
-#include "pmr735d_b.dtsi"
 
 / {
 	model = "Qualcomm Technologies, Inc. QCS8550 RB5Gen2";

-- 
2.47.3

