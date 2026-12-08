Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720620;
	b=bMgr8WElfjhxuQDfjRWSSlspIOAPDJvfL1k010T7wSo2PqMHUgZS9LpgpTC9VHzfpFvS
	 /Iq/Yi2meLpU9oIdi2dOCZy3g0QAdGM3L40ARYnf8eBLpzK1a4Eq7w67edYjTMRMKHzbS
	 RSVI7IMOhNQakdl/xBhkeDYoX/6B8TOWUCrseuOL/xdsNIO9vA5NR+4yADdChFHjKul4N
	 li4CveDJLQlkieR7/SAyE83Xssv/3pPWzXzKqg43y1CbgGgdzYn4NBWNdmTHpm7j/L1+X
	 6djLJSmPkRyK+VodkoMG5SG06iiV11cumME7JwD0ClHu+qb4OECE4c7QeuQ/2L3gptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720620;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=;
	b=FJlcoCxn9ORXRUmOxJSu8Vo1ZAFiuIsXmMs33fapp6V8+CBiXz2u5lEPX+KO7zdBzthj
	 JuKIHlyxhNugkj72LCGFgIMnCm/MyU17G24oEbAlX1PgFQtfCxA0MHd4UwfNvY5TPpFvG
	 vzJOOLVBmo7/kkhyDuWxF45j4izLAl9uMIm7diYQQ9QWQQBMc+QufFEL32wj+jr+OojnL
	 4EPAhSUVcdxz5h19nxMfoPtQ3DDS2pGB+hEEpY9u0qQlgpu87PDnHKvPK/OepDrCFSImq
	 +Lc1SivWRx1m2Cfhjjut7l3oHZBYE7qFvUj7uzftnU1ZGiAYgVBIOWdj+3EwucZtc8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e4r3wBMl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cq+B6725;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74CF606A68D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 09:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C74CF606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e4r3wBMl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cq+B6725
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87OQjT1432557
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 09:03:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=; b=e4r3wBMlhbizPaEB
	jXs9HlAkHttm1aKige8WnfsYN2T013HFew8dCxMoXU6p7PATiMPag8Oit7mOtkLM
	RJeHBm2W5Li3Gos9kzFag1Kj0ezi/9oKsrhUKE/i9/bX13HhQyWCm6q+ja70cZEi
	SD9Zay4W8Y8oZ38dVZb3PeEuefdSJq6SMz25Wqpe/jvx3AgP8DLxyd58qpldloMC
	NW2wbM5wZUml2TrfxlfokR0JR7uY5twyPg3NITgEEKKHMIidf/T8HJS/HLacUn3D
	ESxNhc733QZKl2Wa5+lCU+j7xLj1ZnJqb7J8HV9K85WWQXbiKJ3gX2wtf/vomZnn
	FNveqA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8ccx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 09:03:39 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e263eb939aso1861648b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 01:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720618; x=1797325418; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=;
        b=Cq+B6725a2p5ky6kz5WwW18MNBIHfXiSEFetcc6u6LkAJPFNZD4PRwvRMG3Oc4NEnI
         h6NFjzsj+WtN65HCnPPDwmRYFk73bwQJs9lz1vpAKlnxP6hnYrxRkuVAMpvbnyEaMXlZ
         UKl6q9/67JH4jtvSTNv+2regiN9FtswnVNxs9hhex4NDIfYxaG5fp9sX+2JWCOBmqi78
         BtptcFNnPLHlC8wRRwmr1V4ph9z8c6Y612WkLrW90K2mXYF1GZ/vr0lUJz4T4EqRltn+
         HV+2RXcJlGpPR0zjGTP4PLWBrTLlr5w7UL3itymhIbAzhubjo64YF8x4Vw1Q2fp2eKzc
         Ar8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720618; x=1797325418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XKmed2yDjv3djinP6jZ7suNSBv5qe5ZoUCNzl7FW2qM=;
        b=x7B0atQH1XPszup0B8U0eWhITY/dRF6Gt78vq3NrDk/vr6O8vHIGlKVlW3keqFnKWo
         tmx+c1qNTL3uLd0CeJE1O7zDceLKPfaOlax/H923MwnHYYT/gRBr/RLZDmwgjKU7TMBj
         valsEnqQXQLdOuSI4+qorbRdJeIwvlVXApxzwYp5Wm5QUmtdWjhPM2+TnaGJKqCiBJhH
         9cIrSLNdOQ2BjIq5hQdIclTWKXJEpv01rOfwlV/yG51y4g+DYaVJISZfADFjy9t9xXCf
         JwIipt3c/dxypkaqEys2fedxmKe1vz6kMcP8TIuZuOlBW9GodiGLcIExIR3OCOYkwhAV
         4i8A==
X-Gm-Message-State: APuU4Z9oDp+CMqXk/iupWTddOrWcfyN4ReRx66q9+v8VTggouGnBAkMC
	Di3vQGeNoCmvWYKDLp6vc0meo9LLi/1AoQ1jCC/el5SQ01+1vuB0OOOMReq8nUOgAYTppnEtTgU
	/7AKAJeNtsrMmZ1FnZ+EnCMYFpvoK2DHvy9AS1j9T0zsAaC9krNLR4zSwN3Vk5+ht14jF
X-Gm-Gg: AZFdTZfkVPRPGQcUg/GMzPe2sbV2g0FRIL6Iirw3OSom7+FjoDe5hnECvG7ozw5FJHg
	yFOUa1TyPKrZ97ZBr9hMk+Cg5V2jCqNH4ADq3JRRMZvHznAOmCqyivwt7JLxiP70VjYbV7rVF0z
	tnzsrXgedpsuUARaUPQNkhAXobwsEOE59dJoP6rIeCLKB3/R9Ig7cYgrm3Yp8o1Nd8o6vOb0e2L
	Sn07GtA6915EsiZwDMeiTjooH0yrRBpCq/2VnhbaBZJy4kfp92AakjguJeoSgEyG5XGRBZUUNPX
	TiI96P1WU2ssEP344vqstDtoKiJEgBLgrS3N8Xeh/khNtjgbOjF6SzupWf69S5oXQ+kywbmfjfU
	9RVfBqOgz2wbIjkUvRjpN53Iry1nx+CyiwMkUug98dGaBvPvofkSA8QA6eGQ221GVkbew5PWUyg
	6uq7Zy
X-Received: by 2002:a05:6a00:909b:b0:8a0:1889:9685 with SMTP id d2e1a72fcca58-8de2d32f87cmr12111914b3a.28.1796720618520;
        Tue, 08 Dec 2026 01:03:38 -0800 (PST)
X-Received: by 2002:a05:6a00:909b:b0:8a0:1889:9685 with SMTP id d2e1a72fcca58-8de2d32f87cmr12111898b3a.28.1796720618100;
        Tue, 08 Dec 2026 01:03:38 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e430b06b43sm622260b3a.41.2026.12.08.01.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:03:37 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 14:33:04 +0530
Subject: [PATCH v3 6/6] arm64: defconfig: Enable OV08X40 camera sensor
 driver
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
Message-Id: <20261208-glymur_camss_dts-v3-6-29cfeb218683@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720581; l=715;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=7ge/ovBe1gU8sW6NidDPfSeLDCnfsrffnmW3okdgrjY=;
 b=Kxvlh+fIofvheGVhi/qXjMM6t7SZbuBBKe1MnYFSMqLkTIfGvtwSGpN80O2koo0RuSpiGg4UH
 FEVmCAQpAueDNPWsr48+9fp0zIskgo6pneyApm24m49spOffuSkYKMR
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX2jiuoWFJ0Xg1
 MzUxEtECt63utxHXtReDrMRjlA0paPUgi5c207qWoVM6WwMvZjZQrMuw6vOX0tfee0bqmgFOu2t
 G1PREkXgL/DI5m80UVCyFUlmwRvWwgk=
X-Proofpoint-GUID: JNgWt32c4QQeGRaFLZgGxLYmg5RmQKvK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXwCKeeOUk8+/+
 STeNW+KteokXAoa6C1HYpz0WGdNm7IpZxS2xCxzjRhkO/4q5+ZfKfav5E5MDzy1Qb3b4fAZtVc2
 dmKtt9ojog/r/lmn71Ef7lpQk0Q1ZEK2Kdba9tR+QRGE4s3eFD0hJkMgXyWiK0C2WB0BViWcG8Y
 ca53bfX6Nxv9K7BcD/foSlg7HqFlqpAmKFR16ZgA82/UcthOFATMbblJkwupsr5jPgHoAsHVl40
 rYlBy5pH0voTGn61r9CgPS/9pL9TwieooZi0eulCXMXVBNhl5uo6YxVBnDitklgzn6DpOJwr3oR
 6J8iEc+Ln0j0JlaOWEkwcrvpg1tAMfMBxr+7ZJYe5SsJSr5lwJ5L8t9qFbstqkQNmzrItmNO9NF
 17R05lVHlR4FSZBy36LAWLO5mZ6HGKiv2cawwEzTLpU2Q94xcu3JIE7G/G5mTZxCf7Z5z976GOU
 OFapaVESRpl2rVBgasA==
X-Proofpoint-ORIG-GUID: JNgWt32c4QQeGRaFLZgGxLYmg5RmQKvK
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17c7eb cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=WSFeanDOTqpEkpu4Xu4A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

Enable the OV08X40 driver, which is used as the camera sensor on the
Qualcomm Glymur CRD.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7fe4d9ebb380ba4273deb13519f61..ee66420c5753ff9968621918307c2517a14a7086 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -970,6 +970,7 @@ CONFIG_VIDEO_TI_J721E_CSI2RX=m
 CONFIG_VIDEO_HANTRO=m
 CONFIG_VIDEO_IMX219=m
 CONFIG_VIDEO_IMX412=m
+CONFIG_VIDEO_OV08X40=m
 CONFIG_VIDEO_OV5640=m
 CONFIG_VIDEO_OV5645=m
 CONFIG_VIDEO_S5KJN1=m

-- 
2.34.1

