Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716991;
	b=mYPjNQxIvjqlN6iFutyZmiO+9hhtI63njOt/i+3kqcI1Z1GIZEedKJo8B6twX2r0hPKC
	 5WjNKC6Z/LukFpTf5j0iY72MoGUYVVdScI1Li4951BEmqU7/X6jco2oyrXEyC8PsulZ/X
	 exZNz6cVrD5SHfkG5gWtmBUrZ3S7y7Lx36m7v8EvFOHi5SwKmEm+Huihx0zu0o0554NhR
	 YRd5EPyL7p5LJSBXea6l2zhSO0wvVrGBHH7ZGjpwTaCApNAr0EeWN0l28ZYyI6L9hOI7N
	 BJUvx+pKcnkFg81FZUrIOUpyvw9cZAQfQqAB3+cjfscNHA3wPY0il/waAHKrPPMr8sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GmzHflQOPXx+1idccvjlnIiojy/ZMIbxwDjij0p9s3M=;
	b=k9EvYPerDLMavGwikYRaeCzssCpW6yWckvffpWr9JXjKDUokb0TdMP1etVzF5a2fu3Hy
	 baf0SiQkS/Z3/GMCWl/q8/YBxU5Z+ET9uv7g3eIbZARvWPr0h3j9+yU5MUS9OOA0R4Y6l
	 DpRBwD+scc9sZGYbP6Ol8LP90LCaHSpciyUMmX1GsjZ+vHCjmSUDggoUG95/LSz/A5pkD
	 GQHW3cb/WNvE5uyZbfTfP6yYxI21jHPaW08Bf0JxzIlgFLwrZFbuBFsY6EHvxpoImEa4K
	 GcqSjlKLCw7M4/CzN0yQ9HfdC9+uCy+nhTIfK0MwkT6LtrR0bob3rByI3st7Ztrwc4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KI/RY/SZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C9E606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KI/RY/SZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6009B1F000DC;
	Thu, 31 Dec 2026 11:36:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798716990;
	bh=GmzHflQOPXx+1idccvjlnIiojy/ZMIbxwDjij0p9s3M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KI/RY/SZ8bqkUVs4edrY2WQcEmGP7IlM//gQkSyc+WrrHLYN1czApmtFMLHFAUBja
	 gEUuOqhjVfcCpT9Mkl6oaqsXYb75MIkch0qr9Xe9WvnOUqb42mjR9l2qedNqo0jNtP
	 XL4mFI/sx2ldTfCXl2VhYIogHBG0vP1+CC2xLMX3G4JOnhoJBSNPIm9VnRrca9Rz8j
	 bGSi7anKPSRR8ysM8zHeeOP1oFNIfppS5js8ciOhYeSJae/gmu+Zxc9pM+MXz52/yF
	 IS9jny48JusEVv5QssjjCdWdBvamwBxRtSW5y4MefdKx9ng+aeYsSYq+YD1oujzxlp
	 X95aECf0RlQBA==
Message-ID: <sashiko-outbox-293900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] bus: mhi: host: pci_generic: Add OPPO CKB01
 SDX55 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bai Yunquan" <liaic@outlook.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <BL4PR22MB5958168FF58152589D7EE301B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
References: <BL4PR22MB59585873189B00CD7C42FA0DB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
 <BL4PR22MB5958168FF58152589D7EE301B22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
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
Date: Thu, 31 Dec 2026 11:36:29 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mhi: pci_generic: mhi_pci_runtime_resume() re-enables DMA on
  faulted device
- [Medium] mhi: pci_generic: __mhi_pci_suspend() drops pending platform
  fault cleanup
- [Medium] mhi: pci_generic: mhi_pci_platform_stop() races with
  recovery_work queueing
- [Medium] mhi: pci_generic: freeze/restore breaks
  platform_managed_recovery devices
- [Low] mhi: pci_generic: undocumented oppo,ckb01 DT compatible and
  vendor prefix
--

commit f5a3c2aea903391e781796baec819dc36c1bd5c4
Author: Bai Yunquan <liaic@outlook.com>

bus: mhi: host: pci_generic: Add OPPO CKB01 SDX55 support

This commit adds an OF-based override table to mhi_pci_get_dev_info() and a
device profile for the OPPO CKB01 SDX55 modem with
platform_managed_recovery enabled.

> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index 701f6f49cc9a8..1ffa0920ca5ae 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c

[ ... ]

> @@ -1028,6 +1029,16 @@ static const struct mhi_pci_dev_info mhi_netprisma=
_fcun69_info =3D {
>  	.sideband_wake =3D true,
>  };
> =20
> +static const struct mhi_pci_dev_info mhi_oppo_ckb01_info =3D {
> +	.name =3D "oppo-ckb01",
> +	.config =3D &modem_qcom_v2_mhiv_config,
> +	.bar_num =3D MHI_PCI_DEFAULT_BAR_NUM,
> +	.dma_data_width =3D 32,
> +	.mru_default =3D 16384,
> +	.no_m3 =3D true,
> +	.platform_managed_recovery =3D true,
> +};

[Severity: High]
Can system suspend/resume re-enable PCI bus mastering on a faulted device
whose MHI DMA rings have already been freed?

mhi_oppo_ckb01_info is the first profile to enable platform_managed_recover=
y.
On fault, mhi_pci_platform_fault_cleanup() revokes bus mastering with
pci_clear_master(), tears down MHI without MHICTRL.RESET, and frees the MHI
DMA rings via mhi_unprepare_after_power_down().  Because pm_runtime_forbid()
only blocks runtime suspend, a subsequent system suspend/resume runs
mhi_pci_resume() -> mhi_pci_runtime_resume():

drivers/bus/mhi/host/pci_generic.c:mhi_pci_runtime_resume() {
	...
	pci_set_master(pdev);
	pci_wake_from_d3(pdev, false);

	if (!test_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status) ||
			mhi_cntrl->ee !=3D MHI_EE_AMSS)
		return 0; /* Nothing to do at MHI level */
	...
}

This re-enables bus mastering on an un-reset endpoint while its ring memory
has been returned to the host allocator, causing a DMA use-after-free.

[Severity: Medium]
Can __mhi_pci_suspend() permanently drop a pending platform fault cleanup?

When mhi_intvec_threaded_handler() receives a non-AMSS execution environmen=
t,
it sets MHI_PCI_DEV_FAULT, queues recovery_work, and updates mhi_cntrl->ee.
If system suspend runs before recovery_work executes, __mhi_pci_suspend()
cancels recovery_work with cancel_work_sync() and skips MHI suspend because
mhi_cntrl->ee !=3D MHI_EE_AMSS.

On resume, mhi_pci_runtime_resume() returns 0 without re-queuing
recovery_work.  Because MHI_PCI_DEV_FAULT is already set, later fault
callbacks return early, leaving the controller un-cleaned with
MHI_PCI_DEV_STARTED set until unbind or reboot.

[Severity: Medium]
Can mhi_pci_platform_stop() return while recovery_work is still tearing down
the MHI controller?

mhi_pci_platform_stop() calls cancel_work_sync() before
mhi_pci_platform_fault_cleanup() deletes health_check_timer and without
disabling recovery_work:

CPU0                                CPU1
mhi_pci_platform_stop()             <softirq> health_check()
                                      !test_bit(MHI_PCI_DEV_FAULT)
                                      !mhi_pci_is_alive()
  set_bit(MHI_PCI_DEV_FAULT)
  cancel_work_sync(recovery_work)
                                      queue_work(recovery_work)
                                    kworker: mhi_pci_recovery_work()
                                      test_and_clear_bit(DEV_STARTED)
                                      mhi_power_down(...)
  mhi_pci_platform_fault_cleanup()
    test_and_clear_bit(DEV_STARTED)
    /* returns false */
  return                            <-- returns while kworker still
                                        tears down MHI

mhi_pci_handle_platform_fault() can race the same way if preempted between
setting MHI_PCI_DEV_FAULT and queuing recovery_work.  This lets a PCI reset
or AER callback proceed while MHI teardown and DMA ring deallocation are
still running.  Deleting health_check_timer before calling
disable_work_sync(&mhi_pdev->recovery_work), as mhi_pci_remove() does, would
close both races.

[Severity: Medium]
Do hibernation freeze and thaw/restore break devices with
platform_managed_recovery enabled?

mhi_pci_freeze() calls mhi_power_down(mhi_cntrl, true) unconditionally,
which writes MHICTRL.RESET in mhi_pm_disable_transition() despite
platform_managed_recovery being set.  On thaw or restore, mhi_pci_restore()
queues recovery_work to reinitialize MHI, but mhi_pci_recovery_work()
redirects platform_managed_recovery devices into
mhi_pci_platform_fault_cleanup(), leaving the modem permanently faulted and
stopped.

[ ... ]

> +static const struct of_device_id mhi_pci_of_overrides[] =3D {
> +	{
> +		.compatible =3D "oppo,ckb01",
> +		.data =3D &mhi_oppo_ckb01_override,
> +	},
> +	{}
> +};

[Severity: Low]
Should the "oppo" vendor prefix and "oppo,ckb01" board compatible be
documented in Documentation/devicetree/bindings/vendor-prefixes.yaml and
Documentation/devicetree/bindings/arm/qcom.yaml before or alongside this
patch?

Neither is currently documented in-tree, which triggers checkpatch
UNDOCUMENTED_DT_STRING warnings and risks a compatible mismatch if upstream
board bindings are added later.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/BL4PR22MB5958587318=
9B00CD7C42FA0DB22FA@BL4PR22MB5958.namprd22.prod.outlook.com?part=3D2
