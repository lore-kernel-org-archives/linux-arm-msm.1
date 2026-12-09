Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843196;
	b=zf1qt0YawT5riWdZEgl1S68XP7eLS/GLOJNQyAWgbOuyztftmM5Y7mjElvkNj9DhtLmQ
	 wHpGlLB/mZqFUFLIa/L0h3o/LDhC63CdQBV2ufi1G2y9+5jNA+zrlCz94JpI/fuPdaW3S
	 Yu5nnP30NDSULKmNI7Cp8H287chQ07mSpShPd0OU+xfn7w2ylwgeDbMwSqQ+bFNKDdP9M
	 hJuzGcgAzLpI++EuvN2gSj6np8flVlkxz+Oz90ipvAzbWmDx80jT3ydfQa2s8VZ65vHA1
	 zw9Wvg+DSzT+LTXme9ggbRieB1O+7zvxJTEs4AsUID/LUB8VMjI006VD8+Qyw9hVWXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843196;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qKg4/gzm6r3m8uYcOJiiFP8q175ITFN2v9BSOJi861I=;
	b=T4y5JGOh/9xV74isc1Ruse3gtz+En4sdhfffQmDUsdPNC+bc8HKWa75lWaXvVnfbKEqz
	 ZG1uEGBNC+Bh+ghrJRMwqT7LM/VsnzgcXaBLy2EVOy7MWGICwQh3EN+SH9o86fVMldq42
	 e0je+3NGBmz0SrPebZvtYqiroZJUCG2PANFUjxUZVyb10AV8sQKNlPqTjeuZoXEdPSwM+
	 oPU9pof3V3vaMdizGa7k1HoYkfkQJH/LlIQjf4RrymXKPaAU3yZQS2IZw8D/A3DK467Uv
	 Qi6ZmsD5xo2ne/c7vrDUfBM4W+vTA6mUAzgNKoSiSdNk13jz8CZ5TC89qQzZ5WYDQNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=l5waDpmz;
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1D4606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 19:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F1D4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=l5waDpmz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796843186; x=1797102386;
	bh=qKg4/gzm6r3m8uYcOJiiFP8q175ITFN2v9BSOJi861I=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=l5waDpmz9CiD9V8Ke+SUsBAPQGiJ01v62Jg3hfTEfakiOU99EFAZB5Ml0JM/c9faV
	 nkn35HOwm3cMmYERN8xdJRn5Z56wtwBYGUDCfM9mCxm0GnURRWgTqwyBHdqWnR+xAK
	 i8Z0gLwBGn0Q++sWp4FpOK+Zk3BgJjx9XRLteUsSJC1cOFpfF7d6I3HQFlpFOm/1Nv
	 ofr5A3Ssiv/2ey4TJs2MtHT9C9s8b3Eianeb9gWtGbKP1zblNHK4BgTofa3Yr/VwuL
	 KL+SEKvVrghBQERyY7O09mhtGqkn5GTYXPuJKauQrE36wFn6FSq0qDwtCEYjhG7lK3
	 sv8OFxvDMd6jQ==
Date: Wed, 09 Dec 2026 19:06:21 +0000
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
From: Djebli Zakaria <devopenm@proton.me>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: smsm: propagate -EPROBE_DEFER from smsm_parse_mbox()
Message-ID: <_haG1p-aJnFt60rAsIITTtMkvqIrwFrU1kQx7C56JjttUiBSiYP_Aw-8KF-vCJzIeAvwO1WxPzl359dB6xXCU4tMe5_fNxkyFPmcc1aOQcA=@proton.me>
In-Reply-To: <b6150061-3333-4e65-832a-053cce744576@oss.qualcomm.com>
References: <20261208-b4-smsm-probe-defer-v1-1-617956f59a78@proton.me> <b6150061-3333-4e65-832a-053cce744576@oss.qualcomm.com>
Feedback-ID: 195534043:user:proton
X-Pm-Message-ID: ac5d3eb32ded77341005784852d2021d0d3f18c0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

> https://lore.kernel.org/linux-arm-msm/20261203-smsm-null-mbox-v2-0-b4b6e2=
24b127@atlr-engineering.com/


Thanks for the pointer. Alexandre's v2 series only updates smsm_parse_mbox(=
) to use mbox_request_channel_optional() (returning -ENOENT for NULL entrie=
s while still returning PTR_ERR() for real errors). It does not touch qcom_=
smsm_probe() ?

When mboxes is sparse (e.g. <0>, <&apcs1 13>, ...), fw_devlink still skips =
creating the supplier link, so smsm_parse_mbox() can return -EPROBE_DEFER f=
or the non-empty entries even with mbox_request_channel_optional(). qcom_sm=
sm_probe() then falls through to smsm_parse_ipc(), which returns 0 when no =
qcom,ipc-%d property is present and silently drops the deferral.

The two changes touch different functions and apply cleanly together; I am =
happy to rebase on top of Alexandre's v2 once it lands if you prefer.

