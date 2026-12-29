Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559942;
	b=pWrauc+QgH7irw4kPPmuxmutlnW0cTXAHrsLX3ae+AAtV0RauRU1rE5QVvi3ExeWOx8B
	 HSUSq1YwaVD95WtoJD8J6JVe/EOaeFpzIBETpHkdaYP5xXYtnBtT5iILi5dMEG279T/Vh
	 7KMDd2cM44JsbW6hKo1rEzAqssWVr5xlRFVNsWYOMjcozwzq2E2TJUrgIQC3dqDIrLxHg
	 OtVlsbPi95CyDnCUiPeZNBnnr62BoSzSK8fXfp+N7TK+Y2U2Q446W5Sj+qVwDTHLC4aIm
	 nfGDoWyAxEYiTH6VgNRlVIb1iLeIcdKVvTPW2rrAScz9sotyxEH+rDQagmIttl6nykg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=21Svw6BVEb3hVyxWpubdqclM7hSCu864A/TAAKsn9Hk=;
	b=ABOIuOScR7G74ew3aehQxqnCd1cBUZCpC75IDG/5gLGv7l9PWaua1qiExG3z5X2VHyTJ
	 d2Mu6PLjMO91ah7ineyx9cJTSuO6ueskXJDo7WeMnFHxQWJjnDrE1qKJJmj8+Kbwx4hgJ
	 Q35SsvZZm2kvTEgBNGgqV/Q7bsTAfBmjxDqzfFqGhMiiAQ2wLc4t/1Y/0L5NKFFeWZ5xa
	 TLxpi/2SDxPJL9XuNrAMFOetFP3xRaz6TRDJ+8VIDLDQ6oqrPQkq6qdsuKqBefU09sB2V
	 K94qOtY57llKYhyHin4K5VfLlTtJb2SyndNFnlR11/SqMRklSkDYt3XAtyT2ZEgtBtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A1Gndi/4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50829606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A1Gndi/4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 745A71F000D9;
	Tue, 29 Dec 2026 15:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798559941;
	bh=21Svw6BVEb3hVyxWpubdqclM7hSCu864A/TAAKsn9Hk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A1Gndi/4KKY5driInF6ok8IWlhJGKSioh0DZDW4TmutDWsFIym45QwgLWtcKPEWlJ
	 9FJWsKYpJbXfmXczduTTLyH3v/oqzU3OKgQr0as5il8GBbh40zQGhBhZvcVrMj3YQN
	 t+R5i8AX2a/5B9cVEDl5huGOqpXBCyzLrAT+njnknTeZ+EEZDBPygmJm4cyeRXMbou
	 Q6/DvdmI1jvcmwEVOBsMAi7UeZW8Ud/GzZcw0Yr2yZ67UR73KNCQgcQyd3qJT4Nnad
	 UBr4A8e7unng0jzWNIaceHsUZmQ8eAW8rZT2fK1AzTPGQIUaTbTUOCeL56wi8T0Ua0
	 HrU4AD6mUivug==
Message-ID: <sashiko-outbox-291751@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/6] drm/msm/dpu: do not assume a merged datapath
 when validating mode clock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahadevan P" <mahadevan.p@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-lm_fixes_final-v5-2-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
 <20261229-lm_fixes_final-v5-2-a8f2cdba78cd@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 15:59:00 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/dpu: circular no-op clock check in
  dpu_crtc_mode_valid()
- [Low] drm/msm/dpu: TOCTOU double-read of max_core_clk_rate in
  dpu_crtc_mode_valid()
--

commit 7fd1d87a5f5e9a7ae3948c8e76bba7051d883805
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

drm/msm/dpu: do not assume a merged datapath when validating mode clock

This commit changes dpu_crtc_mode_valid() to divide adjusted_mode_clk by
dpu_crtc_num_lm_for_mode() instead of halving it whenever the hardware
supports 3d_merge.

> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/m=
sm/disp/dpu1/dpu_crtc.c
> index 241e0e5f10435..361d296da8b02 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c

[ ... ]

> @@ -1657,8 +1658,8 @@ static enum drm_mode_status dpu_crtc_mode_valid(str=
uct drm_crtc *crtc,
>  	adjusted_mode_clk =3D dpu_core_perf_adjusted_mode_clk(mode->clock,
>  							    dpu_kms->perf.perf_cfg);
> =20
> -	if (dpu_kms->catalog->caps->has_3d_merge)
> -		adjusted_mode_clk /=3D 2;
> +	adjusted_mode_clk =3D div_u64(adjusted_mode_clk,
> +				    dpu_crtc_num_lm_for_mode(dpu_kms, mode));
> =20
>  	/*
>  	 * The given mode, adjusted for the perf clock factor, should not exceed

[Severity: Medium]
Does dividing by dpu_crtc_num_lm_for_mode() actually change which modes
dpu_crtc_mode_valid() accepts?

In commit "drm/msm/dpu: split modes a single layer mixer cannot clock",
dpu_crtc_num_lm_for_mode() already returns 2 on has_3d_merge hardware
whenever a narrow mode exceeds max_core_clk_rate:

drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c:dpu_crtc_num_lm_for_mode() {
	...
	mode_clk =3D dpu_core_perf_adjusted_mode_clk(mode->clock,
						   dpu_kms->perf.perf_cfg);
	if (mode_clk * 1000 > dpu_kms->perf.max_core_clk_rate)
		return 2;
	...
}

Because of that check, narrow modes whose adjusted clock exceeds
max_core_clk_rate still get divided by 2 and pass up to twice
max_core_clk_rate, while modes that fit within max_core_clk_rate pass
either way.  The net result is identical to the old has_3d_merge halving,
except dpu_core_perf_adjusted_mode_clk() now runs twice and does a 64-bit
div_u64().

The commit message also contradicts that behavior by claiming narrow modes
are held to one mixer, and overstates that dpu_crtc_num_lm_for_mode()
reports the mixer count really used, since dpu_crtc_get_topology() only
calls it when has_3d_merge is set and topology.num_dsc is 0.

[Severity: Low]
Can calling dpu_crtc_num_lm_for_mode() here introduce a TOCTOU race on
dpu_kms->perf.max_core_clk_rate?

dpu_core_perf_debugfs_init() exposes max_core_clk_rate as a writable
debugfs u64 whose setter (debugfs_u64_set()) writes without locking.  With
has_3d_merge enabled and a 300 MHz narrow mode:

CPU0                                   CPU1
dpu_crtc_mode_valid()
  dpu_crtc_num_lm_for_mode()
    reads max_core_clk_rate (400 MHz)
    300 MHz <=3D 400 MHz -> returns 1
                                       debugfs_u64_set()
                                         max_core_clk_rate =3D 200 MHz
  adjusted_mode_clk /=3D 1 (300 MHz)
  reads max_core_clk_rate (200 MHz)
  200 MHz < 300 MHz
    -> MODE_CLOCK_HIGH  <-- spurious rejection

The mode is valid at both 400 MHz (one mixer) and 200 MHz (two mixers),
yet dpu_crtc_mode_valid() rejects it.  The unlocked 64-bit loads and store
are also a data race and can tear on 32-bit ARM.  Sampling
max_core_clk_rate once avoids the TOCTOU mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-lm_fixes_f=
inal-v5-0-a8f2cdba78cd@oss.qualcomm.com?part=3D2
