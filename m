Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157563;
	b=qi/mKH1I8Wy6MM2GkjqRlOMSMn4B8wKM+C2yZccYAugJ1sod227jtoWxllWZC7lRm9uy
	 8HWJdfdY/+IaZ3uh3ac+Ai3W/uYQ6KPYebT4OSKNpjBWLgSK/nza7mMhXt30mi2Ksgo1j
	 QuyFoR+lnT0LMRk9GLjRSIzp5Rg/4ge0Zl2ltAtKquZeRYRmKp4TUmCieoAAv0fQvGzDP
	 ulYC2R4Yi9/zzQ3nCPKNu8WOqey+OKoniLWtmIJo86zYuATm6zbuQsU8kVYluj3oXQwDu
	 vvJKeETuMxMQEFrqv3QFv02mN4evqy9Ld2zQPtmMDtDgw7rwKLM1vtJehoqxxqmnJ4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157563;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MOgKe7dYjUD81pFlGdBSnGJLXoykdf7vPRfyjJlvdrQ=;
	b=vGP6hM2Cb0Pht1VQ6IZ0r75mhf/djzxF4Ek7UQQcrpitTr48Rx2s9txKJvmridgcQq6A
	 TTlrJySP9pIO6Jn4GevXwEkSTgbZIP4DUA33alrH7qmnvVR7/VqVJ/qmxiRVZxduC99VI
	 Iy2Ee594RdVC88ZvDmdo/5EIMLSXXjckw4sl5aq4r81tS+ZYvGnLuFym2nsUoooDVZW92
	 A0e/zwPXqEnV0UNcHDJ1+h7JlyrH0g2x4GRaqo6X1B90de67gi6s1duW+sjgn5awbGR+k
	 OSs0Cx99v50hmWrlxPH36h6apGQc0TG4cgysqjAx6+TTv9ifxJk4tMP11ta0vyjM3gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0zC6LBM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9607606A333
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:12:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0zC6LBM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B091F008B0;
	Fri, 25 Dec 2026 00:12:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157562;
	bh=MOgKe7dYjUD81pFlGdBSnGJLXoykdf7vPRfyjJlvdrQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h0zC6LBMxxhYYkvptmCBlh6OhP/+y+mYZpRPK8/QkELWR4NI31I/pJ3r/9R3P2QZ6
	 SE9aY6TcC5GzQpWkiXr712STf+XpKtWfwBmQqO7LsAacX0RtEZ8Skkdwlpxh2b176C
	 4cZ4x9wf3erLMjAHdU0/ZlVs1UQWdOpbK9sGQan3oFDMP2/iSE8q1JvZUOpsvVdxOg
	 XWTLhbxUYLj58UK9MgDmKQdoWS5wVlVYSEi6Chyh9ewXMex6enERxaxevXx4BDpMEe
	 N//dHQKu5Q9SYYe5ua7ySr/tnFOvkKwnN6lwC38ltwSWnm6h8PyjlnY1aD4hceqyh4
	 EqYH62MVas19A==
Message-ID: <sashiko-outbox-287768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] power: supply: qcom_battmgr: reject overflowing
 capacity
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261224234543.2358139-1-shawnq1@163.com>
References: <20261224234543.2358139-1-shawnq1@163.com>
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
Date: Fri, 25 Dec 2026 00:12:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] power: supply: qcom_battmgr: -ERANGE on BAT_INFO breaks all
  supplies
- [Medium] power: supply: qcom_battmgr: status.capacity wraps and clamps
  to 100%
- [Low] power: supply: qcom_battmgr: U32_MAX / 1000 bound wraps signed
  intval
--

commit e0bc7522174d12b97e54cac923f7640e6b21b16a
Author: Shawn Shao <shawnq1@163.com>

power: supply: qcom_battmgr: reject overflowing capacity

This commit rejects SC8280XP BATTMGR_BAT_INFO responses whose
last_full_capacity would overflow a 32-bit value when scaled to micro-units,
widens the percentage numerator to 64 bits, and caps the reported percentage
at 100.

> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/q=
com_battmgr.c
> index 9015e735941de..6572436c659a5 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c

[ ... ]

> @@ -1419,11 +1423,19 @@ static void qcom_battmgr_sc8280xp_callback(struct=
 qcom_battmgr *battmgr,
>  			goto out_complete;
>  		}
> =20
> +		last_full_capacity =3D le32_to_cpu(resp->info.last_full_capacity);
> +		if (last_full_capacity > U32_MAX / 1000) {
> +			dev_warn(battmgr->dev,
> +				 "ignoring battery information with out-of-range capacity\n");
> +			battmgr->error =3D -ERANGE;
> +			goto out_complete;
> +		}

[Severity: Medium]
Can rejecting the whole BATTMGR_BAT_INFO response with -ERANGE break all
four power supplies when firmware reports an unknown capacity?

SC8280XP BATTMGR_BAT_INFO mirrors ACPI _BIX, where 0xffffffff marks an
unknown capacity (such as when no battery is present).  When
qcom_battmgr_update_info() fails, qcom_battmgr_bat_sc8280xp_update() exits
before setting info.valid or calling qcom_battmgr_update_status().

Since battery, AC, USB, and wireless get_property() callbacks all go
through qcom_battmgr_bat_sc8280xp_update(), every read on all four
supplies fails with -ERANGE and aborts power_supply_uevent(), which only
ignores -ENODEV, -ENODATA, and -EINVAL.

Leaving info.valid false also re-triggers the unratelimited dev_warn() on
every read.  Treating an out-of-range last_full_capacity as unavailable
(for example storing 0 so capacity reports -ENODATA) would avoid breaking
unrelated properties and charger supplies.

[ ... ]

> -		battmgr->info.last_full_capacity =3D le32_to_cpu(resp->info.last_full_=
capacity) * 1000;
> +		battmgr->info.last_full_capacity =3D last_full_capacity * 1000;

[Severity: Low]
Should this bound be INT_MAX / 1000 instead of U32_MAX / 1000?

qcom_battmgr_bat_get_property() assigns battmgr->info.last_full_capacity
to signed val->intval for CHARGE_FULL and ENERGY_FULL, which sysfs formats
with %d.  Values above INT_MAX / 1000 pass this check yet wrap to negative
numbers in userspace.

[ ... ]

> @@ -1479,9 +1491,10 @@ static void qcom_battmgr_sc8280xp_callback(struct =
qcom_battmgr *battmgr,
>  			 * and convert the divider back to m{W/A}h, which can be
>  			 * done without any loss of precision.
>  			 */
> -			battmgr->status.percent =3D
> -				(100 * le32_to_cpu(resp->status.capacity)) /
> -				(battmgr->info.last_full_capacity / 1000);
> +			capacity_percent =3D
> +				div_u64(100ULL * le32_to_cpu(resp->status.capacity),
> +					battmgr->info.last_full_capacity / 1000);
> +			battmgr->status.percent =3D min_t(u64, capacity_percent, 100);

[Severity: Medium]
Does clamping capacity_percent to 100 mask an overflowing or unknown
resp->status.capacity?

Earlier in BATTMGR_BAT_STATUS, battmgr->status.capacity is still computed
as le32_to_cpu(resp->status.capacity) * 1000 without a range check.  If
firmware reports 0xffffffff (the ACPI _BST unknown sentinel) or another
value above U32_MAX / 1000, status.capacity wraps in 32-bit arithmetic.

That exposes a corrupted or negative CHARGE_NOW/ENERGY_NOW and can break
the POWER_SUPPLY_STATUS_FULL check, while min_t(u64, capacity_percent,
100) silently reports 100% for POWER_SUPPLY_PROP_CAPACITY instead of
marking capacity unavailable (-ENODATA).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224234543.2358=
139-1-shawnq1@163.com?part=3D1
