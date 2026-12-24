Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798149929;
	b=aW2x9EQpnhTX0OPMxIKqNe3gN4uK6XyWHGFifgVPYHE7KNEG3TMXLNAU/Sv8xfOym7k/
	 0JmoFmwfG7DL53/ziNqeh2WnYPl6FFtbxVFcGIcU6M7OJvQ7i3vR5KpAx2UIYabwA13px
	 HillBAsRncuBoiCYrGIZs7rpf6rbBxJ4HTBrFXsRbNgsDa74euUeMgFjs3drRtQ6l25/Q
	 /SQEtl1v8Bd1wLEwdo/fyIbXoeyb7Wc2VmR8RBDqb36HQTikgfGMWa6Z1P/h7kWiE7Fwn
	 GboAKWPcZrX38Pz5yf5c+Xj+1KS5E4TRNOiLewsfMpEQr21VDB71m6YxzkcftnojyUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798149929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
	b=mnBaDpmJtAy9aONmHmaP8Gma2ZVeo04qpEv8q8g62zrKekzubkh4pwhq8d9Uwl0RhHTb
	 zv9llRWw4YH+Qow5COaRy+gpyFjupiienAnfiNvX3OH8TNIPKJZCfUvX/iYFmJssVxyta
	 8aoISQbsSbvz6KfywtKiLV8qo2R+FXE/xDYfkbqj5ZPPnkulVQkujrkezCCKIYZL7TrI0
	 DYP+dpybeBocMCaalHqFeJJvokl+Kgz0zoSiH8SV0rhVUuIiIU5zxbstDwa2k8QHuIK11
	 QvF8j9AhFevfqAi2TXayIyTdoLBrlPHZqhW4rkQdFsIGsaNGCeQ7Wq5BiRynyDjS+lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmNw0tyk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FEA606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 22:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FEA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmNw0tyk
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59f8a10782so297476066b.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:05:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798149928; cv=none;
        d=google.com; s=arc-20260327;
        b=HMBgQiV4b+iuK6fIImUUlfztQLPBPpFfHYqrpwnpv+Rrcw2GnzdCAjpGYpjrQNPD6c
         ccxnNQAIn3yok0i2lYx/jmYmE22XkomW4qTFm+S5qQ7jUWXWkhR4uj3Id6Ap6uFdsusU
         lzqkyjCZ4h6xkp6hq9CZNhWxyIskMjaMOvDM9UWk3XF2cvbocCJNUPgmcT4qTkSPoNNp
         S/xv7Abx4VnLM9jIZBWT5YCyIyHaAUAX0zzGWt9Nyet2ZYRE865ZWk5Se3Hpkg5HEL++
         9VOV/TjHkaHAUkuqpxc7iE3cmPm6Z9JJTYsMt2e6BBd8Qoo6LDtUEw/1dx0yV3R4vRHL
         KMwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
        fh=0/BcPpO0HE3vj1/ZZu1b+J8pwqi63LilGI7Z/J/+WQo=;
        b=iaDuLQX+bwPGzqxJkb201h75Z1Tz6j6soGnLwcIdZwdmHrNfSfP3xqPUvRisSrJleT
         I/OoT91EcTlq0SBw7khIaxfq4F4J16grR+Luam5AJ0rX0/8hh8ARiXdVux8TpWQ4PflE
         uJxaVXKrBtPldEjj40bvo4Poh8AyhZKr5SchI8PCTpp6d8NZo4NIGWMniu+gkm9WFC5W
         ujWtGoFvxnDHBZF76Jb6Su69/igKIy3eXZjqaroygsMTEv2Y1ssnjPBjH2n2gIU0k1Zt
         wTl2JGcONScmMNoIK2wMdeY5oQ/cT+GKIH1cLttiB5RNKi2dJfF4PW3LGxedeteGEtWH
         Ygag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798149928; x=1798754728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
        b=FmNw0tykbF+gyHoNLjtAvzIthHUwN7p8xHd+2upOgLjOQTnUrZYakuSbfhFZONzg/G
         NHtysR1TAXt8ZNU+hoUOSymhYJQskNOw6Isau1X8L8fazhkkUIgOBU75Z+BIvbIg9CyO
         TultUbUbNXA6dqRNQs7SrBeCxz3jA6fd173lzoX9k6wx++uzvx1ndyIiSm6+RpJpZGYs
         3B6uVsaAYusUCAWBoMWybX2LvQzWzYFgEWJDU51I1sDYwgn//YMYi2ASCoP8fg/+hY6X
         A8LEaEEO8jByRYeCtHOl7ZGidEA4c+NHvBj8hldDRFAtaG5CjJWZpdEH0IwE7V5iuP+w
         RZ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798149928; x=1798754728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nGU7zbsKh5GytQSRVDWwDPzPgfS6KNntqG2jIe7fm/I=;
        b=JMe1s8Zw2HEwCM7GumCRItiLye2HcqETM56uJi2acjG28dZqJ9iBoAIas/nuZBcsd/
         dk0b8N36bupyI0I2fUqGzQ9cpwvBJ1muwTwS6wasd4tUR0wsTXUi6sHO2/7WZjSzcUC+
         HAeNck4PA0ynNPbYaAaCd8YscdvDZXwM3F6prQ7pk5AXvh50I5AfrA6eboHndFWJWQCA
         XtehYiYJ/wbejOBpXr79oFOW1JbWuGpfPgAR/oOa/MVzYTq3/KBSJKWZS70cqjJF1o73
         Cl6Rzqro9r5UTKOMHLVGw/nrO5stABUsXp66XAIV+dSjsMPKKydgGd8+M3V70TcGh1G6
         3nww==
X-Forwarded-Encrypted: i=1; AL+hErHXR3P9S1c7k3Rre32nLVL2CIDxxYr78tXx3rVo4XWIaaqtJ80pmgLB53L4Npvo7IZgZmUgbItPNj5WWdsP@vger.kernel.org
X-Gm-Message-State: AB4q+uGYm2ivxtuvvpKIvCO2b3GsRTpvwRYf2CxcPdHQf1cZtLckvzMe
	4XMEgvBy9me8Ex+O0+lRvAefHlNrTT0pLb1ALvQUYZ8/7ch7j8/cA4BoTGhURzNmbkQ8/A4enE8
	laKhJoXcZgDEk38Xhr3nqI00FSSwXtRg=
X-Gm-Gg: AZFdTZdKaKSu1EPGx9kX5Nab6gUMNvz1+tdgl4kRlpmJO/swJvBAsy1UGf76yWpBVqw
	LgHNiYmcNt3dVC+op9IWN+qLWLnRjTrCQIMfScSU9mp3/kS+uSO+n4Gj/+OjiyY953LiabzhkkV
	Hr/2UcpMwnTcNB+ftsnO18uZmV8XvhbcBy6jK6HosZqR7Vr2d1uis1uZ7L7bG5+rQGoXbu5C9XE
	k7NWXXVCnXvrrDMUT/3BmbmfbEutqLlp8NzGqGhKKKB0ULTg3FrruYRi3TJrbVs+jfLQoonSytq
	t0SMWNilqUq3tFqxaTI8+mnR+Hh3tQMX62MlaRdMuyANRJwz3lAxFcyCRvlnUgO3mIdEOjcpFch
	bZkQ6fJUlsNFZtGtxfXcAoY/py/Z3MrWDY388CAx+pqM4Kj5ZTs+L+4ytRVorYkfPplZ/NvavlW
	6xNvoxBiTukGg/vhE=
X-Received: by 2002:a17:907:928b:b0:c56:2fb7:7d50 with SMTP id
 a640c23a62f3a-c59ea82731amr675918266b.45.1798149927590; Thu, 24 Dec 2026
 14:05:27 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212211059.95984-1-ramonjesusmiranda@gmail.com> <aykpKweg8E9AuAZw@black.igk.intel.com>
In-Reply-To: <aykpKweg8E9AuAZw@black.igk.intel.com>
From: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRhIEhlcm7DoW5kZXo=?= <ramonjesusmiranda@gmail.com>
Date: Thu, 24 Dec 2026 23:05:16 +0100
X-Gm-Features: Aa3M54qZsFO6draEiZ7K6HqP3ThssAqiSE2kf2flfRHDvQzCxqGXTmZ6Lb52u6k
Message-ID: <CAP08=V01B5fJvKK7w+OO2dF70c1-JD5Rtwu7cJstT9H7hZLmEQ@mail.gmail.com>
Subject: Re: [PATCH v2] usb: typec: mux: ps883x: Clear the connection status
 after power-up
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>, Josh Pozzolo <sweatshopking@gmail.com>, 
	linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026, Heikki Krogerus wrote:
> I can't apply this. Can you please rebase.

Greg already picked it up on Dec 14, it is in usb-next as

  640d4a56958f ("usb: typec: mux: ps883x: Clear the connection status
after power-up")

so there is nothing left to apply. Thanks for looking at it.

Ramon

El lun, 21 dic 2026 a las 14:27, Heikki Krogerus
(<heikki.krogerus@linux.intel.com>) escribi=C3=B3:
>
> On Sat, Dec 12, 2026 at 09:10:59PM +0000, Ram=C3=B3n Jes=C3=BAs Miranda w=
rote:
> > From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> >
> > Since the retimer is powered off while nothing is connected, it gets it=
s
> > final configuration right after power-up. On a Surface Pro 11, a USB 3
> > device plugged in with the reversed orientation is then not detected at
> > all. The normal orientation works.
> >
> > Write a disconnected state and wait 10 ms before the real configuration=
.
> >
> > sweatshopking reported the problem on the same machine and proposed a
> > similar fix.
> >
> > Written with the help of an AI coding assistant (Claude).
> >
> > Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
> > Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off wh=
en not in use")
> > Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> > Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> > ---
> >
> > Notes:
> >     Applies on top of Jens' "usb: typec: mux: ps883x: add VDDIO
> >     stabilizing delay on power-up". The tests below already had his del=
ay:
> >     it does not fix the reversed case on its own.
> >
> >     Changes in v2:
> >     - Rebased on top of Jens' patch.
> >     - Put the retimer back in reset if clearing fails (sashiko).
> >     - Added Jens' Tested-by.
> >     - v1: https://lore.kernel.org/all/20261212091405.4182165-1-ramonjes=
usmiranda@gmail.com/
> >
> >     Tested on a Surface Pro 11 (X1E80100), 7.3.8 based kernel, USB 3 SS=
D
> >     at 10 Gbps, with the delay as a module parameter:
> >     - reversed, port 1: 0/3 without the change; 5/5 with 100 ms, 1/1 wi=
th
> >       10 ms, 1/1 with 1 ms
> >     - reversed, port 0: 0/1 without, 1/1 with
> >     - normal orientation: works with and without
> >
> >  drivers/usb/typec/mux/ps883x.c | 17 +++++++++++++++++
> >  1 file changed, 17 insertions(+)
>
> I can't apply this. Can you please rebase.
>
> Thanks,
>
> > diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps8=
83x.c
> > index 9c0a78e19546..988c7a6b259e 100644
> > --- a/drivers/usb/typec/mux/ps883x.c
> > +++ b/drivers/usb/typec/mux/ps883x.c
> > @@ -190,6 +190,7 @@ static int ps883x_configure(struct ps883x_retimer *=
retimer, int cfg0,
> >                           int cfg1, int cfg2, bool reset)
> >  {
> >       struct device *dev =3D &retimer->client->dev;
> > +     unsigned int reg;
> >       int ret;
> >
> >       if (reset) {
> > @@ -204,6 +205,22 @@ static int ps883x_configure(struct ps883x_retimer =
*retimer, int cfg0,
> >               ps883x_release_reset(retimer);
> >
> >               retimer->in_reset =3D false;
> > +
> > +             /*
> > +              * Start from a disconnected state. Without it, a USB 3
> > +              * device plugged in with the reversed orientation is not
> > +              * detected.
> > +              */
> > +             for (reg =3D REG_USB_PORT_CONN_STATUS_0; reg <=3D REG_USB=
_PORT_CONN_STATUS_2; reg++) {
> > +                     ret =3D regmap_write(retimer->regmap, reg, 0);
> > +                     if (ret) {
> > +                             dev_err(dev, "failed to clear conn_status=
_%u: %d\n", reg, ret);
> > +                             ps883x_reset(retimer);
> > +                             return ret;
> > +                     }
> > +             }
> > +
> > +             fsleep(10000);
> >       }
> >
> >       ret =3D regmap_write(retimer->regmap, REG_USB_PORT_CONN_STATUS_0,=
 cfg0);
> > --
> > 2.43.0
>
> --
> heikki



--=20
Ram=C3=B3n Jes=C3=BAs Miranda Hern=C3=A1ndez
Nefrolog=C3=ADa
