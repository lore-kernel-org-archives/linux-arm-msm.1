Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423963;
	b=BLNwdzp0dgmEHQhlhikWWWx8AJ2fnekTa4L2S3vvocv20ug9RUCc6l2r42Mhi2TO13Ur
	 28jRHeKIE4FHcWNCKMQJiLos/iSwpfVrh5QhIWM6pFv8DjTh0+AsIVPrM3RtTudWi+cFx
	 Sgerp5g0bxMQiLRpftjeMCftZMOqGs666kGiX4fnxZsCFNVoDux/XNW0B0I3lttKnJYrs
	 WzRbXtepoqDFrgxK7IOEII4T3YWQS28R1sYaP3rKGLjaoRvA6XHA27Y0VSb9p44fhkPL0
	 +0DrEu7RDDNMeN6i6VCTYZblAKeA7jGWZzsrj0Bl5RYVeaKmBoNGU8E7g3+NQDpQWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=;
	b=GeeCY1OLA0/CthaUPUDnq1nxSZKB+SILDuMqOQxSqJvrLqsE85TPUYQMqLk3Z59XrMV+
	 cKaC9vX2jI/r5HN5VvDUgaRyF3LmEKWVMFoKFtQnHLNPKk1o8hVetiEVQ1+vwiKvB3lAf
	 6tJ9kFLQ2xRIZ2mzdpj/aA3srTpcK/5Svg28SdMy9S2ne+ZTLG0YYKHX783BHPhmKyZEs
	 Yic+tIkFeV/ZluwYx4H+KvrSe/OxrCsmKaYanjO0IlefFuF7k8pI2PeLIvdiPzavr7lQH
	 E1ssaZwSPd2kmk5Wb1Vi+I3+/Rrf4iPMFHNs4wdMFVXNscLyMg0OnhPVT8WyEHp4wQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VLKdkORP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TEqnDznk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9AA606A32E
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C9AA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VLKdkORP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TEqnDznk
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb7VJ2935556
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=; b=VLKdkORP0ljOJAuZ
	JwXN2CaM5bdjed7uLxNidfq352QzNxvrFgG+j6pQts9A4FTmcBH4LRleXZBx7d+R
	nwS7ophAf8fVA5m2KNrwGHz4auJ7Pg5jtZiZTsZw46ZX0BwQsRnHFI7+A7HMXqzE
	Rbi+3VHL+oy3Qwmryqbjmn7x+fsZDg4Fzxsa6Y4JqOjR4Celpcd/RbwNQcwfpE7Q
	V+rCEvwsDJLowl1praAa6xUbpd2FPRh/fdmeaRvdbrCImvI2HXyINVQQhkbZBtVu
	O3IyXuyFSnVgJui00gbaEPWuqSxp/Q+Gqq04WrvIzMafpwcV1iTBabAzRr71nDop
	DJzOjg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46guc7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:01 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso1943689b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:26:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423960; x=1798028760; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=;
        b=TEqnDznkKk4lmOtIGtwt3YoKhcjEYcDge+PvFrp+mbXyYJlbZkWGpCP5W+b8Hswpjb
         20y6zTgtGI/RCEWU87cFVPAzg3rml2QdqyEVG57C19fz9Q+DhHQkGEceSZuvOk9dKr7i
         z6Y1U/zrPdZzgu5At8f+K+x17C46srpDJJj0+OaYcrrj2afLXrLjXQae1sSXJ3gpP4iI
         6fFrjdfuiY8dO0WhNS6QIljVwyPJtvxpsv8Wt0BL7tgnLfQwyKOyNwJL5fs4DppO6HCl
         GZSqzcjTOaCqrhLWoZdRN0Yb0mYfVlu75noKNPTpXSh3sEVWDoAy49MYU6pMbtb/tNEp
         4Fhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423961; x=1798028761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gR3hKqP7F9rZ4TUovaMWTK6T0kPxyfDf1GfnCwy5504=;
        b=FAle1wPVhkCbaDzAYKj2xPaPa9o2gjFDIMLD9Df/co3wO3Gfgrr1VBpVbwOWt9agpb
         vNvCoknilS5J89nvw8sTMdrlszlk3cgdRZGlOqG1pSl64xMsFgXCEdUW9o3oVJDqn3MD
         djiq75+DgAySvImrzyyKO8oMWvvS0wQp4bgx17/mOCzvQozrqZNNmJ9sHh3m7Dz1Yp9h
         8QMH9rgFkleHAOSR0lupktKbU1h9vaHtbDgoHGOC5OnhjmrxOQ8K86Il8XEPMxrqSZ2P
         uIY8lqBciP0GvKqezm0Nc4buZwqqcnlimrJ/j+0DRKsnS/9XhAlbeDL1OkS5/BKi7uqW
         hRSw==
X-Forwarded-Encrypted: i=1; AL+hErE3iGNiG5gZVOnaa9Ytw1W8gTRLGdITQzPRDuyoq2FiTv824kOA0Q6XaCuI9O6jvOLiRXzzv/KTX/9oQWmK@vger.kernel.org
X-Gm-Message-State: AB4q+uERcf97gJxL5seOYijVzsyAU1kAD5Xd6o/+saaz67PxYSsaGbKO
	nGijWIm8icdc3uRhyaLna+c3F8r8P/UfS59+7yetCEp8uEJZ8DhpxoRrU0QE+J3ovlx27NkhOiY
	1DCCWPOP7ekg+1YaiJ+Vz6Vmp9zBOs203WKj6dLs85u6zA4v3M2x7AF+CT+gbVSmq4++p
X-Gm-Gg: AZFdTZcelvdBfrEAm+50244VnwHJi8IASlzwk0VRjnc6a1cWJhMM/wJTXcjuEv10Oxw
	kFATZ7fWRFRpiRvppDYnOqHkhA9qYitx3v3LzLfyuQTlQfBu2DzUZ9D1ikusz8xH6/vbqB1D1ql
	qBVePLPnYRIM7LajqANwWk+zaIP0c+hQRSi6uVcDFGlvxwcCAOe/aclgGK/FfzH9dK3JyDRDsui
	9nn2tfc/4xq+Hx/Y2jFMLd7pR/U3dos2nZygGhxzFgFYsDCt9P/GWyrEyP6As8/miUINgrJT90f
	847lNy5MZ6/QkEf7gtLPQjHO72D6i+Hnz5dh5D9Ku9Pge8CjoBhLjdVBcZb80oJw/a0tbFTxrSA
	1S1amPmFNWbzpq1XUrABs7XSjzaRCkKL+AjPb3XRqkciF3R1jBOycC8PfdGXh0Eh42LlFr3AuI5
	zFgY7IDzYgu8FNCV8=
X-Received: by 2002:a17:90b:2245:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b94d093050mr1110094a91.14.1797423960429;
        Wed, 16 Dec 2026 04:26:00 -0800 (PST)
X-Received: by 2002:a17:90b:2245:b0:3ad:7f4d:2839 with SMTP id 98e67ed59e1d1-3b94d093050mr1110064a91.14.1797423959726;
        Wed, 16 Dec 2026 04:25:59 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:59 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:37 +0530
Subject: [PATCH v3 02/10] dt-bindings: ptp: Document TSCSS hardware on
 Qualcomm QDU1000 SoC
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
Message-Id: <20261216-tscss-v3-2-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b228359 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=bG7T3eTEKvyUblibmv4A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: YL0ukLxvYAFm2f_ZqABrLhaEcrptSGf4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX1TJBtIPFaAbt
 gEPC8M9Okyut29inxf4+jcYwjymUrL1kaFnxsTslqKuq06jvmHcsElZoMv9ffMpB2CsM8RITE6S
 92kwD2cLbX1NT3Ve/LBuCwCe8qXSpL8=
X-Proofpoint-ORIG-GUID: YL0ukLxvYAFm2f_ZqABrLhaEcrptSGf4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX3NuuxfNFA37G
 7sE3xJB3gHV8WURmGAVKplTc5Aih4KmFlWQxvfyDE6cEhUHKVQN6ujYFHBe8aoNBJq0kUgu2cmj
 jOUe0kQy6/sn0idWQUEzUApcvdhNmJmtW6j5xXshfvWvnw/P98iRUI/poMZDkQA7Cy3bysiZeBG
 lIel1bvTWJo9MaY4iYt+dR2bxoiVF/Sk7x1fjS0A8MyCMGgbpG4N6E08y8ICun9GNoeKjYbpV3Z
 LOALlyjc9xUXICpZTHCyNUUOTPi+UOm4GP9BTE3+qqG0BTxG7t7YJHOW5N1QCCs7N0VkNZM8Rqd
 WKKT3Fk+iapRHN91j8282RmECl0LEuIy0pEGYG5YF2+262+hpfO8XKF7MorbzxAkD+zX81SsmBc
 qDRUFKQPmIXxM0MxCjoEs5MSitmxfOVc3utzxvvnhrPQuIQNG6jVL98HIziMA66nXgR/ZJ6bHCr
 iheyNLR3+eCkUuffooQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160049

Add Devicetree bindings for the Timestamp Counter Subsystem (TSCSS) found
on Qualcomm QDU1000 SoC.

TSCSS is a time synchronization subsystem composed of two main blocks:
Timestamp Counter (TSC) and Event Timestamp Unit (ETU). The TSC block
provides a continuously running counter used for timekeeping, while the
ETU captures timestamps for external hardware event triggers.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 .../bindings/ptp/qcom,qdu1000-tscss.yaml           | 99 ++++++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yaml
new file mode 100644
index 000000000000..e0eccdec41de
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,qdu1000-tscss.yaml
@@ -0,0 +1,99 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,qdu1000-tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Timestamp Counter Subsystem (TSCSS) on Qualcomm QDU1000 SoC
+
+maintainers:
+  - Imran Shaik <imran.shaik@oss.qualcomm.com>
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+allOf:
+  - $ref: qcom,tscss.yaml#
+
+properties:
+  compatible:
+    const: qcom,qdu1000-tscss
+
+  reg:
+    items:
+      - description: TSC register region.
+      - description: ETU register region.
+
+  reg-names:
+    items:
+      - const: tsc
+      - const: etu
+
+  interrupts:
+    minItems: 1
+    maxItems: 16
+    description:
+      Per slice interrupt raised based on an external event mapped to
+      that ETU slice.
+
+  interrupt-names:
+    minItems: 1
+    maxItems: 16
+    items:
+      pattern: "^slice[0-9]+$"
+
+  pinctrl-names:
+    minItems: 1
+    maxItems: 16
+
+  qcom,etu-slice:
+    minItems: 1
+    maxItems: 16
+
+  qcom,etu-event-sel:
+    minItems: 1
+    maxItems: 16
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,qdu1000-gcc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    soc {
+      #address-cells = <2>;
+      #size-cells = <2>;
+
+      ptp@1da0000 {
+        compatible = "qcom,qdu1000-tscss";
+        reg = <0x0 0x01da0000 0x0 0x2000>,
+              <0x0 0x01db0000 0x0 0x10000>;
+        reg-names = "tsc", "etu";
+
+        clocks = <&gcc GCC_TSC_CFG_AHB_CLK>,
+                 <&gcc GCC_TSC_CNTR_CLK>,
+                 <&gcc GCC_TSC_ETU_CLK>;
+        clock-names = "ahb", "cntr", "etu";
+
+        assigned-clocks = <&gcc GCC_TSC_CNTR_CLK>;
+        assigned-clock-rates = <500000000>;
+
+        interrupts = <GIC_SPI 329 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 333 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 334 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "slice1", "slice5", "slice6";
+
+        pinctrl-0 = <&tod_pps>;
+        pinctrl-1 = <&gps_pps>;
+        pinctrl-2 = <&hardsync_pps>;
+        pinctrl-names = "slice1", "slice5", "slice6";
+
+        qcom,etu-slice = <1 5 6>;
+        qcom,etu-event-sel = <1 3 2>;
+      };
+    };
+...

-- 
2.34.1

