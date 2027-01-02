Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875081;
	b=3lDVEGYUrAvxvvuDGxmlQo6n8TWcFDVNIIyb3VgPmUcxMpu8xtONGHkwYBgH9qAdGaok
	 HFpR9u6xJpbQPSgy8adnYuvvE9idqh9GO0ck+UHpWde7xFDA8Vfiae6emKTFgj6N4PZdL
	 9ziao88irUhyx7Gwlz6V4RVAxByC/xDWIyDSR5O7QWzoIgO+QMd4cqa1kOYkriY5OkP8C
	 Wagc7L01ngqnUIZ2vrjKgBSwfnsprBv8nP5SQW7kT1cGv36Mj0mO1bMBf1SHwg2SiZN3o
	 /FzVgAjBq6YbUoAwGcYs0JXlpYrw8Iv4WcUf2XaF29sWkOK4H+SlqKG/TNxbPmXUqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875081;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iyCnlOSvKSMMlm9H5TAA8PGjFcMoiWun6T2U4tQ6nZI=;
	b=mnnW7/SJMwzx1PmSeQrUUTAqbMmSK2JHR6fvhvd4CI85QQYxQt1RHcWoLFLoKAg94ISY
	 HxKB7YtKXj2EA4ghoqJr4mKymWXrkz2LWAefCfUw/FKZcyuo0loA7OuIHvMCWIVQiayTS
	 U6L+90vq/YIhT93vEcXTPmEnlsYhPvkPeOjElxdtiWtaqNZRxtKHg43ExOF4zg6qaHhnh
	 12ZLRqW2icGNQEZ9B7uZUEHtKIVmZUvWPuTaaJKbPEUWmHDEo+Aa9zSkSPHyUX0LcAKuf
	 nJhbLcQIt31SKx6bUrOgR2MNSoHbiPdV/MTgA40sEqr+mQT5m6y6HWcuNr1aNu17GiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWTZOPiM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3C7606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 07:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWTZOPiM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF4FF1F000CA;
	Sat,  2 Jan 2027 07:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798875081;
	bh=iyCnlOSvKSMMlm9H5TAA8PGjFcMoiWun6T2U4tQ6nZI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nWTZOPiMfT7qFSK3hdJliRsrRAw2cig68rEuRcrKnJNlILK5AeO3zsXSe7+BLsekU
	 qu4IMY2q1X+/MI/9nnRuQNrKgvZjiec/Vs8q7c6/rjBNzq7yjS2NfV91Rzla7+9V66
	 oWH+FfraPPrdReLAKVMMiHWdI4EaqFp7Nj18OhVAydPdO3i5I20ZHArzp/HJ4FD1Tn
	 67DUaoMhlYoQPQ2gt1No6sCUeD7d0AXrFiRssDspsa+2rqgA0I9uqJafRb0pSeKc7N
	 8FR8mw1iW7S0oLaMOGY2VJVgGAbIvckkd4YFq5jz7956VydL7gX1J6isw+fUShMNvG
	 7Cx2Gng0aOeLg==
Message-ID: <sashiko-outbox-295241@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 5/6] power: reset: Introduce PSCR Recording
 Framework for Non-Volatile Storage
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faruque Ansari" <faruque.ansari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20270102-pscrr-framework-v18-5-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
 <20270102-pscrr-framework-v18-5-51cecce4faf5@oss.qualcomm.com>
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
Date: Sat, 02 Jan 2027 07:31:20 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] power: reset: pscrr: late subsys_initcall fails early
  providers with -ENODEV
- [Medium] power: reset: pscrr: race in pscrr_record_current() can wipe
  recorded reason
- [Low] power: reset: pscrr: unreachable module_exit(pscrr_core_exit)
  under bool PSCRR
- [Low] power: reset: pscrr: reset-source reports unadvertised
  PSCR_UNKNOWN
- [Low] power: reset: pscrr: pscrr_parse_reason() parses octal and masks
  -ERANGE
- [Low] power: reset: pscrr: pscrr_do_record() skips supported_reasons
  for PSCR_UNKNOWN
- [Low] power: reset: pscrr: devm_pscrr_provider_register() retains p on
  failure
- [Low] power: reset: pscrr: pscrr_provider_register() mixes goto and
  scoped_guard()
- [Low] power: reset: pscrr: TOCTOU race in pscrr_reboot_notifier()
  clobbers last reason
- [Low] power: reset: pscrr: undocumented locking contract for provider
  ops
--

commit 408f401bca738b7ff8667c91cba2e05cbcc5750e
Author: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

power: reset: Introduce PSCR Recording Framework for Non-Volatile Storage

This commit adds the Power State Change Reasons Recording (PSCRR) core
framework, exposing registered reason providers and recorders under
/sys/kernel/pscrr/providerN/ and recording the current reason from a
reboot notifier. It also adds a built-in read-only provider for the
device-tree /chosen/reset-source property.

> diff --git a/drivers/power/reset/pscrr/pscrr.c b/drivers/power/reset/pscr=
r/pscrr.c
> new file mode 100644
> index 0000000000000..9753a6932b5ac
> --- /dev/null
> +++ b/drivers/power/reset/pscrr/pscrr.c
> @@ -0,0 +1,640 @@

[ ... ]

> +static int pscrr_parse_reason(const char *buf, enum psc_reason *out)
> +{
> +	unsigned int val;
> +
> +	/* Accept either a decimal index or a reason token. */
> +	if (!kstrtouint(buf, 0, &val)) {
> +		if (val >=3D PSCR_REASON_COUNT)
> +			return -ERANGE;
> +		*out =3D val;
> +		return 0;
> +	}
> +
> +	return psc_reason_from_token(buf, out);
> +}

[Severity: Low]
Should kstrtouint() use base 10 here and propagate -ERANGE?

Passing base 0 parses leading-zero inputs as octal, so "010" silently
records PSCR_SOFTWARE (8) instead of PSCR_RTC (10) and "08" fails.
Also, discarding -ERANGE on values above UINT_MAX falls through to
psc_reason_from_token(), returning -EINVAL instead of -ERANGE.

[ ... ]

> +	/*
> +	 * PSCR_UNKNOWN clears the slot and releases the latch, regardless of
> +	 * policy, so a reason recorded afterwards is taken again.
> +	 */
> +	if (reason =3D=3D PSCR_UNKNOWN) {
> +		ret =3D p->ops->write_reason(p, reason);
> +		if (ret)
> +			return ret;
> +
> +		dir->recorded =3D false;
> +		return 0;
> +	}
> +
> +	/* Reject reasons the provider does not advertise (NULL =3D=3D all). */
> +	if (p->supported_reasons && !test_bit(reason, p->supported_reasons))
> +		return -EINVAL;

[Severity: Low]
Should pscrr_do_record() check p->supported_reasons before calling
write_reason(p, PSCR_UNKNOWN)?

A writable provider whose supported_reasons bitmap omits BIT(PSCR_UNKNOWN)
still gets write_reason(p, PSCR_UNKNOWN) invoked when userspace writes
"unknown" or "0" to reason, while struct pscrr_provider_ops does not
document that write_reason() must accept PSCR_UNKNOWN to clear the slot.
Checking supported_reasons first or documenting the mandatory clear
contract in include/linux/pscrr.h would keep the behavior and API aligned.

[ ... ]

> +	if (p->dev) {
> +		ret =3D sysfs_create_link(&dir->kobj, &p->dev->kobj, "device");
> +		if (ret)
> +			goto err_del;
> +	}
> +
> +	/* pscrr_lock only serialises pscrr_dirs against concurrent (un)registr=
ation. */
> +	scoped_guard(mutex, &pscrr_lock)
> +		list_add_tail(&dir->node, &pscrr_dirs);
> +
> +	return 0;
> +
> +err_del:
> +	kobject_del(&dir->kobj);
> +	ida_free(&pscrr_ida, dir->id);
> +	kobject_put(&dir->kobj);
> +	return ret;
> +}

[Severity: Low]
This isn't a bug, but pscrr_provider_register() mixes goto err_del
unwinding with scoped_guard(mutex, &pscrr_lock).  Since err_del has only
one caller, inlining the cleanup in the sysfs_create_link() error branch
avoids mixing goto and scope-based cleanup helpers.

[ ... ]

> +	p =3D devm_kzalloc(dev, sizeof(*p), GFP_KERNEL);
> +	if (!p)
> +		return ERR_PTR(-ENOMEM);
> +
> +	p->name =3D name;
> +	p->dev =3D dev;
> +	p->ops =3D ops;
> +	p->supported_reasons =3D supported_reasons;
> +	p->priv =3D priv;
> +
> +	ret =3D pscrr_provider_register(p);
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	ret =3D devm_add_action_or_reset(dev, pscrr_provider_devm_release, p);
> +	if (ret)
> +		return ERR_PTR(ret);
> +
> +	return p;
> +}

[Severity: Low]
Should devm_pscrr_provider_register() release p with devm_kfree() when
registration fails?

Because PSCRR registration is optional for drivers, a caller that warns
and continues probing after an error leaves the unused struct
pscrr_provider attached to dev's devres list until unbind.

[ ... ]

> +static void pscrr_record_current(void)
> +{
> +	enum psc_reason first =3D get_psc_first_reason();
> +	enum psc_reason last =3D get_psc_reason();
> +	struct pscrr_provider_dir *dir;
> +
> +	list_for_each_entry(dir, &pscrr_dirs, node)
> +		pscrr_do_record(dir, dir->policy =3D=3D PSCRR_RECORD_FIRST ?
> +					     first : last);
> +}

[Severity: Medium]
Can a concurrent set_psc_reason() cause pscrr_record_current() to wipe a
recorded reason with PSCR_UNKNOWN?

set_psc_reason() in kernel/reboot.c writes psc_last_reason before latching
psc_first_reason with try_cmpxchg(), with no release/acquire ordering
between them.  During reboot or shutdown, a concurrent hardware-protection
trigger on another CPU can publish psc_last_reason before psc_first_reason
is visible:

CPU0                                CPU1
pscrr_reboot_notifier()
                                    __hw_protection_trigger()
                                      set_psc_reason(PSCR_UNDER_VOLTAGE)
                                        WRITE_ONCE(psc_last_reason, ...)
  get_psc_reason() !=3D PSCR_UNKNOWN
  pscrr_record_current()
    first =3D get_psc_first_reason()  <-- still sees PSCR_UNKNOWN
    pscrr_do_record(dir, first)
      write_reason(p, PSCR_UNKNOWN) <-- wipes slot, clears dir->recorded
                                        try_cmpxchg(&psc_first_reason, ...)

Because pscrr_do_record() treats PSCR_UNKNOWN as an unconditional slot
clear, every recorder using the default PSCRR_RECORD_FIRST policy has its
persistent slot erased (even if a reason was already recorded via sysfs).
Latching psc_first_reason before publishing psc_last_reason with
release/acquire ordering, and falling back to last (or skipping
PSCR_UNKNOWN) in pscrr_record_current(), would close this window.

> +
> +static int pscrr_reboot_notifier(struct notifier_block *nb,
> +				 unsigned long action, void *unused)
> +{
> +	guard(mutex)(&pscrr_lock);
> +
> +	/*
> +	 * A reboot, halt or power-off that reaches here with no more specific
> +	 * reason is software-initiated by definition. Record it as such rather
> +	 * than leaving it unattributed; a real cause set earlier (thermal,
> +	 * under-voltage, ...) is already latched and left untouched.
> +	 */
> +	if (get_psc_reason() =3D=3D PSCR_UNKNOWN)
> +		set_psc_reason(PSCR_SOFTWARE);
> +
> +	pscrr_record_current();
> +
> +	return NOTIFY_DONE;
> +}

[Severity: Low]
Can the check-then-set in pscrr_reboot_notifier() overwrite a concurrent
hardware-protection reason in psc_last_reason?

Hardware-protection paths call __hw_protection_trigger() ->
set_psc_reason() without holding pscrr_lock, and set_psc_reason()
unconditionally overwrites psc_last_reason:

CPU0                                CPU1
pscrr_reboot_notifier()
  get_psc_reason() =3D=3D PSCR_UNKNOWN
                                    __hw_protection_trigger()
                                      set_psc_reason(PSCR_UNDER_VOLTAGE)
  set_psc_reason(PSCR_SOFTWARE)
    WRITE_ONCE(psc_last_reason, ...) <-- clobbers PSCR_UNDER_VOLTAGE
  pscrr_record_current()
    last =3D get_psc_reason()          <-- persists PSCR_SOFTWARE

Recorders configured with record_policy=3Dlast then persist PSCR_SOFTWARE
instead of the hardware-protection fault.  Using an atomic
compare-and-exchange when setting the fallback reason would avoid
clobbering a concurrent fault.

[ ... ]

> +static const unsigned long
> +pscrr_reset_source_supported[BITS_TO_LONGS(PSCR_REASON_COUNT)] =3D {
> +	BIT(PSCR_UNDER_VOLTAGE) | BIT(PSCR_OVER_TEMPERATURE) |
> +	BIT(PSCR_POWER_ON) | BIT(PSCR_WATCHDOG) | BIT(PSCR_SOFTWARE) |
> +	BIT(PSCR_EXTERNAL),
> +};

[ ... ]

> +	for (i =3D 0; i < ARRAY_SIZE(pscrr_reset_source_map); i++)
> +		if (!strcmp(name, pscrr_reset_source_map[i].name)) {
> +			pscrr_reset_source_reason =3D pscrr_reset_source_map[i].reason;
> +			break;
> +		}
> +
> +	ret =3D pscrr_provider_register(&pscrr_reset_source_provider);

[Severity: Low]
Can the reset-source provider report "unknown" even though
pscrr_reset_source_supported omits BIT(PSCR_UNKNOWN)?

If /chosen/reset-source contains a bootloader string not in
pscrr_reset_source_map[] (such as barebox "UNK" or "JTAG"),
pscrr_reset_source_reason stays PSCR_UNKNOWN while the provider is still
registered, so reading reason emits a token not listed in
supported_reasons.

[ ... ]

> +static void __exit pscrr_core_exit(void)
> +{
> +	pscrr_provider_unregister(&pscrr_reset_source_provider);
> +	unregister_reboot_notifier(&pscrr_reboot_nb);
> +	kobject_put(pscrr_root);
> +	pscrr_root =3D NULL;
> +	ida_destroy(&pscrr_ida);
> +}

[Severity: Low]
Is pscrr_core_exit() dead code while CONFIG_PSCRR is bool?

Because menuconfig PSCRR in drivers/power/reset/pscrr/Kconfig is bool,
pscrr_core_exit(), module_exit(), and the MODULE_* macros cannot be used
for unloading, and the comment in pscrr_provider_register() about
pscrr_root being cleared at core exit describes an unreachable transition.
If CONFIG_PSCRR were later changed to tristate, pscrr_core_exit() would
also drop pscrr_root and destroy pscrr_ida without checking or tearing
down other providers still in pscrr_dirs.

> +
> +/* Bring the core up before device drivers probe and register providers.=
 */
> +subsys_initcall(pscrr_core_init);

[Severity: Medium]
Does registering pscrr_core_init() at subsys_initcall() cause early
built-in providers to fail permanently with -ENODEV?

In drivers/Makefile, drivers/power/ is linked after soc/, regulator/,
reset/, mfd/, spi/, rtc/, and i2c/ (and pscrr/ is linked after earlier
subsys_initcall drivers in drivers/power/reset/Makefile).  Any built-in
PMIC or reset-controller driver probing before pscrr_core_init() runs hits
the !pscrr_root check in pscrr_provider_register() and fails with -ENODEV
instead of registering or deferring probe.

Since kernel_kobj, reboot_notifier_list, and of_chosen are already ready
before do_initcalls(), moving pscrr_core_init() to core_initcall() or
postcore_initcall() (and/or returning -EPROBE_DEFER before init completes)
would prevent these failures.

> diff --git a/include/linux/pscrr.h b/include/linux/pscrr.h
> new file mode 100644
> index 0000000000000..f46571422a41f
> --- /dev/null
> +++ b/include/linux/pscrr.h
> @@ -0,0 +1,108 @@

[ ... ]

> +/**
> + * struct pscrr_provider_ops - Provider callbacks.
> + * @read_reasons: Fill @reasons with the complete set this source observ=
ed.
> + *		@reasons is a bitmap of PSCR_REASON_COUNT bits; set members
> + *		with set_bit(PSCR_x, reasons). Return 0 on success or a
> + *		negative errno. Required. Driver state is reached via p->priv.
> + * @write_reason: Persist @reason. Called from the reboot notifier for
> + *		recorder-capable providers so the cause survives the power
> + *		cycle. Leave NULL for read-only hardware sources.
> + *
> + * A const ops table per provider type; extend it with new callbacks wit=
hout
> + * touching the registration signature or existing callers.
> + */
> +struct pscrr_provider_ops {
> +	int (*read_reasons)(struct pscrr_provider *p, unsigned long *reasons);
> +	int (*write_reason)(struct pscrr_provider *p, enum psc_reason reason);
> +};

[Severity: Low]
Should struct pscrr_provider_ops document the concurrency, execution
context, and lock-ordering rules for its callbacks?

reason_show() invokes read_reasons() without holding pscrr_lock, whereas
reason_store() and pscrr_reboot_notifier() invoke write_reason() under
pscrr_lock, so read_reasons() can run concurrently with other
read_reasons() calls and with write_reason().  write_reason() is also
invoked from sysfs rather than only the reboot notifier, and a driver
adding its own mutex around both callbacks must not hold it across
pscrr_provider_unregister() or kobject_del() will ABBA deadlock with
pscrr_lock.  Either serializing read_reasons() under pscrr_lock or
documenting these expectations here would clarify the contract for
provider drivers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-pscrr-fram=
ework-v18-0-51cecce4faf5@oss.qualcomm.com?part=3D5
