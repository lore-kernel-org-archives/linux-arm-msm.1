Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725483;
	b=dUbxUqKZ/w+lXTIvZHuf+b8td04+H5npyKvJVINIvyBScr66YsWzU6PkPeyb1qXR8dDI
	 WBCekIWqBdXAzWwlwY3XYPXMkiTo6YOFkxuFjuGG0o/OeyDXRrna7uEyH+F5ZPi8uyvRM
	 tlLAryrMCYKronagqo01pRtPpEDRS0puvTHiy5Em/OFe7ssGLrY1O8M92k6k+7vRt2h47
	 UDwMYcCr5KN4B0mjIQsLTJgGDlC0tL7WeCrIUfKUM+O85OVSozIMx67Twe3FF4YFCGQzG
	 6q5qhQF09PhNqb3t9hqjMiTwqBwCnNEdpTd3VyrtAyIHReEeMEiMJg0/e5lG+jhllVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=;
	b=IGC+wbsQ7E/TLwqRNui3et53PhaN0UQl/7sl5sAxKjWFOng2ie2Bq7i1qSNwnH4FzAHw
	 JllRGhpEj9Jn+2eSsrIPWvYYjbR6R6Nbh2yGVN3L39aTRl8Yo0aZyBxCxLft5vGrJa3jl
	 27oRXe6u+IDZVXmLJxW737HVQsL5uj1GGL3Iku+BsIZVgJShnsBfYwTAyFnECA5DzIWUc
	 LmBqF78qzdWzAYbsniZN1wgeHCLpkfhs9nNUbnepebR8WHvjuo4V5QkRNU0mFHvS7WiMK
	 hhOJBRzZvZWGakroIuay8/D7i2m6yGfFB5knPhBJa8HIEootOBXBpcacCSOHE6AyWBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbOqf9Bx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T0o+0sbn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA56B606A336
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA56B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbOqf9Bx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T0o+0sbn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B866rqq4098309
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:24:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=; b=HbOqf9Bxp5ph5K1P
	7zif6BvXM2nCiz/2xSml///NaCQNaLRM6fCKoOrvKeZ1zD/SS9idM6Hzdd0G/NHT
	RNASuSaLWbPxgA5O/e4N3izvYydW0uYC7a4OwxKmZs8FEWRGFnJ3mbh1Ck3Yyk6G
	wQuy+zfMTvqIn2oEui9nvx23cJkNGnywjvodKBLq2csZ9WNzpKaiouscDtbbL1mw
	Mk3EGQeC+zmycPrashvjLUAR9fc/0oEWRt0aQergspbfhX/tUi/hlm8aXTMtKRgK
	7mFI91qiZGaVFfkcmH8LyOFmOqMPU4Izjh6jHG8RtaNwzvDbIA9HO2j/T18tQwL0
	fkb7Iw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjfym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:24:42 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d846fd50aso14480531cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725481; x=1797330281; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=;
        b=T0o+0sbnJJeLHFAmASAS5iEPBxUurm/Jwlv8hDv3QDxCOEZuyAqNLTUA9IGTbTyF/D
         oyY+DFt9jzU3Fl2Xpr1L5bLYjuUt5HionqFNbft/wgsEQA+m5XqnWHpwi951QTzmn6Sf
         IasKrEq9O9ANG2hCYMarTOfnayL9GoNc4ljeR7sIsgfYq1/StxKRz5DUPKzI/pqfMCH/
         pjai4b97D0dNJsjmze3z5QYpJ91TElwemd/ALXLPMYO2+bLs/D8dzRfAFxDlOChqaGuR
         tf1xu+XScYyvizjN5ItiPocarU/fmeoRehL0x1uj3l6hFUuHrSfH19XsA0+OeKgJxOm2
         SOMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725481; x=1797330281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CyNfnTSqtU7Nm23A/EjfGw6D8xu2gpUFh2O6lFuV+zY=;
        b=vXRY0jLc87ghYIERiLkNbQNxbAZeOXvFIJhy8pE7VqBsm6mlJOL8yq5+SUx2LmqWC4
         UYK6YZegt2uf/i4Vr26Oq0d7qz0XIlmkGj9lQzJOXdR44yJudp5FibgpOM7zhG5/t0F1
         Ilobr/lUroXnMZv/qZHVdg7WViUmRdPdfXfKFZzLL14tz2RKhCh0Qpt0KIc9tk/pDIzm
         lJYiuLXFoi0p+PG8dN55ozOqbkFG6095Q2gDGKblqcdpL6yFA5aBLJHlUWCMYukuXUL6
         Kk/xWXvw8c+cUDA0/JnEj/OjTYozZozPIG2rIAREoLMLe+0j0kr1weg/L2ML4nm3FkjY
         EGYw==
X-Gm-Message-State: APuU4Z+9uuRuIZmupjTrjLPTMscrZ5dgLVLknH3xZptBJrW3LG2ZDG9m
	rxZA4q3caOfulCYVAQyvDhU/rVdX8K84qFLht66miBD/kUM/W2+yueUxn+m1VidT2z0RPRvQkV+
	5RVpEjtQllVPG+nryIR5lWksT6wGx48xAZlbqK1qBvqXQdpZUXc/FzgAyBDDoS16PcWGA
X-Gm-Gg: AZFdTZfwmExgS3snFD3BwM3Q+uFkWB/zO06nl3RfgJIcSgxyKIg+g1hJuVLDBU3zkY0
	IzFQezqy8PvABAA3TzH06OY+eXwtSNkSR6Z23VkbofwXyxg/9S3oUi2CDTbMQfYsF2BSMgZt3KE
	ZQyhVHxYbfJzDKVWTVchu4eIVGTRfygcvqoUc9PrjvamiedjPWuD3IrE7BL5jdqBmZAUKwWwd4f
	gmiybP8XxqYywXceWmA9YvnFXhWcttGyRxzkbYnWvHbehD3G1wwWhVWAYGeswJQzp4AVJSINTA9
	nGtYmvuYJnC96pq8ly4ygnA90+o0GGd8AG8MDOqGkVbokwa9Eix/sj2R1jwRJ+DqaV4rRfK3MuY
	eAY1YsvhiWFQQ7IQbNZtvh5i84MiLfr+yDCSnBa46tPcYsL3dcxnu46gNbAd+zu5S/XQ1Mjcy60
	zZ/2M/rVwDVcfCqBMR35fooE2z+FlL8etMAcZ1Su83Hw==
X-Received: by 2002:a05:622a:580e:b0:55d:36d3:a949 with SMTP id d75a77b69052e-55e389577a9mr198719781cf.27.1796725481033;
        Tue, 08 Dec 2026 02:24:41 -0800 (PST)
X-Received: by 2002:a05:622a:580e:b0:55d:36d3:a949 with SMTP id d75a77b69052e-55e389577a9mr198719511cf.27.1796725480578;
        Tue, 08 Dec 2026 02:24:40 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:40 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:55 +0800
Subject: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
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
Message-Id: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=1696;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=AZoLtvzWytC6XVSQISqROr6dU3wL6kQxYH4kTBTZ2yY=;
 b=iP8F+5SOc5/Usu3KdThmOlNFFMwTCEtiId1/OQ+WFXZD1UvfWTqE11plbxDV1uJ4xmJSAIGNE
 gjwV7VKrQtCCJ6nHxrzfT7H2QkOHvV1PkyGBe+vM5mPlmJuQb3n6bcI
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: DgShCm86saYBLBtcGczLUaw62w1ixtdx
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17daea cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=RSBLeK-T4UO3RqISSHwA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXyf9mrLfOQKtk
 ymGteYJajDdWakbMi0moRyaW88atYCdYCezTtEmxGei/4xW6RIhmmJHJfMd1c8zuJKrtg6MGuFN
 ZKJ8+M4a/kx2hl8D1QHHA+bTs66NWqs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX/iiGCwH/cOKH
 ExIIe+0KaBi5qGolLO2hUYS+MJ14pi+pTGiW7hTp4EAWMeY8TXCJCwJ7IwJGC3n33mG6/Bbahit
 8A4m5KBDrlB5LL+ckFVGclCg5uYdyEplE161pfny92DzIHRTpurpyzoNX37Gf9oWQibz9Zer9Vv
 Pbeu2Hydwf2wB0oEqIp/+hM0ngXVNhQILUL+uTWhxy5Y0UbGP0HbrnlQOhulLUPa88AmrZjGVAa
 KQzP7lV09Fgy+3Oxn056FHV1BxX7xEwasyme8a5TnD4B031K9jsTbwpRqAYgTyrQZ4MC2lwl0F7
 dzxS+fIXiJ/lwK5wBKew/hnMFy9cwLmOBnPVc6bZ1T7g7NphwckkAufJH4cJyb2Dga5QT9c1vFM
 Q097XF9ajQpW/ksJ6HHKN+G/YQJJOF/BSB79WYUYKsnYhiDeqrT5RSuGVgyoQaWvNxaR4iZs7PL
 0uEu/QQUiWJCWM8CqSQ==
X-Proofpoint-ORIG-GUID: DgShCm86saYBLBtcGczLUaw62w1ixtdx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
by TLMM GPIO19. Describe it as a fixed regulator together with its enable
pin state, and add the CAM1 reset pin state, so that camera module
overlays can reference them.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
index 561d16b64213e180a375b1f73a7590a827f60909..86f1f86d633b5d9aba1e0638694c0fd8a88ae50d 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
@@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
 		};
 	};
 
+	vreg_cam1_3p3: regulator-cam1-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_CAM1_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		startup-delay-us = <1000>;
+
+		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&cam1_reg_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_nvme: regulator-nvme {
 		compatible = "regulator-fixed";
 
@@ -1251,6 +1266,20 @@ right_tweeter: speaker@0,1 {
 };
 
 &tlmm {
+	cam_reset1_default: cam-reset1-default-state {
+		pins = "gpio110";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	cam1_reg_en: cam1-reg-en-state {
+		pins = "gpio19";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	ec_int_n_default: ec-int-n-state {
 		pins = "gpio66";
 		function = "gpio";

-- 
2.34.1

