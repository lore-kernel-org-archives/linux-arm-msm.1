Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370832;
	b=saz95LxsD4ghI8jXe9Wej9uO8V4uyDEvvnkrqRcl+0tGD6JUUs1hKQLMHYmFcuxDFV/a
	 F8i7ncFIHInX4jA2E06yvAXSgHk3E2zI7mQd7cNtPGM/0Y5ai3iAA/yRU2y/e3FyXG2Eo
	 7r2jc8RgY4UtjePD50UzoVAMety3fqFm+CQdhTo4zDTTjCthRsQqy90sgjEfrEhPXQGWQ
	 irwcmFqiwrb7cCKKBBSVqBWgyf/LG+BqAD8qT8ogICh1a0ZSOPevLJSTZHfii2pRT+1pe
	 BCkH/qkSK69KHZz6pw/krsWwHZW/IMK1rhnUbhc5MWOeoX7kJuPxoc93hybeo/9bqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=628gcG1t/VteJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=;
	b=p80Obg2ApNhlCE8xajawJ0MITTXCrvSEsaWlVHlMjmkgMMgbLFU+T8wN5O0Vw6V15CcT
	 vPbVa6ziRDf2W5oMeivnGLX9rBWqIu2/+D+ktFHuMHk5KK4Mj+aIy55le629Qi17bs0G+
	 xpfoDkjtfNr+Q7pHNJ9F4VwiIXjg5cwziB+WAECmCqLH+Q+903uq+sDc3rYxJWYlaFsPM
	 90q7atn6HZGSye2FNX0dhvIl4VmIdNhkDkjmQVTtRADCFzwmVBvk/ju94FYxtDF6D3lks
	 JmjQchi5Vi595A2/yVYKIND60+S9dJtTHchk0xYyCIgHcZTCv+SzkwObkghddtgKlvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cMb/JgPP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cMbynntO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DD8606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 07:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22DD8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMb/JgPP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cMbynntO
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45MdwH1699888
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 07:53:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=628gcG1t/Vt
	eJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=; b=cMb/JgPPHcHuj4qhkfmwAW4O/Fx
	Q3ozyebzplgX6C3+QDKnX70hPhEirU94kq8DbMZuGCucGflVackKWLbBqOO+77FL
	IaWlkm4c0ZNOgEexBKhDG6soZZiIKemyTZE0zSszL/3hSeJpFkEfHmZJLT4WkSZt
	2avB8WLe1P3Slo6XxNY1z19LwqRQ8PHdxRDY0MRdVueNvFr2Zj3frKy0uT0qYvdp
	QOOkn8o1EF029BTkPW4AU7CaUGNoFYAT58GSNfNGa+cDGdWPzvRrCuiG53a95AVK
	DH+YckJWir98CTP9CzxNAgJZCZaFl48sjfKPD0CxnrFZCxmbUyj9UB9xjOw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xrern-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:50 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2f2df81bbso611629137.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370829; x=1796975629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=628gcG1t/VteJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=;
        b=cMbynntO+cxI2yBsvEdcIWU7GGkbcmKSKHaPxGWL+KZLTtMmjL3Rt0cNOIXoWPdGuM
         AwDPvLnHorE49UPCo/sGSwjyeuuFuQi7lubaoCinsqhRAj/+ouIM73IAzAFD9Bfsmj9q
         uL1l14ZJ9+rVSddvk8v9o2HUgOCi7zfnqoIfifExDq/2ph5ELxegS/gABHI6Baq4FJ3I
         XEr7yXqvpVHrrc5GnAmllvD9g51l4a0MtjrtRPwv45V1bQLNC2FE2btbaCp1zAbNDBwz
         w5ayazrhPRSIAC2pANbYBdPWatLAWNKcTERit1fxlHxMoT1Gbp6S3TR5nckY9MRgnh0p
         3ukQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370829; x=1796975629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=628gcG1t/VteJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=;
        b=qg5h5eAe+u5yVSVAx8UZTT9228fjinwrMkbTbb6PgXkOJQoAAdRXfgh4CETTgP8O2w
         khIoZ/E1Ei4II38S0SjuoNCa6xjMVZ6T0TQBKtTBM+ya4Z/fn3DsVqkECnYqOjSnluWM
         qKgj82QLkAwfT4A4CBvivUgaShG1qK9qgjyTLuTRzX7Ljh4euvJsLi4cSDrGHEo4mHqI
         5lkQkohRO4pWHXh7EB5sLvFBi+Cb8TQVb+qXCyMqOIrhCWcELOfkB14RubpG/WA4PWMb
         8/xSLwKryrXviB2bbtmbtgLB55UQoytjrnpaDx6TgeVmL1qaVzN2AduOOb9lnhCHlxsP
         Kujw==
X-Forwarded-Encrypted: i=1; AL+hErG7+R9AJWoW3W505Dvwxlh2g6XY0kVb5ms0dwNmIgRKKCIa3vf6MAXBrYzzv6zhbwhWk4Q+OlY6EwfRQcOT@vger.kernel.org
X-Gm-Message-State: APuU4Z8wKjT9+Iy9yE4I+k45yO3Ozfu9BQrEc2me+nNDnr4l1bokQ9Le
	fYa4tYrCcxz+FtjBtfZGzjf3yOG/MHwK6Dzmd72VO1fa5Z5n+HJrZx1hCRNCkIx1njay5Z45oSa
	L4ELgW3HBq8FOvv6aPSy5FuAWHOSKffTFuB1s7/xQbHsM9AyJN+Jd0XqZBiaWfSSygHl9
X-Gm-Gg: AZFdTZeYWyMHJlatbVBHBw25tnOAtSf7B3POsrOppRHh6y5Ef16fbbV4Vid6ZWJrNwE
	nSPximFIs6tMwpim3liL6htigwRbNdrhTI36DCCnAM3WevA2rjNRaXIHaYjE9h+Ou3fQgkP5xaF
	+BD6hM84D9FcUZGdoedjny9JAk+YDUDMJVYw+viprL95dQf/6INnIV+W98C97AmSGFD8XdpJ6ta
	eyYBbj4nddJEFMdFdWa2aHFBkQ0kajpF1+DP02EBmUZyc0dSSU5EKJiT+Y5OUXPJEaBJMMXrrLl
	ZjVoPxbw1ORhV57h55Qws1ebS7xNe8fnTA4Yvi7o212ArHMa1X4aGmUQDazLbDve2uUUez62E0D
	3WbfRWPOnNpgHkdcDUwkgCcSbrLEObCiC0qoSSq3pfvDxcdDiP/rjJuqIHd2U1tegICtdkDjF
X-Received: by 2002:a05:6102:5802:b0:7c3:2168:d603 with SMTP id ada2fe7eead31-7daec30d9eemr1177622137.0.1796370829372;
        Thu, 03 Dec 2026 23:53:49 -0800 (PST)
X-Received: by 2002:a05:6102:5802:b0:7c3:2168:d603 with SMTP id ada2fe7eead31-7daec30d9eemr1177612137.0.1796370828893;
        Thu, 03 Dec 2026 23:53:48 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:47 -0800 (PST)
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
Subject: [PATCH v2 03/10] dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
Date: Fri,  4 Dec 2026 09:53:32 +0200
Message-Id: <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12718e cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=EYUX_RUoUpGXgYuSLRsA:9 a=crWF4MFLhNY0qMRaF8an:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: FTGTc1jWxJ_rWsox5mB7hnw-iMluu0M4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX7DXMflrgTLvL
 qATBn1QcEdqKrMC4W6x7KH+gnj0iH4da6WKQzxXqkjV3j7eE7smVLrdiAbDgBCR6gc8eMLtEM59
 /II7SE4z2D0JdQa2QCTu4wre8TMw4tm55ELzVyirZBuGi+4ZCguw18qvzk/6wnSKoomnAK0OtGp
 1RilW9G99JEs5tetA9Y6JgsWLZUv2vtxoYUVXU4CoTUQN7fGg7QoCrWBPIuVcPZqzXQtzCTKlo3
 34L2FfpknYTWM573TbNtN/6IPA/DoT3Iqnox/TQAZ74Xuqc1ymHiAtQY9oLhzHpuPpnwpDmjWVi
 fCdBauvWb7jXnN6a5GQx52tMkS8eiZsxBwqdPzu6qwlu12q+3yMCEe7WbNmQGbBiCZnrw3njQy9
 4ISir3qbjaViy5WntZ2XaK3MwHsFeDX1gH8sXGiQiBBNR6C1heUwt6wGAkF8oABR385HVLPLGi/
 Ax8LydvX7BJ3Q9Ma6/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX1cSx2bxRjJfq
 qKpTq6P6j7i0KZpraMD9tD7/c+fsNeyepeEd8ef2GwdQG92TFshwKL7MRY2O2b007pQDGuDS6d1
 JXyWl8KCUebCuAuoxoOUoy10jhESHQk=
X-Proofpoint-GUID: FTGTc1jWxJ_rWsox5mB7hnw-iMluu0M4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Add the Titan camera NoC of SA8775P. Compared to SM8250, the camera NoC
has a CPAS fast AHB clock and needs both the MMCX and MXC rails.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sa8775p-cam-icc.yaml    | 148 ++++++++++++++++++
 .../interconnect/qcom,sa8775p-cam-icc.h       |  17 ++
 2 files changed, 165 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
new file mode 100644
index 000000000000..88fe0033074d
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
@@ -0,0 +1,148 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sa8775p-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SA8775P Titan camera NoC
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
+      - qcom,sa8775p-cam-icc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: GCC camera AHB clock
+      - description: GCC camera HF AXI clock
+      - description: GCC camera SF AXI clock
+      - description: CPAS AHB clock
+      - description: camera core AHB clock
+      - description: CPAS fast AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: iface
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: cpas_ahb
+      - const: core_ahb
+      - const: cpas_fast_ahb
+      - const: camnoc_axi
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: MMCX power domain, for the camera NoC clock rate
+      - description: MXC power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: mmcx
+      - const: mxc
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
+
+  interconnect-names:
+    items:
+      - const: cfg
+      - const: hf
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
+    #include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+    #include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac1a000 {
+        compatible = "qcom,sa8775p-cam-icc";
+        reg = <0x0ac1a000 0x9400>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+                 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CORE_AHB_CLK>,
+                 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "iface",
+                      "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "cpas_ahb",
+                      "core_ahb",
+                      "cpas_fast_ahb",
+                      "camnoc_axi";
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SA8775P_MMCX>,
+                        <&rpmhpd SA8775P_MXC>;
+        power-domain-names = "top", "mmcx", "mxc";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+                         &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+        interconnect-names = "cfg", "hf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h b/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
new file mode 100644
index 000000000000..4c84a4e14d92
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SA8775P camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAM_ICC_H
+
+#define MASTER_CAMNOC_IFE_RT_WR0	0
+#define MASTER_CAMNOC_IFE_RT_WR1	1
+#define MASTER_CAMNOC_AHB		2
+#define SLAVE_CAMNOC_HF			3
+#define SLAVE_CAMNOC_AHB		4
+
+#endif
-- 
2.34.1

