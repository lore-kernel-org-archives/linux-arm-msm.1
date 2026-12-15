Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329798;
	b=tuJij7VxfMUpU0U7sV4imhEzBSFd4RasxRsAExiFAQ/UGcx/KVNKbpoecmd3/Xe9XLKs
	 qmmUQE5FLyV6Ght3zFUk5YS6AqyvddMXMOA0zjbOeWAoWMbeV4JGy6TI74hfeVbVt57w6
	 GzL3b6lVzvpp523IGa+xfZeOmU7U75vm+yKo3l1bJQXmhnv1YWwyOocxS5+NtAbWN/vos
	 UCnmvYytfe2t3wgMX2Gp9ZSor/3/efH+jwmDTiGPN51ptx/6spxs3k2Xsu1EhOgrw64kL
	 eXnZGxKDDWfk0FvgmLkQsSkY1Aoe2xHfhwSiQ0/nibiUc78iybPRx6oDdHAzNFT0Rcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329798;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
	b=nIom5fO4sYlvH7vunD4FNnOwR/nQkRXQFdBNvYbz8k8Zt4gqYxZuhPrk/12VW4YqwJ0S
	 3tW7EVXm0DAkvnEaBl2XCXE8z+KBrTCsq10xyCpiPfoYPsi5LfeYPBFKpsG5gA5gDJTbk
	 Rr36i98kByl+dzfVYsr+BiCADk+Epi7nFxDs0oGpx9UafzQTfUWG8vkyxDbBHqTkrus21
	 DymZswDU5u3hYcn8nzi4R6p/Hunap4iujvw4qPJtlE8f1pULucGMp5T7qyS0Tuxnqmrj+
	 qWOWwtPKMJQZ8dmjwr7s7ybnF/4KzU72DxMvRr1mdCM9oXwXaKmabVOsJPSbVJEdk3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lBF0sPVa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYGRPlgF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A847B606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A847B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lBF0sPVa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYGRPlgF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAEAfr1465253
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:16:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=; b=lBF0sPVaOV6fNmSU
	Cyo6gLSUJnqD5d9mlIj0nn2oeosZltgEgwtcZdJTGn3Cp9FxccGoQ5mAEtl/SgIX
	/Ob3SSLmRYNSf9ysMpK1MbsyGZL1olUGBOQ4k5vHyscJghIdHX0ggeChVkWJKcG9
	Wle5w3yfhuYFyeuzTdlGC3NxnTk9hcgxjOEEVE+Px/JsmTAf4I5++WIMGsqHcja2
	NnVD4i/yqSQ/OrLFidPV6FZLUi732jrYUHBpsU7wMtM+9/jgjNkQIN0HO8Vp9EdG
	3WIIz6OUkbyYAG6dWEqQXFCGd8WliAzAGCyFM+9p6w6chFzD2qUopB5VEaEy9xT7
	mziuGA==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41a6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:16:36 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87a66so1492148c88.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329796; x=1797934596; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
        b=dYGRPlgFg6CAak9ypc4vFCbn8opJDV7sRsOtzVkWtOCT9wBXqhBLZ4tLYiJDhkS4Kr
         gaU9QQiznWV3kAtJx1UE8K7D6X8uydBhHdAqn3LcMFWnbg9X434sffQEwbVtIEi+mJ+1
         aGZ3KmQHnk0b0FTlydqTTo9l6qeGQkqF5JIZPqFdPcL5+QmmDwWk+NlbcYeORmh7BM/E
         LWfc/pBhyWyOe4mqTADbFRLW6IeyXcxSwTW99f09Nf7r7dQzT58SXgZY1rFTepspRB4o
         iTz1P72EEqoZo5lH9GTJ+5L/dCVcyYLntEGT6QBINuF4zjmLg+XXmLUfqUdzWdQkSNmk
         /paQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329796; x=1797934596;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0E/bCcUKAZAY6O1vMh7I5HOY8bhYwItEBoRUEK5gtDA=;
        b=n0BWA0/qwTSCSIEZOcLzUxUUTggACVgfSzzq9BQYa84065DE6VFi98PpBI0R5vBO0v
         nesZNLRcZVv/NkZgtJWc6pKkV/GYKJ41I3UUZrA6bRarqP/8Ns9d4+TY3Q3raRrwt15F
         JGJH0DMmUKznld/3ZZr/MX/l3hwAr0MQkXiksdhmPRBvd5ZUU2rgQORKmbLdAWu+nmmW
         6TVS+2zjJAKloRV9PFsJjWEKQTdTzfYaEY9QmjO0KiJr8zoFasUiakgK3gbGA6RN0vEX
         XA8xJKZwPKWRKO7TEn4RDf0u6hM/DG8lCVPyyfFCsEML5kcIhY03+9mbY2by2oyteoRJ
         Psxw==
X-Gm-Message-State: APuU4Z/+w9wDaziFPhZgpv0nPlqx/wabM3ezhq+mtAnX5baFsrVLW4S1
	Mcv8J+PHnXOUpUyEl55OYtBpharz37LYkdL5qn3yneL8TSlLYz01U8AY0Biw/7pruSBm7ocKvXM
	TJ2wvWvu4c2qwn0uGpnNvc87DdRWbyC/ae6uLgNhiqrHaQJ3TgOXimhzylXGIhsSRKGQF
X-Gm-Gg: AZFdTZc/DQlLWwqWYIDxeHFiwgMWFIHiJl0dVYX8R1L9kTmJaVNqEKTkVoLOpnUyWgP
	63tlekXk5sisIfHJ6e+bdJsnujVZ4kyeSqJBsDBRn87fnBoAIcE+uUHPW/wCspHG6iEQBUraaGn
	nqAEjrDmCo3VSsVFxUmw3nV+mgyWP8zJ9J/GD3+6Lf5Tea6X7SECvKlMKpcMiL2rth8glW6syDC
	rGQofPddZaLpeAQ6lnJn4EdPxUcljojG5wXMNn4AxVx/DVqgZ+By89FlLURh3JswAMOiSGyToI3
	L45TR4Gz1P9La4rKEPPIn5BLa1XFE3fby3/KAiU9bC3T8L/BnqBwT3pDD29zfayHe5ItJ+jyUmY
	4zqBiLgI/vhBs8OfcF6Ht0buRK54sq/d6bJoxdl8Ks30m90V7sggByqiSqCs2WvSR93r2IhGyg1
	I6gz7pLpDRsqiqYZNx
X-Received: by 2002:a05:701b:2052:10b0:1b5:7351:955f with SMTP id a92af1059eb24-1b6252bc715mr8392314c88.27.1797329796201;
        Tue, 15 Dec 2026 02:16:36 -0800 (PST)
X-Received: by 2002:a05:701b:2052:10b0:1b5:7351:955f with SMTP id a92af1059eb24-1b6252bc715mr8392277c88.27.1797329795605;
        Tue, 15 Dec 2026 02:16:35 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3168854c88.2.2026.12.15.02.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:16:35 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 02:15:08 -0800
Subject: [PATCH net-next v2 1/2] dt-bindings: net: add Qualcomm IPQ5210 AHB
 MDIO controller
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
Message-Id: <20261215-qcom_ipq5210_ahb_mdio-v2-1-3f94c718e1d1@oss.qualcomm.com>
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
In-Reply-To: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
To: Luo Jie <jie.luo@oss.qualcomm.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        lei.wei@oss.qualcomm.com, quic_kkumarcs@quicinc.com,
        quic_linchen@quicinc.com
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797329793; l=3833;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=ouBhNYgtCxQKeRLKTAns8VcOBvTPKa0fUgoprsz01Hs=;
 b=DWxpcWJykQVhHzaaO44ecph12dxgJ2Jh3Qgjl8e3c9mPgLgFNTfBz6I3u7UWztp9tX7Uzmdnh
 lHSbdBMGyuvB2EzeDxHs/0pOyZbtkfu4b3C3+QpgyCUqmmF1Tdayybo
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211384 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ZmQNSAdwoy7qap7d36IA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: Vwdn-jCKth3I3RURvFORpdSmaCZA6i7V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX8V3vQuElPOOG
 LOgSfic2WtsBaf6yBNpsnW+y1CquaE29I92JEmZ8nD4Hk7GVCtFvslxtHHEI16XW9GCtdBhSTJK
 FyNv9TnHjJ8cofwNXc7iOMN3EbLWOL8arGFRwofDovaeCsoSWvIwdbf5m07zD3YKLAmrRg/VuSu
 fyoT3OJCnmsDcwCaYdMtUJ2OGPWj2O9B8NvyVOh+BRM4TjgyndfXzD5DBCFMQNpvaVbBLtUXC3o
 N8mWHVs6eIXLyc/VZQtYCQh4Og7k98XBaULIrJ3uOI904WE9X53X9bsGFwznsS+JQUusAr1MuYX
 jS4F7HqW5eWvM/HpKZdRT9pl1nyyOoJhNYBTbSnCMwT6Uat0RMJh4wYeePoMduS++fb1x3VK8Tb
 Tq83QKC+0aILonJDwfsqyDDox4L4jMKnF2H3QVRhkqjXQunuuNAkGBDT6ESBCUGWLqo44ILOWs9
 7kt9GRvF+pD2JX2TGyw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX6Lb3d44U2LJp
 9XtlrczdTjT2qHEy6O4HVK3sSYnkt3i+byeS8WWunCE11ALy8skm7LHn8QBgj8x4ABYfbs1qnnF
 gavdJ7NERE/ATHeOzHke/tUJr6JUiU0=
X-Proofpoint-GUID: Vwdn-jCKth3I3RURvFORpdSmaCZA6i7V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040

The IPQ5210 SoC integrates an Ethernet PHY whose MMD registers
(PMA/PMD, PCS, AN and Vendor2) are not accessed over a real MDC/MDIO
bus; they are mapped into an AHB register window. Add a binding for
the controller that exposes this window as a Clause 45 MDIO bus. The
window gives access to exactly one PHY and does not decode a PHY
address, so the bus is limited to a single Clause 45 PHY at address 0.

The controller takes the AHB clock and the AHB reset for register
access, plus the system clock and the system reset. The AHB register
window itself is not accessible until the system clock is running and
the system reset is deasserted, so they are resources of the
controller's register access path and are described on the MDIO node
rather than on the PHY node.

There is no MDC clock and no preamble, so clock-frequency and
suppress-preamble do not apply.

Signed-off-by: Luo Jie <jie.luo@oss.qualcomm.com>
---
 .../bindings/net/qcom,ipq5210-mdio-ahb.yaml        | 102 +++++++++++++++++++++
 1 file changed, 102 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml b/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml
new file mode 100644
index 000000000000..d1e531d5e847
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml
@@ -0,0 +1,102 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/qcom,ipq5210-mdio-ahb.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm IPQ5210 AHB MDIO Controller
+
+maintainers:
+  - Luo Jie <jie.luo@oss.qualcomm.com>
+
+description:
+  The IPQ5210 SoC integrates an Ethernet PHY whose MMD register banks (PMA/PMD,
+  PCS, AN and Vendor2) are mapped into an AHB register window instead of being
+  accessed over a real MDC/MDIO bus. This controller exposes that window as a
+  Clause 45 MDIO bus. The window gives access to exactly one PHY and does not
+  decode a PHY address, so the bus has a single Clause 45 PHY at address 0.
+
+allOf:
+  - $ref: mdio.yaml#
+
+properties:
+  compatible:
+    const: qcom,ipq5210-mdio-ahb
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: AHB clock for register access
+      - description: System clock
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: sys
+
+  resets:
+    items:
+      - description: AHB reset for register access
+      - description: System reset
+
+  reset-names:
+    items:
+      - const: ahb
+      - const: sys
+
+  clock-frequency: false
+
+  suppress-preamble: false
+
+patternProperties:
+  '@[0-9a-f]+$':
+    type: object
+
+    properties:
+      compatible:
+        contains:
+          const: ethernet-phy-ieee802.3-c45
+
+      reg:
+        const: 0
+
+    required:
+      - compatible
+      - reg
+
+required:
+  - compatible
+  - reg
+  - "#address-cells"
+  - "#size-cells"
+  - clocks
+  - clock-names
+  - resets
+  - reset-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,ipq5210-gcc.h>
+    #include <dt-bindings/reset/qcom,ipq5210-gcc.h>
+
+    mdio@1400000 {
+        compatible = "qcom,ipq5210-mdio-ahb";
+        reg = <0x01400000 0x200000>;
+        #address-cells = <1>;
+        #size-cells = <0>;
+        clocks = <&gcc GCC_MDIO_GEPHY_AHB_CLK>,
+                 <&gcc GCC_GEPHY_SYS_CLK>;
+        clock-names = "ahb", "sys";
+        resets = <&gcc GCC_MDIO_GEPHY_AHB_ARES>,
+                 <&gcc GCC_GEPHY_SYS_ARES>;
+        reset-names = "ahb", "sys";
+
+        ethernet-phy@0 {
+            compatible = "ethernet-phy-ieee802.3-c45";
+            reg = <0>;
+        };
+    };

-- 
2.43.0

