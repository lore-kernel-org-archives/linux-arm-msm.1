Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998743;
	b=OPlObejNCakrV+wndlzDqYl+jvIS2LFPdFkfahH5XecuwHfx0cjH8EEZFRXGOWS6SfFg
	 A8PTSCoogX2y1aakhGnRMFDYBqnRkpAvYnr+dIVjWSK66s8lQeLlOMAt+vvU0HgM/P9QN
	 I2Z3FhBGSk8lrIpXRDPMHTZlYU8++i7wginGIpHieH1W8gxEz5KUnHrCgEkxR/BOwAhEJ
	 6FYgqAQt0jEViAv5/OAYP6NSx2o5TvxoSqK3idpTFUUFJsB76OEOl40K/7XwdCDF8IWAc
	 zToF5a5o+0a/YGIt6WknBfC5cX8wnIw6RAPIlGWU31qxB0MqQ0lh2EdmMOLMDCjW+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998743;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
	b=rrTPNNeVCh11K/ho370r62fWkRWgSmZ/LlPuQsi6GyTjF56frhuwsmiOZexakYsA+qZi
	 EHmVS4hLgx6gjUgfTbF6M7XZs9wfEONC0PDm8NMO5Wvqgy5zbvOmvxAVBTULPdHGNgRmm
	 x0+CORyoS9bKvSF2GFSB8Fac5tBSdhWJkD9IH3F7AzM/RIQpson63wFMWO7FrpgJc4qm+
	 cu3ig2CCFUL/Jur6uZdOIe8nUq1GsN9mCv7PAKFfXfFrSwxK6zvGCwbdADyiz4iheewc0
	 336jFRKUEjui72LTL3QSaObQ9fyCxEDAAPBT9mLVHFO/BjHeYTTD6q580u1c/TR5zJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+MFsKrY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBMLlEID;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB31606A33B
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB31606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+MFsKrY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBMLlEID
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pY1K2956638
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=; b=D+MFsKrYZ/efU88O
	c995bPpZQyzNdtdzAln34GgslY5FZINfQs2VUi34QkE+tlWb8UJC4V5WrRRtDWXG
	AckMRrFEnkCEEsH/mvf2al6CZkmDsDd7WVX/baqun7jwZ/mchiE6ed2n6FfQ0Fom
	AJ/GdvjXjRGYCxweWynNve8bd3Lk3yPbf9zm4lBEcFymM+AESMpIVEPoiJdBj8JE
	pHjgMdKskxiPXMo1ChdErlM9tVafwnqb2Ablwurq0r5mJTrihiR2LdrFQeOO2idy
	pQ1G3rDHqixXAZzvxcnAlGhBg0F+FQxJFilZY6FNzkuS4M4HIALsAndIMYO9VBGj
	DEM7aw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw39jk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:19:02 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1246954a91.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998741; x=1797603541; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
        b=MBMLlEID3vYcQedhJoi+PtBJUxk1ErCfn9WHzSq6GFTnU6ZVXtjxqPdb8cfKpmSQok
         1y//iOr64OuOpqaB03y6UTDTtb1at662K4LCn+r4OGlLqKoJSpHoaj3+hEBZrGCPzf2p
         MXezhjREKNo5NYihdjUqpVwvQUefg5KRa3uYylKKAGlp+AAk3y9ptfo6Ag7YIBm+JN1e
         cCuCrLzDrn2GGMgS/mF+XhGQn9k+yDrP1GXGO768gGfxxgBzfFVvlgGjz3ClPqHp4Jdr
         Rz0Yhv2xfllQ/VSe7mVPQQ9DlNB1QXmlcCNoUEJgtYoFsrpBd4rE7V15th6AR0tq+CvD
         /Zuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998741; x=1797603541;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tGYDBtILi3861XTSyJJlCIIM2gn8gm+4fQFhgIz8TMA=;
        b=P9Ty9SgXXcLVhx9wDt5cVNEr+LLkAxjZYlIEqIl06o7ls+DKuhYNh/3Ut3M2xheQw3
         8ARfSN35bc33+BgQvj5s8bZqdQjDbhxz1n1084NTBlUjYLYOCeTrKtnLNXWy1Z3aVY33
         NXyBR9nDJLa5fChkjYoV+z6GSf4WSKfWVj59+F+dVfIeteY0KQe6qKbc/4q031xd9+Ww
         ErujMfwWa7EHofd/mSSfC6yKwxz1j8V3CeBD0LjCGuZ+g7974jtkDqOJYYWehWeLWITg
         ryACH+RwGVE3f5cUkBrQoCK2v58lwkHsT3logs09gH9fhlISC3RrChGcaQj1puiAjN9i
         m2Tw==
X-Gm-Message-State: AB4q+uGWfmfGRWazzqgz8xeHpTCyqim7AcBi11iaWqajWF9LXLd6RN18
	D5jP+4Oxab7QiqrZ4t9kEZTBihGhzHicJIz84aGNa4K5aXhA8EZ7mS3Ew1munXqAJTuyybo0d06
	N01c2MYn6cp8PJvC3fnN92FFHV2aR0BCmiRRaZVc6em843QFq5Kb80qMCLxLCGoaF7l6T
X-Gm-Gg: AZFdTZcesJCHyFEnUBdf9g2DLieE/BySjJ/lVt5lLzRXw+czXpa6klqtnR9TM0l0dIg
	WRnvz8iOvg0gaYws997O3EwbzwZ0FkmBO4Jomf06h4NHx2LqYke3jZfqJguQTptZF+7nNEHpKyD
	5pEyDlpLItj9gP4tQy02+vZVba7NA4b1CVDJtNEyyaqAnNRwTKQEIw1lrgLpAHrxrS2XiFHg13K
	/f73muLTd92yTiATgqs9XD3QUUh0f+NKgJYaDuvT3VcUScwX87pPddzW9nr53BJj+Ip5jrjIbdT
	LzAM7oskrrnEwuA+XwnScaBjXSAmMBhUJt7eze5vOiDtWZwZ1LnkK6K0BaXuHqpC0DcmxuJDqr0
	dO7C0WZdZE6W48TnNLvVrsRiyAuhPhDw3MimMfDLNwd+URO6yOkO9cySHubcfWmvYjhV+K6eSYj
	jdslWRdALI
X-Received: by 2002:a17:90b:2e04:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b8ba85a7fbmr2455748a91.54.1796998740885;
        Fri, 11 Dec 2026 06:19:00 -0800 (PST)
X-Received: by 2002:a17:90b:2e04:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b8ba85a7fbmr2455675a91.54.1796998739386;
        Fri, 11 Dec 2026 06:18:59 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1897141b3a.10.2026.12.11.06.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:18:59 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:48:47 +0530
Subject: [PATCH v5 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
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
Message-Id: <20261211-qcom_spel_driver_upstream-v5-1-0224cd457550@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998730; l=4178;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=IoK+Jlp/yu3orHwGvnv6QwUwQyH+KSned7SIyIrGdzQ=;
 b=WBarw/CIAZoCwhVDQ8rtn4LYX5dOZcqqMHhmD2OpUfApicjlOVZOyy9rL78V/pPNOBeK6rWFg
 fZCQrZ3T2nwBYllcTsm5IxcJpKZRhRAN59mSKec9aWRzL59LaEzByH/
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX1CNMDIT+aOOu
 /Eihk0fU3rwQi0Dirga1zfNKMxAou7LMquhtMtIlRaS3JOd/iPinA1z9pS4EAfjixUMwuTreW57
 m6biLoDawcxscYe6B0jP4BfYIhnBv/5ORIyGe5OBKCLH9CnXliF3WGseWThQf5srbJ7I2JdSPHN
 Q1LYLLGuyuGk2+Jh7K+qG4u3+pjPrqpMoXqrnki/9VjGuEhtiCflcsERvY+4JXxsdCcA5FxHYqG
 12NGPlS9cpcXdP/4H8VdQVAxsh3QT3YIvRHJLJ+Xs30W9AtAWWtiniXPZOMqJL0PMoIxTqlSZ0w
 KC80/qiigyVyMxEwZg/CiDXjKe2Y1RZj9Z/jE83086maBu5CRn0LslgROrHCBPBfVxGH3CwU0kN
 KPg4QSa8ATgNoBrMATZ1eNOYNnpe7dH0Y0sasNDjMal57BH8MGHiu6Q3uEESoPARC0EAfw9cyMn
 6kxmXi3rJ4wJXZSxsKg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c0656 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=fCl0h3FBMmny1odEQuoA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: zXpA9pmcRnP-EMrwFL9E7DLL2gsCiBBf
X-Proofpoint-GUID: zXpA9pmcRnP-EMrwFL9E7DLL2gsCiBBf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX5si8M+yusDg9
 X225ZdDeElTppm9C8wH6FF5i0Rsbq0Audob9IRXunUfkzjVovXbBizXTFuTb8zdpKkf4V5fXHpw
 cep9rVNjBFjqnLmqdFn8WGTRCqfUyb8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block
that provides power monitoring and limiting capabilities for various
power domains in Qualcomm SoCs.

SPEL enforces power consumption limits to prevent thermal overload,
maintain system stability, and comply with platform power budgets.
It provides:
- Hardware-enforced power capping with configurable power limits
- Time window controls for power averaging
- Energy counter monitoring for each power domain
- Automatic throttling when power limits are exceeded

The hardware supports multiple power domains including system (SYS), SoC,
CPU clusters, GPU, memory, and peripheral subsystems, each with independent
energy monitoring. Configurable power limits are currently supported on the
SYS and SoC domains.

Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/soc/qcom/qcom,glymur-spel.yaml        | 64 ++++++++++++++++++++++
 MAINTAINERS                                        |  6 ++
 2 files changed, 70 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
new file mode 100644
index 000000000000..0a2233908cff
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
@@ -0,0 +1,64 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,glymur-spel.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Glymur SoC Power and Electrical Limits (SPEL)
+
+maintainers:
+  - Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+
+description: |
+  The Qualcomm SPEL (SoC Power and Electrical Limits) is a hardware block that
+  provides power monitoring and limiting capabilities for various power domains
+  in Qualcomm SoCs.
+
+  SPEL enforces power consumption limits to prevent thermal overload, maintain
+  system stability, and comply with platform power budgets. It provides
+    - Hardware-enforced power capping with configurable power limits
+    - Time window controls for power averaging
+    - Energy counter monitoring for each power domain
+    - Automatic throttling when power limits are exceeded
+
+  The hardware supports multiple power domains including system (SYS), SoC,
+  CPU clusters, GPU, memory, and peripheral subsystems, each with independent
+  energy monitoring. Configurable power limits are currently supported on the
+  SYS and SoC domains.
+
+properties:
+  compatible:
+    const: qcom,glymur-spel
+
+  reg:
+    maxItems: 3
+
+  reg-names:
+    items:
+      - const: config
+      - const: constraints
+      - const: nodes
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        power-limits@ef3b000 {
+            compatible = "qcom,glymur-spel";
+            reg = <0x0 0x0ef3b000 0x0 0x1000>,
+                  <0x0 0x0ef3d000 0x0 0x1000>,
+                  <0x0 0x0ef3e000 0x0 0x1000>;
+            reg-names = "config",
+                        "constraints",
+                        "nodes";
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index bb36b126e531..d256df53948d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23534,6 +23534,12 @@ F:	Documentation/networking/device_drivers/cellular/qualcomm/rmnet.rst
 F:	drivers/net/ethernet/qualcomm/rmnet/
 F:	include/linux/if_rmnet.h
 
+QUALCOMM SPEL POWERCAP DRIVER
+M:	Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
+L:	linux-arm-msm@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
+
 QUALCOMM SPMI CONTROLLER (PMIC ARBITER) DRIVER
 M:	Abel Vesa <abelvesa@kernel.org>
 M:	David Collins <david.collins@oss.qualcomm.com>

-- 
2.43.0

