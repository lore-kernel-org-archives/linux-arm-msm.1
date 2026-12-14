Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260048;
	b=EAbB91xsfePwKuSwV33neDWPtTk0KpexkyWcbxNo6OJBojOLddXviF++Z92pFEItSWwV
	 RpQG3NDVfbCYotAn0wm8qlhrzg75diq7JIYfQz+BwSMC5G1koSclkK+vmqDnf76WE4W08
	 W2aL+GE5nxxlEFDmMrc1vm1O3bb13CVGZzWsIpsI/DR4aCKqTHsP7MyfXi0+rvWRNLfmv
	 3zzWiiTdVdtTFpdV5aX9367HoDVWgGXhOfLxBfeIGDYAT76bv1rrzaqF7dc+NlBU60AAG
	 aKc6bLRhdgEyiTknB/H1cHIDglzjBww/+7TqO3z0naOiE/SVGyTFVEEN/gg1+LzujrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260048;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=;
	b=IOF58ohzQ3HJQQr9eNTN6xVBsg+aELZxJPIuezai7iPRvvvcQ+AVkJnDqbzYY2EOujbD
	 ERiU6gF7rQ1ysqK056TJTh8u43cNquHW1vbIAS5mBVYHQZEiu4c523G1fJLj4woW/GqJY
	 Ui++DNZITS9y6mTa+7iA/DgWRV85x2ROLT/FM54d4fAmfXZEx2mSWBjfcmQ0G7zUDoZpp
	 Hr3MIHw9I3fBlvdVKyze5PGZGwqC2kWPhISqZkeM9WHFnG7kmqI/dIvubLpfWWvGdAU5h
	 o4xc8rY7hyJE42Fnq6dsFd/YEVO+8favXHmw9mYS1V5ngf9UDA2syfbnDllwMqrpzsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SziHvl92;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQ+nUNcF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAC4606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAC4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SziHvl92;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BQ+nUNcF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjtO03637050
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:54:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=; b=SziHvl929jhptyVd
	BANLN2xtr5gsKqNBhXkXpv/bHIq5KCDFx7/p5oy96CMWnQyP6CUdI5HVCcQ0IX1p
	vN3pktE3M/oEjYFh3Xp+CSxQ2EtSrH88HZ/7PQF9idpzUMe7PTr/LkdV+GJ3SAj5
	6Jg2eSd9XFLdM31kO7BwGC0XVLmNmBIzm4g16TZAr+gO6Vz7HBGSPy1vM4x9yylo
	fzkC/LqfLn5J3uwkrW756p3iyohqS6HL3FXO3pkfCqUlTdXPys0KKZtJq3J+Ep9K
	fKd5mhj9EeWWplxfIbNwgPxXp6FGoc6uKCATYwdNiESPs/H51R1IzwLWUs0c4ZiR
	ElyMfg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd99a4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:54:07 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so4233152a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:54:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260046; x=1797864846; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=;
        b=BQ+nUNcF8oKrcOTv+ONHj6LvQRTJyIZLd8t5Oz3wuhxoqgJzxujREmTtjJKogaA3fh
         DQLIZP2yla4Ds92d4ZZ8XwUBz8fgEpTPYy5lukr8ObTI305u+0lNMGvjQNRv68MTt8LF
         uE2J6qgxx54CHfF4San6fhaGhunZ4TLdAQtt/eUYnlXYM6No7FCE0NTMtw3ZXcNEbZGx
         TR/8XESVV1cpRo0/W/0E9OMd62QjBhmNRnouKiSeAtdBBNXgJVRAkI2BYUfVCy2yl/21
         cW067s1DHGVFdH9yzJRode+ztfBUx6BOtOqQLclv2ijjvKKVZomuHSShHXAz48ECqp4a
         Rq8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260046; x=1797864846;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EkO/kKZasOVAbZVI39IletYQD3/9UJxiOwvs7HIylwk=;
        b=LX1gtX6x4tlSeLB39jAXWbSLYt4zqezix8EhANz+VRh30ldyh2u4U844qbJBQMlDLE
         KRBHzh+uQv+UlG8SzQ7NrWDVRw5v9op/WZ/6aTrZpJzfOt5OimRmb76Wl6AXd6SbGMAh
         TspLO5H2CXZSZ2Xyzv+ACAND/Jtu5P/voPgzpOtWyDEWyTiHbB6/vHvzDq2ncoreOyR8
         4rB7BuidDee6Z1JyG4hCNjEMNQWRq5HKfioYBVyGsaJ/HbxBknIM7Yn8Ink+FqZicvxq
         rAwGhefmcOy9WEf6PHogMjORVICmH/pJ7YklVKSMwGexQpiAfB92L25W5WEPdUSq0iOW
         eX+g==
X-Forwarded-Encrypted: i=1; AL+hErEXKLb9bwHEp8mW/cAYYWeVgaaBt7BqorxQpl/I7d4Fxile/dCeJzTfHEKZu6Wqjgrh2EXkW8z6Q/jIfrXX@vger.kernel.org
X-Gm-Message-State: AB4q+uGuB4AqzXPpDgrikC5dmK/eToDs2WX6LQSmvWOfbIzNpzlrCWEy
	qbfuj0OQ9unReRNmhTG4b6wkjkGta2D9IoUcy8uZuuOUc1db7/7TM3fMSgAo2TXxBitRAc6sqFg
	uR0mayoDJmrTzdGG5/c7mLSsP4meK84bRKgWt/chU7Zze4sG2+4/vd9xdmBh+nwSecZSe
X-Gm-Gg: AZFdTZel/dcyVALz9o7hMrIIN2RR9mh5BMjh4jPq36beo0A+9RR+mPg4UoVGPI/BJvl
	cAifUIVB2ctu4S7yuRHZ8nzTr0lN3FGSsuXV9bq5h0NNSevzrI/5CBNuc/Qw3beGNsA86q8yTdb
	PcSMxo6TOSBs4NlKoJZZZ29nm3X57RaPWq3pa16U5LsVaDwzwoLlBfpTudk/RDUc0cI5hF0bolj
	XDO+uJ16evyxC5Dv84LpCm/9P5WRXlBONFZSWp7mn4XPRZWuvj1I6hEBynIlXXg6n7PdE9beAQZ
	51LcEg+ICHF/WExT1F/vOcEquOPrN1giKHQcmDQY0/04IncLP35toNDnV5Dz0FQjcay99XITFYV
	58/O3YsS34IbH0X5G7VoEf+yysO8qfxEpSdmQbCU3VVH3jssWUvQVNRL4ZQ85QeQp+gqCY5d8yD
	y0C2s=
X-Received: by 2002:a17:90b:51cf:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b8ea027c4dmr5118079a91.52.1797260046179;
        Mon, 14 Dec 2026 06:54:06 -0800 (PST)
X-Received: by 2002:a17:90b:51cf:b0:3b4:f92:ade7 with SMTP id 98e67ed59e1d1-3b8ea027c4dmr5118042a91.52.1797260045608;
        Mon, 14 Dec 2026 06:54:05 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b57f84bsm320236a91.11.2026.12.14.06.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:54:05 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 20:23:12 +0530
Subject: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add DLL-bypass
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
Message-Id: <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
In-Reply-To: <20261214-shikra_ethernet-v5-0-ea0221089a80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259997; l=6167;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=M+h8o4yMHPwzOgXm2MLysBZvHeq+CUeqTnzgJduTtzQ=;
 b=XjfDUzqt6a77WYQE6wYz/jPn1XZFySkI62WB713eaxH6ZVZamG/BGhHEpd+TTt7Ibds800Juw
 XjeddSv51k9B0UmhJx/3Duby5OeK6mF+SNEAemiOc+ZpETpCplmEZMA
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b20030f cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=mTjhol29f0GPCsxqinEA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: ZI7LaajmsSVgEXLD7JpIxXj1Xubi8oCg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX6ZKbX809zioM
 u6aJA0nMS/Ccy6Yu/Fi5R7x9z61GJ7vrUcY5uTX9MRfNhY1/1WHj3q32Kqa4iSHO7S9E+pLHrVd
 iqnBKmGy8wcpk9racx6hbA0fwM6nonJHrWsjNizbXl6D7f9VUjAFNPg1WwBuosgUJCAeJElBEfb
 a2/e9p5XfhbhfYYGC1Shu2kPcU+zUl27Pn3wfH3dqo4QiasdmkLGIe7FQ4LCzLQ5bWHPSeyNp3m
 ogwneXXKNHpjri3VkIvdBUkHQXFGDEcR3N8tl/CSMF+LzBNRiJiNhJb+Y9MJ2jMjNsdSdfRxfPC
 ji2BjGgDKposHkcTwYRwb5s5a394v9spUJOpzq2PXPTbxmgPqjYlXNsq4r3+xk6l0wFt7pBRday
 TpDZiBDK9ppudTl4/j3ftdSjWq4Cov7a6qP5Kl6ldUGHjLRAbDZywBWXibbmf+hIqnbIBKszCFM
 TtNAt9NT3wEQeCfHFog==
X-Proofpoint-ORIG-GUID: ZI7LaajmsSVgEXLD7JpIxXj1Xubi8oCg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX03LaSwBZd0m+
 36V7tQNPsUiKDAN2m6bvW20XZ7mJS0l5kZ+Z8+Le5tbOAaLwLTRjvf8KsxG8isdiR12y29lax4t
 SX2wtrB2KQplbStkPXP9n1AJqqHz6Go=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

When "rgmii-id" is selected the PHY supplies both TX and RX delays, so
the MAC must not add its own. The driver currently falls through to the
generic DLL initialisation path which programs it to add a delay.

Power down the DLL and set DDR bypass mode for RGMII_ID, then program
the IO_MACRO via a new ethqos_rgmii_id_macro_init() helper. Also fix
ethqos_set_clk_tx_rate() to not double the clock rate in bypass mode at
100M/10M.

This new programming and the reduced 100M/10M clock rates are guarded
by phy_managed_delays in the platform descriptors. Platforms without
the flag retain the existing 250/50/5 MHz clock requests.

The retained DLL and DDR delay fields are outside the active timing
path while the DLL is powered down and DDR bypass is selected. The
bypass sequence does not rely on these fields being reset.

Only RGMII_ID is supported by this PHY-managed-delay configuration.
Warn once during probe if a flagged platform uses another RGMII mode.
No change intended on platforms without the flag.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
v5: guard the reduced clock rates with phy_managed_delays, add a probe
warning for other RGMII modes on flagged platforms and clarify the
bypass fields. All these changes are to answer concerns raised in v4's
AI review.

v4: protect this programming sequence by a boolean flag and reword the
commit message.
---
 .../ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c    | 79 +++++++++++++++++++++-
 1 file changed, 78 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index f2428f0467bb..d14bfbcabbdf 100644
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
@@ -189,7 +193,16 @@ static int ethqos_set_clk_tx_rate(void *bsp_priv, struct clk *clk_tx_i,
 	if (rate < 0)
 		return rate;
 
-	return clk_set_rate(ethqos->link_clk, rate * 2);
+	/* Clock Rate Requirements:
+	 * MAC added delay: 250/50/5 MHz for 1G/100M/10M
+	 * No MAC delay (DLL bypass): 250/25/2.5 MHz for 1G/100M/10M
+	 */
+	if (!ethqos->data->phy_managed_delays ||
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID ||
+	    speed == SPEED_1000)
+		rate *= 2;
+
+	return clk_set_rate(ethqos->link_clk, rate);
 }
 
 static void
@@ -515,6 +528,58 @@ static void ethqos_rgmii_macro_init(struct qcom_ethqos *ethqos, int speed)
 		      RGMII_IO_MACRO_CONFIG);
 }
 
+static void ethqos_rgmii_id_macro_init(struct qcom_ethqos *ethqos, int speed)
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
+static void ethqos_configure_rgmii_id(struct qcom_ethqos *ethqos, int speed)
+{
+	ethqos_set_func_clk_en(ethqos);
+
+	/* For rgmii-id mode, the PHY should add the required delays.
+	 * Therefore, power down the DLL and program it in bypass mode.
+	 * Program the IO_MACRO as per the settings recommended by the
+	 * programming guide for bypass mode. This will ensure that the
+	 * MAC core doesn't add any additional delays.
+	 */
+	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
+	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
+
+	ethqos_rgmii_id_macro_init(ethqos, speed);
+}
+
 static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 				       phy_interface_t interface, int speed,
 				       unsigned int mode)
@@ -524,6 +589,12 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
 	unsigned int i;
 	u32 val;
 
+	if (ethqos->data->phy_managed_delays &&
+	    ethqos->phy_mode == PHY_INTERFACE_MODE_RGMII_ID) {
+		ethqos_configure_rgmii_id(ethqos, speed);
+		return;
+	}
+
 	dev = &ethqos->pdev->dev;
 
 	/* Reset to POR values and enable clk */
@@ -908,6 +979,12 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 	data = of_device_get_match_data(dev);
 	ethqos->data = data;
 
+	if (data->phy_managed_delays &&
+	    phy_interface_mode_is_rgmii(ethqos->phy_mode) &&
+	    ethqos->phy_mode != PHY_INTERFACE_MODE_RGMII_ID)
+		dev_warn(dev, "Only rgmii-id is supported with PHY-managed delays; configured %s\n",
+			 phy_modes(ethqos->phy_mode));
+
 	if (WARN_ON(!data->setup))
 		return -EINVAL;
 

-- 
2.34.1

