Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269388;
	b=Mk0rFk900rRTIDThHKW2F3LmtARTKCV8zkNbJOrPg95Kmtlwjdbl0xM9nNyo7v4a29rN
	 7vzHi0LBDdDty5JaHG5Ei99lHU/u5x36+G4WKvRTsYlbMowboLRWXYdj4z13BWEBBybpb
	 MzLfkIFfL/7Bz0eG68TNKrsQG8fh7JJgL2nufsIqZ+B/OX2PkXiyUBv09NnGyt5Ywt0+V
	 7i30ZdZ8ev73vIbhcNYkGXt/Ge0cKikKSvdxihS2vhayVZjAPxcC2mp5o5Tf/fO/sNgpa
	 jOGDdY6jW6iA+3apZZT2jj2CkS7ykp9Jt8jaArkvzoCbA/C1ZkEuI0KFgvx8hvBRRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FWJ/foOzgxH0fu6zZZScza8SSgG1QPC9I/5MdNWD8+k=;
	b=NZRZ1cJ3cyjarKTdIeLiTSkHkqBSC5bO8rZQAX5kZuZh5tqf9oRTamHUQaVAxuy9ePVl
	 u1BnRyN5MeMCsRAGok8eGcYDWWRKjdEfUMDpqw6gwy6T3Y+kphrKanrzVhRQSL9SJGZZY
	 y5q7Bm48b9Fkbk8bBI/aj5r+72nZdkD1Bs1fxylVbroDRsvx9HzvXThO61oqw4cf9ggys
	 TdFSIz5FXJymS5QxFFItJLDtQqj0IW+ilRbEX86eIRpy7cScD4b5zxK9mU6qLg6tonFb3
	 qaDByDn8iaaVpa54mQL+QSoAPd+oAWc/lyZ7d/MmwGsmTRff9e53A6CIPODOogdf0kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bUbICsJw;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98929606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 17:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98929606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bUbICsJw
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so5051484a12.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797269386; x=1797874186; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FWJ/foOzgxH0fu6zZZScza8SSgG1QPC9I/5MdNWD8+k=;
        b=bUbICsJwKf9k1A6uTrbiLdub+EdQ3zQesiHYUsjxDoPF0lqh7G/HRxYK5N+eGiKxvH
         LkQN7F8wbDh8A9nbIwo+vUPMyHbPQcHdSO2akPvx+3dt/Wq1GcUGsg8+2pGzqBnIL/SX
         t/UDOtjO7m0Ioy3FCVZLh1zhlaJuYv5ckSoIo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269386; x=1797874186;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FWJ/foOzgxH0fu6zZZScza8SSgG1QPC9I/5MdNWD8+k=;
        b=HnpYFzRETNyoccoIz7AVP1ymmgUYHzLBkP2szL3WQjvWPi6frJYETDKXGhw4z7vUrd
         v67vsp/N3cnNyHPuNx65X6zvWmG+UqzptY9fecYCzHNj/6h1h5ceY8fGpEu5Fwn0dARc
         DNwaEFa/HQM7LAzFgcF9LAE1azG59iEtYIudIkSFSagdAnZa9CwVTb4xcqxnwnNt2CYH
         GVhVQWN5J0A1HlZaImSV5o+FFmWNOitiPM5oD6TeYev/zQA5Hh3VWovHkNWEEYjAvkQi
         wYSie5duAwopvI8GlfKLj2Ytkq929E7sRNPmHhgO/I//faR+tj4pfD+E+F64lqe5Y+QS
         tY/g==
X-Forwarded-Encrypted: i=1; AL+hErHOZfsLbWrBc9mPgtpMk1n0gVjHSadIjEwkGk6eRB4Zi8PI15XWMzwGMei9JN+1tI2OMWQ4LuAKBey5GVpD@vger.kernel.org
X-Gm-Message-State: AB4q+uHq/Q6h9fLnwDYIgANpBUUeZZZR4xieWu6hTfmNJyQLoxN6HGvs
	qQWf9mLlGZm2/TvS0h6k7oTXxU3SltdKIPj30GhOVHDpJtW41pesciy9E7CU61cGpP9Uo536R0K
	bWbKqREhY
X-Gm-Gg: AZFdTZdKYtKnQOxfz80LnoyAQEO5aU+o7UQKfUM7xW4zn3FTHmfFSDFVLj3ubzxTLPr
	c5WVV9mudEm0Sz0T/yw5ZTADYx+i9sjCrJoIUnWH7LwrHlBaZ54gerN0qF55T7VQFYk0sSicU4b
	bQ0TfO1voRRdmhvurw0WMcQrAyyU700+X2HDONUas1UEYlbRz/ywd04RuWKa9xJ3g0tokZ8AdH9
	l+mgNG6E3hCKaGnmp7ZVexKD4vm1tUrbA0Uj8smBQS271lQpdGD/+qxBFM+3utZL44OrIKxUYiL
	L9zYeAtkek/1jHnvdrBYoy7a3NmL9xXoWjuEzbiOyG16TqSCG3bX1bpJ6xkXkKI4uED0rp8fXpZ
	SeDD0j1Omb62Ou031RJxGq7Xn7w7o0ES4KRbOgfTB1j0JFxgc0t3AdmRxaQlFLGkaFtNPuRpw4W
	wE+b23QAVypUAN+cpr8xl93OewSk1VWvRBLKSrZHXOnNMGilsaVCdU9rNeLGG3/ntzb8Zi9DzjT
	QP59pyGP6o8svpFonCrlI26NjtYSUNBmZtlRn58D8u7g6S1fpuC/2hbdsHnaN1OULriHF8HH/nl
	e6gNQ75WJO8iFVzDvQH7BHODDuc37x1S21lvIV4AOJCM30kXGO26jU21pwMgqaPNSrbzWQOXWDl
	NA1Qo4IlygmxPIw==
X-Received: by 2002:a05:6402:2742:b0:6b1:ef16:1855 with SMTP id 4fb4d7f45d1cf-6c3c5ed14d2mr3537547a12.18.1797269386032;
        Mon, 14 Dec 2026 09:29:46 -0800 (PST)
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com. [209.85.218.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40db0ef8fsm2263633a12.21.2026.12.14.09.29.45
        for <linux-arm-msm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:29:45 -0800 (PST)
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5273da69b9so656281366b.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:29:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF6gZQfzd72Vnfpn5ZA5VwV/UZ04dfaeznXrBAhdz9BUJBcOjM6blQDd0UQgK7uXyqUcrdpb27Dvyf/UesM@vger.kernel.org
X-Received: by 2002:a05:600c:4e89:b0:4bc:d9d:530b with SMTP id
 5b1f17b1804b1-4bc368bea5amr122368905e9.23.1797269008796; Mon, 14 Dec 2026
 09:23:28 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com> <sashiko-outbox-267975@kernel.org>
In-Reply-To: <sashiko-outbox-267975@kernel.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 09:23:16 -0800
X-Gmail-Original-Message-ID: <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
X-Gm-Features: Aa3M54pvuksFZa3eibH7ofyQuYIvKWTBBDD2C2kJ0ucK200QX6Z1zuJOmePF4Nc
Message-ID: <CAD=FV=U3rhRMcOVwxNvCD+_3yUnjpvsyctx1idLTRgPitjDwBA@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-arm-msm <linux-arm-msm@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
	tingwei.zhang@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 13, 2026 at 11:25=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/panel-edp: CH7513 bridge added to edp_panels with
>   hardcoded short delays
> --
>
> commit bf94fb289dd351d9e94c40399230f806b7c71166
> Author: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
>
> drm/panel-edp: Add Chrontel CH7513
>
> This commit adds an entry for the Chrontel CH7513 eDP-to-LVDS bridge
> (panel ID CHR 0x408c) to edp_panels[] in panel-edp.c using the
> delay_200_500_e50 timing profile.
>
> > diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/=
panel-edp.c
> > index 66bef06f2c5e3..26c288af9ee9b 100644
> > --- a/drivers/gpu/drm/panel/panel-edp.c
> > +++ b/drivers/gpu/drm/panel/panel-edp.c
> > @@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] =
=3D {
> >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140=
FHM-T0A"),
> >       EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116=
WH2-M32"),
> >
> > +     EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH751=
3"),
>
> [Severity: Medium]
> Should an eDP-to-LVDS bridge chip like CH7513 be added to edp_panels[]
> with hardcoded short delays?
>
> find_edp_panel() falls back to matching panel_id alone, so every CH7513
> reporting CHR 0x408c gets delay_200_500_e50 (enable 50 ms, disable 0 ms,
> unprepare 500 ms).  generic_edp_panel_probe() then overwrites the whole
> desc->delay struct, wiping out DT HPD delay properties as well.
>
> Because CH7513 can drive arbitrary downstream LVDS panels that routinely
> require longer sequencing delays (for example 200 ms enable, 110 ms
> disable, and 1000 ms unprepare), forcing these short timings can cause
> visual glitches, power-off display flash, or failed power-cycle recovery.
>
> The commit message also calls delay_200_500_e50 "the generic delays",
> but it is one of the shortest panel-specific presets rather than the
> driver's generic fallback in panel_edp_set_conservative_timings().
>
> Modeling CH7513 as a drm_bridge chained to a downstream LVDS panel
> driver (as done by parade-ps8622 or nxp-ptn3460) would let the bridge
> and panel each enforce their own power-sequencing constraints.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-hamoa_co=
me_edp-v1-0-a1e60279ce19@oss.qualcomm.com?part=3D1

While I haven't dug into all the details of your bridge chip,
Sashiko's review here seems sensible. If you believe Sashiko is
incorrect, please let us know.

-Doug
