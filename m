Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487665;
	b=DPUebgH0CCmiSYTNUSfEQrjBvZtsN3CNSTG8836f1wXh9IxPumj45hYMvMGPzJ85tMFz
	 pG0qq+Zg9Qx2NdW5w12YAIEI9aFyrpbo2yzEKCj4nZ5Q8nBV4kUkMMKjVU3s97xnSyC4U
	 c3gFCdO1zwBkAQp0rW6woqWWrNAv1umu6biZfyz81m6UpQ3J3uB6hv8883/qz0LVAHvk2
	 GAQA/MWV9DefxXWSA7wpM2gdvcP0PP7y2lF4z1bOuFNAwsoxweysQgmXT3oNNIl/IFlHy
	 jdiPqNmWapXkl+LmTMd5h+QG/txYJUNQnOFiVVARnT9BVl4vVWU6EJSLL5agcMZSNAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487665;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
	b=3IuteQhJ5QuTVRddBsiC0JT5/8jgyrVQ7MjUnhTdN/cEVHJMrEVQ69iu+2dbhlAAOxCb
	 h1orbtnf9F5fditZoiQsYuFr2M3StSAGcyXcnN7ccCydabLGhgr73pLK1DDah+8PsQNML
	 7lFrJaJNaKyirXnwq3yCULkadG35gqUkbaV2BEPI4sIJwAu9OkDiEm+X4XPNh/nTwCc2r
	 7Bun2XthjWJ9ZS+k2yxUejojdXTPghL+6EAAOGr8VhUO21peTLysM/gqvAgQ0E/Y6oBtS
	 5dbH/hcGR/YtFFXbsSYfiv6cKVnBVbx1GvZrMmRo68ZXL7iXpQwqvr7ldkrdARbiKyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZYiJ4Pq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ALo5kjgs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68BCF606A326
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68BCF606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZYiJ4Pq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ALo5kjgs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH5VgDN1133179
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:07:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=; b=jZYiJ4Pq+fZoL6PR
	3krkQr1O+Gix2do1N32O380Ps72o2Ql5NMIK1nCu55rpw8LtTI3ELoajQOdX2VyQ
	QSpn6B0ILaUaVUDswY8UplxKOeuMoyhgDP3AqG1yioYwQ17tC3NtjHland3CetrZ
	qYAq2eC+UWpdMntUocx7CV1F9CkjTvc8PrXrwHtYMCNNl/BPtfSbsCcHdQos5CRu
	ubGwSr0XRwAlpNnho6TIuiRrUBkDB+Aa+eESV1OgZwPvviLKAlsxPCzYjVANZogN
	yMXsLJ14ccGDnoQ/pTjJnL7wXrk3RJ0plXkKKL6SnXSwfYqQhhYph5zugdhWS4zb
	fX+KrQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxr47a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:07:44 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53522770cso3827225ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797487663; x=1798092463; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=ALo5kjgspsxWLJKPU7hXetJ/DhXLdy4bycROQ+Iakx2RXVoj4XoJw+tvSsEZMy55Vo
         5ljfxdp6qHquJguoOy3p2dPS0CSFfrcbqP/UqO4U8mdSdjvqxy7NrLctfnTdtEEVPi3l
         3apmiXH/q1s1gMyvsa9cqp3TEZCrlx2qsmBkWvFIa0svR6seSskt6ppScyyhpBrCX+dC
         uVsREEnEyerD3aX27xFG66fQOtnjarzEUykjG7xXi/lb5viIk+rtaLI46BtlUGuEVd3j
         8kqF+Wf5lrRNCNclz5YXnn0qoxHwvEuNxvZxHxxDXbZp7TYFm2Lf76s/ABirJRZA+lyc
         VcEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487663; x=1798092463;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ntLtlUtjRLgAGQfPFbQAHagZBv/Y68SrqmK36Aa8iT0=;
        b=gLRabiZeMsNbhSLKjqCd2hb15o3fcx1wjPFi0Zv5sjrkf/r2Zem84xR/R1thuVXL1V
         I60ByuLbGfbvsSHdoo9Zh1GNqhuukLMl72/oYaIO+vOxNgQM8v7DCxZNXiX+sBn/zI4h
         Fkbity56mD/LG2eGJ3lhcq4DiIY+3/nhGNhmGQAX2rTGAqRlZibUaZ/mIQd6o9hx2apK
         IEX87tNVSHRFBZslihzBkq8oFcIWtcnKdP1FG2nrdnQukgCD7/d1/YhbPXZvmzTUdSPp
         GPJ7jVrjbFpoFfrXjx183ux4kNlLY3V9fq7zWzyRHEWPXlUe0C/ys7K8W/tgrE/d7Ger
         Pxjg==
X-Forwarded-Encrypted: i=1; AL+hErGxWPAufMnBp0pvdMxnLsW6QVEGe8F9caX3U3yaz8G5d18Ny50Wg6HDzNGaEGLD1lrr8S9Zq6AUKjVLOrel@vger.kernel.org
X-Gm-Message-State: AB4q+uGCpQMg9lW/GH0m0rrov1wyXzM7KI72EvnYVJCEJ8lLhMkK9Fd0
	UR/yU9UEcXqrZ4co8lG6+7D7f0tSxU9PLFvr29PWS5jnVNQrI9FPNSGmjO9q/cEzIdC0+fvz1i2
	vIPYxaZRJXw6rkjYDHt0R78WW8ZySCEAfhmPNyUnj6eNvdMrJRHpT/WjhzA9WzhQPRFVn
X-Gm-Gg: AZFdTZc/6JLiYvWp1DS7umfgScHcuNz6x8a395+5wO9RsC+/hXP1mNPP5Or7CZQt4a5
	JqCiMHeT0YC37cbGOoi9MTMmsZbPeas+AYz5MK+TmFpXhA0EHsrYFbj2LffhjddMG+gNCINm7Cm
	H2R1xmBfQcytsG+Z2O8CVR2K7CHHk7J0Mo69L3JcvxAw+nMMevI7wKHdmr9fQcAeOilvN5dRgph
	bTP32VFvpdD9ltv9WyuOvuZ79lEPU4yJpKilww+stLkD2/2UaF6ue3pBoT+/esllMW4mD6TU8Kq
	UhfkeruKhbCFoMloIIkFJbLLbJzRZnG1qUn34++U8QqiMJo41AQpoRpbcZUIkwQr+aYXHIS0mnY
	cfP93IMP3sS1uzKOfGxejlEEdR0yuVoQ1kX8fANuz0o2JD1OVAhiRYMFzJCDKo8V3DH+tUqfQ2/
	WMdgcVaazWzHFC7rZU
X-Received: by 2002:a17:903:44c5:b0:2f1:984f:5f18 with SMTP id d9443c01a7336-2f549271231mr6471455ad.49.1797487663351;
        Wed, 16 Dec 2026 22:07:43 -0800 (PST)
X-Received: by 2002:a17:903:44c5:b0:2f1:984f:5f18 with SMTP id d9443c01a7336-2f549271231mr6470985ad.49.1797487662655;
        Wed, 16 Dec 2026 22:07:42 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm60539045ad.45.2026.12.16.22.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:07:42 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:07:22 +0800
Subject: [PATCH v6 1/2] net: stmmac: dwmac-qcom-ethqos: fix DMA reset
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
Message-Id: <20261217-stmmac-safety-fixes-v6-1-faa1ed842f2e@oss.qualcomm.com>
References: <20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com>
In-Reply-To: <20261217-stmmac-safety-fixes-v6-0-faa1ed842f2e@oss.qualcomm.com>
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Serge Semin <fancer.lancer@gmail.com>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        bpf@vger.kernel.org, Hongmei Xu <hongmei.xu@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797487646; l=3907;
 i=hongmei.xu@oss.qualcomm.com; s=20261217; h=from:subject:message-id;
 bh=jl148LvMZbq4muGBWZT7y50pObcPYEa9kRMWzlo65bk=;
 b=GSTpsdkt59gKXxQ9kW7QAjuSJRU/PqRTVYeznsEkxfFOXTViCoGnCazLCh/15kpwrMpBsx0c3
 u/h4giw+PvMCXuAEuro+WdSoH4rv6BtqQPg1r6Jb/+jNLD62Ycak9pj
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=rqnNBxkrL56yI2aoxg/FO85i7+bfMvJ7L9H6/wWidic=
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b237c30 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=jfQH1lpeWI1w2M4j8u4A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: fPEjK1h_n1pozwHFb-1p0fJtJciHLka8
X-Proofpoint-GUID: fPEjK1h_n1pozwHFb-1p0fJtJciHLka8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfX0GKDf7JZol7p
 72qefXL40ZW9LxlwhCALBUQPXPgjhd7PG9fJcckjI3/VFLaZwLihoJ5ujaBJOscp0ACIWUi0Trr
 DJkHNmuahb2OsIrU8WlCv3uCKvp6/GfMZABMrl8t2+2uR6Q+CduoCoRVdbc7uKP4S0pE+MKKWS6
 cg2ajUASG2FQjKwHwWHYO84L7Hr9yAgpiIlKb949NMMEqyNSzbUuX18h8tYZMe5YOCehHUveuE6
 cJ1l2e+x0SI1UNKi7LzkhSguwqJvyOIBHyBQ8Uxlyw5rKDM9Bwcuds4uHmcXuxwkcZziUrN+Jxl
 t++SS4ofuFCqqZ+y3iID6ZvfwyYvCQ8+pIQVaIORT/B36mOzYFwwG0zEnd+2jLiXyvodRMd8F1Y
 yDK5tJ3aDlzqBJjOqxwrTYauA1kDx/ty45D2fi1BJy64X/EkmzjW9hDZRgfdS88hwbsQc1O3blm
 Gb2hwl2Hl+sn+RfIjhg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNCBTYWx0ZWRfXzW5G66GWyo2u
 Fg80LfoUbpwnXMXIHX1L/qVlSvrfprUmbb+OIOZt8mG/+7scXhBBESwn1M/ynUFszt1c/tRj30y
 K9OurwxvXFcXJtfePLOC5NHHVWZc1bY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170024

After a functional safety error (TXUES), stmmac_reset_subtask() performs
dev_close()/dev_open(). During dev_close(), serdes_powerdown() shuts down
the SerDes. When dev_open() calls stmmac_reset() shortly after
serdes_powerup(), the external PHY has not yet recovered its CDR lock,
so the GMAC4 RX clock domain has no clock and the DMA soft reset hangs.

Add a new pre_reset hook to plat_stmmacenet_data, and assign callback
in Qualcomm ETHQOS glue driver implementing pre-reset setup (SGMII loopback
and function clock enable), and performing the pre-reset check in
stmmac_reset() before the actual DMA reset in stmmac core.

Fixes: 3c466d6537b9 ("net: stmmac: qcom-ethqos: enable SGMII loopback during DMA reset on sa8775p-ride-r3")
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Co-developed-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c | 15 +++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.c              |  3 +++
 include/linux/stmmac.h                                  |  1 +
 3 files changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
index d24509a4b4d7..6596b5b9d74c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
@@ -632,6 +632,20 @@ static void ethqos_fix_mac_speed_sgmii(void *bsp_priv,
 	ethqos_pcs_set_inband(ethqos, interface == PHY_INTERFACE_MODE_SGMII);
 }
 
+/* QCOM GMAC4 DMA soft reset requires an internal clock reference (SGMII
+ * TX-to-RX loopback) when the external PHY clock is unavailable (e.g. after
+ * a safety error brings the link down). Without this loopback, the DMA
+ * reset bit never auto-clears and the reset times out.
+ */
+static void qcom_ethqos_dma_pre_reset(struct stmmac_priv *priv)
+{
+	struct plat_stmmacenet_data *plat = priv->plat;
+	struct qcom_ethqos *ethqos = plat->bsp_priv;
+
+	qcom_ethqos_set_sgmii_loopback(ethqos, true);
+	ethqos_set_func_clk_en(ethqos);
+}
+
 static int qcom_ethqos_serdes_powerup(struct net_device *ndev, void *priv)
 {
 	struct qcom_ethqos *ethqos = priv;
@@ -951,6 +965,7 @@ static int qcom_ethqos_probe(struct platform_device *pdev)
 		plat_dat->serdes_powerup = qcom_ethqos_serdes_powerup;
 		plat_dat->serdes_powerdown  = qcom_ethqos_serdes_powerdown;
 	}
+	plat_dat->pre_reset = qcom_ethqos_dma_pre_reset;
 
 	/* Enable TSO on queue0 and enable TBS on rest of the queues */
 	for (i = 1; i < plat_dat->tx_queues_to_use; i++)
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.c b/drivers/net/ethernet/stmicro/stmmac/hwif.c
index 8d26b43ab2a6..bfbbfa2aa0dc 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.c
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.c
@@ -102,6 +102,9 @@ int stmmac_reset(struct stmmac_priv *priv)
 	struct plat_stmmacenet_data *plat = priv->plat;
 	void __iomem *ioaddr = priv->ioaddr;
 
+	if (plat && plat->pre_reset)
+		plat->pre_reset(priv);
+
 	if (plat && plat->fix_soc_reset)
 		return plat->fix_soc_reset(priv);
 
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index 00be2df63d22..528da651ed7f 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -280,6 +280,7 @@ struct plat_stmmacenet_data {
 	void (*fix_mac_speed)(void *priv, phy_interface_t interface,
 			      int speed, unsigned int mode);
 	int (*fix_soc_reset)(struct stmmac_priv *priv);
+	void (*pre_reset)(struct stmmac_priv *priv);
 	int (*serdes_powerup)(struct net_device *ndev, void *priv);
 	void (*serdes_powerdown)(struct net_device *ndev, void *priv);
 	int (*mac_finish)(struct net_device *ndev,

-- 
2.34.1

