Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985050;
	b=nLUQdwk+RMXWl0xM+Ay3A5gTSufxx5k7249tos1zMjtyMSMEHjUL6VoUySYDAWVzUNni
	 2iC/F3XeLP4tvoYPu2sxw76T6i2Mqpo1ks6MrjJsOv8n9Y9UJKh0UBr+uqPjv/mK5yOTK
	 HjloZdmOKxkOcNLpfdLwLm3Tgtp8qOJ+Zbi/uqc40CZAHSwJY2YVRjKlFXr1s5rMEbXHN
	 7sOGHqSwvjfhxS+3dDRXqUh9t+QfP6fpNcZNY2er6EU589XuzCY/KAqQSSl1q2UNEOooj
	 XeEhaTA4+azE0Ozn9wgNt2TGyRt3bjm74J89s3MKsRa5tuziAqBqv/fL/x7LrKFLMwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=;
	b=OFV2K1QZECFFwKx1s3j5Falj9mbbqdL5S/6Kl5NlomLDBb7Dj+V5fD7rFrmR9PK3bSMp
	 vPPQ/n1V0HmrbmZBKNzpzGRAshLJ4mZ99rkJd9jYWCC4+PPJ7pmYcVU6ccD2j/yFxk8Ts
	 y0OOGqYaivHii4hhETyN1r6AT2ooec+FuKVU/idOXIKkR9BFDa/gN2M+WMl3MGJZD4W9M
	 tqNziHtJii/XPHiSDb0O0+ZUHFhI4+P/zQ9EF71+vDxU8jWzH/7Xo5+J/VG2LIn0DcMXk
	 6nre4VZBCh6H8VNAX7AriwO9y7zBjeYhg8kfx5N7uILU65MgpGfhOlEBiEZKcy3fxfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKpGXPbT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJNyZlcJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2B5606A33C
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2B5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKpGXPbT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJNyZlcJ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaJrt666124
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=; b=FKpGXPbTp/YUhecZ
	ieOiY5ZTrpzIr8EzvYRimHWzPlNCBi+qSWOjegpWvElyG2hElFRFFn9IL8XfOp+O
	IJ6PiDoDWouiGv3Msy06+dBZbDSuAXlhJRo9/qzNU9lrQrkYnzRft2Cc6O417pp/
	1tjmG8WwfX0uzeO0ioTFe7nQMX7sQIqAsc3huNcKPlmD3OdCE2DAyjwJ2AwlF/iq
	74cbey1K7AzJOW6O4z/qm3e1rIaoEWUJIeTTGW2nw8pPZTXO8XyEu08sRRp2CNvo
	4jnoiALrWJ50dbghnz/0/H1fNzi1GX2GZ3GNQyHgp9E6VldiTAlLHN8kpTtU38es
	36B6Rw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2ra0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:28 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso269898785a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985048; x=1798589848; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=;
        b=FJNyZlcJvCRvZgmL2PlDzGpQ2/THcXd/NTdzGMb0tlr0toUvDpFTM1FbE78ytHngsd
         Lwb8Hw7DN6o546mfjK5TIvFTNEItB9oEoxFrvdOVMT71j6BEB9+UuALa76G1BQhhU9Sj
         bdB80y/vCLxtwc3PPCuJPOuxSiCJf86WlLKExaSQSJ6i5bgf0tpcBy6qK3RpOKFEDrSP
         oMworVnM7EFXzIfYfYRAlO3N/70GeOE9qxQIlGajb9BxNqBYhcJIkJcjs4fO0QtRCwf2
         XZ1GRiKYaQE5U6DmFelK5b5fqLgg50sTZE3DF7TW8/rJGbcXot5G2O3u+SdMCerPjcIb
         RzpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985048; x=1798589848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=so3uczXm4RJGfQdD6uPSM3CkII/rSMcTEl9A+IlBMpc=;
        b=EWzYNopqbF75k2kKLsMepCk7CBK6UYCxlOgP4nUuFxIMvKYp6nA7ayKNqc7yzUjgvw
         p6kT8117hPAk4dMoGhm8DEZOqxzUh2qVICf2y3s/OfTzCqgrHWK2hRnWbeZBqnR1bYg7
         /b75FU3Zid+TJPWOm681QvZPDU79GBF253N53lgzeyUp81LzQEOQ343sl5lp+WVuAsEo
         EGnCLnTHfNkbuTKat+rtArYC9XA235Te7ys16TzWdWogdF1ypWe00fk3R7SdJfMoFeNh
         2CQ3TraAR51oQdWySVodYthTkqxZyZNG2myRKV8qGfx+VhmwuuBCx5ayWkHIBFi9Hc+s
         12HQ==
X-Forwarded-Encrypted: i=1; AL+hErHCI7lIdJSvuyP3b8KtX+kvobWvDhakJc6diU7nGOKEcLlarURekss0x3nqrVnQbfATvG0L1pNuR8Fwpxak@vger.kernel.org
X-Gm-Message-State: AB4q+uHhSoqOOSW5eQCk4H8mVNYL/jPshnjFVc703FH1EXDuxiRYQM8o
	xuQUM9znQGDY9MNjAGJ7n25bJqyzwrVeZaZuqv6a2rrcKzrnP9bcqT3qJWmrf+5tM42FldQfF8m
	N/P/YR11LU6yGrQVmPHg+gGkh30SbCUHVqDgWICPhWdF9KzpqI2NmpoYOWXbTVSbdaFA+
X-Gm-Gg: AZFdTZdiqy3mQ4sFqwAgafCLNHdsGsLD7PWnthpwLz1fhxabUVrmgqFvi7muQlXQTO4
	r1O2Tgr7idpZ2U7xAAOGwmCWxhnkXjQe51m+npBu57jex+8grZMLzVnPF7YruVb1bjoxYgri3xE
	ghRja6PZd+dYIwOH2mxVOS7cW7WzFBXcB7LrFb8aiv8kzanjW3FdUNOPi1bqt1dLLKO0oMN4wDZ
	tTcgN76lCE98ttRavoViD2a1uGq82A6uSeMQpTZi+Rv/IgnnHeWknbp2XRq0rQn8AUcELZx57Zz
	wgAZBVJVguySxJnfxWhCSolBD+/Ie4rAtD6dFEbKgc1AqOarm9MNy2CqiO1QczCzmAPj8imzIxc
	ns0yWpSzSdfbP6Q95muYUF23LBEmW5YNgOgdobPS5LLP3maKKnH0JbXPKCGC236w7/LaDTGgGk2
	ZB4AZThN+l0n+Tx5MJZDznJKWL9XgU6281iIEymj5ys4sdw1hmLEQK1YcKRSQkv9cWIVezxArV
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr870371285a.33.1797985048293;
        Tue, 22 Dec 2026 16:17:28 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:94a:7620:2b7d with SMTP id af79cd13be357-955a29245d4mr870364985a.33.1797985047681;
        Tue, 22 Dec 2026 16:17:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:16:56 +0200
Subject: [PATCH v3 02/19] dt-bindings: iommu: arm,smmu: document the
 MSM8974 GPU SMMU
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-2-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2577;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=1q0nZRii/C9Q/yDl5qe3H8jMSDrYCd2Zca/AzcnNKWs=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a20F+3bJdVeRM3fk2w89dNWCOuHOfi6n1hTYV7W/Zru
 8wfuTM6GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjCRg5IcDPPlk5KZPhYsjZaK
 UNT3ntK6+rKYn+cCS4UbeiYn2p++M+LyX1F/qEI8QeevDMdkWeP1SYtebGh8aLHk/LsfKS/Vb59
 8eTb8nkV0Y5VlGcPj9jnHv6juT7xZbTlz+7qd9RtMeLj866dUn3J0efJP/FuE41NGtvduUw5/Yo
 rac+zvvVMu0fy8RkHiLjOafNSqT7Qn3XjzavuzRRWCa7ZyXxP3Z7mX6/ho4ufbnROOsltMlc6eV
 R68QMYuo11xnaJ0RK92ZuWZkETJ8uXmXMWizEK8lcKv1k7ZuXqiY/zFBClxI7sDXsWZM+57Rieb
 nfcq5GC10L4Wm2eq9m/dNB6JPQfnLNtv1akT+lVkH/smAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1318 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=-la5uaanGVsnxGgjJXMA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: MU0G_WPzFDf1W3uXFOY_Szv3d6y187iW
X-Proofpoint-ORIG-GUID: MU0G_WPzFDf1W3uXFOY_Szv3d6y187iW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxDvtLMujlEMU
 9pQGItMcFvBS05SAHSsMPUoMR/GosT++pObSjwfa4YKa1mhB7IMYHVOXp3mN2G+U5iGNyJjg7r6
 0qvNNb2NT8GE7d3ZEARecyDfrlj4EEs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXwu//9HX/w582
 pOX8h3njS8CwhsetzeF9v+0unxr/L7+APEN+Iij6F0VTn94jOwfAbnAEghyJlFeGDAkVFOgGzCu
 4B+3AM8jjvtwt58JNjNJIxFUXC3LJPuKAOEjKW9/idQxQ0jw7BQhZz9vaOgGGqs6ADGE4kVh2qn
 UYsR0B0J+anVTBzc3il4nN4rojdnHcU8yJxpS6RuOTZsr5CDq/ZlSJBt/XTrapPDCscN+A1dCFI
 JGPc+NkY9VzL1uv55cO01WnpzLp1Sh97BvG+KwWZlD3fNGSRW0wY765EpaBOSq7G1tbRav/DJo5
 ZNra0LqcSLtnXlv9+JSoXNDYEukJoyZKLC+ohdkgzfIcr8iplzcScpO3XbvuIzPzHp8m+okzJMt
 BZhScank4myJQ5hr2rGrL9xMq/FHDiLwjhMHs57JmMw7rBxc5lUGtUb2i/kyHes2XNg9FtO1xTG
 6MNgnKw2xM9Yvgg5pkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The MSM8974 GPU SMMU is an SMMU v1 implementation that, unlike the other
MSM8974 IOMMU instances, is not secured by TZ: the OS owns its global
register space, so it can be driven by the generic arm-smmu driver.

Add a compatible for it. The hardware raises context faults on context
interrupt index 1, so the context interrupt list has to cover that
index. List clock-names before clocks, as the other entries in this
file do.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml        | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index e486d369c760..3799e46d0fe7 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -169,6 +169,10 @@ properties:
       - items:
           - const: arm,mmu-500
           - const: arm,smmu-v2
+      - description: Qcom SoCs implementing "arm,smmu-v1"
+        items:
+          - const: qcom,msm8974-gpu-smmu
+          - const: arm,smmu-v1
       - items:
           - enum:
               - arm,mmu-400
@@ -394,6 +398,42 @@ allOf:
                 - description: bus clock required for downstream bus access
                 - description: bus clock required for the smmu ptw
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8974-gpu-smmu
+    then:
+      properties:
+        clock-names:
+          items:
+            - const: iface
+            - const: bus
+            - const: tbu
+
+        clocks:
+          items:
+            - description: Clock required for SMMU register group access
+            - description: Clock required for underlying bus access
+            - description: Clock required for Translation Buffer Unit access
+
+        '#global-interrupts':
+          const: 2
+
+        interrupts:
+          items:
+            - description: non-secure configuration access fault
+            - description: non-secure client access fault
+            - description: context interrupt index 0
+            - description:
+                context interrupt index 1, the one the hardware signals
+                context faults on; the same line as index 0
+
+      required:
+        - clocks
+        - clock-names
+        - power-domains
+
   - if:
       properties:
         compatible:

-- 
2.47.3

