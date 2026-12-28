Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450354;
	b=hElsWgzTD4sTC7uU9Z/E684/UVt5O5jRH6+KrsD4xdx565mRUKT8UuMTPhFVEF32DWPG
	 X+e8oytctqgX6/NN6AMvEZ56/Koz+reyKE0k7kZRabZGjcqQ5rv3H/QIWkRMGPXKV5ri8
	 eRr6go+y64t41MTC6xuAXrQ5WxI88303O+ZMAgty12TBxi08aTUQWNvHbRqK0/81rkoCZ
	 8izV2Y1gQXJ9OhCCgufZVH41LULu54qltZMjq6nhotI6bPn/FM+Hu3ykQ+Q0fgKAMtfMh
	 rcahSslH6MgNBNhg9txneypEcoQ9MfLL40Vak6Q2em9fLC8eU+C+yPq9sncwTex2jqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=;
	b=4it7dOjIvTd2vzYzpW/ap1H7mHTyWY5+UU1DldTMMjQtV4N4X3NRdenG2tqDNc9TNRNS
	 YnqjfrLzzui4b1FU2gL/XizjZ9HMFqpu2TvAGalWs5tmYX7hCMY4Nuc/58OK9Pts57cYl
	 0S1KpzsubY61A1DDkIWMAdnBJFbLPr6LVfA3Ztqhuwa8pngrJqxmhPaCyJEvCShfwnsQI
	 Di+9rC1wEHrFraNaU6DflcWqRLW87vk3Mk2byPO1l+147G47xDg58aGfx5AV7X0kmj/Uj
	 8mGWOsT2g4o9OTcGgAU14mFARt1JUEMDEMSiKM7YIjhxYuKFXplYP/HjlBA7TEEWO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LK0pxDfP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie7g6BAt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE03606A68C
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FE03606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LK0pxDfP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ie7g6BAt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pXZD3243236
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:32:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=; b=LK0pxDfPITLs7D85
	I3zPIpbnxmwxX+ipyNr2hOkQFlbc+xLf+9wEU13W4+oHjfZ1QNreCgJs/nWXZ3Nn
	dWf4lIY1WpizTn2xOkvcgCY81Tc/HKIKLlihOqYCmI/LWYU9A1Sp9waByfo5LTtW
	jKaxCo++UZg/PIDDQOszGWhhyutFIUHAcWv3JcbzpfTA6Sdx9t5XPgz+F+G4Gti1
	ngdbfY/Kv+diP63W4ax8wBSH8Z4yZ46wFcCSnQgVO19WKsNFaWchtL0I5DQNmibS
	U0JZw0W5NAja729v6rvN2HYL1wtfhUgy+gaAq2s8txVoWugIRrE6BR/CSvlOUTg4
	OEvIvQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrmtp4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:32:32 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71d93650aso58079815ad.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 01:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798450352; x=1799055152; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=;
        b=Ie7g6BAt1PtcXGdQhlK87Wabv+BA57nBsaFY+bUKZeYJAOEz3N8qfhLDc4nKdUNA+m
         q4TwHdxT7XA2vYjk9s70koS8+eNt9saaf+XaOb1owfvbDzwkRCBkxNi74FmFz3ULHAsR
         7Y+B0HggpgNrSXMSvqtxhzUs3VdGvHTB08YddPLkf7hpvcMm7s0DEce5gVPhVQwGqGoR
         8QkGJGoTJig5Zmxb/ABC6qXi3RvpxzFWQti4GY2+qhjhwyWn+10WJImNlj/sDwzrW5Qv
         M85fmnK16u/s6iCxrLM27JzdsxZzfMw2az8NFUpXogKIDa3hqHtPo9Ym3gmAe0HIV2oM
         jlPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450352; x=1799055152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBOkJFoOv72p5WJNq7HReUFOfjKcsJXVj8QBLmEHGgk=;
        b=RtS9gQV5bvWmXVwcZolfO9hSDK7a5vtTLlZ7U4o4wSlEp09mk487kfwIY7iXLi9E9y
         92WfiRuNGGRXzuObmdI2te5EL4p1mTugKcw2vhsmTe3UEa6w7GqRv/eazEdEzxNIZ0U7
         fRzFBDBwypnisGqXNuiL5R9hdhLj17k7b7Z/mmFWiI+fqQxFSV/sRlDdNtpQN0f3nA+Y
         XcCxIEXwSA5binfpVUXJncMAIPd8j68cHHdQ6zRrfbQANpFPlIokzAJofYOaFGygplWE
         yGs1HHeKSi/km2S7gLKJn2fOziv4F5Nm5rZcP48cGvVD7rN6nAAeLA3LPfvj/Yliw0YJ
         AnYw==
X-Gm-Message-State: AB4q+uGyYd7GxS3d2AVY2TIMYMme7Lw9JfLA0m/6v1Qf8dmQFAZKQwZl
	Jt0fhzTmilOUHR78SICfl//5nMrr3U8rCrQyrBbw9vJXsFZo871VVJkdPUkabYtOLkkPg4yr1t+
	2p08lpu4/gJn5ecleuC2M9A/+6t190XPFv8oYxm/y36gPrzZjCbAOMEmQb4X67D3J7IgYhWaVIU
	48
X-Gm-Gg: AZFdTZc4KsU8QwTbEPicQlqQp5xzUWVh1SdWITmBw22Lo2JscRDe9VAhmGvgx6yMjnu
	3Xi6yfnkPReEpinEOZiAmnWZ1r9xbA1NUbA1HxQFZUWEO+rpdZ8tlg3LxwhHI1jR713dr1XuuX8
	PdJoWaRj6+yHMAqg9NxpE8nIAYJJpmuIjDsY1bhkWWBmeVsNh0QErwy56HQ6QYOB8z5CHTTgnwf
	OAkBAqtSX/PObN89eypAEi4k8bkiReYFISSc6gguwyx76Y+i87w2MHhm1q7FNr6DSo77Sp+Rzae
	Lwpit7R83mPfMait+jV2ONLnEPGD6PS4ygJ8yYcADhZp0d/jkfGYYszOUlKsnQ/kMv9XOCC+REF
	lCH4VWLJWQqjWqDbEcAVtk+zyEUsdnsN8P7UvRH7rfl9/DWf6IwdBD38x+uN+C3YJMKafmY6n5b
	PSuGIGUeWOuLeB3NNIn0Io
X-Received: by 2002:a17:903:98f:b0:2f7:2388:2d25 with SMTP id d9443c01a7336-2f7723a4f3amr159714555ad.48.1798450352077;
        Mon, 28 Dec 2026 01:32:32 -0800 (PST)
X-Received: by 2002:a17:903:98f:b0:2f7:2388:2d25 with SMTP id d9443c01a7336-2f7723a4f3amr159714335ad.48.1798450351600;
        Mon, 28 Dec 2026 01:32:31 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f789e4669dsm107466695ad.32.2026.12.28.01.32.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:32:31 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:02:16 +0530
Subject: [PATCH v7 1/2] dt-bindings: i2c: Add Qualcomm I2C target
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
Message-Id: <20261228-i2c-qcom-slave-v7-1-3a8e5b5a06f7@oss.qualcomm.com>
References: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
In-Reply-To: <20261228-i2c-qcom-slave-v7-0-3a8e5b5a06f7@oss.qualcomm.com>
To: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798450343; l=2789;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=8JHc4W7QmxPFGZrlsDwUbNUCeJLmW/xlb5TsVdnkxAQ=;
 b=0OiYwyM83GIirUH6jSz8tFbA1L1pY9ufipRw4fkYzvPkRkYkFmnXUhpaTnTtIjxaYs78DyD0s
 SL7bkohZcWpCWJ4uevDplK7XLdEk4/Mc8k9VAbuaZBGToz9lMBl/Dmw
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b322cb0 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=64-jBHeFNbSwsrqMnDgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: nTmhNAgpTdq4HCX84gXrxgSlZKASUqJP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfXzbXbopecbgV1
 z3zqks3LUSCi2PAXjjSRfY3J4lalR0PqDAgbgIAKFmlLdxcoqzy2KLrMbCdEdcFLeOkDTr+/bYi
 tq9ccwFdxormdLeFi0c+/iJzPjC14us=
X-Proofpoint-ORIG-GUID: nTmhNAgpTdq4HCX84gXrxgSlZKASUqJP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzNiBTYWx0ZWRfX3qLoFUG2EGDu
 ZPeyHHf4ueVzkVCdecWZj51sSvJeBnBvReyczgRidFO+kqooa9978NzR4+DP/xjWG6GjYOcZSm0
 VTzMe2j8fBi2dQKBNgIO1YpXPrEWiaIrs3Hf91Tg8uD6q4CwxxAYPCcs9eSAatFGkAgYzVN2Ay8
 rmib5ZNO2r3uIF0n8HGhhflAJjfrnLNj4BHVSaSfefowHE8l4iAS+wZhJIcN4GXinMPqYwsBMUs
 CO1Qlh4ZWXIG0F/Gizm/cge7oULQrJie4E0nhXC/mzj6Ptm4V2mUCsNyvL0wglsdnm1pJENHaS3
 SCcauQ7ux/hsjsFCZW/Ayb2oxCumF5QesgGENHpVpZTGPo/rGztFt2umE9PWdfxa3PS4iUca4SZ
 RkiVcnnw3I+Y1XjniaLq/Z9cQThPPOo1dgsJZ7MMw/dWl26hME3N9a3DARGLad0e90RfBOrspYM
 ++wQv6bNKGIs3UkKLRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280036

QDU1000 and related Qualcomm SoCs include a dedicated I2C target
controller that operates exclusively in target mode. It is a distinct
IP from the Qualcomm I2C master controllers (GENI, QUP) with a
different register interface, so it requires its own binding.

Document the MMIO region, interrupt, XO and AHB clocks, interconnect
path, and optional pinctrl states for the controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
 .../bindings/i2c/qcom,qdu1000-i2c-target.yaml      | 75 ++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
new file mode 100644
index 000000000000..42a360d90543
--- /dev/null
+++ b/Documentation/devicetree/bindings/i2c/qcom,qdu1000-i2c-target.yaml
@@ -0,0 +1,75 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/i2c/qcom,qdu1000-i2c-target.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm I2C Target Controller
+
+maintainers:
+  - Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
+  - Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
+
+description:
+  Dedicated hardware IP found on Qualcomm SoCs that operates exclusively
+  as an I2C target (slave) device on the bus. Supports FIFO (PIO) mode
+  for data transfer.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qdu1000-i2c-target
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: XO reference clock
+      - description: AHB bus clock
+
+  clock-names:
+    items:
+      - const: xo
+      - const: ahb
+
+  interrupts:
+    maxItems: 1
+
+  interconnects:
+    maxItems: 1
+
+  pinctrl-0: true
+  pinctrl-1: true
+
+  pinctrl-names:
+    minItems: 1
+    items:
+      - const: default
+      - const: sleep
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - interrupts
+  - interconnects
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/qcom,qdu1000-gcc.h>
+    #include <dt-bindings/interconnect/qcom,qdu1000-rpmh.h>
+
+    i2c@88ca000 {
+        compatible = "qcom,qdu1000-i2c-target";
+        reg = <0x88ca000 0x64>;
+        clocks = <&gcc GCC_SM_BUS_XO_CLK>, <&gcc GCC_SM_BUS_AHB_CLK>;
+        clock-names = "xo", "ahb";
+        interrupts = <GIC_SPI 77 IRQ_TYPE_LEVEL_HIGH>;
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &system_noc SLAVE_SMBUS_CFG 0>;
+    };
+...

-- 
2.34.1

