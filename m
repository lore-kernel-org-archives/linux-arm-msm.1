Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645587;
	b=UGA8C/tSZZCzIW+Fo9tI7oUC3yduYqBSOVUO9DnQfHFGshOXIPmtIXtoj/LgDQ97tS9H
	 JxC8urOAbJwbA8qdRJo9FgBUPp55oSX1xf2FflGNdAzA+WsFj9wHRmZeN0zaU0JYTtsQG
	 jV1uFKbezGWc3Dehcyz3JxRckPkJs7sBvwM5gmCUslImIBrTWdrCC6gHjWP8oMCvyHQmp
	 lFkvmpzOO2jVjSFEo6T6uDZsr0R3IfMoXkSgbIq5Ar3nOiyywtSKESAjhpC/yhnnv7F3J
	 VYBMichh1j2QgCmvzpNpISDANPFSEQ+TxcVelGODnhsgVZL4oBcTeX1Yom7jA6umw5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=;
	b=iYOKCHTqOBCE8MzTtmjRVv7qEBIW0TWx8W2x1coP2nC/1M59SaEBtg9BieLVGDgnnfPB
	 sjD5/qB3AW4ib93yrMwsaeGcBeSQLjL9B5qNV2eMzsfIAbYdG4h3dbNzAzOF8m2b7v1X7
	 pLjlFyU1LMJz+3Wi7Z0Op3AtkZ9iCBswjvplS5PSC/YXiB0whrp7mNK0g3vuXx6AN42CA
	 J9Hd8BiSitq9LcJC74FX1JH5Zt8xwX6c5qwmMEe9asc/c5zrngFDa6wdARerAkkzWnU5F
	 EFejsGxTNuSDsPz/wH8VfFtm/uviOI81A8fe0ae1WWCigKb+dZD8qt5nl7MSlDrtvig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vrh6hOSg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNa9pFY3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08127606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08127606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vrh6hOSg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GNa9pFY3
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQS4n1409606
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:13:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=; b=Vrh6hOSguzMzM4a6
	8iZo5ZsQyCYEcWD19XTmsd+XeujOiMDu8DF19BUG4qjT5SY7+PBohZm2aN7WxWsk
	C/RGk1r6pJjUdRr7kIfeh03QbPcPcjhhvHKW0JWIbrWWYvRovv/vwr1x68ryyiH3
	re/n21XnHoxvGAwNN1E9WptSA7ewU1Ei6cGlKCs9tuwbizqtEUm+H9xclyDWFWYc
	mA1C+ugYTh3GDvgTuxk5LIYtV08Tvaf/k6ukNlMwcQBcnkytVQaJhtynVip66fBx
	EI6//pGnYszwgUUqUbF/9j7bfQXSOciOFNcp7VwpdZoHruCrIwn8sSaE1xmUihnr
	3vBKkg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvydrr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:13:05 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b3a74ee77fso1864713a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:13:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645585; x=1797250385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=;
        b=GNa9pFY3gjU+T9ZI+agTwTXsfoh5yjTGugea6cCbVzrl+WgRbBtP0IayPQWEq0PmRr
         12wIDKUaudTL+v0IdZOgfYOekW+skD8taagxq3XxTy+k8pKSGRd2sjY1x6QXUbIQkPCN
         eCnHakweHwVuPk8omcwxN+/GdqXMDv0v+lJfm5YSSuHKSp5576c6+ojop+VXZkcTJSBL
         ra1DK9yQSG5+n32ZqArPUJPs7acSn1z3qgxWcJbvnXFAOZmGSGJJD6h5CdwLOtL9JwcN
         ui8oVrUVkd7ufmlid6MUlG0Mn5EPUN6Lsw8vL2jIhZbGpWjWH4I1pLPh0HxO7CNGivdW
         z4ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645585; x=1797250385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3TnSjcazs4cvBmBG9dXhLZ3IjmtvqTV8JlDLBR3osTs=;
        b=uAls9Kqlt+nhcwXNLTF+0kjC1VMktN/RVX4t5bz1GwU74xqQdyhqkHHYHS5CJVAy6q
         7z3aGXrFbTDkInbfdEPM06ZSviWhHyQwRPi7dGCsVG14a21Gi7XhcPQgBtxXR/eWw9jD
         e7OKsUTRnTABbdntG7qUaoDYbG5k6QX8VgLam1Iy8syr9BYVkIgD4b7T2OjjKNOdhd38
         FhFv9y/0xvoRn462GKyr+BeiRJQSCElPm+qpaN2jRkl2+G3BdezGBcz31XarvSghVQ5I
         /R6RQPdpbXZKLHD9FeH9JGfo84diI8+kltv8wtrW0VwmThiFDG5RROoNlWLl5raqfSQN
         8ylw==
X-Forwarded-Encrypted: i=1; AL+hErHmtlQWAnNzfLLj4KHGgNDSqbRKsnAnUQMXNwdN7bJLZbhPj4zHopwu6k3d85vkYCVPGxWVk6sFz0FkZ6Sj@vger.kernel.org
X-Gm-Message-State: AB4q+uGqBUZfAZPuaOqCEXN9YRE9magTubllz7jSBr9+ezzOWbHZMQ78
	JxKYLt5zytMNGfhX0HYajK701Hr84+sot8O3TMV8nrIEbUFuJy20bWi9Yo8OWlKXpRNn7uqsVYv
	kGSRq3DZQ0sLnyi80OA6IW+c0aBfX9y7CXNOxVIAckcZE8htTID0JkMK8nuSjQtXy6u2afHY1OE
	rf
X-Gm-Gg: AZFdTZfiC4mEbzveVL0eDPY+m4nEcpWBlHe/494mgaZwXrn7EJvtFFcMCEmdAp1no0n
	esfY5vAuJplmyrnVRqqprxOitNACAxs7cCZ02/uI8elRAdXK8mdCQWw4GN7wLTAtaDmdJkeTfX9
	pTYdmYlIuLKekaduckM4TwTRfcxOTZiL/rFb84yOmAc1zXllbtaAM7CwR0EkxGEedRZSYOPayuT
	JUOPHmiPfER8I2SUNg9Pk8mH34hchlB5g/ziyEvhXBMWvgRUnTPhpumMsuW8x9lITL6P1K9sZ0+
	CiWPHfSsxiAnMDuRkYgljUCxRFR5PQ37ArHTJbdbLGzOVQzCjkABRIfAzEHzhvAHwCZQGRoNXPb
	y3F6CV5a/kc8YZ08Odyv7EtV69JrJQMwXPid/VP4peuFyTqrxd0JgzC1IQvQS03XlznDour1TYs
	rLHYvLDK8seR7stnWOJsZ2Rvohf1J4HbPz
X-Received: by 2002:a17:90a:d88f:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b5e069fb97mr9286947a91.54.1796645584752;
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
X-Received: by 2002:a17:90a:d88f:b0:3b3:fe22:2739 with SMTP id 98e67ed59e1d1-3b5e069fb97mr9286911a91.54.1796645584278;
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm6416983a91.0.2026.12.07.04.12.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:13:04 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 20:12:46 +0800
Subject: [PATCH net 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
 timeout after safety error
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
Message-Id: <20261207-safety_fix-v1-1-ff8edc23f44c@oss.qualcomm.com>
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
In-Reply-To: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796645573; l=2647;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=FcvqKX1chYU5FLs7cS365kxAn94URHgmLKka7AzInIk=;
 b=sETJYTj5tqmCXP3bNX8+rHY1pDyukFsQIQXU96xiuOHs0/51LuEBDRM3ZcRvPX/jL5MgpCMb2
 jx+Rs3q5OpKB1A3CMyJnq5dq6YJyzBzBdVgq5mIptPy9uGhdbiXa1Qm
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-GUID: ZnXDvuKjnRDifVKM2YfaaIKreSQEi8Pb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX4c2DEfuYB4UY
 Ku+5yKb4D/f8u8ixC4vrijKtSl+oqO87RUzQjL4r2SXUAwGRktYNPVF7rtwbuQIi5J3oeoMhY4a
 BajLhCTCm5VksFRzR1+z2usNi7Nf6+98P4nQj0u9GGAaoCqIII4/C1jmvLePmWhLEa3qBe9Crtb
 rjk0MeGWqZl4fqiKDiO6feenFU5mIjN3HW1zJ/149sp5NrD03x+SI+Q6TBHkqpRidT1ikpHD2UB
 663f37FNTbXqBcRTD+NAFEUwI5PzOarlJoBggHjUVvVlbsOeBUmP5wQZBDnWzGbnJBodlfVF3QM
 ex4zEQOnmcD0rig12fb557Vib8X4U+xKphZXvw8bulX3h8bKPvmWKBxRfl1FoTkGdfMGW95c6PJ
 WTopy9TCXgntQmI0qDqRSQfRH6pKQ7EBqw4Jo+w1ivI6ByVX0XxTDGmlZOhicK+u3hYDLg6I3Nd
 /JPELvXbJzxHJuhPvtg==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b16a2d1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=84ugZBeP0fUPrKMuUdMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: ZnXDvuKjnRDifVKM2YfaaIKreSQEi8Pb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX/PD6Abzi+Y2r
 L2I7UcwLwNHb9IAflZVyepDGIOd4d58qCJCTFlK9CUVjaJQrwag9tZ8FwNZXXkFFmb6Tdu93koD
 NCcY+bdmczS1WCNhySkB5dnFobs3ntg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1011
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared by ethqos_fix_mac_speed()
on subsequent link-up.

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..e1c8451d5371 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,25 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
+ */
+static int qcom_ethqos_dma_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+
+	if (priv->hw->dma->reset)
+		return priv->hw->dma->reset(priv->ioaddr);
+
+	return -EINVAL;
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +970,8 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	if (plat_dat->core_type == DWMAC_CORE_GMAC4)
+		plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1

