Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925776;
	b=jvwNGwTvbwUFdJaxKDEzridv2TSC1IAs6UJ36xswvMARa0GHzP3f9SIPBuhY4IVpU2dJ
	 RR/mCvjPiDU3NwqOOC7FcRobuPzE6RW25jRBbADHK9YfYyIRpTWYovZYCuTlPhe6LLV6a
	 snoRwt1Vk7OvwhPXZvYZ+OPn0WR4JDP+Mn4zKzSX7sw4lgGCUeN6WGL5P1s+RhPAdmU6U
	 OTsV0gzd5JiWzmhE064eOmdOFq2+Q7RxpvkOR71jgqP0She/fe/6splrmVc7UiIQKAL92
	 UcY/WJfmKUjOoVCp06D2p2ZsV/JIdHXyEWkj1I4w3H7AUN5I57VWa1tfKlsqNaCCT8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925776;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8tQdyeQUdNjce2MNLphxk6mWNmJ6DjtJk/9beZksZFo=;
	b=DXNxs05uJcNyhOb1i71zIQX6K7JcH3UaoZ0ec6gE+Rza9aKaK3LdSvs4H2908oVDLklD
	 A88hSGvKK+kVQmBSaxRnEHuUcg+fPGC67Lo1NlLyysF0BfCGpq/XWnk/5Bypsgz5rd9fH
	 Fs30xhHbHWZDFbfmIAQmLEb/qqf2WAa4pj/fX1aTekWUDVmUOL7WOM81LVvjk5oiYqIub
	 AK+JME82hcjv6euvSgLx+NR7pur1N35ygM7JoxTDcYuf/D6OC4nrbkz/slkMQr3pnW7ja
	 E7pmW7CyWj2Otcv5AXSKkakB/tLI5A4szcivjGosbBnQfg+RU/LrM4kmsvo2a244/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="duARkQe/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACCC2606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 07:49:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=duARkQe/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A5AF1F000D9;
	Tue, 22 Dec 2026 07:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797925776;
	bh=8tQdyeQUdNjce2MNLphxk6mWNmJ6DjtJk/9beZksZFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=duARkQe/xzg7dy+2m31NYnXjgSTCAyU3r+m7AufSmlht2ZibA5cq4CZYnB26dAc0Q
	 4IygFnGzVnpCinYEzoEQC6nIC+I8GLa7xQ2o+J44zkyf5gi6DPWzyY0a8YDQ7lvcBB
	 3I6yhzR8aT8CAFm5BDsMnna0zxik3zO8gjtkMjaf5n2GOf/MSwuONaHl/gpe+Pq1iR
	 a7oJH0bZ0ERNzZHk6Zl6v5+X7mYX4kP/PYDE85CKZq9RiBvsjE+j0Cbjn7q3HJDNJ4
	 l5UVKXo1Twe864OKQqh/mAvfMF/neA62tFlaEZ/Nb0nhLnc1iDTUCmP9ivo4Ium/aR
	 MrHGBfKVtw4zw==
Message-ID: <sashiko-outbox-283934@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] net: stmmac: add FuSa error detection and uevent
 reporting infrastructure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-1-bdf8ec3767a5@oss.qualcomm.com>
References: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
 <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-1-bdf8ec3767a5@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 07:49:35 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [High] net: stmmac: stmmac_fusa_reset() leaves netdev UP on open
  failure
- [High] net: stmmac: remote peer can flood and spoof FuSa uevents via
  RX errors
- [High] net: stmmac: stmmac_xdp_xmit() UAF/NULL deref during
  stmmac_fusa_reset()
- [Medium] net: stmmac: data race and false sharing on xstats in
  dwxgmac2_check_rx_err_status()
- [Medium] net: stmmac: stmmac_fusa_reset() omits MAC RX filter
  restoration
- [Medium] net: stmmac: unacknowledged Multi-MSI DMA error IRQs on XGMAC
- [Medium] net: stmmac: MTL error-drop offload demotion and unthrottled
  uevent work
- [Medium] net: stmmac: uncoordinated safety reset causes double reset
  with ethtool
- [Medium] net: stmmac: undocumented private FuSa uevent ABI bypasses
  devlink health
- [Medium] net: stmmac: per-packet check_rx_err_status() overhead on PTP
  RX descriptors
- [Medium] net: stmmac: txtimer re-arm race in stmmac_fusa_reset()
- [Medium] net: stmmac: missing MAX_SKB_FRAGS check in stmmac_rx() with
  XGMAC_FEF
- [Low] net: stmmac: dwxgmac2_dma_interrupt() handles latched TPS when
  TXSE is masked
- [Low] net: stmmac: unlocked STATUS/INT_EN reads in
  dwxgmac2_dma_interrupt() race TX start/stop
--

commit 802aac63315530753401481590eb3f7ce565489c
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: add FuSa error detection and uevent reporting infrastructure

This commit replaces the boolean return convention of
safety_feat_irq_status() with STMMAC_SAFETY_UNCORR and STMMAC_SAFETY_CORR
flags, adds an opt-in STMMAC_FLAG_HAS_ERROR_UEVENT path to report safety,
DMA, and XGMAC RX descriptor errors via a KOBJ_CHANGE uevent, and wires
stmmac_fusa_reset() as the ethtool .reset callback.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c b/drive=
rs/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
> index c9231948dc330..d2db8ce28b005 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_descs.c
> @@ -46,6 +46,39 @@ static int dwxgmac2_get_rx_status(struct stmmac_extra_=
stats *x,
>  	return good_frame;
>  }
> =20
> +static int dwxgmac2_check_rx_err_status(struct stmmac_extra_stats *x,
> +					struct dma_desc *p)
> +{
> +	unsigned int rdes3 =3D le32_to_cpu(p->des3);
> +
> +	if (unlikely(rdes3 & XGMAC_RDES3_CTXT))
> +		return good_frame;
> +
> +	if (likely(!((rdes3 & XGMAC_RDES3_ES) && (rdes3 & XGMAC_RDES3_LD))))
> +		return good_frame;
> +
> +	switch (FIELD_GET(XGMAC_RDES3_ET_LT, rdes3)) {
> +	case XGMAC_RDES3_CRC_ERR:
> +		x->rx_crc_errors++;
> +		if (x->rx_crc_errors % XGMAC_RX_ERR_THRESHOLD =3D=3D 0)
> +			return rx_pkt_error;
> +		break;
> +	case XGMAC_RDES3_IPHD_CSUM_ERR:
> +	case XGMAC_RDES3_IPPD_CSUM_ERR:
> +		x->ipc_csum_error++;
> +		if (x->ipc_csum_error % XGMAC_RX_ERR_THRESHOLD =3D=3D 0)
> +			return rx_pkt_error;
> +		break;
> +	case XGMAC_RDES3_OVERFLOW:
> +		x->rx_gmac_overflow++;
> +		if (x->rx_gmac_overflow % XGMAC_RX_ERR_THRESHOLD =3D=3D 0)
> +			return rx_pkt_error;
> +		break;
> +	}
> +
> +	return discard_frame;
> +}

[Severity: Medium]
Can concurrent multi-queue RX NAPI polls race on these shared priv->xstats
counters?

Both stmmac_rx() and stmmac_rx_zc() run per-queue NAPI polls concurrently
across CPUs and pass the shared &priv->xstats here without locking.  Plain
increments followed by a separate modulo check can lose counts or silently
miss a threshold trigger: if CPU0 increments rx_crc_errors from 15 to 16
and CPU1 increments it to 17 before CPU0 evaluates the modulo, both CPUs
see 17 % 16 !=3D 0 and neither returns rx_pkt_error.

Mutating device-wide priv->xstats on every errored descriptor also causes
cross-CPU cacheline bouncing (ipc_csum_error shares a 64-byte cacheline
with TX error counters) and exposes racy reads to stats readers.  Per-queue
counters or local per-poll batching with atomic aggregation would avoid
both issues.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c b/drivers=
/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> index 0a6e82a155c0e..74be396693e81 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_dma.c
> @@ -53,7 +53,13 @@ static void dwxgmac2_dma_init_chan(struct stmmac_priv =
*priv,
>  		value |=3D XGMAC_PBLx8;
> =20
>  	writel(value, ioaddr + XGMAC_DMA_CH_CONTROL(chan));
> -	writel(XGMAC_DMA_INT_DEFAULT_EN, ioaddr + XGMAC_DMA_CH_INT_EN(chan));
> +
> +	value =3D XGMAC_DMA_INT_DEFAULT_EN;
> +
> +	if (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT)
> +		value |=3D XGMAC_FBE;
> +
> +	writel(value, ioaddr + XGMAC_DMA_CH_INT_EN(chan));
>  }

[Severity: Medium]
Does unmasking XGMAC_FBE here (and XGMAC_TXSE in dwxgmac2_dma_start_tx())
cause an unacknowledged interrupt storm on Multi-MSI XGMAC platforms?

In Multi-MSI mode, dwxgmac2_dma_init() selects XGMAC_INTM_MODE1, which
routes abnormal DMA interrupts (AIS, FBE, TPS) to stmmac_mac_interrupt().
As noted in 686b5f47f8cc ("net: stmmac: Clear DMA errors for multi-channel
interrupts"), stmmac_mac_interrupt() only calls stmmac_dma_err_interrupt()
for DWMAC_CORE_GMAC4, and dwxgmac2_dma_interrupt() has no DMA_DIR_ERR mask
branch.

When FBE or TPS asserts on a Multi-MSI XGMAC device with
STMMAC_FLAG_HAS_ERROR_UEVENT enabled, XGMAC_DMA_CH_STATUS(chan) is never
cleared, leaving the common MAC interrupt stuck asserted while missing both
the uevent and error recovery.  Separately, stmmac_msi_intr_rx() discards
the tx_hard_error return from stmmac_napi_check() when XGMAC_FBE fires on
an RX channel.

[ ... ]

> @@ -181,6 +187,9 @@ static void dwxgmac2_dma_rx_mode(struct stmmac_priv *=
priv, void __iomem *ioaddr,
>  		writel(flow, ioaddr + XGMAC_MTL_RXQ_FLOW_CONTROL(channel));
>  	}
> =20
> +	if (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT)
> +		value |=3D XGMAC_DIS_TCP_EF | XGMAC_FEF;
> +
>  	writel(value, ioaddr + XGMAC_MTL_RXQ_OPMODE(channel));
>  }

[Severity: High]
Can an unauthenticated remote peer flood FuSa uevents and spoof hardware
safety faults once XGMAC_DIS_TCP_EF | XGMAC_FEF is set?

Forwarding bad-checksum and CRC-error frames into host DMA lets any remote
sender trigger rx_pkt_error every 16 packets with invalid TCP/UDP checksums
and no time-based rate limit.  Because queue_work() clears its pending bit
as soon as stmmac_uevent_task() starts, a wire-rate stream of small bad
packets continuously re-queues uevent_work, flooding netlink broadcasts,
starving priv->wq, and emitting SAFETY_EVENT=3DFUSA_ERROR events that
userspace cannot distinguish from internal ECC, DPP, or FBE hardware faults.

[Severity: Medium]
Can setting XGMAC_FEF here cause an out-of-bounds write past
skb_shinfo(skb)->frags[MAX_SKB_FRAGS] in stmmac_rx()?

dwxgmac2_core_init() programs XGMAC_CORE_INIT_RX with XGMAC_CONFIG_WD,
disabling the RX watchdog, so enabling XGMAC_FEF instructs MTL to forward
oversized errored frames to the RX DMA ring instead of dropping them in
hardware.  dwxgmac2_get_rx_status() returns rx_not_ls on every non-last
descriptor before XGMAC_RDES3_ES is visible on the last descriptor, and
stmmac_rx() appends fragments with skb_add_rx_frag() in the rx_not_ls loop
without checking skb_shinfo(skb)->nr_frags < MAX_SKB_FRAGS.

Any forwarded errored frame spanning more than MAX_SKB_FRAGS descriptors
corrupts memory past skb_shared_info before LD is reached to discard the
skb.

[Severity: Medium]
Does disabling hardware error-frame dropping here and queueing unthrottled
uevent_work on priv->wq hurt RX scalability and reset recovery?

Clearing hardware MTL drop offload via XGMAC_DIS_TCP_EF | XGMAC_FEF pushes
every CRC-error and checksum-error packet through DMA, RX descriptor
refills, and NAPI budget.  In addition, unthrottled queue_work() calls from
RX errors, stmmac_safety_feat_interrupt() (including recurring correctable
ECC events), and DMA TPS/FBE interrupts share the single-threaded priv->wq
with priv->service_task, causing sustained kworker churn and GFP_KERNEL
allocations in kobject_uevent_env() that can delay fatal-error resets.

[ ... ]

> @@ -268,6 +277,17 @@ static void dwxgmac2_dma_start_tx(struct stmmac_priv=
 *priv,
>  	value =3D readl(ioaddr + XGMAC_TX_CONFIG);
>  	value |=3D XGMAC_CONFIG_TE;
>  	writel(value, ioaddr + XGMAC_TX_CONFIG);
> +
> +	if (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT) {
> +		struct stmmac_channel *ch =3D &priv->channel[chan];
> +		unsigned long flags;
> +
> +		writel(XGMAC_TPS, ioaddr + XGMAC_DMA_CH_STATUS(chan));
> +		spin_lock_irqsave(&ch->lock, flags);
> +		value =3D readl(ioaddr + XGMAC_DMA_CH_INT_EN(chan));
> +		writel(value | XGMAC_TXSE, ioaddr + XGMAC_DMA_CH_INT_EN(chan));
> +		spin_unlock_irqrestore(&ch->lock, flags);
> +	}
>  }
> =20
>  static void dwxgmac2_dma_stop_tx(struct stmmac_priv *priv, void __iomem =
*ioaddr,
> @@ -275,6 +295,16 @@ static void dwxgmac2_dma_stop_tx(struct stmmac_priv =
*priv, void __iomem *ioaddr,
>  {
>  	u32 value;
> =20
> +	if (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT) {
> +		struct stmmac_channel *ch =3D &priv->channel[chan];
> +		unsigned long flags;
> +
> +		spin_lock_irqsave(&ch->lock, flags);
> +		value =3D readl(ioaddr + XGMAC_DMA_CH_INT_EN(chan));
> +		writel(value & ~XGMAC_TXSE, ioaddr + XGMAC_DMA_CH_INT_EN(chan));
> +		spin_unlock_irqrestore(&ch->lock, flags);
> +	}
> +
>  	value =3D readl(ioaddr + XGMAC_DMA_CH_TX_CONTROL(chan));

[Severity: Low]
Can unlocked reads of XGMAC_DMA_CH_STATUS and XGMAC_DMA_CH_INT_EN in
dwxgmac2_dma_interrupt() race with TX start/stop and lose a real TPS fault?

In single-IRQ mode (for example during AF_XDP pool reconfiguration, where
RX IRQs are re-enabled before TX starts), dwxgmac2_dma_start_tx() clears
sticky XGMAC_TPS outside ch->lock and then sets XGMAC_TXSE under ch->lock:

CPU0 (dwxgmac2_dma_start_tx)      CPU1 (dwxgmac2_dma_interrupt)
                                  readl(DMA_CH_STATUS) -> TPS=3D1, AIS=3D0
writel(TPS, DMA_CH_STATUS)
spin_lock_irqsave(&ch->lock)
writel(val | TXSE, DMA_CH_INT_EN)
spin_unlock_irqrestore(&ch->lock)
                                  readl(DMA_CH_INT_EN) -> TXSE=3D1
[real TPS fault asserts]
                                  writel(intr_en & intr_status,
                                         DMA_CH_STATUS)  <-- clears new TPS

Because AIS was 0 when CPU1 read STATUS, CPU1 skips TPS handling yet still
W1C-clears the newly asserted real TPS fault without counting it or
queueing uevent_work.  Conversely, if a real TPS fault races with
dwxgmac2_dma_stop_tx() clearing XGMAC_TXSE between CPU1's STATUS and INT_EN
reads, CPU1 sees TXSE=3D0 and silently drops the uevent.

[ ... ]

> @@ -331,10 +361,15 @@ static int dwxgmac2_dma_interrupt(struct stmmac_pri=
v *priv,
>  		}
>  		if (unlikely(intr_status & XGMAC_TPS)) {
>  			x->tx_process_stopped_irq++;
> +			if ((priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT) &&
> +			    (intr_en & XGMAC_TXSE))
> +				queue_work(priv->wq, &priv->uevent_work);
>  			ret |=3D tx_hard_error;
>  		}
>  		if (unlikely(intr_status & XGMAC_FBE)) {
>  			x->fatal_bus_error_irq++;
> +			if (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT)
> +				queue_work(priv->wq, &priv->uevent_work);
>  			ret |=3D tx_hard_error;
>  		}
>  	}

[Severity: Low]
Should the (intr_en & XGMAC_TXSE) check guard the entire XGMAC_TPS branch
rather than only queue_work()?

When TX DMA is intentionally stopped by dwxgmac2_dma_stop_tx(), XGMAC_TXSE
is cleared while hardware latches sticky XGMAC_TPS.  If another abnormal
interrupt on the same channel (such as XGMAC_FBE) asserts XGMAC_AIS, this
still increments x->tx_process_stopped_irq and sets tx_hard_error, and
because the W1C clear masks with intr_en, XGMAC_TPS stays latched and
repeats on every subsequent abnormal interrupt until TX restarts.

[ ... ]

> diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/=
net/ethernet/stmicro/stmmac/stmmac_main.c
> index 889e3975fe1c9..759a97ca08dea 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
> @@ -3153,7 +3153,13 @@ static bool stmmac_safety_feat_interrupt(struct st=
mmac_priv *priv)
> =20
>  	ret =3D stmmac_safety_feat_irq_status(priv, priv->dev,
>  			priv->ioaddr, priv->dma_cap.asp, &priv->sstats);
> -	if (ret && (ret !=3D -EINVAL)) {
> +	if (ret < 0)
> +		return false;
> +
> +	if (ret && (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT))
> +		queue_work(priv->wq, &priv->uevent_work);
> +
> +	if (ret & STMMAC_SAFETY_UNCORR) {
>  		stmmac_global_err(priv);
>  		return true;
>  	}

[Severity: Medium]
Does queueing uevent_work alongside stmmac_global_err() lead to a double
device reset when userspace reacts with ethtool --reset dedicated?

stmmac_global_err() sets STMMAC_RESET_REQUESTED and schedules
priv->service_task right behind priv->uevent_work, but the emitted
SAFETY_EVENT=3DFUSA_ERROR uevent does not tell userspace that a driver reset
is already pending.  When a safety monitor responds by invoking
stmmac_fusa_reset(), stmmac_fusa_reset() neither clears
STMMAC_RESET_REQUESTED nor coordinates with stmmac_reset_subtask(), so
stmmac_reset_subtask() performs a second full dev_close()/dev_open() reset
and extra link bounce once it acquires rtnl_lock().

[ ... ]

> @@ -4424,6 +4430,26 @@ static int stmmac_release(struct net_device *dev)
>  	return 0;
>  }
> =20
> +int stmmac_fusa_reset(struct net_device *dev, u32 *flags)
> +{
> +	int ret;
> +
> +	if (*flags !=3D ETH_RESET_DEDICATED)
> +		return -EOPNOTSUPP;
> +
> +	if (!netif_running(dev))
> +		return -ENETDOWN;
> +
> +	stmmac_release(dev);
> +	ret =3D stmmac_open(dev);
> +	if (ret)
> +		return ret;
> +
> +	*flags &=3D ~ETH_RESET_DEDICATED;
> +
> +	return 0;
> +}

[Severity: High]
If stmmac_open() fails here, does stmmac_fusa_reset() leave the net_device
UP with all driver resources already torn down?

Calling stmmac_release() directly bypasses dev_close(), so IFF_UP and
__LINK_STATE_START remain set even after IRQs, NAPI, DMA rings, PHY, and
runtime PM have been released.  If stmmac_open() then fails inside
__stmmac_open() after memcpy(&priv->dma_conf, dma_conf, ...), stmmac_open()
frees dma_conf without clearing the shallow copy in priv->dma_conf.

Any later interface down, unregister_netdev(), or retry reset runs
stmmac_release() a second time on torn-down state, causing double free /
use-after-free in free_dma_desc_resources(), double free_irq(), double
napi_disable(), and runtime PM refcount underflow.  Using dev_close() and
dev_open() (as stmmac_reset_subtask() does under rtnl_lock()) would keep
net_device state consistent.

[Severity: High]
Can concurrent XDP redirect traffic via stmmac_xdp_xmit() dereference freed
or NULL TX ring pointers during stmmac_fusa_reset()?

Because stmmac_fusa_reset() bypasses dev_close() and never sets
STMMAC_RESETING in priv->state, IFF_UP remains set while
__free_dma_tx_desc_resources() frees and NULLs the TX descriptor rings and
metadata arrays without holding nq->_xmit_lock:

CPU0 (stmmac_fusa_reset)          CPU1 (devmap XDP redirect)
stmmac_release()
  netif_tx_disable()
                                  xdp_ok_fwd_dev() sees IFF_UP
                                  stmmac_xdp_xmit()
                                    STMMAC_RESETING is 0
                                    __netif_tx_lock()
  free_dma_desc_resources()
    dma_free_coherent(dma_tx)
    tx_q->dma_tx =3D NULL
                                    stmmac_xdp_xmit_xdpf()
                                      writes tx_q->dma_tx  <-- UAF/NULL der=
ef

During stmmac_open(), __stmmac_open() can also reinitialize tx_q->txtimer
with hrtimer_setup() while stmmac_xdp_xmit() concurrently arms it.  Setting
STMMAC_RESETING and using dev_close()/dev_open() avoids this race.

[Severity: Medium]
Can live TX traffic re-arm tx_q->txtimer after __stmmac_release() cancels
it, causing stmmac_open() to overwrite an active enqueued hrtimer?

Because stmmac_fusa_reset() calls stmmac_release() directly without
deactivating TX queues first, __stmmac_release() runs hrtimer_cancel()
before netif_tx_disable(dev) drains concurrent stmmac_xmit() callers:

CPU0 (stmmac_xmit)                CPU1 (stmmac_fusa_reset)
__netif_tx_lock()
stmmac_tx_timer_arm()
  !napi_is_scheduled() is true
  !hrtimer_active() is true
                                  __stmmac_release()
                                    stmmac_disable_all_queues()
                                    hrtimer_cancel(&tx_q->txtimer)
                                    netif_tx_disable() [blocks on xmit_lock]
  hrtimer_start(&tx_q->txtimer)
__netif_tx_unlock()
                                  stmmac_open() -> __stmmac_open()
                                    memcpy(&priv->dma_conf, dma_conf, ...)
                                      <-- zeroes active enqueued hrtimer

Overwriting the enqueued struct hrtimer in place (and calling
hrtimer_setup() in stmmac_init_coalesce()) corrupts the per-CPU hrtimer
RB-tree.  Using dev_close()/dev_open() (or moving netif_tx_disable() before
stmmac_disable_all_queues() in __stmmac_release()) prevents the re-arm.

[Severity: Medium]
Does stmmac_fusa_reset() forget to restore hardware MAC RX filters after
stmmac_open()?

stmmac_hw_setup() issues a DMA software reset that clears the MAC filter
registers, multicast hash table, and secondary unicast address slots, then
only reprograms primary slot 0.  Unlike dev_open() or stmmac_change_mtu(),
stmmac_fusa_reset() never calls stmmac_set_rx_mode(dev), so promiscuous
mode, allmulti, multicast groups (including IPv6 solicited-node and PTP),
and secondary unicast addresses are silently dropped until an unrelated
ndo_set_rx_mode() event runs.

[ ... ]

> @@ -5805,6 +5832,13 @@ static int stmmac_rx_zc(struct stmmac_priv *priv, =
int limit, u32 queue)
>  							   status);
>  		}
> =20
> +		if (unlikely((status & discard_frame) &&
> +			     (priv->plat->flags & STMMAC_FLAG_HAS_ERROR_UEVENT))) {
> +			err_status =3D stmmac_check_rx_err_status(priv, &priv->xstats, p);
> +			if (unlikely(err_status =3D=3D rx_pkt_error))
> +				queue_work(priv->wq, &priv->uevent_work);
> +		}
> +

[Severity: Medium]
Does this add avoidable per-packet overhead on every error-free RX
timestamped packet in both stmmac_rx_zc() and stmmac_rx()?

When PTP RX hardware timestamping (priv->hwts_rx_en) is active, each
timestamped packet is followed by a context descriptor for which
rx_status() returns discard_frame.  Every error-free timestamped packet
therefore dereferences priv->plat->flags (the only access to priv->plat in
stmmac_rx_zc()), and on platforms with STMMAC_FLAG_HAS_ERROR_UEVENT set it
mispredicts the unlikely branch, executes an indirect check_rx_err_status
call, and re-reads p->des3 only to repeat the XGMAC_RDES3_CTXT check
already performed in dwxgmac2_get_rx_status().

Distinguishing context descriptors in enum rx_frame_status or decoding the
error class where rdes3 is already loaded in rx_status() would avoid this
hot-path cost.

[ ... ]

> @@ -7588,6 +7630,15 @@ static const struct net_device_ops stmmac_netdev_o=
ps =3D {
>  	.ndo_hwtstamp_set =3D stmmac_hwtstamp_set,
>  };
> =20
> +static void stmmac_uevent_task(struct work_struct *work)
> +{
> +	struct stmmac_priv *priv =3D container_of(work, struct stmmac_priv,
> +			uevent_work);
> +	char *envp[] =3D { "SAFETY_EVENT=3DFUSA_ERROR", NULL };
> +
> +	kobject_uevent_env(&priv->device->kobj, KOBJ_CHANGE, envp);
> +}

[Severity: Medium]
Should FuSa hardware error reporting use devlink health instead of an
undocumented, driver-private uevent ABI?

stmmac already registers a devlink instance in stmmac_register_devlink(),
which provides the standard devlink health reporter UAPI for asynchronous
hardware error reporting and diagnostics.  Emitting a bare
SAFETY_EVENT=3DFUSA_ERROR string on &priv->device->kobj introduces a
permanent undocumented ABI that carries no error class, severity, queue, or
net_device context, collapsing correctable ECC warnings, uncorrectable
safety faults, DMA FBE/TPS interrupts, and RX error counters into one
opaque event.

Also note that in this series only GMAC4 dwmac-qcom-ethqos (in commit
"net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent reporting") sets
STMMAC_FLAG_HAS_ERROR_UEVENT, leaving the new XGMAC reporting paths in
dwxgmac2_dma.c and dwxgmac2_descs.c without an in-tree user.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-stmmac_rep=
ort_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com?part=
=3D1
