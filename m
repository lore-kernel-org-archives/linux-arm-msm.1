Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998293;
	b=ss5u1WcRo49IbvZUwjGCskizOyiXjTnDCfUR4Od6u5jj46KGdQBkfUbiWrL8vI3ufyEJ
	 qTCQEFkYL+k52L/k/Y0urZwtrQXfrck/hFexz+077i/1N2gujrzbnY6J6oyDhVzOoHNOQ
	 /+8UWOzznuVX9FLaAXpayoHy5/7u+gv8vmuCeThyYHnl9jYb4ANsW+ZorH80ouyuL9MgB
	 xi4hBVBBBQYwvTZaAoKkrhjuedBXj4NmSArLKBLIBhSo9nYE18799SY5G1mAsQwAvXJ8e
	 BTaHHOUeMod/1hwWuRhPYMUc4nxj7PFq1L1ddZCB/ZukDSDAs+SVIep7Xe1B4NmLc0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998293;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
	b=IIJG6cBQ99BTJmHhDpQ7zvGACkGV0zbBHvPJ450VDU1E5lRhFD4BbspSWwqT0Y2IAQeC
	 RV0f6p8IXOrjzuqd+Lxb26YInWb1sfydBZ/itnI2Upupozc5yL2SNTyz85aLgUZjNakhf
	 mFj6xFSOlqHLbn/p/CmuRTumMbnu76YBiu1CYC5ZLizaaCmHPhMWwsc+7vJhmIACE7JNJ
	 NHJ15e4FgB6pz9oqcVfcFrdR9P70hNk1AApKl64g6eUHl0liO+PIa8DewiOJTkm2XKTnN
	 zMpSqBZpfhZ1NhI1eZR36Aa3dCLE7FZumbd+5qaCrDJIDCnO2wFhFNOvJUmlFj7EkDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFxfidbi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZwOZnLF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01A1F606A688
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01A1F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFxfidbi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZwOZnLF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p7sX130775
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fkv/mS926MQVM7Rm/ue4LQ
	1UYYSmwhS8ERa9Xfr2HG0=; b=dFxfidbijQu3DVy0PbpfwlmyM6dgFGvxqAWJiX
	otBx12xyMiFEe+U6E9yhIagkM6S4jID17iXeIDKhm3tNjyOo789LAu4OfDv6dN9a
	axqRpk+TR+xZXUh9V+yjVpmh5V08xEGbfYTWPeKnnLYB6msVXTr9RLy4fiKuA0ID
	eCdVs8TRqhmh6Gl3RvG7ergRzsfFsFA7gX/8ReQVsT5Ywyq88/MuJS5RCM42Cvim
	Y6ve6xjlfPg/XtArFOpG1kBwqRQrTwz4Lo1xwpB0ybpphJu/bcoWQW21tgslZnI5
	m0LF1UDG0JxlX2+Ue7nbbAOMfVRcayP6QxDwwszzD8E/gaCw==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hjq9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:32 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4c7f887ac6bso1815472b6e.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998292; x=1797603092; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
        b=gZwOZnLFH51LXI3Lh6stWYr1luPF560UubChpk78d2TTutxgW/6ThsaUe9iRLixfrI
         m+qPXBqnJqzowOl9GwvqoKKqk1mDuIv9X8Xc7BoDVuyPlILDq2+KVWjezYekrsqiZ/bq
         AiFqZqEiRXk6Nhks+bFNUjWXXDbqQ+d7MlJye+AR/pDFQQFAh4Sl6mGfVl74TYrrGlDX
         p/8ka5htsZvN8bPvWafaReHwopDoSJwb87G3M2J1qUTny0sw1I1hWkpdgPuf96SeWgGA
         jYadIdSnBlmUp7TPfdyWI7ZMAHhR+sXcS80gmtxhT8tndkVcfTXzv2HvQIXIB3BuOJfn
         6UuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998292; x=1797603092;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fkv/mS926MQVM7Rm/ue4LQ1UYYSmwhS8ERa9Xfr2HG0=;
        b=sPdOjmEKxX2VNoSYwsHsUxqmIeYR8ZjffFIKnwjASUMFm+nqlyqWyCfokpUFSpVXuv
         OcS64zlrCECKCcPZLQVI7kM2xX2tyJRZTlkt/dxhokI97e0lNbGcQfJ/eIPD9HJYpF8x
         MuQp/LoMXtDKOQ8JhME+qcgya4EYFAkJW8zkfqnRqA6XoS5I4Dh1PTcKiZd56fJVux+j
         GHz6lwxhD4RDA6PXHlZwQ0Cy4a7mNCVuk0FQzBEwqCc5hhlEGqhz0wdvTSMoN1WJiL2B
         A7/Ancd/ThP78rL+LUwJyQIL+yGXD+Ud+C9UIsVOze1Veq65Y52fWl4IdEve1Re+iXEa
         IqjA==
X-Gm-Message-State: APuU4Z9e1B9x4HR77ynMwSC7VZDPU8JYl8406+QtGe4l6Ch2w0NWPRfN
	vM9F5zwh+C7hJPAiq0lt1cVO7J8rmzaoFLahi1Vgajke51R0YvVgfdZHyNQL40hHoYV7oZVzcut
	2dg5QcfJJc6We8epMLhbGBAXTnD+OSCtMhF0iLufitbFyh0J28oVyhI7PZBwVf0vHxycm
X-Gm-Gg: AZFdTZdepUaH/Oln3cWv3s1nfVMx7HFMnPYyfG1VyCZ3XPmff+JpuoU3s4lrzRyRpMI
	+RigqnaqAzVx8Z/y9+PRcnga5MKkyejZSqdUokx8+3MDBklc/jh8nC/FEo++SlyWnalEOa3fwek
	/70JBjwoqVOrFVQiFJHixtJviNpY+6+/aGCqm1weCD2D/VBNzKkM668RHj3/j3T6XTJahivZ79d
	RamuBsH0ocp2fFiew9FS0ephdNDO/uBwcTqzMx7z7TheGVnJcUUKsCSHUdz0L0emDzDjtlDAFlP
	6PHwt0aKrOXeCkAQmfT2YTNYa3XTxJjLCC/UFvS/HbrntzrZ96dhl0LIrFBe1t14UrycJbRqk6e
	ho2GAZgBjj/Hzt5A2/bCdKec89XSxgsrmQkUGYDfdqpJm1w6EHr2+ZRrX88STHHnDv9r9LzcLY1
	fNFQ==
X-Received: by 2002:a05:6808:c16c:b0:4f5:dc0d:e005 with SMTP id 5614622812f47-57fc60debf4mr3109441b6e.22.1796998291550;
        Fri, 11 Dec 2026 06:11:31 -0800 (PST)
X-Received: by 2002:a05:6808:c16c:b0:4f5:dc0d:e005 with SMTP id 5614622812f47-57fc60debf4mr3109387b6e.22.1796998290943;
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fce0dedcbsm1028328b6e.8.2026.12.11.06.11.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:30 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Subject: [PATCH net-next 0/2] net: mdio: Add AHB MDIO support for IPQ5210
 SoC
Date: Fri, 11 Dec 2026 06:11:20 -0800
Message-Id: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIgEHGsC/yWMQQqDMBAAvyJ7bsBda0P7lVKCJtu6BRNN0iKIf
 ze2x2GYWSFxFE5wq1aI/JUkwRfAUwV26PyLlbjCQDVdkBDVbMNoZJpbwtp0Q29GJ0E1Tl81t5q
 bM0Fpp8hPWX7fO3jOyvOS4fE36dO/2eZjC9u2A0jtcauDAAAA
X-Change-ID: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
        quic_linchen@quicinc.com, Luo Jie <jie.luo@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998289; l=1726;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=+1EKmLRVoyDjV0P8eCJ0OhNSPfnf2mZjPjA55AyqmtA=;
 b=aU6p4Y0kWSageaNeyq6b1Tpc9XXt5PWlaPs5I07iXssoV95g5HMX2JnrcrkHeqjwD7duepMMJ
 S+RU8u5vNqZDRCA9SzqSWi8J7RbaB9UGCmH7A8+kMM77/zJGx9BM/Jl
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX7g1gBf7XAW65
 NZzVFhS2qD3HL00r9/NKYrxwAB1lxnIzQurVdHXgS+t7HgUmmFvu2fJgTswokAmk0yq12fBjJf7
 RsfVeDzuKNyP0AitO2QuM+SW3XMbGc9yF2Fpc9Jgv3RqgF6GDY1JKyzRAv/pm+CR1i+6JM6FBjl
 6ecm1owIhUHxGR9rV7Ix5qakuQppjNqSea+cd+a3DT/6ekSCY34lV8cQDAVC5XxK5RFsiyOKzwF
 srGtamF1BwgPlQcCqVyc9+RD/FzmnhJWqSBeX+adpRKUHGeMe6qE42qHh5WK3RLxodgaU7UI46Q
 M9tS5bkb+CDXqnU0CvbXexJwxA/mVMDQ4/nQlMib7Gt1gDllbq3fnH6NqCbI9LBBruPNagXN/FV
 ofX57k/RbFKq4BHbdCa8j7q8fwRGYJz8YrFpY+vHg7GPPPGqDRyL3i3d0deXii1hsj5Er81Rp+V
 skQ9nF0SqLLHqX5Sc1w==
X-Proofpoint-ORIG-GUID: x7RLLAJ0rs50J07QG0dMyQdHfccfzKjA
X-Proofpoint-GUID: x7RLLAJ0rs50J07QG0dMyQdHfccfzKjA
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c0494 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=tjBcdYvHYE-aS3iDw9QA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX4lZm560+aUal
 ksyRTU51HJ30/LB01jGlAWQc8OC92JiqAasajed4wVsqP+Q5ultQ8ob4oJPvu8k4OZ4lLY4OCh/
 JI1fWFKz5lZOKkQm/hotgOAuYCXc730=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110056

The IPQ5210 SoC integrates an Ethernet PHY whose registers are not
reached over a real MDC/MDIO bus; they are mapped into a 2MB AHB
register window. Each 16-bit register occupies one 32-bit word, and
bits [20:18] of the window offset select the MMD (MMD1, MMD3, MMD7,
MMD31 and two debug ports) while bits [17:2] carry the register
address.

This series adds a small MDIO bus driver that translates Clause 45
MMD/register accesses into offsets within that window, so the PHY can
be described as a normal child of a standard MDIO bus. The bus serves
a single Clause 45 PHY; its address is not part of the window and is
taken from the PHY node in DT.

The controller takes the AHB clock and AHB reset for register access,
plus the system clock and system reset, which must be enabled and
deasserted before the window can be accessed.

The patch series is organised as follows:

1/2  dt-bindings for the IPQ5210 AHB MDIO controller
2/2  AHB MDIO bus driver for IPQ5210

Signed-off-by: Luo Jie <jie.luo@oss.qualcomm.com>
---
Luo Jie (2):
      dt-bindings: net: add Qualcomm IPQ5210 AHB MDIO controller
      net: mdio: Add AHB MDIO driver for IPQ5210 SoC

 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++
 MAINTAINERS                                        |   7 +
 drivers/net/mdio/Kconfig                           |  10 +
 drivers/net/mdio/Makefile                          |   1 +
 drivers/net/mdio/mdio-ipq5210-ahb.c                | 234 +++++++++++++++++++++
 5 files changed, 354 insertions(+)
---
base-commit: f1c42c4dd54f1c80f9f0398af73185b2c08fb691
change-id: 20261211-qcom_ipq5210_ahb_mdio-3d797e57e342

Best regards,
--  
Luo Jie <jie.luo@oss.qualcomm.com>

