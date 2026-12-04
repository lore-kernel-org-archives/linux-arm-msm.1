Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363456;
	b=SSkoQZX855WnCRKkHSIucRTroWMNcWrNnjMBeKZU0LCONZj8mfZHPtQbKPTp8rqsqOUR
	 C1asI214uXV1X46E3jXjKRM6lKh8xj+Xieb1lHxl/oc7pudBnP+3nIj/CgVBDqfGYBY3X
	 BMltdiDTTtHQlh71sfvDP3cdzxkR56HZv6eSkHi4d5HVjL2lBBcAKjOaFbze9sy2BX7uT
	 nrKOOiXEB3O3e2bm+YHIZBYaHFT+e8RX+JzRT5LGqOX32cjS0y9dJ9sIAcW4wrx8RuN3E
	 RTSfZM8aipdjJrqABh59u9trhkmmj49yQ6BBWp9v57BDu8rad6zr0bU1F0+bbwuen8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363456;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=;
	b=oisJRyQ17+yfYI9h9eG72tEINoNdjECbMfMSem/Hm7aTv2vNzEhjibxXr8xb9bCvnr7k
	 n0prTAKSFNEA91m6E84hikqRaFdA7gFcbSoYY66UCvhBlglzGzSQ4T1/UrCSZrpcebp38
	 PuFOKev74iu101RJ8NpSQvXvLhIOAKJSXDDouwSm1crzqvUCi/VnIYuE9l2YvbxtCvG4Z
	 P/tCIlS45tMFJn2cZnHSDsv3/qcBo+pM8QuEm2Mkoln8Amet5WBnxYI17tsppGawE7wNY
	 U45wEZDypAZMI9Uirnq2R86S+IfS4bjKJsa/Cj0uNbpo3vBU/f3q9R5k+IrdixQJ1Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pvyU4o1r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BF+7kWC0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764F8606A32C
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 05:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 764F8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pvyU4o1r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BF+7kWC0
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GwMd2913132
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 05:50:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=; b=pvyU4o1rRHzW+S+7
	ANAqHH+YSbkl70Er1bNQv449GV98shfCFVzTchG4dRS3O25DxyJFDmiI6ZG3n1Hi
	TFqksmbStffjKOvxscDNqM17FHWVJZrfk/yQG4aR4lhixX/fmvHvWQY9dK4yxv3x
	NKD7GJQOuI8VjV1wukgALA7aoJj6KLiQ02gYoHHpGhz6mzOdxa1s6HVQS46MizvS
	REuaxKTfSDGRZYB4ROAOfU4E90HICTSAc8RR4hOdDhPIRXQ7DRw9SZzcqCvA8pZE
	E/YZs5h0cMU4hhnCbzms4BU3P/8Nwyomiw/If1yUmlBwSnGZw8d/DgNlB6f4Ju6r
	GRvZzQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qr3bh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 05:50:55 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso526418a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 21:50:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363455; x=1796968255; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=;
        b=BF+7kWC0eeEAb9pKGMIlydbWm8JLRymL4X6ggTpmyeAPMhvNSUsLefLB8mlQ3ejUSA
         NV1NAHbmhEQN5B69X7tP63jXQUQjQCw+yRgLzNtdSSlAsb/hYbWVA8pIDPJYv2i5aZbC
         p9sJZYE1NfaWh0XasxTxZSkXQjTgn7hvf0SmCW4zreN71C6hxsETnXNonDuSm6hyHH7I
         vBg3cqgzs+FWjuKQxIw8kt1uhZ1JA7uPdsmUJ/mucqXFH13o9Brn6ollPk6sFei2fMfi
         ifdMD3SyXoex8gStizRFZmlxlMs5eMPZACYoKHhktBCcUzyXHmKyOBkhnsXCkCFDRnoo
         qMRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363455; x=1796968255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNVldNvcK86rS+lcFjGZ1W5fkUahHqfSsBHFqoiI+wk=;
        b=V8kXdyiz4BJONCk5XuodpH9KXx+vdoIzoZ2IKS5eToxj7hyhfddj3wXZ1nHHOZZvzG
         bG42ebsz/zDFND0yT+epQi6TWDEI14NDYrbvt54m3nVJwIMiYqPCfsZKjGGSBLymZQJH
         mrLzxFTDpfj0iGgHdnyIJ7EX/8io9V9QFAvpeDwNoy2G1PrF35zzm2d5PHdPohf4h0Ke
         FzItOtDcoCRAPsguaXTYPf6/tl8b4H/WLsAwcYev41D2FAx6z5FfTox/vY9ELjEhUqdL
         E2ErPZ9rijZ8CV1sMNY9HlEYtvg/z8F9VHNPAxsZtqUW+ckcgiOW3ilo5dG8e1A7SMN0
         w2iQ==
X-Gm-Message-State: APuU4Z8lfH3ikCOaBxbmblncRAhyc9ZymlTaszx1F9JHuN626/l/JU/f
	C8t0urpT7yvzu948xUK3qP43H3nHmz7LoOBfFse0KUHUe+IyAVrgpwUhmW3HNjO0ApjPKFBhbtg
	b21NBcO/nQaG4HGxiTIBMdUWJSq5nE6oauzmq1fp4vuA535xr+LQ5Y0jlYRLXyurJis42LEwHAF
	Qf
X-Gm-Gg: AZFdTZcMV2IUygqguwBwZBY8k67jkqHhkUccIBKI8hy+wfUpU/jpnWFZLlnK6GaPafH
	JGiee6Kc+0wWub6Cr2x0seK1uvmNE34WqcggJVV69FOEKNoRxNe158jD4sjoFlAWCTJq7OTMopw
	lWhMaUYyGyxaHp+c/jkHx40WVvDB80Q0g1BkS8tKW8HWWSoLCkZp2EHVUO5wu5AQU0Kpnx/51bT
	ND/baE6qkeyxwEGkKoGredd0LRSCmVTF2kE3olVyGkH/buU0p8FNvQn6yI3sH/e5mj0vLpULPD6
	XToaZKe1b8fCfD+/SnOzXu6jO7pK/9kujzO3lPyU8j5DrKZ+Xt4M5lP87zWbDKLWafJoxHPTObL
	y2E7fTx6qMrGKDiGxurBmZnj0+pbDQfqYdEZl0jBQKB0a0p9GkqwndLlNTVl4QoT5Z2i7
X-Received: by 2002:a17:90b:5688:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b5e061c059mr842338a91.10.1796363454953;
        Thu, 03 Dec 2026 21:50:54 -0800 (PST)
X-Received: by 2002:a17:90b:5688:b0:3b5:b5f3:52fa with SMTP id 98e67ed59e1d1-3b5e061c059mr842305a91.10.1796363454325;
        Thu, 03 Dec 2026 21:50:54 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:54 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:04 +0530
Subject: [PATCH v6 3/8] dt-bindings: mfd: pm8008: Add mode constants for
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
Message-Id: <20261204-pm8010_i2c_support-v6-3-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=2975;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=k0dAzlc1xO1DIvtQa9QwSP3IAqPb6/PUW7sWWTZ2C9g=;
 b=3qTCf4L2XHt1fy8T0NoqPqNzGNRDfHzstzMYQbCwukNihtSvuwnPYbYI9DXl//svxE09Lsurk
 mDloMa1cbRaAi02puO9teOhFEgXfnyQCtfIZ0h/CpWOGVoY9Ko61MUR
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Authority-Analysis: v=2.4 cv=Ne9zRGD4 c=1 sm=1 tr=0 ts=6b1254bf cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=b4tvTeB4hZa7ZnYZCL8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfX3/pTI/ReLnb0
 Us8TveOYwRAXG6ct0tE8DKAks+Mjjaj1DYOwU8OXyGfoGIUO3gbffJBUPXzF+dseVj60t3ovqwf
 BxOLBhZD7fqKow0w6rx7USzdPyVAma62qp9fi5yUbymFQS8iKdTxuiLq6sQCfIOP9BZbZcnahXf
 trQHKH47oVdpun8hndP8KwCg9C5CQIdXryNHJ/nbunKwqtilxlhzZuULgtBpPvMQSZtbv/L4H8q
 uRmaE9ofwI8Eu2muRvBfnurbHEUqUZarrqH07p196hmVzsBhG2DbpRlbkJfvyepAmtSVcMm8okE
 1Y2+qj2bIYcLdF8Dv08kzwgKPRYgS3j/TttWR6gGlxKUsGLMFqhNq5VNFjm5lU1vTaid0kUXwRY
 qLUrS4g0w4ffp/p4gVtHHmYUsAcSP7L4/ohXzu0QSf9AJBf2/TpcxfguXGAWzqXfPTHOFwTVzDB
 KWMWJcBz6sFSUK4s65Q==
X-Proofpoint-ORIG-GUID: qO8tFCVRIgFkG0kAoo5vw4qDHCQEfhkK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMiBTYWx0ZWRfX+0jgG2Zc+v8X
 Dbwpp9T17wA5q/fNbUUTdHDwr31IOmK9Io5YAVZq5joXtM4rSAyCIquXGmEk2vmSWzH29ONOZ1F
 y5hVc4FmR5HY6ZTauffCX4GXrQ89Au4=
X-Proofpoint-GUID: qO8tFCVRIgFkG0kAoo5vw4qDHCQEfhkK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 priorityscore=1501 phishscore=0 lowpriorityscore=0
 impostorscore=0 suspectscore=0 malwarescore=0 clxscore=1015 adultscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040022

Add macros for the raw mode values to be used by the PM8010
regulator-allowed-modes and regulator-initial-mode device tree
properties.

Also constrain the regulator-allowed-modes and regulator-initial-mode
properties in the qcom,pm8008 binding to the values of these new macros.
Mode voting is supported in HW only for LDO1 and LDO2 of PM8010, so add
constraints to reflect this too.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 .../devicetree/bindings/mfd/qcom,pm8008.yaml       | 33 +++++++++++++++++++++-
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  | 19 +++++++++++++
 2 files changed, 51 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 2701aa755f31..64d4e26d16fa 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -82,11 +82,42 @@ properties:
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
+            items:
+              enum: [ 0, 1 ]
+          regulator-initial-mode:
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
 required:
   - compatible
   - reg
diff --git a/include/dt-bindings/regulator/qcom,pm8008-regulator.h b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
new file mode 100644
index 000000000000..26d5d5c427c9
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. */
+
+#ifndef __QCOM_PM8008_REGULATOR_H
+#define __QCOM_PM8008_REGULATOR_H
+
+/*
+ * These constants may be used to specify modes for PM8010 regulator device
+ * tree properties.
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

