Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693072;
	b=CkhcVroZDnuCbwy5AQA4UnLkLpzeC8aC9yjihDMoaYD9gDzJN1M3niO+SPikEHcHSp93
	 MtZyzdt/NsI2SzJES0IoMC6AuFd5JNq5vy9iFrcB4X5goT0TgYJ5lXF/5l3YCNiKo2PNX
	 fNAxHUHKA1yAMBPfX2fyt7GEi/nVJ2GiuNl/+pKVwr30HH8dx9l7fSQufB6/fnaavuyuP
	 0GL3fCuFX9tjrz4S/ZO4MGChviQr9ZvAfkNqWJ+ZUdSLinAz7o0Hfieky0t7W1cEG6U+1
	 8O6q4OjL67HdD3n72Jwld4XjPSsO37mcZKZ7qvXgm6w+E25LDvCbUYwKD8R9/1jxo3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K3UnRnPgHMgd51v1AGd+sftDAFgUK7vPN/EPaagGx/M=;
	b=xY/9zMyEiBJKuSoJ1VsjtmZ1mHYoHJYjciqyplVFtVd0Zv62mJP/s8wWakZp1Qrcng/C
	 8nn0azscj5L5S+zdaEqUDNwL63go1fjneFgznlKO5hSiJ8Lfvo1SJxH/8CLlqigTdGbwx
	 FsApiLoimEldMI3i/PqnwpRbhs5RjltnM+lzDb2erErqSUsgB64ghnbLTAWOLHLduxUFW
	 cnnIz5659fQTXZThL8g5ocWQUxkgId4ubR2YK2qJV//Obw3bTwCg/4zJi8A9wAM6jEu8M
	 +9qfBi52XfiQyiJY0XrIKTluOccqzWSgxNmvVoIDFenUXZcVKH4GTVfi8hWqPWrsdkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBxEQbvK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jD3FaAPV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25D30606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25D30606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBxEQbvK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jD3FaAPV
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26t9O1650528
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K3UnRnPgHMgd51v1AGd+sftDAFgUK7vPN/EPaagGx/M=; b=ZBxEQbvKUvH7RrM1
	mH2IXhPvWEdgJMmljCd6ZVT3w8DHb11kmfFKajJc9OspzJ2NiV0nmAEARk1oQhHA
	mdyNH4Px+AW0YIV3NjrzbHZlwfClCZV3g3brkk7O4n8jl4ceD9wDtHGVezBqNPXF
	xL+JruuLFga5KtTtRhtEfY3dhQ3T/wam0zX2BW8R9EkPv+V8vFwdTD1M+oiouyrc
	XKf+7PzHqco+5rKHjJXrZdkltAv/yPcltJ7W8K1dBxfeRIL+L8WBRKLxZPE9HGxs
	1KHwT00aQMwk4+VFS0vSrbL7CiQTcCw1WpQqinMz8q/LPDj3w3ZnQczdPvltKrkg
	S4/05Q==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqrfum-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:57:51 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce46c12f1b5so4687296a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 20:57:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798693071; x=1799297871; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K3UnRnPgHMgd51v1AGd+sftDAFgUK7vPN/EPaagGx/M=;
        b=jD3FaAPVkIRjf5VAAbDjmP6Vdno/jhryzMpB86ol//XQUlHwS0M+Z6FNl5Snd3U2rg
         /Q9OZvnE0qm7XLjMDFy02ggJBj367wJEpSciFcl1xRT5FwItEmK/k8w8HQwxHmcEYAOO
         TPa849xrqC1R5jqhUh/k7CRdm5Q8FAotQqOdgz9fht/TIS6uFczFXWZSpv3ZQC4rQyj3
         aIbBZfIzZYfX+GjILTY0jeo6G2E5QLTra4LjESCCVNr8YbN79pJR9AFpbYHNF8B3UDGT
         74VMnKrdzIouJRmrdleiQ7TnIiyMUXyAYZPTxrlbW1p5Z20jwLHUM0u3gU3XkTQdUE1j
         XGew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693071; x=1799297871;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K3UnRnPgHMgd51v1AGd+sftDAFgUK7vPN/EPaagGx/M=;
        b=Nlff1NtUrdJtSBM93KOpkzdb45VgRoyKuZ95NxkdasvG39KHH4hkR/DsSzD+48mwHk
         oq+O48kVss8qhUxkTCyu2baITpEqk/PN8J/g/4WFfdD4XFp/PhdQObuP3noin9yHdKLe
         ofnXvMXhw52ExyQVA2W3LjKTfVIgESsyDX4OlCB4rdm1iMwJzvnxO56yus2n1uiaR2cG
         RWQXVU3LYShPa5XWfKxTUN8MgcG1lw2VAzpGvXvkVR/ElZlArGA1/OGpxsgZcisnusmr
         Q4rgIqdy8KDQTAnQguFsr0DpxpOvmSMTXbHE7OvvXWGTML41N7xQdfwV1AGojtSaqIfT
         iAFg==
X-Gm-Message-State: AB4q+uHiM07+V8mTPqq+arSJQBX6WCOYpUAYoPQoLIm38EtmMut/aFA2
	ko7wmv+Su5Sdf+PJg0WSKPPvTVgKJ6qZe4FZR9yfr9JkEgZlG3xqcwEUwwvHpM5UTQ/TfxWon4v
	XqoOI1iIjT6fzvKrk40ihZc3ZGHVg19/biJ1fyfMFS5SKCMoA7drCZgsWHU/wV1pOipE2
X-Gm-Gg: AZFdTZdKLF4vg1TqfGXxAmZ32ZW+yUS9yinllUSXJKp2oPlsSGnDjCMzxsDiZKePmSU
	8m+JhPo58rHrbpfZBILsKLnQjSrk6CbVHsPnIwLDM37dwhiKJqAPYew1WPG2GYK786VByIuyn1a
	RZpow1VSDsbl0BfdJ9RYQF0y3Ong65Wsl+Y2Zd9tlT4OT06X5Pih1VFNY3fxZ409vqlbrQer73V
	cVR2BNNCNIB4bAnZjtMrF8GKuNJo9vf2NjkivCH7CncGIofzMVNC6SxTzQiohQgsaMbI7QzzEW3
	NW6ep2EEB2bL9fpzkfHKGuW3yzxtoQmKDQdMxEyZ8n268dXBMJTgqpdCVXpb9U5OsZhnnFdnzpn
	J6ItOeVnXWWujE5rCX3cvc1xEzoZpkCuz4xgFD3Qc1ZaAN8LYxXpmjD8vfoDEA6F8+M7pr4j4Fd
	h8fBvgb6Dx
X-Received: by 2002:a17:90b:56c4:b0:3bb:f927:d8a5 with SMTP id 98e67ed59e1d1-3bbf927da8dmr18765184a91.3.1798693070657;
        Wed, 30 Dec 2026 20:57:50 -0800 (PST)
X-Received: by 2002:a17:90b:56c4:b0:3bb:f927:d8a5 with SMTP id 98e67ed59e1d1-3bbf927da8dmr18765174a91.3.1798693070208;
        Wed, 30 Dec 2026 20:57:50 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:57:49 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:26:32 +0530
Subject: [PATCH 10/10] arm64: dts: qcom: nord-ride-embedded: Enable GPUs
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
Message-Id: <20261231-nord-gpu-2-v1-10-e21650131973@oss.qualcomm.com>
References: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=1101;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=UNNFVS7H9mSrhO+CeHPTHeoZ+HJTZpx/LErWxey4Gag=;
 b=XOP9TbdnO/ZhAyrD9LUyAEjzgcREAFbklmgYGlPI1ilvJ/c2wS8fx4AyrQ/7QODnHLmARIWW4
 ZuyFx7vYrwqB56vhbyLxD4xWM2OkwqU5CKFzxjqoDO6AoXooIl+N/A+
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-GUID: FM82boeA4Xne85oM6hRP1-O4gsZmpOS_
X-Proofpoint-ORIG-GUID: FM82boeA4Xne85oM6hRP1-O4gsZmpOS_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX6v6ruTgJ8hdl
 VwwXRKPfeuPJCnEmz6fyakVfLxQqLEeuYMLvcwzxx51wxariABTZK0pnCqyoy5oabaTaGw2JnE4
 Gq2t/gvURN3UUtAvATyTMRXq+ysRLcw=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b35e0cf cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=doS3iEISOceegCkkCwMA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfX+5DYJSte1esS
 Md7ni5su+n4gkkcr/SSGSQI1NhWsEhvUpTta5qT/on9D/IpBK6oe5xRDSDSV9SJAf60YY1ES/5y
 xnQerDKtkflQKGfbWThD/lCnkr8yfLAqAVfJbt5jiL8rHcjpWGEYwN9j9+vhI9vZgCqC9msOJlu
 +E5Tq1bov6P65F6MXzxUuiKSO5aTV8xUMqYjHo3/JzPY6Ug3TH1EGX7xYAQYMwWvZyJtiVTQ/3A
 YQeGpLN7COieUo/nbiiij6gakUMbENt74MfP+1yY5/jA2SrZTgpthnUxo7qlrvPvNhK+L/VrcoB
 U83YaozfJoFVmPVUaoQus10qMQENI5Qr4Wrpg9Ckk5fKDd+OAlBSgWQoNWKj9dLMD3OzNsGVFW8
 a93Z1Ob0d+rBmWs2mMr87/ESQLCJJvp923Nd4ooOFdlJq4cWMZrn4xgGcNbcIideafLW+9tDFiP
 I9HwatEHeHH3Ia0+SMg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310019

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Enable both GPUs (A735 & A753) and its GMU on the Nord Ride Embedded board
and provide the zap shader firmware path.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..e5819e2b0495 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -622,6 +622,30 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&gmu_0 {
+	status = "okay";
+};
+
+&gmu_1 {
+	status = "okay";
+};
+
+&gpu_0 {
+	status = "okay";
+};
+
+&gpu_0_zap_shader {
+	firmware-name = "qcom/nord/gen71300_zap.mbn";
+};
+
+&gpu_1 {
+	status = "okay";
+};
+
+&gpu_1_zap_shader {
+	firmware-name = "qcom/nord/gen71600_zap.mbn";
+};
+
 &pcie_phy {
 	vdda-phy-a-supply = <&vreg_l6a_1p2>;
 	vdda-phy-b-supply = <&vreg_l4a_1p2>;

-- 
2.55.0

