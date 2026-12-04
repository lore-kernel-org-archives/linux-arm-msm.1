Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370828;
	b=wGR2GLP1ki2c3JP29Bn6x6m+Se7VBNuO50MqPMh/IZSVH2ZyrV4G57Ep2CMqUBkjiTIQ
	 HfTH3Z5pw2QYR8C68tN/CBIBnIQeBqAyD0SdS4ehgbOFEOTrM8uLk2eaptIZE0KVRixV7
	 GXOyXmti2hUfoF5XZakspqEzzMxDBz+3HC9t3xQ1PNrR0RJfQkPdZCOnntWwFOhnY5cYZ
	 2/iz0uCbsQE7hXq3gUnUdjx8Q/8zGOmdUb31cACFz8Lx2V6Zch91XB8E5GwXm4V17VWiR
	 eTkucIVpvYJcPRMoJmxc8N9p9VqtMY3eAhgIHvNf4ndJ0Ojf7sHxaZCU4A+qE5gbp1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Wi48TD7boje+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=;
	b=ukvpWYTAuAiKiXjnteZXstPozULuX3rTrLHVUMjL8is8tRt7BmuqCaryKPqGcAfB+D3+
	 ulmdKvDTc5Yi++ixu+fKOXgLLbF3aDHYk8pYBavkt2+qSUb8VEAHBD6O5I/ojR4iPsQZu
	 hmDUas+qgxUQQEfK0zp6ZWGXTqW95t1ojL2fnpCicdqggWEnwRKaQgQ3i6W3axqrP95IQ
	 MTAdqSBuGhTip2dUgARBqfhe5GEymYPrV9AzSk6ZfP/cFK3FRiI213UzJ6GAAJNyciKSG
	 ffldCcxztF3uTarmY5XR2w1s1gUx4OJFgfwqeIQ29FVoOt6uclJa9yBKWqqMXfPdIxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xru30iCh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djsds4oY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744B1606A69B
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 07:53:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744B1606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xru30iCh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=djsds4oY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GJfS1440345
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 07:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Wi48TD7boje
	+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=; b=Xru30iChkTQISPQheodAzxRp/iH
	RV8Jx1fke8b0jZLK4rp1CajbmgYEKNYlrk4c5W19IDaElG5lEYc1LsfwyIHv5Nxn
	1CU84vhmR9kbrcBAKqb9TsDlFhZs+JuPNBEWlpxsJNutd8aqNO1yMmALCJ2F55HY
	09nJ9GhANlec3urH5WQuhOUyZms3FfLi1jzidJ0fW9Qf/Y4I2d8sjOku/8Y4nUiD
	nnsXY4XZYlaCl9Inave6KrbRNBFsFXnHWW+H5aXb7PAxpZKS3HZ1kTikNuPR2bVW
	0fEPQ6Q8+7GMh7KrwnlpuPVGTLsrb7JbRgXQ8LsDn1uFcLg86QFlNc2ROsw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rgekq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:47 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d32175c486so145363137.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370827; x=1796975627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wi48TD7boje+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=;
        b=djsds4oY26k+NpbeOk4ojDYjmekCS0Z1TtreGRIxUaJsqIOfyILjLrMSzsO8navcfy
         sjfWR2f2ePN2ooUaP1ST3ig3yLnwiwwAeMSVNdIDJWJbHb286E1YmyR/3kw46h2b/PKR
         3WAC8UaGctm4lhm7Ai1aPcTJuy008bG7G5Rdh2tcwQC2Fw2C3CLQ6KQOt1kU/1p35vrW
         iN+ACbbguWZxrqvYOdQjt5sWvgS697cLqTWNCm8MH2rNgAHJ5Qh5HQ2ZG2GLzXZ1aEg0
         DJjb6GxlIc/+pOMHO7o+fJJ5ihVAiI1swy9szn+2yFc6SPXUmO8DiJscn9Pi1FJq1seB
         +svQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370827; x=1796975627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wi48TD7boje+L9ZlKGjnWL+nwfQQh4E0yywgZGaHHGM=;
        b=UNg97IQqTAG/l57EKoPngSHCp6VDGlfaI6Ozqw+d8HESvdjAFXNbVetOXisfPqc/XQ
         QZUAHGfqOJ/8/eJADZMA9o4YGgnSaVPdTe5xueNc6WVj9K5NYSoRRFBldnV0tdBejE1W
         5zq2qom2APi4EdHWfxcy8jZFRe88MiUuU+l0+zajlixvxRg5MMtwMcSkX7yO6ollwEHO
         nQze0D7BhK2CBNS9shzBnYVWgnunaN84/Oc0vRWrmBnlfuZIVGmOw+hw/8lif1I59iSl
         YqIk7qMiyQVP/SrdUBDdwX5f4UCHie0nwEXlT3UZDqmkR6GS3gSVF/YaKwdDcznBFSp3
         ydhg==
X-Forwarded-Encrypted: i=1; AL+hErHs5/4aH8JBqPuEpKUtXBNpha4MQ5h6cP64WBSn6t2bS2dR+S7lwzXJztgv4eYIPzwDTBRQH+kM3ECbXV+x@vger.kernel.org
X-Gm-Message-State: APuU4Z9FcZTiQAAV7SuuJmg9jMpeKAF7cvVgqn2E4F9ZmdpAjxWVa7Zd
	ZmKD24DbTpb6Pnc6ji0VwCIDzN839ZMIXu7UXq5DygUc899x+/sbKGUaGo1DMTkOmWfcFf6QWiD
	KoO+bP0tFWJRyCyIYzc7mm3350hcbEWvGOIVYYAaenr8SGT2F6uTycmsdB5/4SZ4850jz
X-Gm-Gg: AZFdTZfqBykDT9s/8/JIvEoJLj9zy5ZQaPzKDaOx0F/02kz5bQEsP31vzpPU7KM9kdm
	O6ceLosAtJssd9U/xgefWuOYTACeAWPOGWXrwtylhdezOvxJZw4Q81qY1pZuhxFlnKLv6U6ByTj
	g5J/Lz7c4ZW9nZdnWGkeRd0TAtXdt9HGQkGBTXbzofkCMlo+Bfwet7ohkM3k+Fns3Ptyrx21Qng
	K0/7yBf9FKvjRJmHV7x5be13QZIPrlo6eMhavMof5dGOZt8ujuzrSSFPPhop1QvJfm2f1GPXJ2R
	EtazlwiydnpQyHetLSwFzQypuPpU/v97MwSPBUjGWjEvoYmiIGOJ3uBtfJ70wcUIo1nmn3+pMba
	CyNRpHbe3+T8KQwLgieIHEelEZtgKXqwnRhqfHFDkGAfr0onTtLI88oIgqnEeb7rHHH5uS2u9
X-Received: by 2002:a05:6102:604c:b0:7d2:7c63:59fd with SMTP id ada2fe7eead31-7daec8ee919mr756410137.34.1796370826669;
        Thu, 03 Dec 2026 23:53:46 -0800 (PST)
X-Received: by 2002:a05:6102:604c:b0:7d2:7c63:59fd with SMTP id ada2fe7eead31-7daec8ee919mr756389137.34.1796370826111;
        Thu, 03 Dec 2026 23:53:46 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:45 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v2 02/10] dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
Date: Fri,  4 Dec 2026 09:53:31 +0200
Message-Id: <20261204075339.4077387-3-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: qWc5CIDEX9tPOT2Awe2I4_CV1Qx1HXpw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX5guY0PM8zXjx
 N0ZqxZmL9bk1OYfnFpyKwcZAD/AeSlONU4WGzGaI2ZEQCdeW7+8vm2x5F+fIUHr1L3BfSWqMmSU
 oBF7EoQDT3cdxDItZhskyMCj5aHyMUE=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b12718b cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=NPQDqd-LYjGnorX5ZkQA:9 a=ODZdjJIeia2B_SHc_B0f:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: qWc5CIDEX9tPOT2Awe2I4_CV1Qx1HXpw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXyp0GAqEffZ7N
 e4pVzkbdYI3UIEUd+i4aTosOVeX6xX8sGn1Lu2kW1lpeWxwhk4ppCU+XUPCB16DUYUAzLDYeJL7
 jixvBA1U7VqZ8j1k4s7gHNrYa8f9fL4P7W0lUSN5uPEe1/pU65wwOY3ClF239WjfuW9W0DRsCcU
 dzKGXbtMrIeCvbq7qGxt5cnXp34FltJjZrndof4gC4tnqWCjNI4KsoQdsOAnTfGmBshiD59QpJ7
 ZWC7qxB4EWPziGVq1z2imKKahlMq/wODt3pPV5gGlRsoN0di4qxwjaGFpqCw0jldKtI1sYjt50B
 LYY6lfGplSOHwP1Lo6tbxnLVEoBX9tifPXUP3hfnWKi9fMz3x9OfgKbb2VxTM2+Xzpfxm/FbUe7
 2VPvIWx8WHbFA6Ah1T8XDpSfxBlCpBtf1CYI0Wpdj8qRtgfes6anbkqGV5joexFobJCLBWk7GYE
 cBCwraQ9zE0DhG76yYw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add the Titan camera NoC of SC7280. It is an interconnect provider for
the camera clients, with one node per camera NoC port and one node for
the camera AHB path. Compared to SM8250, it has no GCC camera AHB clock
and no camera core AHB clock, and the camera NoC registers are at a
different address.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 156 ++++++++++++++++++
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +++
 2 files changed, 177 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
new file mode 100644
index 000000000000..2d8bc60dd3be
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
@@ -0,0 +1,156 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sc7280-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SC7280 Titan camera NoC
+
+maintainers:
+  - Atanas Filipov <atanas.filipov@oss.qualcomm.com>
+
+description:
+  The camera NoC connects the camera blocks to the multimedia NoC and
+  DDR. It has one node for each camera NoC port and one node for the
+  camera AHB (config) path. Clients request bandwidth on paths that
+  start at these nodes.
+
+properties:
+  compatible:
+    enum:
+      - qcom,sc7280-cam-icc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: GCC camera HF AXI clock
+      - description: GCC camera SF AXI clock
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: cpas_ahb
+      - const: camnoc_axi
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: CX power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: cx
+
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  interconnects:
+    items:
+      - description: config path from the CPU to the camera config space
+      - description: camera NoC HF port to DDR
+      - description: camera NoC SF port to DDR
+
+  interconnect-names:
+    items:
+      - const: cfg
+      - const: hf
+      - const: sf
+
+  '#interconnect-cells':
+    const: 2
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - power-domains
+  - power-domain-names
+  - operating-points-v2
+  - interconnects
+  - interconnect-names
+  - '#interconnect-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,camcc-sc7280.h>
+    #include <dt-bindings/clock/qcom,gcc-sc7280.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sc7280.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac9f000 {
+        compatible = "qcom,sc7280-cam-icc";
+        reg = <0x0ac9f000 0x10000>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "cpas_ahb",
+                      "camnoc_axi";
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SC7280_CX>;
+        power-domain-names = "top", "cx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+                         &cnoc2 SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+        interconnect-names = "cfg", "hf", "sf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-150000000 {
+                opp-hz = /bits/ 64 <150000000>;
+                required-opps = <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-240000000 {
+                opp-hz = /bits/ 64 <240000000>;
+                required-opps = <&rpmhpd_opp_svs>;
+            };
+
+            opp-320000000 {
+                opp-hz = /bits/ 64 <320000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_nom>;
+            };
+
+            opp-480000000 {
+                opp-hz = /bits/ 64 <480000000>;
+                required-opps = <&rpmhpd_opp_turbo>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h b/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
new file mode 100644
index 000000000000..01645008582d
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SC7280 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAM_ICC_H
+
+#define MASTER_CAMNOC_IFE_RDI_WR	0
+#define MASTER_CAMNOC_IFE_PIXEL_WR	1
+#define MASTER_CAMNOC_IFE2_PIXEL_WR	2
+#define MASTER_CAMNOC_JPEG_WR		3
+#define MASTER_CAMNOC_JPEG_RD		4
+#define MASTER_CAMNOC_AHB		5
+#define SLAVE_CAMNOC_HF			6
+#define SLAVE_CAMNOC_SF			7
+#define SLAVE_CAMNOC_AHB		8
+
+#endif
-- 
2.34.1

