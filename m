Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925777;
	b=TcO0YOuk7VJ438iB85BXuJKDlb/SmQC1PFbofs6yFWllUxlvqSQPxF+l/utXr8Jpoo+r
	 6vErKbXj1Ckfb0UDb9M9wrTYQqtOvFMXi+u8GMX5abAv0Y926RQ3iDOsnYFpj4frnzwXo
	 DrVM5XmC6bsfRk3wb4QfHS8jiPycMreJLPoA41Cy+uuKd3pZ/S5/ph8pD/J3hcDAt8TXK
	 dv5kNyzkpKOF8K+9YQ82170o7DK0KSbKU53veUgdzjpFfTxK9FgOnFy91AqOOm3piv+M3
	 Go/D51p1jczJtUkYA6k0Vk3XEC6DRDU9EQga3dnJ8HLjKVCOGi/iAkd+W4Agw6v/ytQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925777;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MrLIzwPJkzJoSpRDhNLml+DBkssV/eyZDIjZm78O1yc=;
	b=0dVr2y0d+noDDztwUWOS+syYVSZjDqNU2T1AOZFnMXYwVKVp418ofQAZpbir2mB91F1/
	 hETTjJgPwnBIOoqq4BMQ6hqMcnzT+FjPjaPD9KsSEvXFThSf9Zw3t1UND4t4XVcXa+jHm
	 3HRGxaUcR6fUgfKiQ6i1xg1umD62VbEBNoP2eF1gmSjI5GjOTcLjydhqTMfDCnxdAgOKn
	 lK9i6ZpxPeaexB2NmCpW67yz5bGf4UOdH9Dx4V486H7oDjWq1jfRUksJNHkOScQtPx0q5
	 lzRE2ZM2S7WVH7jrzs/YU/yHDe0EzpAFPGE0BceIOtmxcXnnC9Kk5wHdqtQOCR6ooow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhhOw1CO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555F7606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 07:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QhhOw1CO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8FAA1F000D9;
	Tue, 22 Dec 2026 07:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797925777;
	bh=MrLIzwPJkzJoSpRDhNLml+DBkssV/eyZDIjZm78O1yc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QhhOw1COyu0DNrLYKqW+NerSb9UYhqdSnOMj6LfXctwhz1OqAXe1+ws23AqE8Lya4
	 q1m1Xv5LPDVwnYtWFutV7bW+m0rr3bCCEJsJ9CpdDTJ8JgQQnjikfk9Vpb7nzFvcyV
	 P+dSQt8IaXS69yk3Dz4MUaD1aD3mvvpzgyfaRzq/QZhhaElnGp2+exw28nWh2oqOD7
	 3utukBinQ8QZzn4eU9EFV+/6mFk/wFV41lbZivs8XDgZ+/1x2mRN3eJCBFntv/5zyD
	 IJXi2yYOe7ztwz9Bjesem2JjVZbE38MBmiDJ1W/C8S5kNd0Or7FpagYWC1Wd/fnBjE
	 lnEOjAE9y6DsQ==
Message-ID: <sashiko-outbox-283935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent
 reporting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-2-bdf8ec3767a5@oss.qualcomm.com>
References: <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com>
 <20261221-stmmac_report_fusa_via_uevent_ethtool_reset-v1-2-bdf8ec3767a5@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 07:49:36 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] net: stmmac: stmmac_fusa_reset() leaves IFF_UP set on
  stmmac_open() failure
- [Medium] net: stmmac: dwmac-qcom-ethqos: undocumented opaque
  SAFETY_EVENT uevent ABI
- [Medium] net: stmmac: unratelimited uevent storm on repeated
  correctable safety IRQs
- [Low] net: stmmac: conflated STMMAC_FLAG_HAS_ERROR_UEVENT leaves dead
  XGMAC paths
--

commit f45cc6700c4ebabf829f55342f3d5b0202ab72b6
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

net: stmmac: dwmac-qcom-ethqos: enable FuSa uevent reporting

This commit sets STMMAC_FLAG_HAS_ERROR_UEVENT in qcom_ethqos_probe() when
a safety IRQ is present, enabling the FuSa uevent reporting path on
Qualcomm ethqos platforms.

> diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c b/dr=
ivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> index d24509a4b4d7f..061991e9cf73b 100644
> --- a/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> +++ b/drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
> @@ -951,6 +951,8 @@ static int qcom_ethqos_probe(struct platform_device *=
pdev)
>  		plat_dat->serdes_powerup =3D qcom_ethqos_serdes_powerup;
>  		plat_dat->serdes_powerdown  =3D qcom_ethqos_serdes_powerdown;
>  	}
> +	if (stmmac_res.sfty_irq > 0)
> +		plat_dat->flags |=3D STMMAC_FLAG_HAS_ERROR_UEVENT;
> =20
>  	/* Enable TSO on queue0 and enable TBS on rest of the queues */
>  	for (i =3D 1; i < plat_dat->tx_queues_to_use; i++)

[Severity: Medium]
Should this expose an undocumented SAFETY_EVENT=3DFUSA_ERROR uevent ABI
instead of reporting faults through devlink health?

Upstream Qualcomm DTs (lemans.dtsi, monaco.dtsi) already define the sfty
interrupt, so setting STMMAC_FLAG_HAS_ERROR_UEVENT locks in an ad-hoc
KOBJ_CHANGE uevent on priv->device->kobj.  stmmac already uses devlink in
stmmac_register_devlink(), where devlink health can report faults.

In addition, stmmac_safety_feat_interrupt() queues the same opaque uevent
for both STMMAC_SAFETY_CORR and STMMAC_SAFETY_UNCORR, even though
uncorrectable errors already trigger stmmac_global_err().  Userspace
cannot distinguish benign correctable faults from fatal errors where a
reset is already underway.

[Severity: Low]
Does gating all FuSa reporting behind STMMAC_FLAG_HAS_ERROR_UEVENT here
leave the new XGMAC uevent paths as dead code?

qcom_ethqos_probe() is the only setter of STMMAC_FLAG_HAS_ERROR_UEVENT and
always uses DWMAC_CORE_GMAC4, so dwxgmac2_check_rx_err_status() and the
dwxgmac2_dma.c uevent hooks added in commit "net: stmmac: add FuSa error
detection and uevent reporting infrastructure" have no in-tree users.

Because the flag conflates ASP safety reporting with XGMAC RX-threshold
checking, stmmac_rx() and stmmac_rx_zc() will also invoke
stmmac_check_rx_err_status() on every discarded GMAC4 frame only to get
-EINVAL back.

Deriving safety reporting from priv->dma_cap.asp in core stmmac instead of
a glue-driver flag tied to stmmac_res.sfty_irq > 0 would also cover
platforms that deliver safety interrupts via macirq.

[Severity: Medium]
Can recurring correctable safety interrupts cause an unratelimited uevent
storm once STMMAC_FLAG_HAS_ERROR_UEVENT is set?

For STMMAC_SAFETY_CORR, dwmac5_handle_mtl_err() and dwmac5_handle_dma_err()
clear the status bits without masking ECC interrupts or resetting the
controller, and stmmac_safety_feat_interrupt() queues priv->uevent_work on
every interrupt with no ratelimit or cooldown.

A degraded FIFO memory cell hit during packet traffic will continuously
broadcast KOBJ_CHANGE uevents from stmmac_uevent_task() and contend with
stmmac_service_task() on the single-threaded priv->wq.  Adding ratelimiting
or a cooldown before queueing uevent_work would bound the storm.

[Severity: High]
Can a failed stmmac_open() in stmmac_fusa_reset() leave IFF_UP set and
deadlock the next interface close?

In commit "net: stmmac: add FuSa error detection and uevent reporting
infrastructure", stmmac_fusa_reset() tears down and reopens the device
directly instead of going through the netdev core:

drivers/net/ethernet/stmicro/stmmac/stmmac_main.c:stmmac_fusa_reset() {
    ...
	stmmac_release(dev);
	ret =3D stmmac_open(dev);
	if (ret)
		return ret;
    ...
}

If stmmac_open() fails after a FuSa error (for example on DMA allocation
or PHY init), all open-time resources are already freed while IFF_UP
remains set.

A later ip link set down, device unbind, or ethtool reset retry then runs
stmmac_release() again.  __stmmac_disable_all_queues() calls
napi_disable() on already-disabled NAPIs and spins forever in
napi_disable_locked() while holding rtnl_lock() and netdev_lock().

Beyond the deadlock, the second stmmac_release() also double-frees IRQs in
stmmac_free_irq(), passes NULL or stale addresses to dma_free_coherent(),
and underflows runtime PM in pm_runtime_put().  Calling dev_close() and
dev_open() as stmmac_reset_subtask() does would leave IFF_UP cleared when
reopening fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-stmmac_rep=
ort_fusa_via_uevent_ethtool_reset-v1-0-bdf8ec3767a5@oss.qualcomm.com?part=
=3D2
