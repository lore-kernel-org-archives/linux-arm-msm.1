Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798752899;
	b=1rUJaBUK5kBHx8RJbCY/4qQW7qtIOibrnsARcihxxNm1RaEF15XhfG7dYJnWXN8GtV8d
	 SE9tQzEQw99nSBmlohJ/AZqFFxIEY6w/xWfhqVU+8HgL1Ow6U20PPrG6nPiqjacx06CJh
	 sVBW9emeYPatSnCBz9o3z0fzexkl/jo+xy5oc32kCpA7eeObXBFc7BOoQlpnMmBhQNFMB
	 Bt64JX2gpDaDWnCXAhNflGqx4vr6HSeP1eF/5/ymodOrFCHbM3K/OxMGrA2uMhvWLkKvB
	 JgV7QilZh1z2tcJkUVTSJjbk6kWcqYB5NWopfqU93oZ7ptrj5JKhK7BjuM4/y8I/XOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798752899;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=knwROJ5NtsLJvLllKtj9phJucXnyyiP09T41hPOSiwE=;
	b=Ev8/ey7pq+2VLAyC7MSAuvCFOEJcZoNFz/o76fKaos2nmfhaGTThscy76W7vEgaOFFGe
	 1kdM4aIXBpApEF9AE35etuHxLPjQ8SdtnXLJCeTW3kHrEK7pHnrfgHiIi6h2bMk0XjUXV
	 s70KWzXgSITy3PaxY0uQfZU5yywGidHTQ8xHyAgtWIvcmYWE91An7AdDXw9hI4PR6Cr4z
	 lVaU5QJJd4fmsqB6auRxOpg55u/UN8sopghlAkhJUA68diUAopnflQclSrmZ20j8dqcUQ
	 FcdUwpUGJdJP49dqA/9UaEVHnHLi3oulhHdETb5hwW0AaRKE9DlyHbBhyqLzBTSjpBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMumJAU+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B166606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 21:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMumJAU+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B641F000C4;
	Thu, 31 Dec 2026 21:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798752898;
	bh=knwROJ5NtsLJvLllKtj9phJucXnyyiP09T41hPOSiwE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gMumJAU+u8j/aBNesElJn+p36iYIUelEhQ80JIE64Q8duqKPVuEp7w2Vw8xUUmEOT
	 3UalT50KhDXfFraa1yNcVzErzxm0bf+fXBzhhb8PkzMMbkhzGoOoEh504H7HD9pdhF
	 Ov6PrWvsh2Mc1318rRzu1EOgaHBwY/m080Hysidr+jwxNKAnw/cPhGBIUeaedfRl9o
	 gn+gEQLYt/C8enWFa9vS+Vj5u1W2rUNRFO6qBLpNAO4YZXkJ/nz9os2Ut/QZovpNpW
	 IbdBNorzDeXqwl0uRbao61rMFyDJozpZQpc+gMOjujtk8LLWWKKxigCpWrfoNqC7zt
	 eJDSoiPQRS6EA==
Message-ID: <sashiko-outbox-294282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/4] power: supply: lenovo_yoga_c630_battery: fix
 deadlock on unit change
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261231211241.900903-2-sashal@kernel.org>
References: <20261231211241.900903-1-sashal@kernel.org>
 <20261231211241.900903-2-sashal@kernel.org>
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
Date: Thu, 31 Dec 2026 21:34:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] power: supply: wrong-unit reads before old bat_psy unregister
--

commit 949473112d68fa6990b2ab23925d685681bcba0b
Author: Sasha Levin <sashal@kernel.org>

power: supply: lenovo_yoga_c630_battery: fix deadlock on unit change

This commit releases ecbat->lock before unregistering and re-registering
ecbat->bat_psy in yoga_c630_ec_refresh_bat_info(), and moves the initial
battery registration out of the lock in yoga_c630_psy_probe().

> diff --git a/drivers/power/supply/lenovo_yoga_c630_battery.c b/drivers/po=
wer/supply/lenovo_yoga_c630_battery.c
> index a083e22d3b516..01d356bd538bd 100644
> --- a/drivers/power/supply/lenovo_yoga_c630_battery.c
> +++ b/drivers/power/supply/lenovo_yoga_c630_battery.c

[ ... ]

> @@ -386,16 +387,21 @@ static void yoga_c630_ec_refresh_bat_info(struct yo=
ga_c630_psy *ecbat)
>  {
>  	bool current_unit;
> =20
> -	guard(mutex)(&ecbat->lock);
> -
> -	current_unit =3D ecbat->unit_mA;
> +	scoped_guard(mutex, &ecbat->lock) {
> +		current_unit =3D ecbat->unit_mA;
> =20
> -	yoga_c630_psy_update_bat_info(ecbat);
> +		yoga_c630_psy_update_bat_info(ecbat);
> =20
> -	if (current_unit !=3D ecbat->unit_mA) {
> -		power_supply_unregister(ecbat->bat_psy);
> -		yoga_c630_psy_register_bat_psy(ecbat);
> +		if (current_unit =3D=3D ecbat->unit_mA)
> +			return;
>  	}
> +
> +	/*
> +	 * Not with the lock held: power_supply_unregister() waits for the
> +	 * readers of the properties, and they take the lock.
> +	 */
> +	power_supply_unregister(ecbat->bat_psy);
> +	yoga_c630_psy_register_bat_psy(ecbat);
>  }

[Severity: Low]
Can concurrent readers on the outgoing bat_psy now observe capacity values
in the wrong unit before power_supply_unregister() runs?

CPU0 (EC irq thread)              CPU1 (reader on old bat_psy)
yoga_c630_ec_refresh_bat_info()
  lock(&ecbat->lock)
  yoga_c630_psy_update_bat_info()
    ecbat->unit_mA =3D true
    ecbat->design_capacity =3D ...
                                  power_supply_get_property()
                                    yoga_c630_psy_bat_get_property()
                                      lock(&ecbat->lock)  (blocks)
  unlock(&ecbat->lock)
                                      unlock(&ecbat->lock)
                                      val->intval =3D ecbat->design_capacity
                                      <-- uAh returned as ENERGY_FULL_DESIGN
  power_supply_unregister(...)

yoga_c630_psy_bat_get_property() shares switch cases for
POWER_SUPPLY_PROP_CHARGE_* and POWER_SUPPLY_PROP_ENERGY_* without checking
that psy->desc still matches ecbat->unit_mA.  Once ecbat->lock is dropped,
readers queued during the 100 ms info refresh (or arriving before
power_supply_unregister() takes psy->epc_sem) complete on the old
descriptor and return uAh values for ENERGY_* properties, or vice versa.

Checking ecbat->unit_mA against the requested property (or psy->desc) and
returning -ENODATA on a mismatch would prevent reporting values in the
wrong unit during the transition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231211241.9009=
03-1-sashal@kernel.org?part=3D1
