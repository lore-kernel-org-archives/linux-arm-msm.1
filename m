Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876283;
	b=wiijntLnWfQcOYvgkFTa/9ZCAn+S/KZ61gfED0HOI1TYAy0SqWTtW9SOpt0AC4huiV5T
	 /iwxGcZDpYtHI5DR42bDJ4nKt0CkmhlBy3gqbQEYEnlCw9pHQEBYqdT9I2Ttojfhw7XBt
	 ui9Q3D1c9JDfVr8n0FyglPaGXTlWKAR19WDA/sGJih3boV6EPN+5u94WTkHjRA+n5qj7y
	 /IGtCfxry8VMwPOL2O2XpFjjAMLYRrXkiF9GrgdO++Ca3P+lvrtmUJpX0SKLiMWqvUQj9
	 oXcmj668Ykm5COzIt/SadPN2WaD3peP5L9UMytco6JDjQOnEZ715O5kO06XiF0t5o4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
	b=3yZOyF2YRRcosIIYxZkRoxlHy6e1KtXjlCYhGAn7GL56F5F1MMY+gNFjP8kyFRkdm/Xc
	 D4l90lerm9QNM1uM/QT1/WiOmhmSpg1fIYYrJR5JMj5zr2D/W1BQWWA7ig0OBnBxzgyfg
	 EuLEFAV+tbDBWZi9mLjH7nTSLOILI9ja4Jrtc99YlkY+BRn82nKywXCGV428phlUiC/7v
	 l+GtDeCuF0MymX0fu22UJ6UdQmJ7we0kzzEVgDIvhBTE7Xer/pu/g7RfEoD35M5eCBKD1
	 6R8RTcPBpLpQavE7KDuSAfDNA4WxilLKC//wNg6Ah9grx1js7oKIPO0RjhB78pFA/yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eKOVMFLs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atjT40AV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987D3606E103
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987D3606E103
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eKOVMFLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atjT40AV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQUJN3995162
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=; b=eKOVMFLs70QD/hnu
	90KTd39rkQbwpQp7wi1mxOmL3xflHAx9wNx2N0o4SmF9MfWQS+C1XPpTKbQDuGks
	jo8u+jV0FCUdXZkLjLRpwn3fqW/b6+B6OOFnSUdp8f3n0FCh2DGjaVVBaEM6UVMz
	NrZSDl2Wxhmigez/TKlb6IbxNt4SxyoLNZakVoPu8TFgIkS1OI//MlELlhRsd7Ae
	Z83OM+zcXl9AII4L9hEK7dwVWe5Ng66Fiz0gQEW78yHAQSMqq4EPk+hOoG5Sa4Lz
	r42ZLZl4HEMV9G/H9pG/ZkZfDEN0q4glzTVsznClWY0QzWnc3w/RtuHrKJA21kx2
	r5FEsw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyheve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 18:04:41 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f716ab12f6so745275ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 10:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876280; x=1798481080; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
        b=atjT40AV8/8aWSJymr5o4+1+ICVov4zq5S930jXPnk1X2HlvOjhWdIrZO7cFmkSH7q
         gjplOseFlaztTbz64/CQvvr5+N9ycKXdwyK1/u7y1W+IhsUGrMOIDVfdhWOAKviZZ900
         EYYcT63kMmRalKBhNoozpyoWPam73SFAartMnBaNL99Mb4tciij+4CQvLfWq0Riz+hqu
         9qMWUuJoLEtcdaqLN2SRbVA/mOkV65QcMRCwMdWz/XZyU5grnUAWuP5Adqf04vgLvR6X
         cXB51XZoVjQ7cCiMXkJwp/0PJ/wWpxcAfiB2N28PVxkRqDMrbn538kgZXS9VMsHK6teN
         ZFcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876280; x=1798481080;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
        b=qj+KXVAzpJzbDzbco0OwyJbgxpvQ/QqFprSJ9VkP3kyr8AVO6lQ0BB42u2eEV/x2I2
         hqLMzpLTAzu2Ux+GGYP/tAWzv8oq7t6Re+TdAmbvdaK15QlfC8GygDAzkR7eT1+/+MbV
         OU01ejL9TdG8x0JuGFymOVn9/3SrMM/9MjRTSsSy2F+m5eygrLzvPSFgil2s4jgeqLZe
         Hfi6/AIhPuUULy2yIiccTSSZSpDk19+N9/tXr2rfi4vg1WQEz2uMA4M3Z9x8P6RrtaOt
         7dF0Q9HMGeOqx14oK8ft5kMdLhuZcjj7TZJqVFBqgLDvzLHLhHRLSwIeJeR+vMEm2q/1
         PNOw==
X-Forwarded-Encrypted: i=1; AL+hErHckOBMXIvioVty3uogPaHb/iCI7ZvpwiPmR2SnQ9oMiu/Rk1joFaYjkBpfrfrfRp8PJ59+1j5yW+F+5b1V@vger.kernel.org
X-Gm-Message-State: AB4q+uHnr0AQ3kG688294hvqV6uuQjxBq3jI2AB/AYfnkKoAEBazfNC0
	Je/5hEutNj3FVGIzLBX6ULj5ZV/27GDF7oS1WfZTYPf4VK3TU2S5eltsJ0XLAA14fOdILRS3ppc
	69o+Y18hnktOLwEVwUHU7JXZNDMM9/O5QeE8S92W3D8qAewlzpBzWYl2Pz39jP36E/Ix1
X-Gm-Gg: AZFdTZc+ZrxWDK8hZUMFzgQGeha56Q5HooSehDB24bxjoM2gv4aHT31+xAfiV75vycy
	XXuLIgzYYabB/uoav/+0xG0joNBeOZpc8xmLPTu+SiX8wjMKX9R/fxXSFIbyaObhC/0qj2knKDq
	sULva628A8AfhSiZhwKTogyg6HxGdcW+Y0FuDce3y8GbTauSzxpItuUjwxJ6NQl621q4ln17X00
	T4/qRyte6g0VjcAhO+C6ffWQrID4pgK5kejGJYzeMLrjpMiBxoACuHDpGnFvAWIobVJncOVYoGH
	gcqxE8pp6vAxRWp9Qz/mfKfKxSP9oIqrTemmuc0BDRN+PDmcRW7pQGBjf9mV22Ht55Lr5o6BDWU
	F06oRWoc7ER90EN7/P25ulTmIMT9uZpAHznVL85hstDmE0yANt1fkk6GAPEAjEI8LHEKZU0Ps1t
	i3cBCbPt2a
X-Received: by 2002:a17:902:cec8:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f590b3326bmr69101405ad.11.1797876280446;
        Mon, 21 Dec 2026 10:04:40 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f590b3326bmr69101135ad.11.1797876279976;
        Mon, 21 Dec 2026 10:04:39 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:39 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:14 +0530
Subject: [PATCH v2 4/4] arm64: defconfig: Enable the Qualcomm PWM driver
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
Message-Id: <20261221-pwm_qcom_shikra-v2-4-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX96TQQWpSkNGI
 laZicdKiGxpgc0Y0FcMh6w3r7eODX+pzeMzv56YRjPdU5TSkst3Q6w2xrwKqUzFTwU1/l1J+Dwo
 lv15SqvOWj8nQ3q2InIwp+v/D9pFe30=
X-Proofpoint-GUID: ydSokXqjmx3bnjLotRnnwbLcH0jdLwpT
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b296a39 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=sEiqxstMgsWj4NH4F_YA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX7j69yauEsYvw
 c6BLhuNejmRFZtrbnpM3rwogdlvX5OIXqUnVNXwNaWR9p8/vTd08d2gjJL6+VmvTgKtIyrTpxGS
 IQuju3mjt6HV0ikJEzhqN+Cq6CV9DlHi5ceo/LsXM2qQSCyoBR4oQlkLDM8Fntm3HpqxAkH804b
 y2KejILEV5/ex5a4Yk+8wYP2UMeWU1QgoXy3e9jVBNzvJtehbwGazlCjCA2PG/IcxY+zO7jFpIr
 fS8roEKjNaLsc/XiwjqPLcF2ZxQ7mcSDBQhrGhFPaqH44GFejPlCbX7kMkdTZn6aG79dSHJQtz5
 QD1tFBnCTacL8H97nwUXfa0B+LSBV05ks5uXxPKuRNOFU65O65bR9j42p4luYBjGVhqDKr5mPwY
 X0j5xfKM+UMkpcs9wleo3IrW7D2wKPuuSQK2hj9+xaVgfuuCPhEnFbhhBhddcdarjCaxywIUcRY
 l3QE430GXvF2j31js0w==
X-Proofpoint-ORIG-GUID: ydSokXqjmx3bnjLotRnnwbLcH0jdLwpT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Enable the Qualcomm PWM driver as a module so Shikra boards can use
the PWM controller when enabled in their device trees.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e837e7be16212b8193dc84a025ce297..427934902067411e218decde97fc5467ce7780fe 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1627,6 +1627,7 @@ CONFIG_PWM_IMX27=m
 CONFIG_PWM_MEDIATEK=m
 CONFIG_PWM_MESON=m
 CONFIG_PWM_MTK_DISP=m
+CONFIG_PWM_QCOM=m
 CONFIG_PWM_RENESAS_RCAR=m
 CONFIG_PWM_RENESAS_RZG2L_GPT=m
 CONFIG_PWM_RENESAS_RZ_MTU3=m

-- 
2.34.1

