Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907138;
	b=STAp6BScwMeHDrtlXxcMbv7w8zimqSwURl8tRnrL5J6J5uk4MbsR+UW1nikXHY78XZSh
	 3BvRdsaDPp1wIfdYCegh/ihkQkGA0jDy4/CWoCott10uaiSFmE5yEpe2e/ZD9VtuNymu/
	 t05CT/U+/nLTWdXXZ7VBymzh0q8IpcjgJRffQfytVnjml0Z0VK79dm3sqWos9PcNCUcih
	 iH9XZ8Jc1hVV7XMvpkxM3vryLTsPAh5HBKROLOdefZaikEWAZv7XefdC8c5UOvBDAbLlH
	 nnY0+ho6wtJK3FOBtoUbkGlVgb5IJM8zViG0kIhE0V1Zqks4Vm//5/HZlUQMKKt5IrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
	b=qrFZuTAx2tn6V51QdoL5IDTbvDqM3rWabkDhlP+BwMCx4IFirO7E/Y9Tt2Uf3NGi7nfZ
	 zBA1PpF/vkfvT2UIUf9HW4U7fKPST45/6oeaYY8xUlflGV9mV36Yo7DHrIOVaOcVcGdFr
	 WMkv41UM+D0YMfgNlvLYiG1E+jn12ONxxQkqt/0m8RDt81hL/Q9Vo8qcw+urxv0MimSCo
	 gaXSgB4Gdrvn5brxcmTeJl6CB6mwSg1Nllbxa/giDxlDtTkjcq84f1o4x3cWeIVL7EE+7
	 Emrciaw96Wvc0D/VQS7uS65y+d2SFZ/AoAzPbexSeZDqbNCHdw3+lM7gehn9sBtEIOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lO6q9/xo";
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F650606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 02:38:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F650606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lO6q9/xo
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5608ce4f308so3938471cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 18:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907137; x=1798511937; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
        b=lO6q9/xo0Vqrw/xaUDHOZ9cMtZdYkUNWY5o4GR+1QkIIcxMeRfTve1RNX/lQnlFzd9
         wHF7qfdiVPAWlwWzsr3OVG4dZbcGp8qo46PcRSFCK0CAP2MjFy0R5UUGkF8IJXjS7CVe
         M83Z53UydJ2mkhpz2s6clQbj0sBeF3h81TdjebZySqzehygbQt7kyppKcX8xF5gyD+bR
         gIeHgKKyzHUE189ypXTaQhRQCnL7HBbbexH/QybEhd1SgkJ5wMskjVuSfmKHZzT4vBpf
         OZlThctgUfJWtDI9nyqeOhzri2r2qfZQiJQF8GD9KdgWLexokIiHphzg8va0TiOJB0I8
         bzfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907137; x=1798511937;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tY6DiFw+rotEEEqp+zSfG/p39W98TexoQ/3w63QHSsw=;
        b=g0KniJBVzWuBzxYkb+vml6Qna4lK01NdMGBvnjnsEhmveZVmp6hGvr0w9Vgq2H9zV6
         hJjLDzzbtcKVTNMfxcPfoMSP+e8dlRvQWI5ZcvMZbg9xcvI43X45jYOgR43nojT2Olm1
         PBj6gj6t872tg+CPZHi+06x0160Fyb0IzN02E+cXz9BieHhFc/DW8vUtdvJKPJ/rNNT2
         8JcmeSPOg8BOzr7IVn4sM+Gdx71n6d+5oZSFjMBj3H8QO6PA7mQ74gvZ6Mt6tmfD19Il
         VQ1Hmr8z2gxoriQxu1r/xeN66rtvqtMB+hNQUYC1exZ+2S2b+zggAeNUXjxREzFh3xOf
         K9Zg==
X-Forwarded-Encrypted: i=1; AL+hErFKkDRmZGTyrD+6Ot7cl413J5no2TYIYJHs6UbSAacctLyWtU/B4ENqJOSfiVCVbLzUJt4mxUoW64gPV/OX@vger.kernel.org
X-Gm-Message-State: AB4q+uGqu1dExwKbvn6YMsp5X8ij/RNrNRq7lB0moMz8VzCNip1QERZK
	xuctCs0FLJ5hs0oaNQveV+prGY43NDPqQdbTmrUPko5jespTVcCxpe9T
X-Gm-Gg: AZFdTZeKb4SE3rdkfwwjpCzolgLMYe3KmXk81A36NWxMa3vHyI4vgCL1FlQu5OKISl9
	KQZNjW84jb6E+MDwXUljvwL6wGe0zQa01cG7mBJ90mddDk2AjIwiK4hAf4CpGeb9RT7XRQGoT1U
	wW4Wl5vF/Rm4dvrk53Q75FUH7OKP3vS53R9NeXuIYk2aRw8FMbja3MIkUZsS263HxCg8A50A1vF
	HGWjYi6foZgqytzHc06jj/0JOnPAY8ixTQL9sw+Ql3Z3t6K1JY3Eef94Det2gJO0wvnkqMyZX9m
	ijo8QKicyzD0DtnaNqC6QFjkxj4qqmuFd7F3X1m7Vg5pYcTglx15/Bi5NFWrKo0LcdBG3jH22Sa
	ZEJmg/7UB7oCld2t4vn/siYePr4Nomgl3idAfk9moTiMBXfAM4PnDKIPZ1l5uJlDQle66LLjKgV
	tKr+4pJQFbd9hGRZlJozKOXqzNBCBP1QHnWuD1ZOV4+9qftNPeLKLTrCSRDfFMK3Z/bDJnvCUYk
	NtK9/2DiXDg/8KCCqHojUg4EMWZVhcIwhWh6P3ST4+cRgCeY1QN7va1A8nvBTOwV6p4M2mOINNr
	v5t3o/5nMypZEWunjWzKROG4PbXTdjBK33g281XaCoGRNukCr2vL0nAq+2y+M/R6Nx70OatBoRu
	0QidM0vevWg7NOOJPHb4TftFXzRhBV7IQZiEapfjJQRqUOXeSrkgORgr19yFJpm9q5RX7JcEapA
	==
X-Received: by 2002:a05:622b:289:20b0:560:7e30:7eb8 with SMTP id d75a77b69052e-5608f4b4707mr12240141cf.77.1797907137169;
        Mon, 21 Dec 2026 18:38:57 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm57240806d6.28.2026.12.21.18.38.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 18:38:56 -0800 (PST)
Message-ID: <23b857b1-a77f-4cb4-b76e-cd736de01231@gmail.com>
Date: Mon, 21 Dec 2026 21:38:55 -0500
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 RESEND 2/3] Input: aw86224 - add driver for Awinic
 AW86224
To: Gergo Koteles <soyer@irl.hu>, Dmitry Torokhov
 <dmitry.torokhov@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Griffin Kroah-Hartman <griffin.kroah@fairphone.com>
Cc: linux-input@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht
References: <cover.1797256849.git.soyer@irl.hu>
 <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <376da0046854828608e85c15b19d003629b57a7c.1797256849.git.soyer@irl.hu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 9:17 AM, Gergo Koteles wrote:
> Add support for the I2C-connected Awinic AW86224 LRA haptic driver.

[...]
> +/*
> + * Sine wave representing the magnitude of the drive to be used.
> + * Data is encoded in two's complement.
> + *   round(84 * sin(x / 16.25))
> + */
> +static const u8 aw86224_waveform[] = {
> +	0x00, 0x05, 0x0a, 0x0f, 0x14, 0x1a, 0x1f, 0x23, 0x28, 0x2d, 0x31, 0x35,
> +	0x39, 0x3d, 0x41, 0x44, 0x47, 0x4a, 0x4c, 0x4f, 0x51, 0x52, 0x53, 0x54,
> +	0x55, 0x55, 0x55, 0x55, 0x55, 0x54, 0x52, 0x51, 0x4f, 0x4d, 0x4a, 0x47,
> +	0x44, 0x41, 0x3d, 0x3a, 0x36, 0x31, 0x2d, 0x28, 0x24, 0x1f, 0x1a, 0x15,
> +	0x10, 0x0a, 0x05, 0x00, 0xfc, 0xf6, 0xf1, 0xec, 0xe7, 0xe2, 0xdd, 0xd8,
> +	0xd4, 0xcf, 0xcb, 0xc7, 0xc3, 0xbf, 0xbc, 0xb9, 0xb6, 0xb4, 0xb1, 0xb0,
> +	0xae, 0xad, 0xac, 0xab, 0xab, 0xab, 0xab, 0xab, 0xac, 0xae, 0xaf, 0xb1,
> +	0xb3, 0xb6, 0xb8, 0xbc, 0xbf, 0xc2, 0xc6, 0xca, 0xce, 0xd3, 0xd7, 0xdc,
> +	0xe1, 0xe6, 0xeb, 0xf0, 0xf5, 0xfb
> +};
> +[...]

The best drive frequency seems device dependent, e.g. on the Moto G 
Power 2026 a 205 Hz (117-sample period) works best with the same 
aw86224.

The built in 235 Hz wave is quite weak for my device. Could this be
a devicetree property or some other configurable way?

Thanks,
Haipeng
