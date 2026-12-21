Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859191;
	b=e7Arp8iaGmvkr2hLRsWKCLKCx8WTZofiG+2C5gwjlPR9zQJAHNj0T2tw5rta6/UofQph
	 aAnS2EPMJjAUvWVtyh9cNZqUMldjyhx3TY3+Ycuv16OHM+ajOJOgxlu5gyWat5CEEWIyM
	 6OUAQzuOkSYvTCG5HgEfhOV/ZMtEDO4NcpkDg7OcoZTkyHhy/SUF4OZdjCKwn78P6Zpui
	 uzFdxeWAvOYvBxAVijk0AVSbCY0yeHDI3Nc4nlaRO8nCzOd6tgOqa4oEhLIpAltFQtAHb
	 MiXEoHfeFyRzC7jT0pEfI9d1/s3T5S1pyFPMg+f/f6RRfJ+TkRhqQvuFSbGQDpoc8ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859191;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vDbms9YZLdhykBwyZQdXXhdSdrN9VLiSkhS99R6pcZs=;
	b=Wz8jcoHFM6qzY1LyqbmxBcY7sIcjO98agPvUF4RrHGoE9j9g5KabD89yL+xPAU6J5V+c
	 HAH8LOJyC9jDD4db+WnqvuRfoNU0VvoZxTAp8sxTc4rkiIKljc6h7qZy0AUZ6aOUGfJNY
	 YFwm633jLkvj/8vbd96ojSJdv5tDwgEI4+KlBoGErtgysJpCvHfeHfNG3KA5T68pI5H9h
	 42WptEbueDXmCkelczeaIXJy/msDvgcQs5bFv4L/aLXupG7uKKfprp9/uc7IsWj0JxIH1
	 LCJVT0ALMCuUI2ZxdxY+kb7/tChFn65HH77t9Wmx67dtqmSQPivSFhIJcYegNY+J8pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QW8HT8Bl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ct4hOjOf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCCB8606A33E
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCCB8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QW8HT8Bl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ct4hOjOf
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUqZJ344863
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDbms9YZLdhykBwyZQdXXhdSdrN9VLiSkhS99R6pcZs=; b=QW8HT8Blc2t606SU
	YxmJpNWmwPJcuvOVHGS/NNkkxayqEPk4JLMnLFa8BCG27q4lDeQnhSUpYvSQ0/bO
	kPhXPKIQK4Bi2updYm7bCkvK4/QD56U2tpyTG7kAe9u5v+1/FYgVMNgSGFZQIpYA
	v7/mkmeJqxPLuZegrM9NebB9eRSZFmwiTfhXYGlqdhvs6mDJRpBrwsorq56vOxc4
	k/FCmPH6cz7vNErYEHzm6ccPVazE+EWoTkOPKZ08yw6eaaplvt70SvVlBBLrsLAI
	6T2ngRUHMHg063MhwEzWavQ9DYIvZGFDJcZB89t+MY/GVvTE6jzmeV1vwdqCQDKt
	BNI8og==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0f0v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:19:50 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9b995a7dbso83979a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859189; x=1798463989; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDbms9YZLdhykBwyZQdXXhdSdrN9VLiSkhS99R6pcZs=;
        b=Ct4hOjOfVxOxRYCqCBJj5OYMAhidDDbjf3bshqsz36erH4YGLiM/bKmVNUYZjMPVH3
         0+1j5BCe5LGqRlEAZe4YMsBigjnbPlOASufsyNtUXDfZ+foDeA6RW/Wb1WDrGN06b2eN
         UIaLsldAUqfLLVGjeSTKsdHkYKTSEyhIaZ3+0swO/iq8uy3RmD+f5wQ/jp8gf9fX7eoy
         qkGch3UF1SVBThPyDlyoGcmS/p7u4wkFBx2/PnP53uGltQuAmMmHZRr7GIhJ3QiZo0hL
         S8mC8+rUf9zn8l1Gx6L3oRDPBZWikiIYxBvkA+VJEtep9jQ0LmTJauLYZYXLcnZbUvJ+
         cCfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859189; x=1798463989;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDbms9YZLdhykBwyZQdXXhdSdrN9VLiSkhS99R6pcZs=;
        b=VdvN/8AUUMniTEVKF7UfRh4QdxEHvzM6qUEnDJcIvu5nVpbTlpI0igbWo0XUkBAaNn
         RR1jk/2vS8LjNBVwCRi75/5w79Lbkdx5BqGKARZj0Y38QvaBSc6/CiTsjiNuu39rFo3y
         ZUltBJQzd9nsUbSr6+45Pxyfd8RN8bbaoWqn5R1qNg9PMKTEAUoNmcZpVuLCwMxoNOOJ
         IL6JgjUtfXhYi4hg3AEyrS9v7oh/vkFijLpR4o22mUXt5UiBiQ2J+5YARi1+JMMr5TNx
         sb9iXmy41d5mDGckIoOrtnujlcqOEDsfrUiJvltpG55RUkIxlT1t9kavJS2vxNdkqV2m
         AGHQ==
X-Forwarded-Encrypted: i=1; AL+hErG44eqNehtS9TdXm4/WEiEyMliKqtI0ySnWREps9ZGji3Oo0k1LS1ObaXH6SheYRrbFDSAklhygVFHsblBE@vger.kernel.org
X-Gm-Message-State: AB4q+uHWtp+SVuPopl1z/keDbsDH56ZXjRd4mJEJBA4Jv6Ur7+M7EsCw
	aFRlmBJYXaot7ZAFMVt1wi/M8qvxDP2jybVXHu9yJzDd2JO+ZYF0G+q7ierRygE17inVBARYMP5
	nMzZyOTbMuD/o0DFG03k3/+j0pnYxcVk/yZJxpWj/czAq7w0ZCm/+P5OUFvYSpnlcJbEq
X-Gm-Gg: AZFdTZcDvPlZcu4Egw4LS5fySLXeGMCgUO5Hs+E8nHAEjzGTWwhVdEpJhYw0MH1TZuZ
	mWFahytuirEMhba6CI7o8uHaUPobtRtHcWiEX/e/PFTO61+Z0yqme13fz9MOPZ5LLUekTivQ9AA
	j+OerZiyo7ye9nFSEt+6yKV+ieDue/SSgsdhnsWiMmiGghbGUF3L7670ISkrvxDrmCBqHE1crHi
	JZJraShm2VI6gPi8w0M4n42hw0lOF6g2BsFa/lm0/udTl1FxIS0oiy/ODUz2vx3lXzNc+vN+luj
	JZpPDYLo7ZSl+yyscGdPzcux5mIk0XU3G72OkPYNu0TOlc+dVjBjkBE6RQN/li1QroilHabI9RI
	Is0bUHFNCFyc0hRRb+G3bncyd6r4m0TD+4x+F4O7sKSvSEv6UP/kH9UvInIvXnmZVFT7zm5Trx+
	iOP6WKkAnJY/zzIGqbuljQ
X-Received: by 2002:a17:90b:5650:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b9b4234bbbmr3722078a91.39.1797859189403;
        Mon, 21 Dec 2026 05:19:49 -0800 (PST)
X-Received: by 2002:a17:90b:5650:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b9b4234bbbmr3722044a91.39.1797859188838;
        Mon, 21 Dec 2026 05:19:48 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm11905064a91.6.2026.12.21.05.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:48 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 18:49:29 +0530
Subject: [PATCH v8 1/3] dt-bindings: i3c: Add support for Qualcomm I3C
 controller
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
Message-Id: <20261221-i3c-qcom-geni-sdr-mode-support-v8-1-592e26a7bb26@oss.qualcomm.com>
References: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
In-Reply-To: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i3c@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859179; l=5779;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=k5M/ERyEoIcK4CejweUQ0H2SZWqLcC7QywqoZlpBGsg=;
 b=eexXhnOHonih+7y6GxE/KBwuuHBNFzHckuraNfGwAhTX3AJdhcmVE+jyDch9mUJsgFmY1UjQ2
 z7EmkCIG7xcAGKWP+QAmwaqEnF7yOKVw3mPC6QO94c8skK3RpMBAJPw
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX4SZgpbvulkNd
 Xn2/hm/HhC5bFDaodozHcYhgb/VTSw8qJLBsmLcebk5R/XCh2ENVLJRbYmBhn0+JOd0DzIWuexm
 UOOxQ1Vfys7Y4eX+sKkUEoTmI3YR0IjDEQpcGL+NQdJbfrPTwazeffKwNOQgCqgNcP2Pa5ngA6C
 bBkyp/TXAJg7aS72BKfsLP8GiVOZQ1Fih5+3P6SVlMDh3mnd0qIpTzyjdgkmTYH0S9NV+wz92J9
 6Q5NPlv1wtaXn+mWfgoNsdsDlaf4anADI1iLGT3oisBtyG7EYtXjvi1uMp2XYW0ZhMexk2yX802
 mONTR8DfJeNPxWDP1GKQdrenBosKG8GMsHVZjpx09eY3zZDMKKxsWn2mejutSlPqLcS37eRE6cP
 6Cbo98ZqoRbgHEmtu3OOyOZDItuZo1L7bzM6UAM5HA2OfhOaZG1gYxEQHVbbLSd4GbaNqcOboHF
 KewOwC39br4T0ydrUJg==
X-Proofpoint-ORIG-GUID: g3TgevSHASR8U37_idOrohSvPfvN6Ect
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX5liSKCyl3DgV
 r19HBdLDGEasd18P/pyy2IXMIqmXDInLEUDvUVJTvfQxCUoeWx28mbug+8DtiZCcD+U/qa2vQNR
 5KKtItPzmUqDh+UnM3TNf/YbDzp6Kyc=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b292776 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=9dqj09EbuVqxlStf4QwA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: g3TgevSHASR8U37_idOrohSvPfvN6Ect
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

From: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>

Add device tree bindings for the Qualcomm GENI-based I3C controller.

The controller supports I3C SDR transfers in mixed-bus mode with both I2C
and I3C target devices present on the same bus. The binding describes the
I3C controller instance along with its associated In-Band Interrupt (IBI)
controller used for handling I3C target IBI events.

Document the required resources, interrupts, clocks, and dependencies
needed to represent the hardware in device tree.

Signed-off-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 .../devicetree/bindings/i3c/qcom,geni-i3c.yaml     | 120 +++++++++++++++++++++
 .../devicetree/bindings/soc/qcom/qcom,geni-se.yaml |   6 ++
 2 files changed, 126 insertions(+)

diff --git a/Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml b/Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
new file mode 100644
index 000000000000..70716ef11d69
--- /dev/null
+++ b/Documentation/devicetree/bindings/i3c/qcom,geni-i3c.yaml
@@ -0,0 +1,120 @@
+# SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i3c/qcom,geni-i3c.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Geni based QUP I3C Controller
+
+maintainers:
+  - Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+
+description:
+  Qualcomm GENI-based I3C controller implementing an MIPI I3C bus master.
+  The controller supports SDR transfers in mixed bus mode with both I2C and
+  I3C target devices present on the same bus.
+
+  The controller consists of a GENI Serial Engine (SE) responsible for I3C
+  bus transactions and an associated dedicated IBI controller (IBI_C) block.
+  The IBI_C block is required for the firmware-defined I3C address phase. Its
+  manager interrupt is required; the optional GPII interrupt is reserved for
+  future In-Band Interrupt (IBI) and Hot-Join support.
+
+  I3C controller nodes must be child nodes of a GENI-based Qualcomm Universal
+  Peripheral(QUP) wrapper. Refer to the GENI QUP wrapper binding described in
+  Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml.
+
+allOf:
+  - $ref: i3c.yaml#
+  - $ref: /schemas/soc/qcom/qcom,se-common-props.yaml#
+
+properties:
+  compatible:
+    const: qcom,geni-i3c
+
+  reg:
+    items:
+      - description: SE (Serial Engine) register address space
+      - description: IBI controller (IBI_C) register address space
+
+  clocks:
+    maxItems: 1
+
+  interrupts-extended:
+    minItems: 2
+    items:
+      - description: Core Serial Engine (SE) IRQ
+      - description: IBI controller (IBI_C) manager IRQ
+      - description: Optional IBI controller (IBI_C) GPII IRQ
+
+  interconnects:
+    minItems: 2
+    maxItems: 3
+
+  interconnect-names:
+    minItems: 2
+    items:
+      - const: qup-core
+      - const: qup-config
+      - const: qup-memory
+
+  operating-points-v2: true
+
+  power-domains:
+    maxItems: 1
+
+  dmas:
+    maxItems: 2
+
+  dma-names:
+    items:
+      - const: tx
+      - const: rx
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts-extended
+  - interconnects
+  - interconnect-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/qcom,kaanapali-gcc.h>
+    #include <dt-bindings/interconnect/qcom,kaanapali-rpmh.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        geniqup@8c0000 {
+            compatible = "qcom,geni-se-qup";
+            reg = <0x0 0x008c0000 0x0 0x2000>;
+            clocks = <&gcc GCC_QUPV3_WRAP_2_M_AHB_CLK>,
+                     <&gcc GCC_QUPV3_WRAP_2_S_AHB_CLK>;
+            clock-names = "m-ahb", "s-ahb";
+            #address-cells = <2>;
+            #size-cells = <2>;
+            ranges;
+
+            i3c@880000 {
+                compatible = "qcom,geni-i3c";
+                reg = <0x0 0x00880000 0x0 0x4000>,
+                      <0x0 0x0ecb0000 0x0 0x10000>;
+                clocks = <&gcc GCC_QUPV3_WRAP2_S0_CLK>;
+                interrupts-extended = <&intc GIC_SPI 353 IRQ_TYPE_LEVEL_HIGH>,
+                                      <&pdc 63 IRQ_TYPE_LEVEL_HIGH>;
+                interconnects = <&clk_virt MASTER_QUP_CORE_2 &clk_virt SLAVE_QUP_CORE_2>,
+                                <&gem_noc MASTER_APPSS_PROC &config_noc SLAVE_QUP_2>,
+                                <&aggre_noc MASTER_QUP_2 &mc_virt SLAVE_EBI1>;
+                interconnect-names = "qup-core", "qup-config", "qup-memory";
+                #address-cells = <3>;
+                #size-cells = <0>;
+            };
+        };
+    };
+...
diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml
index c01ad421a122..422e4fa82f44 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,geni-se.yaml
@@ -81,6 +81,11 @@ patternProperties:
     description: GENI serial engine based I2C controller.
     $ref: /schemas/i2c/qcom,i2c-geni-qcom.yaml#
 
+  "i3c@[0-9a-f]+$":
+    type: object
+    description: GENI serial engine based I3C controller.
+    $ref: /schemas/i3c/qcom,geni-i3c.yaml#
+
   "serial@[0-9a-f]+$":
     type: object
     description: GENI Serial Engine based UART Controller.
@@ -106,6 +111,7 @@ allOf:
 
       patternProperties:
         "spi@[0-9a-f]+$": false
+        "i3c@[0-9a-f]+$": false
         "serial@[0-9a-f]+$": false
     else:
       properties:

-- 
2.34.1

