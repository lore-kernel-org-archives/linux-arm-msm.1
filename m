Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438231;
	b=A8nd0yvsM0FzT4/tqLTOJW4AYN8swbFeJBDIXLSd8gXUcBbpgBkUOz0wtKNvDUiEfZLl
	 6zgN70Rv757AzpLjqH6NOlAdObfsF4iydCwl5psoz/TmOgYuO/mtKzAxWQOScg97+yU7Z
	 LRPAFHvqwixQvrZ5/h9uyEbIvrqEFj84nV7MhlSQjXjgafThobuqEf+LqDfDHqX81vsJa
	 2nXM2nhqWamsfzDLsk4w/cPF+eDeo2z829qv1wyXpvGbHqXztIiOgsaZDPlVmInxLXIxl
	 vztT46erpTD2b8Er5lFiYzvz1fmmlnTrIy/NyFgvrxySOCJQtw7G1kAIZaBMBQ2mLGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438231;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IdPSWf3F7bwHI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=;
	b=CK/XCpfHpEohNpauGu/K5ovfwrJyzf6xc+TGU90Ch9wV3hi2JYV5/UTd8yhj2jyy8+fZ
	 mnqYVugpxDvv3rImzyHmgzv8CtLsJL6d5aRaV/XJ3yymyr/4tYvMsbJpFhq0WI4pfn/Cz
	 a+0kGPX/9uuEl0LECmr0xcRLfF7vT+TlK3JCqGgkxnKLAYEDNS1xb79SZbThDsQaEIZvy
	 nMYb+2iRLEHibmQyxLNq9ORztNP+7HTYTr4ywspWcucwr3drU62+f7eUHzoita1+qLt46
	 NRccI0cb+TknsMgU5QB9PwwQIoxkjyb3MIq+Gy4PWKqIesmiuTFRoA/KL84vidWw5Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kezeKJEg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UKbDvbyS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81F0606A333
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 02:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A81F0606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kezeKJEg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UKbDvbyS
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B52CX411270805
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 02:37:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IdPSWf3F7bw
	HI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=; b=kezeKJEgkHALva5h+hODiOiiPSn
	8NZLQkou6/MxMSVQulv+PS/xGc5q3SlJQG2NtBz5IWXoipvoRh0vezrFXLvNIPi7
	B/Z55kPxqFhSeIf++D758f7nvO3yvBCqx2KL/DUv3bVwBiiHFqJeRiPdxRMKO7Hs
	dCWq0SZSLoBnxOjeM0PBz7nGcWw6WjpFgQJlNxogg9yFO0jlln3xKVig+UidVnCs
	7FfOSjREiLhMWAPzqxEmmBkvbjQh8bHIdgkZX8EUlQXDtihZT+sV/tlKfrvEWjpX
	kNh7rzbZ6/Lw20e1sXqTsePXXAxRWmaXsKWOMW3cFFHJs9GZKCdVE93ZF+w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc9m6g1t5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 02:37:09 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so3528651eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 18:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796438229; x=1797043029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IdPSWf3F7bwHI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=;
        b=UKbDvbySD9lSWc2wDjve8+ewZ1bW1Hz+GuFTQgmkc7Iwa4TBQyamvieQ9IoemW/Det
         EoGiQHjZ2+UxhjNnm4LFpl7RfBt4Mt0yB17YA9d2QPKGu1P2XwLxz7G87NzjYgqlsADz
         ifQzzlQ+/SWX+OpFkfvGQEKE/UdvZjoS75oe88Sg/Qarg3Pu8p7kGIYLuUWA3hhJUAGn
         qAZ17R+SeXMjqyDoVBCOg5GTCG36YX4Y0m7VZdj3NburSeVH0Vi+xiD43wQ4PH3YT0U5
         1H6ttP7Hmu6qBDYS0rzSCfwyz14ir/OuK+IZxwI3ZOPJ8VMGyMzJx+060ha3+uVLL+Zb
         tQrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438229; x=1797043029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IdPSWf3F7bwHI0uoyOlzSrz0/cqxF9qUVEUSwrred1Y=;
        b=LWJ4h8vHrVHKtpaBhAV+FMrUSJ4bk1xoIsXB1BHz27vPN2u8Rl/E88fTPz1j8qwTAU
         fl8faOQiQHMD/G9iYxTP+Y18n9FqRAP1L1YeOXx2mjRHt6AEnxAvED0rljnzxv7BoeIJ
         H55qqCqfO3BtX/ewHwjwvuQigXliZmPLsrVXYEhl7xMmdoXp1cgJ/HlM7XA6f3Kqz3oE
         P3u5+nHWkFAmUEVMiv7w0rSQsEPfdHcfs3oDCZm9FO3otTXncxGhItdUtP9r0SeJxYjw
         KdwPRuC6c4uOFW8HsPoYITTv9kTLQKYn51Sz5Z96Idty5eOz54gwwKu8L+84gcC3pJ7j
         fT0g==
X-Gm-Message-State: APuU4Z/hSYKWv+0X/jgrve+wEPP6/sKG49Aqm3olMwZnxe/8B8uklsqn
	ZtkkbMYuNnfYg4S3+9CBMHpSC7Kw+T97y7VeUO9yOg1P7uSZ9H2fn1BuiWGEczgc2AgKEszgvxF
	d1GuyzXNMeR7JH5A1HO7asuhuflZHqz2K9P3Dgsd27TfZlWRpAEQmflqizZVkBD6r44K5
X-Gm-Gg: AZFdTZdzjkoFwNw9Cl1Khe/YCkcjIRbI8+OIT1sAbtZt7qEdtv2tqtRowQ5rRjUPdcf
	CjW1DexBdzXQWbew+wCJvbn4oF8z2WtaDlmMMk7fks/UPWtYCXLmd5dR+3QSdCUSYbD5f3lozfN
	8+UJrgZQtLFHvqtZQKPd1MEFSK8QJPySe36RFGKDOb+8zmw873bD48lxS4YBYStx2I2C8KrLJue
	azxA5nxCxv+9LmqTmJ0j0votvviiV631135Qq0qZEi94JR5q2B3ZxFcF7gsjQeDGprcSF60+M54
	rIcXRiBl5gejeuQBV3PLOcCUljEowVQTaaOzvkVw8bn9q+wd4WTaea5WCtVLXecGMpj+IWMHWj7
	r6SuaavcT7t1nMhtY/fNygIEeAi2NJNJ/ybjAcnga5c1Aq4l4FQVmFc8iAX/Sl1glCDhbZ1s0uA
	uF
X-Received: by 2002:a05:693c:39c1:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-387521be87dmr3735927eec.27.1796438228412;
        Fri, 04 Dec 2026 18:37:08 -0800 (PST)
X-Received: by 2002:a05:693c:39c1:b0:36e:aa5c:7851 with SMTP id 5a478bee46e88-387521be87dmr3735896eec.27.1796438227779;
        Fri, 04 Dec 2026 18:37:07 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm17733792eec.7.2026.12.04.18.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:37:07 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v3 1/2] dt-bindings: mmc: sdhci-msm: Document Nord SDCC
Date: Sat,  5 Dec 2026 08:06:47 +0530
Message-Id: <20261205023648.2984145-2-anjana.hari@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
References: <20261205023648.2984145-1-anjana.hari@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfXy3AMWGryWpz5
 CqBji26h7uv28UlqnmtOzQfwd7W9aTEg/pNfH8oIpxn3vVRv2aj5Tc99zYfDY2TKIBVC/Dn8HYK
 ybSU+upag6SQXRAGVKNs5a6WHHlJ4Cw=
X-Authority-Analysis: v=2.4 cv=baT+w+PB c=1 sm=1 tr=0 ts=6b1378d5 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=o3jdfBYt8dMtDUvNEAUA:9 a=PxkB5W3o20Ba91AHUih5:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: iR5oGZ1KAr9eAr9paFiWof0FqxV_HoQ0
X-Proofpoint-ORIG-GUID: iR5oGZ1KAr9eAr9paFiWof0FqxV_HoQ0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAxMCBTYWx0ZWRfX51y6dOjVGWhF
 TWpp6Ahw/kUyDNq7/ISiuKx/PHJEbdaMHwmE4Sf/ogZ/q+Ocy2NYslRnhsm2XTVvEOQLl/uD1vB
 8854T1izMo7WljwqHoo/XD6v5WmwOJbBKpI/vwNiTsvggV/5YL4g3xcDIHC04HRLOZbJfP8Pewl
 6oZfke8l1T9WXvcTSmE9V3SNCA8H8+PN51t4nwLkCJW2VBdA321NLAygheyEyitYyhg0Bk4sj+P
 4sQCQh7hzSzjiOgsFlFFqHn1HL97Vu1m2iZgN25/zbD6/fDPRrsOXOthfPxYatk8FGjnVMR2X3O
 WORn9BWA8ZD6M1uOlCabWzwl51BiibulxnFyp9S2UZkQ7KYd4Q3fg3M07c2kBiDRW3MJ8Y5ygmC
 gduAGCxRYLEsrcxiaj+yr5K0L/c0fKtyrTOUsamzYGQ91bcXkP0VPokbUF5qYEqGUqrlavbQs8o
 UQyXR4FLhOtw1LXTbSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 impostorscore=0 phishscore=0 suspectscore=0
 spamscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050010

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
 .../bindings/mmc/qcom,nord-sdhci.yaml         | 88 +++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

diff --git a/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
new file mode 100644
index 000000000000..59f794ac47ec
--- /dev/null
+++ b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
@@ -0,0 +1,88 @@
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
+        reg = <0x00b84000 0x1000>;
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

