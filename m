Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035805;
	b=3k9cZVtiJaQ/04cvOS61Y/283kWB31nJNmWrjcXM9L2W+6jwNRlmIh59IWMKiM58TfRu
	 1GwHuM82ROnEcKMJTyA8r9snk75do+IpjY1wMjTrDCzo9bnlVVDDJVkD5HPFVK7ZSSkgh
	 F9eSEEOc7aRpY5eoUiJPykidclo3/yINnfFJ2wPnP5Gjbc02hMp6yqpv/tLAmlOgg8Nhl
	 QZZRNV+z4rq8uEQT9TaqwWKHr2BX1Td8cJgHNZ1zqi8EY0yhlVJi2SvBxyDXiU+w09+/F
	 V8TxailAL4Y24SIv9MTcFAUAoB7Sv5TCHrVdERFRG9g8hNAKJ4bKeavfZOFDAbC1A4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
	b=QWxgi33DJute1mmeoasuSDB0GQ0ZGt80cIfq/dJhg8cEV+nY+7d7CpLwBXWIkc8EXXoQ
	 ZfW/B7vUWE7+U9OUdJlC9q6sIqiVWe77RSuANvbVsF2e+jGofR/8+ioDp+8gGpxLKdKVi
	 SjPwoJLWh1NekTEyisdx7wwG72OFx1f0pYU7JICLipTzEpb8O+2pbeyYyCDUlt3meUXeO
	 PqaEjiGmwJcWn+F2JmpkGCZyYlAGBUjJhmum5e7n49jhPa58sRQwCBji48E5bKn66EOf1
	 knpro3FeqLnMdjBbtaL45zyVJfNsPvM+GhuxtdxQrv0LhZxfA7QrpUbFladfkIJv4mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ylk3ckFP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RHZzg8Y/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EED606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86EED606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ylk3ckFP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RHZzg8Y/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHroG1969778
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FvB7ezT+Tnv
	Ugf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=; b=Ylk3ckFP7+EhvEO6yGmIEAeFkyL
	nxeY5R81B0dDPPpn0JppknHX6pU0uKP7/o/xxHX4CDvVg05Za05CbBrAbTFUTGy8
	srnKKxLYAiRjRvZqSD4T3ns+6WFH4i0JAMoB/xVgmtiww4ZfSE3B9Q6Ih4aazK11
	rz7Ytb5pXJm76ZlNtn1rrLsPOBugYjdK7UJoc4zpGm+19jJMtHz1JSjPIYn2E715
	3619OkefkKh7RdMLTPOvWjKgB7ECia+IsI4ODSn91b7/jelDCgxf3lbApYvBau6y
	trapD1h/ruY4+lgI0x0LWgNB194ZAw6oLA3OoVqgYATCA8ly+25XTuiTVTQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793g3mw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:50:03 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso166746681cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035803; x=1796640603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
        b=RHZzg8Y/+/9vcOPqH9MYBEaHccYVU6pKzbCNI92umB+swHSSWT6WCI7Ac5YceQdJhk
         t2UgvDsop8VTcF+gY2id5meIBk3TTcrIc/W4/5wklaF5TdvwZ/UTibhE9X0aY7p0mqQc
         3ANDAg/CKNYnRxSUBXahyYxOKPhDeBDV81/X2Xkz4oCxInZltdeQR+VpR+12s9vbg4jm
         F6+DmRwgvruzjZkq1ZyT5MSgw52UpLfD+nGY8h0dc9iRXJYfGwWeaguVrfsqsF3McMRk
         W68AHyIdjwxrR80NF/5k6f9XWRu02Eb/NEnwMEyKEptkLliRD5pIJkeE+zd3rzrPmCtY
         ajNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035803; x=1796640603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
        b=XtfeNW9U5gnAxOTyaJw2qNuYvRWmi4BJOW/mKSPcBoG4jSQtzITW3A4R8XLjXvIOmE
         gtuxXFv8mPsEAlm1Fl9z1eYYFZ50aOYRpPGs4EzTwMDss0FO/aUnV6tmnZbjg8CQGfzM
         2Vwa6S1Iw+SFwqE9EndP6k3xCRHQPPAMqZLtvB0ycIdJ7Euq0XE4IXZUUrv79LpCOwJv
         Zb9vgzuHsVR+0LWCHNuWks73B9tzaRnjDAMMZWPv1TIFS/IiULzk4g0Hv00lCpR1gSTL
         8oRQAvBO1QKg1rdXxNLP5OXhp4qHOLpNLajzBsrs/3j2GZ+rcOVFmrGz6xq1Y775lREI
         eqtg==
X-Forwarded-Encrypted: i=1; AL+hErFCQhsuv2dudXKmPW3hjbsgdPlBxZxuQWiy6+VFf60cDqFCmgmBlDxQgHbNkBSnMkBflINgkHwFfIKwUrWb@vger.kernel.org
X-Gm-Message-State: APuU4Z/lAuCjj3tBnE7Cp6Z4Gjz8ymLRjq+QHe6GQQq5pCGk7Sh6xbdH
	dvYrh4oZriNB7YsS3B/kg1ewQcgMn7JTixMRiBT32nsBvSWb1FMQJ0IqiCzP2ic+wrHz/bQlAgz
	KoR8lGGykJdZBXMt1/xV0vl08CzwX77Gqg1LVWqlR353etwI9kgNd4YCHCrzHpVJrHVAy
X-Gm-Gg: AZFdTZdNwPlp5M4FIytiSt6qR1gNXl0dPZpTjRnlLMspbopQSJUpRdcNX9BCmd8rSu7
	K5BCWbzSl5kPMSlnkzI8czgR0AjbxMeWoiG6UxBtfctFN+wdstTbTW22IeDSztYbsKL9/w5tTMX
	LMRGtK76pS/6GbrgSRIorYIu9BPFZF+4UmvilwOLv/0evrLMdH4Zjch9UfAZ9IcYplo/7DUzD5H
	Ax67WOjzhb3FCU0YL2DBi1GdSSjj4XNVJOoNOkKU7jSaiqHhaq9+ArXpEWj54PjCV5MrfmRtfmH
	dtYGl1Z/AHzoJTU4DjeA/Rwcs6imrcSgL5gevSzSSZlxBFeuf4uhZ6xRSFr/Cr0Yl+tzLrUi+U4
	YzpfRujvFz1X8+Jh0d28kXMF9aCwcQrVY0PHlxa/QjOjCZwys7mTX59v9taJzUazD/Qp7z13YmA
	==
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr607671741cf.22.1796035802655;
        Mon, 30 Nov 2026 02:50:02 -0800 (PST)
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr607671421cf.22.1796035802201;
        Mon, 30 Nov 2026 02:50:02 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:01 -0800 (PST)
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
Subject: [PATCH 02/10] dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
Date: Mon, 30 Nov 2026 12:49:47 +0200
Message-Id: <20261130104955.1288089-3-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1EYuLSCVCOL8
 KVnRaLvatu+gGHEunDXry6JrtKvHjy3Jp+mU4ggtIUah4n4mWHgJMuKboZE2ATLSYUmNBBl+xRY
 n3pvrgkRfZgnxEq3NIYkvrFc1MyUfA0=
X-Proofpoint-ORIG-GUID: rgAi4PMvni1XxZwUx0RIAZlfa8TEH2jj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXx7D5A/1TxgQD
 S9uXIykTOPphUUxSOQwIIjYgB6TtQebn8P9t354R8/zd1w06p+HyMe8fJswuvI9rW/FOXTS/w4z
 bqeWpwKPGyZldmpVCqvAxT8hgVUR8X2npjBIH0IjKdF0UJzhm7Pjh70IxFmWvu8ck45/Y5w4Kp/
 VparhAsqQz0CLNMRwxWvXZsU9WXuH5MIEcIuDD6MaOlDMjLDCPzGJQma2KHX1dky/ryJ5xDmszI
 BUuXslITR1HQslauuyYsBsgK9TRCmBAiWkEcmS31ZwwtYKvAtFco7+bofCQlgRbvnxixWe4iIPY
 dO1RCttdV2O49J7nOvaN5NtUcFwtLTjRm6OFNTk5BWToc12qzi3qxx5Ly2LqxBtpfM/HZXdtokP
 LcJruz8vAi0xQR4kttBnogdOzqOGkb9uc9UMZDgi8X9/DMKP+8Q7tD3I+pzrVyDPP/mvFBr0Mt0
 leAlqN7jH3aadlh1KSA==
X-Proofpoint-GUID: rgAi4PMvni1XxZwUx0RIAZlfa8TEH2jj
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d54db cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=NPQDqd-LYjGnorX5ZkQA:9 a=uxP6HrT_eTzRwkO_Te1X:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC of SC7280. It is an interconnect provider for
the camera clients, with one node per camera NoC port and one node for
the camera AHB path. Compared to SM8250, it has no GCC camera AHB clock
and no camera core AHB clock, and the camera NoC registers are at a
different address.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 160 ++++++++++++++++++
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +++
 2 files changed, 181 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
new file mode 100644
index 000000000000..719b8e1ef577
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
@@ -0,0 +1,160 @@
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
+      - description: camera slow AHB clock source
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+      - description: camera NoC AXI clock source
+
+  clock-names:
+    items:
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: slow_ahb_src
+      - const: cpas_ahb
+      - const: camnoc_axi
+      - const: camnoc_axi_src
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
+                 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+        clock-names = "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "slow_ahb_src",
+                      "cpas_ahb",
+                      "camnoc_axi",
+                      "camnoc_axi_src";
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SC7280_CX>;
+        power-domain-names = "top", "cx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &cnoc2 SLAVE_CAMERA_CFG 0>,
+                        <&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>,
+                        <&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI1 0>;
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
index 000000000000..4c7721fa503e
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
+#define SLAVE_CAMNOC_AHB		9
+
+#endif
-- 
2.25.1

