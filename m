Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798424881;
	b=ShD73Yvoo050G6RuDf84Kj3KqL5m8iy4yrjsheqPAeD3bpDhQoDcTXePrBzgFFI5TVqV
	 08tAUEXbIJ+gCQavRNhzOGuET7TMWdZM4sowH8Hu7SCxq2Osbj6NR5IoXS8/NgEgTPSER
	 2YHwlUUNijCOFm3XAVsWThR/Gj0q/qRTH6wsMyZFBlJec6xL9kkYZfzsgkqd5HianYFTe
	 ydOyX79crojJBJ7J3k0XhqWzvZHP/ihfo8yD40IbKyA9XwJlVQrbiwfFtfICKEkdx1D3H
	 /ZUIe27TnHrJ4q+kb+jaNLAJ/0zH/D9H2R9G11QVwq8inrn4MRvykcPaPl3rnVhFeXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798424881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
	b=xlbmtJu3Lw4F2Sazp/NCMuSOPnYYviaOsOBW2JeITZRzEXXwnGTb7MxNYCESCKtmHHtl
	 90mEUo5aIR8m9jBWbXgKENwKi/UaS1A025hNNwToef51EY5CFIuozuYx9rkaTHImKJWfX
	 XoLnIUyrbagdAMZKCoYAQRBL7tCuFtsEJ4C+5N9NEoitzgIxAejqA7N89QlSNAoxLDzsB
	 uIFdHjf3qJ6xkiuIEi5eJqJlh+cu1JwmotDrTHK1l8qxwm30CjaIb63oNy4injWa9BvvL
	 UL7hLsDbNOt96VkFvZPFo1CPG+z6EGGKMt5mrjOrufEGA9fPFae7LtaizkxJdh+xkuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nWSZT/XO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0499606A683
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 02:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0499606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nWSZT/XO
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9265d3719feso31243206d6.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 18:27:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798424879; cv=none;
        d=google.com; s=arc-20260327;
        b=FPfc8sL1bhQyli4UAv/rDuw9JuVXnJqnuUaVscn2q5iAGeXxMllIHu6RGfpbM0NJA/
         Qfeq7LxpAGUOAA8/6uU/ZpSOm45oRz5+jIV9NNmstd7f2bjFDtY9Kkq0MMyUniRQYaeQ
         fvl07BBL5M6lV750mlQCPW+LLNtTRczV5k8N/o/62n+PKnxuWBNvyS6l/CP4qtwNwrH0
         1fr0WABrI4+hcU8eBF+Ra3zvxmzPG4Vx+q6P5s29SnMXaqvCh3p8gBflxTvZCbnirrRQ
         dq7Q2Q0iXt9WJgFgcWm4uutgZcivdEQu1XN/Kyws97kb6EwLqtQ+ixpMUd7dWnGpxuwV
         c38w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
        fh=eyU+4qUY0lVn0CV2AhqRNqV53IwQi0Gb7VHPeQiipOc=;
        b=l534bciAOVtLh6ExVfHat7DYybpg6oagzPoXC62EHLNkxmIe0Ngkilc83t4h6OEyEA
         HWSMyXtISL0qi6Kd3Kcsj6eGPkTDZDZZ4cneLH+Xewrmqtk9EECKfDy4A/fnu8oyGnqO
         9Yh+NI6S2SYWEHMhEnDyvHY1k6yqjetQthtMmo6+yU933jyl4SdlVAcoYgrJwMFfuFhl
         04t/vnwQPMi5+sytL3Wz02wlsuHuzU/+CGhsXkYIRLuuIAn+Cs16EaN9Zk3rp/ltgHC7
         tn5DKyZIKYpgPRab8/3huG/YuBViPYT0MDy4Kmv/dh92BoYuvn8x0OIbYtamfvp0XD8b
         i5JQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798424879; x=1799029679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
        b=nWSZT/XOc6scqrravSgcWqws/a54fw9rF2h69mDkjrzmrZlycsDQT61Zx4jxJvC8Co
         hzMpK/vSJyvZDstkDAgzuP8YJC9PClcc9CSWfIlT1UzI7msvOi18Sh7LUK0dIBYPCfrm
         r15At9xqBnvPAHIMzFgkWMge85iBJqiTHrW3RmhvA6vk4t0qQ0S5SxbjCgbVeLb7HuBt
         ze4HyRX0FrHlYVDHDmFYI4GKls4Mt21AhmzJwPIgpaS9DHUksr/d/pHB2hpSDF7nhBy3
         JAe1YWR6AzoEACjEOOJWx7unUF/VNK+rSRAOVWSvIwS5yGY4BiJCHFQouP3nYWh/bROE
         u7ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798424879; x=1799029679;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sFq45GxAz5z/izfj4WluqKF/E9u06C1zt578L9XAN1E=;
        b=eVCi3gApQsDEnsNO18y3oBDb0EHHzM9LA8MtzRSPGoXzjitJVwOKM9IL46N/YlZglV
         pqC7bWm0KoiXtUbMi7sRaHEXwK3oZ8eUkWQFlUHbNGGYKgj/jemAcXg1iwUYHgeQ8Adk
         yp5tt0q9F5E6dsZW7U7CviqKrN6w8o/9U/RwwvP6YJ6XFvMig2R7voqdPdimT82xBBTp
         4JCYNzwth3F7SuAWXaKHc6fzD9r58JOjrUzJ3J3Ie/WymjRMeOMgIimly+bLny6dOIVa
         heImBlsVaETib4qiH6xiTM7yt0iFAgkutqOGo89EEwqsk8FUCFnCdgKn54J/IOspaMhS
         eC2Q==
X-Forwarded-Encrypted: i=1; AL+hErGSzD0oFIiIv7n+i86tQv2HeUgkaqk7iXVunubVDKqeq09DYOLmwM+7COYxvIfTM8xW1ggxMqIXAJGpDBdU@vger.kernel.org
X-Gm-Message-State: AB4q+uH9rw4sqFf/BiT8vICPQ2zmGHWDqCM3DxYCPisUKF5hywZNsIgE
	ZUTPU7aq8LHhhEEaWoHPFZt0wNGxgq90qyfwHG2h3KAddQdK+5kbhRLCrDtKb+nzc4/FLsvpTWr
	inkTZS/VO4ZTdqjEC9jf0aTybz0ZpMEiRt+j5J+rsiA==
X-Gm-Gg: AZFdTZc0QkmeBsyfxIF2iWPhe0k+6arcDWiqFUegLRQj0ldIfGYKRASQALAwYFb+7L3
	T4xDkOYXDK/ZhQ/u4Pe9bHKJt6EU5DF0HbzvOgXZ88iBCadbwxXQg+X2CYGmgRL6Gn0BXAl6u1+
	7z/+vU8bZj0PQSeMbmuqBS12nEre0jZAZBtWlTgMhmnmctDwSxFzAcorRd8BEf3RtvWL4xdSXy0
	yy/6zaKwjfvY7e+Pvi0p7FEo/yrUQMSJKDFtipIBeEkhq1dtAvonvMKBTGmBatXXnOiFqVJlwK2
	rFQn1yyMPuOc1SbXJM3IVVyETPYA0XOyoQ3KcQoV9/2gSFE1NzLs047gXGRMRvzdFlIxQKbu/3Q
	4zNNzfNpEZ6ZQ876XPk/24F+tlQ69HLmOYI2KpFPQLHoD2S95koUnPAx89g==
X-Received: by 2002:ad4:5e88:0:b0:924:87ad:30f2 with SMTP id
 6a1803df08f44-9249fc97c58mr336688786d6.23.1798424878880; Sun, 27 Dec 2026
 18:27:58 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-lumia-03-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com>
 <20261227-lumia-03-clk-rcg-dsi-v1-2-92ddf380ee8b@gmail.com> <sashiko-outbox-289146@kernel.org>
In-Reply-To: <sashiko-outbox-289146@kernel.org>
From: 512KB <0x200kb@gmail.com>
Date: Mon, 28 Dec 2026 10:28:00 +0800
X-Gm-Features: Aa3M54qaSD3VbnyyAJHC-2U5FGjAz0uHGolyyNfO2sP8aevTAFrLvYjyW2ztgWc
Message-ID: <CANBr_bobjaDnbwMVB5dDSQ=HVmG5OMuZhL=Tk8XRDjWFsWLQtw@mail.gmail.com>
Subject: Re: [PATCH 2/2] clk: qcom: clk-rcg: Round up divider in clk_rcg_esc ops
To: sashiko-reviews@lists.linux.dev
Cc: linux-clk@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for catching this.

Agreed that switching clk_rcg_esc_determine_rate() and
clk_rcg_esc_set_rate() to DIV_ROUND_UP() breaks dsi_calc_clk_rate_v2()
(which passes a floor-truncated escape clock rate) and inflates the
divider past pre_div_max when src_rate is not an exact multiple of
div.

Maintainers, please drop this patch (2/2). I have dropped it from v2
and resent patch 1 standalone as "[PATCH v2] clk: qcom: clk-rcg:
Bypass pre-divider in clk_rcg_bypass2_set_rate()" (Message-Id:
20261227-lumia-03-clk-rcg-dsi-v2-1-d64c12aca35a@gmail.com).

<sashiko-bot@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=8827=E6=97=A5=E5=91=
=A8=E6=97=A5 02:13=E5=86=99=E9=81=93=EF=BC=9A
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] clk: qcom: clk_rcg_esc_set_rate() inflates div and silently
>   fails at max
> - [High] clk: qcom: clk_rcg_esc_determine_rate() rejects
>   dsi_calc_clk_rate_v2() rates
> --
>
> commit 6c04ec01201c1fb64dd762eaa232ec998bd463e4
> Author: Bin Kong <0x200kb@gmail.com>
>
> clk: qcom: clk-rcg: Round up divider in clk_rcg_esc ops
>
> This commit switches clk_rcg_esc_determine_rate() and
> clk_rcg_esc_set_rate() from truncating division to DIV_ROUND_UP() when
> computing the pre-divider.
>
> > diff --git a/drivers/clk/qcom/clk-rcg.c b/drivers/clk/qcom/clk-rcg.c
> > index 4c47e8b85dfd1..97d9c0077e684 100644
> > --- a/drivers/clk/qcom/clk-rcg.c
> > +++ b/drivers/clk/qcom/clk-rcg.c
> > @@ -691,7 +691,7 @@ static int clk_rcg_esc_determine_rate(struct clk_hw=
 *hw,
> >
> >       src_rate =3D clk_hw_get_rate(req->best_parent_hw);
> >
> > -     div =3D src_rate / req->rate;
> > +     div =3D DIV_ROUND_UP(src_rate, req->rate);
> >
> >       if (div >=3D 1 && div <=3D pre_div_max) {
> >               req->best_parent_rate =3D src_rate;
>
> [Severity: High]
> Can this break DSI link setup for dsi_calc_clk_rate_v2()?
>
> The only in-tree users of clk_rcg_esc_ops are dsi1_esc_src and dsi2_esc_s=
rc
> (pre_div_max =3D 16).  In drivers/gpu/drm/msm/dsi/dsi_host.c,
> dsi_calc_clk_rate_v2() computes esc_clk_rate =3D byte_clk_rate / esc_div =
with
> truncating division and passes that rate to clk_set_rate().
>
> When byte_clk_rate is not divisible by esc_div, DIV_ROUND_UP() rounds up =
to
> esc_div + 1.  At esc_div =3D=3D 16 this returns -EINVAL and regresses DSI=
 link
> bring-up; for smaller esc_div it programs a slower clock than the rate
> passed to msm_dsi_dphy_timing_calc().
>
> dsi_calc_clk_rate_v2() would also need to stop passing a floor-truncated
> rate (for example, using DIV_ROUND_UP(byte_clk_rate, esc_div)).
>
> > @@ -728,7 +728,7 @@ static int clk_rcg_esc_set_rate(struct clk_hw *hw, =
unsigned long rate,
> >               }
> >       }
> >
> > -     div =3D parent_rate / rate;
> > +     div =3D DIV_ROUND_UP(parent_rate, rate);
> >
> >       if (div >=3D 1 && div <=3D pre_div_max) {
> >               f.pre_div =3D div;
>
> [Severity: High]
> Will clk_rcg_esc_set_rate() inflate div and silently fail at pre_div_max?
>
> clk_rcg_esc_determine_rate() still computes req->rate =3D src_rate / div =
with
> truncating division.  When src_rate % div !=3D 0, DIV_ROUND_UP(parent_rat=
e,
> rate) here computes at least div + 1 instead of recovering div.
>
> When div =3D=3D pre_div_max (16 on MSM8960) with a remainder, this comput=
es 17
> and returns -EINVAL without updating ns_reg.  Because clk_change_rate()
> ignores the return value of ops->set_rate(), clk_set_rate() silently
> succeeds while leaving the hardware divider stale.
>
> For smaller dividers, this programs a lower rate than determine_rate()
> reported, breaking PRE_RATE_CHANGE/POST_RATE_CHANGE notifier symmetry on
> repeated calls.  Rounding req->rate up with DIV_ROUND_UP_ULL() (as in
> divider_determine_rate()) would let set_rate() recover the same divider.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lumia-03=
-clk-rcg-dsi-v1-0-92ddf380ee8b@gmail.com?part=3D2
