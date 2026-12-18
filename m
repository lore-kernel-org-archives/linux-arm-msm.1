Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587836;
	b=JFVhlOxGT72YPv6CmTvqFude60HL/jlDhxt+nZrIqN4Me+XeEcZ/jvBfxzfwpqZCFy8b
	 KG+Zq1fsRjIWBrHqZ2wkIsf87KaPezTHSx9cYUmanMWExhtqoME6n2fkf6rDQzm1wyWpB
	 O0TH6fiiA4yoCiYFfm4AuhxACIZ0toTeQLJwtYn0WgLt9XC+qk3Yan+Q7hj2d2rOEIpIr
	 4Lb9MzXy+S4krSOb3TMP0ECkm7JNbWyF2KgTlR54+ERZeli+AIENOnaAtS2i9y7zM+j/8
	 YoN8FlptP7snFvR408gC6+e3CFXJFOAAOJvFCdfYA6sa/BhKZ72hpcoHqjLy31pndRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XV7csoZZ4RLlM+b5mGi/mzdNOQHJXYj/W4hfEnY9DsA=;
	b=G0pH0VjT6RYWSKzz9kOt5VD/706i8Mz3BwbyrKgYXmf0lrFgoo9nvankWct2r5q9lpm1
	 MpAGlqX02MAtVJhUeYJ6+yylDaRaHjhSnpv5/QVYdoMnqtVZp52Q3tSuhEY/XjMgxyAiU
	 jIV+k1APbmAWQdJsZbBAVKOQqQqhF7tCNTg3jHV5Q62Saa2og2UmDOIcxZCkiEXP8Mydk
	 jgexgUnL0gm7nMer74zkCWCXg0Wkuo4rTBdJge+M73GGX2TvelzMCgrokJ2ThOE35Ux07
	 fkeAsoUyW08eLzKsyNQPsUb4gi+MPHkN4B6zbmigSKj84rCizhy9aB1+36QJaAwfEbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IkfMueMS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eg1qN2Lk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ECD3606A332
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ECD3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IkfMueMS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eg1qN2Lk
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QB3d1837303
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XV7csoZZ4RLlM+b5mGi/mzdNOQHJXYj/W4hfEnY9DsA=; b=IkfMueMS0GZQT33n
	ksTNtiIjSZcy5iwVOO6mDCfMQFZ/hhj5xF8tso1EfzU3lah6aGBwjxE0bdunIQe2
	Q0WGpZ7VninpdpKtr8KW1UkpAlquqR2p71XwUrsXzCbzA5QJTQKVROPr0De4Ff8Q
	kOJOfcQTkGG44UrMzpxXhzSO2Vf/NxzkWUP/K+vHH/xcr76etnENqBv+7qpC3wSV
	WAww7a4/ZWpZdzcxdW+EOh2AvHhKQhm0MbOcjoHUZFrXuW+eElO7pUggQjm5DeCB
	nkVD9eHV1LBLR4QTa2rLpV1pSM9bm7QuMWZBTXNknIY2lqwdKp8qCzn9I6Vhh1Xa
	2u1D8w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a20ny-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:15 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so27406785ad.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:57:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587835; x=1798192635; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XV7csoZZ4RLlM+b5mGi/mzdNOQHJXYj/W4hfEnY9DsA=;
        b=Eg1qN2LkbnH2k1WucigL34xj/dRrTcvl2+vOCrGiYlbHxGb7KFW4sbfccs1YkJDDDz
         wAM3qa1G5hozBZpM4aYxk9UR6+CZS/UV6nrkd/iGE1vnGPRc4rcawpx5jcDUM3M+oYMa
         +e3Z0DdNF2e7j1BIL12EhdGraIgwHkSTZ4pYlAPD7HcMumWYO0TWdL090SAILceCoLVJ
         Ft/fm+R0ZcKP6bebVbmuGPogtcJaAqNvkmSJMEHQX/sy+8Py8HGDUSHzgEktqSmbES0Y
         Tx2pcAlwhtIp2FXqxZaVM+WHROeYAnyw+p98BnhfmnXM0nZ2g+naVkD39+MhaAmH6a2L
         5V/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587835; x=1798192635;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XV7csoZZ4RLlM+b5mGi/mzdNOQHJXYj/W4hfEnY9DsA=;
        b=BIfOkaTCuJXhAQqdCOhG8l9hfKWsCmGD6pYNEPxIg46dDcALRX8lav8oAYozM2Y8Le
         RDMZM5weC8aeRu+uJ1e/j15QguhZBZxnoPXApO6BKTcS2nZTjGzGyylUJGC1RmUPiX2s
         oj3I6Lj2oy9BgJhUXE1vJrh6mnaqWCSl6enN6CC9ABxUASGyCGrkfVkKuIh2uaTxFq0J
         Lk53adEk4alzr86Pm7jwJQ2UCEBFAWV66TEPILUzBozB3jZe6XIF0Lzw0+Hm8TYLRf7E
         ql9GEYvG7Hoat7mT4n2XLe+l5vjbvOqln3/IvzWC03nraf5VgmimOn9HPgd4pVAlcBL5
         hKbw==
X-Forwarded-Encrypted: i=1; AL+hErHIP1Dx+Ed8lFdh4Ch2GT82+Y2NCyVygDY4KDJU/8kVG3UB2YQZ8ZAL1Dnfa6Ein0xh42xGmEx70lVfriMe@vger.kernel.org
X-Gm-Message-State: AB4q+uHtxO+Uzh9gQ2ufssr54tfHFxKL6yjBSlikr+bl5zCMLlUXx5cR
	Poas2Mk+GaMHvW+Evkc6kqZ7qNuqxYKZB2PEbIJcqjSXEbsl6/PWlG9/Zn9wfCZkYv0gSKCOoIg
	EHYxAbJ8X8BJmYDhoMtorz80QRrgSO1SN7ZTjppbizYOyHGY/NHqrdcWvfeODiXSKqs02
X-Gm-Gg: AZFdTZcejouhq6NucOvx1XuSQRMDS+bqMB6iMxZw/TcD31M84FM4lMGtULKbz9GAQ6V
	WGmSHOB+SWuiVuVtufrSnd8E6SwshM2TFjHmAuBSRj2MtCWn5+fDVPdghniRoGbJ3SwFTJN1QfN
	ObV9nTtie7+rh2aJKoGafhdAeETZPZ7qM8y0GAY9VXePtJEBAxPGzcKVUtXkRN8tDVPztfkyvA6
	aYGIPLbEUDYlzjHdMdcwtmxTg15/sDYc2rvNnwx+Jmn74wJMqAUA2FnRjs6p8Ux8z5F+VtIVycV
	J4JMZd2rCGxyz+vsJMAsGLNUIpNvizE7yUglQaWTQUa2343gm9Ao83Ld5/vjoJp/LeOuhClLGhA
	edDSWyR2w8xWv5D9vtGoxHcaheJja4MfM+odZWHsYYtkV/XMJvTWcuJSqKL9vsaK1gKfxbxu5+M
	LgQtyx4mhE7GUc
X-Received: by 2002:a17:902:ced0:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f5488e0720mr44636485ad.2.1797587834667;
        Fri, 18 Dec 2026 01:57:14 -0800 (PST)
X-Received: by 2002:a17:902:ced0:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f5488e0720mr44636175ad.2.1797587834071;
        Fri, 18 Dec 2026 01:57:14 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.57.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:13 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:51 +0530
Subject: [PATCH net-next v6 08/10] net: stmmac: qcom-ethqos: add
 per-platform NOC clock voting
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
Message-Id: <20261218-shikra_ethernet-v6-8-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=6787;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=ifdqJ+1D6Q9/WC37Wfqr4PVmlN2rq1eH/WRieq4orB8=;
 b=B0RpFjbJ0W7BWywhRNpUdL4/TWSKryOT2IIoo4DzzlIt7m6jUFSW1m0s+9CSedNIebH2XOvJ2
 cs/opjW2i/aAXnQnbHkNRvEt5Ii973Gffxp0JQQGjM33H4gKZOsDH1s
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b25037b cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=BDltIdSbfS-nrqkbZpMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXyB8InjkaY/3G
 VhWfhZaogUeZX6ptpEvLy6azDYl4FFOQx/VDt1PrAzk52dTbikjgh70vUV05p4dHlYDVZY6/tsh
 dDPeRFAScfa/qsqZepWSHgr2W73Hlsxx3RFHb+9cVARie9jK0JPcYGcFrjOUK800moS8O+bcwHI
 ZlAUtZmg6NtyIZcRwxZMSW6qtFP6j/yRwTDuUeWiQnoPwo1jMoeCjhuP5UzwFQDTQSDNbObuVKI
 ODYVeNoECBMjunCyARLziwqkHySdUmKWsyIwE3neBFR2Jhq+AxnoONIFOULb32yLnwCSh7khtED
 mJzPSsvJdDv94vEw2l5XiLIB9FmwHmEbe5mkJShrsot60t5Q4sF6Ou2Q5SeGJKop24EqvWt7wgK
 XkFYSStwRgg7AazUDPRUv8uVHszuSeC+Spzl3eNhvHqYgsOh8RblrZaGGkCXmLeNkluKFM20ZLy
 N+VdGTSIsJLkE3B34Zg==
X-Proofpoint-ORIG-GUID: Cz1uJknhZxsFAdkwwvn_drKcYDaApnWK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX7WhfDAOt+THl
 w+0a1QnA+BH+i8+1AUk8C/2muktmLLFc8/hEjCxbtdgp9xdx8AojNtUyEjrgl72OjXPV5WF+56S
 aNs6GALil3EVJ5uahJEczWBq72h2D24=
X-Proofpoint-GUID: Cz1uJknhZxsFAdkwwvn_drKcYDaApnWK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

Some SoCs gate the EMAC DMA path behind dedicated AXI clocks. Add
per-platform clock-name lists and configure them as a single
multi-clock OPP. The OPP core programs every clock rate and propagates
the required power state.

Select PM_OPP because DWMAC_QCOM_ETHQOS calls PM OPP APIs for
compatibles that describe AXI OPP clocks.

No functional change for existing compatibles. This will help us when
we add support for Shikra.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: pass the requested frequency to qcom_ethqos_set_opp() and pass
ULONG_MAX at the caller.
---
 drivers/net/ethernet/stmicro/stmmac/Kconfig        |   1 +
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 104 +++++++++++++++++++++
 2 files changed, 105 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/Kconfig b/drivers/net/ethernet/stmicro/stmmac/Kconfig
index c3346b686999..8c4a54dcc996 100644
--- a/drivers/net/ethernet/stmicro/stmmac/Kconfig
+++ b/drivers/net/ethernet/stmicro/stmmac/Kconfig
@@ -146,6 +146,7 @@ config DWMAC_QCOM_ETHQOS
 	tristate "Qualcomm ETHQOS support"
 	default ARCH_QCOM
 	depends on OF && (ARCH_QCOM || COMPILE_TEST)
+	select PM_OPP
 	help
 	  Support for the Qualcomm ETHQOS core.
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d66acc0ecc03..f3c5090a470d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -6,6 +6,7 @@
 #include <linux/of_net.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/pm_opp.h>
 #include <linux/phy.h>
 #include <linux/phy/phy.h>
 
@@ -102,6 +103,8 @@ struct ethqos_emac_driver_data {
 	const char *link_clk_name;
 	const struct dwmac4_addrs *dwmac4_addrs;
 	bool needs_sgmii_loopback;
+	const char * const *noc_clk_names;
+	unsigned int num_noc_clks;
 	/* Fixed PTP reference clock rate, used on SCMI platforms where
 	 * firmware does not implement the clock protocol allowing linux to
 	 * query it.
@@ -119,6 +122,8 @@ struct qcom_ethqos {
 	phy_interface_t phy_mode;
 	struct dev_pm_domain_list *pds;
 	const struct ethqos_emac_driver_data *data;
+	struct clk_bulk_data *noc_clks;
+	unsigned int num_noc_clks;
 };
 
 static u32 rgmii_readl(struct qcom_ethqos *ethqos, unsigned int offset)
@@ -725,18 +730,62 @@ static int ethqos_mac_finish_serdes(struct net_device *ndev, void *priv,
 	return ret;
 }
 
+static int qcom_ethqos_set_opp(struct qcom_ethqos *ethqos,
+			       unsigned long requested_freq)
+{
+	struct device *dev = &ethqos->pdev->dev;
+	unsigned long freq = requested_freq;
+	struct dev_pm_opp *opp;
+	int ret;
+
+	opp = dev_pm_opp_find_freq_floor_indexed(dev, &freq, 0);
+	if (IS_ERR(opp)) {
+		ret = PTR_ERR(opp);
+		dev_err(dev, "Failed to find AXI NOC OPP: %d\n", ret);
+		return ret;
+	}
+
+	ret = dev_pm_opp_set_opp(dev, opp);
+	dev_pm_opp_put(opp);
+
+	return ret;
+}
+
 static int ethqos_clks_config(void *priv, bool enabled)
 {
 	struct qcom_ethqos *ethqos = priv;
 	int ret = 0;
 
 	if (enabled) {
+		if (ethqos->num_noc_clks) {
+			ret = qcom_ethqos_set_opp(ethqos, ULONG_MAX);
+			if (ret) {
+				dev_err(&ethqos->pdev->dev,
+					"NOC OPP set failed: %d\n", ret);
+				return ret;
+			}
+		}
+
 		ret = clk_prepare_enable(ethqos->link_clk);
 		if (ret) {
 			dev_err(&ethqos->pdev->dev, "link_clk enable failed\n");
+			if (ethqos->num_noc_clks)
+				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
 			return ret;
 		}
 
+		if (ethqos->num_noc_clks) {
+			ret = clk_bulk_prepare_enable(ethqos->num_noc_clks,
+						      ethqos->noc_clks);
+			if (ret) {
+				dev_err(&ethqos->pdev->dev,
+					"NOC clocks enable failed: %d\n", ret);
+				clk_disable_unprepare(ethqos->link_clk);
+				dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
+				return ret;
+			}
+		}
+
 		/* Enable functional clock to prevent DMA reset to timeout due
 		 * to lacking PHY clock after the hardware block has been power
 		 * cycled. The actual configuration will be adjusted once
@@ -745,7 +794,12 @@ static int ethqos_clks_config(void *priv, bool enabled)
 		qcom_ethqos_set_sgmii_loopback(ethqos, true);
 		ethqos_set_func_clk_en(ethqos);
 	} else {
+		if (ethqos->num_noc_clks)
+			clk_bulk_disable_unprepare(ethqos->num_noc_clks,
+						   ethqos->noc_clks);
 		clk_disable_unprepare(ethqos->link_clk);
+		if (ethqos->num_noc_clks)
+			dev_pm_opp_set_rate(&ethqos->pdev->dev, 0);
 	}
 
 	return ret;
@@ -773,6 +827,52 @@ static void ethqos_ptp_clk_freq_config(struct stmmac_priv *priv)
 	netdev_dbg(priv->dev, "PTP rate %lu\n", plat_dat->clk_ptp_rate);
 }
 
+static void qcom_ethqos_noc_opp_cleanup(void *dev)
+{
+	dev_pm_opp_set_rate(dev, 0);
+}
+
+/* Some SoCs gate NOC access behind dedicated clocks. Acquire them here
+ * and set up an OPP table to vote for the required rate and power.
+ */
+static int qcom_ethqos_init_noc_clks(struct qcom_ethqos *ethqos,
+				     const struct ethqos_emac_driver_data *data)
+{
+	struct dev_pm_opp_config config = {
+		.clk_names = data->noc_clk_names,
+		.config_clks = dev_pm_opp_config_clks_simple,
+	};
+	struct device *dev = &ethqos->pdev->dev;
+	unsigned int i;
+	int ret;
+
+	if (!data->num_noc_clks)
+		return 0;
+
+	ethqos->noc_clks = devm_kcalloc(dev, data->num_noc_clks,
+					sizeof(*ethqos->noc_clks), GFP_KERNEL);
+	if (!ethqos->noc_clks)
+		return -ENOMEM;
+
+	for (i = 0; i < data->num_noc_clks; i++)
+		ethqos->noc_clks[i].id = data->noc_clk_names[i];
+	ethqos->num_noc_clks = data->num_noc_clks;
+
+	ret = devm_clk_bulk_get(dev, ethqos->num_noc_clks, ethqos->noc_clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get NOC clocks\n");
+
+	ret = devm_pm_opp_set_config(dev, &config);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to configure OPP clocks\n");
+
+	ret = devm_pm_opp_of_add_table(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to add OPP table\n");
+
+	return devm_add_action_or_reset(dev, qcom_ethqos_noc_opp_cleanup, dev);
+}
+
 static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 			     struct plat_stmmacenet_data *plat_dat)
 {
@@ -780,6 +880,10 @@ static int ethqos_hlos_setup(struct qcom_ethqos *ethqos,
 	struct device *dev = &pdev->dev;
 	int ret;
 
+	ret = qcom_ethqos_init_noc_clks(ethqos, ethqos->data);
+	if (ret)
+		return ret;
+
 	ethqos->rgmii_base = devm_platform_ioremap_resource_byname(pdev, "rgmii");
 	if (IS_ERR(ethqos->rgmii_base))
 		return dev_err_probe(dev, PTR_ERR(ethqos->rgmii_base),

-- 
2.34.1

