Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998296;
	b=Vq8/I1xw7skeb8Fx74ZucEL8NFzN2R25bvwJSGxpBAovDJ+ChnHgJxMQSTRdzvnHqDEs
	 ibUkkYMJet2W87NOKm9x2ZdNFmbCWbdZb3WYaxDX8C4fqblcQC+I4IfYKP0r2BgzbZwyO
	 VLApAv5UBAiM0CV+Nx3dVPceYjHZV465wVngoYaE/+LpOT6H2FJif2OQRihn8IBKJpd93
	 Xg3AI0wpkfWlkLoYo+rFtEONAoYbz6p0vo7cD9ndmaIqS5ZfBW+2VBtqDKRzjFAWDwCXW
	 vBup9erCOskCdxbWqEHES+v6K+4ht6OLEKfu+x0MNM/b/2MxNOp/AlyNOR1YkWmyRHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=h0mUyOcv6+qIWY+jBi9yVqqBdSX3QaEOxwKaFqxqTOw=;
	b=3HVPdDb1Rr2gSTtg7kTD8g+L7HdeHud2Fs9fpkRi9LqI11uRJreDkDOCxboElTCcOAFJ
	 MEjByXOetdBW1QcO00ZHo4UG/WVqbekJcdb27GSnVNBvnYGsQ1XJ0c+08cUYB/RApozvK
	 ezi6SSRq64Z+iN33XCb/hj6mDOTLlD/wYkd/jY24mrzHa+AL8KSjyZZ/p/SiQbd4d4Y4I
	 MwyylPHl+IPdII0bczjBFjsEjOEu+zFQllAEXjdLwGjURr+4VxBHDBKzCdD0mJ3yd3awD
	 5b+hndQhD2dbrOf6E0YGO0gMCCjBr1sUD5DKBG3rUCodNq31TWv5smjsstjwd80SsbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5Sv9D7l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EDVCrGjw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4D360A260E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4D360A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5Sv9D7l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EDVCrGjw
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRUk3405956
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h0mUyOcv6+qIWY+jBi9yVqqBdSX3QaEOxwKaFqxqTOw=; b=Q5Sv9D7lA1NjJ5qN
	IazNjvlKjwMQxWxyNbWezyGtt95id/m+xkgNXrqwyBcY5ogEVdiJxaTvgoZylR8N
	8jiLxv/EhY9lGpnxoabEoI1lf7CKLvrtTXoyhw7rq9eEhOulFAJ3sZQHY2Y0oVu/
	VYwSeh5HAg5X86N7WoUzaN1kV2waLaXLy+kmsZ3VsXUe1ul34D9aVViYXtdG9w+Z
	+2dSiBUv8gLpWBvWCx355a+I8n+XkOYeBTwY/0Sqo0jb6YKx0pHKrjgEoFjr9uoq
	FERk9NKrJpcLdpbs2mCSUF6Cjrokixk8oX6D7sTe+PqSLTIKl6FAKq+lZadADSPP
	zwBmoA==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xbat11-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:11:35 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4f8281066c4so1553089b6e.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998294; x=1797603094; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h0mUyOcv6+qIWY+jBi9yVqqBdSX3QaEOxwKaFqxqTOw=;
        b=EDVCrGjwvPjF6NztaCVJuCHqPFaj5eLQLIPz/VyssgK7yBV7AJjqWP8vXO4Bo4nqN+
         guX6pB6yPLiZBEHVeKNSBCQ8yft6AvpQI0cBXO97hF05K6SQfhyjYJbz8cQwSkrq8Hso
         DFxrIzwhARDutSXIzz4kwDKpoW3zqmrc5/4YN8bBRerj2UTq85w0G7EUbH3YIIChUDG/
         buwXRPCSqzaWHnBZA7q7ZmfU2nBbKGHf70iODwZtlFwPsDgbvkdp0jU40sXbu1URj3Wa
         q9y78y3XgF5kyr5kIBMzd9KhfGs0W68zZt6Ksyy6BP2SxbaaHQS5vIfLJnrhUmQBeeYf
         MOzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998294; x=1797603094;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h0mUyOcv6+qIWY+jBi9yVqqBdSX3QaEOxwKaFqxqTOw=;
        b=KwpZngTP2ToekfHc35luCuF2lcTQPKWGHmDiP3XnfcqkJ9eIwtoTI1tP1gIM2LLwz8
         wENUc1sYr2GDqDNITHku4ypU/qdRN6mBpEtNjPkOL5uRNxX/Khjv1rCCemyvKEC5Ev/H
         8r3DScENkNg/65ZXG/ZJGdRWXk8y0M/a9BsAy8TixoXSZTnufOehu6Q4mxCycG3LgU/d
         ukkC1NQi4BikVy+dauscIP7S/UqQ5ynzlkyhx2IdXjd1jLVV7hoaWYlxzlbIfZ3mpj3U
         JfJrb3corXarDB/onvIlmWImcdmma2CEfYIvA5zj5FCFZqmnC5kWSD54eqez7/LJHlcP
         pl4g==
X-Gm-Message-State: APuU4Z/PB2XdI6znqpgE05ZFYiwMyp5fHkn62CV68XU4M5dsrBa3koFC
	vN9l/RsQSsal+HQj/om36CsSSVGessnIR5Bn/06qGJHDjmUrVpYAzCm+kWuVbMdMmgAqF+nWcmW
	ctIz200GdHmYaGm3yAJyjlzmv9kL8yJgDDBjagJ1EtOqBSnHrFA4tswZuFnz9M69q3Ebk
X-Gm-Gg: AZFdTZcRYsv5/YgFYvY2zePz0pS3gIODW9asRjSuj8mzWdgwfA2KynPbPyA67CTb4l2
	55vAPiwANc6Kj2uw4OrA3RKiTQ8SQnoLGsjGDlMp7YlcGfskStrIUX0GrDSqNF71kKHKAgDtAqK
	DEkrsbrF3ez0lMyP1h3G09ZJ7G+TONkaLfyo/SqnxA0BeJ07jyJQsuo2NEmo1InGsC01dHfYkCS
	WG5SKNp6wJ3KWVyTlM77WOW8mocrReIeigEdIPh85YERN95mRmXtvPCnwZ8EiMTCuck7bEpJ0MS
	wZsxZwKACCFpr/UZY7M6R74CM2vP4AV52o3cJuQKdvAZZeVAKEWtS3X3vZrRHotrpj2Qrq0LAvA
	NYoQ+O9mwnTpHvIaN0Y+XQREEpriARSsB4awZj6yaYJTvo/MZIoXCzzWSddSGHh08JiTH9AYeJP
	774VqPkyDtIkOaN7Pw
X-Received: by 2002:a05:6808:1583:b0:53c:7298:3591 with SMTP id 5614622812f47-57fc5e7924dmr2712802b6e.1.1796998294298;
        Fri, 11 Dec 2026 06:11:34 -0800 (PST)
X-Received: by 2002:a05:6808:1583:b0:53c:7298:3591 with SMTP id 5614622812f47-57fc5e7924dmr2712762b6e.1.1796998293786;
        Fri, 11 Dec 2026 06:11:33 -0800 (PST)
Received: from hu-luoj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fce0dedcbsm1028328b6e.8.2026.12.11.06.11.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:11:33 -0800 (PST)
From: Luo Jie <jie.luo@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 06:11:22 -0800
Subject: [PATCH net-next 2/2] net: mdio: Add AHB MDIO driver for IPQ5210
 SoC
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
Message-Id: <20261211-qcom_ipq5210_ahb_mdio-v1-2-74e61b918ae2@oss.qualcomm.com>
References: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
In-Reply-To: <20261211-qcom_ipq5210_ahb_mdio-v1-0-74e61b918ae2@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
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
        quic_linchen@quicinc.com, Luo Jie <jie.luo@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998289; l=10481;
 i=jie.luo@oss.qualcomm.com; s=20251128; h=from:subject:message-id;
 bh=lNejZkMBjgHDqcu7gAoKZQGMomEcBeRlf3Q/+AHXon8=;
 b=7njalAwoWywkI/eUBVvw/CknTOd6W+42IpgIioPTgf4QX0o+Y/LwB1FhUGZ01cTc3r+pU+zie
 oqBfQZN33zzAFTKLR6F6Z+R4RGL6/tWd/q8GudyuF9M2ZNPvRWonivE
X-Developer-Key: i=jie.luo@oss.qualcomm.com; a=ed25519;
 pk=gSsYMDakxtd6UDFYDdA9y9yjIs5Etp5GK/3DoXWPyS0=
X-Proofpoint-ORIG-GUID: FNVxWA2IkR_OACQTDVaJGq0ImwB_kp5O
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX8C3CeauojW21
 lMuzXUqoHeDpkcINfpsARiJDfQocrlZNDy9xsToOn60Ee3iNc6yvpEQpCWMDUAvQmPLdXbMG4RI
 a12hTtmJOi46hLctNGb4vROuG3dbgLvlLZ2YZX3ZXLMl1Whj7JY92o7fFlOwplu4+ieGW9lyC6K
 E5CZOHOAzHSRqroUalnX8x8jvSk0UfO9g2FUKqu1wp5oTenaWhgJjMBA0DjgjVA4ta7QDueGk13
 AOd4vHtzHzAdXh5ZygsJmDmIdBjU77ry7qTGfemg95eE+gJfb51LCMFqzzPk5fEg/AmP9o8KiM/
 C+Ox66OZQBBOVOuTWZ9yVflaqQAi47WonC2m2QXCq/HxLxVn2/Q2mTOTmgjeIU+kImqkPUnddCL
 RFWOz4w/Wsvsn68UrxX0SuCt6w8aGyKH0kH5ACx+xlDXvqf+/mHy7FamAau0aZZPGBXeqC3icM3
 w+GRy6kWi1PNanqZEGQ==
X-Proofpoint-GUID: FNVxWA2IkR_OACQTDVaJGq0ImwB_kp5O
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1c0497 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=wZQvr3ihoesNGVaIM8sA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfXwL5oRPf/4/ns
 mVPNB8CNurMhe2D7XqmQzOPHqxpt2qTBZyPa8JEgz7OhLkNVsRp0rglssCSZ6WL6xZZc8JsWWbH
 ECbW2gw9jpzVkC9eknNzfT3S0gxHKPM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

The IPQ5210 SoC integrates an Ethernet PHY whose registers are mapped
into an AHB register window rather than being accessed over a real
MDC/MDIO bus. Each 16-bit register occupies one 32-bit word, and the
window offset is composed of:

  bit[20:18]: MMD index (0: MMD1, 1: MMD3, 2: MMD7, 3: MMD31,
              4: debug port, 5: analog debug port)
  bit[17:2]:  register address
  bit[1:0]:   reserved

Add an MDIO bus driver that translates Clause 45 accesses into offsets
within this window. The bus serves a single Clause 45 PHY. The PHY
address is not part of the window offset; it is taken from the single
PHY node in DT, and accesses to any other address return -ENODEV.
Only the standard MMDs 1, 3, 7 and 31 are exposed. Reads of other MMDs
return 0xffff so that they appear absent to the Clause 45 PHY ID scan,
and writes to them return -EOPNOTSUPP.

The controller uses the AHB clock and the AHB reset for register
access, plus the system clock and the system reset. The register
window cannot be accessed until the system clock is enabled and the
system reset is deasserted. Registering the bus reads the PHY ID
registers, so the driver enables the AHB clock and deasserts the AHB
reset, then enables the system clock, pulses the system reset and
waits for the logic to become ready before registering the bus. The
system reset is asserted again when the device is removed.

Signed-off-by: Luo Jie <jie.luo@oss.qualcomm.com>
---
 MAINTAINERS                         |   7 ++
 drivers/net/mdio/Kconfig            |  10 ++
 drivers/net/mdio/Makefile           |   1 +
 drivers/net/mdio/mdio-ipq5210-ahb.c | 234 ++++++++++++++++++++++++++++++++++++
 4 files changed, 252 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 70be821a1bb3..b003824a0d5c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23176,6 +23176,13 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/regulator/vqmmc-ipq4019-regulator.yaml
 F:	drivers/regulator/vqmmc-ipq4019-regulator.c
 
+QUALCOMM IPQ5210 AHB MDIO DRIVER
+M:	Luo Jie <jie.luo@oss.qualcomm.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/qcom,ipq5210-mdio-ahb.yaml
+F:	drivers/net/mdio/mdio-ipq5210-ahb.c
+
 QUALCOMM IRIS VIDEO ACCELERATOR DRIVER
 M:	Vikash Garodia <vikash.garodia@oss.qualcomm.com>
 M:	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
diff --git a/drivers/net/mdio/Kconfig b/drivers/net/mdio/Kconfig
index 6f272fae4bb5..e4c3142e5314 100644
--- a/drivers/net/mdio/Kconfig
+++ b/drivers/net/mdio/Kconfig
@@ -156,6 +156,16 @@ config MDIO_IPQ4019
 	  This driver supports the MDIO interface found in Qualcomm
 	  IPQ40xx, IPQ60xx, IPQ807x and IPQ50xx series Soc-s.
 
+config MDIO_IPQ5210_AHB
+	tristate "Qualcomm IPQ5210 AHB MDIO support"
+	depends on ARCH_QCOM || COMPILE_TEST
+	depends on HAS_IOMEM && OF_MDIO
+	help
+	  This driver supports the AHB mapped MDIO bus used to access the
+	  integrated Ethernet PHY on the Qualcomm IPQ5210 SoC. Clause 45
+	  accesses are translated into offsets within an AHB register
+	  window instead of being driven over a real MDC/MDIO bus.
+
 config MDIO_IPQ8064
 	tristate "Qualcomm IPQ8064 MDIO interface support"
 	depends on HAS_IOMEM && OF_MDIO
diff --git a/drivers/net/mdio/Makefile b/drivers/net/mdio/Makefile
index e02c66a02545..bd82ad320b30 100644
--- a/drivers/net/mdio/Makefile
+++ b/drivers/net/mdio/Makefile
@@ -14,6 +14,7 @@ obj-$(CONFIG_MDIO_CAVIUM)		+= mdio-cavium.o
 obj-$(CONFIG_MDIO_GPIO)			+= mdio-gpio.o
 obj-$(CONFIG_MDIO_I2C)			+= mdio-i2c.o
 obj-$(CONFIG_MDIO_IPQ4019)		+= mdio-ipq4019.o
+obj-$(CONFIG_MDIO_IPQ5210_AHB)		+= mdio-ipq5210-ahb.o
 obj-$(CONFIG_MDIO_IPQ8064)		+= mdio-ipq8064.o
 obj-$(CONFIG_MDIO_MOXART)		+= mdio-moxart.o
 obj-$(CONFIG_MDIO_MSCC_MIIM)		+= mdio-mscc-miim.o
diff --git a/drivers/net/mdio/mdio-ipq5210-ahb.c b/drivers/net/mdio/mdio-ipq5210-ahb.c
new file mode 100644
index 000000000000..e3db358a3eb0
--- /dev/null
+++ b/drivers/net/mdio/mdio-ipq5210-ahb.c
@@ -0,0 +1,234 @@
+// SPDX-License-Identifier: GPL-2.0-only OR BSD-3-Clause
+/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. */
+
+#include <linux/bitfield.h>
+#include <linux/bits.h>
+#include <linux/clk.h>
+#include <linux/delay.h>
+#include <linux/io.h>
+#include <linux/mdio.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_mdio.h>
+#include <linux/phy.h>
+#include <linux/platform_device.h>
+#include <linux/reset.h>
+
+/* The registers of the integrated EPHY are mapped into the AHB register
+ * window, with one 16-bit register per 32-bit word. The offset of a
+ * register in the window is composed as follows:
+ *
+ *   bit[20:18]: MMD index (0: MMD1, 1: MMD3, 2: MMD7, 3: MMD31,
+ *               4: debug port, 5: analog debug port)
+ *   bit[17:2]:  EPHY register address
+ *   bit[1:0]:   reserved, offsets are 32-bit aligned
+ *
+ * Only the standard MMDs are exposed; the debug ports are not.
+ *
+ * The PHY address is not part of the offset. The bus serves a single
+ * Clause 45 PHY, and only the address of the PHY described in DT is
+ * accepted.
+ */
+#define IPQ5210_AHB_MMD_MASK		GENMASK(20, 18)
+#define IPQ5210_AHB_REG_MASK		GENMASK(17, 2)
+
+/* MMD index values */
+#define IPQ5210_AHB_MMD1		0	/* PMA/PMD */
+#define IPQ5210_AHB_MMD3		1	/* PCS */
+#define IPQ5210_AHB_MMD7		2	/* AN */
+#define IPQ5210_AHB_MMD31		3	/* Vendor specific 2 */
+
+struct ipq5210_ahb_mdio {
+	void __iomem *base;
+	resource_size_t size;
+	int phy_addr;
+};
+
+static int ipq5210_ahb_mdio_offset(struct ipq5210_ahb_mdio *priv, int mmd,
+				   int reg)
+{
+	unsigned int offset;
+	u32 index;
+
+	switch (mmd) {
+	case MDIO_MMD_PMAPMD:
+		index = IPQ5210_AHB_MMD1;
+		break;
+	case MDIO_MMD_PCS:
+		index = IPQ5210_AHB_MMD3;
+		break;
+	case MDIO_MMD_AN:
+		index = IPQ5210_AHB_MMD7;
+		break;
+	case MDIO_MMD_VEND2:
+		index = IPQ5210_AHB_MMD31;
+		break;
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	offset = FIELD_PREP(IPQ5210_AHB_MMD_MASK, index) |
+		 FIELD_PREP(IPQ5210_AHB_REG_MASK, reg & 0xffff);
+	if (offset + sizeof(u32) > priv->size)
+		return -EINVAL;
+
+	return offset;
+}
+
+static int ipq5210_ahb_mdio_read_c45(struct mii_bus *bus, int addr, int mmd,
+				     int reg)
+{
+	struct ipq5210_ahb_mdio *priv = bus->priv;
+	int offset;
+
+	if (addr != priv->phy_addr)
+		return -ENODEV;
+
+	/* Unmapped MMDs read as all ones so that they appear absent,
+	 * which lets the Clause 45 PHY ID scan move on.
+	 */
+	offset = ipq5210_ahb_mdio_offset(priv, mmd, reg);
+	if (offset == -EOPNOTSUPP)
+		return 0xffff;
+	if (offset < 0)
+		return offset;
+
+	return readl(priv->base + offset) & 0xffff;
+}
+
+static int ipq5210_ahb_mdio_write_c45(struct mii_bus *bus, int addr, int mmd,
+				      int reg, u16 val)
+{
+	struct ipq5210_ahb_mdio *priv = bus->priv;
+	int offset;
+
+	if (addr != priv->phy_addr)
+		return -ENODEV;
+
+	offset = ipq5210_ahb_mdio_offset(priv, mmd, reg);
+	if (offset < 0)
+		return offset;
+
+	writel(val, priv->base + offset);
+
+	return 0;
+}
+
+static int ipq5210_ahb_mdio_parse_phy_addr(struct device *dev,
+					   struct ipq5210_ahb_mdio *priv)
+{
+	unsigned int count = 0;
+	int addr = -ENODEV;
+
+	for_each_available_child_of_node_scoped(dev->of_node, child) {
+		addr = of_mdio_parse_addr(dev, child);
+		if (addr < 0)
+			return addr;
+		count++;
+	}
+
+	if (!count)
+		return dev_err_probe(dev, -ENODEV, "no PHY node found\n");
+
+	if (count > 1)
+		return dev_err_probe(dev, -EINVAL,
+				     "only one PHY node is supported\n");
+
+	priv->phy_addr = addr;
+
+	return 0;
+}
+
+static void ipq5210_ahb_mdio_assert_reset(void *data)
+{
+	reset_control_assert(data);
+}
+
+static int ipq5210_ahb_mdio_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct ipq5210_ahb_mdio *priv;
+	struct reset_control *rst;
+	struct resource *res;
+	struct mii_bus *bus;
+	struct clk *clk;
+	int ret;
+
+	bus = devm_mdiobus_alloc_size(dev, sizeof(*priv));
+	if (!bus)
+		return -ENOMEM;
+
+	priv = bus->priv;
+
+	priv->base = devm_platform_get_and_ioremap_resource(pdev, 0, &res);
+	if (IS_ERR(priv->base))
+		return PTR_ERR(priv->base);
+
+	priv->size = resource_size(res);
+
+	ret = ipq5210_ahb_mdio_parse_phy_addr(dev, priv);
+	if (ret)
+		return ret;
+
+	clk = devm_clk_get_enabled(dev, "ahb");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to get AHB clock\n");
+
+	rst = devm_reset_control_get_exclusive_deasserted(dev, "ahb");
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst),
+				     "failed to get AHB reset\n");
+
+	/* The register window is not accessible until the sys clock is
+	 * enabled and the sys reset is deasserted, so bring them up before
+	 * the bus is registered.
+	 */
+	clk = devm_clk_get_enabled(dev, "sys");
+	if (IS_ERR(clk))
+		return dev_err_probe(dev, PTR_ERR(clk),
+				     "failed to get sys clock\n");
+
+	rst = devm_reset_control_get_exclusive(dev, "sys");
+	if (IS_ERR(rst))
+		return dev_err_probe(dev, PTR_ERR(rst),
+				     "failed to get sys reset\n");
+
+	ret = reset_control_reset(rst);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to reset sys\n");
+
+	ret = devm_add_action_or_reset(dev, ipq5210_ahb_mdio_assert_reset, rst);
+	if (ret)
+		return ret;
+
+	/* Wait for the logic to be ready after reset. */
+	usleep_range(1000, 1100);
+
+	bus->name = "ipq5210_ahb_mdio";
+	bus->read_c45 = ipq5210_ahb_mdio_read_c45;
+	bus->write_c45 = ipq5210_ahb_mdio_write_c45;
+	bus->parent = dev;
+	snprintf(bus->id, MII_BUS_ID_SIZE, "%s", dev_name(dev));
+
+	return devm_of_mdiobus_register(dev, bus, dev->of_node);
+}
+
+static const struct of_device_id ipq5210_ahb_mdio_of_match[] = {
+	{ .compatible = "qcom,ipq5210-mdio-ahb" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, ipq5210_ahb_mdio_of_match);
+
+static struct platform_driver ipq5210_ahb_mdio_driver = {
+	.probe = ipq5210_ahb_mdio_probe,
+	.driver = {
+		.name = "qcom-ipq5210-mdio-ahb",
+		.of_match_table = ipq5210_ahb_mdio_of_match,
+	},
+};
+module_platform_driver(ipq5210_ahb_mdio_driver);
+
+MODULE_DESCRIPTION("Qualcomm IPQ5210 AHB MDIO driver");
+MODULE_AUTHOR("Luo Jie <jie.luo@oss.qualcomm.com>");
+MODULE_LICENSE("Dual BSD/GPL");

-- 
2.43.0

