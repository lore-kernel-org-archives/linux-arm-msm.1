Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221016;
	b=pTOIb2c08HyeYj48wH40j5hmIOTWChJDUohuvmn1HFR1qnxofnH60CAFY7b3EJP6bjM8
	 ZehgJLTiaO0gxd4jYZ3AJJVjUCKfwVZzJ7eyog1bQmkwQu6FYMOttybuEexQDDljGtL5B
	 g1FgzpSJPHC5aOqM1wLMXmAxaIp2ZejArAIDwBBIu957JYKopuxhFr1JujN2AGGsMyyeZ
	 ZLs6XtFVVGgzlZCE4o7RlVktW/BPW7aaT6b/4bNoB6R8zaZD5yXpauPWHBW5p0k3QtYuK
	 DuabqXXfoffQSkvKxPyiUd3CCfFrldBz2g9FwXwqKAGXS5xDmZembSEf5UV9thQU5yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221016;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=49YFlJIWusstvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=;
	b=FQILHRzOA2u3dHIK1/p2yuUj+Df4XbaLhXy0a0ojfc5eBU2AaiJAjvkVnlOzccLwTHNT
	 Q6+ZtEFkKwwVoYop3fBcwB7m6NLdR62egYHEHiYj5/kpkxKz06HiIuCZw8lqjkyvtz4xs
	 gDo1s96hmAA3AmqrtMKMfHtnEWENElwXWSIMxkzdHpWox2EPMlrX33ujIGpGxRqYG20Dx
	 a1wOIWz6T82MSAfXLM6Fgt0vDE90U4OY9bty7T7FH/rLG55DkvrOgpGDruoT3AXjYjWlM
	 tkuNW4DPqeSAwShKinag5oUaF80zCI6bVQ8oR2LxIGuN95Uuu4zuBeaIn/Fu584fkEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMInoCcw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LqKyrBO+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C5A606A6A0
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 14:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C5A606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMInoCcw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LqKyrBO+
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2ABBR63653910
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 14:16:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=49YFlJIWuss
	tvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=; b=BMInoCcwPdUQZQ0A3S8K1lyPyV7
	kq2WqYjQrz1U+y9phgInEFoU7GSDmzEykqGPJLdO67Ds08EZ0qpDPggL6ye+DJ1s
	/MrDST944BsiJCVVSs4auTpbbJFF3LaWBcEsqrucO8Wch00SYdTBOZ8b8RktRSTe
	ZnOwUmkDWpsF4y+IRoPupceUC8PK3uk1NSpZG71AdiZkMS3vuVX4wE7PAljSgCF2
	V6RjQKJav4YB/wkrhxwSeq0YJZyNheATbe6vTrk+z2iF/SpXecG5+5KrmuMR0AE0
	HBYfTbRP3BJtYXIYyBKKllINuay1oIStS68g3d5aD3wUzLitkcyXGcoruGA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx0vw1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 14:16:54 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f02c63901aso120369405ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796221014; x=1796825814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=49YFlJIWusstvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=;
        b=LqKyrBO+tI990L1moeIA8dTun1V4Rr/lAy8J8CqVlfxycmok0vfHKFB3NYBBxyGD3Q
         Zdoo0sMykHxYOA7Nh1SHqL+mgH/y9fW7OcLfiMLI4PdepCL0XH3D1mXW+r64KeXs8Y+S
         Hr/gOTXYLSs+vXGlJsLlqM0IPf5gFryds+upshvt1929Mv3MDM/yB52RYWclZVMHRXOC
         gnNEVtc1cZb8VIC3UwWMW1ZFC1pDfzzma/TN7ba3QC3DjV+djTfJOn0sjCpndi+DyOz6
         IpCMsx82dc1CsYxY4RoXe00q7XjZijgrp9sR/ZaQyqDbTIK5nh6xdWPq+Y/eWHgUJE1b
         7s8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221014; x=1796825814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=49YFlJIWusstvMKsZ+oVD0CKvkAa52Gl/xH4xGcrTHY=;
        b=1Pz8AuuC7BNUncPBzUDpPnUH1zEVvrJj4qGr1nPjpxHr+CXheLWp0qWCKVYQedgLrJ
         zEGhwNSLorhJIAX8GyxAAAaB2XwZNEupP+iJ16tUch+opCQvMKeVoJ3H/mye/+5BOsrt
         uyIO+yUBTmf/FR7BftrthJ2169JLgT2UhYS50+egHYK0B/Cf7ToKmw60eEjZZ0gGz318
         A3dtIpMIrFtOFDZCw7uj6bkf0CcBaQwU9WJd7pQavjjmyFpQcBHSnFwmN/oDCbYnoF7n
         Hm20thEy2CYWp1hJBRtPDr1N9taBfhWU75ipimnx7pEljaMQ3HX910i/pmy/7XUJ5Goa
         zNnA==
X-Gm-Message-State: APuU4Z8cnHU3cnWRLdNb+ILXISCvEyaUj6ooy8GDcKRG5O1ANBN4BsOf
	0+/aA284MmnIh7vAaRaKRwJKCOW1DmkDFAaRa4Y6G6QvFfMmYbqUrUL7LX394QedUR1MDMa9GO+
	1T72F6nWiIGT6ucZuugNEwM8pGbPUwXL65LA52iML6F6fVEKXDeyqHVeI1u9jJyoT9tpb
X-Gm-Gg: AZFdTZfJjbwgUAMFI6Y+OItwbsC8lVu0flgL5o/DCwh8Ub0HIxyH+CdALDX6rw6VyU4
	spKYZuJ/6rhuh6HOgreioOLaMkYozH3CO2CJ47aqgOiAWknZL2k1E5YtRLzNcutUNdCsHHINkKS
	E+v2eghaPxH3FsCEqai6+BzjhaLOEbytBNIx/uVZkpgPPdE0KC6EJTbiwoKjSJ/iiKcKChzecty
	qlxTNih228ewzSzJ1+eyhUu9OJaSBSFkiCz5aq77tSMyWwO+TsgksgxYWGFoEp3tk7vyOASY1GC
	SLxCNOCAacuveZJRPeWa+z9DpbnX5OgP9NhybGABDli80vY65euBz56elcWb+eQVGoyniVRcyZ8
	J0cLU9GTMKVjlghsigK+r0wvubPTwXE4rd/HRd32A/szxH5yZnrTTgzPguvz0sM0FM0mjhvqYmv
	6tWgJ59e21dapCJ93ULscEqwXhorLsZPjtrI30OjMPYGI/1U4dbbJmSqM=
X-Received: by 2002:a17:903:19cb:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f03f1c007dmr446404485ad.37.1796221013559;
        Wed, 02 Dec 2026 06:16:53 -0800 (PST)
X-Received: by 2002:a17:903:19cb:b0:2ed:101c:480a with SMTP id d9443c01a7336-2f03f1c007dmr446404175ad.37.1796221013040;
        Wed, 02 Dec 2026 06:16:53 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f14c8a7281sm54505545ad.61.2026.12.02.06.16.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:16:52 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v2 1/2] dt-bindings: pinctrl: qcom: Add Seca TLMM
Date: Wed,  2 Dec 2026 19:46:42 +0530
Message-ID: <c4cf2f1fa386fb5ad4d58ecd87882579b336ecff.1796221003.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
References: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b102856 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=RS--hHaVoNrYE_hnkMsA:9 a=GvdueXVYPmCkWapjIL-Q:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: ZhOWlOr-L2JVPZ-pID2CKJWJEQdknfV2
X-Proofpoint-ORIG-GUID: ZhOWlOr-L2JVPZ-pID2CKJWJEQdknfV2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX5LbF/IdsJHp0
 1MjpszNiZkLPo+Fs5sLdcOqXoHR3rtfh9g6ISsMzYdUq51RB008L8B8MDHkx5DYIkBA5M+CRU7V
 v7t8X4ZDzBnYy15fr1Xk87fc1lZ+qUA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1NiBTYWx0ZWRfX/WFM+09+5ZCX
 OfS9T3kutxKFmT7kWnMjG36ok4LPJ2AbHT3mkSsYid8H8pbHrSJin843vS5Mntq/xQ6etEEKEyU
 4E31nSEQf4mJLGd1KB0sjri94PYbQc4eSZhi4tt+VjegOaMCBp3/SEAx+CCHenPsCKOCXng1qjz
 e5AoI7H/BHEugtu7ZIkBX8/xv5i51vmmmmT4LCnfm/5Mc2u2tyAhJeQiwPOi4iS8FvNwcsJo9Xu
 xdtjyYn/ozxmTAA9YLd04Hbr7GKhnu60Rw9YXmRGVNXUMPC6xMQghFG2K1HR6vhQTu32DSeDyIn
 YbEbPkfitMRg80Eqzs4ImtJ9tNK+5qB6Hq3c/xazagpcpZ+3B351y776RKDupJ3FVcPI/B2qKGK
 x+uzaphPe8nepx6TXlASE90L3q/SrKNQytagkX1S/kOFJEEMRTiI6gxO5ibnu7pxfzfuzQm7W9A
 8gy0gL4X0KypYwoHk5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020056

Add device tree bindings for TLMM pin controller found in Qualcomm
Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
 .../bindings/pinctrl/qcom,seca-tlmm.yaml      | 135 ++++++++++++++++++
 1 file changed, 135 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
new file mode 100644
index 000000000000..be683e31332b
--- /dev/null
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,seca-tlmm.yaml
@@ -0,0 +1,135 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pinctrl/qcom,seca-tlmm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Technologies, Inc. Seca TLMM block
+
+maintainers:
+  - Yadu M G <yadu.mg@oss.qualcomm.com>
+
+description:
+  Top Level Mode Multiplexer pin controller in Qualcomm Seca SoC.
+
+allOf:
+  - $ref: /schemas/pinctrl/qcom,tlmm-common.yaml#
+
+properties:
+  compatible:
+    const: qcom,seca-tlmm
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  gpio-reserved-ranges:
+    minItems: 1
+    maxItems: 90
+
+  gpio-line-names:
+    maxItems: 181
+
+patternProperties:
+  "-state$":
+    oneOf:
+      - $ref: "#/$defs/qcom-seca-tlmm-state"
+      - patternProperties:
+          "-pins$":
+            $ref: "#/$defs/qcom-seca-tlmm-state"
+        additionalProperties: false
+
+$defs:
+  qcom-seca-tlmm-state:
+    type: object
+    description:
+      Pinctrl node's client devices use subnodes for desired pin configuration.
+      Client device subnodes use below standard properties.
+    $ref: qcom,tlmm-common.yaml#/$defs/qcom-tlmm-state
+    unevaluatedProperties: false
+
+    properties:
+      pins:
+        description:
+          List of gpio pins affected by the properties specified in this
+          subnode.
+        items:
+          oneOf:
+            - pattern: "^gpio([0-9]|[1-9][0-9]|1[0-7][0-9]|180)$"
+            - enum: [ ufs_reset ]
+        minItems: 1
+        maxItems: 16
+
+      function:
+        description:
+          Specify the alternative function to be configured for the specified
+          pins.
+
+        enum: [ gpio, aoss_cti, atest_char, atest_usb20, atest_usb21,
+                aud_intfc0_clk, aud_intfc0_data, aud_intfc0_ws, aud_intfc10_clk,
+                aud_intfc10_data, aud_intfc10_ws, aud_intfc1_clk,
+                aud_intfc1_data, aud_intfc1_ws, aud_intfc2_clk, aud_intfc2_data,
+                aud_intfc2_ws, aud_intfc3_clk, aud_intfc3_data, aud_intfc3_ws,
+                aud_intfc4_clk, aud_intfc4_data, aud_intfc4_ws, aud_intfc5_clk,
+                aud_intfc5_data, aud_intfc5_ws, aud_intfc6_clk, aud_intfc6_data,
+                aud_intfc6_ws, aud_intfc7_clk, aud_intfc7_data, aud_intfc7_ws,
+                aud_intfc8_clk, aud_intfc8_data, aud_intfc8_ws, aud_intfc9_clk,
+                aud_intfc9_data, aud_intfc9_ws, aud_mclk0_mira, aud_mclk0_mirb,
+                aud_mclk1_mira, aud_mclk1_mirb, aud_mclk2_mira, aud_mclk2_mirb,
+                aud_refclk0, aud_refclk1, bist_done, ccu_async_in, ccu_i2c_scl,
+                ccu_i2c_sda, ccu_timer, dbg_out, dbg_out_clk, ddr_bist_complete,
+                ddr_bist_fail, ddr_bist_start, ddr_bist_stop, ddr_pxi, dp_rx0,
+                dp_rx00, dp_rx01, dp_rx0_mute, edp0_hot, edp0_lcd, edp1_hot,
+                edp1_lcd, edp2_hot, edp2_lcd, emac0_mcg, emac0_mdc, emac0_mdio,
+                emac0_ptp, emac1_mcg, emac1_mdc, emac1_mdio, emac1_ptp,
+                gcc_gp1_clk, gcc_gp2_clk, gcc_gp3_clk, gcc_gp4_clk, gcc_gp5_clk,
+                gcc_gp6_clk, gcc_gp7_clk, gcc_gp8_clk, jitter_bist, lbist_pass,
+                mbist_pass, mdp0_vsync_out, mdp1_vsync_out, mdp_vsync_e,
+                mdp_vsync_p, mdp_vsync_s, pcie0_clk_req_n, pcie1_clk_req_n,
+                pcie2_clk_req_n, pcie3_clk_req_n, phase_flag, pll_bist_sync,
+                pll_clk_aux, prng_rosc0, prng_rosc1, pwrbrk_i_n, qdss, qdss_cti,
+                qspi, qup0_se0, qup0_se1, qup0_se2, qup0_se3, qup0_se4,
+                qup0_se5, qup1_se0, qup1_se1, qup1_se2_01, qup1_se2_23,
+                qup1_se3_01, qup1_se3_23, qup1_se4, qup1_se5, qup1_se6,
+                qup2_se0, qup2_se1, qup2_se2, qup2_se3, qup2_se4, qup2_se5,
+                qup2_se6, qup3_se0_mira, qup3_se0_mirb, sailss_ospi, sdc4,
+                sdc4_clk, sdc4_cmd, smb_alert, smb_alert_n, smb_clk, smb_dat,
+                tb_trig_sdc4, tmess_prng0, tmess_prng1, tsc_timer, tsense_clm,
+                tsense_pwm, usb0_hs, usb0_phy_ps, usb1_hs, usb1_phy_ps, usb2_hs,
+                usxgmii0_phy, usxgmii1_phy, vsense_trigger_mirnat, wcn_sw,
+                wcn_sw_ctrl ]
+
+    required:
+      - pins
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    tlmm: pinctrl@f100000 {
+        compatible = "qcom,seca-tlmm";
+        reg = <0x0f100000 0xc0000>;
+        interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
+        gpio-controller;
+        #gpio-cells = <2>;
+        interrupt-controller;
+        #interrupt-cells = <2>;
+        gpio-ranges = <&tlmm 0 0 181>;
+        wakeup-parent = <&pdc>;
+
+        qup_uart15_default: qup-uart15-default-state {
+            pins = "gpio147", "gpio148";
+            function = "qup2_se2";
+            drive-strength = <2>;
+            bias-disable;
+        };
+    };
+...
-- 
2.43.0

