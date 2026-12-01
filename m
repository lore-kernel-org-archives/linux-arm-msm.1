Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083225;
	b=o8MEnHxVnzY3+snIkRXTBJ3qT9xRdE+IIo6eInVszrcCqYR/DEG8Xvst08ayElE7INQP
	 RBuVfI9bnPQtOLFE+9LRNndug/XF4BMDKmLHo2d+SBvyAtkTG3bGGz7rO+RCQZ3AbthXy
	 epu/6lKkP83KCk+3QZR7OMSr8aUsZDrTVEYCgjWOaB7tiJwzb8Jo4bdhYZYzzk4m/gyd/
	 6eb6Dx/7RLVNa/z5hALHPzgcc4J7cCS0loXeDofVqpx92aFNveEWQy+1Lkzt4eP7yv3RG
	 V7px+edViVED4pGuw9CWhHOHRn2U+Y4jxJ7C6nW70WyTN5xhSTDnOmYZ1U+O5Xy2Auw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y+MAKsZr60+prZqfFWCiEEpb7+zhU2afC8WbZLetcmw=;
	b=DPaJUwxcynzfHxPlebbIrLrj8m0cktSN3bAI0APsv2lY9Hc40aMfo7/hGXSbolzVekLj
	 9Sfc6+659OQwOaFtpcHlJXg3w51QGYq8NERnNH3cvhgD4mvcO6YB3KXU4kFFB3yFJ2xZM
	 SzM53mIibUl8W8uTYg7BLEdeRB316V5GUjcWDFQoEWiP8lpYEpRnZkas4GCSbnpInX6bx
	 gknLOYUfnO0TBpni5NBy7HWpxxLck0emJlix0464Be5VJHgVeVXbgeDgio3Z/e3H3C2xK
	 5Z4F+UfXftzFkdH4PUT227Hu6azuZ1z1zigv/BiZrZiYSdWOPKKsAIQg9morgrt105w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azXS0orM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zme5xhc7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586F3606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 00:00:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586F3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azXS0orM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zme5xhc7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDPR2032747
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 00:00:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y+MAKsZr60+prZqfFWCiEEpb7+zhU2afC8WbZLetcmw=; b=azXS0orM/gRmxXZX
	5QBsGHJwNhQxnsXcr/shsp/lNS5/LHR26Mw5aiO5Rq3as4dKMNbsXfpwkftBhACK
	xd9MFvjrE8Hr2Pd5UH/XmvZsn9tuL6GKrf2ZJpnaojsciMMu4ZE2TS7qZHkz20fj
	LIdvBGyNn8RDzpEOVcYlfCd6kUGo6vNWVROy0te25Jz3R17gkDoaz4KbOj7F0vX+
	ofbyhiho2P/8rheRi1RYH2DN1DOL5zeQJkvfx7j1I9Th9Est8gKKZ/eWqrGnHyMO
	5h2Jum6KHl5IjH+cjJTJSDIt3QfOlZ2bzPEpwkJ8y0LNHjvKeVNXbiwNZptKMPV4
	3x2Qeg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx10p7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 00:00:24 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38711d03e80so192469eec.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 16:00:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796083224; x=1796688024; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+MAKsZr60+prZqfFWCiEEpb7+zhU2afC8WbZLetcmw=;
        b=Zme5xhc7+JbdpA18lZGv8z3y+ioETOAQvjQRpmtAiycR7h9YxKFgzBb/uTjlS7JRsd
         msogBNKmUx6kyJYcmX0SZPk2DdV9eaPg3HRHuo/bBbj9w5VyQ+r1OzO3xIfwe8PhinlD
         WJD8MKtxvm3GRRVwTrNAtzxbM25sYgeeX7lFRsr6Vuui1lCDBp4SH8ulOvZA3AIz1wGY
         HeTlzN1GdldDHDcedUhQQChD8pkqyrOp6yI1fjmVQtnZt3SAYl/gOMRzZkR7IzqnunHh
         zCZgCBE+CzZcmTxflZ6/WDgTan4i5hTtIzwiDAj7zyZcTS5J5Fo60BcRq1uoFFev2Lue
         LEcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083224; x=1796688024;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+MAKsZr60+prZqfFWCiEEpb7+zhU2afC8WbZLetcmw=;
        b=MIi3ZvAN8rd5W6iuZrntIjvt9/LRD7eothz5XL4SnevcIWW8n14Zi/GYxbrs2KGw3M
         2387OvEm7lfGAN4HbWLPSurGPv8fyIWUrgGoqmCybPWv12b2Q4m5pT9BP5GOXXGfc+zJ
         QbdAoYTNXRMY1l+Fih3UVueeA3yWJBLP/PdAKLVSr8HKpbRpGThNVm2b5QgP9391T8ha
         NvxEKZ+O6kCluDdd5M7ulQpYs78ekOeejrTs9oYiHBM1/DgCx6uiSyfYKGZh/6xXFq4K
         XntBIe4MUju5xCSkUe9AhY+gIyppa1YHX+iF52PeBBCVvZJ+IGII6l1KFJSzaN+0d8G3
         OGFg==
X-Forwarded-Encrypted: i=1; AL+hErFYBDbp+H+eY6G0NViHOUTWL1lhbwuixYzUd1vGFtlVeRF6un2Ij4Eh9qzDiSbW9M/ld2e3KNFCUMl9X7R9@vger.kernel.org
X-Gm-Message-State: APuU4Z+19CFUrDyuKurFWHVWIFSt4d10q8nS1dlEeh7TdmcbH65xyAMH
	KAMdbrRIYnKp8NdIoSU4IWUoNEJOPg0bJTAEvEh0rkHL5GxaDtwVY3bXsxkf0937YTXuYVciLA2
	ziE96hoYSsDST+Cx+LeZ2RdbiNjfsmRC/aysxxFS89R0yITC0sjyLbBHerY6x9kztywaJgGtRoA
	RM
X-Gm-Gg: AZFdTZfTmrHsiIkOv69VbiykAz4ULFO4zrVdBRSaNjEjxwP7pZquN5SnF9LNymjhccS
	cWqrfuY/RxmE1rbELsQAk713MYFNipYPqXAxTS1D1cv9Z5Q8iT8BDOMADlp6SKXfVLpLoz/31oZ
	BBmwN6yrTyPQVl/0WVEBZiMcnUvC0wEHpwS58cWEMzb9x+CoSQrd89daB5CwCJVvSIphiqdSocq
	+abekOT5BaCI+mGqp9WlzcJRhO8qByk/d0xDAqS7MUgGDZ8PBAfKE+ahyeWCQHW5TcVAmeB96EB
	Yx93RjOEONaBI1maEQLniek0Mp/TvRviTuG/MVDocznD+EqcDy2id3lvis19BQqvRD+ptPe+U4U
	L0iMWCjF1llUtFB+9BBn+IPqeSHSYdV8v5F4w50RO7CLeP+n8HOqjwtZi6qk9mmfZha2CSYLeDP
	GoAQeWWY1J7KqsqlEv9hNe+4s+su0FRdz1Cg==
X-Received: by 2002:a05:693c:829b:10b0:386:c3c4:b914 with SMTP id 5a478bee46e88-386c3c4ba54mr37176267eec.0.1796083221871;
        Mon, 30 Nov 2026 16:00:21 -0800 (PST)
X-Received: by 2002:a05:693c:829b:10b0:386:c3c4:b914 with SMTP id 5a478bee46e88-386c3c4ba54mr37176071eec.0.1796083220651;
        Mon, 30 Nov 2026 16:00:20 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm94064373eec.20.2026.11.30.16.00.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:00:20 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:00:16 -0800
Subject: [PATCH v3 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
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
Message-Id: <20261130-mahua_iris_enable-v3-1-311fdb15a11e@oss.qualcomm.com>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
In-Reply-To: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796083218; l=6361;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=Fc8skBo7z7hLivpSawfUjpXsn2XbQN/qt2VC9DVAmnU=;
 b=+7LikDwNEYL6Dhg7Mze6dGnnujJr2D9qljRawgDZ53tSX3KsKatovLS9JswoUE2mWbUfOqX59
 bVfta25hOhEBMf5NRC6vY9NVyfHQNSrDxlgq8EOcVu6qjLOYZocEXbO
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0e0e18 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ZjsRUOjYzCQhN9IHvjYA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: ucFCI_SI0-hF6_5xemI1Zro9ZMzM_Xm4
X-Proofpoint-GUID: ucFCI_SI0-hF6_5xemI1Zro9ZMzM_Xm4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfX9pBr0KB+4gaU
 LLihNZgtF4whki2Gwtp/78QMqj8fEO0n9hJ0ZoiAwLWwVi5gVrLFSxmoxxPpT1zCCGSq5WlHOSy
 t2Wmb6jPbXuSLIbrKjMzBAZOBWLVxQM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfX+siqqSB12/dI
 Ha+RK1iRTDZhm6mGqbHZPwXpXt3rPDgk51TmGEAhjlQJB3l14BfV7VAE20QoJhXEMx+LY3xeXf4
 ya7zC5bf/AGTpSWpOxWtlOMezBvdrGLzisofdcg6Fey0s3/e2c6baKHDrgsQU0uHi3wsnC89lRt
 Z9DgiOgz4Svf/BJr8YDRI7Xlz5S4/gmwJY45e6hKWw5QApL4qEDwKJUoL5G14svhAVvImSKQGpw
 j4aJaZj3KvMV8fBgsl0c0q6lmg7JorsispOHYmsKQ6ELv6TYvuo/UKs4wvZzS4HzxtnOeBxMh8+
 Th3TSorx+TzpXSaFYyQl+u1DD02geZElwGnV7PyR8HUJtyBsT54pWa00OXFIEvM818uGde8M295
 cvVTsQiTPoL4ZTZ6G9DyeWREFBHuRYogf/NttLS3dhsf4zIK12tMCA5HUOaCUASZBMPk1PRwNf9
 ztHCsT8O6wHqr86rhrQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300095

Add a devicetree binding for the Iris3.9 video encoder and decoder block
found on the Qualcomm Mahua SoC. This is a single core derivative,
leveraging most of Glymur data with the clks, resets present only
for vcodec0 core.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 .../devicetree/bindings/media/qcom,mahua-iris.yaml | 200 +++++++++++++++++++++
 1 file changed, 200 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..5a96fd4ea08422daf3eb0fa832a75a4994e86ffa
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
@@ -0,0 +1,200 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,mahua-iris.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Mahua SoC Iris video encoder and decoder
+
+maintainers:
+  - Vikash Garodia <vikash.garodia@oss.qualcomm.com>
+
+description:
+  The Iris video processing unit on Qualcomm Mahua SoC is a video encode and
+  decode accelerator.
+
+properties:
+  compatible:
+    const: qcom,mahua-iris
+
+  clocks:
+    maxItems: 6
+
+  clock-names:
+    items:
+      - const: core_iface
+      - const: core
+      - const: vcodec0_core
+      - const: vcodec0_iface
+      - const: core_freerun
+      - const: vcodec0_core_freerun
+
+  dma-coherent: true
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: cpu-cfg
+      - const: video-mem
+
+  non-pixel:
+    type: object
+    properties:
+      iommus:
+        maxItems: 3
+
+  operating-points-v2: true
+  opp-table:
+    type: object
+
+  power-domains:
+    maxItems: 4
+
+  power-domain-names:
+    items:
+      - const: venus
+      - const: vcodec0
+      - const: mxc
+      - const: mmcx
+
+  resets:
+    maxItems: 4
+
+  reset-names:
+    items:
+      - const: core_bus
+      - const: vcodec0_bus
+      - const: core
+      - const: vcodec0_core
+
+required:
+  - clocks
+  - clock-names
+  - compatible
+  - dma-coherent
+  - interconnects
+  - interconnect-names
+  - power-domains
+  - power-domain-names
+  - resets
+  - reset-names
+
+allOf:
+  - $ref: qcom,venus-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    video-codec@aa00000 {
+        compatible = "qcom,mahua-iris";
+        reg = <0x0aa00000 0xf0000>;
+
+        clocks = <&gcc_video_axi0c_clk>,
+                 <&videocc_mvs0c_clk>,
+                 <&videocc_mvs0_clk>,
+                 <&gcc_video_axi0_clk>,
+                 <&videocc_mvs0c_freerun_clk>,
+                 <&videocc_mvs0_freerun_clk>;
+        clock-names = "core_iface",
+                      "core",
+                      "vcodec0_core",
+                      "vcodec0_iface",
+                      "core_freerun",
+                      "vcodec0_core_freerun";
+
+        dma-coherent;
+
+        interconnects = <&hsc_noc_master_appss_proc &config_noc_slave_venus_cfg>,
+                        <&mmss_noc_master_video &mc_virt_slave_ebi1>;
+        interconnect-names = "cpu-cfg",
+                             "video-mem";
+
+        interrupts = <GIC_SPI 174 IRQ_TYPE_LEVEL_HIGH>;
+
+        memory-region = <&video_mem>;
+
+        operating-points-v2 = <&iris_opp_table>;
+
+        power-domains = <&videocc_mvs0c_gdsc>,
+                        <&videocc_mvs0_gdsc>,
+                        <&rpmhpd RPMHPD_MXC>,
+                        <&rpmhpd RPMHPD_MMCX>;
+        power-domain-names = "venus",
+                             "vcodec0",
+                             "mxc",
+                             "mmcx";
+
+        resets = <&gcc_video_axi0c_clk_ares>,
+                 <&gcc_video_axi0_clk_ares>,
+                 <&videocc_mvs0c_freerun_clk_ares>,
+                 <&videocc_mvs0_freerun_clk_ares>;
+        reset-names = "core_bus",
+                      "vcodec0_bus",
+                      "core",
+                      "vcodec0_core";
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+        dma-ranges = <0x0 0x0 0xffe00000>;
+
+        non-pixel {
+            iommus = <&apps_smmu 0x1940 0x0000>,
+                     <&apps_smmu 0x1944 0x0000>,
+                     <&apps_smmu 0x19e0 0x0000>;
+            iommu-ranges = <0x25800000 0xda600000>;
+        };
+
+        pixel {
+            iommus = <&apps_smmu 0x1943 0x0000>;
+        };
+
+        video-firmware {
+            iommus = <&apps_smmu 0x19e2 0x0000>;
+        };
+
+        iris_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-240000000 {
+                opp-hz = /bits/ 64 <240000000 360000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-338000000 {
+                opp-hz = /bits/ 64 <338000000 507000000>;
+                required-opps = <&rpmhpd_opp_svs>,
+                                <&rpmhpd_opp_svs>;
+            };
+
+            opp-366000000 {
+                opp-hz = /bits/ 64 <366000000 549000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-444000000 {
+                opp-hz = /bits/ 64 <444000000 666000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_nom>;
+            };
+
+            opp-533333334 {
+                opp-hz = /bits/ 64 <533333334 800000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_turbo>;
+            };
+
+            opp-655000000 {
+                opp-hz = /bits/ 64 <655000000 982000000>;
+                required-opps = <&rpmhpd_opp_nom>,
+                                <&rpmhpd_opp_turbo_l1>;
+            };
+        };
+    };

-- 
2.34.1

