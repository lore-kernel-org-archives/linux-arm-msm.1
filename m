Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797709835;
	b=kk1wn4STwnciV1wbiurpfBuEMHSCQYRc+l1nGL1dUZvWIf+CWPg28sC+QzOWdCyjnEcN
	 mPiNqM0F+HALJNykOZ9bXHWZrz0VkcVf+8JvQzUoBpo1C+B22V4sRk1X9SBGY7UZDVFVG
	 7LCElhbllfRMwEWY6+fHpEMRYbHYHWXdjOU4PZlxrgAepjKskuVumwlYzfzupfS0J+0E+
	 AtliGfBNfiCpbibI1ji1zSqoG0FFnP8Iv1ddZxFzh8DDRTYvpGHSbUXTTZWxf57TYHNcm
	 3TImiHhehMHDHM4KjBMBrkovDIwY+Lhx/GVdaRpIqlPZot81Jlv+4PgDApasXVjWE+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797709835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
	b=vVuwC7b5UomCZILN9ai6a9bK+rBDOwO9NsyNF3GNzs9ZgiIjVKAHapq/ctf/tTxvXq6j
	 f1AI2wZGLmBiJ8BrI4QNwqOEUbO23PEll6c5pN8jrwlFz0j7uSjLPenZb6jjkVRoiMOcP
	 hgturEtZsPjU/UxV9wZjhkUdbVsWJSqXpx3JBqWf+n1GTK6XrfyGbuA8Ikj8et7QXS1Fq
	 mg0alcW9GKpv4qzc4Vcwys7r4nN+20nTKoXSYLJL+UcSrMNSXNJxCXA4eVyxiAhkKFF4O
	 2KPU8g+rI/qDlNJ4OFC3Sus+rI1PBgzCq4JYGJBz8uhloXVI+Jh/QYhxvHitk/VK/Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eYO0vxKD;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752CC606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 19:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752CC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eYO0vxKD
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aad6102a7so71354eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797709833; x=1798314633; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
        b=eYO0vxKDCAITci52l/vMa7ImvnzPua7OfJSoVERrgw+blMgpvm/ky53mWUzPV3cXXm
         ZbnRsXE9id9IF9cOwE/9s05DOknnQuovqzK2X5osYwKG+a9g4uUBv8L+rLi8t1UkbMGS
         qli/MnPv6ghI1OZKe0isIB7zKizCznqGzQ3yo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797709833; x=1798314633;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVbKkP2pcna1W3HgqCSc6BF7r5nDeGwrJWB/2a9ofL0=;
        b=Z/NwJC2uR009bCNX4zQvoJwRd0c5dn6GeahGFywshJSUPkaZ+/T9J1e4ckkfoWSNYI
         NdgUbGvbXkf4chrcEHXtUKDsTVe2tBKZPFo26EuxEoKApXGbtx5Nz5o/C+mtUBv9Jn39
         GQFxVCmUAbtuHQWWX3SFQC3sTaHJgUCYkAJhvvjchBsmLGaNAJ1aizi8D+86N26TenN7
         UrUFjs4Pt1SphYx+SP5DV42piI+6q4HWG3zEgm8WulWtZuFag1ssGVrwYSyEMfkyIvQK
         CAmgQWB90SeNR5CfOIk51CCSX/RiGs45Xy7unJ+VwF94UaXVIdZnA4IhDWrl2JFCgKoP
         Ysyg==
X-Forwarded-Encrypted: i=1; AL+hErEiz5Wa9VqjDgheNaE0EfdN4a2SSMRZ7olJI+JvVDvxJ1dcg4uk7JuSWF/glrx440mlvJCJpw5VCly0HIfA@vger.kernel.org
X-Gm-Message-State: AB4q+uHAliioUOf7xCidkuMkOibboAqpEp3UK99wzQBRyYuMlxLSMEXE
	f236AO1HAfl7RgsesmJyc/qWKuwpkySxyRWayert632ggI4ZiHXaL6vJHY6b/DO6ig==
X-Gm-Gg: AZFdTZdqdG1FT6rpD3aLSaqJhE4wdV9PTKvotlr0ETr9HlBa1XWlmU1sG3mquvTgmg+
	IyCHAVY07ph41wEWKXzg32Zunw4YJhhDfeVLVydLrrQifeR7J8FWYMRAhGLdPcporJ2CBgbRDEb
	CAfmDKqhKsrmdHvixeKH0rWUJClNjxKURzVR4DPbEhwq+yXrL6aFw+yOUDHlvhXBNxLR9W0Dnce
	gM/otpaQomiMBKPuIk5AyTJdTJTtJDUT4f6AIhjL7Zrl716C/b2RQNs2LxXi7fAdpzC4Ez7ZFSn
	Ot25FxRIlvDcVdhtJT8BEsAyZIcKAZg3TPqfjOY5Jy4WLYKU69HUcKF/6B1elkRYDZJEcNK6Af6
	S3aC1zcdIUeQgnVmGsbprVLw7kEsm6MSTG4vqKH9ulCHrAOs4DWvaTT2RlS/jxOQvP9hKyDnJFw
	WADDUH2LYXHR5h4x2xJxqUlzFRT9NWayJdBVxaHf3o6UKzOgD0X9u3PIpxBwwkUMWIA1V49h+BP
	xkHR3gJdvA2wwlU1aMPecyWw9sqgD4tYCkeMzvsT21LRAzzna6zBTuxKtgyxK6ZzVueLNOaUdAL
	9QbKP1Q7gMktf2sEct3BwSVcHCJYVrCF1AmV6FcD/iRUE4CLZSNza5+UQbn3cQaBg3FeL4npU4c
	0dCRYZ23Au3ZzqA==
X-Received: by 2002:a05:7301:1630:b0:38a:a7b2:5ee5 with SMTP id 5a478bee46e88-38aa7b2627bmr968060eec.6.1797709833321;
        Sat, 19 Dec 2026 11:50:33 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:16ba:6dd6:508d:3e02])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a9a3375b8sm8619671eec.11.2026.12.19.11.50.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 11:50:32 -0800 (PST)
Date: Sat, 19 Dec 2026 11:50:30 -0800
From: Brian Norris <briannorris@chromium.org>
To: Quan Sun <m202672221@hust.edu.cn>
Cc: srini@kernel.org, lgirdwood@gmail.com, broonie@kernel.org,
	perex@perex.cz, tiwai@suse.com, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
	rafael@kernel.org, ulfh@kernel.org, dianders@chromium.org,
	stable@vger.kernel.org, Lei Guo <M202572300@hust.edu.cn>
Subject: Re: [PATCH v2] ASoC: codecs: wsa884x: Avoid dev_get_regmap() in
 runtime PM callbacks
Message-ID: <aybgBs8rC_Ipd5I4@google.com>
References: <20261219045602.2833991-1-m202672221@hust.edu.cn>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261219045602.2833991-1-m202672221@hust.edu.cn>

On Sat, Dec 19, 2026 at 12:56:02PM +0800, Quan Sun wrote:
> From: Brian Norris <briannorris@chromium.org>
> 
> Unbinding an idle WSA884x can cause a NULL pointer dereference in
> regcache_cache_only(). The devm action registered by
> devm_pm_runtime_enable() can trigger runtime suspend when it turns
> off autosuspend. By then devres_release_all() has detached the devres
> entries, so dev_get_regmap() returns NULL even though the regmap is
> still alive.
> 
> A pending autosuspend can also run after the entries are detached
> but before the action disables runtime PM.
> 
> Use the regmap saved in the driver data in both runtime PM callbacks.
> Probe creates the managed regmap before enabling runtime PM, so devres
> disables runtime PM before freeing the regmap. The driver core clears
> the driver data only after devres_release_all() returns.
> 
> Fixes: 54c121eaeed8 ("ASoC: codecs: wsa884x: disable runtime PM on unbind")
> Cc: stable@vger.kernel.org
> Reported-by: Lei Guo <M202572300@hust.edu.cn>
> Link: https://lore.kernel.org/r/ayQuizILj9b0Az7j@google.com
> Signed-off-by: Brian Norris <briannorris@chromium.org>
> Signed-off-by: Quan Sun <m202672221@hust.edu.cn>

Seems good to me.

> ---
> Changes in v2:
> - Fix the WSA884x driver using Brian Norris's patch. Reordering the
>   PM core calls in v1 left a window for a pending autosuspend.
> - Update the Fixes tag to identify the managed PM conversion.
> 
> v1: https://lore.kernel.org/r/20261217144228.3203975-1-m202672221@hust.edu.cn
> 
>  sound/soc/codecs/wsa884x.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)

Perhaps I wasn't clear, but there are many other drivers with this same
problematic pattern. I think it would make sense to patch them all while
we notice the problem.

My searches show:

sound/soc/codecs/rt9123.c
sound/soc/codecs/rtq9124.c
sound/soc/codecs/rtq9128.c
sound/soc/codecs/wsa881x.c
sound/soc/codecs/wsa883x.c
sound/soc/codecs/wsa884x.c (current patch)

I also think many other dev_get_regmap() users outside of probe() may
have similar problems in non-runtime-PM contexts, as the use of devm_*
may hide the fact that such code runs in the wrong (post-.remove())
context. But I'm not planning on auditing all of those for you.

Brian
