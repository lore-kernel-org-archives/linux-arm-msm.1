Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798131664;
	b=YM/gwj5CCErPJFhO6Q0A8riveWEYilImaOkcrYoQKJ1SjV+7phDgda0NhspUzRPCqOCt
	 4g+32tL35GGSK/BaKdKoU7T8OaTtaxkTJMAkCMyMVVvvZd2AQ/lgCPW8ZNQPVAC5QQBEv
	 HI6KjLooj2uP5RcP3tO5rja3zl2UBIanW97/eNOF4iuxNHjluiuXhIkJggeUE4P7aLXSz
	 8Yt9NvBbRHnRamCa1w4paBsTtn9d5ZEH43uCbjZgglyJpLDygoKKhIojwbMN35Bch1STE
	 IVPYcU71WQaEKC1xYGS4/LxtHi4xT8HnVJ5p7IFUazimL4sQLrt4aoqXPeQm88YOAbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
	b=5DMoDdupq8ZZBTWYIuLzaEItClhb+YgkAbhQLq0Mjr5/CB7y65vKq2Vw5Wdd5+F1nEHS
	 tAbO2ABTiHOW0t6WbkUKZHdhUuqcvsfCXV28SdK5iMPdxs7jsgBBpR9Nszbexpu4wq1Hl
	 h/vup+xZFhO75cj3DTKRIGK1MmCs6EI33IQ1m9EUwcPLHTsvBynS4Z81xbrDQluIrg69A
	 BsPGaFs9N2H1Lej/4QEcI1d3I41o/qTGkVtxCGUuHGsnOVxS3G3BlvSiCe/41Fq48bhze
	 BCeKWuGTbat1mV+09PKS1OE2rjfBhh08Zz5S3lwbR6ZXcEkL8UcDiKKFL5KUhH7WIHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmOhfFp9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E12C606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 17:01:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E12C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tmOhfFp9
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b8ed09eaa3so26452797b3.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:01:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798131663; cv=none;
        d=google.com; s=arc-20260327;
        b=lwoPgY5tgZ6id0KaUD5krNYz5xLzVFujrchqS6e3XvF28Is9e0Mdhq/UjHitjt3kQ5
         X5CaxGAppm1hNMUd5Jkcb/FgeyDa/4aWydf7g9RG162eQfkqzMy8vvQg+Lv+35rpPQzE
         6LiRQ1xyKKZHhRzwtsEpV5acUrZ83K+4W9ywTiEZAMQ2ogznXGi1hSK6VyQ8yA0X19Qi
         SJD1pedrQ4/cj7ibE53kFavv7QAQfPGOkRI5mVf/8rA8TYT8WtpIdcEjVsJr9Wd4psh6
         33+0FHSHUfiiFe7RLn2AG9O7aUDD2SQKFDHfMdMGQnvbIxVuZtodoi45RIFiKa1TFzfZ
         Q9AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
        fh=+0zjStJe703bruCGiFdCleKxUixsMYfMIry6DRb/bdM=;
        b=Gi9HGtieDp/xByT5VgO6fOJlYT580qK3qlcrxxb4t0kB5OclcaVxTwqHjVCyV46p+2
         WWuNxtnmZlI1UojB6JnQljCT4Q/IG/wX3ZvpdxmR8/E2Uuqo3u+bQzL//OapFgSGRffx
         O7DJzyOxfNcTiZYB15L3rFwXdDH4iJEBQTEDl+ncGajuR6pBGuL96Hp0/gK7Wg5AFmvw
         AgnUHXYvFjkQl0z5jmT93EeXsF5u26WYerrB93VlgdcNPY4SACuEEQ2oKFX9vGbof7ru
         JCFuNi1fdlgZPTb9oZCqrQ91sCPi2u2lgcHp+6aL9TQ3lHj30RhwbEjmnM6NVwnFYtXm
         GLJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131663; x=1798736463; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
        b=tmOhfFp9vugaFgogvKQntyi96NhXk19MeD9LsuYvPioUIn3U6RNy93fgzFVLv1x2X+
         ua/PdY95wtv/qnKLSEGqfaGHqTGdWXNm2J0ti/gnqLDgCype3BEpFOQCoyelBxdgMIRO
         3gMiYZ90VEV1ZQ5q7U77MbqPQ+UOU+iUhi7Yk2p0px5v9gSxcUNGudwYH5hitY9eXrQE
         G8ukQhj0fg/rPu9xJXUrLolo8E08dXdVnCDPYWs1meKRYgOWk0ZxfkMrv3vGHr24MhP6
         UtEITMu4Qkn/h1SUvzSja5C2r0dIBieP2Qsk4Yh0xqrRVQfQwxZeuU7gh9l9MgzgtSnB
         9SKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131663; x=1798736463;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uqHK0mfAH3jh4wMJYA9e/qvSZpJ82Sd4nTfSbuziQno=;
        b=zK7ltoUh1eB9U0IiY8Jjsf9dmUl+prC25rmToDaACoJR4DvoKqIDR0OhNHLVGbVfMG
         O04N4RIjp03xxw2E2PyQB2Tm28jPDHQeluEI9KSpoTwEXEQbOsqCbNon/KCPy9RMZ3TT
         hIDXFfoFFo33BMwl32JbtHtLgwP4gBp683a5nGrUd1SxfOP7jhMp+oC2YMnugFEuUrPV
         vYLPr+Wcz9xzVyGaZrm9yvFpDx0AJUa/ur2E5+bHLlfEXCznIbYaZ3mb671d1Cq0O7md
         WcqdbiSeBIz46OPGLWMHJ0wBgNtJO4l2Bt00ZUmnuyXUTGfAfCieYnl8zdf/yZhghoTZ
         J/oQ==
X-Forwarded-Encrypted: i=1; AL+hErFkW/tOM2UCfh99q9R3I6Z7WJWdWIo8uECyWnUxdpDEHAuSpdrY0LKayAJ1bqTsOjp8jvxTuXDazLQXwhBZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFH8gJfsDvPrfrXjINEEdkVjchnoy4lNnzELWHjWaNdtJNBck5S
	WfbpeqfzXAnsY0mLAUAtWVH+ZTk1gcQq/iB3a/q2M8IFI7dMW1Zi7QCTBC98/HtGFApPeF7cqJn
	hWd0n194waLrVsvdEsJLkZ3R1FFyKFOc=
X-Gm-Gg: AZFdTZeVaV/9AwQhGHSCvBa7Qx1J+B6XlbCm2vk6BburHgqWXCdwJ6xo8QZdAxZXfEh
	Y7KXoPUsYzRlrNuxmfpZWrGrad8rdJODMu6foj3lnSupTUU3yt4A19Ffih/8Yu1tBGLFbjF4s5I
	pF0PUhGFwrYYcUn8yAejWGEIIvNHeLMAvvjXQKSU/rggoLsZFp0aiHr9Oqx4aWqTZrJub2Emqdh
	rDhzdL6HAVDFirJX96fsji3wzDnHXPvMJ8rFrkgu3KjLD8XfphpjMIQ6wl5FDwBhoHT3WH1cxhG
	5d9m0qXvQTmlYwQLmehG2QMOzpFbTh8sRtYJpd3uc+YVhsi20kYVTGTQ8LPit6KGf0/hJ9W5zi7
	5d/qHTdSjG6g5AT0p6PAsU8649+3hbqz+3ob4q8Coz7y/2HBx3369F6Zjmw8NXsUOtXuJQeAf9h
	tv0uTA9Kp4TdMvZLFsJe6yLnywPAzyNmNyN6emcuL2BvB05wtYQpfAAqx1byIJyvY0EIMw+N0eP
	Q==
X-Received: by 2002:a05:690c:31a:b0:8b5:6c1:e363 with SMTP id
 00721157ae682-8b919154516mr26297027b3.9.1798131663382; Thu, 24 Dec 2026
 09:01:03 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224164554.970498-1-robimarko@gmail.com> <20261224164554.970498-8-robimarko@gmail.com>
 <sashiko-outbox-287537@kernel.org>
In-Reply-To: <sashiko-outbox-287537@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Thu, 24 Dec 2026 18:00:52 +0100
X-Gm-Features: Aa3M54p7UFWSBLZ0qF2BJLYgYjC0EB_ssR7bbXZeUW01euXQVnc0Ttva_k7QwwQ
Message-ID: <CAOX2RU6voB3a93bJRympWWE1SsLr_5yJow6MAurTwQxCEBNW8g@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 24 Dec 2026 at 17:56, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: ipq8074: hardcoded external PMIC s3 supply in
>   SoC dtsi
> --
>
> commit a747c314f90b5332682430d2a3de69b5c52c2a2b
> Author: Robert Marko <robimarko@gmail.com>
>
> arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
>
> This commit adds the APSS CPRv4 power-controller node, CPR performance le=
vels,
> and CPU OPP table to ipq8074.dtsi, and wires the four Cortex-A53 CPUs to =
the
> APSS clock and CPR power domain.
>
> > diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dt=
s/qcom/ipq8074.dtsi
> > index 1771130f9d5ec..53cf2ef064efd 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
>
> [ ... ]
>
> > @@ -848,6 +946,44 @@ watchdog: watchdog@b017000 {
> >                       timeout-sec =3D <30>;
> >               };
> >
> > +             apc_cpr: power-controller@b018000 {
> > +                     compatible =3D "qcom,ipq8074-cpr4";
> > +                     reg =3D <0x0b018000 0x4000>;
> > +                     clocks =3D <&xo>;
> > +                     interrupts =3D <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
> > +                     vdd-supply =3D <&s3>;
>
> [Severity: Low]
> Should ipq8074.dtsi hardcode vdd-supply =3D <&s3> on an enabled-by-defaul=
t
> apc_cpr node?
>
> The s3 label is defined in pmp8074.dtsi under &spmi_bus, which itself dep=
ends
> on ipq8074.dtsi.  Referencing &s3 from ipq8074.dtsi creates a circular
> dependency between the SoC and PMIC files, and fails dtc compilation for =
any
> board DTS that includes ipq8074.dtsi without pmp8074.dtsi.
>
> A board using a different PMIC that also defines an unprefixed s3 label w=
ould
> silently bind the wrong supply to apc_cpr.

All boards, as far I know, use the companion PMP8074 PMIC, which is
modeled in pmp8074.dtsi
and will be included in the board DTS.
We could include pmp8074.dtsi directly in the ipq8074.dtsi, but I dont
think that is recommended.

Or we could set the 'vdd-supply =3D <&s3>;' in each board DTS?

Regards,
Robert

>
> Leaving apc_cpr disabled without vdd-supply in ipq8074.dtsi and setting
> vdd-supply =3D <&s3> with status =3D "okay" in pmp8074.dtsi or the board =
DTS files
> (matching ipq8074-hk01.dts and ipq6018-mp5496.dtsi) would keep ipq8074.dt=
si
> self-contained.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224164554.97=
0498-1-robimarko@gmail.com?part=3D7
