Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148518;
	b=f+Iec/0JlCFIsoCSZ2AqZAf62pgaUYvqOaAzrsCxzQw/IbunQcEHDegYLWawrKrhIKuj
	 ZvXoyD5xAf9iXyg14aGIUPtgp/+2SFpDUbztj1wgHAMBmzWY5JPHPzdZgDwHxizsVufq8
	 mg0DwyxIHP/CKUPL7vR5gesYT4kvQ56tjBtc7yVHTN0GrEwxzEGCCOH+HweR2W8N9JNbE
	 iG+dghZPnn99fXklGNnbZCzZ4QbZ57zzlxIpEAifsAYQPCcnHNliCwb6akr4LOwLtflvZ
	 M5FEKx4nW/kyorvCTE47tGrYICb2KR6zVxeM1tQMbCct224vYMrfUM/2vHrTWlg4ZRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9/7y35Up7yLozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=;
	b=SAu6qfWOSKEBxcKYH2V0nEGumX4rTLrtslviGLX/TMUDDvt7ztZM+x/wn8pD8x58AT+Z
	 W4bk6aeTYZhh2mK4aNs02wxp06bLItZeL1e+gM8D6T93CxzAwfp2L4sKvRurPM0px4I46
	 j3+bk/y6QEAIIBmQick9Wj59rVstxGO9jj4N4Mu0EHkSo7NnzlyJIbitcomdsXYi1oq1k
	 P6CdZxboAejgPG6qquvW7GvwAFeIrIRbOznaN38SGEppEmcCtTfphD0vwyKjDNITj3O0j
	 zrhLtJK0W2b0YvPK4FtOJDMOcNHBVtcaYSJPg/vBpHCzjUqsbww0me9n5Y9h8Sm5rSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OD+fRs7v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fh7Vm9Tm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585B5606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585B5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OD+fRs7v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fh7Vm9Tm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaT02826195
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9/7y35Up7yL
	ozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=; b=OD+fRs7vTl49llnl/CnIl/+twgh
	fFmBtA4BjlEl1OerX8mMGlkwD1hENTIqNN+Qslru5AXDT8am+JFiAChyZ6aPbR0Z
	wdHIBg12XRGzM/xwUeHcedxUstvM9Kyt3pz/HPVC4OVf2WBIdhLMjnSEVHdw6y8g
	0CbEC9M/m1F+EnMD0iDhRU2Xi3lvZK5KawXMzsaQyHTggC3cw8SQEzFmZFMX3q31
	Sj6QBdeBbxzgVfryV8fMEntQVui6D+M+NSqoJ7k3OVeMC5eMeWBJUWTMhe8XAkEm
	6jocr8DpJQ/efvYk1LN5qa1kUGNoJJPhHpiey8UQaEvoWfzEB3DK60iQS2A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfha9yr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:17 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38531c1a566so7285026eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148516; x=1797753316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/7y35Up7yLozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=;
        b=Fh7Vm9Tm593zlM3qrzGFw/muFrTleIMlnXOQzwNr1SkRTJHkmYtsQZwJT9IuXn+Kdh
         47eKcz5AHBRXx1yY9fnXyGMggTHQW0Kh72R3fW7b5NyxJ0kyzM/X8vNo7Ub4/M3Jjd/2
         Ac252VtPDSbd+XsJhEnOWj7SiY1cxaESVzvgXMPiUSPqzOWlrJPJ+vZ53rJzL2vga8RF
         cHjSadPLcwif5MzYodqmQTxbGPsPB+duQmWFC+mCwprUjFctjsjIBmD38NIy+cpHH21X
         EC3jI1xuAEIFhnR/0eNnJECHcjUcHKcY/0HRFxiBTYdoXuWLUGIPa+YrGOkZD0uwV4+7
         0I5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148516; x=1797753316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9/7y35Up7yLozIR4ckLgd8NAqHImLD+7PR2AFkgfXIM=;
        b=qPDLKAY3Q5IIOwA+d4F7B3eQ51YZHPzYDytdNQVBVvCioozdkSAJy3/qhBK060njiY
         ndcKVLf/5NfKXFbvQIp9Yy2Ivuc5Fb+bKvrrX/NEobIK3mybOuBst01kmSgD5tBeI/zS
         sPuB51FZ/bccGoEn/Ygw5WlEkX6tNhB9hL9UZtHLaN6eWZGOBMxI7s7JNEKjC1ZrdvQ+
         WNbvcaWb+PVwr5sBFn85ITNl1X412RhDUG+MXO67XxRdTLMENwpynCADatNW71872gEJ
         F1OlMg8ziK4o2tU3b9uzU4I/umTpxg2PTxBvO0O/62ht/tYkYH46htxVHyQ/ffgYs7jf
         6PSg==
X-Forwarded-Encrypted: i=1; AL+hErGNJMCmiAYn8B4V+xbDPDqED5wvJ6q+RMpMCwZ5pbElFqwVAh+ErvW1WbdqV+IDVKvq1J1/uQxN53H7XKx3@vger.kernel.org
X-Gm-Message-State: AB4q+uHMJF3Rum7zSY5Z1Tukc+G7jBKwJav+Fd29n0e89CGHnyLvK2fS
	wLLwsm3wXIpJpObIm6uKU/r3655fk6mjoKqyEgxPbfE10BeDUVQfU4y7DUhInYt+x3Uxl7XgH0A
	F92AMZkS+xB41UIYnC4tlitlViPz7xYIc3Uoz7fMEHd6i8AKKHce4bOsTJcfvx8/rePBa
X-Gm-Gg: AZFdTZdiO49QHJur4TNj1aKDtXSzfUbTtAAuwx4oA1KqtPMGi5vKfDuQotFDbeUlP0L
	OIw7tucFZnhGrK6czpFs1uL+PMIyumUkPyDv61P+wRQBE3Vq6AtSlPEt3FDdWF0GNsvkvVqEWWC
	/Jpa6l0WMbiCIAGLpfA7qFykt+TB3jMlvM3nKtioJjBFViu97Ij6DjLOIq/Tuv+0MgooeStqIJa
	RpzeNs5UUfJ6qW3w9CPD119MBWDhSJ5Vvqfn1djr+wynSIiRZ2CC1yp0f71Gv0SE3qeTtrxy0RI
	cNmNU06dF+uXBzs+u93lfaFll8IEuU4jiGuiRKKJfkYIiYf5tsaUAavX/JJaTY40THZ0+cPzz4C
	jVOOCtjNcadAEfj2auHMcNuTMWHRUQGrqRVAzAu+PCkThYr3WxtMBql3IEyWPcf5iDU2RuKuAVD
	71BMMyBWr5pPw3zTTAByh3JbOdbzdWPnXTznsC1OSaNQk=
X-Received: by 2002:a05:7300:7496:b0:386:a520:1029 with SMTP id 5a478bee46e88-389fc909d63mr3710664eec.9.1797148516315;
        Sat, 12 Dec 2026 23:55:16 -0800 (PST)
X-Received: by 2002:a05:7300:7496:b0:386:a520:1029 with SMTP id 5a478bee46e88-389fc909d63mr3710623eec.9.1797148515759;
        Sat, 12 Dec 2026 23:55:15 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:15 -0800 (PST)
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
Subject: [PATCH 03/14] arm64: dts: qcom: eliza: Use hex for fastrpc compute-cb unit addresses
Date: Sun, 13 Dec 2026 15:54:30 +0800
Message-ID: <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX1/5XaxyGMy12
 mmBtc5yFSidz8vnjTZjeAtzL+HJAK3lJN5LlTqvYcxw+v7oIZEx4AP3BXCVyEY117NqvYTBW2zq
 7uEjDtV6DQYHa10SosVauWOQ1myfevunwzvRHFgUrJdTTX/cD3tWjfVK4CLjc5Qd8UEp+0mop0e
 zzpjm1R9gGJ6fbI8z/CGdkhkOz+q2ybNhlvd/SM2zRqDCQl/JdgbPfCkJhHLRLOcm76a7YD/7Wr
 NKElFvU09QIsC8RG+5tmfS8iFvUE6KhbgRMPmKE6/tf0jgABYSKW/3A5YMDPbihimulvvWy+RGo
 NvTNjhPtWeAD35WplOd9hfvASGwDYHp3H2woGg0JdAecHbMc76Aj8T1zebjT5M/Twz7E3xCVIe0
 YgJDrlyKS3XThP9vjCk/o/kMWdS3ONq9PYe+NvDQHaMU2z7ycl8GNqh899s3TF05nKNyPMEpgB1
 vkqZ19W2aXflCv01aaA==
X-Proofpoint-GUID: ZesOpwwzdt1hl9tJA1oAkh6iOzihg13c
X-Proofpoint-ORIG-GUID: ZesOpwwzdt1hl9tJA1oAkh6iOzihg13c
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1e4f65 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=ceV2m8Mvgc-PLQ0lKt4A:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX6ytwR+fEBBm6
 k/itZRjMSobFdIowNeR90fqINTO6Y3JK9V/LL551n6EnbDUBbB0TMHsqM8RLKb/X5KmMODnjrQr
 IBMLI3vPkzi+xaj0kpnwKJHjauyKyR4=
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

Fixes: 12d7f2067e9b ("arm64: dts: qcom: eliza: Add FastRPC support")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..d049c7e92364 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -4715,23 +4715,23 @@ compute-cb@8 {
 
 					/* note: secure cb9 in downstream */
 
-					compute-cb@12 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x0c0c 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x0c0d 0x0>;
 						dma-coherent;
 					};
 
-					compute-cb@14 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x0c0e 0x0>;
 						dma-coherent;
 					};
-- 
2.43.0

