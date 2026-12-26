Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252378;
	b=34nLt3At3vgchSzbaMduNWYZ2jfpwaQf6/+TuSlXZGQdrlf6R8Ikl6f7G3fsFfsO28jL
	 9yMk8eEdmwbJAGg8LUwXTwqVdKz0Te4mUgN05+YW4FVr7yFtdEf2rgpF0c2oLm7dptzjV
	 kKU4tv42Pd4KVGuX+HJ6kxNM+FccG8AfnO3ePIWVAcI445uzNvvY0Gwjtp7TFjvhxHFHW
	 nipLaYIqQx68QkzImYgY2r/l2aNbs27FZ4IN9GTQWEQ09IVBcJAERakH/2AkEmhr/NaWx
	 M1W8kjrQ6utUOukX0TQknyatyu//0BVZ5dd1IDrmbyTM8mpa97tY4yFSL9NYKmyWPpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JGy7sxALpro/GaF60tgVPhvVp+R9Db8pmI2Aoe0lFAo=;
	b=sDZt3gW6ulf6xt/SMajQZg+M3pj1Pd4iS9eW1K0TA9DKBU+wzwvOMPaqFlYfr9ZhCubE
	 AbPAyG9abZ33NwHTSzWuyGMMSKe3WEWbtjpj/QyQUxqdupl4e30+v2KjpimYKYug6GCgT
	 WVx6KZKOrv4cah5sCnoJ6Imuri4w3/8WdLIM+MqSnhc3r2JW2wm+vuFRYkH1//xWhwXmd
	 vlVQhvCg7toUyjOkxz5xY0r/OGOtXA6VRko3u1I2rpLGTZyg0LXNE4pSZgjyzymEFD9ts
	 sry64R6WEGp9m76XFht+ob69I60x+NFGNXPTYr1TGUp2H1pzPxdTDk0f82BzeFzJhrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHHg0yxj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9119B606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 02:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHHg0yxj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571DE1F000D9;
	Sat, 26 Dec 2026 02:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252378;
	bh=JGy7sxALpro/GaF60tgVPhvVp+R9Db8pmI2Aoe0lFAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hHHg0yxjkGrdrr4PB5vtIvBOG0wSdJvXKqJRoDBOhMBRU3KFGv1G6omwrxjQxZA4d
	 WmdoA47X2KjSoBGrwokvOE8C6u0nxkGpHWax52Ll2Ly5wrLductcKYv4KoiiEbBGqw
	 NED7SbhMnwZ3+ob1yprW329CvlAEmi9BSQfyRXUlDSYglfyNm5dV5mJZT2mR4i3+5I
	 Kl3em5Tmrbty8OW1yExgS3EDRqfponx7KeI2icpZSMNYLW8vTEocPb8MNjsQJHcAAq
	 TLN8VVUsGULf/C/RfGVaquFp9b44r1yfPI4Onpgns9TwbhUNRWu3xzC3WDYdVBCXC8
	 /ZSqNQw86Oviw==
Message-ID: <sashiko-outbox-288602@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net: phy: aquantia: read AQR113C abilities from
 the PMA
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com>
References: <20261225023230.1236116-1-shengchao.guo@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 02:32:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: phy: aquantia: aqr113c_get_features() exposes
  unsupported backplane modes
--

commit c443b69005d60792966edcd6537c7730b36079d5
Author: Shawn Guo <shengchao.guo@oss.qualcomm.com>

net: phy: aquantia: read AQR113C abilities from the PMA

This patch replaces the fixed link mode list in aqr113c_get_features()
with genphy_c45_pma_read_abilities(), setting MDIO_DEVS_PMAPMD and
MDIO_DEVS_AN in mmds_present so it works when the PHY is probed via
Clause 22.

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

[Severity: Medium]
Does returning genphy_c45_pma_read_abilities() unfiltered expose
unsupported backplane modes on AQR113C?

With 1.11 =3D 0x41fc from the commit message, bits 0x0008, 0x0010, and
0x0040 are set, so genphy_c45_pma_read_ext_abilities() adds
10000baseKX4_Full, 10000baseKR_Full, and 1000baseKX_Full to
phydev->supported (and ETHTOOL_LINK_MEDIUM_BASEK to port->mediums).

Neither aqr_config_aneg() nor genphy_c45_an_config_aneg() programs
Clause 73 backplane advertisement.  If userspace asks ethtool to
advertise only one of those modes, phy_ethtool_ksettings_set() accepts
it and aqr_config_aneg() clears all BASE-T advertisements instead.

Clearing ETHTOOL_LINK_MODE_1000baseKX_Full_BIT,
ETHTOOL_LINK_MODE_10000baseKX4_Full_BIT, and
ETHTOOL_LINK_MODE_10000baseKR_Full_BIT after
genphy_c45_pma_read_abilities() would avoid this.

The commit message's description of 1.11 =3D 0x41fc also omits those
backplane bits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225023230.1236=
116-1-shengchao.guo@oss.qualcomm.com?part=3D1
