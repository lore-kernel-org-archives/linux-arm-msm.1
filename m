Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148550;
	b=DwfDYoO+ZHYRY68iuBSs7ocMr3W/Ip9r8aB5k/mTIVF5Binz7fYhgvJvfbwyenrh7/WS
	 nZnupo6H97bkkS3DXuCpW3SkA78BpUbAn45pr3K/dEztfecZFFacK41OZulMdnDbQXFt9
	 QLXPcSNwd+IUgML+Ket6tBjUrdpTu4XG9mnHMOu1nGqnfFP+DqioalpKodzU9oaEs+Q4V
	 YYflNqRuPRgXeHTyhyNDuspNm9p6sV/+BALT95OBQ8nqNSvgEDGz+uJoZcSGzKXIdmVD4
	 /I3mpqM6g3sJc4h5nCQuG78eDKCSJE0LXLipgfw7JW+nem5ZdwP6FayWmcz85A4VK0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u88VsDkhcPGDBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=;
	b=N3d36HOJfFlsC6eVRypAnwozJEy2MezCo2eRXnujgsxwq3BC0GzyrjEWEM0Ugj/FNrVA
	 pGzJvBsCL8o6XsCAAe6LKfKmKCbJSCIs0BDgOxlAiGwqMR6B10BnnmfVQfGj23q+3qh/8
	 QmgzHyKKUtfwDcwZEcdpbokCjj05DaWZQtuhi5DH/mPBmnyyE4CrAoHYQRLZiFLsnVzkw
	 Xx2y5yM0bjR8HbmmCW5gKc30hSjstHnkxkeGOAk6Pj1IufXssoCD6syH/VJXLJS48Mw1F
	 26A034lhrCjikMKqLRkoOvkURW6EmG454zsOuNVDuVtnd4MqcgUq502PN9LkrcgA/Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VRzk9Ie7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICCxe2Vo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5315E606A338
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5315E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VRzk9Ie7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICCxe2Vo
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbMju830287
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=u88VsDkhcPG
	DBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=; b=VRzk9Ie7jtQlB501Ec9/9qTQrNx
	r5x5KYujhvkkgK14nG4LG4YRQab2ABet+VRLx8Fi93nu1m4xo9XyYFkXcv3U1aq6
	/+qROBpHtaNOHdWGxhh5wvNXHi6VmbiiY954DQZTlSLzrf7uYQdA707Pe3mNCKUw
	6TfG9faTDsUSHAlJ5AqSTIYhvKBvDeOWwBb5l2pp+RKiKjYfnHo3zYztHGkGTl3s
	QE7+G7kIHwWNV58wO+CuxWYJuf02NDTCE/DTYnHILbawQiAUFAaMhPF7QU+7BU5c
	GPs/b7DxzkUDq0rNytT6eRIsCNPrIdqITmqe4GfsdsmGxCshrAP2wxmcLEg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfhaa24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:49 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so7291845eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148548; x=1797753348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u88VsDkhcPGDBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=;
        b=ICCxe2VoqKRT3so84elaV/hqDKlkVH4Em1Bm6p3hQ66tq0+H3wbnStJzmf66n6qstK
         YlzcE/NaiLFpZBvwEnfZLMS1GF9KtxLS4ABNs+wUQFCi9J7sfE4D7oO/rFrshHH2kRC1
         nnAU4FcpqXUwHjPHji7ZA0eN8kqygSzxk5q2ya6AUsnbWrBTCCvzxG4tN2/RIs4sGld9
         /XL8dFvUfk59cO1XOZkXzJKZEoFLfOCuEehZwXV+5b3NXnt50wm58+KlUmnIWOecOqGC
         Rg8pShTZkei/zWzwyx8J3FRvWalGSctk4jk3l1rc1BAXMpN2zLI3LmuGOPdfnqbZlL9/
         Ioqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148548; x=1797753348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u88VsDkhcPGDBnzWbBk2nRjmgMa3K7zwyRqDZszSiHM=;
        b=gSRgZodqUa1AO2pXdcLYmeOzHr478LRq8pWSLt/wmMDVrtFoRFNXjH4d/p/1qn0QCx
         MIFwLejuKL/gsa++t+2TAPUN+TKINUgegvhCiEX+7qcQ9/KinoFQYg3bozpJg21XCwVA
         JEyyyOFpxP5PSWHXbxGTWiLHsmydeAHPo7AW1eOiVmqz/B6qK/OVMTj7Pp1HpUv0KZsW
         N+9Bu5MlfWJzA2CYzUEvkYWLto1Aa0nArL2l8jnKG3w33W5L8UnJMm2dxuYdVEVvlXqT
         y8zP4OMaVkZlxznGFvdunmY1RvyX3o6vapRDgP3HvXu2JdAlxMCWN3gaRqqGPBSLln4z
         M3CQ==
X-Forwarded-Encrypted: i=1; AL+hErHRdoWM9lpr9I/7+Zw6mtsopm3GaFyruvzN48M5MhO1BFmi8y2dDDZPb41RIk/Yf8wssDB1QchjBT9WHO31@vger.kernel.org
X-Gm-Message-State: AB4q+uE8bSgUEjW1pL5MUEQibfrSGHwvIBKAxGetrwSuOJZfzN9dWE7K
	WYjayyaw0txUFitZscpx6nMYb2cZDFgZRZdMnnlOFoE8bk2xYaOLhQa+m87+jJroBmHa/Iv9Qs0
	vrdyi1FqRqcWktk2a8HzixA53QRJnsm5cSdnTx9yYwdP1G1iDxqFdjJorJTo4LMvSudHf
X-Gm-Gg: AZFdTZc+fHHCqPJx0M3j9MKIHtP+XMEbawjHBJ6bLtzMlB1ilkFEC5FQQbspBgg7Gva
	CoznRzHD9SSsQXWNSAu1oLXZM++Ysf7Z4kU1vd/EHniHYCA29gygtKRtRI495PICDPVGQi+p94l
	c5WgFmqNvki8KF75b9NpS3MhrLivY3rtjKZEsOt7v1Hm9PERIRsgmH9bsyOLWJ/mKUR+M/LV28/
	jW8AZDMXiWlqqepiwZUSUkBvegnlS//VTdYMDNpL1p+ulE5YdFfrTweiimeGIXM+fvff1f/crrt
	PKlUnn2LNDsXSLRc/Q5hOMgBt+LvaDNCodUQBzhA0URHZxgFC8nS9VABJA8mnpgw1svpTczKxin
	nMz9K0xE9jIK5dmecf3hjSbTjk1QaCWfAML6FuVK4MS2MDvZyZpmWJ+xMPmW6mK0LlfFnOKSKCd
	w4jraDa7GBjUl81/ExlK251fZVqOT15c4GnZvH44Fut/Y=
X-Received: by 2002:a05:7300:a888:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-389fc804e85mr3628237eec.1.1797148547996;
        Sat, 12 Dec 2026 23:55:47 -0800 (PST)
X-Received: by 2002:a05:7300:a888:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-389fc804e85mr3628208eec.1.1797148547469;
        Sat, 12 Dec 2026 23:55:47 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:47 -0800 (PST)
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
Subject: [PATCH 12/14] arm64: dts: qcom: sm8650: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:39 +0800
Message-ID: <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX8hYMPUffButo
 z4DLi6JoeG5imzuxIrfniFgqB6g7ctcC3fEafGS1tXGd05HWmZCEL1shhI3PsSBAA2SW8zT+yrU
 OeJXchrHcNaDnQNLNA5ZvB4cePm1FMMseRwj8ngNzsI4GNa43O1aZ7xjgrfILt2zcCpKp0EfrYJ
 hKw5q3bKyiA/PNnl6WEb1SW2Mk4POYvaN+iG7fCCVt/hceZmkK+cOa9DFEvNBDxGyodJMvRT2u6
 kzVHmxyJp3+/zfXT6L+c5SkXRE3oNLUZwXBwOZPk6JKH2Q785eKT2wWabhrqmfGnJZ/kGTbY9FV
 ZX9FEYeDS9k9Leb3kmEQlUOzOE2DGVaFfl0Z4LOXVve3v9Bp2fTdp9DmItcjNQ3+k0iRBbJEsqc
 fWUS5knlxNED1zQ7GQQA3WivygkxcfQwBgOyF9h1HqZdKUGZwiSxA/pV6hLROvQTVZi3CSo/AEi
 RnbQvjijP3wplekSI2g==
X-Proofpoint-GUID: c5qAQ3kMYqdrufBjkuf2Dawcm9s8I2oj
X-Proofpoint-ORIG-GUID: c5qAQ3kMYqdrufBjkuf2Dawcm9s8I2oj
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1e4f85 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=PPyS6z6WqdWIhFtcdWsA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX7EQWw+zUBBH9
 GzysNjo/tqSQDTqQf0KoQUeekdS/m2gvnRmhdfBe0cnfCtIurGmrSXZZ8hbUImeZkmrWTIKXK10
 Wg6PnKPIy2+prQ/x66uKOXx6F37wePY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: ff2b76ae689b ("arm64: dts: qcom: sm8650: Fix CDSP context banks unit addresses")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index b886d850dda0..41c892988ce7 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -7859,9 +7859,9 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 
 						iommus = <&apps_smmu 0x196c 0x0>,
 							 <&apps_smmu 0x0c0c 0x20>,
@@ -7869,9 +7869,9 @@ compute-cb@12 {
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 
 						iommus = <&apps_smmu 0x196d 0x0>,
 							 <&apps_smmu 0x0c0d 0x20>,
@@ -7879,9 +7879,9 @@ compute-cb@13 {
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 
 						iommus = <&apps_smmu 0x196e 0x0>,
 							 <&apps_smmu 0x0c0e 0x20>,
-- 
2.43.0

