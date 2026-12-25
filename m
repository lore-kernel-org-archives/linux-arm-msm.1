Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157435;
	b=VK79UEN00Ct060ZbibIHjpAZ1Fmr5tU8LZzto8+3wgGZl6r3uBA/goCqXVbqTANZyP0R
	 drkB5cR5snRevKMK8lbb+EI+0ThfdtWP7+ZRDXQAqysQd3zIRLifVia84bAeArLxFJQfk
	 yj57McZWJNsCwCE5KVP3wq3+zIpittjk/qJg95xGSRXOtyH3l2k4lVZMeeh/jAngOrwv7
	 wvDqtcar0UVBNOSQnnPNn9Euztzr9cUUw4nbxDa7QABkx4aJRt2cr+e+7PaY4mlxP12Y1
	 G9xMV7rGzHCNkX8+BvYP1zCdWXrqR8I3wYAXLRec1Baj6wIWauSj/D5AgrcFjX8QVXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3x9MrVKXAXzUyG53IWPR3h7MmSxYBkCNXrr+aP5wefk=;
	b=Zam/7mcnD4H6bMYn1KV04gaceS1bykqrKjbAFML+fysn6g7I0ur2DQcxr5GlxxS+tHdi
	 9moJEEDk8vfUIfQdNOTj0g6UxNdGp9hzVCQSLfMGWIu7qyBQLFqNfn++/JnV9Ch26urJt
	 o8eltTw/0IG8JUrJ6jTDhiZW+YRV+3okuIVoVJQgEioRrC1oasr8kderD1DKPBC3X4qtf
	 NhLNcfLKMvozI7X7kRZYgjQaOlwMORSPGWWTD5+qcGFb06Y1dG1xHD3ArcsCqQ6r7G4/C
	 tpfiQrG0Rbv9ydzApR5l4htpI4giHvJw+9t4txbXJ5AzXNmWZ1ilB+1ufQ/g1vW0/Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOAP2aaF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F055A606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WOAP2aaF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 661881F000D9;
	Fri, 25 Dec 2026 00:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798157434;
	bh=3x9MrVKXAXzUyG53IWPR3h7MmSxYBkCNXrr+aP5wefk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WOAP2aaFR/ceBsApQjIa914rG+6Q94Skuq/a/BzESMmON05zToYPl7bsQYjZp4YWZ
	 ilYf+z9EA4pqAroTCaxYardRLd2+z6HblxMhDnKfSHw0DzRL6PDemCXo1xhkJR0qkK
	 XEAx8XooDg64ywg6eiWpp4zy85drwgOkOQlcLelai5x4HpDP91a5l8xKp+a7T0lzTn
	 yiOWcC8qnolNzRfZca3P9biorIozcGv+t6jkGWDhwIWKGOJ1g0cPcgujj04ksyBWKo
	 vkSFkNDgPORwRCf0/7tomn3mRfhg3AIP4IqLCdSUm+9/fEJWTproua35TF2JiX9Npo
	 jA2L9RjMs+NxA==
Message-ID: <sashiko-outbox-287765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] soc: qcom: pmic_glink_altmode: synchronize port state
 between notify and worker
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liviu Nicoara" <lnicoara@thinkoid.org>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261224234720.26254-1-lnicoara@thinkoid.org>
References: <20261224234720.26254-1-lnicoara@thinkoid.org>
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
Date: Fri, 25 Dec 2026 00:10:33 +0000

Thank you for your contribution! Sashiko AI review found no new issues
in this patch, but noticed 1 related pre-existing issue it does not
introduce:
- [High] soc: qcom: missing mux_ctrl assignment in
  pmic_glink_altmode_sc8180xp_notify() [1]
--

commit 3333509628ca2550d07e92fba10d5faff96677c9
Author: Liviu Nicoara <lnicoara@thinkoid.org>

soc: qcom: pmic_glink_altmode: synchronize port state between notify and wo=
rker

This commit adds a per-port spinlock to protect the notification fields
shared between the GLink RX notify callbacks and pmic_glink_altmode_worker(=
),
snapshotting them into local variables at the start of the worker.

> diff --git a/drivers/soc/qcom/pmic_glink_altmode.c b/drivers/soc/qcom/pmi=
c_glink_altmode.c
> index 8f42e6a58677e..473e7826e197f 100644
> --- a/drivers/soc/qcom/pmic_glink_altmode.c
> +++ b/drivers/soc/qcom/pmic_glink_altmode.c

[ ... ]

> @@ -452,11 +473,13 @@ static void pmic_glink_altmode_sc8180xp_notify(stru=
ct pmic_glink_altmode *altmod
>  	}
> =20
>  	alt_port =3D &altmode->ports[port];
> -	alt_port->orientation =3D pmic_glink_altmode_orientation(orientation);
> -	alt_port->svid =3D svid;
> -	alt_port->mode =3D mode;
> -	alt_port->hpd_state =3D hpd_state;
> -	alt_port->hpd_irq =3D hpd_irq;
> +	scoped_guard(spinlock_irqsave, &alt_port->lock) {
> +		alt_port->orientation =3D pmic_glink_altmode_orientation(orientation);
> +		alt_port->svid =3D svid;
> +		alt_port->mode =3D mode;
> +		alt_port->hpd_state =3D hpd_state;
> +		alt_port->hpd_irq =3D hpd_irq;
> +	}
>  	queue_work(system_freezable_wq, &alt_port->work);
>  }

[Severity: High]
This problem wasn't introduced by this patch, but shouldn't
pmic_glink_altmode_sc8180xp_notify() also update alt_port->mux_ctrl
[1]?

It extracts the mux field into a local variable to derive svid, but never
stores it in alt_port->mux_ctrl.  Because altmode is zero-allocated during
probe, alt_port->mux_ctrl remains 0 (MUX_CTRL_STATE_NO_CONN).

When pmic_glink_altmode_worker() runs, it always sees
MUX_CTRL_STATE_NO_CONN and calls pmic_glink_altmode_safe() for both
DisplayPort and non-DP notifications, breaking USB3 and DisplayPort mode
switching on SC8180X platforms.

[1] https://sashiko.dev/#/bug/linux-df3d6779-3488-437d-a09f-21ee88a444af

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224234720.2625=
4-1-lnicoara@thinkoid.org?part=3D1
