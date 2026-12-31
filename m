Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676259;
	b=Qifp4Os/93nse7R28qn3C2YuFW8Rf2AP2gQE2CfOHzlKvxBTjTlvyD9bdo5G+RdESg9B
	 v+Cf2zEtySeUo19bpZwZMikTLDrvAQn1E9zGrxPYT7swHoN2/gEpBpx5sa9m7VpASJ8SN
	 0OLZLaCLRltVHj+GTRkJ/O6DeS6QLVE4caX6K8Xk5b5XiXLb9/2qq3iftLRdvJqj6xUMt
	 OfihOZk0z2/UWvnUGsBeuVvgmR5VjMiIIErqYaty78w4l7L7E1r6kQtgQFJ+6bqf6llG2
	 My4rlkjcY1pumwwhkHQfneHEq5K6JG9GuQVRsZKasemXMkZuy1Z6Zulm9hj+IPMeN2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=;
	b=Ftrj95wqrwVs56K7xiaqIMTI8iIVUtFMtNgm/+lqP7vklqKoeWtAW+Vg3YQPGeBN0fY4
	 /m9UyLIXgqJHXqEC6GUzx6yidctghxwcmrLN3cDHNsZZo6cnRKB7Ksqt3H6gF0rAErfqE
	 oVY9+Uuw6x4kvw3P/7uA6MmRdR5So4j/0Fv4tN07hJucnTmUs6p6GCJ8ZNbCCnl8rhg3B
	 7UUiykS+GDSuALXiKaWGv3f4l48zSmUbsVLBtqvuAa0vWdDaI3WqcB4ewrjj3Sx61uo6P
	 iD0MCMHEguLSwhOJI+PGF1xRrrwzWsv/9Jr/J8EdPVtX1S2tvuYvrjnfLgUEFaYctOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="RfJ96x/H";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D6AhKOWc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB64606A68B
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB64606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RfJ96x/H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D6AhKOWc
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIuKCx3100357
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:17:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=; b=RfJ96x/HfyTIJowu
	cZtNHUv4+jDZWrWkDeo5VF3QGysWw0LJmKuXIuAoT2i9TX8fK/pENVp0fXpIEgwX
	Tud5uYiLUn60ireQhyIEICvWWBP4w5qc6LcEi1H38VdpQqZYe2ZUb8wS5UC/gWG4
	+3dYrIxKICA75bNjGEYplYKRsOvMZzpK4k55RRsUfESoagoQCYcbpGQnk5M4BRVs
	63xtJQjhPrDlulBB8cfljs2Fn7UNsgU81H2IDbeC360egFylCHz5S7DS/koiV4tT
	p781sZi5oRwdHRsk1GScZsQGPRFJEgFB3jtMomJ1fYJ+GnY6RsBVhAfwuHHeJcXt
	e889ZQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa4384a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 00:17:38 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so5691269a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:17:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798676257; x=1799281057; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=;
        b=D6AhKOWcBFmvZQC4xPn/pQ1IfsQQy51AGpQ1W3LX/2s3S8GjT3jeXQ5vraPX5+np+h
         fNTvUg+kmDb2yXbvxtEfpvTdVyH1u0qJoCR1u/t7+Aw6QIz0veSdYcPPd1mnVOMwcZwg
         I9IdEJw/MtlZGKe5z/Q4zVDf51RwkBVkLbqRTWSsud5pqoDurNw5FHv9c//ZCLaCsNz9
         Dg+8KmpmAUBH5mhBPZU3Ndx/ty+SRQ8mpwA5SCDl8A5qqWaL3oJS2OA2pjitoEeHosRo
         EumhddfMTVP351neu4f/6BR6OLxiGOvslMsXsup7JO18hwV645CQCliFlZ8FtF9W7lRK
         aD3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798676257; x=1799281057;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=egr6z/LC1FCqQ3vyuO5yCREKp2XPetTfH4QRdCvl4V0=;
        b=KuYotU1c9Cx/z5fdOUisq8gS5Mj4PGGWA0a+h/Oes3b2kLOPpanOzrllFXMeTyKyb/
         8OC51P6W9NvWTusO2VUYcgDY3cASa6tfGZFRuLW/gIzPd1fd1hbG0ChyK5XCysvevQ8W
         FPNdhAc3Khs2GCdkoPtHlSTXlROo1TvYKzTvGZKfEHDPOPJLJ6KnDX/h34K1wfhWTlm5
         I0tWU6vnjX1IEmAVRG6GUEIFKoqgaB6lNBfD9HMnhYyV6U0ND+SACK9LPlFZilRnpgui
         gfabgBRYLyuLL26IMEjvB0txAxDJj7m0NuO+BvqnWfwt2RdsnySKXoTb8M7x5s94rreS
         W0hw==
X-Gm-Message-State: AB4q+uFC1rXU2sU07e95i5NZluO2ItJPWF8ZH6Bx3pLss4k+bQ/FN4p4
	VIFQUblD4aum9Ow06HXjsGCFfErHP1R6GhcthqIOyw9WtU/NmP1GU/SjmkEMbnXmXlE/iDi4uhM
	s8bS7afdkHQqfkGZW6hU8N8rUS/qynfdp7zpWrcaBqQq9kTfVSAPCftXHzo4Gt6e6z7U9
X-Gm-Gg: AZFdTZf2I26bScPCAJJ1HozT2VVcfvgRhjJa5rJ931DxW+VfwFdj8R8kNyIgXdAuSuz
	x8YKkID8p/caNWSDsYQ2AfND8B5yAWkWvi+5i+CsSHqI/lAGU3kv+uPKEj2iz32naYDGXkhDwKe
	Kzlcs55K3yhebyCq4zP0BWsxkIAcuHHxcvfdy5H4vgX/uIBKcgH3EodF9Vxf2jdPdeOIJgaH72j
	cGXlPMm9VTtAEWntkOOf/DunEyuR/2JYM5obV8sd9CmA+nnLFRdxVuUzs1+O3X+QRN4KIX8Xm3c
	YhQA/XAtUVieC9dKjVcGdwkagdCHOBaXZqRG47Ap9ogI+OwxB31udlEFZTIvd0/yVgE3teEFs8G
	8i5ReleFUv36XraDikPnrzCnLJFR5N3qsP0ltN7xCCjcwO3yxuVjxRgX5MXf347fJJ1WjQ8z844
	+pZqwDiCe/
X-Received: by 2002:a05:6a21:3b8d:b0:42b:77fc:b9d2 with SMTP id adf61e73a8af0-430dabf255bmr25135835637.6.1798676257039;
        Wed, 30 Dec 2026 16:17:37 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8d:b0:42b:77fc:b9d2 with SMTP id adf61e73a8af0-430dabf255bmr25135818637.6.1798676256571;
        Wed, 30 Dec 2026 16:17:36 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4bff3d33esm975318a12.25.2026.12.30.16.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:17:36 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 05:47:01 +0530
Subject: [PATCH v3 3/3] arm64: dts: qcom: nord-rrd: Enable Adreno 753 GPU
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
Message-Id: <20261231-nord-gpu1-v3-3-85d21872d466@oss.qualcomm.com>
References: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
In-Reply-To: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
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
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798676227; l=813;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=6u4QBHd4sd+gdgvHorld+OP+VBa1pW1pUZApw5YILjg=;
 b=NxfG8b8s6rGptZplXI+e39VKu3NTtwpXRl2ao8GH0/AQdBcIgKC8cPNkDd4SQ/Uxv/Ai5if3O
 2oG0jISE+rxAq0kEtRTK2i55JQj4ZFgtb/rpA5RCx28YSWMuGJsRqck
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX1uwdLN5mibyB
 W+if9g5kmOvnFuNGKvgLtXVJOrNqgymredSnLyDgr+RBZVcoHH9M3roagmzlw9Qi5RU59KGTblZ
 Et3wEKlI5RRmal1ccJaOAvRs2RvbuKT6VSBnYg1nhjgiC3DXmWUvu95fb7Hahovn6Mur31CCVTs
 x6jQFjBhl52V6x13iu5u+vhu1fhrnUMt3xz6UDArPWNkyv7mXNS+vfWe6tRXLonYynbOkWDBO2M
 nkBUn1W4iIlZjIqjZwK3Lr57uDLYLootjNT4h1pI0xA6MIiJ1B1c+RpSjLrYEcGr2wYnWiEEJSA
 dRL918JgXSZnUbFw/8y1zvmrnJuwUppC8twcrywh/58s3i4A/SulOIEo9nNPhOeuiLHmpVY7TmF
 YAGCCXvu1FSc5SDvFHvHBiOYcZfUYLapBFg9rfYhMECl3JZe7lIOIU5ZceSnBCaoMKCL1RiH9TD
 HQ7kqMgOrwNymxDt3Ng==
X-Proofpoint-ORIG-GUID: GjEaCPG_TSE7ROaLx1PmzISWMgB-nqMu
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b359f22 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=Xl3f10jGzgz6Ja07nhwA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAwMCBTYWx0ZWRfX2ld5yKqGObUL
 86gs9OeCpMx0uZndsbIQV06MMYJlTnaHmqr/A6gXqVbUZWnezcW3N/6zlGCHUYCE7XQJriUezE8
 GyJVcPZSfPuz0DbU3yajVi36yXshnc0=
X-Proofpoint-GUID: GjEaCPG_TSE7ROaLx1PmzISWMgB-nqMu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310000

From: Shivam Rawat <shivrawa@qti.qualcomm.com>

Enable the Adreno 753 GPU on the Nord RRD board and provide the
firmware path for its zap shader.

Signed-off-by: Shivam Rawat <shivrawa@qti.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-rrd.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-rrd.dts b/arch/arm64/boot/dts/qcom/nord-rrd.dts
index 8606e8d17647..b496fadee123 100644
--- a/arch/arm64/boot/dts/qcom/nord-rrd.dts
+++ b/arch/arm64/boot/dts/qcom/nord-rrd.dts
@@ -622,6 +622,18 @@ vreg_l3l_1p8: ldo3 {
 	};
 };
 
+&gmu_0 {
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
 &i2c7 {
 	clock-frequency = <400000>;
 

-- 
2.55.0

