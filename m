Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216087;
	b=YEC9BXDnPtSpazdRM0E72BFtosW0WGZAnuA14Qnk/T9jOCu5WAnY+a4+z+mrvm9Cy7/5
	 7kFcV24xHJNclYzwcIkTDIOVbHRvb2kVKQVnBPKYYLfACvEnXOBveyJWXwVZtPUoeZ0N1
	 H/v5iRUoOmV2llnPaY0cKP+7w5FyFZikz/lgpRvz+tO25LuJT7k1y6F57sYt4Kpctj8Hw
	 jZ28A3a3xYhRJP7WKMMxRwXirrADAgVksF+ErEQOy0/2z/nVG3g2yehJIgHieZ9vBlfrV
	 pf9VW/ZS1QiW0evqwrhfsvEtnG+efQjlwTHvN1sCDFGsfoVv8HXRqPRpiDNh9ENScZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=;
	b=nP7HOZHULBGuUXQaoF24fWivvH+XVpFRs3Fxz2oNvv4vJ3AEJ/mtSkbpzRawKHnbZdnB
	 JWoORCBKXPu/KALXE7QTK/8Ucc5xeidpZAeSc6xSo9vCevUstp1tsoDE5M6NI0MfLpzpb
	 EMM1+safjOybrfa2x1Mf949gc/c2/yNgz/CHj18aryNd8cGnANAONheoQI+LDuLkzUn5G
	 aGknliuoDxgG3CzK4CFPrh3AgdR96hnX45kjpLHDfTfBy7mHtyrX8FGbt6rRJmvkpNvzN
	 pYRkk6Isu8AiHmmleBXjreVKonF7x9wosN+Apfjy1hbRWNBxWSP7BYKaw/wZsuI01GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVwrN5A8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm0Fc1eb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD1F606A322
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDD1F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVwrN5A8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xm0Fc1eb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1Eap528014
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=; b=cVwrN5A8KBdWfyY5
	9s+ZWytDdj66rs9ZAPNuUDACo6UekhPewmgZ23TDWcCCnJw5D5Qpg6t9y+zxNzUe
	JNIcBH9tovklQ6r7plrbcz0pmCq0NwtvksLS6IP5wNEBRomkbMVmRph/2LPT2uTj
	4Z05MX+ELlaLvSHYzq0O94XyR/qr8aJgZizXadADFX6XcntZdum/yaMiMGoLJ6Jp
	d3/KsG4dmT+VHf8d03DpMEKmGXQZylWHo8YberkP6A35vySMhfDzIErYCw17/Qlb
	VbwOi7OsgS1X6iaUwN7aNA78RS00HUpEZM2Ozfr6URSqVnrhDQSg7+640SSowyZS
	STsDXw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wbj1f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:28:05 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a9cf1534eso3524355eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 08:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216085; x=1798820885; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=;
        b=Xm0Fc1ebTCURD1+oLdor6j3o72dJmy1nQrXa/taDVEFrNc6yWY1Ps8c27OUJUygqpl
         qGPduuNKOyTW4z2TlkxfCrgzz9GZ6WOh3b2CN6E62mfiNfjNnjj7hrMXul9Ot1u2iWax
         7apaSWbCbm1y7stjltU3v21sZWyCSvHsPrPg9NZX3lys0y1938TWM2as+xqDjXA9VpAx
         6p1WLAiatxfqAoYexw+lPl3SLYNH8PcBpsALbUfQTk7ppkTWOigOINndncvrlGFj+GMj
         F174U8geKUP6baCombJEjChBYVIn4mU+XlbkF0K91UJPE1yw4mgs4Ss5wqSOtUb6cuOd
         TJWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216085; x=1798820885;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NGRMC8W7HxFoNtwZtpY8K7SN3k+OsukLBiNbm7r65FA=;
        b=krpzWFvNA03TnQw9PbtsVkEc3R2/QACKh8qwvFie+iL6arLkyxaKfgFaKipNUtYqcb
         /GDYDxWC+TZndjY07rd/8WuiONd8rjJlg6MVooqPSSmiXvaP2RefMySHQdjp0FB4qhgj
         /CYqXPaCvbbxmlF5nKNgK/Qpzz0I8Ua4CBJpbSu/m91Rl+Zta1JiXpK6LOTbyGHmeyss
         3FSde9jYsRiYjnyU7TjrE8FLwwbo4UEtrgczr0yKKsuHJcp20k2J11WluKgO+h/M6Ls2
         ZjhMomGjdUZSMkGLEPIG4Zvjm+XWkiTq/ZCMVcCjK1ylHaETFzgHWRud4nCNvGPZp83G
         SJ4Q==
X-Forwarded-Encrypted: i=1; AL+hErFj02anbqIcKFPAoodFKcjPvugt4vImsS/52/Ex56KFoN1CCFpTDJC0G+WA4X2hENEhT2DP7dQJsUDlKeCJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGbTe+q9FQjvui2c3E3d6j7+1frKes7FHHjcbnhmz2IuLcRe846
	ltBmTpchn8EccAX40+4Si+kbTuUttchFrDvMCN9xNFMJ8jD0Ry6QyDTn6w1oe4JUaeyPPsoVdYY
	dxyOSndCjfSfYD+eOlquMLbuwTfC1n19irG0wB1N9X/Dv0Aj3RLdtI/Yekbz9EQqXrM+E
X-Gm-Gg: AZFdTZdiwfbLe7KPek8z/3z5oW4UkQ7tEpbWpJ62fHCoEh9Cmt2dv1z9gkLcbG/K9k0
	0Go/tTZbAnzqdGYOwShip6XzUv6F917pHnOBwZQgvlYwBuvdtR3mtlQ/a5e1BSkl7I4FHOwLrVn
	1KgCyH7IhjSorEKKmo3m5vBcrfRGBWj4b3nNXluFtNSPHcMn2Ptm00vSVep7dI727n0s00rRrQx
	O8+RPn9pdGtXyiA6x2RDtmiC5dcK0fU77OT4X244h0JjOh2k2h12EcgS3VTDt2cbLKzuHO08Hbr
	54aR8vvBv4fEdQvcBjdTWo9JW20+2GKiH1z4yMwRIaWHArLT1+lqxM0OWILuRREkMxkMYWL5+Ga
	ZU4rCjyIpRPpPh4z27hAAZu/zVCTCHIxuLmFdDyVLD2AzZQikU1JylC3RFAZCpJLsr0zNor7S6y
	S6Hg4ZPqDik2f8uFU=
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1c9aff44dfdmr11150642c88.0.1798216084482;
        Fri, 25 Dec 2026 08:28:04 -0800 (PST)
X-Received: by 2002:a05:701b:4512:10b0:1b5:c305:2f72 with SMTP id a92af1059eb24-1c9aff44dfdmr11150618c88.0.1798216083981;
        Fri, 25 Dec 2026 08:28:03 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:03 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:37 +0530
Subject: [PATCH v2 01/11] dt-bindings: soc: qcom: Add CESTA Resource
 Manager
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-1-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: nGsnILUvIlbLJNp-WuBVGvpvfNa79dKa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX/+nSaOisS9YL
 4ysztFYBl6pDN43rc0239b7+5Y6uXTVSIO+wfb6kLXNHGXkyJTBeE0xB4bcwuDcK1S0HI5GZ17Y
 QT/YPbhoNMNrAg7dkpI9PHBtY0Xx6wU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX8TelkSDk4HRV
 RASVuHXzKfsNFR0ZjM4UXrUh1Be5NBfhDEgPrqG6GXCbZRtFPTHGuVf3NiAwjkOPa6/WJz488gj
 qBoXpPCyuSHCX6zn2qHIlgM946EQFFY5/RxoXoxpGMlSuQQ+Tv2m7wzt15RCgBzGznqVrhhBTKM
 0C7d5E9J5JFoaCjTezsyetId87jZ6mdYtmN9vF+K9tSuUhIP2LSkyaCm6KGDKzKUbB3LD6UOSfS
 JmqiJog3E4kkUgzlLXkvyDNQcMpxk2fD8J/yNkSumIf3ceEpmZSAt3k+yEN//LPVX3xe6ZLtqWQ
 R3l4zf+zx8sY9I5h8uovkfLR5iwSCv2MB+MeoXb2Rab4Qxz+QJnlYK1jWjRq4hjtlyVgCh1CTj/
 c6m8JVjxLCEQBAeP0cuXDTS4YTc6hTDssXKQIgS6xlanVRcnE/k0c5xOY4MCs7Td0oIPVXhUJPD
 GEh3LsyytvkpuV+eTfA==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2e9995 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=OQe1dZl0u8M_dvOpcAwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: nGsnILUvIlbLJNp-WuBVGvpvfNa79dKa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

From: Maulik Shah <maulik.shah@oss.qualcomm.com>

Add support for the Qualcomm CESTA (Client State Aggregation) Resource
Manager, which accepts clock performance-level and interconnect bandwidth
requests for the display subsystem. Separate active, sleep and wake votes
allow hardware to apply resource settings as the subsystem changes power
state.

Describe the voter, CRMC lookup table and configuration register regions
in address order, along with six software voter completion interrupts.
Name the interrupts by hardware voter ID so the driver can look up
interrupts for its selected voters. Require a target-specific compatible
followed by qcom,crm.

Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,crm.yaml     | 97 ++++++++++++++++++++++
 1 file changed, 97 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..cb4724a6f0c301031998d5859ca38d4149c239a0
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,crm.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,crm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm CESTA Resource Manager
+
+maintainers:
+  - Maulik Shah <maulik.shah@oss.qualcomm.com>
+
+description: |
+  The display CESTA (Client State Aggregation) Resource Manager (CRM) accepts
+  clock performance-level and interconnect bandwidth requests for the display
+  subsystem. CESTA aggregates these requests and adjusts the
+  clocks, interconnect bandwidth and associated voltage requirements.
+
+  Software submits requests through memory-mapped Direct Resource Voters
+  (DRVs). Each voter stores separate requests for the active, sleep and wake
+  states, allowing hardware to apply the appropriate resource settings as
+  the subsystem changes power state. Each voter has a completion interrupt.
+
+  The CRM Clock (CRMC) register region contains lookup tables populated by
+  firmware. Each entry describes the root clock generator configuration,
+  PLL settings and voltage votes for a performance level in a Virtual Clock
+  Domain (VCD).
+
+properties:
+  compatible:
+    items:
+      - enum:
+          - qcom,sm8750-disp-crm
+      - const: qcom,crm
+
+  reg:
+    items:
+      - description: Resource vote and interrupt registers
+      - description: CRMC clock frequency and voltage lookup tables
+      - description: Hardware version, configuration and enable registers
+
+  reg-names:
+    items:
+      - const: drv
+      - const: crmc
+      - const: cfg
+
+  interrupts:
+    items:
+      - description: Completion interrupt for software voter 0
+      - description: Completion interrupt for software voter 1
+      - description: Completion interrupt for software voter 2
+      - description: Completion interrupt for software voter 3
+      - description: Completion interrupt for software voter 4
+      - description: Completion interrupt for software voter 5
+
+  interrupt-names:
+    items:
+      - const: drv-0
+      - const: drv-1
+      - const: drv-2
+      - const: drv-3
+      - const: drv-4
+      - const: drv-5
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    resource-manager@af21000 {
+        compatible = "qcom,sm8750-disp-crm", "qcom,crm";
+        reg = <0x0af21000 0x6000>,
+              <0x0af27800 0x2000>,
+              <0x0af29f00 0x100>;
+        reg-names = "drv", "crmc", "cfg";
+        interrupts = <GIC_SPI 703 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 708 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 714 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 68 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 96 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 249 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "drv-0", "drv-1", "drv-2", "drv-3", "drv-4", "drv-5";
+        power-domains = <&rpmhpd RPMHPD_MMCX>;
+    };
+...

-- 
2.56.1

