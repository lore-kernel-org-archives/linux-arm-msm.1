Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826131;
	b=w0+Gq4s8AkJ/Uc1gKqd0LBapq10XedrrjpqD+sWyQnA5E6DlII+lHGOrmWqPR1KvSXJ5
	 2WAdAdcFFg4c3vjUSH0jKy2sY911XBPnMtZ/QyXx0f9naOJinNgjON3y6TyYRuUpEJUau
	 Yulwb4Ow/G8mmRwlRlO/x6W/9hqn0MV91M+B73RayLsV/HDjga+xizSJ+dfQ8D22/kZrG
	 pkZfZXPOM4p5t9T8sEsO4bcbHM2upYDB+PqeNevTXZNHtuHZf6cCnI5a281wOiHVLqevj
	 ah5heMGZJzSPec2FknKfJmI9+C0UXXHstlFd35q/QkDz8UTOdUeH2tnLm5m0GrlKtww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
	b=RxguvrBQG7D006SMI175cFtRsVqQOhof04aU0N5dmXiiO4ljJHae39Mz09RdeJ1KkkNF
	 nVaFghSypuKJZtl6sIMfEjUXrdKOGHzBYEojj22QA0A5ynHxg7vCyHdkXpxthTpvpvKGF
	 kv0Jd9I0oogywuLycSyfrQ23cDyayvnvtYeqpICzY6PMxxAudu2qQCmH8f3XJBHlmlJ6o
	 7RpVazjcud2wAOOsg++/AD9nGUb+CJ53fdTSll1/LG5RWZPNU5vQbiKkXLbc/UgLLfENr
	 gtbrYNP7wJQw+VVOh1sZ0uCmzdteJS/cR/SCoVtv/wLTLHWJZaZivIeTSTB0sGSKwPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jFMu0SiD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekQkhZ8X;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B2C606A336
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B2C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jFMu0SiD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ekQkhZ8X
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASpia1101210
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:22:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1hiszdcfzdC
	GUJyecppq+zRwkuNF1B1hD+vsd51JBCU=; b=jFMu0SiDOfqQeiL0u72K6gWaRO1
	fQ8Nh9awiDEbHWWyhu91GMyK/WroFit97zsYUn89PVYO3pBmz/lVdEy3IqhzRK5s
	LYe1AL33xMsiizriFsstQkqeeVrsZvEzCswluTyLtdBW1hNUITNy8fIdkyhYGm/e
	DqXA94K1vyO57bIxFYpokEY9Mx/luEGK/zMUfZ6dcFP77DktOQmRu+Rf/cDmqJtQ
	g2Qom4Y7Z/4wwt6tH3zqw+6XS8rd+DcWUPgBNgeUz9Ah5C2F2La5eKVUSxE7Vuc5
	28KnLdSerRQJFpAtkPVHDKckqiXQYsLWSTyn+wdhp26dcy8VJiPizhryL1g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93u2f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:22:10 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so11150435ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826129; x=1797430929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
        b=ekQkhZ8XOUS2uCSd7xIWXrpdeBvPP466muK0jZB/399EjvDoGwUga61ubGryxTb507
         n9fo3X/QJYxvcVIUAq+s9MKE+R7R6EevgQ67/apB6x55hPMyK/+nqQo2bVFyjE52XRoc
         66lOXLC42/ipNQU8lBHeBA3JsNWNGrjQ9Uv3BoeCLmuPv0oqf7/vXN9Trzfa7IBx9mgy
         nlm6WFQAsf1vygt8X4eJNjwUPfg5m/WpPN+FoKzR0q4RdIKOoJhnk4ctTA76mcULHl6o
         qOxUNBdmxAwe0+gm+Uieb5IXWwqUM7NOI08shuUq0qBZ0nSVrOxQliP6dalgP5rFozMo
         TLzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826129; x=1797430929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1hiszdcfzdCGUJyecppq+zRwkuNF1B1hD+vsd51JBCU=;
        b=0qcenPFz3wiZt7HwDQVy8iTWJMoViKcqfiqHAMKWr7dMK4ghSGXsu3Yp8uERhTc5IO
         ApPAAFUqYzrcMvb5vYjREfUqKX3I0HJBjFo70mZahFCMk31eBQDMbtCBpa2XWqZEFr/Y
         N39NZSHWebJ4aG4ogBwrKsq4VH9bqtmDWtrCcwEwfMM4TZ9VtMsojONgIWEw+8Ppti98
         xIruS5/Rfp46agPAUtJPYbwOM4IcHwP7HlboLmaUI21LeU0/O9wTk8rIayf+vHq9HFO9
         XR9MLm7jWg/dOiCevpExRBPQBZg2qkV5Ig42bcymwgwL7oZM/F3Fle9yGqdjnRk2/xI8
         U1dg==
X-Forwarded-Encrypted: i=1; AL+hErEKxvUZJYpI+Ds48HEOwoBFZBNZP/XQF85fblbxMA02A5xjjV+n/5xDb1vXmiAvJgTYInY9IsILjaW6ZAB+@vger.kernel.org
X-Gm-Message-State: AB4q+uEVowL1ryW1SkT/67ufHokzHZ+4cTQ6/MiiNtZwMZWpBohJijcx
	tLq7xC1tUSQ0oj8qKJ9It0ejHuSCGq0ll8YehY/cDYhxOO86eVXPh0pwYl32XQBMDMgVuS/THSr
	qVZBE08/W6/jzlNt10NRPETDTD8gGtpnBiuyjC5F/z19jYaiWfkSZzsvN/lhYWRzILIK1
X-Gm-Gg: AZFdTZcp+io5ZZVXrM+7kKH5lUjkzoXd79HutL+5uVYynhIce+xaCSmGaH3t/MBHGx/
	6eOoyt6nQl3hMLoHqkNUHFwGylR+mZHEdHuPIDpw28CfyDd/CPdncMeaK4dmioJBEaFbJnWB8/9
	HrLYZBUcfTaU2UVSizIjLoe0QYW39thhWDncKP3LpZyyFyA3mbc15Pc8pW4sPz4yF6OuPp6oY3b
	RTUsuyzXoI4SbfhKYy++hm2kVn99fC81a7hCUYseKUeAZ7aoAjAlD8ij8emcbt1ThkOHZ0Cgkae
	h0Xr0Npaksnbp405Nq8WoOj53QctChDPtvneBIDK+g1AJGy9xgVlO69nxzL65CpQmWX21ULTwFE
	X6p2eSip8fiHQMnr4deFv7mdz+jpC6TSN8eivGGSv7lMZCCgI3C4T19LIpWth6rk4ebG/fzWv38
	rLYg5n0w==
X-Received: by 2002:a17:902:da87:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f42c42b6ddmr32823075ad.45.1796826128997;
        Wed, 09 Dec 2026 06:22:08 -0800 (PST)
X-Received: by 2002:a17:902:da87:b0:2ea:33eb:7375 with SMTP id d9443c01a7336-2f42c42b6ddmr32822765ad.45.1796826128559;
        Wed, 09 Dec 2026 06:22:08 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm17421915ad.26.2026.12.09.06.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:22:08 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v6 2/7] dt-bindings: usb: Add qcom,sa8255p-dwc3 for firmware-managed resources
Date: Wed,  9 Dec 2026 19:51:47 +0530
Message-Id: <20261209142152.3389756-3-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
References: <20261209142152.3389756-1-faisal.hassan@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b196412 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=HmkRj0nT5UQon3SBszkA:9 a=324X-CrmTo6CU4MGRt3R:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXwp7kwN4PKYiV
 +sVcM/5MbFtSoBbbVUfeW7T+27W+lIlKM4MWjqnI0EUxQFo8yvFdsH7S9Dyr426Uqgzb4K8bx5A
 B+Wu+EOUIAZ4NTRgYRHkIxK3xy9yQaZjeJpfUM2Sm8DVNawR3jIpcOLNX4tqmbIuAmKfKmuILDy
 RqHkVFXrw84lG0jHjzYe6+HJdbLVYQWdG5Jbh4Pfaof6kx2K4PGzEwM1EMyMYLi5H302aCv6Sqi
 GRk05iRkJ4FzPfsRIxfZvHqquZOJrSvXpvFoLWA/vVBK9yaByRvZkvB2cVtPgrZ+9xCf6d+TGOS
 RNW2X/HfdiaaakOTUXpVGDxzEgF4Za8uzXGXhYtZgQOXSdfX+Gq116wGBIodHgfgmE2SLTuW21x
 MNBW+w0bH2C/YLv4hAYmqlJDuwikEPlqVZfunoLfJbfKsYibxCFc9Dgj6wxLPN1OgxgV4TtJ4ao
 +Ndwkr4k9HV7cTVIWsw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX9u4u10B9m52X
 L9ZFB5A70ZFh6h8ObVhq9YcmjU7qs3aKTQydUSR+ZbQdnxDBGSNXJNcXkxit6NYByi2TlnK0jeH
 eUHYq9vTBgyOHicol6/nmjOICQ+w3x4=
X-Proofpoint-ORIG-GUID: AWoY8DPEOqGA9QnjuWxvYDDLH2s0hb51
X-Proofpoint-GUID: AWoY8DPEOqGA9QnjuWxvYDDLH2s0hb51
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090054

On Qualcomm automotive SoC sa8255p, platform resources like clocks,
interconnects, resets, regulators and GDSC are abstracted and managed
collectively by firmware.

Add a new binding file for firmware-managed USB controllers where
access to these resources is exposed as two power domains:
- Power domain: Controls power supply (GDSC) to the USB controller
- Bus domain: Controls clocks and interconnects for data transfer

The binding makes power-domains and power-domain-names properties mandatory
for firmware-managed platforms. Clocks and interconnects are managed by
firmware through these power domains and are therefore not described.

Co-developed-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Sriram Dash <sriram.dash@oss.qualcomm.com>
Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/usb/qcom,sa8255p-dwc3.yaml       | 114 ++++++++++++++++++
 1 file changed, 114 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml

diff --git a/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
new file mode 100644
index 000000000000..50361fe97c7a
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/qcom,sa8255p-dwc3.yaml
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/qcom,sa8255p-dwc3.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SA8255P USB3 Controller with Firmware-Managed Resources
+
+maintainers:
+  - Wesley Cheng <wesley.cheng@oss.qualcomm.com>
+  - Faisal Hassan <faisal.hassan@oss.qualcomm.com>
+
+description:
+  USB controller on Qualcomm SA8255P automotive SoC where platform resources
+  such as clocks, interconnects, resets, regulators and the GDSC are
+  abstracted and managed collectively by firmware through SCMI (System
+  Control and Management Interface).
+
+  Access to these firmware-managed resources is exposed as two power
+  domains, one gating the power supply (GDSC) to the controller, and one
+  gating the clocks and interconnects used for data transfer.
+  Both are SCMI power domains that are only switched on and off, and
+  neither carries performance levels.
+
+properties:
+  compatible:
+    const: qcom,sa8255p-dwc3
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 6
+
+  interrupt-names:
+    items:
+      - const: dwc_usb3
+      - const: pwr_event
+      - const: hs_phy_irq
+      - const: dp_hs_phy_irq
+      - const: dm_hs_phy_irq
+      - const: ss_phy_irq
+
+  power-domains:
+    maxItems: 2
+
+  power-domain-names:
+    items:
+      - const: power
+      - const: bus
+
+  resets:
+    maxItems: 1
+
+  iommus:
+    maxItems: 1
+
+  phys:
+    maxItems: 2
+
+  phy-names:
+    items:
+      - const: usb2-phy
+      - const: usb3-phy
+
+  dma-coherent: true
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - interrupt-names
+  - power-domains
+  - power-domain-names
+  - resets
+  - phys
+  - phy-names
+
+allOf:
+  - $ref: snps,dwc3-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb@a800000 {
+        compatible = "qcom,sa8255p-dwc3";
+        reg = <0x0a800000 0x10000>;
+
+        interrupts-extended = <&intc GIC_SPI 349 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 352 IRQ_TYPE_LEVEL_HIGH>,
+                              <&intc GIC_SPI 351 IRQ_TYPE_LEVEL_HIGH>,
+                              <&pdc 8 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 7 IRQ_TYPE_EDGE_BOTH>,
+                              <&pdc 13 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "dwc_usb3",
+                          "pwr_event",
+                          "hs_phy_irq",
+                          "dp_hs_phy_irq",
+                          "dm_hs_phy_irq",
+                          "ss_phy_irq";
+
+        power-domains = <&scmi_pd 1>, <&scmi_pd 2>;
+        power-domain-names = "power", "bus";
+        resets = <&scmi_rst 0>;
+
+        iommus = <&apps_smmu 0x0a0 0x0>;
+        phys = <&usb_1_hsphy>, <&usb_1_qmpphy>;
+        phy-names = "usb2-phy", "usb3-phy";
+    };
+...
-- 
2.34.1

