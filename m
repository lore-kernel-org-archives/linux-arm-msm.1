Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022766;
	b=x1O/L7rdvYccL64raR+8onse4lmYa+Qh5IW6Stjpzr8flaof/2OG0/GBKNoa5julvUpZ
	 PxlouQ6EB1DDUmrWqaFni0BvkNLRDh0vs2cV9QtjoppkJ5MRaCZAY4kcDxlUGwJyoD/QV
	 ELZAuaTRf8L1MqZ4cCjba8qF8PNbNc3hQ4gw6N1oPy8JbpbLCVj07vxPvag+bzbmqqzx6
	 Sw9aASajcIyar8oi1M0KUDoDmZMtSdn33OHg8fpMb1suWdM0lVxybqSTzHP63kF55zBzo
	 ngsYLPqidwAy7utU3nRL1V3UbpsgVNLEf6hF+yNkAGm+iyWAJCAw9JviAMrMIziYqTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022766;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=;
	b=rhHbmigrZKl3MGV1Skegah0E9TQePT3XZwb6FC1eSZeKahITw2wti4lnWm4j4uNxQX0X
	 xL2cuKVm9I6R6/0bCCsRBStwGmFWSPhQ1lBcW9hxande5y9e4V7oNwJsqNqYyig3E44s2
	 B/80UvUqeCfRkyyPD8H5qaZrFMg3qqbm6Bro2WDv2mvlIMOKO3j9Yu7Mi6IRsAmGUfz7b
	 BWRY+w5/EM/IMz/tDIStzyyXhAwlvQ8O8RRKExtEOinRieU7FjxlDe/kUji/20t/SdwiE
	 bZTWO8IsT2oqQVoz5f+3U38GvFxPVfuhWI+2fxgckxWOJFe8OdICxUJVoUjnfDJW9VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YYN8moFF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="COT6r+/m";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05291606A33A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05291606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YYN8moFF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=COT6r+/m
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6nGL21640866
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=; b=YYN8moFFGnjY/I2i
	D757YUQqnvhCxB6EOhbhIvYypCjcs92uPRYQ368X4UaCYC67T4Tw9GLAd4MaGbHn
	1Vj3QBRwXOgKa/mCyKNeBvPa4118aud/i+PF6Llnt0e5mIzfWQxyYjUDH1hhL0c5
	52IoW1IC/a9p2JRa3vldfd4uRrg+hCECxQ7hI2cabTBkXv4K+DIsufkBtJ/a07X9
	J+8OBsvqtjKLmHecLtwStZ8Kmtrdg5aIJlpFcr74gJOS/1AIvntdpdrwoVstFAkT
	AEjPQd+rBhtnDL1dN5yLgHRpsRmrm18emKE7g/YYfS4oKCCmil6pMhmrFmKby6k4
	ijkEug==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477g2vn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:12:43 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdd9fa2a558so8095286a12.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022763; x=1796627563; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=;
        b=COT6r+/mOVhONmIoAK0jmcJaEG3wsHEEJqUN53PdmcJb0PBukDsI2Umc/DLClP8yRP
         t3eQddX2QuPSFaLEp7N2vi1zRD6DM0CN0yUwUKw127zxwh0p1UkZWcbhsPI638tQDT0J
         lfY3Pys0HvQ6U3m/8TgoGFCTOJaOC8AflJ82APURtOCYOgOG0911YUfJG+uCVgODM8Cr
         K/BnT1WC6wXa+UAlCgRo0nXVqXueJtKxE0wncEq0lbUL7s5dliYIBLxAMJ2L2hbfPdVr
         0Gmhog+1M5DXLj2SZNT33AHYlaCemKM+nY9rQBQXhzWlo2hvF1Kf09r+63sPaugAl3CL
         8QrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022763; x=1796627563;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jUT6NJkSlv6SX7wxyKGJLaHlFolIDzg8PRipgUJJPqQ=;
        b=QVsUSb1lnx7+/CkxIuf+uvhtJGUCCHcQtMxNwUBBn0d8NraDA1A7bCvQ3CVyGSNa5J
         oqCgynBDXK8EeaIk4XsjYNVR53IjA55oX2aKVT4XZZEXvNHawVORMEETGSAqH9Nqgqg0
         V3h29q5vbAJ5uV/OH2Akmtjo3+Cwun4wqxvTw4FaEVZ8HcLVH5bQY8bFWYoka+0EDDeE
         ikXM2iS1SjGgdB4403OXoNQLWVh0YrKzxRSsZmLxm5OtUU+1uy4VzUp5rn4SZqMo+c4o
         sEfw09YpdeRDqVzvtH6DEdgmb6UDhF00qGl8uUQ/FVZBm34ZfolDLQKBveDwyBO+sz9W
         DknQ==
X-Forwarded-Encrypted: i=1; AL+hErFPOTLP6X1Zc/GFneR/BTS4CiUCHVpI0rS3plyG+JjFl6K1G5YQKi+wk5chCDJMAjcPVbxuiqYSeKOopi6d@vger.kernel.org
X-Gm-Message-State: APuU4Z9TnbDQgz8GqioEIvJY2mANKJLb+j8qwO7/o9Pdg8r13Dx9dvCh
	YE723+OKaBmzKar+4Bte+L/pMdP+b2hYgscUeTaM6iAXu1vt94XzDVPbPVtcB7OmUnPJrbsijE2
	c7QHcHKs3q8T5ZWX9HBwWf7n49qr7+JxD69mSNGX4C0Uv11W10IuPPfIGCW60xWbTBp/u
X-Gm-Gg: AZFdTZf8QhqqmxKgKsingM5bHCv5ANnxuvEzWZspFHxD7onekq8hrmvDI8gLr34/dgO
	XI84kUruw+YMZ6xPkge+AEFLJ7GlSWGNLrvVZCD4dTwX5f32SEG7zyNfrvqlFOt8Dw2Y8bvEAe+
	BJpo3hVPAoBQlDxiGAQMRpUfhHpJPbYxFlcevcyIofICrflvs5pTJTYxTCvslZxTkYpjy3lbo59
	IJnRZ8G2xykkWrtyuKwn8RIzIGFPneHZYVBtsh+9wVs6+2fs9gwWwi3zEaiwg6ERIoOz4ntGjBL
	RIX1ym5eB3LCyJO2D7D3hp5wSBrrYmviUzXoeQjzZY3PrCmqhNsRmVtYa5ezbg6iQnkNhyEHcvi
	YoIyR9IGlj5sCNI5pfZnz7a8FpxIflCr6mv+JfeTBCH47RBDu77AjAuAiA5Jxt7zFVI5WpVV0kE
	0pxsN2r+Yzh7Z4UmsXYEIL4q+iqYHDURaiN94=
X-Received: by 2002:a05:6a20:6a21:b0:401:350e:c451 with SMTP id adf61e73a8af0-4014b65c5a8mr38378831637.23.1796022762844;
        Sun, 29 Nov 2026 23:12:42 -0800 (PST)
X-Received: by 2002:a05:6a20:6a21:b0:401:350e:c451 with SMTP id adf61e73a8af0-4014b65c5a8mr38378802637.23.1796022762371;
        Sun, 29 Nov 2026 23:12:42 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm17842394b3a.36.2026.11.29.23.12.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:12:41 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:11:33 +0800
Subject: [PATCH v2 5/8] dt-bindings: arm: qcom: add QECP owned CoreSight
 STM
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
Message-Id: <20261130-introduce-qcom-qecp-feature-v2-5-dff9ae87327b@oss.qualcomm.com>
References: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
In-Reply-To: <20261130-introduce-qcom-qecp-feature-v2-0-dff9ae87327b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022726; l=3463;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=ZEnpVL/GgFx0FtJvfFuWgYw2uVeP2HxKQ7TN+wCTOus=;
 b=aX9zJBw5wK8E77T18PGv4fkMqcrQCSbATBPft9MmO6aDWEVIgTDedPtISt4qaKaH9H+yJsjAZ
 6YuWKKfMFStDxzKOmWvmIOvqLVKNT6N3IwTIXD2mkuEnbAsZkjXGUgq
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: Nn9UKPY3JOjEIf45JOsj1ImLtkx9-nqD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX/QWVsyq3DrMk
 PWgOYR2uJD78oJRONX6YFVs1t92D5RMo5iRqC2Qpii0+iX4YJdHc+vwuUn+WYYwoEIdvE2YhWVn
 r8fmOcgP/hgrViBcWeXmg/cOT9A4SIA=
X-Proofpoint-GUID: Nn9UKPY3JOjEIf45JOsj1ImLtkx9-nqD
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d21eb cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=bvj_MyEvAZR4VjOIp38A:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXxDkpack3Iy8h
 +Ze6paDnwJwmWviyBukvDhor6XS2E1Vv//8exIhi5uO/yXjvH7SF8KvB5HgtIiMQ52BHlSboGcg
 OADeF5x4fqHOvJCjCp3v+Q75oJBg2utOan8/+kajRMvAwpb5uBCTcZs8yJeBA0nl1vJtgR8sqe0
 q6X/PkT0Tdvtd7fA5p4Y2rhnY8trkrILFCmNj1M3lWshpKVY2DOjVdh33AQ25jJXiSOMMMgkEtS
 fEtE1NT1DF0KqeB7M1WMnQ+D1a9AlmoApnHh+OQ7QDEwlm5ReBSbHr7AioTeukXSbFH70DOYesn
 IFhcEeqb3T9aoDGCVLQ0oaFYZWtx/yW4Lc62Tu/9kNdPbJb514MBJKT9xlbjRjcuMlqalntgSfd
 DCUexbTUUyjEoDnM6f34Rl4flO250I9EohBviLRoK0JwXztR9dPhn8gqrL1aCti86v6jVpOEJQC
 P6tceXMz9gDUZNxfkWQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

On the Qualcomm Hawi and Maili SoCs, a CoreSight System Trace Macrocell
(STM) is owned by the Qualcomm Embedded Co-Processor (QECP). Its control
registers are only accessible from the QECP, which configures, enables
and disables the STM on request of the operating system. The stimulus
ports remain accessible to the operating system for writing trace data.

Add a binding for this STM. Both the control register region and the
stimulus port region are described, as for the generic CoreSight STM.
The control registers are only accessible from the QECP, whose firmware
identifies the STM by their base address. The firmware service used to
control the STM is fixed for each SoC, so it is implied by the SoC
specific compatible rather than described in the devicetree.

The Maili STM is compatible with the Hawi one and uses the Hawi
compatible as fallback.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 .../bindings/arm/qcom,coresight-qecp-stm.yaml      | 76 ++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
new file mode 100644
index 000000000000..1461ee294739
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-qecp-stm.yaml
@@ -0,0 +1,76 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/qcom,coresight-qecp-stm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QECP owned CoreSight STM
+
+maintainers:
+  - Jie Gan <jie.gan@oss.qualcomm.com>
+
+description: |
+  The System Trace Macrocell (STM) is a CoreSight trace source for software
+  instrumentation, made up of memory mapped writes to its stimulus ports.
+
+  On some Qualcomm SoCs the STM is owned by the Qualcomm Embedded
+  Co-Processor (QECP). Its control registers are only accessible from the
+  QECP, which configures, enables and disables the STM on request of the
+  operating system. The stimulus ports remain accessible to the operating
+  system for writing trace data.
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,hawi-qecp-stm
+      - items:
+          - enum:
+              - qcom,maili-qecp-stm
+          - const: qcom,hawi-qecp-stm
+
+  reg:
+    items:
+      - description:
+          STM control register region. The registers are only accessible
+          from the QECP.
+      - description: STM stimulus port region.
+
+  reg-names:
+    items:
+      - const: stm-base
+      - const: stm-stimulus-base
+
+  out-ports:
+    $ref: /schemas/graph.yaml#/properties/ports
+    additionalProperties: false
+
+    properties:
+      port:
+        description: Output connection to the CoreSight trace bus.
+        $ref: /schemas/graph.yaml#/properties/port
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - out-ports
+
+additionalProperties: false
+
+examples:
+  - |
+    stm@10002000 {
+        compatible = "qcom,hawi-qecp-stm";
+        reg = <0x10002000 0x1000>,
+              <0x16280000 0x180000>;
+        reg-names = "stm-base", "stm-stimulus-base";
+
+        out-ports {
+            port {
+                endpoint {
+                    remote-endpoint = <&etr_in_stm>;
+                };
+            };
+        };
+    };
+...

-- 
2.34.1

