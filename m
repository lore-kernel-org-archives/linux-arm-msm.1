Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874915;
	b=gAc+V7XiPd+7a3vLjf1BMKKVRzftMz4sdWfz3np6FHxq6V/oJKfjY6ynnCCTxGuYb5ch
	 o874HR6nnm5VMtyOo/DyR0Ud3cukYqwbcnC/Q0xfhHReTnU+VP9bnSFBNwRgY+zW10uY1
	 pJ87TldKEvOyGc1x41jX8mKAxLbpwXC7Vl58v4qqHOIGaMpE5ruGpJe+rF+PZXV9tS+52
	 0jxSRGVSsnDwZVYOGWuwr8RvjG3aR5BU8tuDZekkNe9HPthY+izqh2lKwmEIpiabAdnK4
	 LBK83lLSDSlhqlofpMoYYveIx78BaUf309uXrZObpKMu9FSYUX4zgAH5qznu+avc8iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0PKPhxa4Z+K7L2d4FPV1aoITyQg1U1rMyj0WMvErsz8=;
	b=kt7BwJW3Jm1LW2/8SFdvJmB5IamaOpLII3dQI+r4EzNVMGK2gpsP/LPdAEmXcJfmT1DC
	 ijIwXwhdOyLbffH6zMc2p4z3/cR8ucxNP+kvafnxxJ5SHuiccpdO9dtHVdzUaxFSFzDV7
	 4dvKIBdDvOC09TtSa8pfZ9OQ7bh9wjysqzNzFJ8kcL1tz//5FJuPLf0t5BFO8xDa+0gSc
	 /z3nBSzkrjXbusd2c4hgr+GkzRrjopQ85d+BKFXA9o3xmjGQnla3y/Kx8tRLYakvxEPqs
	 qeGkptfuKM2LrnEMTw+ljI9sNU2Fq6YGVWDPINjLpN+YMICQrnGRCrSS67QQ1lfbcCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIoY0gWI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B309606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 07:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PIoY0gWI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17011F000C4;
	Sat,  2 Jan 2027 07:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798874915;
	bh=0PKPhxa4Z+K7L2d4FPV1aoITyQg1U1rMyj0WMvErsz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PIoY0gWIUxVaqAKkbMK8viCUMG7/QvgxjGZNl35OSUOebw5jZ8cyec7OQMbwabJ8l
	 /tj4IU0zlNkRcNbz4ufglvyCrVRm3ION3Xgf46A2OXdb3VgCCKwsBTXAM0d2NlclbP
	 2a2+a4Iq753pAeiY4LTH//V405pbTOiGQ1Ij5OFV/u794hHpGVnUuY6VGfD/3IbYUy
	 XekDHLe/2sFgmJCf19+lhjYNEx1c4l8kR/oQsHT+fWb93NmsE7v2FlqZtpYcs3eWIH
	 1JELUhf5MmiODaVsyCS9/y4YMy1pVNqf/VFrjWiyZOV+fuekAi8DvkXgIWNsZirE8F
	 y8prGds1fRDQw==
Message-ID: <sashiko-outbox-295238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 6/6] Documentation: Add sysfs documentation for
 PSCRR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faruque Ansari" <faruque.ansari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20270102-pscrr-framework-v18-6-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
 <20270102-pscrr-framework-v18-6-51cecce4faf5@oss.qualcomm.com>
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
Date: Sat, 02 Jan 2027 07:28:34 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] Documentation: sysfs-kernel-pscrr omits unknown (0)
  clear/unlatch semantics
- [Low] Documentation: pscrr decimal index doc contradicts base-0
  pscrr_parse_reason()
- [Low] Documentation: bare providerN in sysfs-kernel-pscrr breaks
  AbiRegex matching
- [Low] Documentation: pscrr reset-source reports unknown omitted in
  supported_reasons
--

commit d3e8cd6bd06bea940fb20fec94e9a8945628d45e
Author: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

Documentation: Add sysfs documentation for PSCRR

This commit adds ABI documentation for the /sys/kernel/pscrr/ sysfs
interface, covering the per-provider directories and their attributes.

> diff --git a/Documentation/ABI/testing/sysfs-kernel-pscrr b/Documentation=
/ABI/testing/sysfs-kernel-pscrr
> new file mode 100644
> index 0000000000000..6509f8e28037d
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-kernel-pscrr
> @@ -0,0 +1,108 @@

[ ... ]

> +What:		/sys/kernel/pscrr/providerN/name

[Severity: Low]
Will tools/docs/get_abi.py match these per-provider What: entries?

AbiRegex.re_whats in tools/lib/python/abi/abi_regex.py expands bracketed
placeholders and single X/Y/Z letters, but leaves a bare N literal.  All
six providerN entries fail to match live /sys/kernel/pscrr/provider0/*
nodes and get reported as undocumented ABI; provider<N> or providerX works.

[ ... ]

> +		The attribute is writable only for providers that can record
> +		a reason; for a pure hardware source it is read-only. A write
> +		records one reason and accepts either a reason token or its
> +		decimal index. The tokens and their stable numeric values are:

[Severity: Low]
Does pscrr_parse_reason() actually restrict numeric writes to decimal?

In drivers/power/reset/pscrr/pscrr.c, pscrr_parse_reason() calls
kstrtouint(buf, 0, &val) with base 0 rather than 10.  Zero-padded input
such as 010 is silently parsed as octal 8 (software) instead of 10 (rtc),
and hex values like 0xa are accepted.

Either pscrr_parse_reason() should pass base 10 or this document should
specify base-0 integer parsing.

[ ... ]

> +What:		/sys/kernel/pscrr/providerN/supported_reasons
> +Date:		January 2027
> +KernelVersion:	7.5
> +Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
> +Description:
> +		(RO) Space-separated list of the reason tokens (see "reason")
> +		this provider is able to report or record. A provider that
> +		supports every reason lists them all.

[Severity: Low]
Does the built-in reset-source provider follow this contract for unknown?

In drivers/power/reset/pscrr/pscrr.c, pscrr_reset_source_supported omits
BIT(PSCR_UNKNOWN).  When /chosen/reset-source holds an unrecognized string,
pscrr_register_reset_source() leaves pscrr_reset_source_reason as
PSCR_UNKNOWN, so pscrr_reset_source_read() still emits unknown.

Either the reset-source provider should match supported_reasons or this
attribute should note that unknown may be reported even when unlisted.

[ ... ]

> +What:		/sys/kernel/pscrr/providerN/record_policy
> +Date:		January 2027
> +KernelVersion:	7.5
> +Contact:	Oleksij Rempel <o.rempel@pengutronix.de>
> +Description:
> +		(RW) Policy used when more than one reason is recorded during a
> +		single power cycle. Present only for providers that can record
> +		(see "caps"). Valid values are:
> +
> +		=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
> +		first  keep the first reason recorded this cycle (the
> +		       root cause); this is the default
> +		last   overwrite with the most recently recorded reason
> +		=3D=3D=3D=3D=3D  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D

[Severity: Low]
Should this document how unknown (0) and latched writes behave under
record_policy=3Dfirst?

In drivers/power/reset/pscrr/pscrr.c, pscrr_do_record() handles
PSCR_UNKNOWN before both the supported_reasons and PSCRR_RECORD_FIRST
checks.  Writing unknown (0) clears the slot and resets dir->recorded to
unlatch the recorder even when unknown is not in supported_reasons.

While latched under first, writes of supported non-unknown reasons also
silently succeed as no-ops without updating the slot.  Without documenting
this, userspace cannot tell how to clear a recorded reason or what to
expect when writing to a latched provider.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-pscrr-fram=
ework-v18-0-51cecce4faf5@oss.qualcomm.com?part=3D6
