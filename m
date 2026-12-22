Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960121;
	b=rgM0NneIfjmmdZBcQSu0vWNO2ov/oPeYmGtl8E1w/uZbTOm1OVghKHxjX/j+wU6j9OLp
	 J5l++FGa+MI7swPIqL4ftfFA/cJptrV2NyL1bCwXRMs/KgJwg7GuhiT7Lf53tgR8HdcXD
	 mBFpQiJzkKqV+ZCAS3gz0bkWXPmf8Z9l+4onsv+38BwgSnf4RkTxlKfalGJaiGHG3FMiK
	 fqHuH9uYpTkjJY/bTXXE5CsqdtzPBMknHbh4xONx/qrwCWYgF/TUR8EiaHjwLacUu08xe
	 Mja4EzELYiyquSzFvoW8YCQlFLbh6OwzmFAF+x+Qf8c1ffjm4zeYd2FK5H/FRzfHu0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960121;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=;
	b=1JO2Qa3HQ+koTT7Li8vIkwymXV2so5zG4h+FeXeruT1V/WwCWNc881nUQW+/iPuwLlRi
	 k2/0AFKibHun5mNzi2F2/Eh/FR18vDbp1+doD/tysunSJ0TI2YG9fOQZZ5kErA3hTMJy0
	 ObFUffmhGj7BJr01dYB7vAN/UCKGMm3oU6P+AGm7g0o0CdzhkU1PWxAGwwZmEqzY4eoVy
	 /EzlbTAoGOOGgNADkBqqXBNr6u1VEVzq8MgfI+7glirN7+lEQIXEOaewVRPKBbJKsx4LY
	 twSsN0fqrnPGKhagJBxYKIV5ryfzFz17nGlAaf72iKBJNL1qeYkbury3h5KW8xBiCeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMw50irs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OUGP5M7h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28EB606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMw50irs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OUGP5M7h
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH607E132599
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:22:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=; b=AMw50irs2o9tj1PW
	zy6jK2xWjlbK4YdI5BGQNvkQVOXoDPsA/lvxCfdkTKNhL3Cs2njMkzZONSRpfYkD
	UPDaLcOJDZgvJKrYzXoyVRV3R/O6WBYKZuQrjz2cxphScJW0SQN0R5H70OoFKnfM
	hd8WEhftEF+rmwrdZXAPl6CjE7t/WeeoZLTH1rgBOLWw3Cx9GSbZJ0cDlL//CDXt
	LOPz+3W6qYWQ1YlgTnslJFWRQBd3X76z+jNveUHE276g+GWMULtynRISpRCKil8d
	bpSt37GaFjrhNs4LiPuOVw8C0b2iOVe/GoC0G1rDrxeM3qwX0aXKml5qAzp6q0Ku
	R8sUcA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqwac828c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:21:59 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9b995a7dbso908269a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 09:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960119; x=1798564919; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=;
        b=OUGP5M7hD7ZcoJK/oeKMHSC5L8mzE5JvyOABC1cwfJ8zoLQVqZapR37sHAsaPy2rSn
         1uaMhpknsrgPrG0HfR9W3K41cV3SGv/JDAmDzSRVK+MVrW9rdC26TPH4Z9toIJ71su6e
         gJkejDQPYseYuned2jQmdy1miqN3BFk4Lbh+3MuYwLZHLad/lNGq5n/+mnRBXOAF8l+K
         8snFJ3MxeCUmd+X0kCtHZtfyQq5hh53ms/iTyjFFJtk7l1GE3vV6tqyM3oTWSpbd8N+B
         Ri01dsCcr5HCFNQR66LNiHlEqJuN+rv6oLo81tY1tn7dIqtkKNO58m6vjAy4wI1WAZ1j
         W/fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960119; x=1798564919;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=;
        b=OpwTguJSQeBcvNDjIjQZAe5ldeH2hIDrZTpce9xbSTV9agmRYU+m2okcmk+Dmv+t4r
         iNLqNmA2DIUnRuEZpb0NVdfqbW/f07lVckN0GxTr5TyuHBxY3OVXoIRQvMfQ/PViRLQB
         GXpX5pwGXR73wlH48FjLZ8ix8xgTkgggti9CrqJpGD3dEX0cC2853iK5n3jlxTEK2yd0
         OYG9RuWoe41FsX0qN4IbQfA7+hkjTFf/dOXCXCRBvAeNV0s8Y5oA6b5HSTaLVCAhWb1s
         +N7qaqq8vWlh1wPO2JfXkKiaxj9O7a75hAMjudzLA64SSsVK+N+AHwnVl05UUIn8wAwe
         8BsQ==
X-Forwarded-Encrypted: i=1; AL+hErHSFZkk1zVEPdhQxmUTS/mCVbsK4pDjExJ5y2vdRSIBI5u8VYAkIq9/7JagRtZ1ET34w7vSu5ebqUV33jJF@vger.kernel.org
X-Gm-Message-State: AB4q+uGmpmzSWyQ/6jX9IoGLCgvZiGSFr0bArhVJPPh5z6S2pd82MiO2
	A72GM2Yq9vhbsGvoFwdslvrnpFWHjIgU6rXPH8H6K/qav8ZFIOcloQEDGt4EKESkRqjnYJ6a/uA
	sNWh2SMDOemdIo2575iFWDKClHzsKqV2alG0VQ3B1AQNog82+3dTiDaus49WLJDrHEOhr
X-Gm-Gg: AZFdTZdP0hAye+RtOa/S6fua7rpTryJ6VswvDHB3ZKSzbfAcbtIxjuRxpz8Z4kThVvg
	c0VDNG9uJ4UbInTjJqB1poGaO7s2BKxHVRIJEcNs59TbIEV7Z1LrVorRf2e/Ff+AXjfZ5qRYWcY
	sFvNTNlMvr2bOmJRW8cmwNWPtXeLQKU0iZtN0pRmIkkm42CbZzTHSoVduvzIBKkVpJF4nCBwV6f
	OOf555Lg678P/IM6jZeXcRqLZIH+PeVoFOUH0B3ny0X50yCT2PIlK9o8Fc34wa/GKLw/cmwoDWe
	u+ADNvBnpI+FQdZB7AUl7nuv9eaYp+vgrIJe2m4lJAbTvTAJKzDlVgGmltbyWkAgaV6M13slIMW
	hVvNs+HvguZNqaMp/jZCbtnzSi2LRbw7aie5FxRBIKVmZQLcFtz0dne026X1H2e909iEbvY2d8r
	fI8Z2G3YvjJmFrsw==
X-Received: by 2002:a17:90b:2250:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3bbbaeacbd8mr1667138a91.6.1797960118800;
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
X-Received: by 2002:a17:90b:2250:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3bbbaeacbd8mr1667097a91.6.1797960118278;
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:54 +0530
Subject: [PATCH RFC net-next v2 08/11] dt-bindings: net: qcom,ethqos: Add
 Qualcomm Nord ETHQOS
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
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-8-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2969;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=+xUxPl2TmcXASr0+aXImOZlCS9ZSQHh+haNjcgacdEY=;
 b=JRvsqheffP/IMsKAijuG7JnVrRQO/1wbMYZs6g7Y0A3FTrv/d+L50zeo0O5iFrnSYdUE6Ngc5
 fmsgTqpmM7LCPwcLwF7e69+f8DMBfDZzMPmPThU/SDlylx+C+blOLYV
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: PZ4Fw3rk1wYmIVULKGlfJIAQog0f84C3
X-Authority-Analysis: v=2.4 cv=dqZOmFg4 c=1 sm=1 tr=0 ts=6b2ab1b7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=6l9qC5-sOkY32VlyV3sA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX/E8QLSDh7h7t
 5yoGOLnbbzx9DpeyOIfDzHfPlEoZO/tfQrxlhb+1w4/xxLSia9AFgeUMENwrtxK2JMSAqgV3Vi4
 zLfTIfsgwjRCzIxwOTDEWthgGc2yxxHIowGT2TUuWuJYZSLXidD1wQKRJjSWlgS3rrMms3qWxn0
 AAB9ysrPXE4sJY3ouOTjsT+VzlzA9Gr3VetIcAu9WAUrlfXUA+KnwBJyAQtBIXjOyjD+oQY8AVS
 bLfsTLHWXiHObAlQa8trP4+rfU8ZVUTUw24wm26pkVjLCc22wNKBmtmryREf0S3PqopfTg73wNr
 k5xHpy9RNxdQh8NfdYd3puNtPzt/ph0FgABsnNlT40l88CEEfDueowbMqaGc3SCbLRbfEr3fr0j
 kmPyCu97vEvj1kp0UBFWdjlb8Rr6jUIWUjgqm3c8f3akPnBjhfiDsbI/K4AAM3QrM6SCYO/aXVQ
 +eBUnGubB0NGU4i0sdQ==
X-Proofpoint-ORIG-GUID: PZ4Fw3rk1wYmIVULKGlfJIAQog0f84C3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX8mX1tm7Kd0XR
 x7QQfkYQvuAXTRF9iDmx2mXZxZNXX2wET5muh7BAXZBH2D829R9dAhbEV7+I3BJsUVMJRwdeGeX
 7D2TFNNxvwjB0NtYrepRHdhETyOR8LI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 adultscore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220053

Describe Nord with its own compatible, the common four-clock model using
phyaux, an external PCS, an Ethernet SerDes and a power domain.

Nord routes Ethernet DMA traffic through ten distinct SMMU stream IDs
per controller, which the board description enumerates separately.
Restrict supplied IOMMU lists to those ten entries while preserving the
one-entry limit on older Qualcomm integrations. Update the common
Synopsys compatible and TSO handling.

Nord ETHQOS is not backwards compatible with any existing IP, so add it
as a unique entry.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../devicetree/bindings/net/qcom,ethqos.yaml       | 28 +++++++++++++++++++++-
 .../devicetree/bindings/net/snps,dwmac.yaml        |  2 ++
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
index ef520f810577..03bbb7922d0f 100644
--- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
@@ -17,6 +17,30 @@ description:
 allOf:
   - $ref: snps,dwmac.yaml#
 
+  - if:
+      properties:
+        compatible:
+          const: qcom,nord-ethqos
+    then:
+      properties:
+        clock-names:
+          contains:
+            const: phyaux
+        phys:
+          maxItems: 1
+        iommus:
+          minItems: 10
+          maxItems: 10
+      required:
+        - pcs-handle
+        - phys
+        - phy-names
+        - power-domains
+    else:
+      properties:
+        iommus:
+          maxItems: 1
+
 properties:
   compatible:
     oneOf:
@@ -29,6 +53,7 @@ properties:
               - qcom,qcs8300-ethqos
           - const: qcom,sa8775p-ethqos
       - enum:
+          - qcom,nord-ethqos
           - qcom,qcs404-ethqos
           - qcom,sa8775p-ethqos
           - qcom,sc8280xp-ethqos
@@ -69,7 +94,8 @@ properties:
           - phyaux
 
   iommus:
-    maxItems: 1
+    minItems: 1
+    maxItems: 10
 
   dma-coherent: true
 
diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 619c389d8838..15f7bc2405a6 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -72,6 +72,7 @@ properties:
         - loongson,ls7a-dwmac
         - nuvoton,ma35d1-dwmac
         - nxp,s32g2-dwmac
+        - qcom,nord-ethqos
         - qcom,qcs404-ethqos
         - qcom,sa8255p-ethqos
         - qcom,sa8775p-ethqos
@@ -566,6 +567,7 @@ allOf:
                 - ingenic,x1600-mac
                 - ingenic,x1830-mac
                 - ingenic,x2000-mac
+                - qcom,nord-ethqos
                 - qcom,qcs404-ethqos
                 - qcom,sa8255p-ethqos
                 - qcom,sa8775p-ethqos

-- 
2.34.1

