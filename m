Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954509;
	b=fst6CcRZd6KxyxQhyglqD8GiGR5FoPtzvLLQ2CIqu/VCsYJnWHxqpwbYTnuqaifTGUPS
	 ZoUfWiy7OaaBhpIyjxdCcc0/EZ7EEifVfNmDzeNW9I7grYo/SS7X38uCMX+SEl2zUqvNh
	 H5EJ8PdfyHIvMEJNCpSL5OsJjV1WlF2xGQeCTT2HNdbWZ/NlFad/jE/0M1ZpQ0WyzaSmS
	 +t75i2MHPzDe1dYEoCFZCSJ/NnVM64Cdkvs0XEXCZ2PCmuNaXBw5ryv5E60LlUy4LTrjx
	 8eX13sZ5KdNjy0ZvJcMVyY5QVKECRrgxo/ytOBU8u3c27uDTo5aKlgkUFme4DfxV0Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=;
	b=GtRbE+LK7G4OlveDnXN2k2+r8Q4/w15CiblYmCxUZGZOspI5MaXDUWCYtJNqmexdtHc0
	 ZeIdpAxVcqO0JDYHw9nftkBx3HimPiHarwKFJz8orPelHJddvGwgsxe2+U2DUeft7+a7J
	 bljqapprvfMaKPFPr/r583cEq+2IUedN+JvUgFDBWZ2f0ZVAdox3C4fQGoJV/rgWsvMMj
	 RxYZy20Nm7x0KfT8yIKkZDirhPaJlYBWYgJZjiRgHK21QthAwuhsIx3RLmBCp68f7J2Ok
	 3fNAeAcKgkBylvoOoon4xrf/1FdoG4c+vcsOdgjeT96C+mIg4Fe+3NKLsWlSFQGZywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l34IYHHk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZTFEeEK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77DB606A339
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77DB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l34IYHHk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZTFEeEK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELWMk1304026
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:48:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=; b=l34IYHHkIl97bplr
	8BX6UREywj3bnS2w1lymomMJHqI5vKp2sZ1E6ZKHtDr6HQJhB2ZbPeq+/fEeXagR
	CB4TowFI3Gd8HIfRjJwNf+/bMNGo/HUXDZSlhx+atdYv3RpJtc2lSXHQYD6e/gE0
	oiCXtg1Yx11OL0sdsfTF7s1Jx3piOLg2XEH63r8oJbzXUssjaxcW/rT5nCmWPKxM
	mYYndGk0Kr8L9EnJHwukD4GJvAe8wZDpwxNxJ7zSZmW3SIwBnWEJ+MN1GM9CDBPL
	b72Nun9OANeFEmpdL2lG4yqX65KpAJ2nOP8hnSwlKFkakPrd7GK1LanRSkZlYGfK
	DuyQtw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5ta948-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:48:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95275a70b81so228768485a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 07:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954507; x=1798559307; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=;
        b=bZTFEeEKDzcwOyiuanyqqKqZkXYpCMbyNEggEuH1Bj2Xo1k0pY4oVSimMkR13l95Wn
         qVi98JXx9z6ZmAcYgB4WZETavN8Ga82+Jo1nO+rjmdkKK1Q7aXm0o9TecEj7UVuiB8Ic
         HEcT2A8F8uLB+oYwhSa4YYg/z4lww9mR4VZsmpMgY6JWlsSX9FE1deq8ol35nbySSVqk
         D/EQT6bZ3KYrFDct/9RaHJKJO5ady6jSyhv9xDEg9C/wFVNdClRmPREV+k/pYsoN1sPw
         ayMp2OMHpewXCCZGpVjPyoIGqmv2FhW2x4g1wHIb0r99zm0HEY5lDUU9zI1J92h6bOFW
         uWaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954507; x=1798559307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=;
        b=ifohL3Vu+dcpXJLjkU+s0wqsTiiwL1hR9Q6pMCYzaeFhdwVEblNQ5eHz+yh0uKSFPg
         Dh9vdZcwRGlpiFey1tkqNIVzgTrG8Kh7pM4wSLIvf2nJdsIVXtj/IUKtVtcKx7jaO2zr
         6g+5qnqeaYY5h8lEOEUhEH131GQEdrqDpBqRlT1MhKnTteddmSik1yHst9tmM74Qjyfd
         qoRwN1Up69ebD7ECpWupKOJUFZDqWBpvkxjL3N77UmIpTcsAcaPBdsdoa/lVSadIuYxP
         vKGJSERNycXGn7jHremiAGAGCQ2caqvXjx44xnvCHjdJoatIcUGV//FNpbAXtObYzeOV
         Llyg==
X-Forwarded-Encrypted: i=1; AL+hErEEI6nEVWr5tSnlszAKd9aOchsaw/5lj2BMwijEpVUTGRK0NwWZlM4fcpu9pDvyjkAHWmRnZbtZl3PCE6Q1@vger.kernel.org
X-Gm-Message-State: AB4q+uF4Q2FxIQl+gmMLc3P7c8NpIJrt8ow+JT+qgruXQT1O7XKRGVDx
	jDD9DwvTbLRuCNSnZvdNjrmK6DwdUrveXtTrtRN4HNb2WKtxOUyzMucK3XCwHptLDR7Ot6sZxm3
	Y4pugbRmmTy8xjA5HJ5sQ7it2ZMSp9BlTXjpX4jfrXr/ny7kniyfMW91Q487zDTa/1eBB
X-Gm-Gg: AZFdTZcxyx4pSGeJeerAPeZqgJS30Da9vU+KTEmegwg5kIz6qe3OiT9j7T3LlX32k4A
	ASoEdgOoFEisFHAV0uFzGl9Ln6iU5STO/7gtZCU+4yMREBeQv//Ivhdlz+P2MPYKGD8ES8RXglH
	aa5L2dcJBKqu8SpDnihRS0iGGGaSzztmLKFNQjWPrPRE18cTaPYmgHfdnO5Sojn+W4NU+F73vtN
	G9zZpFfM0gihCI3PNJ01/0XW9aKLF7n0/9qqXzROa3NW/U5CpEGcr5G4ZG6jKyKqaxOPyaahdvq
	/fKFIFhL6OgxkiJxjwsqU2AWMyTcA+1K6HxGg5xmVS7jWljuYs6dFPbM6jQMKjRO8fQJ9cmgXX2
	y2QUkxC0NtwiSNYDmCKabGHzmRvX+KvBAJtAhk0K5dWrMxyNQ3cWU0CUQobPiUupd2kxn0bAvGi
	6bFjZG057k5ZsRTbWIJc7TQb8F3t1/UE06eR6Rjj449ipaOTzN/50dhn0uYMXfGvWu6HbPfNdTr
	lv0P1mR13oU9w==
X-Received: by 2002:a05:620a:3707:b0:954:9c09:1c56 with SMTP id af79cd13be357-955a225819amr706215385a.24.1797954507163;
        Tue, 22 Dec 2026 07:48:27 -0800 (PST)
X-Received: by 2002:a05:620a:3707:b0:954:9c09:1c56 with SMTP id af79cd13be357-955a225819amr706208185a.24.1797954506534;
        Tue, 22 Dec 2026 07:48:26 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:25 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:21 +0100
Subject: [PATCH v15 1/8] dt-bindings: media: qcom: Add CAMSS Offline
 Processing Engine (OPE)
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
Message-Id: <20261222-camss-isp-ope-v15-1-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a9bcb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=l64rWm3OqFMOLA4dSg0A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: VI86RX5FL7xuoXJp-PLOjxXAzhVgFwMh
X-Proofpoint-ORIG-GUID: VI86RX5FL7xuoXJp-PLOjxXAzhVgFwMh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX1zT1rVAlF2/R
 6B8PYArahNzM/StetpZoNgZ07ymdQbSZnBReg0d9gRXMg6Q++UyL57gkxe3LKpZ2xagepAfpIu3
 kAWAxrXkkCLVxP6Vm4JPf7Dil6h1qxk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfXylTCbVg6XkEN
 aqK2eAJSWh8TR/MC4Y128m37EtT7E0rzicwkBPQRlMDBtotg/teqZ8JBjUoDMUuVyAzrn8u7u5L
 VqLlbrKeZIf2MDrxf0+MXij+5xF8akTHp692AOYuK8XROUcQNGt2JqIYd63w0qB+ZxzAn17xbmw
 2bTJaRtt4lqxHAnf+hjMOTcZt9nMRU7/wFH0HVKByxyXEKlAAUTmc7VNPgDgP9Ll2alXJvkapny
 t84dQ3FG4gd0uLbMdedq3Pr8ulZEGHxzzlTCuLp8eIBpJQ6QemqiNv+PbsDhXK1AXCmJsVNlXFF
 1LrJsHwss0H750sv7+luS64JIA2J7NDVrZ0QhzhpKFj0eOW6AKulXy+1KhlnCuM9fJ9v2fDQoQi
 CnedYfJfE970RQ6Nur/2zLKSMQFLozmjJ0H82iGbBVjapEW7BxaBpb+HjopVwpYNbJIUhJpllLk
 PL7tfkr3S1qVZUDf3sg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

Add Devicetree binding documentation for the Qualcomm Camera Subsystem
Offline Processing Engine (OPE) found on platforms such as Agatti.
The OPE is a memory-to-memory image processing block which operates
on frames read from and written back to system memory.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../bindings/media/qcom,qcm2290-camss-ope.yaml     | 151 +++++++++++++++++++++
 1 file changed, 151 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
new file mode 100644
index 000000000000..97d37c06b0a5
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
@@ -0,0 +1,151 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,qcm2290-camss-ope.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Camera Subsystem Offline Processing Engine
+
+maintainers:
+  - Loic Poulain <loic.poulain@oss.qualcomm.com>
+
+description:
+  The Qualcomm Camera Subsystem (CAMSS) Offline Processing Engine (OPE)
+  is a memory-to-memory image processing block. It supports a range of
+  pixel-processing operations such as scaling, cropping, gain adjustments,
+  white-balancing, and various format conversions. The OPE does not
+  interface directly with image sensors, instead, it processes frames
+  sourced from and written back to system memory.
+
+properties:
+  compatible:
+    const: qcom,qcm2290-camss-ope
+
+  reg:
+    maxItems: 6
+
+  reg-names:
+    items:
+      - const: cdm
+      - const: top
+      - const: qos
+      - const: pipeline
+      - const: bus_read
+      - const: bus_write
+
+  clocks:
+    maxItems: 5
+
+  clock-names:
+    items:
+      - const: axi
+      - const: core
+      - const: iface
+      - const: nrt
+      - const: top
+
+  interrupts:
+    maxItems: 1
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: config
+      - const: data
+
+  iommus:
+    minItems: 2
+    items:
+      - description: OPE read (fetch engine) port.
+      - description: OPE write (write engine) port.
+      - description: Optional OPE CDM (Configuration DMA engine) port.
+
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    items:
+      - description: GDSC CAMSS Block, Global Distributed Switch Controller.
+      - description: CX power domain.
+
+  power-domain-names:
+    items:
+      - const: camss
+      - const: cx
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interconnects
+  - interconnect-names
+  - iommus
+  - power-domains
+  - power-domain-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-qcm2290.h>
+    #include <dt-bindings/interconnect/qcom,qcm2290.h>
+    #include <dt-bindings/interconnect/qcom,rpm-icc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom-rpmpd.h>
+
+    camss_ope: isp@5c42000 {
+        compatible = "qcom,qcm2290-camss-ope";
+
+        reg = <0x5c42000 0x400>,
+              <0x5c42400 0x200>,
+              <0x5c42600 0x200>,
+              <0x5c42800 0x4400>,
+              <0x5c46c00 0x190>,
+              <0x5c46d90 0xa00>;
+        reg-names = "cdm", "top", "qos", "pipeline",
+                    "bus_read", "bus_write";
+
+        clocks = <&gcc GCC_CAMSS_AXI_CLK>,
+                 <&gcc GCC_CAMSS_OPE_CLK>,
+                 <&gcc GCC_CAMSS_OPE_AHB_CLK>,
+                 <&gcc GCC_CAMSS_NRT_AXI_CLK>,
+                 <&gcc GCC_CAMSS_TOP_AHB_CLK>;
+        clock-names = "axi", "core", "iface", "nrt", "top";
+
+        interrupts = <GIC_SPI 209 IRQ_TYPE_EDGE_RISING>;
+
+        interconnects = <&bimc MASTER_APPSS_PROC RPM_ACTIVE_TAG
+                         &config_noc SLAVE_CAMERA_CFG RPM_ACTIVE_TAG>,
+                        <&mmnrt_virt MASTER_CAMNOC_SF RPM_ALWAYS_TAG
+                         &bimc SLAVE_EBI1 RPM_ALWAYS_TAG>;
+        interconnect-names = "config", "data";
+
+        iommus = <&apps_smmu 0x820 0x0>,
+                 <&apps_smmu 0x840 0x0>;
+
+        operating-points-v2 = <&ope_opp_table>;
+        power-domains = <&gcc GCC_CAMSS_TOP_GDSC>,
+                         <&rpmpd QCM2290_VDDCX>;
+        power-domain-names = "camss", "cx";
+
+        ope_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-200000000 {
+                opp-hz = /bits/ 64 <200000000>;
+                required-opps = <&rpmpd_opp_svs>;
+            };
+
+            opp-465000000 {
+                opp-hz = /bits/ 64 <465000000>;
+                required-opps = <&rpmpd_opp_nom>;
+            };
+        };
+    };

-- 
2.53.0

