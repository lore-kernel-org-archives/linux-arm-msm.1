Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148529;
	b=oARcSm9JDhact31jB6cSVMlhYSIcN+c2lyaqdICZdeF2u0uZOx1RnLatdTk/yWJwpMOm
	 2jzIVCTQMEYgAkjo1zOp9O6eF5CJ05pRbOme/0/yGAXPqIZInr7+rS4nvRt0j7Y0+6/ST
	 vycmeX7nmHi6XQl6mTQhKNgZOJBFoqDJ1wJeF+6gMN5MARmzhiSLCiy+tSsSAJBK27FmV
	 6AUcCAumDSxZbVXF1LhKUm1TQVxBsiAxVLb44f1CFo8ZJU3P0D807ZJA9YqeJKkHXSY1I
	 +c427L4TQZV1WPwZnYTISw5jUb2xU+0uLp4ndu42Q2egXSwuZrqNzH4xr6KiOo+uxLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pf7zCzNZ+mnSfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=;
	b=tJivsifW2tpoLYN1twdfu/jA7QKZqlvCHsITpHUdIgnIQKXpz2tNjF3OKay3mPekDyna
	 GYlWJhSeJ3Fi7OPNuTvKmRafYJp8iLp/ZR96USbin+cMIMLRAAu6x6P89apnbwVHZq+mb
	 29HHRzvG2R1iyKx4XTlLl0JEFwGKs/1ROgO+dC5MIfSM7fHPGb2+THLsJEHGK31jIR0V3
	 PaoVBnM9ngrZcEj1D6dbzGdKcsN2GxQB1XAKrRWY3pDbJU+kMeiFNyUE3VezQ4Fp1NwuN
	 h6TYunn8nTBMiFI5ccdBpHphkCGgJ69kHQVceIF+jZuss6xWXDWEF9qk/eacaEUs93A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QMJRST/S";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZYJ4GxVX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A41606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QMJRST/S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZYJ4GxVX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaifD3861483
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Pf7zCzNZ+mn
	SfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=; b=QMJRST/SfkoauqDAeBmkk33A1tu
	HSSjpu3mA8oRkm30f1yaGeiWO40XuT9WkdFZJSXmxa9LJRwLPBpcstKkxrtTlSJ/
	fRtDfKGwCQ1W+YapUoLVSam1wR+NKQsWUyx5B7bYgwZdTbkecp8UJpDeKncmI2Um
	PbUbh8Uq/HeXqkgbpmiT+DEBf2RsLb5hHvLG3cQoSdcOStmheZBHUW5/XT63kDRD
	D8fJUSNAiSvelIeGEl2RB+ydq3UvF1ck0FJAFZwaBS4aoqZJHK89dl5WyAs9Muf5
	VjpOotiij2tQiSloGlOeg0O+4bPHycNpW1NW1II+pka0jN00vx+iRLejHkg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygda7uw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:27 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-30bcb065bfdso3187398eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148527; x=1797753327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pf7zCzNZ+mnSfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=;
        b=ZYJ4GxVX8WMNPeeLM+9y6j9LYjdr+z0eEfHF4xK9o6DP5+tJV1E6ptXHAJofX/igQq
         fUjPL7w0uYLH+hDjivqKNFtBNGN8wytAbThVyuR+fmGpqK8nW78gfvkAnHqV5TiTupid
         DzWYrvOECzraJ0+2t60n32Kr/+895ZRVVexx1pI4aWdnRl936cHu6K/E/9kypr5ckIXH
         i+sy7PjzoBvoU39xK72veI96jWKpEUCXxmCBOeBvvZ41K62sPs3uapT2iJuuapdYt0z6
         hBrgXlfFZWEcEFFCU2Sf5dVT2YewT5qq6tbBg2J3xNPV3W8qrhZSn0PY2/D6W0BNe4xy
         sU6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148527; x=1797753327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pf7zCzNZ+mnSfR8HdvWuJ4ZgxffcqMlEzLI1XxERARQ=;
        b=1MSnXxy3MLywJdXPvKbcWzk7za0bZFJysi3A1zsLIGxxBSTksGZiFBWjfncL0fWPyz
         xBUnEXEcwKSBEMkh1SEOBHFL5AIy7lc3wnCH9ban9qc80I9ll5lP6X5oIlE4Hi4LaVyU
         SfMLuZresjmDheoRPm075+DR1JsznnL3wWxIcfuvRM137ylgh2Lt1h1uoIh5ClkHrEEj
         lMRgA3r2akdcgAFE9mYhnRtx06x+RDS1SN85E7/5IUDrxBGNk5vslSR1ztsy3Cz/GNam
         Ytm4dpzqQBW1bkig8HZOTnIivuABTrHC73biUf23vxZ+dr1D2YcLIpECobaIZ/+lc09y
         pVYQ==
X-Forwarded-Encrypted: i=1; AL+hErGzAyypT3gLozZaC30DBxpo2iKzoQfkWtWYTtGfE6PcNlqAwInJMirvOev3FNv5E9Ucff1DzmhEDpXZNPeR@vger.kernel.org
X-Gm-Message-State: AB4q+uEOI1YSt4AWUDhiTX47E7QUn01qr+oV2HSrmHcag+Llec8H5H9Q
	a7WRxsq8+vGamvXvRSc0d4hxE27fAlRsybBcE8y6e//fQP2AESUpN9pYhgP85Dg7jQquVYbhjNi
	kNLZNufXdkRy6xcjZ/NRWskG7b3IFBCjEG/n6qWz7I25ePmIORu4P9tfblkRLI2ZWWOJf+ssySw
	Cj
X-Gm-Gg: AZFdTZfklYi/wJCu5EVERc5m7U7/TdOLxqQoegXVIrTWqipmJgiCVI2tH37lhGkcse9
	3c/Lhpvc2RymjiWYhKslderHU+mARfuCCMrrOQINIE5Du+jFnZWvCrzQiSlc2xZOjQnKe56kI2c
	VkS6VCxZyhsseXZ9iSHcOFVz1xd7ZEfbk0Jt63AAgS1eXIpgmkpvV84+t1pOkAUkIAM/qmQD3aB
	A5PDAITVeZIGpE7OH7QiFoW9g7iAI8NkBThNT6Orxg0ulZcmHIeWzQs7XrmaAkl+ZHiixR3pbrX
	Vpf8/2ca1iytH0K6xilEZaKH50MgrycOvh+a9ggmCgs8ircc0rHVWdBc5kbwRQQgLguGZeMvj20
	KK6cmTLM93zc9R/1HM6Y+k14gPqhvhLT3QcniAlO0I39ACVPvd87/qeDfG4+X8PBLzXbOLV4Vrt
	0nV1jJUbDOjIulH0cGO0hP0vNkRCWiKDCfO8E24ZZAmrQ=
X-Received: by 2002:a05:7301:5792:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-389f643c1b9mr4968401eec.26.1797148526734;
        Sat, 12 Dec 2026 23:55:26 -0800 (PST)
X-Received: by 2002:a05:7301:5792:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-389f643c1b9mr4968373eec.26.1797148526180;
        Sat, 12 Dec 2026 23:55:26 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:25 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH 06/14] arm64: dts: qcom: kodiak: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:33 +0800
Message-ID: <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXwKmxkxrFTith
 RfzX75+z0osvAtkft6UFoVA8s0kamqMJh+5Nn1NWaiChaj8O6+vOoxeJTFZ3abVw8nhUYqsWDDH
 K/1VoLZpVeAKAvOVxyzlXxRHW5Y/kmoNnQhIUQZDdnpLRCLpY296CWyqKtzN6zRnOPHK13Qi/3v
 2sorWjQiL0V4zTpGCJgWObwJOq9QiEqnQDhwRHj45SPi5eFDWSBZ+LkoVfLFIBuFKjCGqusQIDj
 AJMJVIhgsCx7pn8zYmAxZl7qzxDfkewU4ytSxeEsRvCbd5mGMweq18s7c8xpGxHPAf6eqJFMf7I
 Tgugld2oGp6uWvtYlbsthnxt0IqcH5uhbs/rhXhDWw7WWEChdrbAn6xJcXHqUNLtjVCXgqNYO09
 YxWlUQ4UlzABHIxvOJ7kPKqAcUYnafwLUxuW0G94j691A2/hidWxKKK2IW0HxzUuVxz11IcbfpJ
 jNjsV9rxnPFMTFRN2aQ==
X-Proofpoint-ORIG-GUID: 02PRCBCmOIyS3TqIW6K9-Ik80haT42vM
X-Proofpoint-GUID: 02PRCBCmOIyS3TqIW6K9-Ik80haT42vM
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1e4f6f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX/pXCrZWBORBh
 4xZWqv9Y0ROGMQ964R/E7lZlvRjzMRutKNdXqjst0XXEaDxObgqPeZBUq7P/D06ucYoQE1mucof
 eCsyReA87DLSjn/xkh10S4Gp5GCgISY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: df62402e5ff9 ("arm64: dts: qcom: sc7280: Add CDSP node")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 7a2ca5698140..56c8a154fabe 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -4917,33 +4917,33 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu 0x11ab 0x0420>,
 							 <&apps_smmu 0x118b 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x11ac 0x0420>,
 							 <&apps_smmu 0x118c 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x11ad 0x0420>,
 							 <&apps_smmu 0x118d 0x0420>;
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x11ae 0x0420>,
 							 <&apps_smmu 0x118e 0x0420>;
 						dma-coherent;
-- 
2.43.0

