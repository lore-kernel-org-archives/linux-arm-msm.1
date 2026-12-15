Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318815;
	b=lKqt/vXAZUprCQFhfzL8/CCs7JrQx+smIWCNhJoPm9lJX0kNHGqu75ndLJoO//5x2LpA
	 YU2sznn9JKCi13fB+AK8fbCON1yE3QiLJnmfBU9NzgnjeGddO1hKH4/ijchQlMTm5PnLd
	 8PJM/7AYp6gnmTsTaYYywSN5OaALRvdHt/pBFeThJUQa0gveENLhfu6htQykkr711bHjl
	 eexXwG6ImMH2ZbURmMqpH8FHTqLFqYQQQ/vfNibBSMXjAMEcwKqnPV10BE3Ny/FM6j3Sk
	 K2ngSc7pWqq90NLxFx3k3jqj72zxlMznum2iingABCFxhkGci5nWwhNDwyeGzeBwkTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=;
	b=IkE/LnPECym3p/tSIOBhVlank6hdgHwTf5yFFZencHWbWRUpcWJc3JtFB6ONT5Fcya8z
	 TpS+gn/As36DRf+X1yCyc8PSEUP/BOYsM+vDGUxrSjpGk45CP52bZgG/+5T+p/3A4LUSE
	 aMhIiooq6soIJ28iDBcZKZn6sziFMwHHXnRUYJ4/1jpVEu3MP6b2aPCTyG3EkG7lZvsSi
	 sCu/tFgbC48yIEODDXA7kuVrOSuyHv3BzfmB1P+sUk/zJCOhrhLvNsfTKgqv2aWGUxGuR
	 +clQYh2RLxVDHQ1H1ytzDtsthFnOLUejWjl/XSmGC9/MKb4Be7lS5niJMTNMatymswA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n7kYr0/2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4+iu4w0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CFA7606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CFA7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n7kYr0/2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4+iu4w0
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GY1p1867654
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=; b=n7kYr0/2Tb/pS9nO
	P4mSWSCFjSw801b6hx00sBmXn8RD6aLWhPPsg/kClJ3W/Kk3Pff2P4lSzqWBGaxK
	kaPyAlAevw4dEOcFgOp782EGM0vG1VNa40TjjFTh4klDCm8q1uSPs3egjFp6LYWT
	v349L++TdWN7k5tZqEQLff/c87VCb5dKQUC7UUDOsOL/THh/2Tcw7Tkimd3nY6CC
	T7HtWyC9T9cWk5ue87V9PqWFIUK8eNund1NaTs+8pv6jstVapW/YjXBj4t9YYd2N
	AAXQYGkYTbb0/Dj/O8GG97o21KwxryVLm6FYjIkkL/z8TOT3Q/t8GHiZ/GpP47GV
	ngzoNg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcmdsc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:13:34 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so374447a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797318814; x=1797923614; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=;
        b=T4+iu4w0BHRqWe7Gp3MbAr79UZ063OeTtW4iosBmNGu844J+T113/4VkzVUBlz4HMb
         3jQaYHKNXqPfhJeOgLBCRn92rv6IDYQCYyWukMVt9Z0utj9KJTxYP1Np+9U8xLDrvTV5
         2Jy0sGNh7MenQTwnIyS0XMI8Lsv5FoRRqNDnP7ubH9Vpy/pnpHNgEmsmf1wIto/sUh9U
         KV+s0cqFFd7aE/gsRB8UYNMFe6mloKTI/uG8CNRdjtFdERT+AVZhSJlCLhOODLLZ26Uo
         bLHezx/+7Gf+tnfr7NaxfubRzSg4VBZwR/alcpwGq/gHsWj57KsTc9B7SKqjsUUQFBcF
         HByA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318814; x=1797923614;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BlirIxSZf6bmxGq7YpyQGQCf/+GhsuDBl3EyEkecXdk=;
        b=JObICHP2xyStkFeTWnikZzeGfVBLbgBeTzoPnS0t7cXpxsjgPs4K7aI0N+uiudoaix
         MQC8Zy0YyeUgQflQ4cUCjZlLO3t8gLvuHYX7tyXF66+VetyLzry+AU+L4dEnh03zG+AH
         YM/iWWwjOmo7GLMmzPiAD9sxycbm66d4xRvybi0Oz4bg7wOOEjBkRlfR58RS8T/DmMpv
         7iRUvZuVrSHOR31DvTF4DKv0sMpY02jTjM9L31IWruW8sbB/59rNHNS6Srnxoi5H4Er+
         SlFmSNG/wSi34ezNbiUUtOOWqqo51SUQl2GpqZMyPHjhNmBPpmDpNW+ckGlyCnvQASN2
         8u5w==
X-Forwarded-Encrypted: i=1; AL+hErFCug+soKvxXn8Gv0MPEm4vLE5OytWM6HKUTc4Y6FLPlSZBxnujFn1seRqLEp1LJ9yQQCRzsTpo1cLg3hC6@vger.kernel.org
X-Gm-Message-State: AB4q+uEBQrD86eSKrPjmZFIzilCO/P5kpprMcsBsbFJEiYkj4lnfr3+k
	7ifJiM5tkuGS5mxmtnHQCQ8/LBrtj9nqxc+uz+N4q2EFuxDgIytwFx7U1bXloHBSZ+wpPoKrz9A
	Ie863AzDBGXqvCS+2Q/E4F1mWANXLALNIlkZBPiKLFtrFiSPJzU5efyi3pq/r4Zna4/NR
X-Gm-Gg: AZFdTZfsJYjKwDfl9Xd0lV4L+GXDLX4ealMpp5ZEMeADuEqo6eD5zYHhxgFs9Fz381Y
	UISfG/UWOYQWiUAjlsNcDISu3JJ8lEgwfzBjJ3QOKOg7UJPsOwxglNBXUDo8vIgRpt5tqZafg2S
	5jA7izAr9s6ZhDacLs1iLsH+xct3a1smBNV7kEZptUEIv5lExYmUWxRkKg5HcuPximN3P10YcFa
	A8QsO4J99gq4Jgk8a1LbmKJUX3sF+v0RAFAOlqyOTLr2eWkNWy1iZ8Dl6P6gzeVfh6gBIGhp79N
	fm7H9eg33B+nlFr1zFIdKC+v3mO0mBD5RGlPp2S1kvRQKCsl+WzUFMugRmSGqgc2CY7xj3Z1/Qv
	k6SFfAaOWfK/YItuhFZ/DLbVkbDd93r95uc9tfLtMjlMWzl2tNwtPDNVgBtmlkC0xyRHBnZsOlm
	Gz
X-Received: by 2002:a17:90b:4aca:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b931499134mr1202245a91.31.1797318813993;
        Mon, 14 Dec 2026 23:13:33 -0800 (PST)
X-Received: by 2002:a17:90b:4aca:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b931499134mr1202206a91.31.1797318813441;
        Mon, 14 Dec 2026 23:13:33 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm1995588a91.16.2026.12.14.23.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:13:33 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:42:46 +0530
Subject: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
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
Message-Id: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
To: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Nabige Aala <nabige.aala@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797318777; l=5462;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=37UsKuIwaKWHcFBVzJZRBAMRKKeqrpomz2ljS87crks=;
 b=s5x4/sEVXBwCqtIMqmzzdBhwvVnpH+j/LxoeoLTObXCyTYABVQ0BvuggDRRDGUsFVO6rB22Kt
 eM9WCXF1tjbAnTRCDJ9FlJMod/4TVEqaqbH5r62F18dnUGwUioeytNK
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: nDywQ9Di8hwMRD9BGfz_ibbLDMiaRT8K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX5N3bvDJONEz7
 6KE/jZXUgCbVnXMD8HXo1fecXidYwt+BmPd8eTZs6hmI7e6z+iiTPKYuLDj582qASKk6AtaviYI
 r8bVmzdubZKt9gv8+OhT7byMrLtAN5zSmhJ3cCqHL3piUhxR1amozFN05yGlvGUXwmgcmVjUbd9
 fVaDD5JI56m9hx2Z1a4quDKOtIQ4eiYplZg23IxHUWxGgTf88rcGNKW2vpoIuMfb0yzs33yXNpB
 9cgZMc3PqhdPmOrfRI6G6Jbf3yGUHRkWNX2eylKS45jypKGI2bXXq6TE4VmcVMj+POZIsLMwuky
 +1EcJlkj3YYqzfaWIUXMZMQLp/ZOg5LMOzTxn6K6W9GPgkSxzePtJyS4nFjGdTXMTyDbPVAKWsw
 m2j2mB3u/vlLpIEFu2ajJJ5DPPlNYf/3pXVS1ua2+K6wTyuNn3dL1H9raxWtmrVVaetdabfoQgD
 mZE11brD7jSZbz9eVLA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20e89e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=4OHBDxuNJHQT2aTpCosA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: nDywQ9Di8hwMRD9BGfz_ibbLDMiaRT8K
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX/8uBDa1OlxhN
 N1kjYevfu6gaZjKXani1TiZ7EG2EQ3sa/5wZcBZJIBBs32icDx9+ffJaISmESAb89LGezasNTxF
 n419fRny5uAI1ntxxv6eoLiRQzCBNqw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Enable HDMI output on Glymur CoB/SiP, Mahua and Kalambo CRDs through
their shared glymur-crd.dtsi.

Describe the PS195 on i2c13 (qup1_se5, GPIO52=SDA GPIO53=SCL). The
PS195 GPIO11 is pulled high on this board, selecting I2C slave address
0x48. Add the three HDMI power supplies with their regulator-enable
GPIOs and pinctrl states.

Connect the four-lane DP2 path through the USB2 QMP combo PHY to the
PS195 DisplayPort input, and wire the PS195 HDMI output to the HDMI
connector. Add the GPIO126 HPD pinctrl state to glymur.dtsi.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 147 +++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur.dtsi     |   6 ++
 2 files changed, 153 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 5960980a67dc..1b3f36a050b4 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -63,6 +63,17 @@ switch-lid {
 		};
 	};
 
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_con: endpoint {
+				remote-endpoint = <&hdmi_bridge_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,glymur-pmic-glink",
 			     "qcom,pmic-glink";
@@ -142,6 +153,53 @@ vreg_edp_3p3: regulator-edp-3p3 {
 		regulator-boot-on;
 	};
 
+	vreg_hdmi_0p95: regulator-hdmi-0p95 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_0P95";
+		regulator-min-microvolt = <950000>;
+		regulator-max-microvolt = <950000>;
+
+		gpio = <&tlmm 55 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <1000>;
+
+		pinctrl-0 = <&hdmi_0p95_reg_en>;
+		pinctrl-names = "default";
+	};
+
+	vreg_hdmi_1p2: regulator-hdmi-1p2 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_1P2";
+		regulator-min-microvolt = <1200000>;
+		regulator-max-microvolt = <1200000>;
+
+		vin-supply = <&vreg_l18b0>;
+
+		gpio = <&tlmm 54 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <2000>;
+
+		pinctrl-0 = <&hdmi_1p2_reg_en>;
+		pinctrl-names = "default";
+	};
+
+	vreg_hdmi_3p3: regulator-hdmi-3p3 {
+		compatible = "regulator-fixed";
+
+		regulator-name = "VREG_HDMI_3P3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 170 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		startup-delay-us = <2000>;
+
+		pinctrl-0 = <&hdmi_3p3_reg_en>;
+		pinctrl-names = "default";
+	};
+
 	vreg_misc_3p3: regulator-misc-3p3 {
 		compatible = "regulator-fixed";
 
@@ -558,6 +616,40 @@ touchscreen@38 {
 	};
 };
 
+&i2c13 {
+	status = "okay";
+
+	hdmi-bridge@48 {
+		compatible = "parade,ps195";
+		reg = <0x48>;
+
+		vdd09-supply = <&vreg_hdmi_0p95>;
+		vdd12-supply = <&vreg_hdmi_1p2>;
+		vdd33-supply = <&vreg_hdmi_3p3>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				hdmi_bridge_in: endpoint {
+					remote-endpoint = <&usb_2_qmpphy_out_dp>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				hdmi_bridge_out: endpoint {
+					remote-endpoint = <&hdmi_con>;
+				};
+			};
+		};
+	};
+};
+
 &lpass_vamacro {
 	pinctrl-0 = <&dmic01_default>, <&dmic23_default>, <&dmic45_default>;
 	pinctrl-names = "default";
@@ -584,6 +676,17 @@ &mdss_dp1_out {
 	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
 };
 
+&mdss_dp2 {
+	pinctrl-0 = <&usb2_dp_hot_plug_detect>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&mdss_dp2_out {
+	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
+};
+
 &mdss_dp3 {
 	/delete-property/ #sound-dai-cells;
 
@@ -895,6 +998,27 @@ ec_int_n_default: ec-int-n-state {
 		bias-disable;
 	};
 
+	hdmi_0p95_reg_en: hdmi-0p95-reg-en-state {
+		pins = "gpio55";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	hdmi_1p2_reg_en: hdmi-1p2-reg-en-state {
+		pins = "gpio54";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
+	hdmi_3p3_reg_en: hdmi-3p3-reg-en-state {
+		pins = "gpio170";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	kybd_default: kybd-default-state {
 		pins = "gpio67";
 		function = "gpio";
@@ -1105,6 +1229,29 @@ &usb_1_qmpphy_out {
 	remote-endpoint = <&pmic_glink_ss_in1>;
 };
 
+&usb_2_qmpphy {
+	/delete-property/ mode-switch;
+	/delete-property/ orientation-switch;
+
+	status = "okay";
+
+	ports {
+		port@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			/delete-node/ endpoint;
+
+			usb_2_qmpphy_out_dp: endpoint@0 {
+				reg = <0>;
+
+				data-lanes = <3 2 1 0>;
+				remote-endpoint = <&hdmi_bridge_in>;
+			};
+		};
+	};
+};
+
 &usb_hs {
 	dr_mode = "host";
 
diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 2e347c7e8f43..76c48d939ba7 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -7012,6 +7012,12 @@ data-pins {
 					bias-pull-up;
 				};
 			};
+
+			usb2_dp_hot_plug_detect: usb2-dp-hot-plug-detect-state {
+				pins = "gpio126";
+				function = "usb2_dp";
+				bias-disable;
+			};
 		};
 
 		ctcu@10001000 {

-- 
2.34.1

