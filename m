Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226930;
	b=5rkeecYVC8fiG8M6UQl+4/TJJ0B14LGNYNl8DhNTN1BP59nO3+QH+k7NBRQ68iZDfBy3
	 SpV5YElPvwuIbFordOxcIgvn6OkcKLIaQ/i1xQuDq4qmx0sd5RLTfZAjvf7tODWNkWZ2n
	 mX0fLHioN4A9OH5DHmZb0rPVpYfEPZVqIt6906SYlE5by0ttoFgoStGc4ATHT80OvIHSP
	 oX7KhhbTKYCnvgjd106axiyoTnG+Fmtzim34SmdfyfWP2YSU/TAbw+xqNt3KR2PmoiifZ
	 VyDmvChgNWKbMA9QffMMubEyNyuMC1nyPhEROcED5esjonZ5+AGLAHuJHz99AhcCUbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hNG6hjWucrbOokt2FCNUUfhcCIL3Njl5tg/8zuk6PQo=;
	b=wgby+IusMO4YdhFizZs3BxQgVla3Dci5FKaU3DLQ0zzM59PuS9UU+DXLH/A3R394/l97
	 yej4/sJGMzO/3K06HUZvmzylM+XLlawN8I4O+gbMGI86d/Ni+qt64ryu3HkF28++r821/
	 +XMNhxT8gM35eNG5npAUC3QCOHmf8hfnvz86jJ4yUnGAzPlMs7SSnrxLH+UyQQ9/M3Mdp
	 d5JRtY7XujWd0KrFIwM7hakq6pvW4XTaM1M5saR+L2NVdobax7Z40qAjSzpQ/RXjcXiKn
	 QuHnDHsAjGeSI34AOqtaFmZBQHGQhWGL+Euv3YXHuS29agy1E7rKmoO9YC8okcTV9Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uu7TMF+d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJHYkyxT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933A1606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933A1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Uu7TMF+d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dJHYkyxT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3f8Ch174476
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:42:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hNG6hjWucrbOokt2FCNUUfhcCIL3Njl5tg/8zuk6PQo=; b=Uu7TMF+diAotkuuq
	FrYHs0WOKoPpk4haTNVVLdzR7gDGVoKldkx1LVtAr+/Fh5HHhnPzA+V2LjNUZM/R
	6y0p7jS7MVq1lPe45/j8xYwCj981bO9Eh6aEqtwH1l3irrmMWjQuq1Nm+GNcRqdT
	ZjDKjtFXW24hpP2VAr4dPB/xTehZ9W64037eN0PCyK+3dGRkRSyM0+7/BRKEF0op
	ruBFwVnohYrY/0mb0D7jSqykR0eEkdR7RJLkmaWqoeR4eGMWlpCG6cbCJzEoYanC
	Ol4E/Ts4pkXWDqovswgX401SI3VhjHjULVegTKhiFnAu4pWujVuxFcdVaibDUBc/
	/tWXYA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkvgnd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:42:08 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so1648202b3a.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 21:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797226927; x=1797831727; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNG6hjWucrbOokt2FCNUUfhcCIL3Njl5tg/8zuk6PQo=;
        b=dJHYkyxTdCyuVWrOjGRnQK9vgnzICe4iayknM91+7ggw2srNrRJi2HGtOdl9QnxEH7
         Go0sJea5ZwoUH1fu29VZFOva+jcv9hby7G1E0Axjbr5nBY7PpPGj8WSaiuj1OzD9nKkT
         XW/lc0gJepC2qWQdjSITn3Ml9JmNddW5Gl87ya2vJ7wnYMMRQs95QHUB2O4BYqS5u3A8
         +Y3H7PJPrrshg3FiHD6Y/306qCQjkq0dyjIuInOGLqbZK9CvhY1rF5AeVK3DUVwZwoeG
         ULvfHs4XwCKsMulDwEL7NLzqj3mkA2Rzl7qsV/J6y2rrzUFzd0gGuKMrcSi9rE4bh0nk
         8dMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226927; x=1797831727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hNG6hjWucrbOokt2FCNUUfhcCIL3Njl5tg/8zuk6PQo=;
        b=xIERhvmaqSgQnVtQqVbIvL5JXJsTG6v7HSb474EQ/iyJ2BnKLvf1rr0iIs4CS9owik
         JSka6J7K4Hm2iM7UkUa8pF/vL4ij2X0kVwNPDbotoNO2B/wWc6vawc9Z1nStoJ+J4rtq
         2Ueru5pa69AXEvZ4Uspg8mXKMYhA4eDnlzglfU9ExbreX4rvIitnDNEWKQiUlcE42ffc
         jBlb7Hgr61Zn3CNPFKl83Dx0rMqTPGmmnLuegH4Ye9UbNvTNb8tLXteuEkv/FJ6WlIag
         RoVZ326OrS42OsjOWZ/7OsHD/j0xj5KKLljGYujVWPBbjlKmSqgTHhUZ/Gu/iHGRZTZF
         2wzw==
X-Forwarded-Encrypted: i=1; AL+hErFG7/7WATFtnuDZfFSnFskKpraKw0FMtLyfUB7YtUG+FMEST0tZ0xfqXXmP9ReSd2v5enaMwAQ+cYkn/Vf2@vger.kernel.org
X-Gm-Message-State: AB4q+uH6sSbDToTdxO6LGfoHxyeUzrSbHLXxZMWSho4+5EMAbV3sF93c
	Gp5Lt6EbvzI8QdMCaOsyn5SuSP3nHDl+e1Y/JmlNLvVFTIMrrI6Qcubzi/rvDc3BfNUABS41ErU
	K2V6LWY9OzvHXbfJpIw9T9XO6SC0d4kdAcNZDvmHA2tsU4YOkViUXZTg4xPfqoChDumtJ
X-Gm-Gg: AZFdTZfZBxlwkn+ecZ4WhEXsgoAZS2ZGeowL+EaYcZw9FPNMIktzxsktBOd2rh2F1aB
	25tYJsT1bxKQ4ZozIh636MVR9EA+i4I98eVEGA//BZtf0y6jHQpBVNPa8VQjsSTHcSsO8jrZ1eI
	iIdbK+pnny5COkoJWFXASRCm6pj3PZ6bp6U1Du81+Usj6Ny8tKItCH7apIexfjxyip/faSp0V6T
	7B/gbyyv88yduDI/5JU/Yrmr9cUyE7e+qyFl/cYJKvYACigiOBTbtAFbnNwgEH6AqF8UXi/AFLN
	hgdyOQqOVYEFd2ZaE86/fFiB5l/3tjQ8hgYuV2I4ODp3Uu1tQppf5b5x43ftP8Ds8qThygaHAxj
	vx6WFdxXUGaJxWUSFBg1uBHQ17kfY7aLre6tUFEneT94dEVQOwmN9QIDJ2oxyOMQ+M2dFOKm6YP
	3ISiwG/w==
X-Received: by 2002:a05:6a00:2e99:b0:8b5:a10a:a3ea with SMTP id d2e1a72fcca58-8e985c6a3cbmr4029712b3a.50.1797226927103;
        Sun, 13 Dec 2026 21:42:07 -0800 (PST)
X-Received: by 2002:a05:6a00:2e99:b0:8b5:a10a:a3ea with SMTP id d2e1a72fcca58-8e985c6a3cbmr4029689b3a.50.1797226926501;
        Sun, 13 Dec 2026 21:42:06 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea45646ac4sm2497786b3a.45.2026.12.13.21.42.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:42:06 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:41:45 +0800
Subject: [PATCH net v4 2/2] net: stmmac: fix MAC safety IRQ storm before
 handler registration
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
Message-Id: <20261214-safety_fix-v4-2-46e0555123c9@oss.qualcomm.com>
References: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
In-Reply-To: <20261214-safety_fix-v4-0-46e0555123c9@oss.qualcomm.com>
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
        Russell King <linux@armlinux.org.uk>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>, Andrew Lunn <andrew@lunn.ch>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797226909; l=18576;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=MQA8qGzICalGprNrOMBMZfKQBHbQlxxj7vccTCl6K5s=;
 b=9Bkm4EGea9dfdCCpTNT/5Lti4KbCMLTdkT3kH8r4howXKOvyZvVxIN8Cmx9zd1JLMgHgzl8JU
 Y7kHryoh4MzCABxEdhuDtfXs6/vZ/nBvKGZrqiJW63J0dTwULppByye
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX987zsctM1D+Z
 4EXCiRq9N7tny8V5X7GFCIeIcPvq4EKvP7YxCLpaT0FoVxNhsE9nQFlQi45pDz5l4mS/JF1w1//
 Y6MGWxFdhRHLl7HQWSJee7El4CfAW1k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX0wQ6THtf9dJ6
 wIv4hRlvGPT2y4+TX5UoPgNN6M8NZv8Wq6zR7+iyI7IZnh9hFdACsqe8oFuIVE4aCxMl55u2VvT
 GLHEPm3vJn7hu5nod2JF3qWEZqWsjxfRMt7TWKfmR1dAoCvteLhLf7OumQCOCqnUqAaCAF+UBWE
 0x+FVtvPdWr44+W2I7GM2pxxcZm6mE5atQVURgAsFTBPtNoV+97tG+G8NDC61XI4OVsespvFO2N
 n/sQj7oIFsMxC4khFEZ6kKPDUactnD4s6y6/DyfuUgPesrX4eB2Tyw0OwFWicBBtwyuNsCQelAN
 uzBr+OlYMlh8vzdVfqnOS0a/d1L0sb7uiuWtORhtUAmP/sIjV9Vocur8kXEGXfoSVt/RTPPDasW
 ky/rqCTvbGHovK2DEKMyuC1i47aCK1UuOBqTxWRbcx6AfJ94l7745yMIBd8xJo81Uv1fzjqEOWz
 RfpbjmXj7xqmB9e7TCQ==
X-Proofpoint-GUID: VzecuvC7IRDUfra6OuqUXr8ednDA2nBy
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1f81b0 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Oduz-IOFXQYFhdkVkCkA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: VzecuvC7IRDUfra6OuqUXr8ednDA2nBy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140022

MAC fault HW interrupt is enabled by default at power-on. Stale status
accumulated during boot asserts the HW interrupt line before the handler
is registered. When the safety IRQ is registered in stmmac_open() on
ifconfig up, the IRQ fires immediately. On a PREEMPT_RT system, ifconfig
is preempted continuously, leading to RCU stalls and a watchdog crash.

Rework dwxgmac3_safety_feat_config() and dwmac5_safety_feat_config() to
mask all FuSa interrupt enables and drain stale status registers when
called with a zeroed safety_cfg. Add such a call in stmmac_hw_setup() to
ensure HW safety interrupts are disabled before request_irq(). Called
with NULL still means enable all.

Rework stmmac_safety_feat_configuration() to accept a boolean enable
parameter. Call it with false in stmmac_hw_setup() to drain and suppress
safety interrupts before the safety IRQ handler is registered, and with
true in stmmac_mac_link_up() to re-enable safety features after link is
established. Also call it with false in stmmac_mac_link_down() to
suppress safety interrupts during link-down/up cycles.

Several functional changes:
- dwxgmac3_handle_mac_err() now checks XGMAC_RCWE in XGMAC_MAC_CSR_SW_CTRL
  before writing back XGMAC_MAC_DPP_FSM_INT_STATUS
- struct stmmac_safety_feature_cfg gains mrxfee, dwxgmac2.h adds
  XGMAC_MTL_ECC_CONTROL_RXFED and XGMAC_RXFCEIE, and dwxgmac3_mtl_errors[]
  exposes a new RXFCES ethtool -S counter.
- stmmac_safety_feat_configuration() downgrades netdev_info() logs to
  netdev_dbg() to avoid log spam on every link down/up cycle.
- to avoid race between safety status registers draining with the hardirq
  safety reading, add an IRQ-safe spinlock to serialize these register
  accesses.
- reordering phylink_start() and stmmac_vlan_restore() after
  stmmac_request_irq() in __stmmac_open() and removing phylink_stop() from
  irq_error: (consequence of the reorder)
- early return in stmmac_safety_feat_interrupt() when !dma_cap.asp

Fixes: 5c2215167d12 ("net: stmmac: Add driver support for common safety IRQ")
Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac5.c       |  39 ++++++-
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  10 ++
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 119 ++++++++++++++++++---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       |   2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  |  73 ++++++++-----
 include/linux/stmmac.h                             |   1 +
 6 files changed, 201 insertions(+), 43 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
index 37e70b82c8b5..79114ec86432 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac5.c
@@ -204,8 +204,45 @@ int dwmac5_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (!asp)
 		return -EINVAL;
 
-	if (!safety_feat_cfg)
+	if (safety_feat_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + DMA_ECC_INT_ENABLE);
+
+		value = readl(ioaddr + MTL_ECC_CONTROL);
+		value &= ~(TSOEE | MRXPEE | MESTEE | MRXEE | MTXEE);
+		writel(value, ioaddr + MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + DMA_ECC_INT_STATUS);
+
+		/* 2. Disable FSM parity/timeout and DPP */
+		if (asp > 0x1) {
+			value = readl(ioaddr + MAC_FSM_CONTROL);
+			value &= ~(PRTYEN | TMOUTEN);
+			writel(value, ioaddr + MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + MTL_DPP_CONTROL);
+			value &= ~(EPSI | EDPP);
+			writel(value, ioaddr + MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + MAC_DPP_FSM_INT_STATUS);
+			writel(value, ioaddr + MAC_DPP_FSM_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_feat_cfg->tsoee && !safety_feat_cfg->mestee &&
+		    !safety_feat_cfg->mrxee && !safety_feat_cfg->mtxee &&
+		    !safety_feat_cfg->mrxpee && !safety_feat_cfg->prtyen &&
+		    !safety_feat_cfg->tmouten && !safety_feat_cfg->edpp &&
+		    !safety_feat_cfg->epsi)
+			return 0;
+	} else {
 		safety_feat_cfg = &all_safety_feats;
+	}
 
 	/* 1. Enable Safety Features */
 	value = readl(ioaddr + MTL_ECC_CONTROL);
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 1fd501728b18..36f16976abe5 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -277,10 +277,20 @@
 #define XGMAC_ADDR			GENMASK(9, 0)
 #define XGMAC_MTL_RXP_IACC_DATA		0x000010b4
 #define XGMAC_MTL_ECC_CONTROL		0x000010c0
+#define XGMAC_MTL_ECC_CONTROL_MTXED	BIT(0)   /* MTL Tx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXED	BIT(1)   /* MTL Rx FIFO ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MGCLED	BIT(2)   /* MTL GCL ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_MRXPED	BIT(3)   /* MTL Rx Parser ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_TSOED	BIT(4)   /* TSO Memory ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_HDMAED	BIT(6)   /* HDMA ECC Checker Disable */
+#define XGMAC_MTL_ECC_CONTROL_RXFED	BIT(16)  /* MAC RXF Memory ECC Checker Disable */
+#define XGMAC_MAC_CSR_SW_CTRL		0x00000290
+#define XGMAC_RCWE			BIT(0)
 #define XGMAC_MTL_SAFETY_INT_STATUS	0x000010c4
 #define XGMAC_MEUIS			BIT(1)
 #define XGMAC_MECIS			BIT(0)
 #define XGMAC_MTL_ECC_INT_ENABLE	0x000010c8
+#define XGMAC_RXFCEIE			BIT(16)
 #define XGMAC_RPCEIE			BIT(12)
 #define XGMAC_ECEIE			BIT(8)
 #define XGMAC_RXCEIE			BIT(4)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d5bcbd6dfadf..0c363fff4f0a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -687,10 +687,12 @@ static void dwxgmac3_handle_mac_err(struct net_device *ndev,
 				    void __iomem *ioaddr, bool correctable,
 				    struct stmmac_safety_stats *stats)
 {
+	bool w1c = !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
 	u32 value;
 
 	value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
-	writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+	if (w1c)
+		writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
 
 	dwxgmac3_log_error(ndev, value, correctable, "MAC",
 			   dwxgmac3_mac_errors, STAT_OFF(mac_errors), stats);
@@ -713,7 +715,7 @@ static const struct dwxgmac3_error_desc dwxgmac3_mtl_errors[32]= {
 	{ true, "RPAMS", "MTL RX Parser Memory Address Mismatch Error" },
 	{ true, "RPUES", "MTL RX Parser Memory Error" },
 	{ false, "UNKNOWN", "Unknown Error" }, /* 15 */
-	{ false, "UNKNOWN", "Unknown Error" }, /* 16 */
+	{ true, "RXFCES", "MAC RXF Memory Correctable Error" }, /* 16 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 17 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 18 */
 	{ false, "UNKNOWN", "Unknown Error" }, /* 19 */
@@ -841,26 +843,107 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 			    struct stmmac_safety_feature_cfg *safety_cfg,
 			    unsigned int csr_clk_mhz)
 {
+	/* all_safety_feats is used when safety_cfg is NULL (enable everything) */
+	struct stmmac_safety_feature_cfg all_safety_feats = {
+		.mrxfee = 1,
+		.tsoee = 1,
+		.mrxpee = 1,
+		.mestee = 1,
+		.mrxee = 1,
+		.mtxee = 1,
+		.epsi = 1,
+		.edpp = 1,
+		.prtyen = 1,
+		.tmouten = 1,
+	};
 	u32 value;
 
 	if (!asp)
 		return -EINVAL;
 
-	/* 1. Enable Safety Features */
-	writel(0x0, ioaddr + XGMAC_MTL_ECC_CONTROL);
+	if (safety_cfg) {
+		/* 1. Disable and drain ECC interrupt sources */
+		writel(0x0, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
+		writel(0x0, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
+		writel(XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+		       XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+		       XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_HDMAED |
+		       XGMAC_MTL_ECC_CONTROL_RXFED, ioaddr + XGMAC_MTL_ECC_CONTROL);
+
+		value = readl(ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_MTL_ECC_INT_STATUS);
+
+		value = readl(ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+		writel(value, ioaddr + XGMAC_DMA_ECC_INT_STATUS);
+
+		/* 2. Disable and drain FSM/DPP interrupt sources */
+		if (asp != 0x4) {
+			bool w1c = !!(readl(ioaddr + XGMAC_MAC_CSR_SW_CTRL) & XGMAC_RCWE);
+
+			value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
+			value &= ~(XGMAC_PRTYEN | XGMAC_TMOUTEN);
+			writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
+			value |= XGMAC_DPP_DISABLE;
+			writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
+
+			value = readl(ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+			if (w1c)
+				writel(value, ioaddr + XGMAC_MAC_DPP_FSM_INT_STATUS);
+
+			value = readl(ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+			writel(value, ioaddr + XGMAC_DMA_DPP_INT_STATUS);
+		}
+
+		/* All-zero cfg: disable-only path, return without re-enabling */
+		if (!safety_cfg->mrxfee && !safety_cfg->tsoee &&
+		    !safety_cfg->mrxpee && !safety_cfg->mestee &&
+		    !safety_cfg->mrxee && !safety_cfg->mtxee &&
+		    !safety_cfg->prtyen && !safety_cfg->tmouten &&
+		    !safety_cfg->edpp && !safety_cfg->epsi)
+			return 0;
+	} else {
+		safety_cfg = &all_safety_feats;
+	}
 
-	/* 2. Enable MTL Safety Interrupts */
+	/* 3. Enable ECC control based on safety_cfg */
+	value = XGMAC_MTL_ECC_CONTROL_MTXED | XGMAC_MTL_ECC_CONTROL_MRXED |
+		XGMAC_MTL_ECC_CONTROL_MGCLED | XGMAC_MTL_ECC_CONTROL_MRXPED |
+		XGMAC_MTL_ECC_CONTROL_TSOED | XGMAC_MTL_ECC_CONTROL_RXFED;
+	if (safety_cfg->mtxee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MTXED;
+	if (safety_cfg->mrxee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MRXED;
+	if (safety_cfg->mestee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MGCLED;
+	if (safety_cfg->mrxpee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_MRXPED;
+	if (safety_cfg->tsoee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_TSOED;
+	if (safety_cfg->mrxfee)
+		value &= ~XGMAC_MTL_ECC_CONTROL_RXFED;
+	writel(value, ioaddr + XGMAC_MTL_ECC_CONTROL);
+
+	/* 4. Enable MTL Safety Interrupts */
 	value = readl(ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
-	value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
-	value |= XGMAC_ECEIE; /* EST Memory Correctable Error */
-	value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
-	value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
+	if (safety_cfg->mrxfee)
+		value |= XGMAC_RXFCEIE; /* RXF Memory Correctable Error */
+	if (safety_cfg->mrxpee)
+		value |= XGMAC_RPCEIE; /* RX Parser Memory Correctable Error */
+	if (safety_cfg->mestee)
+		value |= XGMAC_ECEIE;  /* EST Memory Correctable Error */
+	if (safety_cfg->mrxee)
+		value |= XGMAC_RXCEIE; /* RX Memory Correctable Error */
+	if (safety_cfg->mtxee)
+		value |= XGMAC_TXCEIE; /* TX Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_MTL_ECC_INT_ENABLE);
 
-	/* 3. Enable DMA Safety Interrupts */
+	/* 5. Enable DMA Safety Interrupts */
 	value = readl(ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 	value |= XGMAC_DCEIE; /* Descriptor Cache Memory Correctable Error */
-	value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
+	if (safety_cfg->tsoee)
+		value |= XGMAC_TCEIE; /* TSO Memory Correctable Error */
 	writel(value, ioaddr + XGMAC_DMA_ECC_INT_ENABLE);
 
 	/* 0x4: Only ECC Protection for External Memory feature is
@@ -869,10 +952,12 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 	if (asp == 0x4)
 		return 0;
 
-	/* 4. Enable Parity and Timeout for FSM */
+	/* 6. Enable Parity and Timeout for FSM */
 	value = readl(ioaddr + XGMAC_MAC_FSM_CONTROL);
-	value |= XGMAC_PRTYEN; /* FSM Parity Feature */
-	value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
+	if (safety_cfg->prtyen)
+		value |= XGMAC_PRTYEN; /* FSM Parity Feature */
+	if (safety_cfg->tmouten)
+		value |= XGMAC_TMOUTEN; /* FSM Timeout Feature */
 	writel(value, ioaddr + XGMAC_MAC_FSM_CONTROL);
 
 	/* Program the FSM active timer so the timeout checker actually fires.
@@ -889,10 +974,10 @@ dwxgmac3_safety_feat_config(void __iomem *ioaddr, unsigned int asp,
 		writel(value, ioaddr + XGMAC_MAC_FSM_ACT_TIMER);
 	}
 
-	/* 5. Enable Data Path Parity Protection */
+	/* 7. Enable Data Path Parity Protection */
 	value = readl(ioaddr + XGMAC_MTL_DPP_CONTROL);
-	/* already enabled by default, explicit enable it again */
-	value &= ~XGMAC_DPP_DISABLE;
+	if (safety_cfg->edpp)
+		value &= ~XGMAC_DPP_DISABLE;
 	writel(value, ioaddr + XGMAC_MTL_DPP_CONTROL);
 
 	return 0;
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index fcc395321816..64c509b0952b 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -362,6 +362,8 @@ struct stmmac_priv {
 	unsigned long active_vlans[BITS_TO_LONGS(VLAN_N_VID)];
 	unsigned int num_svlans;
 	int sfty_irq;
+	/* protect safety register reads/writes */
+	spinlock_t safety_lock;
 	struct stmmac_msi *msi;
 
 #ifdef CONFIG_DEBUG_FS
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 15a3fa41879c..8ee35a3b0c7a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1086,11 +1086,43 @@ static int stmmac_mac_finish(struct phylink_config *config, unsigned int mode,
 	return 0;
 }
 
+static void stmmac_safety_feat_configuration(struct stmmac_priv *priv, bool en)
+{
+	unsigned int csr_clk_mhz = 0;
+	unsigned long flags;
+
+	if (priv->dma_cap.asp) {
+		if (en) {
+			netdev_dbg(priv->dev, "Enabling Safety Features\n");
+			if (priv->plat->stmmac_clk)
+				csr_clk_mhz = clk_get_rate(priv->plat->stmmac_clk) /
+						  1000000;
+			spin_lock_irqsave(&priv->safety_lock, flags);
+			stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
+						  priv->plat->safety_feat_cfg,
+						  csr_clk_mhz);
+			spin_unlock_irqrestore(&priv->safety_lock, flags);
+		} else {
+			struct stmmac_safety_feature_cfg disable_cfg = {};
+
+			netdev_dbg(priv->dev, "Disabling Safety Features\n");
+			spin_lock_irqsave(&priv->safety_lock, flags);
+			stmmac_safety_feat_config(priv, priv->ioaddr,
+						  priv->dma_cap.asp, &disable_cfg, csr_clk_mhz);
+			spin_unlock_irqrestore(&priv->safety_lock, flags);
+		}
+	} else {
+		netdev_dbg(priv->dev, "No Safety Features support found\n");
+	}
+}
+
 static void stmmac_mac_link_down(struct phylink_config *config,
 				 unsigned int mode, phy_interface_t interface)
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
 
+	stmmac_safety_feat_configuration(priv, false);
+
 	stmmac_mac_set(priv, priv->ioaddr, false);
 	if (priv->dma_cap.eee)
 		stmmac_set_eee_pls(priv, priv->hw, false);
@@ -1200,6 +1232,8 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 
 	if (priv->plat->flags & STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY)
 		stmmac_hwtstamp_correct_latency(priv, priv);
+
+	stmmac_safety_feat_configuration(priv, true);
 }
 
 static void stmmac_mac_disable_tx_lpi(struct phylink_config *config)
@@ -3152,8 +3186,13 @@ static bool stmmac_safety_feat_interrupt(struct stmmac_priv *priv)
 {
 	int ret;
 
+	if (!priv->dma_cap.asp)
+		return false;
+
+	spin_lock(&priv->safety_lock);
 	ret = stmmac_safety_feat_irq_status(priv, priv->dev,
 			priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
+	spin_unlock(&priv->safety_lock);
 	if (ret && (ret != -EINVAL)) {
 		stmmac_global_err(priv);
 		return true;
@@ -3708,23 +3747,6 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 		stmmac_mac_config_rss(priv);
 }
 
-static void stmmac_safety_feat_configuration(struct stmmac_priv *priv)
-{
-	unsigned int csr_clk_mhz = 0;
-
-	if (priv->dma_cap.asp) {
-		netdev_info(priv->dev, "Enabling Safety Features\n");
-		if (priv->plat->stmmac_clk)
-			csr_clk_mhz = clk_get_rate(priv->plat->stmmac_clk) /
-				      1000000;
-		stmmac_safety_feat_config(priv, priv->ioaddr, priv->dma_cap.asp,
-					  priv->plat->safety_feat_cfg,
-					  csr_clk_mhz);
-	} else {
-		netdev_info(priv->dev, "No Safety Features support found\n");
-	}
-}
-
 /* STM32MP25xx (dwmac v5.3) states "Do not enable time-based scheduling for
  * channels on which the TSO feature is enabled." If we have a skb for a
  * channel which has TBS enabled, fall back to software GSO.
@@ -3796,8 +3818,10 @@ static int stmmac_hw_setup(struct net_device *dev)
 			return ret;
 	}
 
-	/* Initialize Safety Features */
-	stmmac_safety_feat_configuration(priv);
+	/* Disable and drain FuSa HW before IRQ registration to prevent
+	 * a default-enabled safety IRQ storm during request_irq().
+	 */
+	stmmac_safety_feat_configuration(priv, false);
 
 	ret = stmmac_rx_ipc(priv, priv->hw);
 	if (!ret) {
@@ -4288,14 +4312,14 @@ static int __stmmac_open(struct net_device *dev,
 
 	stmmac_init_coalesce(priv);
 
-	phylink_start(priv->phylink);
-
-	stmmac_vlan_restore(priv);
-
 	ret = stmmac_request_irq(dev);
 	if (ret)
 		goto irq_error;
 
+	phylink_start(priv->phylink);
+
+	stmmac_vlan_restore(priv);
+
 	stmmac_enable_all_queues(priv);
 	netif_tx_start_all_queues(priv->dev);
 	stmmac_enable_all_dma_irq(priv);
@@ -4303,8 +4327,6 @@ static int __stmmac_open(struct net_device *dev,
 	return 0;
 
 irq_error:
-	phylink_stop(priv->phylink);
-
 	stmmac_stop_all_dma(priv);
 
 	for (chan = 0; chan < priv->plat->tx_queues_to_use; chan++)
@@ -8144,6 +8166,7 @@ static int __stmmac_dvr_probe(struct device *device,
 	priv->dev->irq = res->irq;
 	priv->wol_irq = res->wol_irq;
 	priv->sfty_irq = res->sfty_irq;
+	spin_lock_init(&priv->safety_lock);
 
 	/* Default xmit qdisc configuration */
 	for (i = 0; i < ARRAY_SIZE(priv->plat->tx_queues_cfg); i++) {
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index d01ab35bc712..63f82a8c2537 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -159,6 +159,7 @@ struct stmmac_txq_cfg {
 };
 
 struct stmmac_safety_feature_cfg {
+	u32 mrxfee;
 	u32 tsoee;
 	u32 mrxpee;
 	u32 mestee;

-- 
2.34.1

