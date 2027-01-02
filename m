Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875001;
	b=OfjGB2seWyInQGtMbKnWDOe7bs0XiQY30zxAloI8ul/PqslFW6Ehi/JPBqFdm5yag6bq
	 G/je2RsNJxTpJeVtmj6fS58PQzRputp3UePat+O9JzUKg2oxi8f9NOza4n35QOkhU0GVN
	 9G+4ZISnliISlaxMrAwm3ZmgEZrZ6qXj4q0skea5ltldFsFyEGFGi1y+e8dYnPKdQEGw6
	 Eu+K1D9eU1NXQwfN1PcWOHecYZpKOPkmx4uvwrbGGp989BKEjzNmXkFqgjQ85DhwASl17
	 zDnXPZ3PWyWZfCGu1dM0akntnDTKEGKoN5bEohPOxUdZLw2cNpHCDvohIpK4tU73LfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875001;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=K9XGiN6ahfV10ZTcNAQ9SEgO/Qbw+FtPjRtaeUAwGNQ=;
	b=czlA1iN/IWZLgmN/LbdqTwStBoh/OWpcALJiyEvROIS6vSX8ENmQSD4jYiwUlqQ3cybP
	 9ZkneGduCuqC4bCNVhhTvEzUIBEftprS1kW7GA5dF2gExb/egjTGS4dNi5mQ5VgUs9AN1
	 NdOLCpwyFC3Jg+nIwZ2WC9on44YGwuvc9RC1zyqC3Kl6WtgcwJ+QW6Lia3Zsl/zqn44fL
	 mPf2f7/65oMHh0/+/5vmj1AC97e8tsocOj/YMf6wYVn6FlPb3iGEDNrdlYPLqF4NN68tX
	 Mfxz1DI/M8KH8UV8kq3Ed1QkyXFhpJuce4F3vd945Uwk+NEZnHxhH7YjwVG95u3AOtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glOv8WtE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6169606A68B
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 07:30:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=glOv8WtE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 645221F000C4;
	Sat,  2 Jan 2027 07:30:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798875001;
	bh=K9XGiN6ahfV10ZTcNAQ9SEgO/Qbw+FtPjRtaeUAwGNQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=glOv8WtEtMzA1pnxDb2LoCuRl53U47AcFqb5zZW5B2H61X0VQU7BKCH+xDxt3W0yd
	 ziYxUzfJ+xmmgdpmJbtQEvQIjAD0U0WtDyd/bMZUB6QctrR9KpttktMDN+aYXDPzJv
	 i93GbqcNfUPIztaFGrPx/jEX2vqLKWbaKPP2/Z7H8rrvl3UKf/R8oJq5QQj+FUHCtZ
	 T0yKepzyo0Pr24z8mBMi8Jc//I0P0GhJIguqwDgV4Z8yU/tgjaB+oVlLA3VUXv3U34
	 UAg9ykKlibridqZx+zKYz+7yGvqqK3wu+JeFi963G3vXr7jQLbBmcPgjg01xZsKkqM
	 wF7NzudBXzHlQ==
Message-ID: <sashiko-outbox-295240@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 2/6] reboot: hw_protection_trigger: use standardized
 numeric shutdown/reboot reasons instead of strings
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faruque Ansari" <faruque.ansari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20270102-pscrr-framework-v18-2-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
 <20270102-pscrr-framework-v18-2-51cecce4faf5@oss.qualcomm.com>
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
Date: Sat, 02 Jan 2027 07:30:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] reboot: race between psc_last_reason and psc_first_reason in
  set_psc_reason()
- [Low] reboot: commit message omits get_psc_first_reason() and leaks
  draft metadata
--

commit 3b1e6491a5f1e30f14e9b88dea94e23732e3b7e8
Author: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

> reboot: hw_protection_trigger: use standardized numeric shutdown/reboot r=
easons instead of strings
>
> Prepares the kernel for the Power State Change Reason (PSCR) recorder,
> which will store shutdown and reboot reasons in persistent storage.
>
> Instead of using string-based reason descriptions, which are often too
> large to fit within limited storage spaces (e.g., RTC clocks with only 8
> bits of battery-backed storage), we introduce `enum psc_reason`. This
> enumerates predefined reasons for power state changes, making it
> efficient to store and retrieve shutdown causes.
>
> Key changes:
> - Introduced `enum psc_reason`, defining structured reasons for power sta=
te
>   changes.
> - Replaced string-based shutdown reasons with `psc_reason` identifiers.
> - Implemented `get_psc_reason()` and `set_psc_reason()` for tracking the
>   last shutdown cause.
> - Added `psc_reason_to_str()` to map enum values to human-readable string=
s.
> - Updated `hw_protection_trigger()` to use `psc_reason` instead of string
>   parameters.
> - Updated all consumers of `hw_protection_trigger()` to pass an appropria=
te
>   `psc_reason` value instead of a string.
> - All structured logs now go through a single `pr_emerg()` in
>   `__hw_protection_trigger()`, providing consistent output:
>     HARDWARE PROTECTION <action>: <reason-code> (<reason-string>)
>
> Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
> Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
> Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
> Acked-by: Mark Brown <broonie@kernel.org>
> Acked-by: Tzung-Bi Shih <tzungbi@kernel.org>
> Acked-by: Daniel Lezcano <daniel.lezcano@linaro.org>
> Reviewed-by: Bradley Morgan <brads@mainlining.org>
> Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/202610130313.ziYum5Kq-lkp@i=
ntel.com/
> Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
>
> changes v18:
> - regulator: core: don't fall through to an emergency shutdown on
>   non-fatal events; the default case in regulator_handle_critical() now
>   returns (Sashiko).
> - Latch psc_first_reason atomically with try_cmpxchg() so a hardirq
>   regulator notifier cannot race a process-context trigger (Sashiko).
>
> changes v17:
> - Fix macsmc-power build failure (reported by the kernel test robot)
>   caused by hw_protection_trigger() API update.
> - Use the appropriate PSC reason enum instead of a string argument.
>
> changes v16:
> - Add Reviewed-by tag from Bradley Morgan.
> - Add Reviewed-by tag from Daniel Lezcano.
> - Remove unused PSCR_MAX_REASON macro - Daniel Lezcano.
> - Rename "Invalid" string to "Invalid reason" - Daniel Lezcano
> changes v12:
> - drop Tested-by: Faruque Ansari and Francesco Valla; the end-to-end
>   recording flow they tested has been reworked (multi-provider) and the
>   recorder driver is no longer part of the series - re-testing is welcome
> changes v10
> - regulator_handle_critical: set pscr =3D PSCR_UNKNOWN for default case
> - add Acked-by: Daniel Lezcano ..
> changes v9:
> - Remove redundant pr_crit() messages before hw_protection_trigger()
> - Replace psc_reason_to_str() switch with static const string array
> - Mark psc_last_reason as static
> changes v8:
> - add Acked/Reviewed-by.
> changes v6:
> - added in this version
> (cherry picked from commit 29591d88486c392e2264de73c4e90106f181b33c)

[Severity: Low]
Should the commit message also describe get_psc_first_reason() and the
first-reason latching added to set_psc_reason()?  The Key changes list only
mentions get_psc_reason() and set_psc_reason() tracking the last shutdown
cause, leaving the new exported API undisclosed.

The commit description also retains the per-version changelog blocks
(changes v18 through changes v6) and a dangling cherry-pick line above the
--- separator.

[ ... ]

> diff --git a/kernel/reboot.c b/kernel/reboot.c
> index fe7973bff6202..53a0955538277 100644
> --- a/kernel/reboot.c
> +++ b/kernel/reboot.c

[ ... ]

> @@ -51,6 +52,8 @@ int reboot_default =3D 1;
>  int reboot_cpu;
>  enum reboot_type reboot_type =3D BOOT_ACPI;
>  int reboot_force;
> +static enum psc_reason psc_last_reason =3D PSCR_UNKNOWN;
> +static enum psc_reason psc_first_reason =3D PSCR_UNKNOWN;

[ ... ]

> +enum psc_reason get_psc_first_reason(void)
> +{
> +	return READ_ONCE(psc_first_reason);
> +}
> +EXPORT_SYMBOL_GPL(get_psc_first_reason);

[ ... ]

> +void set_psc_reason(enum psc_reason reason)
> +{
> +	enum psc_reason expected =3D PSCR_UNKNOWN;
> +
> +	WRITE_ONCE(psc_last_reason, reason);
> +
> +	/*
> +	 * Latch the first meaningful reason of this boot as the root cause, so
> +	 * that a later event overwriting the last reason does not hide it from
> +	 * a recorder using the "first" record policy. Use try_cmpxchg() so the
> +	 * latch is atomic against concurrent callers, e.g. a hardirq regulator
> +	 * notifier racing with a process-context trigger.
> +	 */
> +	if (reason !=3D PSCR_UNKNOWN)
> +		try_cmpxchg(&psc_first_reason, &expected, reason);
> +}
> +EXPORT_SYMBOL_GPL(set_psc_reason);

[Severity: Medium]
Can updating psc_last_reason and psc_first_reason in two separate steps
expose an inconsistent pair to concurrent readers or drop the first fault
reason?

Between WRITE_ONCE(psc_last_reason, reason) and try_cmpxchg() on
psc_first_reason, a concurrent reader sees a non-PSCR_UNKNOWN last reason
together with PSCR_UNKNOWN as the first reason:

CPU0                                CPU1
set_psc_reason(reason)
  WRITE_ONCE(psc_last_reason, ...)
                                    pscrr_reboot_notifier()
                                      get_psc_reason() !=3D PSCR_UNKNOWN
                                      pscrr_record_current()
                                        get_psc_first_reason()
                                          <-- returns PSCR_UNKNOWN
  try_cmpxchg(&psc_first_reason,
              &expected, reason)

In commit "power: reset: Introduce PSCR Recording Framework for Non-Volatile
Storage", pscrr_reboot_notifier() skips setting PSCR_SOFTWARE when
get_psc_reason() is not PSCR_UNKNOWN, and pscrr_record_current() then passes
PSCR_UNKNOWN from get_psc_first_reason() to PSCRR_RECORD_FIRST recorders,
clearing the slot instead of recording the shutdown cause.

Two concurrent writers (such as a process-context thermal trigger preempted
by a hardirq regulator notifier) can also lose the first event from both
fields if the second call runs between WRITE_ONCE() and try_cmpxchg(),
leaving both psc_first_reason and psc_last_reason set to the second reason.

Packing both reasons into a single atomic word updated with an
atomic_try_cmpxchg() loop would keep set_psc_reason() lock-free and
hardirq-safe while guaranteeing consistent updates and snapshots.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-pscrr-fram=
ework-v18-0-51cecce4faf5@oss.qualcomm.com?part=3D2
