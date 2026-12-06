Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796599210;
	b=wTpkFZgOZ+l7cYEUBdQ0QWxrRVDTgJ9dn5+nbjpw1mSoux6dxea3COvsxRbl60+H2zKz
	 BREb0fNBDkfVi6J79D6pyJPDsgwvxEU9HCO/JPiRbtBSzX7zrG0OYCMbw5r/PoTiOkEC/
	 TuPQ/znXxU7S/YlzxPLs7/yzuVqDKNpyN/JKQx7vZAj/b7r+utcUBneE+Pc+ISesNgKHz
	 cRKVxGSAoL6SqFc1xfK6tGkAQj/tf5TBprSfkkiR1dpxBVOvBdOg5hw1VsF6qnl4Qcjzn
	 g6qUePTbnKZOmvV5YbdgtSFd5wP/SAntxsdQQ4B+Jh9dOj+khYm5oYqiipWSQneSCWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jg6ZB3NuUcSafQ3/T79HOWQWYrh5DG65jqV8/mFvD6Q=;
	b=lCsdkjp4P0vovJva18lkRfzxDU3JJa3gKecrprQPl3YrwA03JU3lrASONLQJ/44VLifB
	 mcwI7GZ3mcDp71b8Qx+ts+kUkKGDAyJRKxbJfCb/cVy9yd+KtTJjizgV2bjb8xeRFV6O6
	 rpMRKbXvAzzVpj1F9tfkPR+zTTGzuoJYR2EH+jDH8xFKHkO72LbEirMSeqA4f9Y9TLN5A
	 SjYqoLRepAIX6BKR2rM0tgSl8NieWg3KH7BIFJ9Xv0w9ExEJi6aw/MJ4wWOTc0tyc/INF
	 n231cXS6MmL0yI2sgujcgYLB4Q4D3gnC0/sDge6XcNNlz2S+biMGCYgPrS2Ta22ewOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsNfzREL;
	arc=fail smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7CD606A322
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 23:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7CD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UsNfzREL
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-945e6d9ceeaso276037385a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 15:20:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796599209; cv=none;
        d=google.com; s=arc-20260327;
        b=UKivt5/G6XLf+1I0PzmdDSL5Q5Zx0Qh6JUmynYiYQz4d8oIvQzLDkf5fl7IHTI/HAV
         fGLfNgLsoAHiuyPTpt7ZWrt0MH08nJxtDpUdYs80kXeqaWHJRhz+X4POIzItw61UiZtg
         BL0BH35hmY2Zr/NUbS8oVl5sQJWx1gViC63dzm06IbmMytId5VsaESSXUx4yO6AeP5Rf
         xNB0wt+J3+DCezuYQIonHqTJ7R4xphnuG3sDzjT9bvnlQN4EXo53FFo13E29tzF5UviE
         Ipz3tcI7DA5X1HUTlPe4UiNo7JyY/I78HGFlI4oRsAXwcuGRY+qRNLAIf8Lz1WNlS61/
         lY/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jg6ZB3NuUcSafQ3/T79HOWQWYrh5DG65jqV8/mFvD6Q=;
        fh=rBAMM8n1mV1GXld3khdfbk8dnPEnMWkgHAonMolOFPE=;
        b=Gw0Ykz/C5GSJZLbET+JsLGSwxZgnT6nQr1aGsezUJ77b0XK5w0zstrGn9+kzRJ5ywW
         +zWLChUgZeeeiakW0VwyA3lZjTDAFG1Et1/GABA8ObeGxheZZvJjZsLuBX+j5Bt343RU
         czZBi21buVFWL6qm60KSrtFjVU3xJjjeOcUWWj84/fn7ZwRdMubc5jm84CZkCUv1g+BY
         u++jQ+86Rcza+qnwjHr34CzpJzgXuF285bkOpDbdvE1LZXcl0GUW0KNz72WPYN7/D0EG
         1aMLik08SP8Tq+PvksA83Uii1Uh1+OLSKMY0GYJq5jDibYZnh1FXPWnjhyxlPigj8z11
         5Pog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796599209; x=1797204009; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jg6ZB3NuUcSafQ3/T79HOWQWYrh5DG65jqV8/mFvD6Q=;
        b=UsNfzRELnM9c3ZTLOJZojQNORYs59z5i6r65fBrFMTOb/ZOrP1uQEeHacAlxYhHuaV
         x0KGRlZHkq/ZW5WY+fqDOUXmlX1EUfJYlE0Lizxux8opneWgB2iqq9JY+8eLdl/WxwpK
         yfxyVh/tGcYZGCC9BdMkdDRQmiZrk8AYycTq7yUc2J9kcwgj8u0daEwVx5bNTshMOio0
         ykNqu1M1+1JmkWGCWnwb+V92EXrqYfPIha2LPbXWTfOgEOmUsECo5ED/zDKgcvNgxAP+
         IuKl9DzJs0xh+AX4pZsAoh6g5W5m3vP35W0avVCymLF9+qeEHNL/YhytwrJNPQbX28eA
         4c1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796599209; x=1797204009;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jg6ZB3NuUcSafQ3/T79HOWQWYrh5DG65jqV8/mFvD6Q=;
        b=fxAmWgAVI2CphSGAhf9ykZYfxolG+ifj6kCz9dnbhC1aC6Np6G27Gt6UYi5dboubCT
         iRS5l8K19kWt1HXrlslXwGVL7+RYnR+iJsF+tL1KrTxXMZmfVgqNhqRU/3VRXiozMs+g
         TANnFPLF5gnJPIJuMNqov1Uxv51NEoxjxWWJWnuafvr1nbeZtszQ2pbBEnGoJsZ4068v
         o1NWgmKBOA7kL2hAymMFgLxGulMsFn371d2orh9hlOFgX0rVjaOk+tdDMHuXq6AdrhEB
         JJ6Ok2/5LtNXQjFt0Oja1lgFShpyriv6wpkY0JK4570hr/aqBsyFN2mDzyqpHGYrc2Y4
         I8cQ==
X-Forwarded-Encrypted: i=1; AL+hErGv/G7di3QH5jm/W8T3zsdvvQjs0+MvbLGRLVe7TZ8mKD9nzrLy4cGpBsuYxk9w8blZvbL+NIxZsuRzRILl@vger.kernel.org
X-Gm-Message-State: APuU4Z/qGfbLSrJpwwhFclO6qhNgqT1Vu2UJuuyOfZlyJF1Twlhbd3sg
	34geHQBzJnx/9nGAoPrht2AZy5M1BHYjX6U27qWKbh+plmuWbCMghrkwvKnea/RKRck7A0khvjj
	vQjJzQRS5vPZVITqC+vHNu9LI8sjBT4g=
X-Gm-Gg: AZFdTZd79qqD6/IZm4UazUX0qsTXNvrtXJm3skzp+0nh3mP8YO6gOVEqYYw17t0cXdV
	4uOdci+XWviOj5q7KJ8Ux1YBCDCn/A6BNAiXvsJkZCLTR3L2ZRaC3c+Xc5AAHldTQKKlsse6dNx
	BBOAwN62s7Xf7vuYWvgfbetvKD5oB2Qutfewvfq+YfV7Cz+I/6VqWHRduIWDI3iv3tL7D90wMJW
	DwNLrrIbYVUSMDuXXlPHWJ/i87vnlPVJllgejbvzs20VHuOkgnVZoEfsegdcKkluWUViRfYbZvV
	+xz3yBV/ENC3KRzTeQr5N9aUAGfANd06BfadybPMdGLhTI/5BlsPS1wkucbQe1thavrnHh5C9E5
	k9X3pR7WWBngSZxze3+1WGRkqMj+fX9tFEVkLiixkRZQdx/h5vMaJMyhJqEbtNGOwFUlwpjcl
X-Received: by 2002:a05:620a:aa18:b0:94a:9db0:8ed7 with SMTP id
 af79cd13be357-94a9db090a8mr293953585a.16.1796599208856; Sun, 06 Dec 2026
 15:20:08 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com>
 <86cbca62-4465-45a8-b99b-f443abca45dc@oss.qualcomm.com>
In-Reply-To: <86cbca62-4465-45a8-b99b-f443abca45dc@oss.qualcomm.com>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 7 Dec 2026 00:19:58 +0100
X-Gm-Features: Aa3M54o10BTMqw9HjCMyHrc5o7giGj2p0AcXA2zVK8ACaKaTnrA32TLXx5rbyxU
Message-ID: <CALemegH7F+xcOgpjH5Ups++36JFBY_VU_YH4f44o4SXpVaECoA@mail.gmail.com>
Subject: Re: [PATCH] ASoC: qcom: audioreach: Fix payload_size in audioreach_shmem_set_media_format()
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 6, 2026 at 10:28 PM Srinivas Kandagatla
<srinivas.kandagatla@oss.qualcomm.com> wrote:
> On 12/6/26 6:52 PM, Lorenzo Golluscio via B4 Relay wrote:
> > Fixes: 25ab80db6b13 ("ASoC: qdsp6: audioreach: add module configuration command helpers")
>
> can you please help me understand the failure usecase here, how exactly
> this is triggering any failures.

I caught this while auditing and verifying the 8-channel TDM PCM media
format packet serialization on Qualcomm SM8750 (OnePlus Pad 3) against
AudioReach's media_fmt_api_basic.h, rather than a stereo runtime crash.
Because APM_SHMEM_FMT_CFG_PSIZE(ch) = ALIGN(28 + ch, 8), the current
expression writes 36 bytes for 2ch (exceeding param_size = 32) and 44
bytes for 8ch (exceeding param_size = 40).

> > -             header->payload_size = payload_size - sizeof(*header);
>
> How about
> header->payload_size = payload_size - APM_MODULE_PARAM_DATA_SIZE -
> sizeof(*header);

That still includes the trailing 8-byte alignment padding from
APM_SHMEM_FMT_CFG_PSIZE(num_channels): for 2ch it yields
48 - 16 - 12 = 20 instead of 18 (sizeof(payload_media_fmt_pcm) + 2),
and for 8ch it yields 56 - 16 - 12 = 28 instead of 24. Using
struct_size(cfg, channel_mapping, num_channels) matches the exact
media_fmt_pcm_t length and stays consistent with
audioreach_pcm_set_media_format(), which derives header->payload_size
from the struct size rather than the 8-byte aligned container size.

Thanks,
Lorenzo
