Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430135;
	b=Ib5aEDCczhQc6S3l5nagIjzwHb0EBiNJqJvCHwnNzOtLimMAHQwmnWjgT6t8pUd2BVWx
	 6x+PGr4KsQQ5l1QKr1wGFKSBIegHTfZfN8UBdkfozX3PkDYUfOBiDWRJqEASyg4BLP5vZ
	 /2e71qKGIy8hWR6B7V7slfA1eDX49lxFVdJaeR+c0hY+EDLPe0d6u7jVDRVk2Lct1t82X
	 TYZyk0bscV1iCJdM/CAcLt9xwK3c8bZCsBubvaukwOo0plPgCo21wuofGQaATvNpmB6wu
	 IRtq6tyoNM7LzOCXFeutfxvEzqrtnsLtGZXQ8eKA7QQKJ+Md+P7Epkj8NLcatwaqtbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430135;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
	b=KJFw4Phsg7amvhz729eDGY95pdnSQEPPVO/JdOt7fFeo0/F/jRwZBfV+q2X9sE56pi3J
	 UKg8NZ8eRGgDER7D3yVUAW4/ooNbqqU/0XiD9fbvHWuP3+9JaUGZC58KyE22S6vMDtx4Y
	 9R2dd9nSPxOgFO+cgdEcb6OmnTFAq5kWbou6bQT7Bz3yEmB+uqQAgHrejNarXukTrr/mh
	 9gvOX5z1CZWewFt+onrOrweaiWLESFYNzlwzWwF4rHhwrtqBCoaVYC5yFAJwH+3uO6d90
	 ws/ymhVliXCQ3VYS6UinnNKuqYN0i/D/zRRRqArxMOQA4KUorhvlC5RdEofnWEoyIMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nnFl6E9u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WU0isupp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C93606A32C
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 00:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C93606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nnFl6E9u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WU0isupp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LcIKF2337912
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 00:22:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=h4AC99SLdPi
	DQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=; b=nnFl6E9uUwXytbK0cmLZcRApxxB
	USfOYOcPRoyHxgh7zEtEAHlnqCMA+YZ2gPJfUAC80mAnN3XJ1QEM2UgDvcygsm9s
	K9D6/Xvzaf65oLg61CzSRwFrLdTPsGhZHoZZbigaVuWJ08DitP42AXnrNs0Q+qKf
	iRfjPbDVA+BrGUXXAk+KwksZmocfDtQfXNRPJrvStrvjCVVk9huznELJsyQUMtAe
	dSuVNOY1GO+vExwgdz96SMQ5qBba+SeTK3zDQ7PKMXOAYDKbGgJjvSI0oEHj6/Dm
	IhfKsc/SVwFf4FSq8DlkV+niYaG8Zu0IlQ2GF9ldNJoSSUTQ43htIDWqhag==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3twgpr7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 00:22:14 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so1471471eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 16:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796430134; x=1797034934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
        b=WU0isuppVGrGoEKSNc+dm2CXWUjBATKx6TkKIBCs9Xwb/G/eGhlcwLlBUDW732mZWi
         Pk4MwhFLRqUntpb02W+mbMxPZkGY1VDxGuRbRj/WwMEIwOp6qfLN8NzDYMEAdNH28wip
         hAUYpcTZ1hY8+UDe4tsyVCCt0Pk2VrtXF0epJ30osyTyCrS/9Zie1UVs36sig1E5sliu
         4PLgNkvuLZBiyIDctM052LnV0n/eB1pa6diLfmD6u/q5L+OLYBHFUzU5DoPO/HWEb2k/
         FS8rs+cQ+nM62cUacQPEIj796sdC5iyxL1EpQV/Bi2Kfj5UbWy0JjkUYlQ4q6FoNje1H
         NZrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796430134; x=1797034934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
        b=0KVdQM61bhSeuyB89qXfZMRXXnwkUdMSnBdczm0mJ2Io2XetPqcIAE6nzE3pMZiJ5n
         aSR8aXwA9RYtQn4RXtA9WsVwX6YP0oYp7D/LXfnPcYmAzuxB+rbtg4QP6qjXQUZLmvLd
         AeMgoiO39iaChB4d1SR+KCJ3YjaeRKjhdiiZjw0gZSokW5zWed8auFPaova0snQ9pMBf
         4uzoTZ0YiYg1JQHFr6mz4Bv9uT27RZtBp/dTWHVaOtVjvkDrjZAkgGgvHA0nunqj6OUf
         LOu9Xe1vg45317E7cBb0dpUCPCxenz3018I7J32xNhH3MFNeiYH/kqlwffUkWDhy27Xh
         09SQ==
X-Gm-Message-State: AB4q+uEQFUXH+/W235uGsA0xM7DnVOn8TbOsUwZfg5oaIYnxOwIMYib8
	vXHASMKrl63bc7p61GlRqu5TKTjFURw46fEeIT2+prfYSRxi5w2W932TAbfuifNfw9+gmkchpax
	uI+lSyf3r0hz73Vt6F4sZ7UOnkOakpbFBDvkn469S/algbLiAL3hpMm+kfN6lunRn0x+n
X-Gm-Gg: AZFdTZfoG3PpCLqmxkEI0JDxxTVnNqNLQl4R/GlDL6GC0KKafjZTnYExKRx94k1942g
	cxZPmjS7sqg89IofqkYfmfZFqBElvqpn7YWt0YHf8+1v/XDJ4eVznMRKwB3a4DCzollGtFy6gU0
	OitmBXuRVJ7bdO9GKpmP9rXmE//SbeI8ow0sXHUO2VhMIDVJoQ9CIfus+BaZ/FbW4sSeQ2ShE1w
	VqCOTbD7ZUiZuFye0cshp2HRZ2521Opq34Bb7KfTml6BfxEoeal4cPtXv2/vlUcLv0WVf9OA98s
	CXizrc7XjFuBMWd87Hfl7FX1+M2FoYq6McMJe0NhjV9H6tFDuiGCDX+U/fD6+6GTL5fEq9K2fgK
	8oM5jxFmfYYhG/Jgi0aRlJjBVboAyL0jsI3gNWr3KuO1v2UBxBzzWU5QnLbPdZLMUPLwCD32cNZ
	VO
X-Received: by 2002:a05:693c:65d5:b0:387:44b0:947c with SMTP id 5a478bee46e88-387521d138amr3587338eec.42.1796430133625;
        Fri, 04 Dec 2026 16:22:13 -0800 (PST)
X-Received: by 2002:a05:693c:65d5:b0:387:44b0:947c with SMTP id 5a478bee46e88-387521d138amr3587309eec.42.1796430133002;
        Fri, 04 Dec 2026 16:22:13 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm16370025eec.10.2026.12.04.16.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:22:12 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v2 v2 1/2] dt-bindings: mmc: sdhci-msm: Document Nord SDCC
Date: Sat,  5 Dec 2026 05:51:49 +0530
Message-Id: <20261205002150.2655647-2-anjana.hari@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
References: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=R+yWitRX c=1 sm=1 tr=0 ts=6b135936 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=o3jdfBYt8dMtDUvNEAUA:9 a=PxkB5W3o20Ba91AHUih5:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: PUlwSLyaTHzzj1FfrwJHPc6AhYzBdVPq
X-Proofpoint-GUID: PUlwSLyaTHzzj1FfrwJHPc6AhYzBdVPq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX2B96hpTL0AEX
 SPSiUxYkznyrrfqTUy4tsSajPoRvMuho+nzo4ujLTBSaiNA+oh/CUhIdBAjiF3oPRZZHcPSW6LO
 JP1AQlPdL7TXdywJfkVbyaM5jme52i64kJii0AwJ/oCARUAxhrKqpYiftWtRee0U+v/5QG3rbPc
 Ol7yCbBg8XIHqm/y0gqxDdKqfr7WXnIKheDpS6IGr8m/fo+mHHFsI3Y5ECtV96L3qW2cLH/M7BO
 1UnLMYnsbAuXyiMVKFGfBbQTmfaW0gVI5jCD2h8NMW/h8ffusOG82K2ju8CuBbpLesgxYNEjiBz
 /URoe223ZKMRCf22muQKpvObBXa0HYOEotVJvB67LRVTJWmkcoJnAndvmsyJS5k0IYoPEjfc+tv
 tBWb4JKzGcS4Bi7rC7F0UCSfJy5CkY9qwGCw7C2cegQTf6P6TA7/9FkBTGQQqxARFKhT47FhJTP
 cICeJfFCyYyexzUwwPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfXyoO1MeBTjOmg
 4Tqk7snz6LGzMYaSCJvfc7/f68faAAb0NwnvVr9iUOPYTro2IlgKVuYRj59VUSCV1Wk16lDD/AD
 olEbovnUtmjTEtGfYz/7C7TD7VEGcx4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 spamscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050001

Add Device Tree binding for the Nord SDHCI variant of the Qualcomm
sdhci-msm controller, where platform resources are managed by firmware
through the SCMI power protocol rather than being directly accessible
to Linux.

Unlike existing sdhci-msm variants, this binding does not require
clock, interconnect, reset, or regulator properties. Instead, platform
resource control is abstracted behind two logical power domains:

  - "power": controls the SDCC rail power state.

  - "perf": exposes the supported clock frequencies as OPPs populated
    dynamically by the SCMI perf domain driver at probe time via the
    SCMI performance protocol.

Both domains must be listed under power-domains with their names
declared in power-domain-names.

Signed-off-by: Anjana Hari <anjana.hari@oss.qualcomm.com>
---
 .../bindings/mmc/qcom,nord-sdhci.yaml         | 89 +++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

diff --git a/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
new file mode 100644
index 000000000000..883a607accb6
--- /dev/null
+++ b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
@@ -0,0 +1,89 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mmc/qcom,nord-sdhci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Nord SDHCI Controller
+
+maintainers:
+  - Anjana Hari <anjana.hari@oss.qualcomm.com>
+
+description:
+  SDHCI (SD Host Controller Interface) present on Qualcomm Nord SoC.
+  Clock and power resources are managed by firmware through an SCMI
+  server, so no clock entries are required in the device tree node.
+  This interface does not support command queuing (CQE/CQHCI).
+
+properties:
+  compatible:
+    const: qcom,nord-sdhci
+
+  reg:
+    maxItems: 1
+
+  reg-names:
+    items:
+      - const: hc
+
+  interrupts:
+    maxItems: 2
+
+  interrupt-names:
+    items:
+      - const: hc_irq
+      - const: pwr_irq
+
+  iommus:
+    maxItems: 1
+
+  dma-coherent: true
+
+  power-domains:
+    maxItems: 2
+
+  power-domain-names:
+    items:
+      - const: power
+      - const: perf
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+  - iommus
+  - dma-coherent
+  - power-domains
+  - power-domain-names
+
+allOf:
+  - $ref: sdhci-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    mmc@b84000 {
+        compatible = "qcom,nord-sdhci";
+        reg = <0x000b84000 0x1000>;
+        reg-names = "hc";
+
+        interrupts = <GIC_SPI 261 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 227 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "hc_irq", "pwr_irq";
+
+        bus-width = <4>;
+        no-sd;
+        no-mmc;
+        non-removable;
+
+        iommus = <&apps_smmu 0x1580 0x0>;
+        dma-coherent;
+
+        power-domains = <&scmi34_pd 0>, <&scmi34_dvfs 0>;
+        power-domain-names = "power", "perf";
+    };
-- 
2.34.1

