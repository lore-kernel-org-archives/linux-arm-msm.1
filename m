Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861843;
	b=32XgZ6OF65a8kA3PjIaq33N75tcVkAR/5h2sUzPPqVquwLMImFKy1YQvk/HutJzU+FWO
	 c3dqYug8shVxwCjwaF2j1OiCDTMKAcaUNhs1r4AZsvqlJWHaILMMJej7hYs/BzdkQFaKi
	 WTWakslRcJdUbeofJCCyjiI7FgmlOmZNB4R+yRSRq8zaRi+dWDiQUZcDB0VlxaO894grY
	 EeNE9mqFe966QcgPyYQraQ02fLLYs3wN/XPgaKV4R+VxgFwQvVbtMNGZGN7/ULPOTf00d
	 tWBL89uNDG7hbzjRSZrwgLMOGGxVkpNeUlXHkN3YpFezTJSvY1WQdEo8J7RAUFuSutA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
	b=jX/Jh3hpxBDsqsl49gjKL+70sGkd6X6lK5Z/cOmlVZqShFI73I1nNToV5Z3n0epQ6/sD
	 99XxNqLD5J3jL6jCeJFqrk7EvpJHRwmU6RKUIW8kkXrz6RA9oJlAyTrYoRFXaur5T+Yl3
	 mBVm8f1QnDPcHgcPp0q2rcgnwysIvOJaO2BrOMny5ThOCibjEARJbN6rVdJky8Rk+Zg4h
	 k9h/HZsSPTiacRV39KJM7Rk3bIAct6jEM3HoIT+yTD+mqMs0MS2KiU0Z3wPZ7ZONpjY0Z
	 OuHs4iRqm/8KrMq1zkoP+HN2AJF9T60jxkIFCAuAtcrYUdAhy2wU+RticmPYl36OWXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gWoJf+Vk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtaqIOtM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F13606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F13606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gWoJf+Vk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtaqIOtM
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUodP2924186
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:04:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=; b=gWoJf+VkLJe7140M
	8KSJf0Tw6CKd4+/ajsln+5qqEm8Wqn3OITjnpEmjd+1YevQZwCOT416Do0R2f9Vs
	zs61WJmeTCG0Zkat7xte2w6d7r6ooimg5DMhlaANSAzQajbiVWr//wsUfJGFHKcT
	cRQXK0FRwEyNyMWRNc+juqbjsfA6kHWXUX9Kz3UBpVIijIFY4fv5FtsjKfKvi6cC
	Ln2EQV9o1s17koNiO0wM/LRSyk31QTR1rRMNQVNclfs/ZmVqBA0TSku+/a3V0ZRh
	gIpeZQv2fcEGxmxewUY88zCLkXd/sBDK3u0Ti8yzSPM5ywExS98lUkToIQojhtt+
	tvKXdg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jsega-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:04:01 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7dd8e051bcaso147168137.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861840; x=1798466640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=RtaqIOtMkmyZM2BNxbYWPYQxWIkpzWXOJj6rW3RpMN5at7PgY0b5bzw3/dOVmacEMw
         +DvXE+BJukEZ0sBngqv1oiH9bxCLYpjTEhodLxl4ESGiyPPIopwXj4x9H1oyB05z0eEB
         eih7UpYpD7YMSTdD2KOAFWs41ayXCM7PBnc6+23fJuZI2spfU2cLNVSyTO9lOjZA9Gfp
         l6Bm2eTfYX/sTaZJc52KjT0nsPamStFZ2WAbtua5BcVnb6GsZ40E0yM4FbxyZSScuym3
         Ns7ZL+h7/r4wJ+o0bDHNyhogEu7E0VpS28A4EcdDb2c8qq2s/SvmQr37j5HabIFGN3V9
         FejQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861840; x=1798466640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=vRbnFceMbzDCDfX2rPJ7cphOCIw8zJhq2s9YksRApjHKawJPQXw7HPFH9ICdpF7Btg
         JcPIydOP2qBqHy4lruUdMfeDKv2xBYx+ifxTgoSTeCo6nhef0dJhQBTG63m5Yr26GIvZ
         NKZTWB71Jud7wXuBcp+wpPkk6OqkaEwWi93G9FUmiCa6NyMu4FBi24gzesvaHNu8FYUo
         PnRPCZ84Uum7fqQCUrC1bskiNyt0p7wSxBB9Aj+bBBFWbaC6kM8o7eogWjo2j0NuKdXK
         dqezLW5rO11Ee0vzv92TYUSGHtm0ijOu7O/toxUbk0j7xVM9X2Bu7ZGxkpS+ZyFrgdzg
         gJgg==
X-Forwarded-Encrypted: i=1; AL+hErGtDHpJHB1jZlBb5lTaeioRF+SZscFCZ63L7IWcEwMeG6xK7IBVw3eUcylrDxlhIWCQ4TdD8nfBdhRiPoHN@vger.kernel.org
X-Gm-Message-State: AB4q+uGZfYTo8IYUANAU3SLO4Tca0hxjr2VeNHNKAv60Wlz120tNdsZP
	zGVW2FOiVbA7F2+RNYCvgn/fz21HPyC4esYN9mPhSZVfJSRXrsW6oWXbOOGWmcEC2b0UA6Eb5gb
	ljpfIVsxoluiaBJDoqqpau0NJa7MX5LXCeAIcbV1eILuTLnGbaYGWA7vB1ped5o8HDzs8
X-Gm-Gg: AZFdTZeA8r/rU64iD/svHLKd0WK4CzF5S5wsZAG/FHbxyXdHY/YyPmUuDR4kFun2bkY
	0nBQW/XupyVcngZfpLE+uS8ErJj7sf+561eU/a1QBVgji9EW7dVGxDKbhuB0WTFf1+ks1Qn2g77
	W7B0D0N4SV/d/n3boOrn3roLBCEO1RQg51oIZdcRs6UlsSJ+OwjSxdAYX13GhQp7VzWuYePW9aN
	yo0C53wie5yPlta7IU85s5FU0u+/J/gnUYsF6zcqsgzTXOGZwKeYyagRUGasFvV2T8UHh8LN5h7
	NLIydC0ktN7S9QyJXdVadJTi+ynWMgMDitKtnA5nIFx+/TVExTVBcK1V2Z9zxiRDfD/+q9dgEJy
	qRBL5rQ4csuAhe+FN0Xti35tC4XV/KC1qz5DGIV9gnmZJ/LHI3rR6+yY658Ss7u/IiABvX3eM7Z
	EkjO5qRg==
X-Received: by 2002:a05:6102:918:b0:7db:21f1:67bf with SMTP id ada2fe7eead31-7dd90891b50mr1806065137.17.1797861840186;
        Mon, 21 Dec 2026 06:04:00 -0800 (PST)
X-Received: by 2002:a05:6102:918:b0:7db:21f1:67bf with SMTP id ada2fe7eead31-7dd90891b50mr1805989137.17.1797861839691;
        Mon, 21 Dec 2026 06:03:59 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm939444a12.26.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:34 +0100
Subject: [PATCH v3 9/9] arm64: dts: qcom: eliza-evk: Add native HDMI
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3266;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=toSudAqPceXP/FrLYK9rMDL/o7I8z9+YmJ8HrDCGs0I=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHFNjUyh4ZizAj5UnbijbEZbEmXWM3XB7bDV
 u3zyAO+2BiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxxQAKCRDBN2bmhouD
 17WzD/9jCNbAsjuajuA8LAZ/y49Z1ffMmW/Fr0DU9X/z6N2AE04RwEcvbSWBs6KI41xpaf0KtBS
 Qq+oLHo9rcIrkx09Jr1hVrRcWZGUa2BJS+9tVhZRbr80fL+mHncQzIIBm1ydCC8zDL4TMaq79R3
 zoSqlcpvDhRshQWql+SZsvCQ7Bpy+Yzli1VGbaSXqtPojC9rKynALXZ05wzCxBL7W7E3QX6KVfS
 vbiXd81s2RS0exRAG4x+NeOF2gb3YiGZezqrbPkMpgBcA0XMut2Y66vDDZF5++WsOLA1JMNMcK/
 W6Lm+7guHTsg4kgNncdEh5YwfOqkf5FuJ/gGIwfSoD8xyup4cUMyq91Eh+YuZo7q+opBHgv366L
 eYunSP3WR28sFnX3d9qFmmw6O/19GGNIiK0xZkO9fLSXKaBqCjHxpoaOT6fMVrTYVCTbKqPQtGu
 tF46taWOgjf/T1UZelSZ/dyKQsqwgrhYmeCy295/qE1+/uBF9uMARAtWrN9UXs645CHxyXbZbwT
 /hj0chElydCcakgFY8Zi75N6dK2IvvZCPXgiQ/AEMe6J9VjvVVz1bag1BggQffZL1H93wjqjDHj
 53wuupuYiAroZiuIMrx2xTX47l61IDBW1PYgIfP67S85kDRdPQ0AvQswOCvoiUF0tF5Sr+HFcnA
 RlydXyONIpXuuyQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: T9zVgbezKyW9fEqAXiQ6iU4OgpPIHv1a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX3Co8vTdu0TLG
 U1YFipRi7bgcbsQ0W9/3MvtrwXXbf0O15avvWgex79azxiHbqxFYEzawwV6k2O5eyC5a+ufu8g/
 AUhzUnyu++JTXAyAe//lEt70tBocQSo=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b2931d1 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=zC-t_P1c5xh5SWU2YfsA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-ORIG-GUID: T9zVgbezKyW9fEqAXiQ6iU4OgpPIHv1a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX/WxiSIrctlRU
 yNarENanZ8EjHzNNDAzEga46YedBbdHxZ3a1oKA2jj4i4RtDZ3D3eTMjPaaHce8Vrt6EaitSi/3
 +LtY9r0IAScTOL9bDRdAEWrSmin0xWpdbB+7feZxh2RXjKpwZeCuXQ2XFI2GjZXT//zxP45syqb
 +QZnNb2QW0nWQeMZLc3XCH66o3nOD8GtCmtkuNkm6b0/vH0WMQE2+8RvSnyVZBb0yeA/CgfPWpk
 6h1y/6kARNu1rgmxND6HHyc/h3mZUPOIzY06wMzi6B3aZ/o89F/Imyr0UF50cca49cEiEcSwTNk
 jvc+IE6u8vPvFjbF9DoevwSm7Tv/i+jI8NYy8gnsg661lpFok0WbsKjzwFB3GPJQxCGvis4rl8G
 1LJslV9RHL2OIkSP1er5TL/ZQX/iyx54NnzDgybMKIDkck2ZkXkO1TUIirHcfiAfvE7mvL5tt5H
 Gjox9mMTLILHnRQjNKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210033

Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
DSI2HDMI converter.  Add the first one, with the 5V power supply.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 103 ++++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
index 02e58a4bc91d..5807402147be 100644
--- a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
@@ -27,6 +27,29 @@ key-volume-up {
 		};
 	};
 
+	hdmi_5p0_reg: regulator-hdmi-5v0 {
+		compatible = "regulator-fixed";
+		regulator-name = "hdmi_5p0";
+
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&tlmm 184 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		pinctrl-0 = <&hdmi_5p0_state>;
+		pinctrl-names = "default";
+	};
+
+	hdmi-0-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_0_connector_in: endpoint {
+				remote-endpoint = <&mdss_hdmi_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,eliza-pmic-glink",
 			     "qcom,sm8550-pmic-glink",
@@ -249,6 +272,34 @@ &pon_resin {
 	status = "okay";
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_hdmi {
+	pinctrl-0 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_active>,
+		    <&hdmi_hpd_active>;
+	pinctrl-1 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_sleep>,
+		    <&hdmi_hpd_sleep>;
+	pinctrl-names = "default", "sleep";
+
+	core-vcc-supply = <&vreg_l2b>;
+	core-vdda-supply = <&vreg_l4b>;
+	vddio-supply = <&hdmi_5p0_reg>;
+
+	status = "okay";
+};
+
+&mdss_hdmi_out {
+	remote-endpoint = <&hdmi_0_connector_in>;
+};
+
+&mdss_hdmi_phy {
+	status = "okay";
+};
+
 &pm7550ba_eusb2_repeater {
 	vdd18-supply = <&vreg_l7b>;
 	vdd3-supply = <&vreg_l17b>;
@@ -323,6 +374,50 @@ right_spkr: speaker@0,1 {
 };
 
 &tlmm {
+	hdmi_ddc_default: hdmi-ddc-state {
+		hdmi-ddc-scl-pins {
+			pins = "gpio6";
+			function = "hdmi_ddc_scl";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		hdmi-ddc-sda-pins {
+			pins = "gpio7";
+			function = "hdmi_ddc_sda";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	hdmi_cec_active: hdmi-cec-active-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	hdmi_cec_sleep: hdmi-cec-sleep-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
+	hdmi_hpd_active: hdmi-hpd-active-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <16>;
+		bias-pull-down;
+	};
+
+	hdmi_hpd_sleep: hdmi-hpd-sleep-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
 	sd_cd: sd-cd-state {
 		pins = "gpio58";
 		function = "gpio";
@@ -342,6 +437,14 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
 		drive-strength = <16>;
 		bias-disable;
 	};
+
+	hdmi_5p0_state: hdmi-5p0-state {
+		pins = "gpio184";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-low;
+	};
 };
 
 &pcie1 {

-- 
2.53.0

