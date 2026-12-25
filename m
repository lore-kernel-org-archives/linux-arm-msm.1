Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241838;
	b=0Z9cj71EqJA6PQ0Fo9qk295UD5sRRFZjKega2ho5MpwvOWlC3r8yumKPk1r5VHxxZ+Oa
	 a0CAvA7iYmLXT01TLOCVJ/ctcvF/6GryUigWiXyKG/KI8fBo2aqRGk0E3V/rscYS8N1oQ
	 0zUjxbc//z+lH4zl9uJzspTETHauWMFyKngDe7LQZgv5WrfMSjpk9cbc+Nd7upzFfX2jG
	 7n4Xko26p2h+dEJGwbCOoSLYeMsZaATwqs5OD22fLfnlJPJGGf9qcPFn4Ihf9EwyEpqLe
	 rkWQhGne4R0/nmeuUDTDm1Z+04jsZKJlphnE4o/2SV3WbNEnQkUg3ialOVFOF7tx6Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241838;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ApGnsWGwqOja3dpSl3+adVPuXsC3tZw0YztoERAca/Q=;
	b=yVv1wkh+RyCxom7/3vCw8nhskWxcyHDsOTy4wRotcv9dpMkTG5wdoAdmLpG+XQjuoac9
	 L5YySb1M5HH3r9OqOf+q/k5/A9SvbTwFR3z60sL6+wDvkSrWCX8Q5wFbaG2ILA2Ei7J2C
	 OEgBHkhF3Y6h6duueFrnJ+r3Y/BFT/8uTpERQzx3Z6n0qwFcnRJcPUIAkvCjWt5JEXjii
	 t9XFP4I+Uxi9rGxBqPgqsYMpZ4FXvmlkz+LvwBUjqrIwPtxHNI86Bj5qkUvf+753Jb43R
	 yffqNgCKcQw+gplpAqjl2piGYCmqc7ex4PEsTLc4scPN7yjnuOnBkTgrCJpmhLrjvgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obZj0Q+V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768CF606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 23:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obZj0Q+V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0FFB1F000D9;
	Fri, 25 Dec 2026 23:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798241838;
	bh=ApGnsWGwqOja3dpSl3+adVPuXsC3tZw0YztoERAca/Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=obZj0Q+VntKVNi5VkaoZnTy0saenKidC+Czwi4o+uy/N0EACZvh4KFQPt8qOAasjA
	 TvCzqeg/yKZiywg5Nz51Lr6QuYHhuuxOq+3A2ylVZpQQpfUk36dzUJ5moZMjZqDsFI
	 Dyl/s/edQZyg21KnpISriElIAuSC4q0nTyS8SsPEx/PW2w9b8kFbzkUHfRXsmlmzOT
	 pFL4C1PAAGBhhcwcEG3wPgaWb/c9uxojrw2vZXWBabMQgFMj6Qo4umKA7l9Ajzwrs0
	 p+kj3TwPwMQlOFdoFTxkXtg5CJOC5WP3KzLOC218Nh3zTOP/j/2iNrjQanKws7fsxC
	 nm7PAyWM4C/NQ==
Message-ID: <sashiko-outbox-288521@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/5] drm/msm/dp: synchronize HPD IRQ before runtime
 PM put in hpd_disable
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gianfranco Mariotti" <gianfranco.mariotti94@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261225232445.23102-6-gianfranco.mariotti94@gmail.com>
References: <20261225232445.23102-1-gianfranco.mariotti94@gmail.com>
 <20261225232445.23102-6-gianfranco.mariotti94@gmail.com>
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
Date: Fri, 25 Dec 2026 23:37:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/msm/dp: relaxed readback in msm_dp_aux_hpd_intr_disable()
  lacks barrier
--

commit 35937aced69d638c439da49ecaf9f12b21ff2084
Author: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

drm/msm/dp: synchronize HPD IRQ before runtime PM put in hpd_disable

This commit masks HPD interrupts with a readback flush and calls
synchronize_irq() in msm_dp_bridge_hpd_disable() before disabling the HPD
block and dropping the runtime PM reference.

> diff --git a/drivers/gpu/drm/msm/dp/dp_aux.c b/drivers/gpu/drm/msm/dp/dp_=
aux.c
> index 2c0bc719a221a..0fde8bbef3810 100644
> --- a/drivers/gpu/drm/msm/dp/dp_aux.c
> +++ b/drivers/gpu/drm/msm/dp/dp_aux.c
> @@ -650,6 +650,8 @@ void msm_dp_aux_hpd_intr_disable(struct drm_dp_aux *m=
sm_dp_aux)
>  	reg &=3D ~DP_DP_HPD_INT_MASK;
>  	msm_dp_write_aux(aux, REG_DP_DP_HPD_INT_MASK,
>  		     reg & DP_DP_HPD_INT_MASK);
> +	/* Flush posted write before callers synchronize_irq() */
> +	msm_dp_read_aux(aux, REG_DP_DP_HPD_INT_MASK);

[Severity: Medium]
Does msm_dp_read_aux() actually order the posted write before
synchronize_irq()?

msm_dp_read_aux() uses readl_relaxed(), which omits the post-read IO barrier
provided by readl().  With the return value discarded, the CPU can sample
IRQ and thread state in synchronize_irq() before the REG_DP_DP_HPD_INT_MASK
readback completes.

An incoming HPD interrupt can still wake msm_dp_display_irq_thread() after
synchronize_irq() returns in msm_dp_bridge_hpd_disable(), re-exposing the
pm_runtime_put_sync() / disable_irq() deadlock.  Using readl() directly
(or an ordered helper) for the readback would enforce the ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225232445.2310=
2-1-gianfranco.mariotti94@gmail.com?part=3D5
