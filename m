Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820344;
	b=KBnGBSCjIs1IEGd6jFOV9Gs6bLEiiE073WhZ/jZ3Dev9gNGX5i3u4Kr7/eSXCOQELjWK
	 blHhsxpSjzFmOsvDZLBETv5wJpvnRTARLw7sJFT0wuP/waaV6nI+n+H2+muJ6ZOU+Zidr
	 ClvEw1zg85K8x1fe2V5cfEZwKX0tTY8+0dHihOt5EVVXxF29mvecevKcy5GNlBHQlDuLv
	 Kz4kfBTrRdcN5HDG7FxZUOIOPz7/8Mgidc1Rv+qpKNGxpIoCMhD64rmeN889AGTepsk14
	 wdknY1okSF6ifcc8u997MTxisr8AmYOpl5i/7hSmwgHqr2CJbMk4v5yy0antcRyItZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820344;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=;
	b=A2sj/fJbcR37RQgPlqdrO97j+OM9lPt7RG411aJXc7w+aK+D76GE8QnKIqCVr5FUHe0D
	 8sb0FakcIdZcORZ35Ixt/K/aZYcqxS57MELSu5uqj9h5XACFrr+37qP0oCJyiEltjYW0G
	 PpcStdVRdbI/H2NBbDFmil5WzSl1G0QmjMsxPSB9DG9aE1pu/WGlzm0PMUAyQIo7c+Tjw
	 KsXFpfV9zLp9x9RETohx9V40CbYNLj8/WAHsF33X5UwH50LE8EnvvqugZLsAC6fly6DTg
	 OLvNcNF/zxpb3PndcaczBvdylIVc9pHEjuNn4NkXflT5BUoJqTW1H+3clnoHliHGS9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFQvBYA6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YcW2KQ5r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00581606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 12:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00581606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFQvBYA6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YcW2KQ5r
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEhL91062886
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 12:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=; b=AFQvBYA6AKg74Zm8
	dmDiuP9qz24BpcwLMRat18eoU6BmOzn9CLZ+l/ljOy5Wfq1U9K/nbA1guBpTQ0bm
	KltU5phqlhEqufE41oIdBsWKquq9acLmAXzPHNYtK+iKn3UbHxXRM737IZxCp/wL
	pET6i2UHpfZqLjRC1OaGumsSI1t7BM5hN/O2NmwQ3b3tZMHbIH8fAUzML3LjB4Mu
	Zh9NFPxFizYRNKB6hPCtBujWowjToAmqqcLn2fCiO4H386svwNiHnnheoHbaNoix
	VDIue9q9/c38FDJOGBR5MWSvMlJvPMl7KsIo7VQoEtZXfBo7WGQWjNT/kvnG2fUl
	mBWWAQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqra4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 12:45:42 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f09a37f41dso9746705ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820342; x=1797425142; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=;
        b=YcW2KQ5rqXqGoRkyd9VOXK/i6Ryw7ttVBgVAo3v0fqmrKzT7yt48fqQ6lnmi4YDywk
         16ctrmk8tMo81pf2+GPLGlKQ3QIRfqho8OW/C/Fzk8AWUD+2ry/9d5NFWiH7xZpxI/Vz
         NgXiJt0ys6bEPthdWhYLu0VLQYBIewczZpY9SOPloWNzDMBOv4S3hZILe8gAhJl3G9Bx
         yLWkcu//u81c5+wCFuJZLxJRWpPRjsn3txzS8RkaIx4W9PJrpJr2olm8UsH9ZZLDfG2Q
         b08eq5VEm5fecJQ/c01OXWHIIKSlR4ZTQRfdrwIjqoOfXf0AwzYpBd8D3hTGXRB1lOHG
         r2ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820342; x=1797425142;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AK7KAvFNetLCepFfvhrctahXCEB84+wtq9rDt/imBc4=;
        b=bDBocJ8zLRFWYWSHoO8t7aocMuOlZO0iM3rfMVwuICWToBkDGlJcYHQ2C8Y32L8mPJ
         0VTw4MtzCjbUUXwNoFoiLSxl/0JGWby1AcO43KVA+z5soJ5CaQIzgw8z9kptO7kd79GF
         WdZkFAOWhNIZSXIkCW3aEgRUV6w5Fqri4g8QraP2D9MVhTqW6ZMILnY0qvX+jhVRFLBn
         o1L96uA8UtlezvoKnLS3tP23NCuN8H/Xe7qR4rpAwlcMp0JJhm2HJVMUYKa2g1dMmbTZ
         906rtnehGCHD8DGieniKiPR63fPqtHlm78RScvBsXKaf+MugVTXwfMG8+QnaXJFj3rgf
         TrQA==
X-Forwarded-Encrypted: i=1; AL+hErGWPo3BYnMKXtvUL5/+wDPsikBDdzkfLGYju7haCrhQWyaaUrCX0eBXLXM/mBNNQnjTfJYIb1lmzIT0+sJK@vger.kernel.org
X-Gm-Message-State: AB4q+uHBPM8vlx9IzSdl+IstlA0aLdE6rsD+HCuQHdoJMs6JeuM3P5SG
	GWmAYjCD8DE77tJq4XvZC47RSnXqQfkUSmdX+uROZx+Um9CeSYnKB1lwd29sB1OzUWoSExhXcQL
	MnPDLpEzbkgdo1OmX2IzS93I0AKXQeyQ2Nvnt5qQ/ln7HhMKPEH/S/qyjuJyJ4KH0+idQ
X-Gm-Gg: AZFdTZeZ5bM3lpbLrqXeun2tUBl3qtgCAjEJ6q2LpNwuA+V7IjpNO8/DCZv+s1mWWUd
	b+iIGhjwXJXBLPTEmKfrgrftvE3Je7uR1arJv76dfbSUX6subkRMR0p4agXl9mMMfkSNWEo1/pY
	qaMh4yQ/e6bLNf6D/hPxRk51KB7JQ6OvlzsunVESv2TqVnUJtX65Jj05flFLGcnNTQhLpmesN58
	io5qYuaaZTE2UH73YhRgMhCrfd2wBqhvGshviTBwRM95BWosxZ22DKly6J5/YgKg5Ioqz7K901J
	R2LZeg1zF2NlvrlSF13XbrgT/V5KmFP4aeV3lE/EJypyiC50pViKDCzO6fXIAFOaMbw7f40bIJP
	4YQDVl94zqdMVVwlpkJJZOxz2QYr9J2cx0bmt3LrRUkuZBEtuxTo9nRzffs+6AeUD/U2oGh86Av
	CdJ1zYoFasu3+e9S+t2P7sT3cMrKR4A+2P
X-Received: by 2002:a17:902:cf07:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f42c34b569mr28738155ad.3.1796820341916;
        Wed, 09 Dec 2026 04:45:41 -0800 (PST)
X-Received: by 2002:a17:902:cf07:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f42c34b569mr28737775ad.3.1796820341308;
        Wed, 09 Dec 2026 04:45:41 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b59f9sm16029915ad.14.2026.12.09.04.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:45:41 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 20:45:19 +0800
Subject: [PATCH net v2 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261209-safety_fix-v2-1-4412819ed6ef@oss.qualcomm.com>
References: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
In-Reply-To: <20261209-safety_fix-v2-0-4412819ed6ef@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796820330; l=2624;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=RrTtYC1sJ67bPy8gf1KQIiDi64jSH6WFhGoXiQkUZPE=;
 b=vvKmiXB94Ga5vVis+JbftTkJ7F+Eonx8ENfyS0kEg6krY89WjnkUVH9ijWIMIgiqD9GLpN46c
 hjAg8fxKjOYCvfWkXQCEn8Ktv1yonmBh4aGIeKGZusYCeuu01F7FcXq
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b194d76 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=84ugZBeP0fUPrKMuUdMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX/swsAaOjU1iL
 YtAkAEAAm5cwv7AH1TLip4zCiCk2m6M3xq8WajEGXKWzXwfewQOxwXCsGZAuef6uZPLzTx7khJp
 MiuxiqWllwFaZ3Kl7heJ1xGI8zQzaVk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX9DK5pFCQ0zXe
 PxZ31qsyXDaQ/C1rA7FI+uoLzaeR+1vyBN/3alh3UAJA5LUoOMbXbS+aMUjRTT6QuJl8j8GuIld
 R0AY21iTLWYPwMhmKsEP43JvVJl8UePThXJS1Krgqjzodh31rTk8StQHKFl67Wktjfbv1h7Byek
 I5+aodYgAgLWfD1o1pvXHk28H2lfrsb99cJ1TGCcAJZVpnVpuTqaIMkym3jR+aiNSYxvqF/Omyv
 EEoQcdzWUiHOQKtJ1d/X4jI3N2wCNnEqpJVzbcwirkCSd4xqtKANIVC2Q0NLF1/OS8oGAx2O9Gr
 FFJzeFqIMeP5Dcodv4J4b1AjxMmB7yKE17KnjmDtPyF8O0xqI3x5KYqiZkZk7IsC1oWZGfx6lAS
 BeDd+0SlMvqk41ADQaiGTIs2iZI2uwuOhV9Ou+2PqQTBH6f6S05A+nBPVT/S48gg/HSYEDaab2Y
 zjmoxT3ezLGgEH/OnpQ==
X-Proofpoint-ORIG-GUID: zl3WM66B51Gu_Du1Sv4y-rtBqEu1RWFe
X-Proofpoint-GUID: zl3WM66B51Gu_Du1Sv4y-rtBqEu1RWFe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090047

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Register a fix_soc_reset hook that enables SGMII TX-to-RX loopback
before each DMA reset, providing an internal clock reference independent
of the external PHY. The loopback is cleared by ethqos_mac_finish_serdes()
via the mac_finish callback on subsequent link-up.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..dbd3b53b31c8 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,22 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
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
+	return stmmac_do_callback(priv, dma, reset, priv->ioaddr);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +967,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->fix_soc_reset = qcom_ethqos_dma_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)

-- 
2.34.1

