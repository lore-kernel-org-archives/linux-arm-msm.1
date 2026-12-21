Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797821095;
	b=tbbbzDGg79OYJMy8UE5S0nDV/sm5PgkkmMFqZpS+nhI9RkKKKY4H6Dbcq1XePImVyVei
	 nM88oDkuhWkNaQNr8dfV/Z5X1/hQbXUzWfnOmspmCw6UHED/OTGO4NW0/n43cyRRZ6mjO
	 fDasWG+Fs5HZszlaCcoD2i/a9ahYvswC5Hp+Ij6KLzyspssYAXd/VgRAhNCVMxR3H8fu7
	 jZk6/zkvqGw+HNHe0KA3qXCB9VnbpLwW8be6YhLBOjbKLdBoZ9qyU/zkNETDQU2ZXW6MC
	 j+tsawr+5kvskN8P7hhMB10vrhNFaE8U2w5W29x5tPY9CxZdZF/xB/VD/jWS6Qtdl4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bi0QB7QVvmy+CNx4NI8NHo/vp3eSoDDhnf6Sgb9N7m8=;
	b=Ks4NeGYmLS8mI881K5pT/2jnBv1bHnjkZvfUIpJcClmGOngvS5gyvh8vYgRz4AQBDMwF
	 MK5ACcm9lxv/pt/KLglC5PmcEpsrNnwUaEMSkxjg5fgloZUR0tqPXfN2FQ3Y1AF6A64nK
	 /BpSmOz07X9p9ZXvLvSd75kE8EQbih9SVUEDSe3QvczyQRatKvmLaD+5Tf1lZitKEvlxI
	 VUZ8Fa2RT1173WEsP3zM5wOLBbsup/hM6AIlydop5xT2Fzw8whC9egQUsrRtktgrisDa0
	 WXOcUHphSkN7wRXkKhxFqL8IhRSdA5wSFv8RINzxYuHcv3wbUueBDCabwsQnzvh6cXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PU28qhhJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5189C606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 02:44:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5189C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PU28qhhJ
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c54aa00e9bso2966594e87.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 18:44:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797821093; cv=none;
        d=google.com; s=arc-20260327;
        b=lDXTilY1jTuWjXvOiuIHtdoXevaWgs9wDO7ZKk1H7qitAOL1BYyktQed66JHh4pE2e
         Q6fs9PHxHOY3Kz3/hjO6R8CSq6qe7Ky1NL5oDo/jLHGqR6Fns3GMVlwZGZ75b1ua7ywN
         GR6Peg+x0FvhifAOSz3rVuZW0t/BuBFLVKGZZd+8GYbxsfHKXRhBiprxVjOs3p4KrBYH
         KPzbkhd5+j/C1aALhs4FKy3z/L5MnyI8zx8qMWIl5VNfIAO8ANRPwWnTfowh0qQqoQXg
         eUwawA0O01VnK984ZeeHXzVROyXbpP7ONoMu2QWkvrk3de+Smqyn0hWJTRqGNadfOICA
         EBdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bi0QB7QVvmy+CNx4NI8NHo/vp3eSoDDhnf6Sgb9N7m8=;
        fh=bGGoDl0GHhwVPo+cREs5xnSi7rsbRvNom7pTcwrQ1hQ=;
        b=q743yZamdslnKCXA5EVPWWH1NnZT5rwWjxEkC6o6At//zDZ7ts9oDMjHy6Xz1b8aqm
         ij+VSuzxkAO9vXcCIexUiG5WY5Tooe6ItTGD36lG3zo+4fcbCQTgEQuLyevhnkyOlDio
         LJKZPcUQXmUbOmBUpnLaaisnD22z9als0lZVbYeoi2KgA29W1I3mYw7SJhs3TL+uHN+A
         bZLrhbMy+rhAOAe47pE6qovojUBlvtkD2mxJMKLEnKbOlbViAMLjWaddXoiWGB4aobpM
         yGDHOv/y/3ZiQmslRluqBrAQ0CFuFpsGg7bd/59quvW3xlXU89Aq8y2HDsIjpTcgnK7o
         zBtw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797821093; x=1798425893; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bi0QB7QVvmy+CNx4NI8NHo/vp3eSoDDhnf6Sgb9N7m8=;
        b=PU28qhhJS5++QYw0iZPlU0Q4QKjZSUBY3Xldc4/4N94RqTmgLAXPS3BzXm8qLjgmOo
         RZ3wQOAJBUYq1w3WfdtynHnSZMVsYwLtxL/Mi5kdM/BgDDpY4p1PEwmVu5pWgZucAmRv
         C/x/KY7e87/QQRpJLJ0ovWckCW13NK/i5GIs/RWuGtQdPpK3VzzB20xYrCx1AKklr3K3
         0liq7v4Fu8Vz0UudCInN1EKOmpQqIZ5f1gYCu/+9NL9jhQyZ/WosX0V3a3HfK+9CzmOH
         N8ifD9SRykq4y74nQ0V6PvE3+V3ArTaOqY0qsEKpcR4MvbEdya8nosBQDueLSljSbjL7
         KiUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821093; x=1798425893;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bi0QB7QVvmy+CNx4NI8NHo/vp3eSoDDhnf6Sgb9N7m8=;
        b=yGOihXeaGl3yGJjAN+329JfOQ3nWs7k8tbe7iOQuDXxFcB5TXrB6QP7NNpjHvHk9Xf
         mTdCyEOeuEfK+O6qGHM5jKPIhdIqhgKaakXLcjO9mXNAHRsecxKGLCoGCc9YvEC1qDYC
         MPoC5Dall3nZp+cDYIfVvbiztOcfCf2suLOY9YOHlm52vp1Zgpr634/lSrygpX9lsljU
         nDJqfsikfJ+o6kytBgzOlEDYTJ8PlnOlXxavbSky02dMODJ8kw6PJAtMyKEulWUEwoYP
         1hLj8ppCwhQ9BfzpcoM+ygi7RNjes36LWl8AnGd+aZVcndG1M46I4NkE5ztYtf/z4MCI
         zmbg==
X-Forwarded-Encrypted: i=1; AL+hErFo2yQUK4sN5kjLOIbBgC30THUw7mk/RvdRuBKfwMv9NwWmpRyfrHCIB0Gv6aLIrwqI390p0P763qo3s/Xu@vger.kernel.org
X-Gm-Message-State: AB4q+uEq3H+KD2ERUuIec0ZPfrgHtN6jGYt+2zSI0BFzeRLJKNqB/fOF
	aDudg7mHFj0lVZM9QdONmQ9tL4O21BMibgQBVm3eTxmzRdzNCpWoyr0SB6rA4wQpPHTxkxbAv5a
	ZHq8F+UfRoe+lzDZMT9zlm6MEvF5USro=
X-Gm-Gg: AZFdTZcYS88PM9g2tnDyliZpSPl3hpIeldnn3irRRcpo6rdE/sDm08yjKHL1bPaRx5k
	4uES/yzY2or37REJFhplPIFqO2NyrcafH1+Gg5Gv8xMTuewx4fvZDCCDN5KHkzGtY6VwpMH99gn
	upnHDNQWhQz/Tmk9UgXa/ONzBB4dSVtVk/FuFOZNIuVymrfRF4Nr/w1/A71NfzveSa8/+lCrPRQ
	Jbkkz/EdZfhYEu0hAKKjCRwPdDocJkiFzfg/6xZrLnHa7k1d1TKaGoAsC1Ni3nhmNxzoDbcLu0w
	D1H0P+My7iq3/GitIgIaBXXg3820yZZIw4+yTHmZ53aGeXQcf1j3aaNdgyuIN0RYZIjUhJmtAgo
	UVmZXlE3V/+s4vFGl8Wx5YyihLhBP81J0xcZHhBqRcjq2K3thwFaCkCFNIg==
X-Received: by 2002:a05:6512:6193:b0:5c3:7faf:fb14 with SMTP id
 2adb3069b0e04-5c580a36d64mr1030442e87.40.1797821093219; Sun, 20 Dec 2026
 18:44:53 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-4-dc_redstone@outlook.com> <fd8da1af-3c40-434a-a4aa-97afba453d6e@oss.qualcomm.com>
In-Reply-To: <fd8da1af-3c40-434a-a4aa-97afba453d6e@oss.qualcomm.com>
From: Stone Red <redstone.dcity@gmail.com>
Date: Mon, 21 Dec 2026 10:44:42 +0800
X-Gm-Features: Aa3M54ojrcXpwS_CWZsoz4GtWWwQkWmgrBsPs797eJI6GehiR6SBA6aVnTehnMw
Message-ID: <CALkEBsy4Mk5VF1JKXGD1id3GNzPb=Ea0JCS6ZRZSRD37sXvNLQ@mail.gmail.com>
Subject: Re: [PATCH RESEND v3 3/6] arm64: dts: qcom: sm8250-hdk: Add FSA4480
 USB-C protocol chip
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: andersson@kernel.org, konradybcio@kernel.org, conor+dt@kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	ShiTou Hong <dc_redstone@outlook.com>, KancyJoe <kancy2333@outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>  This property should be set in the SoC DTSI

I think so, but currently this property is written in those
sm8250 board dts files that use this USB controller as dual-role.

Am I supposed to remove all of them and add it into the SoC dtsi?

Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B412=E6=
=9C=8817=E6=97=A5=E5=91=A8=E5=9B=9B 17:39=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/14/26 11:02 AM, ShiTou Hong wrote:
> > The sm8250-hdk has a USB-C port supporting OTG and DP altmode.
> > This is implemented with the FSA4480 chip,
> > which hasn't been added in the dts file.
> >
> > Change the USB controller mode to OTG.
> > Enable the i2c controller for the chip and the dp controller.
> > Configure the PM8150b type-c module and vbus regulator.
> >
> > Co-developed-by: KancyJoe <kancy2333@outlook.com>
> > Signed-off-by: KancyJoe <kancy2333@outlook.com>
> > Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> > ---
>
> [...]
>
> > +&pm8150b_typec {
> > +     status =3D "okay";
> > +
> > +     vdd-pdphy-supply =3D <&vreg_l2a_3p1>;
>
> Please keep 'status' as the last property, with a \n
> preceding it across the file
>
> [...]
>
>
> > -&usb_2_hsphy {
> > +&usb_1_dwc3 {
> > +     dr_mode =3D "otg";
>
> This is the default value, so you can drop it
>
> > +     usb-role-switch;
>
> This property should be set in the SoC DTSI
>
> Konrad
