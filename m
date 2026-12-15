Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341713;
	b=Omt9S+/F4mU8c6d2Hr+ATlBGI9/Iyu+yOcl8uUnrqRY66qiQkqiA8iUpQ1+qWvgctEdr
	 H9PWFcX5i+fXuILnVx+/eDw69W0mRAwITfbj1v1HfqA8/z/sn4NjQkDJDskljLWTsAv1h
	 UbrApjWOcv70GYPDhIRHUIUyhSmP4Vpd7n+lLLX9CBxnhBa9581rbTPSAXrT2k/6xIyQN
	 X3+k/TMqd18kxkpTiIGKJPhcKoV7JPmCXFkkzgTneZbJ//cP2OQ7DDApZ4lxWCm7y1Aqx
	 raB71+2aNkztpb8SuROyCXjjyP4PrAaG0k8H0W4AMsBrE3q6PwDqP2AvMRL7tXYZmJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=;
	b=VKXDQCf5mm6ZUAAG7qXc3wGtPFaOaywLvnDbCIGLtJSF359ng7/NWGsAlqGgOO4d7XAN
	 6bIwQ50coetWj5+QZ6NcraJiiuzji9pmeBCkvSNoN+PbYVK9vrrsroLnceXY2AGNbuIh4
	 P4RUS/4lVUWZAnrNnZLGlGE+Hk1H+w5Pi6p1nAsaVF6pASD60PgT1/Py8aKE96glbEeTo
	 5OIbPbHQ0ODPXfoM2keceumhs+zcxh3S2nRXYbUC5Ha4vXzC4kZ7feToszpIPj+4wi8A4
	 TegH6ykBV9MoiJGDnExkP7h5lyCWrwF4bXXlwR7zObw02rycr9RV8XoH+mUdrTibXQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohFRxZUY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KNwLbqcd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E85F606A332
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:35:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E85F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ohFRxZUY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KNwLbqcd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Yak1263470
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:35:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=; b=ohFRxZUYyTisCIMg
	0x3r2iaB6rduL1IoQ6u4juIKjH8hRKKSXAZnM7LrVvdc27ZaYxXn5Dnqj+7IRjLM
	lfVZD9l424PSDzarZ2UIgAGnJhW7atmo/ijjuYKxLbwUaz/Nksv8AC+/RPyAOLiS
	xYQv3XGtD9zIC+8ksLgXu2yhSHZYTpPakspimWN9qDwu2vV7ogov5XLYE8QjdBC0
	Cf3afzrgZzYzuzszMtfi1xYyUaDjMzTPjp4SNzkwvsB3odR9E1iYX20h0AUR5fSm
	+WxsMyPAo5jhXo7nus1E+vdvWphccYXocVsmbmFr4vf3DUxGLewgUgDch/q6Yuml
	Oc1p/Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf31uw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:35:12 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so699548a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:35:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341712; x=1797946512; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=;
        b=KNwLbqcdmB5Ta6HHeTiC62wx/H3DL7XohHwlvAfkWjlAyUZhVFl8+ol7TtjQmIbYow
         92J4xdLl10yKKuq6eCxbY6W61cHFxQIjbMhpwLw7RAqpt9zcM4ZP1BU+XwkkiEfMaCte
         49dyljqwCWAUOxwUNVmlcC7kU0y6YgyHup7Oo+TrVCWcIgYYF9mDs7tlW5UWiKomNLL4
         v2N0QgZ4XbPEoTgI855256Nvy/8i7ts1HSDKUdc2M4Ms7aKzbZ+IkDPvzXRuvMOMr93n
         ZLTEBRGrLworlSv/MIHfKGk3sL2eNl1iis/vFZijLTXubULO0XapEI5oRpA8AlavRQR7
         4Oxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341712; x=1797946512;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysQfUeenYrOsGk4+mjMlsCcwILDaYRhV1M2QFtDaU6I=;
        b=QrTw9N/p8Us6doSYRc4FVS4AXvY1B6B6CE2Gof657QfUys+Lp7AutiZpaBFqxQyans
         9zuY6EP8xEjf/GBtuAv5iqsqkv19hnSS3EAa4lFrzqKgc/hrPVfKdkJVuJCsm8mJy2mW
         DWB14ILfGA79qUfLdYc0u54DSc3V0tXzTJRiTtcmzkOqLVZ78aIr07ufEyrYVkcMBRbi
         82G8JlTz/iDTDBBTeK5DpHyC9o82W/VE7IhKc+hqDIXtmyKzNM7rJAc5PwEgEgIUEbPi
         uQa9ZayDykv8sNeBbAlWcuMj4Lq/39jgPpDUVt4WQY0i8gHeXia04S5+OVCg1RRMh0To
         u9qQ==
X-Gm-Message-State: AB4q+uFPXhAMGL6aEuaXDFrRuHKqQuOQ8+3NPRqOSZcWmXAMKfdtLqri
	aYuPgtTgoOgw3/qyS7q46YqM2sKQtNvfDSKE8XWJJ1uU6ZzXqkVPScEwCX6zkbEI8jPI5ZKq5Nc
	Esas7umO73fRxkUwNUA3N1CQLW81Bnu3OAMgDxV6LvYxGIRf3jQFLB3EYdeeSzABuT72m
X-Gm-Gg: AZFdTZfy8/7O4iCTNusKuTRwGKCfbgbQTJH0ADrx5+GQALT4zguy3qk0uDTDx8N+U9u
	xXYx993pTa4DjFuVlatfTqOyz1S5Doqec/Bj7ySTBXTHoV21+mMjIJ3rIo3EI7OU8k/bnuliSzN
	xfGntMd3BwbiFEO4nu3X04vfDRv4GY3c9dL/I7Goicq7EUmyFtPLF4F8Lp8zTvGlhKgbtfi7ONw
	OpGeLxFavFrAf9oGUtoHmXUwvzk4EWu52hsDi7UXPGajynUVHaqM39ak2/CeC8cGtWl0+Dv4phO
	0Dnbq+sFkHG3wbek2slD9B4eVNsnk5oFyO6gLlgojrFco4CyCtZa2IzZYy3pxm5xwjsz1DnF0zc
	q7syF7tpyApHiz+GwuABMo3gHuYmieFsC9QffkHtl6Wg0N1JUrCV1UIfGUUaXb/4WXcdhWLEIaw
	==
X-Received: by 2002:a17:90b:17d1:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b931af3602mr1811988a91.14.1797341711715;
        Tue, 15 Dec 2026 05:35:11 -0800 (PST)
X-Received: by 2002:a17:90b:17d1:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b931af3602mr1811336a91.14.1797341696936;
        Tue, 15 Dec 2026 05:34:56 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.34.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:34:56 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:41 +0530
Subject: [PATCH v2 16/17] arm64: dts: qcom: maili: Add GPU cooling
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-hawi-gpu-v2-16-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=7409;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=QQ9KHVAGfXnNfcM1u3abYws3jtO+tAi3MZguVKEFpvU=;
 b=Fv+Tp9eeIx9PQwx0tqr3Ht8p4gXloizcGqUad+Ukx0D1F6jVmNOx7d6fYbzkjt3nPvlalSt4L
 /VTTJgPOSWSBNG217VAo4DNEF8yHSLtr9+sJsEGCpeZSgGzdKwaN3g0
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b214210 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=XUNVTBDge4UIHmuBCOsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: Fh5JZGXIYUD-B_cquqxRrkTPCsp9JsH4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4G/1lmsN/+Ov
 G/t17v8fC1s67yT4RPAkRf2dyL4JjTtSlWiktrhLyt4Wg12Ay9hQ0SeBH28D84+gWTbGUyW6NEC
 V3AekwyLwXJ+IwcPlYMf2aTNoWhgeilYmMvxqgwAJhFZZD2iSpc0udJd1Z4qQ1hIzIK6+Mx5uXW
 GrkQWxYYOaCMnzzUZhLLiZrwQiRat3J/dacJAZHgZQClXAjeaWpK8sratZmRykGDozRL94OWr2X
 o+5r1gzzByb/Oq6IokP+mJsda58fxCr6dI6BPOIE1NCUxciZMYDzQIj8feI2LX/tIDGxNSfVcZL
 2N9LJr7kpWD+yDqluLU8ccSgEjRj+UpURt9/bcCYPy0JuVppHKk4e4RMa0ZI1ExYZqrCbmW8S8i
 ilaQU591V9yncmw36TBfIdkDFlZjs1CwTMpX0XUYD2kFJzUJ4WDvqKYsmMN6Ux/m1J75ISCJdqm
 xwALfwmU/2Hr0XXf9CQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX1J8YhsZQNSYp
 YvyV6llcec+eBMbcOxjfn/GitGChoAzYWJ5UcaPkNwB/fKHoPYEYZ+4L5caDFDcKDcMu+rMy4RZ
 rSQTmK/TzoL56kYhKcYFSEW1MXD+z10=
X-Proofpoint-ORIG-GUID: Fh5JZGXIYUD-B_cquqxRrkTPCsp9JsH4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

From: Haritha S K <haritha.k@oss.qualcomm.com>

Unlike the CPU, the GPU does not throttle its speed
automatically when it reaches high temperatures.

Set up GPU cooling by throttling the GPU speed
when reaching 105°C.

Introduce a passive polling delay to ensure more than one "passive"
thermal point is considered when throttling the GPU thermal zones.

Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili.dtsi | 166 ++++++++++++++++++++++++++++++++++++
 1 file changed, 166 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili.dtsi b/arch/arm64/boot/dts/qcom/maili.dtsi
index 2305ca2753de..535146abd4cd 100644
--- a/arch/arm64/boot/dts/qcom/maili.dtsi
+++ b/arch/arm64/boot/dts/qcom/maili.dtsi
@@ -19,6 +19,7 @@
 #include <dt-bindings/phy/phy-qcom-qmp.h>
 #include <dt-bindings/power/qcom-rpmpd.h>
 #include <dt-bindings/soc/qcom,rpmh-rsc.h>
+#include <dt-bindings/thermal/thermal.h>
 
 #include "maili-ipcc.h"
 
@@ -6575,9 +6576,17 @@ ddr-critical {
 		};
 
 		gpu-0-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 0>;
 
 			trips {
+				gpu_0_0_alert0: gpu-0-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6590,12 +6599,27 @@ gpu-0-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 1>;
 
 			trips {
+				gpu_0_1_alert0: gpu-0-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6608,12 +6632,27 @@ gpu-0-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-0-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 2>;
 
 			trips {
+				gpu_0_2_alert0: gpu-0-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-0-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6626,12 +6665,27 @@ gpu-0-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_0_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 3>;
 
 			trips {
+				gpu_1_0_alert0: gpu-1-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6644,12 +6698,27 @@ gpu-1-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 4>;
 
 			trips {
+				gpu_1_1_alert0: gpu-1-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6662,12 +6731,27 @@ gpu-1-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-1-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 5>;
 
 			trips {
+				gpu_1_2_alert0: gpu-1-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-1-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6680,12 +6764,27 @@ gpu-1-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_1_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 6>;
 
 			trips {
+				gpu_2_0_alert0: gpu-2-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6698,12 +6797,27 @@ gpu-2-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 7>;
 
 			trips {
+				gpu_2_1_alert0: gpu-2-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6716,12 +6830,27 @@ gpu-2-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpu-2-2-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 8>;
 
 			trips {
+				gpu_2_2_alert0: gpu-2-2-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpu-2-2-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6734,12 +6863,27 @@ gpu-2-2-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpu_2_2_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-0-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 9>;
 
 			trips {
+				gpuss_0_alert0: gpuss-0-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpuss-0-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6752,12 +6896,27 @@ gpuss-0-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_0_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		gpuss-1-thermal {
+			polling-delay-passive = <10>;
+
 			thermal-sensors = <&tsens5 10>;
 
 			trips {
+				gpuss_1_alert0: gpuss-1-alert0 {
+					temperature = <105000>;
+					hysteresis = <5000>;
+					type = "passive";
+				};
+
 				gpuss-1-hot {
 					temperature = <120000>;
 					hysteresis = <5000>;
@@ -6770,6 +6929,13 @@ gpuss-1-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map0 {
+					trip = <&gpuss_1_alert0>;
+					cooling-device = <&gpu THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		mdmss-0-thermal {

-- 
2.55.0

