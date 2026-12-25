Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175868;
	b=1icQgYG83pkdDHMaC18To3RqnjwQfAbHc//Z6y9EinmdfF/hADyr8KBO4UUaAKyfnJti
	 U0WCCFYBJTQMu3W19GKL1aKRdhR+br8zjg4voV7zHWp8INA9daCJsNzbXqtD2jkZIH41a
	 Rp+E/OLR+DKtMFQUMs1Q2+1ZLEdSQvncd9/W+kSWvzzboZJx/GuIiXPDJsR3CrL6xD5Pu
	 7jWLfcHbqWxYDficARq+KP1S8t610FLtgzk9XbiPwuevQfPcJWUBrL73YlztYy/jrmgfR
	 ES/SBd6bpvFdc17sriw1T3au+frfeCrVBN0gAsBKbMB097lktWAHQn7JfFQqkoeXhzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QS0tBVdZOoYuQWWV4AayunjXhiQZs5HUAkxYm9ZrVlc=;
	b=F49JDXx3eB65wVd5Qes9X/VpnYDZ6Nhpdq4b/GIZj97lcoRUqeD+Hlh3TJ543hf1OJ/J
	 Qtt4P4qbItW6prbRC95f9eNDRK4Q5P4eNYtUx9dHoLuBvi0vWllej4Lvq8Gsly39lO20L
	 cFOYn85bSawz8yTePw0cxoLA7Vh6s2iZ6Sn3Ypt0tr5kcvJNYprKvZ3v9X7agIQwmjxHd
	 WESYmOpENmC3lSHwHnS/yGiZnmj0fsbDzIJE74ExHgzwEIHCyUoE1qwDsADVcQduD96tp
	 L1y1t0/piybr+Ba3H6v/Ks6tLOEgnibRur3pyTGajw+/LY6MaMmSxuppbZvJYqqO85g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0PqDZT9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD309606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 05:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0PqDZT9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7718F1F000DA;
	Fri, 25 Dec 2026 05:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798175868;
	bh=QS0tBVdZOoYuQWWV4AayunjXhiQZs5HUAkxYm9ZrVlc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O0PqDZT9cQNwgUIq5gQCRe4t4G0/qxzd/FUhcBywSvzjH2PzP6zaUWShKywqflzYR
	 rGVWe4jJTykX5YiLeEqpE3wEO4rEwFOHXIiPfG16CGQTT50k/8x6VOPtWcA/qo2RDE
	 rfTRwij6+kvgNs8cI8M6hgLuOhtA3uvQjULnb9uF+B0zS4a1NWOrkZP3SkjvXDGi5W
	 S4X5X70HquVY4f3QEqjm5zhCYTOvtal9ptpVpKQkB/1i3Ze8eXgdmKH6+ev5rogHvK
	 HL9nPlOtFr+Z1mIKYpOSJcMVLZg3m05aPWwinJSnaHYRrv+cJ167XO4mZg2lKlnDe5
	 v2KQJtr0P9L4Q==
Message-ID: <sashiko-outbox-287922@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the
 PMA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 05:17:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: phy: aquantia: aqr113c_get_features() exposes
  unsupported backplane modes
--

commit ef454411666501b72c546fbb6e8d54d4121c8aab
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

net: phy: aquantia: read AQR113C abilities from the PMA

This commit replaces the hardcoded link modes in aqr113c_get_features()
with genphy_c45_pma_read_abilities() while marking the PMA/PMD and AN
MMDs as present and keeping ETHTOOL_LINK_MODE_TP_BIT set.

> diff --git a/drivers/net/phy/aquantia/aquantia_main.c b/drivers/net/phy/a=
quantia/aquantia_main.c
> index 312bae4927a8f..a3c57350d0d7f 100644
> --- a/drivers/net/phy/aquantia/aquantia_main.c
> +++ b/drivers/net/phy/aquantia/aquantia_main.c
> @@ -1136,20 +1136,14 @@ static int aqr111_get_features(struct phy_device =
*phydev)
> =20
>  static int aqr113c_get_features(struct phy_device *phydev)
>  {
> -	/* AQR113C does not correctly report 10G in PMA extended abilities.
> -	 * Build on aqr111_get_features() for 5G/2.5G and add 10G explicitly.
> +	/* The PHY can be found via Clause 22, in which case MDIO_DEVS1/2
> +	 * haven't been read. Set the MMDs needed to read the abilities.
>  	 */
> -	int ret;
> -
> -	ret =3D aqr111_get_features(phydev);
> -	if (ret)
> -		return ret;
> +	phydev->c45_ids.mmds_present |=3D MDIO_DEVS_PMAPMD | MDIO_DEVS_AN;
> =20
> -	linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
> -			 phydev->supported);
> +	linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported);
> =20
> -	genphy_c45_read_eee_abilities(phydev);
> -	return 0;
> +	return genphy_c45_pma_read_abilities(phydev);
>  }

[Severity: Medium]
Does calling genphy_c45_pma_read_abilities() unfiltered expose
unsupported backplane modes on AQR113C?

The register value 1.11 =3D 0x40fc reported in the commit message has
MDIO_PMA_EXTABLE_10GBKX4, MDIO_PMA_EXTABLE_10GBKR, and
MDIO_PMA_EXTABLE_1000BKX set.  genphy_c45_pma_read_ext_abilities()
maps these to 10000baseKX4_Full, 10000baseKR_Full, and 1000baseKX_Full.

phy_probe() then copies them into phydev->advertising and adds
ETHTOOL_LINK_MEDIUM_BASEK to port->mediums on a twisted-pair copper PHY.
Clearing those three backplane bits after
genphy_c45_pma_read_abilities() would avoid exposing them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224051715.1129=
100-1-shengchao.guo@oss.qualcomm.com?part=3D1
