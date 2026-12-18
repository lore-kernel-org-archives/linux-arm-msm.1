Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587795;
	b=nAS0zsqqysR3UlGgKNxxeyMwpx/qwfXf48WuA/geS11Q0b0tpF77hC04cEBhwV5KTM4V
	 VOjNNp/vQ4/RJv98lSFKZP68UwUeBAdOpyOBifJPFVaHzBxP62x/6qEvgEGAeN9Ty2deJ
	 SiUGMwd0Gr4Nkt725MaCZ/c9oPwzzQUlLDBmaWBjO5GAARKaDbT5HVBL91lfMQgOuZ7Hi
	 0hDco9FKd3+1SnJtX4EmaeTXn4X2APSRKgT9szLyjoEHoJT8kOJjEn27Pnx8EvUSjpUcI
	 wpQkXJESdCd0b4XhS7dafeEfRrxLJxewHVFvI1hzoC9f6WIJHWDKvemX4hzQ1wpUSsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PFILVgdKa7cTPxLNngdTQ3xYZJP5FvvW93jGqJUUlEI=;
	b=dedLG08MO1XMfeAAhEgDFAvvOu/Bz50oId2XjJzzFpkj3jID5gfsG5/cxLOwSftKuGat
	 dhJnzGj91+FX0jQZbxA88ngOj3yAyzEj/agq6Bmy2H9uQ8MUptgyRhS3/sjzgKQgb8Jmy
	 hjV87zxqf6SvNBlKQQ7gAT+f5X6KpSm85bX75sR7kf5x4t02ZxW86xqsE6rZd7wfsDtrp
	 eDH90iNuvwLPtj674O0wgUaJB7093YreGrU+lAo+tv1IBTIIocLE+KSVzGYyIy9rSpvRO
	 cQyBnHRTvFK9vFbMDhNKLg95acsrbomg2zz0MZ8FtOlwVN1vF/RxIW2e1jR/hIzTkqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fnRvUK3P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATZc0CR2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD058606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD058606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fnRvUK3P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ATZc0CR2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Qegf3767978
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PFILVgdKa7cTPxLNngdTQ3xYZJP5FvvW93jGqJUUlEI=; b=fnRvUK3PRHdBl4LA
	fFixZ0nI2rB+GA2Jlzb451reA6ttJQkdSBlXD+qHFN51S5wh2GikSI6T9ia5nn2S
	RQ3zoS0z4gQAPdbY7jLb5g7R6atByl9/GFbpAWFg/R9wcpnZAsgymJTTqk2jps8P
	7qCbLuBBjhvDppYu4UsKYVjDszUhePpno6mXkO08MKcD0EVo3rFMp5GSG8mHNRmW
	IDIEkXGLFS9fUBAgyC5qMh0yteLZayLOFGvZyXTUWALLeEtRupwGIpE0tPs+LHm0
	gvSBj1sxUUfRCEdtojbI3qwEAzypg7QzIWHcoF9Kh8iAMe5ukIY/Wc924HoyGqYw
	SO9lHg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v5hm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f531930252so24645105ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587793; x=1798192593; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PFILVgdKa7cTPxLNngdTQ3xYZJP5FvvW93jGqJUUlEI=;
        b=ATZc0CR2CnntSodnVhkXSAkKo94aKcH4aJNXGHu9kfKG3MrYI1z/ZMo1m8ZHKX0cSq
         iXIV5r58GLAroszXnbRtohidp8AMSETpxSxkfwjuB0N+QY/q7/j+loOCz7pvsDBJNL+c
         OLiQLdxyQjb2DRhOc4DNuGzVA0SLFrfD8nLXErrflr74cifM2KOxVemy6Mk2NULn9UWW
         bh4yfaFKcX6qsPshlKZ9AmNjqSPlLtOlQ88mJPlu+g5V6yWl/zdstYW3N1gzmW1hIFet
         6ZSqeqmwbVKx4ZUMuawCjQ8vrPoCMwxZhiEw3t2/Ro01D+AiSHxNunCYGD1KBkDR9fpD
         umFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587793; x=1798192593;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PFILVgdKa7cTPxLNngdTQ3xYZJP5FvvW93jGqJUUlEI=;
        b=Foh0ToAvQd6JnLyUshLWmSmGUPj7KturQc2nz8WEsC2/89jR0kcDJBz09adHpclQ0U
         Zg5dra5Fb64c+1Jtpie38l1iQHyZACdgrBBYRXkQI46JvMjw7RuA2POIdj7CPUxIi+xT
         WmIPmsFtWOl+vkiQKzh5CJbC19Wx7hFJNGwxWxO5mSTMmS1VWbNyuBEIa0OwSJzcjQ+a
         FOfAnWpin29x0n/2S27Hvd7GM17Uo0sddZ+6T+gpHelMGukqI3/9yxfRH37xms70AXps
         Xh+lxGK0TpLVHgYogyOFs3CCHToO9xyZT/K9evnM561JG1Pq+zBKNHHOVGwVqcXZ7eiH
         2nRg==
X-Forwarded-Encrypted: i=1; AL+hErFs99XKN6urYwnJBU/TCiERV/OjzYc/gXud+Je0t/RR7L5UNJ7Ib1lc8l4Zswujxj2wZQBwIWYe59KZh0rJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHytg4SdrDog7iJg+iQ9d4Rr61l6aBSoMoqn7RvvBiFW2YAkInJ
	49P4jIaILnvFy5Pqx/Or7LhVXNPmab4Xx0Bcu5xXwvoKK00PPeVUwJct/p9gBu1lwwH+ONUtCaN
	c6loP6m5sImnB4p8FP0kdItRBm6GuAhsneEYA0a+cQ5WQyeUFulwyPflFIyoIvvOidynF
X-Gm-Gg: AZFdTZejfRuh/oCaqlWVJ15fCDcENwbGdKtCrPnXDg2uVo5c+NfeMExjeQOsF7zorNg
	CKTsx1wdNvQl/jXXRbFDNTJmiZNRkUlfkItlohulE3mKR5oh1WABlC6BmXLGED0UrVdVZ0MaJzU
	gU9obXenge+eZyqTJvi4jJoKlNhTXYmAzEI7Ox80Mu4ngMKMezbx9YT1LQlqKY2RIonMJ83RV+V
	1NoBCWahpUOiTcIrigfnAf8tS2Vv1R1BtN3erIQmUyYEqySi4W+6oliKt/Vqp77BCIuQGtTGkxM
	kH0c1q9SxbZYQCgvp1g57VIL8Nba6Ya3yHH1Yf83vssx/r4sswK+DLGZ6Crm4JB5pedEDRb79Gr
	CF743B2VT4ieI55A6p1suMiB+F8yvKLC3z//CJmkPNce6fCZRSq9AF4EhZ8hkpvYYLa2eJhtqyP
	oIl0CVvB1gIqDW
X-Received: by 2002:a17:902:ea06:b0:2f0:5e4a:deeb with SMTP id d9443c01a7336-2f56b687d64mr17492985ad.47.1797587793193;
        Fri, 18 Dec 2026 01:56:33 -0800 (PST)
X-Received: by 2002:a17:902:ea06:b0:2f0:5e4a:deeb with SMTP id d9443c01a7336-2f56b687d64mr17492785ad.47.1797587792573;
        Fri, 18 Dec 2026 01:56:32 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:32 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:46 +0530
Subject: [PATCH net-next v6 03/10] dt-bindings: net: qcom,ethqos: add
 qcom,shikra-ethqos compatible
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
Message-Id: <20261218-shikra_ethernet-v6-3-c0f7e076b0b3@oss.qualcomm.com>
References: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
In-Reply-To: <20261218-shikra_ethernet-v6-0-c0f7e076b0b3@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Andrew Davis <afd@ti.com>,
        Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=4159;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=gB75ff4RcuGKiNW1qSc8qbkyxZYl5ZDNOgNCXYq/JR8=;
 b=m8QeeLSoUVbVu1JzJRNqH8zNzevqcQKK0v4+ZSkuefg9s+vVVymd0nXRWxvKTIYYh6KtRUu8o
 +4n5ntH1XvYBcS7q5Bb2oTMUE2w9N1Qyp/yZpMBBkkIkfx+MHr128Fc
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: m7LUtTeS2hf7OMls78JoHc4G3PntPaPt
X-Proofpoint-GUID: m7LUtTeS2hf7OMls78JoHc4G3PntPaPt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX06es9gtyMRQw
 UR4Grw/mNn2sJoGJYSZezY1WjqMziZ3bZ7sirSlaoooaL3836SiSMqU5if60Xb84FFTYiCIJwgL
 ejg+OI4UzA5gRQod+aiVEi6jPuQ0sszyzuUoHONqbGSVhoKNK+7Aib5xI1dw1ZPG9jaWhR6xSLX
 1H29+opPEdfGBokgSOJ6LgtHs2r2tY7pRI4c9Nlq7d9MNJ16ke4Jy0bCAqnTEJuFefe9Mij5/Nn
 EGO1jLns86uXjk0TqYANfRnTVWGIV6V05PhoEopA7YAWtqcdLH5bxsA9zVY7G9JDZA/Ggzc722w
 52lQ5ZxfKy3wFhhi18N3YuHGknnhMGdNooBEyRf9NKucRKopTnE0c/aAypIsVxPZsqRCc8CDE7s
 MakT/zVUDgc2xTI8SxcSGgfi4ycBfxSkVqAmBpQqPqttkUFUOzDAdKT+/Z1WlMPcF/Zs2kl4rvr
 UzEiQSJlDcryk+xvPNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX7cQFRViel7hn
 9wuqOxcxvzxx2hIgMOPuXWbnLgZyLt7dGTuYZMbOSmDsqkNw8JzsVo+m2bbDgOdvRyKL4xg7tHq
 SK2lUTtuEtwWKa+HY3B2mRYG5KUieyA=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b250351 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=iZY8vWlYZPOy4iMPn4IA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

Shikra's EMAC requires two additional clocks for NOC interconnect
access (axi-noc, pcie-tile-axi-noc) beyond the standard four, and an
OPP table with required-opps to vote VDD_CX to SVS when the NOC clocks
are enabled.

The three clocks under the EMAC RCG gate DMA NOC access. They are outside
the interconnect provider's control.

Add qcom,shikra-ethqos to the compatible enum and use an if/else
block to constrain Shikra to exactly six clocks and require
operating-points-v2 and power-domains. Shikra's EMAC supports RGMII only.
Existing compatibles retain their four-clock layout.

Add the relevant compatible to the binding document for snps,dwmac as
well.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: simplify the Shikra clock-name constraints and explain EMAC clock
ownership of the DMA NOC access clocks.

v4: moved operating-points description to the top-level, and added
power-domains as a required property for Shikra.
---
 .../devicetree/bindings/net/qcom,ethqos.yaml       | 44 ++++++++++++++++++++--
 .../devicetree/bindings/net/snps,dwmac.yaml        |  2 +
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
index ef520f810577..3dd2bda1af51 100644
--- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
@@ -14,9 +14,6 @@ description:
   dwmmac based Qualcomm ethernet devices which support Gigabit
   ethernet (version v2.3.0 and onwards).
 
-allOf:
-  - $ref: snps,dwmac.yaml#
-
 properties:
   compatible:
     oneOf:
@@ -32,6 +29,7 @@ properties:
           - qcom,qcs404-ethqos
           - qcom,sa8775p-ethqos
           - qcom,sc8280xp-ethqos
+          - qcom,shikra-ethqos
           - qcom,sm8150-ethqos
 
   reg:
@@ -57,9 +55,11 @@ properties:
       - const: sfty
 
   clocks:
-    maxItems: 4
+    minItems: 4
+    maxItems: 6
 
   clock-names:
+    minItems: 4
     items:
       - const: stmmaceth
       - const: pclk
@@ -67,6 +67,8 @@ properties:
       - enum:
           - rgmii
           - phyaux
+      - const: axi-noc
+      - const: pcie-tile-axi-noc
 
   iommus:
     maxItems: 1
@@ -81,6 +83,14 @@ properties:
       - const: cpu-mac
       - const: mac-mem
 
+  operating-points-v2:
+    description: |
+      For Shikra, the OPP table specifies the rates for the NOC access
+      clocks in "stmmaceth", "axi-noc", "pcie-tile-axi-noc" order.
+
+  opp-table:
+    type: object
+
   phys: true
 
   phy-names:
@@ -95,6 +105,32 @@ required:
   - clock-names
   - reg-names
 
+allOf:
+  - $ref: snps,dwmac.yaml#
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,shikra-ethqos
+    then:
+      properties:
+        clocks:
+          minItems: 6
+        clock-names:
+          minItems: 6
+          contains:
+            const: rgmii
+      required:
+        - operating-points-v2
+        - power-domains
+    else:
+      properties:
+        clocks:
+          maxItems: 4
+        clock-names:
+          maxItems: 4
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 619c389d8838..88038cd57864 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -76,6 +76,7 @@ properties:
         - qcom,sa8255p-ethqos
         - qcom,sa8775p-ethqos
         - qcom,sc8280xp-ethqos
+        - qcom,shikra-ethqos
         - qcom,sm8150-ethqos
         - renesas,r9a06g032-gmac
         - renesas,r9a08g046-gbeth
@@ -570,6 +571,7 @@ allOf:
                 - qcom,sa8255p-ethqos
                 - qcom,sa8775p-ethqos
                 - qcom,sc8280xp-ethqos
+                - qcom,shikra-ethqos
                 - qcom,sm8150-ethqos
                 - snps,dwmac-4.00
                 - snps,dwmac-4.10a

-- 
2.34.1

