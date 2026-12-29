Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553108;
	b=KNRRGjOmF3efVqlVZburQuyV/fHeEyf5DaEzvh4sYDzH2VTbEa9i095NUQgDidItaLZo
	 VhfKBYGwo9SdM9Hms0zZ06h1bD/q58lDrli7gC1vXf2NMzfGQXI6M5Mm3uqHpIrD//rJc
	 S+3DA9ryvkW7fX0BIc2N1HfmWzB2vg174vES2DiCrap/cxACU+zSoYEHwbU7MciOB11zT
	 k/MXLqUJDv5jJdzsS9P/96LJylmWmb1fzXsnNSVzm1cUMjRYRx0evnV6Pe6dnPGIb90W9
	 MUldjWyX3RWWR/p4aOeI6b39H2ZkoUIWANvSfmP1fHmk5VxHHlzsdVu+Ac+7PWffRLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yfM47M/9veRynBjhKm5+/Brapam8TYTxO+M8hxJK/d4=;
	b=bRTb2nlGZ8vE3CYuXg6KaU3cTwtdlS7tXghh5otRyVwKxqXypqLrHm9/IOrAmtAFlK8y
	 FFO+H+otjFLjM/8jq4CLhydMs3Ek/pIFp5Z8Ud3pAqicNCu5gboJU9HIltb0DHUKP1J33
	 8EaE/Yy49+czUZHeQB4bidfcD+pDovQLN0gaq40pt8ARdDRPw+BIaU5GvPSfOQhDAmgPy
	 WMAOUy1i79mbrqGqnT2wtrY4wUTg/Wjn/0/k1JxZw+SPdR8n9uZWJsVI7L2Oej/09iNSk
	 PX6S/MCwCIZ8CUGyxlGchgEepK009MWdcEtMp4S9f5DlmgQYkeRLbo1qWs0368sDQ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9dqUd0i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71BBD606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 14:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9dqUd0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0621F000DB;
	Tue, 29 Dec 2026 14:05:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798553108;
	bh=yfM47M/9veRynBjhKm5+/Brapam8TYTxO+M8hxJK/d4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B9dqUd0iD1nfIwid7bjm5DBv2m4JSDV8uX7vpwsu059cxl7G3RLBCFFA+0nu2NbCX
	 WbiZN9UaOkrm/xyNCq5nmWYoISBTHEDNpjqJ+PcBwK92aKqKWEa3Aq58RZl3o1FM+N
	 /kESyB6470Z/ZlWAPSz8lKVdUMpMbt/sz2vRnIaVMoas+TaKIjQjRBnIKlMHb1rXhw
	 Tc/ytBnepxvGJ52JLBW1YNKZPHE5Ua+qmudr3OP4YvFAHMGtK6BdciynjY0zB8fmAh
	 YbrvoiJDcbOgxMA1zrqr9xaePujzR3b1zpF5jQNEbdJ5K38p1N2DVJoOrhaFvtAO01
	 a36YV67TTBzJA==
Message-ID: <sashiko-outbox-291619@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Add ACPI reset support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongxing Xu" <xing1989093@163.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261229134953.1162-1-xing1989093@163.com>
References: <20261229134953.1162-1-xing1989093@163.com>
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
Date: Tue, 29 Dec 2026 14:05:07 +0000

Thank you for your contribution! Sashiko AI review found 12 potential
issues to consider:
- [High] bus: mhi: pci_generic: unrestored PCI config after ACPI reset
  wedges device
- [High] bus: mhi: pci_generic: ACPI PLDR wipes EDL cookie in
  edl_trigger()
- [High] bus: mhi: pci_generic: ACPI reset in reset_prepare() breaks PCI
  reset flow
- [High] mhi: pci_generic: missing IOMMU/ATS and DMA fence in
  mhi_pci_acpi_reset()
- [Medium] bus: mhi: pci_generic: mhi_cntrl->reset ACPI hook skips IOMMU
  and _PRR
- [Medium] bus: mhi: pci_generic: mhi_pci_acpi_reset() lacks method and
  MMIO fallback
- [Medium] bus: mhi: pci_generic: ACPICA mutex acquired before
  oops_in_progress check
- [Medium] mhi: pci_generic: mhi_pci_acpi_reset() breaks
  pci_try_reset_function() order
- [Medium] mhi: pci_generic: unlocked ACPI reset via sysfs in
  mhi_pci_acpi_reset()
- [Medium] mhi: pci_generic: const qualifier discarded in
  acpi_evaluate_object() call
- [Low] bus: mhi: pci_generic: commit message contradicts diff and
  Kconfig name
- [Low] mhi: pci_generic: unused ACPI_ALLOCATE_BUFFER leaks on error
  path
--

commit 0751490363ba87d816c6b77f07825de48c8a2fd5
Author: Hongxing Xu <xing1989093@163.com>

bus: mhi: host: pci_generic: Add ACPI reset support

This commit adds an ACPI reset callback to the generic MHI PCI driver,
probing for "MRST._RST" and "_RST" on the device handle and installing it
as mhi_cntrl->reset when present.

> The order matters. "_RST" is the device scope function level reset,
> which must leave the device visible on the bus, so it only works while
> the device still answers. "MRST._RST" is the PowerResource reset, which
> power cycles the module regardless of device state. Try the former first
> and fall back to the latter.

[ ... ]

> pci_save_state()/pci_restore_state() are not used around the ACPI call
> because they clobber dev->saved_config_space, which mhi_pci_reset_done()
> needs; pci_reset_function() recurses back through reset_prepare();
> pci_dev_acpi_reset() is not exported to modules. The call is skipped when
> oops_in_progress is set, since acpi_evaluate_object() allocates memory
> and takes ACPICA locks.
>
> CONFIG_MHI_PCI_GENERIC does not depend on CONFIG_ACPI, so the path is
> compiled out on such builds.

[Severity: Low]
There are a few inaccuracies in the commit message compared to the code:

- "Try the former first and fall back to the latter" describes trying
  "_RST" before "MRST._RST", which is the opposite of
  mhi_pci_acpi_reset_methods[] and the comment above it.
- mhi_pci_reset_done() reloads mhi_pdev->pci_state via
  pci_load_saved_state() before calling pci_restore_state(), rather than
  relying on dev->saved_config_space (which pci_dev_save_and_disable()
  overwrites right after reset_prepare() anyway).
- The Kconfig symbol in drivers/bus/mhi/host/Kconfig is
  CONFIG_MHI_BUS_PCI_GENERIC, not CONFIG_MHI_PCI_GENERIC.

> diff --git a/drivers/bus/mhi/host/pci_generic.c b/drivers/bus/mhi/host/pc=
i_generic.c
> index 7193a384cca47..5778905e98f85 100644
> --- a/drivers/bus/mhi/host/pci_generic.c
> +++ b/drivers/bus/mhi/host/pci_generic.c

[ ... ]

> @@ -1180,6 +1183,60 @@ static bool mhi_pci_is_alive(struct mhi_controller=
 *mhi_cntrl)
>  	return true;
>  }
> =20
> +#ifdef CONFIG_ACPI
> +/*
> + * Platform level reset first, function level reset as fallback: "MRST._=
RST"
> + * power cycles the module whether or not the device still answers, while
> + * "_RST" only works on a live device. Both are relative to the device h=
andle.
> + */
> +static const char * const mhi_pci_acpi_reset_methods[] =3D {
> +	"MRST._RST",
> +	"_RST",
> +};

[Severity: High]
Does prioritizing "MRST._RST" break Emergency Download (EDL) mode entry in
mhi_pci_generic_edl_trigger()?

mhi_pci_generic_edl_trigger() writes the volatile MHI_EDL_COOKIE to the EDL
doorbell and calls mhi_soc_reset(), expecting a warm in-band SoC reset that
preserves the cookie across reboot.  Power-cycling the module via
"MRST._RST" wipes MHI_EDL_COOKIE before the bootloader runs (and "_RST"
performs a PCIe function reset rather than a warm MHI reset).

Right after mhi_soc_reset(), mhi_pci_generic_edl_trigger() also calls
mhi_device_put() -> mhi_deassert_dev_wake() -> mhi_write_db(), issuing an
MMIO doorbell write while BAR0 and PCI_COMMAND_MEMORY are still cleared.

[Severity: Medium]
Is mhi_cntrl->reset the right hook for an out-of-band ACPI reset, and
should the PowerResource be looked up via "_PRR" instead of hardcoding
"MRST._RST"?

mhi_cntrl->reset is the callback for in-band mhi_soc_reset(), so running an
out-of-band ACPI reset there bypasses MHI teardown, PCI config save/restore,
and IOMMU/ATS quiescing.  In addition, standard ACPI 6.0 PLDR firmware
exposes "_PRR" returning a reference to a PowerResource with an arbitrary
name (as handled in iwl_trans_pcie_call_reset()), which a hardcoded
"MRST._RST" lookup misses.

[ ... ]

> +static void mhi_pci_acpi_reset(struct mhi_controller *mhi_cntrl)
> +{
> +	struct pci_dev *pdev =3D to_pci_dev(mhi_cntrl->cntrl_dev);
> +	struct acpi_buffer buffer =3D { ACPI_ALLOCATE_BUFFER, NULL };
> +	const char *method =3D mhi_pci_probe_acpi_reset_method(pdev);
> +	acpi_handle handle =3D ACPI_HANDLE(&pdev->dev);
> +	acpi_status status;
> +
> +	/* acpi_evaluate_object() allocates and takes ACPICA locks: unsafe here=
 */
> +	if (oops_in_progress || !method)
> +		return;

[Severity: Medium]
Does calling mhi_pci_probe_acpi_reset_method() before checking
oops_in_progress defeat the oops_in_progress guard?

mhi_pci_probe_acpi_reset_method() calls acpi_has_method() ->
acpi_get_handle() -> acpi_ns_get_node(), which acquires the sleeping
ACPI_MTX_NAMESPACE mutex via down_timeout(..., MAX_SCHEDULE_TIMEOUT).  If
another CPU oopsed while holding ACPI_MTX_NAMESPACE, this path blocks
indefinitely instead of skipping ACPICA.

> +	status =3D acpi_evaluate_object(handle, method, NULL, &buffer);

[Severity: Medium]
Does passing const char *method to acpi_evaluate_object() trigger a
discarded-qualifiers warning and fail builds with CONFIG_WERROR=3Dy?

acpi_evaluate_object() takes acpi_string (typedef char *), so method needs
the same (char *) cast used for acpi_has_method() above.

[Severity: High]
Can evaluating "MRST._RST" or "_RST" here without disabling PCI Bus
Mastering or calling pci_dev_reset_iommu_prepare() /
pci_dev_reset_iommu_done() cause ATS invalidation timeouts and IOMMU or
in-flight DMA faults?

Unlike pci_dev_acpi_reset(), mhi_pci_acpi_reset() resets an active PCIe
endpoint without clearing PCI_COMMAND_MASTER or staging IOMMU RID/PASID
domains to the blocking domain.  During recovery, pci_try_reset_function()
-> pci_dev_save_and_disable() invokes mhi_pci_reset_prepare() before
clearing PCI_COMMAND_MASTER and before __pci_reset_function_locked()
prepares the IOMMU; sysfs soc_reset and trigger_edl do not quiesce DMA or
the IOMMU at all.

[Severity: Medium]
Can a concurrent write to the soc_reset or trigger_edl sysfs attributes
race with PCI recovery, runtime PM, or mhi_pci_remove() and reset the
device mid-operation?

soc_reset_store() and mhi_pci_generic_edl_trigger() invoke mhi_soc_reset()
-> mhi_pci_acpi_reset() without holding device_lock(&pdev->dev) or any
reset serialization lock, and those sysfs attributes stay active until
mhi_unregister_controller():

CPU0 (recovery)                   CPU1 (sysfs soc_reset)
pci_try_reset_function()
  device_lock(&pdev->dev)
  ...
  mhi_pci_reset_done()
    pci_restore_state(pdev)
                                  soc_reset_store()
                                    mhi_soc_reset()
                                      acpi_evaluate_object(...)
    mhi_async_power_up()          <-- device wiped mid-recovery
  device_unlock(&pdev->dev)

The same lack of serialization allows an ACPI power cycle to run during
mhi_pci_runtime_suspend() or mhi_pci_remove().

> +	if (ACPI_FAILURE(status)) {
> +		dev_err(&pdev->dev, "failed to execute ACPI %s: %s\n", method,
> +			acpi_format_exception(status));
> +		return;
> +	}

[Severity: Medium]
When acpi_evaluate_object() fails or oops_in_progress is set, does this
early return turn mhi_soc_reset() into a no-op?

mhi_soc_reset() returns immediately after calling mhi_cntrl->reset(),
skipping the generic MHI_SOC_RESET_REQ MMIO write.  If "MRST._RST" fails at
runtime, mhi_pci_acpi_reset() neither tries the "_RST" fallback nor falls
back to the MMIO reset, leaving the device un-reset.

> +	kfree(buffer.pointer);
> +}

[Severity: Low]
Can this leak buffer.pointer on the ACPI_FAILURE() error path, and is
ACPI_ALLOCATE_BUFFER needed at all when the return value is discarded?

If firmware AML returns a package object and
acpi_ut_copy_iobject_to_eobject() -> acpi_ut_walk_package_tree() fails with
AE_NO_MEMORY after acpi_ut_initialize_buffer() allocated buffer.pointer,
acpi_evaluate_object() returns an error without freeing it and this
function returns early.  Passing NULL as the return_buffer argument (like
pci_dev_acpi_reset()) avoids both the unused allocation and the leak.

[ ... ]

> @@ -1435,6 +1492,11 @@ static int mhi_pci_probe(struct pci_dev *pdev, con=
st struct pci_device_id *id)
>  	if (info->edl_trigger)
>  		mhi_cntrl->edl_trigger =3D mhi_pci_generic_edl_trigger;
> =20
> +#ifdef CONFIG_ACPI
> +	if (mhi_pci_probe_acpi_reset_method(pdev))
> +		mhi_cntrl->reset =3D mhi_pci_acpi_reset;
> +#endif

[Severity: High]
Does installing mhi_pci_acpi_reset() as mhi_cntrl->reset leave PCI
configuration space unrestored and wedge the modem on callers outside
pci_try_reset_function()?

When soc_reset_store() calls mhi_soc_reset() on a live controller,
"MRST._RST" or "_RST" zeroes the hardware BARs and clears PCI_COMMAND and
MSI/MSI-X.  Once the link comes back, PCI_VENDOR_ID reads valid again, so
health_check() -> mhi_pci_is_alive() considers the device alive and never
schedules recovery.

In mhi_pci_remove() on devices with reset_on_remove, the unrestored BARs
also break subsequent driver re-probe because pcim_enable_device() ->
pci_enable_resources() only sets PCI_COMMAND bits and never reprograms
zeroed BARs; in mhi_pci_shutdown(), pci_set_power_state(pdev, PCI_D3hot)
then runs immediately while the ACPI reset is still in progress.

[Severity: High]
Does invoking mhi_pci_acpi_reset() from mhi_pci_reset_prepare() break the
PCI core reset sequence?

In pci_dev_save_and_disable(), err_handler->reset_prepare() runs before
pci_save_state(dev) and before __pci_reset_function_locked().  Resetting
the endpoint via ACPI inside mhi_pci_reset_prepare() wipes config space
before PCI core saves it (or causes pci_dev_config_accessible() to bail
out), and then __pci_reset_function_locked() performs a second back-to-back
hardware reset, including evaluating "_RST" twice on devices with "_RST".

[Severity: Medium]
On boards that expose only "MRST._RST" and no standard PCI reset method,
will mhi_pci_recovery_work() -> pci_try_reset_function() ever reach
mhi_pci_acpi_reset()?

pci_try_reset_function() checks pci_reset_supported(dev) and returns
-ENOTTY before calling pci_dev_save_and_disable() or
mhi_pci_reset_prepare().  Because pci_dev_acpi_reset() only probes "_RST"
and not "MRST._RST", recovery fails immediately with -ENOTTY on
MRST._RST-only boards, while boards with another PCI reset method suffer
the out-of-order reset in pci_dev_save_and_disable().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229134953.1162=
-1-xing1989093@163.com?part=3D1
