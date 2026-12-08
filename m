Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758212;
	b=v3vKOqtsSOXftyPls/YZSgzMNZ/c8T5QINNJC/a60mLUqBjVKK83CDmxLVzVmqAwfgaZ
	 4zkt+IGZ8RG2yVVUsHveR6zn07aSbSy6k52wkMctNOZcrEbO/6IZKAH5gFipoUNFGOcX+
	 j/M4YU3FXMwnQRhti4/yRjtDUaITHwjaCZB43FxE0PyIP/L9/u6c69oJuY7rEYUVxd17y
	 JXwGu15PoPNXTh9+zXem4Co04/V7UDqFJP8kOft99ts+xWQYamtGBgdVFoM4N2VNjjM2y
	 xWoemF4AboNW/bEN31YP8HOpo/dyj4rOUA1v2HjQfdnF5LheMKCcasmU9D346tXp2KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
	b=D+sUzCuk7phVHAO1xLNHP/iDjDi5WDulNdRtNMHNt3E8Pb0zu57i7xsNa1Es6SLJZkG6
	 9gsL9omnzQYX8ZeQKQEQrm/o9UJaIo1F6OA2TDrRsRJegaPnjE1zMU5WnU4XwGT3/MY/Q
	 nrI1Yc0Dqz8R0b+YZZ8ajbzV90J9pwupSgQbRSoQCSvQ8RA/Vuj6OjLj5MuNH1gBN4YRv
	 85cpzBisg5dTyuflRYgIP295ogyrNdmrCWEJdc3CAB0PyfzHoQ+sbiq9g6fJlI2GY2YmM
	 WJrr9co+V3H6UcT8n47mQLGaUcUYdfF5R1fT+Ao85n3wCB/iF7Ooinz2epMdbZSZkYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n/mnJl9O";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4VqEtTg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92316606A6BF
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 19:30:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92316606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n/mnJl9O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4VqEtTg
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqPQw145311
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 19:30:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=; b=n/mnJl9ORrC/qSqw
	/xENkJUZ4pRuJxTqpiPkNCaEBRfKETavnlR4ynwPzaoZSkPOmEY42agu0cKxVc6o
	AQyXWSDW2Qjj3Q1pzs+8DqNmmOkRhYXks377/urhtv71EohUx2AY6yRHHaDeSbHc
	DFYKGAhfYvOQodSLcJbOBJGT3FYPwIwFWRdJioNX8DDhF+i+uInrVjzxZ81GhFgf
	7m7XhRrQM8qNPqocZtN2v2IpZHmb21DW/cf0WFtA60Zghn2mrnuKoc6yicuD6xHm
	xsZwM3IHhtDgPQWvlKFo5kUq0TMuCDjhM8J0aDCqic5dnapZllyugenc2aBNncql
	94JdUw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3naqwk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 19:30:10 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso28190137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:30:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758210; x=1797363010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
        b=N4VqEtTgDyi35FzK8bvJsLD0TR+Syg+yBXaakFl7qSqTwPb2hZG+NiGviStiteZPqD
         Oi0DxnPum7SbdAN4olsy6DFPcy7e38eQ0sDMik/yJYzTRDi4ExRAaiolJBO1Mjpm2g+1
         ntSMTbbebT27DnyF7x2bc5X+IKVDljX9L9rFczzC4YiDh4uzOqchTBp2Uyf47u339eSe
         vl8v/6MdIzdE9SNNHA/ZkvQbdM0UkGgWiwddMbzdNhpGvPmt0w/LoP3z711bwPlBACTs
         UgCYDLzo+R4ln12aMculAMAmo916Z6paGxFAnfSQoMm/g3gg92QhGX0/Yb06Ay/BSw/q
         YlVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758210; x=1797363010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yXSD1+p/aOpZpKGJIVCm7eabF9Bww/FrjS7HSubrWNc=;
        b=iEn3BXJmMQkXavktpheFje6qBnYTxe07wyVCMMWfTd4DDGLY6Sv1Q0OZgdMYio+qZF
         MYsZOxRYtC2JF3SVU4Ent6JBdrD8/uszx5EDw/zKybXjr893FSylJQ1eJVOvmzbfU+bU
         ueXs0b02NKH8PZwzSTYl0sSBnduj+WIFDovljM2uRXIQnxoKTiPkft4LD64PVtbjlb7d
         Q7aZQL+2KceeFqXA/OO0ImcG+zwwcjuABxoinCT+P6FwCwvETpbnQ+KAghkHVYDogswZ
         gT1RRN+QjMYlA7VQbj4Z8OEHIDUJt8uQoEb9d1zbPaOU9CF0GN4Lxm2khe3NQ/iHQl+w
         GECw==
X-Forwarded-Encrypted: i=1; AL+hErEFngAX3FISYirbz58SsayGLXXRsgNj9rKkrP0m5nbhPofeslsFs4VBE457UEm29OqU0jfTpSO1ZJ/8XEVM@vger.kernel.org
X-Gm-Message-State: AB4q+uGCi2sk8mR07rlk9foqz28Pv632qeKlMaJJMPV4sFrGiGM3cIGy
	Ref9do35quv7+bWDuZx+TIXBlYaRDx99rdVF0PJAzXX8IB2DJj7TJIPKlEj/HVEiP4MoL97XQad
	BTJA3sM0AoJ3hT5TinlJiX7v/6lixiURjP3/ZQKWMUZrwgKr9YvFtgtFhev7sCBObl1pj
X-Gm-Gg: AZFdTZetWjvsfke/mOZCPqkGUSyb/QrAhiE2w1t6NePS25BLc+TQcMeLA0IPcv6gnQl
	bxyoruzEmOThoUwzCe3dLKXnRnfl8sQYq4Op9sG4m7u7AVhDD2bJZ2lIJBz6dTY//+W/3Isb3KK
	cfhMr2fS8JibHoGZrO0zraTGhNz4B6G8kDxqbFSDQwy+oXn7HvQCVoDFzptnToMLKp21HV9kGzJ
	YXCWL6rsqriLmrDTXilbHk+OFT3+kwG6gfPLVDE6bDitBzOjVXoCL7/Ora/nPqMxKmhLtKMhkN6
	dYltUT+JAoT2v6/4KWBUe9WwZz2vofq2NRVL2kGo/+aNlELGVbodYDtbHS5xkQfyND/TFGmmTZo
	L0ANbfQc2P2a4s2Ok97nB5ZnsjZGslqSKG+cCt12PgiLPrVi/4Ukf9mz2
X-Received: by 2002:a05:6102:688c:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7db48fc19c0mr144059137.29.1796758209204;
        Tue, 08 Dec 2026 11:30:09 -0800 (PST)
X-Received: by 2002:a05:6102:688c:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7db48fc19c0mr143964137.29.1796758208106;
        Tue, 08 Dec 2026 11:30:08 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad849sm974050f8f.49.2026.12.08.11.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:30:07 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 21:29:50 +0200
Subject: [PATCH v3 4/4] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7:
 Describe the Embedded Controller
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
Message-Id: <20261208-t14s-gen7-ec-v3-4-1cd317a26c74@oss.qualcomm.com>
References: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
In-Reply-To: <20261208-t14s-gen7-ec-v3-0-1cd317a26c74@oss.qualcomm.com>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Hans de Goede <hansg@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        platform-driver-x86@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1879;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=vPJYo6J+bT4TpxLqA3/Es0jINXmft0N8ccso7tuTlUQ=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGFq0Mm8wLj2Z1PgBgLmpCigouFWXLlQLmdBjv
 oYsRlyKW6KJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxhatAAKCRAbX0TJAJUV
 Vqr/D/0QDfAyug2lhr5Ym2SjOYpuFuWTow7i0LmSH0Rr+xG7mT4aj/fvS3nboaWsY8nQERNXVRO
 uIpJZeH0G3xb35pOrxCT2WQ/PXqkmsiIZgvaClyzNodOmHdf4iihlCccJ8NGKJBYs/a3YrWrTeW
 dU2RJseCzK2dz5qnHmsGJUWrrkzsqAP8NrObQeITAY30SEkXthJ4lmTTiJVcfuWNKGzBQcoSAWj
 01EfFqRGkHSrGAxDL+mZ4liWIBxjvS7jKIkP8fRqYTlbdoUu/l3Qp1kVXJajBihTCPhTFtBPduF
 2gPMpsZoZbZiy/o/fYTJffjEnnlhjvbhSBISY+ElwIgvl/F0jlixZRTtyu4b5hNTI8Ruv1CL73+
 yaHjKxjXKfnIljlyohlqIeHq4V7gUxWtyXl0eGi7P19Olu04E9zlTMGftJ2vX2Qd7TaI4o35r/s
 PHVINtHJ8hylmogpQEmTPJ+Sr369eW/StqzRGDTvsmQtVB/0JYOEufXWvuoSNiUOXNEZdXJRWuQ
 jaEFXb/8cGpqKRZijo1Ebk+oAsKCEvhxs9e4OPvlyxydWPDkU0xilAMAjRi3m6KLylmRN1Yn2S6
 /Lz/hLpaPg9qXEftkFYkEpYaXzFosjdVhiADQb+28KfnqiQG1CSTC08NRJlaLyWbu1k8h9yRGZF
 0MKUgWn6OC/uUgw==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: uj0KIPfh2v9OllxkWP56raChLbvCcV0U
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b185ac2 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=-ko0rdnKxUD0urDMsK4A:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX6ejCmxTIC7cY
 cma9HhmbkTUA+5ZKRCjReLYpiSfd6UuBCIK9sbNlwEEf7w/ebEBwBZUzw8d21Dc7v0Ot277GSZC
 p6/yiGyF4kofwezw88HnJgc5qWSSZ84=
X-Proofpoint-GUID: uj0KIPfh2v9OllxkWP56raChLbvCcV0U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX0Un+cF6N8zgd
 R2IFcfDUnLzDdT7Un0DgXw6tfmnkJytn1NlTrv/HKsmLT0/CWWEOx2akPmXyeYyArNP9x5CUkZN
 +X1dYobqCfJQekthrbLoyxymbYxsNiodjHo+DE3uyFMrRQ7X7yd5CmVaaMaLcuKIoM2ldI3Ay7N
 YmBOF2MQnFhWl50tN3KSWk4vyTmG2CsDnbL1FBcZbAQbKwekKxgOl1/5ohaKXHthqBjKacqtC0Z
 uffBeMrCMpbT4xyLTrqhhQ3UlAaU4veJYXwNT/6xqKxF32R1pXTNiCfjdMT71dzoH/wf2T48IY+
 ivJLDFvy8+YBDcrd37jJdF//ZG6F/6R3ElxokaNz0T8v2yxKyq+KEtlkwXv4VfLgiRp38iVbKrn
 w6lCZDZmuQdyqJ+M9Kql7oDLSJFvgEwRSQY3GWyRH2rZ2STAs+DoWk0CPaOlzXwMXD1g8rZOvi6
 cKqzb7pqwVebA9K/W0Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080070

The ThinkPad T14s Gen 7 has its embedded controller at 0x28 on QUP
i2c9 (ACPI \_SB.IC10). It uses a different command protocol than the
Gen 6 one, so describe it with the Gen 7 compatible. Its interrupt is
GPIO 66, as on the Gen 6, but the firmware describes it as edge
triggered, active low. Using a level trigger makes the handler fire
continuously while the EC holds the line low, with no event pending.

This provides the EC hotkeys, LEDs and keyboard backlight.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 24 ++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
index c4b4eddf5e4e..a5ebb0f3a5bc 100644
--- a/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
+++ b/arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts
@@ -612,6 +612,24 @@ ptn3222_fpr: redriver@4f {
 	};
 };
 
+&i2c9 {
+	clock-frequency = <400000>;
+
+	status = "okay";
+
+	embedded-controller@28 {
+		compatible = "lenovo,thinkpad-t14s-gen7-ec";
+		reg = <0x28>;
+
+		interrupts-extended = <&tlmm 66 IRQ_TYPE_EDGE_FALLING>;
+
+		pinctrl-0 = <&ec_int_n_default>;
+		pinctrl-names = "default";
+
+		wakeup-source;
+	};
+};
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>;
 	pinctrl-names = "default";
@@ -886,6 +904,12 @@ edp_bl_reg_en: edp-bl-reg-en-state {
 		bias-disable;
 	};
 
+	ec_int_n_default: ec-int-n-state {
+		pins = "gpio66";
+		function = "gpio";
+		bias-disable;
+	};
+
 	kybd_default: kybd-default-state {
 		pins = "gpio67";
 		function = "gpio";

-- 
2.54.0

