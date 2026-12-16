Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423969;
	b=JkKv4PtcpE/jqCqMh/I/C9Rwh6vV4edO59FNDcMr2O9B1GNayfgB49AUs6qwf9nfRaQ7
	 qLy9/kAri9v0kE4puzbhNkoIQMADv4ORd55zKemSarxhE00dgJm3Zfx6G/DkJhtgNlB91
	 4ikTra7x7jJZsJhRzhOsqPeCNaMfJh8R1tgMJQ3vB/u4Lnq89EA/Azcmd/5mT6pRKdcGU
	 MHmVsADwyKX6qPkAHY82GKsjNHs1yT5U2idntQbbjTi1SHZfKt7Hqrmf6Pz3QnQ1NMFjv
	 dDfVqm0ldrKFTIeKgAHArPYPLcOF6C2lUI6r6J8gzIisfJsrR9/JXTAh5h1fxwdR3BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fPaFM0eXxxdS9wqndAQzbwqA5rRsbRwFC8pvuoaORnk=;
	b=0SlL3yY5+IdKq11e/gfMyV8WNnBaFR6yol25FbC7DOXVe4Svnd2eFTqW/zpFQ2Vt34Pl
	 ki0/fl/iY5LuAtfoNGZ4e3FNQULGUN91Ta5BdAtcDYVQLt3wIBay+EMFWjuM7pTsDoQ4s
	 B4/VXy54P3/BIBnj2uXtK3EnmeNCyX8J6F7CepLS3K1aKHTkhKo824xsxZfQ4KS0eLAws
	 M13f0MsPDx/ACu4KL90AoxzkzydMyf+t13RHw7hDc1Anl5FkKbJk5RmxGrV2RwZVXlFEQ
	 BuwTt29VpVafkq/4B8aumK7/l94Lk8ynYkFFJ8EusmfUSSij5pxlGzXqJG15A+hLA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WD3b/vFc";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dLCU0oqc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEB8606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEB8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WD3b/vFc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dLCU0oqc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEQQ3506338
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fPaFM0eXxxdS9wqndAQzbwqA5rRsbRwFC8pvuoaORnk=; b=WD3b/vFc+nCvrSRb
	0hkeeTQsmiHEhkjY/cnqt2q5TeHYAVuCLGqqtLa1EfIVHFRAJEVhAxqmIYzRFg6d
	9O1wHOcLNFboxrRqMitJTwhFCLbFcjIaVMCjZmWahgF0U8pyJUWogH2O+NsTqhgz
	pHJDQOhVEosTgjI4mBmPaytPgvXycXiDrYXs0eOJEaVxpii3wQXYiVI+GlaNiHZV
	AzctADIQhjVO54uKrXm0Jav7OsuzlhsiNtm+mnq8bqiP5hw4GiXAlw/2O4EP/1I5
	3bzoa06JRbjEZlRVORu6KfxldQGoPLQaDDuzPubOm8rCbhseUMDCoVg8maARVoQY
	MFAJcg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7twsc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:07 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so1519504a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:26:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423967; x=1798028767; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fPaFM0eXxxdS9wqndAQzbwqA5rRsbRwFC8pvuoaORnk=;
        b=dLCU0oqcVBAW57VmEXKTEUppZ/guRxqUfh7h6/aB1ApIt8nmWaktxnrsEvUB0kYmQw
         Aop5xSYP/rCaJsKlyP6i/D9L9OYxwIRzo+W0975xm4SGLVl9jJ3n/v1S7xQmRExlEqBr
         YaDaXzEXKbAkvBiOzLwAtVY6X+0T3pGnC4pryrauwjc0v22eQ7eVxqvYDCz2cTsbUcgY
         q6oA1qAdi4So8zk/HiqEzKMsXyZw9lQMWM8Iv8nRUAFUTzCkhOaggOajiZEl9PzE8P2W
         4IbTXJwnk5ElqXRZ7axRcghD9oJ8nto4+YjBOJrpT7oSe4nwBeV6Lr44qhw+m0G0hWJt
         hAjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423967; x=1798028767;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fPaFM0eXxxdS9wqndAQzbwqA5rRsbRwFC8pvuoaORnk=;
        b=AOAhd9q697kw8RpVeFJgivCMqb3D15NNNTzUO6vGCU3lFf+Zwo//ccFyKvToHQu+BZ
         KYvB80xL3cMhPmghfBpL/yVhSa1A43EN1Qzo9apjRrS9Ywd/tu4bCtbR1kAMkX5NvSN0
         +jodwfOH2Kd+/lhXBTuSuZ8rx6xdGHvyKxBO1DEAvRsVHcTJ6E2S0W/7/OcDRIZS/zic
         YXaSfIeezM3EMC/Bs1QbMI24H/oFgrbU6HPx67323+8ryOGSaMyRznH1I7bDKpgHwfbk
         Sr0wDwK00nXhF61VAJ6uINoFX0qBoeIU0dbLrxvQ/8jdDcz1y2aNEHOcWTeRGzPjIKS4
         07/Q==
X-Forwarded-Encrypted: i=1; AL+hErFdkFdrZ/tJ2CubbWdUuMaiq/1QhSoz10VDCt2mCYWanqNsnO1J65MpoDKuJbVigZCgZ0IxKRHp8Os9YxyZ@vger.kernel.org
X-Gm-Message-State: AB4q+uE80DapfzFhJNSRWb/2vxRSoj+EE55qBHitIn5NykoCfyKsVSb6
	OcSFxxgbOk5OD0ISmnSsMNKa1gGwydtcb84I5KydhbFd7swBj5Dy7bbwR6faxTj/7Egfk5cMs3H
	1EVia9FfM7EqppXlIRTRpsOlyyah23gkfhYLOYjoGGTSgXUAFVuRHGfskjnFzfUtMDd6r
X-Gm-Gg: AZFdTZfBZvEUsyKilkUYgcqUUHT1Pf6XogyVaE0HzWm9OD/I5Pn+e6IENKMeaIxwvHS
	gp151rzdljRGEiyJIFj8zD/1FZuX0RnnCsTDnjLnOaIeyx7js7PAr82mK+jaicQtgD7DBWVPX8A
	M1mfTFk45d9v6wqNHh/aRB71RtdUjx5HRT9HF3TEHGj214pknMX9MDa78i7V7Auhkq+OT+px3eR
	osyVdl0KaThyQ3taKLYf93u8enz6VIdr+w53twydY2D77l50cytYNXhs6uXcIqaiZJbV7s9Z4FG
	C/JMgOAeIkBU9SXM78xJzI8kSN0igngBJwpuWVWTJwMlyIvGkVM2oQtU4pbK6dorkzMNcauz54g
	v8c1kxLROzfIbdAJwxg0nIeAClpYUDiirU8aj7KgSIahRZKNehD183lPzxtC1pY4PzNbdHLd/eS
	7iHDERX0a7YWpo0eA=
X-Received: by 2002:a17:90b:2e45:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b94c94e87cmr1517198a91.20.1797423966568;
        Wed, 16 Dec 2026 04:26:06 -0800 (PST)
X-Received: by 2002:a17:90b:2e45:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b94c94e87cmr1517155a91.20.1797423965884;
        Wed, 16 Dec 2026 04:26:05 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:05 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:38 +0530
Subject: [PATCH v3 03/10] dt-bindings: ptp: Document TSCSS hardware on
 Qualcomm Nord and Shikra SoCs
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
Message-Id: <20261216-tscss-v3-3-28cc093b4321@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX90zUnL5VDViR
 PCwwIMT0PgXTDMwlodZ2ibBoiunEXn93HwQwEULw7o8fWtEfDlhcyTejBcls5Lw3eKBCaHPrjSW
 s5t7H/O67dSYTxY6ol35VgIlGZXwAIPEg6zCmGZ01jvKKzH6t0oSaC4OZJO3edMPYDrGWyTOTeM
 q+p51dVHsBzuEAaWbhNYLzw8nHX4oE7aLZYsiDHqUrFUgYU+q7rDtXVu31+NBeQ9L8TzPpkQXXm
 NC6Pedt/Mr33zsPj2IZTPmasoTfexoqj0YLKFDad2tCqeZs1uMHLJKcVQpFLcyClpGdzJAC4y19
 pWbf35dn2BlcXW9t4CiRqbYZOuTzdYflgqe99KMrTgWBpd0XRMp4fZKrNGjU6xYvyojKLJTwdG9
 wUUiFPwezPlhnN054kYlSXK69wZFDCDSdolOlI6X08G9zo/9e7I8p8e16u8SofttYmBGovzBmcN
 LRwSCNMdl7IaW6MyOtg==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22835f cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ntvtT_JzqAx7W4hF9jQA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXzLWGyHyqN4U4
 Kz6II0kmLxRea2ahOiq/NXA2fPrDcElCZz/NF+QAgX4NLLQTKEznbCEwlthxTF0ctmiS+DxrMQL
 T7MjxEt4YDvmGcRL7WPd4s1Ll5lQH+U=
X-Proofpoint-ORIG-GUID: R3AAQNxtpFDkaSDLcE7DTUqPZMV9sj08
X-Proofpoint-GUID: R3AAQNxtpFDkaSDLcE7DTUqPZMV9sj08
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Devicetree bindings for the Timestamp Counter Subsystem (TSCSS) found
on Qualcomm Nord and Shikra SoCs.

TSCSS is a time synchronization subsystem composed of two main blocks:
Timestamp Counter (TSC) and Event Timestamp Unit (ETU). The TSC block
provides a continuously running counter used for timekeeping, while the
ETU captures timestamps for external hardware event triggers.

Nord has an additional timer register region used to generate a periodic
pulse in sync with the TSC counter, and supports up to 32 ETU slices.

Shikra shares the same TSCSS block as Nord, but lacks the timer region and
is limited to 8 ETU slices instead of 32, so it uses qcom,nord-tscss as a
fallback compatible.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 .../devicetree/bindings/ptp/qcom,nord-tscss.yaml   | 120 +++++++++++++++++++++
 1 file changed, 120 insertions(+)

diff --git a/Documentation/devicetree/bindings/ptp/qcom,nord-tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,nord-tscss.yaml
new file mode 100644
index 000000000000..1678a0596072
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,nord-tscss.yaml
@@ -0,0 +1,120 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,nord-tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Timestamp Counter Subsystem (TSCSS) on Qualcomm Nord and Shikra
+
+maintainers:
+  - Imran Shaik <imran.shaik@oss.qualcomm.com>
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,nord-tscss
+      - items:
+          - const: qcom,shikra-tscss
+          - const: qcom,nord-tscss
+
+  reg:
+    minItems: 2
+    maxItems: 3
+
+  reg-names:
+    minItems: 2
+    maxItems: 3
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
+required:
+  - compatible
+  - reg
+  - reg-names
+
+allOf:
+  - $ref: qcom,tscss.yaml#
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,shikra-tscss
+    then:
+      properties:
+        reg:
+          items:
+            - description: TSC register region.
+            - description: ETU register region.
+        reg-names:
+          items:
+            - const: tsc
+            - const: etu
+        pinctrl-names:
+          minItems: 1
+          maxItems: 8
+        qcom,etu-slice:
+          minItems: 1
+          maxItems: 8
+        qcom,etu-event-sel:
+          minItems: 1
+          maxItems: 8
+    else:
+      properties:
+        reg:
+          items:
+            - description: TSC register region.
+            - description: ETU register region.
+            - description: Timer register region.
+        reg-names:
+          items:
+            - const: tsc
+            - const: etu
+            - const: timer
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    soc {
+      #address-cells = <2>;
+      #size-cells = <2>;
+
+      ptp@1c80000 {
+        compatible = "qcom,nord-tscss";
+        reg = <0x0 0x01c80000 0x0 0x2000>,
+              <0x0 0x01ca0000 0x0 0x20000>,
+              <0x0 0x01c87000 0x0 0x1000>;
+        reg-names = "tsc", "etu", "timer";
+
+        clocks = <&gcc_tscss_ahb_clk>,
+                 <&gcc_tscss_cntr_clk>,
+                 <&gcc_tscss_etu_clk>;
+        clock-names = "ahb", "cntr", "etu";
+
+        assigned-clocks = <&gcc_tscss_cntr_clk>;
+        assigned-clock-rates = <250000000>;
+
+        interrupts = <GIC_SPI 169 IRQ_TYPE_LEVEL_HIGH>;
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

-- 
2.34.1

