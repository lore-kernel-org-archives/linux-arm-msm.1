Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148542;
	b=pdVvRW+2CIVoK2zpGCM0WuzbqmLHAmEx3Dc1x9qCe5S4lvklAhXRLNolc3BBRQnuCQGL
	 4tQaaRhCwYBJG+rNrZc0XFBgEF8d437Ek79LCn8NVTj7S/56L+7dekX9c1z3kraY1+BXS
	 x3oUUl5jX33R5Qx4OG+NJ5TIJ0pQh0KlzQMu1jHfwHwqs/KJCvmtD1Q2E/xgsugzorA+o
	 bSLYja/vFAlo79gQIoBDgEJGw2qOhy38V6zd7aVdl09eufiuHYWd9ElD8bTSibG0ff5m0
	 0pqMB7fty2P7hk+WzLmXgz72C5gXLn4xNbJfDTTB7NWFbwEAoy+snIGqchR8MeA76kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148542;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KHby/7mQIoszakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=;
	b=A37/7TEDaXSlt1DdrAj3fxguYWFKs0mmnIHBHSousIeIc0uAyPqzdnW329td9QNHt6vv
	 6kgjsrE9zTqAF82xpSIfQQT6zvQMg1J7Q162zG5/tQAMPWVDXTJ8YC/Uxrg2Ryh+Me5h4
	 Gts0HtAywlKBvnWW23Sekge9VMtwwwoj74zeTcpkpRbzqtcCekpGORSO3qArNMIgArlbu
	 gtpzjPa5Skg/h6dccQmxAzhyYxDZNxgl4+JMfNqhYvRWI72a5SSbUvZz/Ak5Y+nat0V1n
	 s+8vWFmF9Is7o9xalTxpHPH045DO9HYYDYWmiB0/pJVnmfvcRa5sA7Vp49p3QPkNdbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dlCddOQ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kgUvU/35";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB1D606A693
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAB1D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dlCddOQ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kgUvU/35
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbOTL2192451
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KHby/7mQIos
	zakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=; b=dlCddOQ61Lzv99dhruwC7Swqln+
	EzGLwy8GMh32WNmotHlDdj8PUY4L1Vb09fEk+nMV2oX4iewA7i9BbfMC/BC73FyY
	r3qhgBl+CFSN5BubRfbyrlYACxs7k9SxETuf94DOzAZLBmp9zY/4YQYs7J5c2KYS
	MJ2R7tKZWgLdKKK6+eOy+L/BOkLax2wzUlJCHz4dhv+vRCiA4jT6seEgqJ2luTN5
	i1b1yaXhwgAQlkAeRr95NysQ3n0eBYIAHM7LJ4/vEFaNHjWhBgG10RuQ0c+b2wcf
	AWu3WIVN5JRAhZFGfEJ907Cw34ZDbYmu7M8jsP+pMoNNsUB8w9b0m8WNvxA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq28bb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:41 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso3481115eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148541; x=1797753341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KHby/7mQIoszakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=;
        b=kgUvU/35dVc3B0r0yGVa0vDSo6a6aPfTpcf0PNo7t2YunYUBiR83P3nqhqRnrS3uvB
         gdwwcFeTukC9OgYPyjNL1DPiijxTTZwu2YA7JVOsH9H4ZFLY6BRgi4vHaaccTIE8hw4d
         kPzTZ+wYo6hsjzYB7cHgLBHpRWr3E4Y54jtsh5pzcWN/AD0QNL6vYS4xA49LTZtKnFYB
         LzzyqR+CXcKSKlUkzRPo2dCQJ5cNKBfrfA2IFKy+vsH0vx0wqmXKxUuLI6E1fZP0Jiqw
         89Yml3mT3g0KExo0UDwbKojNr4IJRe40oFBgyF8wp4d/ps3sB2lYWyvx1Q5BJE5Lftun
         enzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148541; x=1797753341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KHby/7mQIoszakV1isYcNMFr5Z2RcBmnagCQmJUjFd8=;
        b=dKOD6OAlgP6ul05RnqMjXsdtMI8lwp3fWwnucJVYyDC8XQtbp2Vbc/Iu4kKaveesGe
         cmdNzi9TnnL92Sy9flkcs/p4d7n80+iz4HgzvXVeOd9XkVBkZr8UT6tpxObJWAdtfkSF
         O2pfRcqDoPfsjpHbKU9xU5c3Tk82f8bkpsshn7Q+UX24syWvXbR/LtZZszYfVH4qQuqC
         xbL4IU9PkdMp/f192aWKqq81smKUulHOebaLqk2+1SFOeq7XNmW2xmB/xock54JUN5AC
         5Y45DRIXvDDRIQEwmz6gAaad0tU+jHz2BQiXQ3Y0Z3kSSFR8GsRN1KOXwYu5C4wCdRjd
         pmSQ==
X-Forwarded-Encrypted: i=1; AL+hErEPv4hF/SDUaniflcKEZ8o0Adi1Ihzzv0wyajMhN+ZF6xuUYWtpuSI128eb+aOHeKCxurfDF51Jp1ejbz4u@vger.kernel.org
X-Gm-Message-State: AB4q+uHAJ2d8UfQUFW1jd0fbWrUm0px6OOhOZ7zS/NPNSjcgKzY9pjVN
	hngxr3jhIaxsCjuUAQ38AFL5MhBoOE3cQh2f5008w0DmuLTUxuCETzRDID+lxher46O8TrcmoSB
	4LF5saHMNCY+VMjaIr5Uk8c5nMf1Z6MIYGOaLP7aZQ7wWZDHYwX9G8iqrMFutvoh8hXi2
X-Gm-Gg: AZFdTZdU3BPHdzcT1sz1vWQ2rn5oAuwkZAMHpfTIVuFiJR9D1HN02jZUbnEtArHVjn+
	p/csnnBiX6DCOuZ0VY24KMRipfzOFQwHIdskvhNbVV6iokAs2/V1GJjgKpibZqlqJRAOGlLGns/
	HNgSBoLqxU079XnDBdQUpnKFTS94ymVCbyG5eBUyAPkI2Vm3Fip3X4djRqAp40oU6oXu8mNxL/T
	vZ9Crxx1f4YS8PN9xq0JnL3CtbN4HF9qEQ2mLZDzeaDg8X3NJ2J4fVnkHj3ScCtoPxn7rrmIwuM
	SxEmX8DrKN+5bb5cg82h4C0Codql+7sN4ZeArrmIgGOz1b4w8UYJQQW6vzeGesyaTiDg1xlitaj
	D0Kj8U8RC2S1IlVp5k+mKIHlyTTSor/LWtSG4awYU/gU/ZDuRPRLWsFssNvT3q0GQdtJvPJIEcX
	fUdkTFeMyJhfD8q6BbMRCb8YUs+47D7NqRyN+RLsX5j+4=
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr3852964eec.21.1797148540642;
        Sat, 12 Dec 2026 23:55:40 -0800 (PST)
X-Received: by 2002:a05:7300:6da0:b0:389:abd8:9f74 with SMTP id 5a478bee46e88-389fc946b20mr3852926eec.21.1797148540162;
        Sat, 12 Dec 2026 23:55:40 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:39 -0800 (PST)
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
Subject: [PATCH 10/14] arm64: dts: qcom: nord: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:37 +0800
Message-ID: <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX4D98Jmt74Z0c
 Osy7cYqZTF2SZ8+ICnkLIFdqRO0JIi/MDme7SF+R6RoIJ20+EsV1zK4pn0uQ1Evmp8ZfizVahad
 dITuFy/l42A+nkPsrSHP+NjKwIFdaATd6ITgxh1fZBf5T1Y2yUZoQoBUbd8FOh+pmXdOmU5uiIK
 pQaTs9NuOalOS+uusjymA1Nw03xWEYS20FxLjTaNYEseipDp9/QXsi6q6ZVQpwvqp0DZKoyCFZ6
 Jht8FJVJzXMDZXaxtRlpLRugwwhebBhtSq7IhSsj3nTdufuThg+8QWd6ODCmf3iWkcE4uZMxtZ1
 a7rXbEplBewf/Hq6HjGP7/1mzhzEAX7jp1azG3in5gD21WLoM0Yqv/dcbd43OGuSv4qKHPWJdqD
 gRAwzd53z+6SFawnFY/Z24Qk9oD2Dn4UKjZPEFLcDHDY1NjDto7PkgNt1b1QIMMyEyj4r2N7A4C
 AvCG8mb1b2v4sgDk8hA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX3NWB9dN5W9cR
 JhbboqeWopR1csF1sWa9sYn0MAuy+9jQvGBpkaK6cC0OYXoXRDPLS/9lcG+jCaD/Ga9+E+U0PW5
 0S7cKvlMP9obMjinI2t2gEeruyNCynk=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1e4f7d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=jHUApavneTHbR7v2qAwA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: Dtf7yfyHmLJcTV8BhjtfuYB3nO8zKYvz
X-Proofpoint-GUID: Dtf7yfyHmLJcTV8BhjtfuYB3nO8zKYvz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130031

Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
nodes for context banks 10 and above use decimal unit addresses, e.g.
compute-cb@12 with reg = <12>, which doesn't match the reg value.

Use hex unit addresses and reg values for these nodes. The values are
unchanged, so there is no functional change.

Fixes: dca3e74978c4 ("arm64: dts: qcom: nord: Add support for ADSP and CDSPs")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 64 +++++++++++++++---------------
 1 file changed, 32 insertions(+), 32 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..3bae5438ba0c 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -3155,36 +3155,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x030a 0x0040>,
 							 <&apps_smmu_2 0x034a 0x0040>,
 							 <&apps_smmu_2 0x036a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x030b 0x0040>,
 							 <&apps_smmu_2 0x034b 0x0040>,
 							 <&apps_smmu_2 0x036b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x030c 0x0040>,
 							 <&apps_smmu_2 0x034c 0x0040>,
 							 <&apps_smmu_2 0x036c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x030d 0x0000>,
 							 <&apps_smmu_2 0x034d 0x0020>,
 							 <&apps_smmu_2 0x036d 0x0020>;
@@ -3319,36 +3319,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x070a 0x0040>,
 							 <&apps_smmu_2 0x074a 0x0040>,
 							 <&apps_smmu_2 0x076a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x070b 0x0040>,
 							 <&apps_smmu_2 0x074b 0x0040>,
 							 <&apps_smmu_2 0x076b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x070c 0x0040>,
 							 <&apps_smmu_2 0x074c 0x0040>,
 							 <&apps_smmu_2 0x076c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x070d 0x0000>,
 							 <&apps_smmu_2 0x074d 0x0020>,
 							 <&apps_smmu_2 0x076d 0x0020>;
@@ -3483,36 +3483,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x0b0a 0x0040>,
 							 <&apps_smmu_2 0x0b4a 0x0040>,
 							 <&apps_smmu_2 0x0b6a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x0b0b 0x0040>,
 							 <&apps_smmu_2 0x0b4b 0x0040>,
 							 <&apps_smmu_2 0x0b6b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x0b0c 0x0040>,
 							 <&apps_smmu_2 0x0b4c 0x0040>,
 							 <&apps_smmu_2 0x0b6c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x0b0d 0x0000>,
 							 <&apps_smmu_2 0x0b4d 0x0020>,
 							 <&apps_smmu_2 0x0b6d 0x0020>;
@@ -3647,36 +3647,36 @@ compute-cb@9 {
 						dma-coherent;
 					};
 
-					compute-cb@10 {
+					compute-cb@a {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xa>;
 						iommus = <&apps_smmu_2 0x0f0a 0x0040>,
 							 <&apps_smmu_2 0x0f4a 0x0040>,
 							 <&apps_smmu_2 0x0f6a 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@b {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xb>;
 						iommus = <&apps_smmu_2 0x0f0b 0x0040>,
 							 <&apps_smmu_2 0x0f4b 0x0040>,
 							 <&apps_smmu_2 0x0f6b 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu_2 0x0f0c 0x0040>,
 							 <&apps_smmu_2 0x0f4c 0x0040>,
 							 <&apps_smmu_2 0x0f6c 0x0000>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu_2 0x0f0d 0x0000>,
 							 <&apps_smmu_2 0x0f4d 0x0020>,
 							 <&apps_smmu_2 0x0f6d 0x0020>;
-- 
2.43.0

