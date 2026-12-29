Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548115;
	b=pInLWQWs7dMo6Q8ROc2wGwHeH96Ox2MogizBWGeYBoZrbfcycLUqS5RooP6HsuA/OJPv
	 rjHi6Kv8ByWs2pjqcL7e/LfVhEGKkquR1tSvJ25bvmO2nhPzH0XbtYThMHbtlCHp5GLmZ
	 Nn23lw/PQQj7Cp3ZCA1yF+DT2Mugvxm/xGD20KiHyJ40Xti6JckNYEz66kXVBWmEFKjMU
	 DOfZA30wNICDb5S4VcTbA7o2bicxrNWjzOvTXAt4PWOtXIM3/HONuSMTe8dXObl88XGs0
	 3KAj1uOwBIPENWGoc1ZcRuWj3Y7FfmA3JkKguZwoo3mXdvQPjv3PzQZ1h2yMC8MfjrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
	b=ijfuv7zmGxIg5Mgp5vecF7jHSioKvADYifvRLVqs1DOGqEUJTDcmiZzsCMJtVeBebRTq
	 ZbIH5kwpya2Y+G6DIzDdAyM3aojUmLCqxoRQw6uckPkKwaBUpxgTLohad7p7VJ6gLqKM6
	 S9W/A0OVxcmrdP+g0BbmvTc8t2+cJ8nLr1yi8M3Sxe960phMc0Ni0or9jhQ0eDpB5X36q
	 v7w4CMXwEqwKmHG8tKO3Mri4A1QH0E/k4ALeJ3RUtZHnTA+tSQCtryFf6GPZxt9rRHqaV
	 aswJ2a5C32+FqYgen2/1TcFW78obLE6J1/o7sZ4YzLJ6dx9DpG629W+ADpBf5QhSnqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nGPCkoxB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZiq6aN3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B71606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nGPCkoxB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZiq6aN3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkTtI074480
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:41:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=; b=nGPCkoxBtH5X9G6K
	lCmWbS+tI2iZM+SX+XRJycluwUZNUGyiaGnO2TFA0eHL+r/KYDP3TBKujni8KzJX
	/pEgtFeQl2T3BvsVvOFnLubl6a7yBMXVAd/0Twsdytr4dUDtzNDO9RI6UypDC5y+
	WR7uB05VWAYJuMw4qDhsOmrZvefWiBLgAsSVUmEJlGHhVE0MPJg0XUDyoV5Esg8c
	bWfDG50A+V+klarTX9h2FdbPJN79cbQ8F8aPrKDRp3QeDnYN6g68c84fBxu5VT6J
	8CoesMeH8dJSKXfD4j+DAM4RbC3kG8v2NuB0K5/7eQoGJASN2UrfPZVMjYJZTlMl
	jkMjaA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jupgn3wqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 12:41:54 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso8313999a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 04:41:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548113; x=1799152913; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
        b=cZiq6aN3S90XnlPZMCqJstjrPEwvdHnLS88/ZARQm96BKY5IlftFuymay5J3ftmpsX
         BVtnQvULy81ZAttf7yQWIaVX4EhGPVDSTqKp+A2/wSej/3v0CTs0Wpf9RxJZoik+Ae74
         M9Bxzkmf9KtMn1RovkQB+RTT4m+9d1LcSk+GN4/PRopNILjhlHCm+169lRZHG24P2tFQ
         d+HDiJ+oVW8U1yfntJJ9mItt1gRaQiD2o/FO8sec1nZ+b7bdaDc/UUymgjke6jhYyb1i
         wg0j8MtMneV2NugRc26Kh12xA8GztdtYnpOQHHbBgsm95oM4qceu/syefRpp+WH/GuhK
         QDrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548113; x=1799152913;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lSsfQEPElW5axUtrxOSf8ee8tpNea/H00Ri70wub20k=;
        b=xwvKE6YhXcysvCvTXrXqDQ7qYdzdLBsAZfXZFkd1CXRtAJxYw5xI9koe2xf2Jtq0vq
         af82RNJNMAo8qCrP3LRkx3WhJoOEcvcsMKKddqKkXTJDq453+6xRd+xN5hTrYGX6xNn3
         lYFP8+8gKv4/vo4Vuya6k2V4jascIUy2mp7FB3gBDDJuEh8rlnXPBSMVhkmIj1VBvIim
         sDqAhxxLE33dBmLUxmhjz3oLEgfBfbBOMjh3/MqMyC2NObkoZFhfRAcGONKoaBfqQqYF
         TKtUKXICKlVv+VcYYqwca0V0h+VG+tyLJlad6wpeoTYbY6IjwItZSwjbpks0MeF0ZNA7
         BY2w==
X-Forwarded-Encrypted: i=1; AL+hErGuWziM1dJsKA8oX+mYsbgUrGbckbEvJsQcqvreTg+zEw3Ye/ABLYVhsZiNDHhR/nfpDW1ZQ5D/xderXGP3@vger.kernel.org
X-Gm-Message-State: AB4q+uEJWHtrug2UgJn8+y8EFNK+/8rnlx963fG4Plprq9gKW41VRHLZ
	5A96mK4HlDQ48YFzmJKDIE8yHD7Os/DoQnBQ7NIRulw4orHrXEueYl8P1bbA1M18Dw1jJ5EiT1/
	MD5snOApKDAaFSoUlVs20QrcrRdgOG/EtuvqtbkKc+mZfxRRPTxbms1hk65jIxJpwS9vk
X-Gm-Gg: AZFdTZffaouLVk/qBwsgsRpjc9udibwTxNrQtIg040u5e40e+urQUxlhEhsaBuHWk/I
	bJCZO3UHkSGYWDMxABsdAX5icVnu/9abGNKx68oArTr7FCrFkGii4upZ/ALPJte9WVgE5GvwuIf
	T3tPESbfDlxXPnu/5VVWW6f77ZWuJWK0j9ZhfQkHlJPrQieyYAtz2+GfQPn9V22SwDPyxSvr7n1
	o5sK8c82gmC+RMEC2p0Ab3X/O0/qmt/3uKfD4C11w9Mdl95nQBBKRAKrVfEU3VeF26stpZSBWgT
	kDG4+50AFJPVnG+QbqCo7GSbnCbFlXmeIDpUK3bRsC1v70a4NYgRMIdV8Q48Ui21dhJhd1VUuF1
	yQRVqDYji4CBODSz/Dg+iJY5mUlyFyyse269lreHG/4z+5QWmSp/UuRIl+qzPHENOSMJ9Z/XX17
	elMUjAW5l1e+cU8Q==
X-Received: by 2002:a17:90b:3850:b0:3bb:c456:a8cf with SMTP id 98e67ed59e1d1-3bbc456b1cfmr18215014a91.62.1798548113187;
        Tue, 29 Dec 2026 04:41:53 -0800 (PST)
X-Received: by 2002:a17:90b:3850:b0:3bb:c456:a8cf with SMTP id 98e67ed59e1d1-3bbc456b1cfmr18214990a91.62.1798548112620;
        Tue, 29 Dec 2026 04:41:52 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.41.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:41:52 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:27 +0530
Subject: [PATCH v10 3/8] dt-bindings: mfd: pm8008: Add mode constants for
 PM8010 regulators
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
Message-Id: <20261229-pm8010_i2c_support-v10-3-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=4084;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=cj4EG01bn4sNWXVaJicoyNGdMjeFyFQnS7lnqL2iqWU=;
 b=3mGy5whi/U1mQrfVsnxj7g6eEkNxzgTFZiM8Clyt3nVt7qbHyyId8f+dN8SGSuK0g0dkAHjmE
 RnYVBAFTpDjAUU2fhEkThTbZH4kPFI7P4UfMZjdYdJmSF1maw9DIqjz
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX2S9RZZIObEW6
 WsmTAxC4rkKJY4l8BDuEMGmKsCmCfF0JgPSED4JIL08jSn1vkYP+j/54Ah5FWXIa35Nh5j8S7mK
 mgbHATTjkdSBbUI+d+YgbzTEKc+YVbHQeV6UiR5Nkvtp610vidU1pCx2ytJyEM2RWvNfkf/BxAb
 Fy6yQ5MvLW3CeAfFihihcBWKZIOfd8AJfC/8PTp4mg0a+fgfRT0XVsno3xfIjLD5x4FZ4ie7/1n
 fNh61mpGU/JgqVCZS6Def+NikVEMDMDZdKb8avs7GuqGUnmTkNWS6iNzqgMc7OMalBzfgOpKrZi
 XCY2iws9GM71CRQs9WOZYjwgDxNrZnBG7IFpvwI82m5Cg1QLl81Z5sRHyI+4AS9QEVi92oNCsPm
 NbaAc2CfhqsY5vIbRFw0COfm0p3dtgK8j08teZXZwi5VqGPQ6GbR+q80/iwG15GzZlVlAmifjNw
 YAz4hYlxA2HR9UIorFg==
X-Proofpoint-GUID: q4e1VnJPMY_b7uxM3kULuzrnVEVuvugG
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXxyOw+RK2GgzQ
 2b5GIwv1SHOkT/EjIrzSWfbP50T0RUU4KpZ6DWAcuylW7Zhj7TCAJrwLK6FirPZ3g4vByrBBoOQ
 YFkuEZnG8G+mq4dYzy9Cm6MYpDVnpJ4=
X-Proofpoint-ORIG-GUID: q4e1VnJPMY_b7uxM3kULuzrnVEVuvugG
X-Authority-Analysis: v=2.4 cv=W96txhWk c=1 sm=1 tr=0 ts=6b33aa92 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=yNR6ONQkNle-ALBSLl0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 suspectscore=0
 clxscore=1015 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

Add macros for the raw mode values to be used by the PM8010
regulator-allowed-modes and regulator-initial-mode device tree
properties. Document the values in the binding and note that they
apply only to the I2C-connected PM8010 (qcom,pm8010-i2c), since
qcom,pm8010-rpmh-regulators uses a different set of mode constants.

Also constrain the regulator-allowed-modes and regulator-initial-mode
properties in the qcom,pm8008 binding to the values of these new macros.
Mode voting is supported in HW only for LDO1 and LDO2 of PM8010, so add
constraints to reflect this too.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/mfd/qcom,pm8008.yaml       | 40 +++++++++++++++++++++-
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  | 22 ++++++++++++
 2 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 2701aa755f31..19db1cec4621 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -82,9 +82,32 @@ properties:
     type: object
     additionalProperties: false
     patternProperties:
-      "^ldo[1-7]$":
+      "^ldo[1-2]$":
         type: object
         $ref: /schemas/regulator/regulator.yaml#
+
+        properties:
+          regulator-allowed-modes:
+            description:
+              Values are defined in
+              include/dt-bindings/regulator/qcom,pm8008-regulator.h. 0
+              selects PM8010_REGULATOR_MODE_LPM (low power mode) and 1
+              selects PM8010_REGULATOR_MODE_NPM (normal power mode).
+            items:
+              enum: [ 0, 1 ]
+          regulator-initial-mode:
+            description:
+              See regulator-allowed-modes above for the meaning of 0 and 1.
+            enum: [ 0, 1 ]
+        unevaluatedProperties: false
+
+      "^ldo[3-7]$":
+        type: object
+        $ref: /schemas/regulator/regulator.yaml#
+
+        properties:
+          regulator-allowed-modes: false
+          regulator-initial-mode: false
         unevaluatedProperties: false
 
 required:
@@ -103,6 +126,21 @@ required:
   - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,pm8008
+    then:
+      properties:
+        regulators:
+          patternProperties:
+            "^ldo[1-2]$":
+              properties:
+                regulator-allowed-modes: false
+                regulator-initial-mode: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/regulator/qcom,pm8008-regulator.h b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
new file mode 100644
index 000000000000..4b4b41c2a78a
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. */
+
+#ifndef __QCOM_PM8008_REGULATOR_H
+#define __QCOM_PM8008_REGULATOR_H
+
+/*
+ * These constants may be used to specify modes for the regulator-allowed-modes
+ * and regulator-initial-mode device tree properties of LDO1 and LDO2 on the
+ * I2C-connected PM8010 (compatible = "qcom,pm8010-i2c"). They do not apply to
+ * qcom,pm8010-rpmh-regulators, which uses the RPMH_REGULATOR_MODE_* constants
+ * from include/dt-bindings/regulator/qcom,rpmh-regulator.h instead.
+ *
+ * PM8010_REGULATOR_MODE_LPM: Low power mode in which a small load current
+ *				is allowed.
+ * PM8010_REGULATOR_MODE_NPM: Normal power mode in which the full rated
+ *				current of the LDO is allowed.
+ */
+#define PM8010_REGULATOR_MODE_LPM		0
+#define PM8010_REGULATOR_MODE_NPM		1
+
+#endif

-- 
2.43.0

