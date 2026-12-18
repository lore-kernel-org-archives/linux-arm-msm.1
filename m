Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587812;
	b=gSoMVxyMKOTXWXNMdwh6KRmUGcx4xjaWovDCaXXIHdIh/5mG0pYPET3vXuAJB3iUxHoN
	 HCk3YYuQs+kzbf0NoBZbUy2WzU44QkQqwShKqIoJbsIqf4irtl1Dzo4DCR9/yVYFnQHSP
	 kF1Q7WLlyGPePzcqWopEvfuGAzYMKd/srn/70CoPfmQnICkNSqV/U6OtUEk8tv+O04YK3
	 PzHFY+hJO3xDO3iHQvdgq+CkzL9VCUajxuW9kNNBCr6LP4KKRoan/Wf449nf/DECs9Vs9
	 dMD2KSh1aCcuwthgz+nJJNO1XJBrIR6KVAB7o6YfMPKiQbaDHekJX5ciUGxDdyB1PyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=;
	b=EdTdV13Nqz8KfeeBaZihm8WsX+ZFD/8ufGX3x0p+FwwFWTa+sqtMiyaEmlcS4lLQBehf
	 vCytDHMwJ5FUADq1SK1qJnVYAUXy2tMA6J/Vtmq8g7GaJ6qC81y/IqECpzj6RRioVO9lw
	 HGLs0CSwR5mYa+B4ErPkiJt7WeM4vQhRDlhI0MBKBkKkkZaKNDn8q8E6LMjscUmvyd0cs
	 bAsvvKat8QzyvLrWcb89RGOL4+tp+lNZwCdxIgW2ObV9dWU/9M13LlIHHlPK30vZjHQyw
	 5V0nyNuqIgEdJrNXRyc0Z0eLNqpxugGVIGO54O/dNhaYfrQToyVVBYSBRUJhHUphzrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iAxtyJE1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Jt2rr/S8";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF61B606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF61B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iAxtyJE1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jt2rr/S8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PsaM2852072
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=; b=iAxtyJE14XO6Blw8
	rAJLtIL7gYvXR1sjY0lCvnkVdGUC3Utw8N1t827ETe4r0xdH5QWGIabbNp1InTIk
	txlhOCk9UvcsIsqHyLIkcLXO3yrbHMky1ywSFlDiGY4q5n/O3WNqNSdfp++RVJQX
	KnaHQ/iIgc6C3tm1R4/wOlfdaHzEBXsOH+Fj5xoRoZIVUAT65BvzopQxe1PUQ0Tf
	/3i5JQmZsjBLCNVKkEMF3XnD+83/yci1Kiw+Z1DJZ/WaLoh66ZkHcJXgxY0kUisW
	sQ0D6FVw+OGB3bZHMG+ajKNhgJ5LkWpFM0m5Vin85KklkgGU98frlZhYqXbM14/R
	sBsPbA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8u5c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:56:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so24852495ad.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:56:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587810; x=1798192610; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=;
        b=Jt2rr/S8UkYVUDgCRsyNRe5CE0ve3dwxBJAlqQaH40pJzhpwzuI4SVzJcRe8NchDmq
         HsGnCmA6W+/h9LT2tbpOaq6yjJG/iWR6jxJcbSPfeu+qYWwzIcIwgSLEJ6Q+WtkFOM+h
         RKLHhcjx/n/BXV1h1Ux0qqJwwhIIrkFxn+8mQ1JfAA4GWtLJq8/MzVXPu1dQOOv8ztcH
         GJ1OF+5IZYWxlXDRa3r7j3wq5lvSfHpvOGxINMI0+7IjFOo6xgRAORWYX0yvsE3l/36O
         RJA1z1snJUSoak4FiQLCzQy1g7xxel3SZfccIobo17NZ8cFojMx6S+eLXtvDCmOWC50Y
         4k4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587810; x=1798192610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eEk4q1I1UNUWW+x/hMbPkzAb48aZnE6ShU/KkQSszVM=;
        b=R6lTLXQ4f+ExIEiw6nDHL5tP1jE8VxTgvaTnQ9Fq8n6OanYDEdSdptuTlVnrK8KOPl
         73SisZd/IeGoDmaeSgjS7hO2ckpW36G9Zl9Ad8zvfc3JBJ6JShjhuQJCAqILgfHw+/V1
         UWYmnSM4L4SGiyqc0tvKxMU+nD/vcWtRuHdrfEEjp4GmUc8A0tvizKg6PEcmYkPW5JDL
         lkA6SVg6tPkM234v55Bl5ih4SDNCFWNN3UQA/PidHVvkVrHHlcY7Wyr0Q/APbeBdYXnd
         s1c8JqLsQulutfY8BiQSSYcWgzGcH47cG3OzK8/BWu/BfNriawQEiVfWrz1kYOjLbb9M
         HU2g==
X-Forwarded-Encrypted: i=1; AL+hErEkWGeOlnAtLUNQDRpObt78UIGDZwOv6YlcMaG1VL7zRsdAetZueDSA+aVLHdkB4rGCDBxzGEwc9NTM+zXM@vger.kernel.org
X-Gm-Message-State: AB4q+uEuC2ZSM6+OHO1AM23YRG4VFbRpU7Idcrey+/QfHdKfngbaNtRK
	QB2DV8GgUNJ0wotupfgg8YGhuVP5/EWodrKN0lKr1ZR29zYCP/ePAuvohtyJC7grMKeWvDEc8Gz
	hGDX4NaU1AdvMvBSUuyKDPMs12vEGLEzG1NlEsyVQP4Dp99veHHZi8NqBo2w39H7sEa3l
X-Gm-Gg: AZFdTZdOc0eRrQD8QpNm7yiOpDqAMc7ydWI2NdyxPjG9L3qcjKrhru/zl7og713nkO1
	pqtU70fq59ZVl16CTewYMsE/1yG4bgqhcTmpWjZ6iUbGmPNi+2rihLSzcxJuWxT6blCtJGR5MIe
	Ccnd6cmWXxvSMpqEJsrmr216dBDh1m8q3qKcWkjWGOw9n9RKyUU7fyvtN81/MC3hW6ZTO5U2c68
	qHbtIx7dNlR4+dtJ7MawL3fSHaachJ0RlGdi5loxDJrPJsVWDQkhIXbYVCMBESOPiiJdrWVs7iW
	fGzAMG7PAg0P60v/R036KrwFda1wqiVXvSpsqJWZkSpY0Z/ZjGJibqtIoPl/XZ91Wft4cMVwPlY
	TR7jJGByaTVmgiLU3hBbGLV/S6REqso5siPhPABWB9eH+GzpPPl+AprzXv2YAD5Jw2ozAOMzCFU
	L0ykRcW+Mll0iH
X-Received: by 2002:a17:902:db03:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f56b6cc36bmr18737275ad.61.1797587809564;
        Fri, 18 Dec 2026 01:56:49 -0800 (PST)
X-Received: by 2002:a17:902:db03:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f56b6cc36bmr18737025ad.61.1797587809002;
        Fri, 18 Dec 2026 01:56:49 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52901d98fsm66469815ad.14.2026.12.18.01.56.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:56:48 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:25:48 +0530
Subject: [PATCH net-next v6 05/10] net: stmmac: qcom-ethqos: add DLL-bypass
 for PHY-managed RGMII delays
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
Message-Id: <20261218-shikra_ethernet-v6-5-c0f7e076b0b3@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587759; l=5260;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=SwVlwRVshl2FEnOut9pw97eaInXtPDqRGf48hWhCSKQ=;
 b=AN7e2aHB96pDyIWignNVwXxxA9HF10d3k0RzdJRBr7fEet21cmVrcyZk39pIPcC2FRcpfbuNg
 JND4AoSYqRGDmOnDER4FxlWS9CrpVa3C6TpW63mu/oKHuDNclKX3z0A
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: n-FJ3MFzY6NWavpmNhEqVyULYildYKjN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9fSkFrI3eRSH
 zX7pfAwZKaVy8DXXowrFuuvKc/u3fLFX95HsW8jtEnGlPCOcTsOcQcyu5MLJUwekh/i8CgvsGcQ
 8YbEQo3Z68tOnNQR6PgdVHpruGSDW+M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX0XKbr7wMRIj3
 RBhyU2m2x8Md36/8aaaCK25ptZ+2THde/AAxd8xxOpTNdnnpXbnh3LPOSiWkCGjVuf/DVYFj42j
 NqC5TFu6enuXOF/Yws8pBeDas1i0hSAFj6y0mht+IsIJA5hhCzcwFLx13MWl75GuHCXERMZEDWW
 qtkE1Hr/gE6XJSdi1AADfUiZHy+fEOtPWiolp5kH4bofk41aoSfjG7YWYNaKAsY6SEEE26uJGF3
 eQPlI8ojzh5rc5+1pFNVx8r7tNa6D+xJ/ajqZIvj2or3B0BobAXwnuFbPdhGAFFgF+YJk82Z1Nl
 JhV/CEA0dRdot2U7w9YihzxgTx6EZa1DOHLb80quVOrS7BhiVrfSuilRQ/jSTLq7kEz/Wvlxa/c
 g+MgpO3H8AYkgG5Kjt+wGJ27omG2ei0Tk5xXUEQ42Hd8vbqnMx4+BcA7NPvI4GLHfgMO4ShDCBB
 uJ0lKZJ5PCOKmoOdiZA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b250362 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=y9CSv5gv4jFG-QK-busA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: n-FJ3MFzY6NWavpmNhEqVyULYildYKjN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On platforms where the PHY manages the RGMII delays, the MAC must not
add an internal delay. The selected interface mode is passed unchanged
to the PHY, allowing it to configure the requested TX and RX delay
combination.

Add a DLL-bypass configuration path guarded by phy_managed_delays.
Power down the DLL, select DDR bypass and program the IO_MACRO for
operation without a MAC-added delay.

Also avoid doubling the link clock at 100M and 10M on these platforms,
using 250/25/2.5 MHz for 1G/100M/10M. Platforms without the flag retain
the existing DLL configuration and 250/50/5 MHz clock requests.

The bypass programming sequence explicitly configures all fields
required for no-MAC-delay operation. Retained DLL and DDR delay fields
are outside the active timing path while the DLL is powered down and
DDR bypass is selected.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v6: select the DLL-bypass path using phy_managed_delays alone, pass the
interface mode unchanged to the PHY and remove the non-RGMII_ID warning.
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 72 +++++++++++++++++++++-
 1 file changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index f2428f0467bb..3d9117481639 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -68,6 +68,9 @@
 /* SDC4_STATUS bits */
 #define SDC4_STATUS_DLL_LOCK			BIT(7)
 
+/* SDCC_USR_CTL bits */
+#define SDCC_USR_CTL_DDR_BYPASS			BIT(30)
+
 /* RGMII_IO_MACRO_CONFIG2 fields */
 #define RGMII_CONFIG2_RSVD_CONFIG15		GENMASK(31, 17)
 #define RGMII_CONFIG2_RGMII_CLK_SEL_CFG		BIT(16)
@@ -93,6 +96,7 @@ struct ethqos_emac_driver_data {
 	const struct ethqos_emac_por *rgmii_por;
 	unsigned int num_rgmii_por;
 	bool rgmii_config_loopback_en;
+	bool phy_managed_delays;
 	bool has_emac_ge_3;
 	u8 dma_addr_width;
 	const char *link_clk_name;
@@ -189,7 +193,14 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 	if (rate < 0)
 		return rate;
 
-	return clk_set_rate(ethqos->link_clk, rate * 2);
+	/* Clock Rate Requirements:
+	 * MAC added delay: 250/50/5 MHz for 1G/100M/10M
+	 * No MAC delay (DLL bypass): 250/25/2.5 MHz for 1G/100M/10M
+	 */
+	if (!ethqos->data->phy_managed_delays || speed == SPEED_1000)
+		rate *= 2;
+
+	return clk_set_rate(ethqos->link_clk, rate);
 }
 
 static void
@@ -515,6 +526,60 @@ static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 		      RGMII_IO_MACRO_CONFIG);
 }
 
+static void ethqos_rgmii_bypass_macro_init(struct qcom_ethqos *ethqos,
+					   int speed)
+{
+	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_TO_RX_LOOPBACK_EN,
+		      RGMII_IO_MACRO_CONFIG2);
+
+	if (speed == SPEED_1000)
+		rgmii_setmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
+	else
+		rgmii_clrmask(ethqos, RGMII_CONFIG_DDR_MODE, RGMII_IO_MACRO_CONFIG);
+	rgmii_setmask(ethqos, RGMII_CONFIG_BYPASS_TX_ID_EN, RGMII_IO_MACRO_CONFIG);
+	rgmii_clrmask(ethqos, RGMII_CONFIG_POS_NEG_DATA_SEL, RGMII_IO_MACRO_CONFIG);
+	rgmii_clrmask(ethqos, RGMII_CONFIG_PROG_SWAP, RGMII_IO_MACRO_CONFIG);
+
+	if (ethqos->data->has_emac_ge_3)
+		rgmii_clrmask(ethqos, RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL,
+			      RGMII_IO_MACRO_CONFIG2);
+	else
+		rgmii_setmask(ethqos, RGMII_CONFIG2_DATA_DIVIDE_CLK_SEL,
+			      RGMII_IO_MACRO_CONFIG2);
+
+	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN,
+		      RGMII_IO_MACRO_CONFIG2);
+
+	if (speed == SPEED_1000)
+		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
+	else
+		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
+
+	if (ethqos->data->rgmii_config_loopback_en)
+		rgmii_setmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
+	else
+		rgmii_clrmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
+
+	rgmii_setmask(ethqos, RGMII_CONFIG2_RX_PROG_SWAP, RGMII_IO_MACRO_CONFIG2);
+}
+
+static void ethqos_configure_rgmii_bypass(struct qcom_ethqos *ethqos,
+					  int speed)
+{
+	ethqos_set_func_clk_en(ethqos);
+
+	/* For PHY-managed delays, the PHY adds the delays requested by the
+	 * interface mode. Power down the DLL and program it in bypass mode.
+	 * Program the IO_MACRO as per the settings recommended by the
+	 * programming guide for bypass mode. This will ensure that the
+	 * MAC core doesn't add any additional delays.
+	 */
+	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
+	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
+
+	ethqos_rgmii_bypass_macro_init(ethqos, speed);
+}
+
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 				       phy_interface_t interface, int speed,
 				       unsigned int mode)
@@ -524,6 +589,11 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 	unsigned int i;
 	u32 val;
 
+	if (ethqos->data->phy_managed_delays) {
+		ethqos_configure_rgmii_bypass(ethqos, speed);
+		return;
+	}
+
 	dev = &ethqos->pdev->dev;
 
 	/* Reset to POR values and enable clk */

-- 
2.34.1

