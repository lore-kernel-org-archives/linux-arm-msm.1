Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717204;
	b=NFYSVd1i/d1/oivVELKwyCSIApx2N1Hvbuk1c7vHQSvnDMJQRRJmOqu3VIxxfMzijmOc
	 czaTRy04Dz0iMLZYmMPUUFcy/6oRyo+1iieIDRF4UTmEsWQ/LUtYSzAbh0utQClUDZBMU
	 e3AoQsxX8banVJ/iPwejNg5EOflAxlMc9+ZLlKS198vNdt7mAEDNZKzoLJlmr9GvFJqN+
	 NqSe5h0DiXmsBT7tKlUwCkNRSgKRfXpDF0cHTquT1e1tY/e3X+BaoS7T2EUh+BxL3rmvN
	 QiyvxJLYEIPryfCIhv796qKhKdfwHBQPfdu2FZyCXWsCNZ7OPYNta6pkMyHYfo2sKiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717204;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ndFzbESjpvMqdFLmRpLo+2ZQEaHzFI2v604eEk7xRrA=;
	b=NC4feXokxiBndivWG/r1RnqpASj8EHlozwYh8D6ZKchGiX+30OoLiyvHbC7M3oNtl1MB
	 67/F8A+SNb9bbTUW/xr3s+lMyUnfm9dAbj+o+DzuT0KxSbqxeBY0iUpkJX290iJS1U5jE
	 j+13O2M34Z9fR5o33pr/YGebVZBPnxpOuCvCnpLRzqVM+Wu2cWZF0J8pRPodhVrqYErSV
	 hkuUq+iE1YPQxku7dLe6BvpHdN8CHo1rwICx38PF+mtyYrMnpVJb0nUH2oMCCQ1cdKGMd
	 mXuFeqHNQEokzlhxdhMKPakQIAmrLmGxhkXzKflyFax9xwJKZWRNSi4fAT8/qY5aXUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFJXLI2f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737B0606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFJXLI2f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3622C1F000DA;
	Thu, 31 Dec 2026 11:40:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717204;
	bh=ndFzbESjpvMqdFLmRpLo+2ZQEaHzFI2v604eEk7xRrA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TFJXLI2frBeMl3APjzVVwlv3WeSzto/VXH4AVmQqfTU1/IlO2c5V6SK319U2P6vzk
	 o3+uYxqUsOS0JreZXZUScPitzWt/0J+SYdd8z341KlUtn0SYoDnXKnAkDYaeOkQXPP
	 tw7g1WfEMVykRwxz2hhDkgybu/LYzCWT4sIz3PTnw5KP7IsE6jOY55tL1CFVedUAJz
	 qDDFdAPmn3Z1aMJ9LhdB3tD19pDYHwm0hqWYMP8g/v9HwOHBy9g3iACWzTckXThtOa
	 Dl6txyGQV77qP62nZiFZNFvjC2jtPhqp4/HGCHe/9DdEjjjyH7bZGTCF3I+VpE3ovw
	 SOM0AW+Efp6EQ==
Message-ID: <sashiko-outbox-293901@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] bus: mhi: host: Support platform-managed
 recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bai Yunquan" <liaic@outlook.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <BL4PR22MB59586A718020070CA2432F4BB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
References: <BL4PR22MB59585873189B00CD7C42FA0DB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
 <BL4PR22MB59586A718020070CA2432F4BB22FA@BL4PR22MB5958.namprd22.prod.outlook.com>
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
Date: Thu, 31 Dec 2026 11:40:03 +0000

Thank you for your contribution! Sashiko AI review found 9 potential
issues to consider:
- [High] mhi: pci_generic: resume re-enables bus mastering after fault
  cleanup
- [Medium] mhi: pci_generic: __mhi_pci_suspend() drops pending platform
  fault cleanup
- [Medium] mhi: pci_generic: mhi_pci_restore() faults healthy device on
  hibernation
- [Medium] mhi: pci_generic: mhi_pci_slot_reset() misses
  platform_managed_recovery check
- [Medium] mhi: host: pre-M0 MHI_EE_RDDM fault dropped under
  platform_managed_recovery
- [Medium] mhi: pci_generic: mhi_pci_remove() resets faulted endpoint
  after cancel
- [Medium] mhi: pci_generic: pm_runtime_forbid() races with mission mode
  callback
- [Medium] mhi: pci_generic: AB-BA deadlock between fault cleanup and
  runtime suspend
- [Medium] mhi: pci_generic: mhi_pci_platform_stop() races with
  recovery_work requeue
--

commit 9f41f77d1524ad204c40f95787f7496a63b9a7b9
Author: Bai Yunquan <liaic@outlook.com>

bus: mhi: host: Support platform-managed recovery

This commit adds a platform_managed_recovery flag so embedded MHI
endpoints whose recovery is owned by the platform stop MHI cleanly on
fault without host-initiated resets or automatic PCIe reinitialization.

> diff --git a/drivers/bus/mhi/host/main.c b/drivers/bus/mhi/host/main.c
> index 4d458396233ab..fe1c5894b8011 100644
> --- a/drivers/bus/mhi/host/main.c
> +++ b/drivers/bus/mhi/host/main.c

[ ... ]

> @@ -520,6 +523,10 @@ irqreturn_t mhi_intvec_threaded_handler(int irq_numb=
er, void *priv)
>  			mhi_cntrl->ee =3D ee;
>  			mhi_uevent_notify(mhi_cntrl, mhi_cntrl->ee);
>  			wake_up_all(&mhi_cntrl->state_event);
> +		} else if (mhi_cntrl->platform_managed_recovery &&
> +			   mhi_is_active(mhi_cntrl)) {
> +			wake_up_all(&mhi_cntrl->state_event);
> +			mhi_pm_sys_err_handler(mhi_cntrl);
>  		}
>  		break;

[Severity: Medium]
Can an early-boot MHI_EE_RDDM fault before M0 be silently dropped here?

During power-up (MHI_PM_POR), dev_state is MHI_STATE_RESET or
MHI_STATE_READY so mhi_is_active() is false.  If a
platform_managed_recovery endpoint without rddm_image enters SYS_ERR with
MHI_EE_RDDM in that window, mhi_tryset_pm_state() transitions pm_state to
MHI_PM_SYS_ERR_DETECT, but both case MHI_EE_RDDM branches evaluate false.

Neither wake_up_all() nor mhi_pm_sys_err_handler() runs, leaving pm_state
stuck in MHI_PM_SYS_ERR_DETECT and dropping subsequent SYS_ERR interrupts.
Power-down in progress is already excluded before the switch because
mhi_tryset_pm_state(MHI_PM_SYS_ERR_DETECT) fails from
MHI_PM_SHUTDOWN_PROCESS and MHI_PM_LD_ERR_FATAL_DETECT.

> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index dd95b0b226a1e..701f6f49cc9a8 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c

[ ... ]

> @@ -1254,15 +1257,57 @@ static void mhi_pci_write_reg(struct mhi_controll=
er *mhi_cntrl,
>  	writel(val, addr);
>  }
> =20
> +static void mhi_pci_handle_platform_fault(struct mhi_pci_device *mhi_pde=
v)
> +{
> +	if (test_and_set_bit(MHI_PCI_DEV_FAULT, &mhi_pdev->status))
> +		return;
> +
> +	queue_work(system_long_wq, &mhi_pdev->recovery_work);
> +}

[Severity: Medium]
Can __mhi_pci_suspend() permanently drop a queued platform fault cleanup?

mhi_pci_handle_platform_fault() latches MHI_PCI_DEV_FAULT and queues
recovery_work without calling pm_runtime_forbid().  If runtime or system
suspend runs before recovery_work executes, __mhi_pci_suspend() cancels
recovery_work without running cleanup:

CPU0                              CPU1
mhi_pci_status_cb()
  mhi_pci_handle_platform_fault()
    set MHI_PCI_DEV_FAULT
    queue_work(recovery_work)
                                  mhi_pci_runtime_suspend()
                                    __mhi_pci_suspend()
                                      timer_delete(health_check_timer)
                                      cancel_work_sync(recovery_work)
                                        <-- cleanup dropped
                                      mhi_pm_suspend() -> -EIO
                                      return -EBUSY

Because MHI_PCI_DEV_FAULT stays set and health_check_timer was deleted,
no later callback or timer can re-queue cleanup, leaving MHI started,
pm_state stuck in MHI_PM_SYS_ERR_DETECT, and bus mastering active.

> +
> +static void mhi_pci_platform_fault_cleanup(struct mhi_pci_device *mhi_pd=
ev)
> +{
> +	struct mhi_controller *mhi_cntrl =3D &mhi_pdev->mhi_cntrl;
> +	struct pci_dev *pdev =3D to_pci_dev(mhi_cntrl->cntrl_dev);
> +
> +	set_bit(MHI_PCI_DEV_FAULT, &mhi_pdev->status);
> +	pm_runtime_forbid(&pdev->dev);

[Severity: Medium]
Can calling pm_runtime_forbid() inside recovery_work ABBA deadlock with
runtime suspend?

On a platform_managed_recovery device with runtime PM enabled
(no_m3 =3D=3D false), mhi_pci_status_cb() defers pm_runtime_forbid() to
recovery_work.  If runtime autosuspend is already in progress when
recovery_work runs, pm_runtime_forbid() calls rpm_resume(dev, 0)
synchronously while __mhi_pci_suspend() waits on recovery_work:

CPU0                              CPU1
----                              ----
rpm_suspend()
  runtime_status =3D RPM_SUSPENDING
  mhi_pci_runtime_suspend()
    __mhi_pci_suspend()
                                  mhi_pci_recovery_work()
                                    mhi_pci_platform_fault_cleanup()
                                      pm_runtime_forbid()
                                        rpm_resume(dev, 0)
                                          <-- waits on RPM_SUSPENDING
      cancel_work_sync(recovery_work)
        <-- waits on recovery_work

 *** DEADLOCK ***

Both tasks remain blocked indefinitely in uninterruptible sleep.

> +
> +	if (!pdev->is_virtfn)
> +		timer_delete_sync(&mhi_pdev->health_check_timer);
> +
> +	if (test_and_clear_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status)) {
> +		if (!pci_dev_is_disconnected(pdev))
> +			pci_clear_master(pdev);
> +		mhi_power_down(mhi_cntrl, false);
> +		mhi_unprepare_after_power_down(mhi_cntrl);
> +		dev_err(&pdev->dev,
> +			"MHI stopped, platform recovery required\n");
> +	}
> +}

[Severity: High]
Does system resume re-enable PCI bus mastering on a faulted endpoint
after MHI rings have been freed?

mhi_pci_platform_fault_cleanup() calls pm_runtime_forbid(), revokes bus
mastering, and tears down MHI without MHICTRL.RESET.  However,
pm_runtime_forbid() does not block system sleep, and on resume
mhi_pci_resume() calls mhi_pci_runtime_resume(), which enables bus
mastering before checking MHI_PCI_DEV_STARTED and without checking
MHI_PCI_DEV_FAULT:

drivers/bus/mhi/host/pci_generic.c:mhi_pci_runtime_resume() {
    ...
	pci_set_master(pdev);
	pci_wake_from_d3(pdev, false);

	if (!test_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status) ||
			mhi_cntrl->ee !=3D MHI_EE_AMSS)
		return 0; /* Nothing to do at MHI level */
    ...
}

Re-enabling bus mastering allows the un-reset endpoint to DMA into freed
ring memory, causing a DMA use-after-free.

> +
> +static void mhi_pci_platform_stop(struct mhi_pci_device *mhi_pdev)
> +{
> +	set_bit(MHI_PCI_DEV_FAULT, &mhi_pdev->status);
> +	cancel_work_sync(&mhi_pdev->recovery_work);
> +	mhi_pci_platform_fault_cleanup(mhi_pdev);
> +}

[Severity: Medium]
Can mhi_pci_platform_stop() return to the PCI core while a re-queued
recovery_work is still tearing down MHI?

Because mhi_pci_platform_stop() cancels recovery_work before deleting
health_check_timer and without disabling recovery_work, a concurrent
health_check() (or a failed mhi_pci_runtime_resume() triggered by
pm_runtime_forbid()) can queue recovery_work right after
cancel_work_sync() returns:

CPU0                              CPU1
mhi_pci_platform_stop()
                                  health_check()
                                    test MHI_PCI_DEV_FAULT (0)
  set MHI_PCI_DEV_FAULT
  cancel_work_sync(recovery_work)
                                    mhi_pci_is_alive() -> false
                                    queue_work(recovery_work)
  mhi_pci_platform_fault_cleanup()
                                  mhi_pci_recovery_work()
                                    clear MHI_PCI_DEV_STARTED
                                    mhi_power_down(...)  <-- in progress
    test_and_clear STARTED (0)
    return  <-- PCI reset proceeds while teardown runs

Since mhi_pci_platform_fault_cleanup() only arbitrates via
test_and_clear_bit(MHI_PCI_DEV_STARTED), mhi_pci_reset_prepare() or
mhi_pci_error_detected() can return while the worker is still accessing
registers and freeing MHI contexts.  Deleting health_check_timer before
canceling or using disable_work_sync() would prevent re-queuing.

>  static void mhi_pci_status_cb(struct mhi_controller *mhi_cntrl,
>  			      enum mhi_callback cb)
>  {
> +	struct mhi_pci_device *mhi_pdev =3D container_of(mhi_cntrl,
> +						       struct mhi_pci_device,
> +						       mhi_cntrl);
>  	struct pci_dev *pdev =3D to_pci_dev(mhi_cntrl->cntrl_dev);
> =20
> -	/* Nothing to do for now */
>  	switch (cb) {
>  	case MHI_CB_FATAL_ERROR:
>  	case MHI_CB_SYS_ERROR:
> +		if (mhi_cntrl->platform_managed_recovery) {
> +			mhi_pci_handle_platform_fault(mhi_pdev);
> +			break;
> +		}
>  		dev_warn(&pdev->dev, "firmware crashed (%u)\n", cb);
>  		pm_runtime_forbid(&pdev->dev);
>  		break;

[Severity: Medium]
Can MHI_CB_EE_MISSION_MODE undo pm_runtime_forbid() on a faulted device?

With platform_managed_recovery set, mhi_pm_sys_err_handler() invokes
status_cb(MHI_CB_SYS_ERROR) directly instead of serializing through
st_worker.  mhi_pci_platform_fault_cleanup() calls pm_runtime_forbid()
before mhi_power_down() flushes st_worker, while mhi_pci_status_cb()
handles MHI_CB_EE_MISSION_MODE by calling pm_runtime_allow() without
checking MHI_PCI_DEV_FAULT:

CPU0 (recovery_work)              CPU1 (st_worker)
mhi_pci_platform_fault_cleanup()  mhi_pm_mission_mode_transition()
  pm_runtime_forbid()
  mhi_power_down()
    flush_work(st_worker)
                                    mhi_pci_status_cb(MISSION_MODE)
                                      pm_runtime_allow()  <-- re-enabled

On a runtime-PM-enabled device, this leaves runtime PM re-allowed after
fault cleanup, letting a later runtime suspend/resume cycle call
pci_set_master() on the un-reset endpoint.

[ ... ]

> @@ -1404,6 +1449,11 @@ static void mhi_pci_recovery_work(struct work_stru=
ct *work)
>  	struct pci_dev *pdev =3D to_pci_dev(mhi_cntrl->cntrl_dev);
>  	int err;
> =20
> +	if (mhi_cntrl->platform_managed_recovery) {
> +		mhi_pci_platform_fault_cleanup(mhi_pdev);
> +		return;
> +	}
> +
>  	dev_warn(&pdev->dev, "device recovery started\n");

[Severity: Medium]
Does this break hibernation thaw and restore on healthy
platform_managed_recovery devices?

mhi_pci_pm_ops wires both .thaw and .restore to mhi_pci_restore(), which
queues recovery_work to reinitialize MHI after mhi_pci_freeze().
Diverting every recovery_work invocation to
mhi_pci_platform_fault_cleanup() without checking MHI_PCI_DEV_FAULT
falsely latches a fault, forbids runtime PM, and leaves a healthy device
permanently stopped after hibernation.

[ ... ]

> @@ -1641,7 +1697,7 @@ static void mhi_pci_remove(struct pci_dev *pdev)
> =20
>  	if (!pdev->is_virtfn)
>  		timer_shutdown_sync(&mhi_pdev->health_check_timer);
> -	cancel_work_sync(&mhi_pdev->recovery_work);
> +	disable_work_sync(&mhi_pdev->recovery_work);
> =20
>  	if (test_and_clear_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status)) {
>  		mhi_power_down(mhi_cntrl, !pci_dev_is_disconnected(pdev));

[Severity: Medium]
If mhi_pci_remove() or mhi_pci_shutdown() cancels a pending fault
cleanup, does it issue MHICTRL.RESET to the faulted endpoint and skip
pci_clear_master()?

When a fault has queued recovery_work on a still-connected PCI device,
disable_work_sync() cancels mhi_pci_platform_fault_cleanup() before it
runs, leaving MHI_PCI_DEV_STARTED set.  mhi_pci_remove() then calls
mhi_power_down(mhi_cntrl, true); from MHI_PM_SYS_ERR_DETECT, graceful
teardown enters MHI_PM_SHUTDOWN_PROCESS, where
mhi_pm_disable_transition() writes MHICTRL.RESET (violating
platform-managed recovery and stalling until timeout_ms) and
mhi_unprepare_after_power_down() frees DMA rings without
pci_clear_master().  Checking MHI_PCI_DEV_FAULT here to take the
non-graceful path with pci_clear_master() would avoid both.

[ ... ]

> @@ -1732,6 +1796,11 @@ static pci_ers_result_t mhi_pci_error_detected(str=
uct pci_dev *pdev,
>  	if (state =3D=3D pci_channel_io_perm_failure)
>  		return PCI_ERS_RESULT_DISCONNECT;
> =20
> +	if (mhi_cntrl->platform_managed_recovery) {
> +		mhi_pci_platform_stop(mhi_pdev);
> +		return PCI_ERS_RESULT_DISCONNECT;
> +	}
> +
>  	/* Clean up MHI state */
>  	if (test_and_clear_bit(MHI_PCI_DEV_STARTED, &mhi_pdev->status)) {

[Severity: Medium]
Should mhi_pci_slot_reset() and mhi_pci_io_resume() also check
platform_managed_recovery?

mhi_pci_error_detected() skips pci_disable_device() and returns
PCI_ERS_RESULT_DISCONNECT, but merge_result() in drivers/pci/pcie/err.c
upgrades PCI_ERS_RESULT_DISCONNECT to PCI_ERS_RESULT_NEED_RESET when a
sibling device under the same bridge requests a reset.
pcie_do_recovery() then invokes mhi_pci_slot_reset(), which
unconditionally calls pci_enable_device() (leaking pdev->enable_cnt) and
returns PCI_ERS_RESULT_RECOVERED, followed by mhi_pci_io_resume()
queuing recovery_work.

Also, returning early on pci_channel_io_perm_failure before the
platform_managed_recovery check skips mhi_pci_platform_stop() if
permanent failure is reported directly without a prior frozen callback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/BL4PR22MB5958587318=
9B00CD7C42FA0DB22FA@BL4PR22MB5958.namprd22.prod.outlook.com?part=3D1
