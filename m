Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148535;
	b=tqe8MgbRhAb0mXK9piA/WDqMGgzzsWm+c8BLlA+s94mhkpN3oGD10ypepuY4wRHPt6K6
	 qQ3AP+90NbEQGlcm+67BHeyfQlzwzsZz+fhnWnCoaZmxMhAGXYU8DtUduVaT6FQhmktjd
	 91VKgss9EJj9aRpbVLSF+1LDZ1tqK3AKik7mk3m+vQAysjeXdMbXmO9G1KqqVVtTOTUlx
	 fFR3I8qvlQDRZKRuMnYXLBGxkI3nBxxs5KxdWbdzuIA5xu8eZ33axJfh57517Z1TTwXSp
	 1sTzYrdoJbUXCF9/aQxBkkfXutHaWyAfdLr0N/pYYiE0KhOsEmyTTx5StEZZJzbeC+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148535;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2LsojZCabplztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=;
	b=2kooGmXJqbQ5EKCqfKmmNqWJpxdosUGPkbwiHWjvJw8C09cS0/kKSd86uCO4ZeWOtici
	 ecR/wZ2+ACST+6vYLC2c+Mps3EcKcQGubpyzJ8XIesVFqSQA9tnlc//DocF9aEYL4EHBf
	 kXshmD3RQhujamJskKF6U82zi56aPSCxHHgkyZ4F1E6Swv46p80nqw808X6LH09D46Pf/
	 +utiJzqtn7PHBVwSpa/DwekD+g0+rB/p5rpM2fhPvOj1cKF9ZvDqAr2ttyf0aJCKISMbc
	 rUKZnXzaa3pfGqc7nDkhPs6WGtRuZq1ORfqxwpO+AZgUKFQcRrZPjt4SY3b4fZfRyDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpSrMy4m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsMj69A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1978606A682
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1978606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpSrMy4m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsMj69A
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbOTK2192451
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2LsojZCabpl
	ztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=; b=jpSrMy4mmZEQh2hLMrYKXy/XqTu
	EHV+qu0GAhRRU7ksRYc1LiWu3NCH+LRxVuTXJMn4OZIfJvIyUBjUGwIHyVTEs2r7
	JgIvW/xcpw3xEwpTL6oLaO+dnDvys9elgU5E9TRNFhyXtVcfbyDkHeCxnrOjYhg6
	ftrfsgpSfgpIf6bd0wvLSnG1Lb5rMGR3jV5kYJP7t4Nbe21v2K60PwQ7M1DBfwWT
	U8huNx7OuJdjbOCf183e3BjWxfPcpN12K9Gdm4pcHKn8M38ksrqb4FpwWXCp7yA3
	4m+sdTlHj7U881QQW/GsK767yNApbGaD6z3o6mEpjDFw046g/rvYpOzMPAA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq28b2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:34 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a65fca25so3220253eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148534; x=1797753334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2LsojZCabplztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=;
        b=czsMj69AEDjN7OfWa4vmtfvpOLylTSyvCRjv/h/1WLCNR6NRB6HWTt1C7RzfDqEhyr
         evezoyvo+9hGH459Uk2kk3def9Z0YH/oiXK1hQmO70QonbMp1VwZ8/mnILc0uQ2dsZ/W
         XBw6TophaNaV9HaOwyFdja7mbFut+nYwE2vnITVjbzyQZ9qNtA3RKERGSg0ogsUZhboP
         WMNb482opZynF3GBQSX/XcW4gf/JYht0wZEmXQsBY4fQaOQT4ZiJ8MuCkG5nTr5UhT3y
         +FnTBzunmEFrrxOD6OhL+Meg60kayeaJUFtlB0W+MlnQQHw+FWqKpBSW+EixW7ho4xXT
         xf+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148534; x=1797753334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2LsojZCabplztV3qYZfG4aa/iYOFgd4cB0K/bHyixLA=;
        b=vfgH8ewKPJbOkr3f8H25HjYmYvjWn65xTTvMqqkHhifXz8Aj2Dzaz7dCMfR+Az45OA
         KdJQir/pcALUywOZsYS7L6M/nkb4mQg6qvPeAiIRh5vor6gIVnwqScaWd0SQT+bDjzTv
         vm0CL7W103d8G7fckhTLHeCfaAFtVxyp8lsD12mGUALu6TsWDP6cKYaBxqqzMTwiU4aF
         Xr4l/BRkbuUNmcIJbnK2Y/Tr1uF2kicmnU9HCsozPV/4C2DRu5jcj2F61qi/hjgr7e5x
         /tDCU5SXlU+N5hKvalYFDOz61KZ608ZxqA8ZD1+m4AjW2YCtIG1XcMLR91fHggBwjKdO
         CoMw==
X-Forwarded-Encrypted: i=1; AL+hErG3aCU5ZljGRk+B7UpKNWYDKlIxZ9R+jk2oDRNkT2Ix0fUyu/PUDHr0p8ngd6oCHkxd+dmz3uPrPbKu3tIw@vger.kernel.org
X-Gm-Message-State: AB4q+uHLKJR872xNgjDR8T1zqRPuijIeCZSNB/UBtTIaUHXRQQN1awmF
	hRzNmvDyOKR/2TYdC9iZNtJA+UOye2CRc8jLD+9wbuLvjDPMfcRNE/jDBGd2qDbp+2EBX2r219m
	rTHnlmtPHGFMcXG1K/d+C3zXKL7nbxZzvC21x2Fd2tsdTc1ONY8HZ+L8gfo4ZGEMGBbg/
X-Gm-Gg: AZFdTZfkdN0DomQV8rXtgMfdt6OQySt1/YNv0eUxvvoOsbsWs/Oopli7th0Gz1FL0Aa
	56HmLL492yYvZGeeI+ooFw3FbPjstHpktJG2enVi6In2ynhrcB2zBbPFzeovzbj8Xi/9xO34Kr2
	h+oAxQGOGZyFLM4n33hzbTonlKfoFKlFoN2H3ptoKuADpO4Xj7bTkdYDZX6irmYvDx+u8tklq8G
	ruqXPM3xlLGbVa25yY9koSe44OJWRkJ+2sFiu8woRD3RuEsEizuAtMrsCbIBKDj94jFiIKP4T+J
	t4vPWMFQk5FT78szKY2p+U7Q03rwCtb+iVVRlnE3MJXAs9j4UIDBX5y6/Dju1PzatkxgOHk8ihH
	emz+aehdaJtgCDrSBkcCf9rPHk6ofwcpfF5b4lquetNvI19cwnEVu6Bmw3Is2oP7WQyYtV1hzKa
	7ZRHNJLNdx14EfrNK3/fwYSrwf+pVAaLy/0vO+X13s1nk=
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3336440eec.9.1797148533558;
        Sat, 12 Dec 2026 23:55:33 -0800 (PST)
X-Received: by 2002:a05:7300:6417:b0:386:3e56:d039 with SMTP id 5a478bee46e88-389fc90cbecmr3336427eec.9.1797148533105;
        Sat, 12 Dec 2026 23:55:33 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:32 -0800 (PST)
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
Subject: [PATCH 08/14] arm64: dts: qcom: maili: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:35 +0800
Message-ID: <20261213075441.37369-9-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX9NuPhxacj3jM
 qqwoe0BPbe3+rpH19Mpxbbb8Mv79myXSJMc824U91IuHnjh1ULXkdgyWgG6TlJJutPQIPwKsrQ8
 ADffA0tU6nTJbvJOCvJ5vlzA/gNV7H85gPbq4msAuFVsdgAytkd4o3Q+sHCfIO5TAKmEl9MWsD5
 4WxJ12akLb7NpmzTprYFQYbGzYKZ3hBQnkn8qVCfE00LfLBtTsBpMdb7EepoEnSsKLKIvwvs/U6
 cImBAaTsHYxd2Ch7Hko8DNyGjgeGIlt/uENcdXLscqW6/VKQtQwhasF8/BvCsG+lU9Kz4QCY/O7
 JDJhm9E14pm5N+n47nk9wFmcq+Joz76Ysy+8dc/wTSWztW2am5GJoN5LbIC0lI/O7YRSHV2cvfe
 jijcHfByZ9iXNf4tAQ5rlrTdmHYGtT+7hVEjmXlJI9RjZKgBgPmZt/d3AcC0AZsj+Ga5pM7ByxB
 ZqX1FuZ8DR7I9obrK4A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfXwS4WdSkgCuR6
 clSOCUHOi6/oDx1TmjJsvfyrv+dA65O5ERqvOmj6uUYyzEXCTZjjtM1uVtnCwTUM6+EmF6tNZE+
 o0N/M+D14mMN1Z8tlaZQ38/wfsv+Y+M=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1e4f76 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=aHFiEdbgmIEx3UihjnYA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: ZseKSfO-ABc9r28i7572pcFDyiikm7gU
X-Proofpoint-GUID: ZseKSfO-ABc9r28i7572pcFDyiikm7gU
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

Fixes: ba8ab2e12f9d ("arm64: dts: qcom: Introduce Maili SoC")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 081cf052c77a..b67a9d14981e 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -5725,9 +5725,9 @@ compute-cb@8 {
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 
 						iommus = <&apps_smmu 0x080c 0x40>,
 							 <&apps_smmu 0x15cc 0x0>;
-- 
2.43.0

