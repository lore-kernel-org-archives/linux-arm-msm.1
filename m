Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423956;
	b=Xsort38MU1JJd+IxymiK17PAUAXEnZVeb5eRYBMRU32FOoBrluCeAUNdiKdQ8RR5TA9w
	 v6uhNl1OdRUvP3IAjlPvmUWytBQWC9do7YTcn2rlvZbeXxN369bCdaOKqNj1l795H3Mq7
	 nUG1EOvMi48hxNKNuVVVAqbOHhV4SZk04489ErHrPM84BMrJoX2zngqOA7+mXnDJDLSgD
	 kLNexzz/LXTnk+1CTuy5NDTcHl8C5aD2DIk5J+mAumY2rUuRZQzjwDNVkCRWpy9haeh89
	 W6MlM1kleBoVcWg+nTuxtbSWZ2NRwwzIRE9Gdh+xGBcsgp5JWpJtFpyAIcsG9DDi3Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
	b=F+GO9ZyU8h+ROUfEB8JXQsbpc1XAUInQD1ZrIhBA7wvWAhbi0ouOb7QAOnSxTXgLiru4
	 NPD2TLE267VT+KKBuBjDXTGr6eGwmvatDwGAPSMD9pc3nR6VWOTwgdMur5B2uRirW9qXJ
	 sWYBCYnSaQwhd2FwMhx7QaifaQ8BWXArGrkpyqEg34ky7yE42byKKi1S+eqM3Wwt735By
	 tWO34F0mxLukmNbkOvVAc9cngPTwIToRheN9/SHgecE2lhoEEt/Y6q7zZLJU8Kh+jWtLS
	 ik8OFwk9zfMe2jXl3WhPT2nu8ociSfb/2qdUIWLrRvshGFB/8HtTeUG3jTZ8sFUgNvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLEYjK3A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll1dgr7n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B39E606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B39E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLEYjK3A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll1dgr7n
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbLnB258930
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:25:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=; b=DLEYjK3ALCZzWrRZ
	CoiqnMVVLd94NkmS/4nJnQkfKzD9tz3ee2PLHvtxXdMy7R8qYh9gmy2IZw21Vd8B
	+gxWLxJo4WN6qikV76v0x/ZtOg3FefvyLmMW1k2xJ2V4ORA3eD01YuOwl64TEmsX
	T9mEdzgnpfAP+CUzeMtvmtQ9FLNviQM2fDJmSJePgMaPw7AIr/JTIs1lYiaWAgtP
	WT/088/IagXsE1XpeRrCRRH5GuAXabTuN33J0aMY2kkmGYDkK4iiyNarh//r2g/x
	VvEDFyC0FzTsTLt4VAceRHdK52KwIK6l7tsM3/pL4/j+FWio7Lln0rCM6eXGXzR+
	pfst+w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gpjr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:25:55 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so2445627a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423954; x=1798028754; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
        b=Ll1dgr7n4gqDA6LRQ0kL4AZIMWQ1zmPILnaSXRXYETTdIkCmLQOp9TqLjWBrIxfO5Q
         9CcbhZLCQcZVJ2/HJRjtJrp61CO62GtNt939NyIcEFDRqr11etJlYL6M7zhep4jAu7mR
         mpUt7iwIx9cCCjVhTSm0HCaxeU57lzZWnfhM6Zxsqm3cBPa+EYVLVc2LsYe8pocIdu5q
         V5GfR1CmLHtaHhFPCin9+b8X/x/lqUHAxd8G07P81AFXTDvxyPnkqMaB+iiTQDB4FkpA
         Ajdg2k/xSdLeyw7qG5mBMJZeVpSWgVjBXnGUbDOfb6/cwsZIid0QIije3ShxMS51N+A7
         wS5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423954; x=1798028754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
        b=dH+jyI4PMVox5qCzZo5+06Qc1CEgoEDY303SRIcTU7LA5AYqru0E2/+8S7z6KVMhzo
         VqQakCMHvzv6MPcfj6pwI1b2RwAfHN3wPooSdDwyu16IQfk892BAD9Nlp3DKE/Rm5e8I
         hxayUjxJ+A2YC96f1ch9INTqpKv+KJnXUBj9uCI5oYxHuLE/Wzaprd3jryoN+jNedDFj
         6rvVhdSP8I9tOzVJc7kKZa2J7qMTwOoZYxrFk4BY5IdDf1V6olTATPpHFPIGboxXZubG
         EvI6XrJce6PuM47aN9s6I2I4tEGmD2QlVimx9BUtTTesLfQZffMRo4mIGW7Mu9B3pbkR
         ODwQ==
X-Forwarded-Encrypted: i=1; AL+hErFSa36rnwxgXWsls5xBpRcFbxr2g0lDVJI5KrJg9qfslmF7BgvrRxbfzWdnrIZLkomsiaOUAa/JX4ChvWu/@vger.kernel.org
X-Gm-Message-State: AB4q+uGvM1pbrPtxfSW+ZXy1/zGXJlrJ00h7YsKVtstVrf/xk1KV0eza
	94c3787OvQmzl9akuUZqMsN2nRkAKev+HH56jfpVtxjfAOpXAGO3X/6NQIbZcmQzS5OeXxek2JU
	GRgBeETRRT3gr03juKvAP1sj8uXMkDsEPMnTqO7w694pxuF34BMTBvTDhuN+vAIEERYZBZOZ0dv
	L4
X-Gm-Gg: AZFdTZfzf0sMAI0xtEbeIcd/68NkkZkZ1gUFXjOTpog5dOg2IBeKKiFG3HgMhQgGsTE
	e37NUK+0O9yxHoqfxmxMoQxD7wP7Zi6+KxCBWQwoGSzsmppCZZHAAFt30XOwMxzpTI1b16pC2IP
	fHYDzyuQwLfJ2Z5F8MUoFCd9b/StDwmVueTeVLbloygTPFb3hfRMtQ94m79+MKRrC2KbMhmU34i
	T7DNawEjj3RZe6e21aBmZNtaau/d9M7iTywhesK43RRuhAeIcd31gNeQ/kffCvS1SepEjXGfjn+
	IthsAfilQWzMxkst5ONF7OaU3oMe6XqWezkS7yPFck0ou3ArAjOy3AXpLMPTrlMm4J6R/Z3cRuZ
	Et1nUPVAVhG8CbWgLMRnzjrmpf3IlrtWfIpZRU0ImwQy+AUx4+rsi9W/dzJfSBEPos52PKflVS2
	nouPwxT2hAhshPMsc=
X-Received: by 2002:a17:90b:51c1:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b9460723b1mr2542772a91.39.1797423954097;
        Wed, 16 Dec 2026 04:25:54 -0800 (PST)
X-Received: by 2002:a17:90b:51c1:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b9460723b1mr2542730a91.39.1797423953579;
        Wed, 16 Dec 2026 04:25:53 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:53 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:36 +0530
Subject: [PATCH v3 01/10] dt-bindings: ptp: Document the TSCSS on Qualcomm
 SA8775P and QCS8300 SoCs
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
Message-Id: <20261216-tscss-v3-1-28cc093b4321@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 5YZ8pD4l8GXRbxLbvISAKJZfLcyo71wV
X-Proofpoint-GUID: 5YZ8pD4l8GXRbxLbvISAKJZfLcyo71wV
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b228353 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=mcFP9djfoIsIUEB4waUA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX5vmtb/Xr0mkG
 7sKa4WXbkEVIFs8ld4BAvx8/zdPfom+zAyqtFppA++KBI89wvKS1BoPX5S/5HAOna6A0Z+tquKJ
 YUVqUtx9n4X4remUrCXFJQenaXvLKeM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXx7fEcjtH8gma
 Od8oiCq8oLIPIMvC8bPnndV+AnVcEt7jTXCdruefORKGvFBpZ+CI6JqpfX0C1P8IyUH8hU3U3QY
 zcExo3MwKBV3OJQ3Y+Ar3Y74LYKxaGfIOai1q9vpbs2a2aZKmmSUjbxj6sfXtsiirIvpdQVN0Zg
 o/Gd0Z6Kqrbpa+SczxtoMJv3qOAAu2a+ibiPakb3Tpgg7vkHAVteJv8t+srtxJqz6LufhLxzKPR
 nHqpjMWtImktnLFTpibsuXmrQz08YdVfOmOalQSdns7j8kiGPLdNh8ew00aclEtBxemqmhQ5nXu
 +56fhLL9sgqYaNoK6xDVXWZvspWDcm1WDGMleqNqXXtCj9IdUx1xsVC7yr0X3tOE2xGsJh4+w0Z
 2kA58IYB1xPFmevIm7E3NDM2vgSvEkx5//IJX+nrd0rSHmioSo4zISIBlc+UZa//aYaxl0GC+m/
 ccxdILHNkIh6AJ3nPMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Devicetree bindings for the Timestamp Counter Subsystem (TSCSS) found
on Qualcomm SA8775P and QCS8300 SoCs.

TSCSS is a time synchronization subsystem composed of two main blocks:
Timestamp Counter (TSC) and Event Timestamp Unit (ETU). The TSC block
provides a continuously running counter used for timekeeping, while the
ETU captures timestamps for external hardware event triggers.

Introduce qcom,tscss.yaml to hold the properties and constraints common
to all Qualcomm TSCSS bindings, referenced from the per-SoC schemas via
$ref, so that later SoC additions do not need to duplicate them.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 .../bindings/ptp/qcom,sa8775p-tscss.yaml           | 97 ++++++++++++++++++++++
 .../devicetree/bindings/ptp/qcom,tscss.yaml        | 78 +++++++++++++++++
 2 files changed, 175 insertions(+)

diff --git a/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml
new file mode 100644
index 000000000000..a0e50bf43f7f
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,sa8775p-tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Timestamp Counter Subsystem (TSCSS) on Qualcomm SA8775P and QCS8300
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
+    oneOf:
+      - const: qcom,sa8775p-tscss
+      - items:
+          - const: qcom,qcs8300-tscss
+          - const: qcom,sa8775p-tscss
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
+    items:
+      - description:
+          Summary interrupt raised based on an external event for any
+          of the ETU slices.
+
+  interrupt-names:
+    items:
+      - const: etu_summary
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
+    #include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    soc {
+      #address-cells = <2>;
+      #size-cells = <2>;
+
+      ptp@1c80000 {
+        compatible = "qcom,sa8775p-tscss";
+        reg = <0x0 0x01c80000 0x0 0x2000>,
+              <0x0 0x01c90000 0x0 0x10000>;
+        reg-names = "tsc", "etu";
+
+        clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+                 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+                 <&gcc GCC_TSCSS_ETU_CLK>;
+        clock-names = "ahb", "cntr", "etu";
+
+        assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+        assigned-clock-rates = <15625000>;
+
+        interrupts = <GIC_SPI 766 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "etu_summary";
+
+        pinctrl-0 = <&cci_timer0>;
+        pinctrl-1 = <&cci_timer1>;
+        pinctrl-names = "slice1", "slice2";
+
+        qcom,etu-slice = <1 2>;
+        qcom,etu-event-sel = <1 2>;
+      };
+    };
+...
diff --git a/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml
new file mode 100644
index 000000000000..50b5e54f3db0
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Timestamp Counter Subsystem (TSCSS) Common Properties
+
+maintainers:
+  - Imran Shaik <imran.shaik@oss.qualcomm.com>
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+description: |
+  Qualcomm TSCSS is a time synchronization hardware IP consisting of two
+  sub-blocks - the Timestamp Counter (TSC) and the Event Timestamp Unit
+  (ETU). The TSC and ETU are exposed through separate register regions.
+
+  The TSC block is a timestamp generator that maintains a running counter
+  used for system timekeeping, and is functional with just the AHB and
+  counter clocks.
+
+  The ETU block captures TSC timestamps for external hardware events. Each
+  ETU slice binds a slice number to an external event selector. Whether a
+  board wires up any ETU slice depends on the vendor; interrupts,
+  interrupt-names, pinctrl-names, qcom,etu-slice and qcom,etu-event-sel
+  only apply once a slice is connected.
+
+properties:
+  clocks:
+    items:
+      - description: TSC AHB configuration clock.
+      - description: TSC global counter clock.
+      - description: TSC ETU clock.
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: cntr
+      - const: etu
+
+  pinctrl-names:
+    minItems: 1
+    maxItems: 32
+    items:
+      pattern: "^slice[0-9]+$"
+
+  qcom,etu-slice:
+    description:
+      ETU slice number for each entry in interrupts, interrupt-names,
+      pinctrl-<n>, pinctrl-names and qcom,etu-event-sel.
+    minItems: 1
+    maxItems: 32
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+
+  qcom,etu-event-sel:
+    description:
+      External event selection value for each ETU slice listed in
+      qcom,etu-slice.
+    minItems: 1
+    maxItems: 32
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+
+required:
+  - clocks
+  - clock-names
+
+allOf:
+  - if:
+      required:
+        - qcom,etu-slice
+    then:
+      required:
+        - interrupts
+        - interrupt-names
+        - qcom,etu-event-sel
+
+additionalProperties: true
+...

-- 
2.34.1

