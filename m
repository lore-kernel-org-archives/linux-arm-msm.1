Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630677;
	b=LxkcSGqycMLuMEKqTkSAzTrKIBQQ8rg3mfvtq7LrJnm2RF9CcIFd9hSDD5BhTlMVoVVR
	 /RNHEO5XGmQvBp7d0Td5HP2Y2AGa7MkevsLJd/lMLLiLKd4ADQlmLmUIqzdNxAVQokoim
	 1sn4gHUWitgxIH2LoqPfGWDklDTn4bdLS2i8rPxsw5Jl/KVSGF4zQ5fEwlD9ApAP5vT0G
	 SzGTZHIiApPtr2f0jJqA8LBPkQfsdNpOkOOdK6pDL3hTFqS5VfI/abk31sGqL+bD5mWEH
	 U3fRjJnAlNpQi0utpl2wOo26FNtAaJI2o7fn/UwB7JJqQs+bnJihkfNRpiyvrWxSFnQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
	b=QPqttgJCvwVwRFY6UtzBvztl/0wxSQslGnNPwbQ+Q9JizyNUdGaRv0iLvnRs+7U2S/OL
	 ip9B1xRn+qh862XL87fSu7x1KCpqxe7Fp244Ja2Gft6OV7vogg6kWEsIS63/+Whtvk6gW
	 /0jODd37sGPRhwnRn3QvGay/kbTCRfxIdGXoAjA1Y5SJVyBNWImLlGeJZFEgHdWX9+m0g
	 UUacPnbj3xf/OaAgDPfnZhKGWb66bPrcXSBhuEOCIBicAZCi4qDNNmsGKtIzDcnT40450
	 HV5NtVHc/ihVJCA4ZsfWSKrVnw9V3oykFmpuf36N1buppevJlILzqFK5ZXKosBVxNAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1D9606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 21:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1D9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c567956a12fso436172466b.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630675; cv=none;
        d=google.com; s=arc-20260327;
        b=CLL2DDWl2Kub8r9cwRcgJYt21xNb/ryAhcgoyR6fM2gcxDi8+qPUxcnZnryQkbkGU9
         dbTWD3sdvgrqxZWO72kHZ647JD0IxfdbNZcw9f2aqMt2phTFQ7a3ppf6vYiYoI4SNZ6u
         2y+XYhrU9ANC353pi2/5p4nMp8zdQ8PxnNzcq4JTC4f5TXVZBdc7z+fPSFnlZGsimY6Q
         Kqzdcbwjn+I0xYK39fTsGFX7DpA0RJlsZgxL6yTI+EzrI4VjviG4T7WLQSMRuMXlsrwU
         45EqCXq11ik8lVauoMsRD9+XA6pNg65vL7oss20yPoxUeZpzTGVnMDDJCW9r3mikIC7H
         GNNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        fh=/+LUUjBxQqcvCorIVxAwrMl8bKm0dA3iqhcG6+8raTM=;
        b=SD40rT8qaleTDmLILkchdZx2QPeqcxkoKufXM3lXuMupIuq6LBa04yJOmyhMs1cYXu
         we4ROy74lBZgdmX3ALLImgcTAoX+2crDhnYX33volNPZaefkFT9BWhohaTDRElV5kIME
         LIs6T6vVHz/NtyKDHxDdUyaigsAc+gOyZ3wRKKxHZXgJQ24FXoh6NtgErtHI1adU0mll
         YvtpE9wkA8gLBr498J2vF00LrcMQ/ehhwxP3CasJkyKMQ8vkVFqwkQ+exWAa+JEpOYu3
         +ZqsBkQmCiOJaU/JUO0x3oobUkSF9X2FRv8RCxHwkksLh7mmiWYSa08EtGglA8d4+sGV
         cx+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630675; x=1798235475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=nnrHzi4nHXYAAfym903CrtHUQIzofmEJpkMCCIPxGre7kzE5oEXP0c4xKot1ivmci+
         Ogu2rF9SLf8J2tyCU4o2DtKI2cYmeftYMcLdLEt3crlwYFR4lUtHFIXI3XEy+7Fw8S/x
         ON3N/Waa8el8dfl1Y6Nz1BJJdM0z3slmabSk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630675; x=1798235475;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=dpIvGc+mbvg7r9B5NPNZupEi0KP3IBYCrIeKiVCe4Bt8Jo9TRTfEGnNPQJG0SgFDJF
         NtC07v+93mkxPjPfoqRwpGSBUIDXSiVacVENCF+Q1DBAFG+5a09+4g7qAx9Sr1vDdTrb
         OYOdSQVt6mlJlQ2gUnaljsh0AcjQ6B3tj3CMbL3mM4L6u1OG2Si7puNM6DM0TGHlHL0g
         fvKopaKMLf6ERWo7MOKBpGqEbD0RK9LgQ3J27gm7FcsbEEtmbCaK65iQhDsUR90PRQh3
         mu+0oI/wWzdAg+cZxavJdiSsGNTdEBwVMHuVAa3LpnltJsNEdrTyEqLXhb3KUZcJcwtk
         YUTg==
X-Forwarded-Encrypted: i=1; AL+hErHOL+ThxdTRtdyFgkM2m9xa5EenSjw3d9oPXquX1lOvDXShvCt1hrHQB8jZkttz+5CBgU8h/7HvoJNiVu4A@vger.kernel.org
X-Gm-Message-State: AB4q+uHvSZgYwFL261tz6VsgvVczSnq8UKBuTpy/zviHg4blSUCYWUa3
	ah+XHUislVGttzN31vD5XtCV5GNxuW2ZU120J+CH5MFE14++pPKRh7iqya8YOjZyOygcwQSXiJA
	AU4nH2VKNhvHydgeegFUEnievOiKOqMmLXMen/Dxu
X-Gm-Gg: AZFdTZciJkltytPC5jldbhQ/CYQQOQ6Zym+E+0Zm4x1gSwxKMl/nHV17KZAC+HB/Mxt
	bHbi9TCUvbw8vZHh4zAPn/naEbOh4CRVuwvz/4cx5Bd6Qi2l0J35JbUFT/ugV08W2mMn6AlV1xL
	AgueF1+L/E5C26YljHl2MBk2QQ01BKTrWAD6k1/Q1TXC/ylD0ciNcsuxk6K8Ka0KiUrLWq0U+EM
	l3eHOHHu96nypLQ3Wj0qvKrGz45pMBaV+Bj5lGiMOc+xXE1ROra+0e41OMArTHNx03isMFvwBB8
	ApE9nlk32iss5kL0sbzEntdAeqCb1g4dMW/oglWrU/aXAl+BMElMy5VZLRgjXwV+KagD7qvKhQw
	WfhKm7g5n8z/KApRWXJIwaOrFGjgYH038jv8siYHxFZovIv1Bf1QUwlKfzFPWeNBW3U5dEejaLd
	XwC2R1Jg99ZHxajTV2Q3pXGN+XgkWPKtId/WrdNg==
X-Received: by 2002:a17:906:c106:b0:c55:a19e:e2b9 with SMTP id
 a640c23a62f3a-c56a35bce69mr456937066b.24.1797630675454; Fri, 18 Dec 2026
 13:51:15 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 21:51:13 +0000
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:38:25 -0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 21:51:13 +0000
X-Gm-Features: Aa3M54pYs2Wo9Lb8fBpi97R8VyOcL_yGBc5ydsXWpqojevc9Sc1ZEVamfxGo-Ps
Message-ID: <CAFLszTgqXhQwCWbj9pqtPJG6nm+fa8CVPH2-p-6UhBMS_cn1TQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 4/5] arm64: dts: google: lga: Add lga.fitconfig FIT
 configuration file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Douglas,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: google: lga: Add lga.fitconfig FIT configuration file
>
> Add a FIT configuration file (`lga.fitconfig`) listing the Google Tensor
> G5 (LGA) Pixel 10 family boards (`lga-blazer.dtb`, `lga-frankel.dtb`,
> and `lga-mustang.dtb`) along with board and SoC ID/revision metadata in
> each configuration's `match-1` subnode [1], allowing the LGA FIT image
> to be built with:
>
>   make \
>     FIT_CONFIG=google/lga.fitconfig \
>     FIT_COMPRESSION=none \
>     FIT_FACTOR_DTBS=1 \
>     FDTFACTOR_ARGS="--strip-local-fixups --single-base-dtb" \
>     image.fit
>
> NOTE: At the moment, Pixel 10 doesn't directly boot from a FIT
> image. However, packaging scripts will be able to take an image as
> built above and convert it into a format that the bootloader can
> handle.
>
> [...]
>
>  arch/arm64/boot/dts/google/lga.fitconfig | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

>     make \
>       FIT_CONFIG=google/lga.fitconfig \
>       FIT_COMPRESSION=none \

Patch 3 says that fdtfactor handles compressed FDT nodes, so why is
FIT_COMPRESSION=none needed here? If the Pixel packaging scripts can't
cope with compressed images (the kernel or the overlays), please can
you say so in the commit message?

> diff --git a/arch/arm64/boot/dts/google/lga.fitconfig b/arch/arm64/boot/dts/google/lga.fitconfig
> @@ -0,0 +1,22 @@
> +[lga-blazer.dtb]
> +match-1/compatible = google,board-id
> +match-1/board-id = 0x070406
> +match-1/board-rev = 0x010000
> +match-1/soc-id = 0x0005
> +match-1/soc-rev = 0x010000

The match-node text in [1] leaves each scheme for the vendor that owns
the prefix to define and document. That covers the properties and
their encoding, how the bootloader compares them (exact match, mask,
minimum revision) and how the scheme combines with the configuration's
compatible string. As far as I can tell, 'google,board-id' is not
documented anywhere in this series, so the numbers are magic. It isn't
clear how 0x070406 breaks down, or whether board-rev = 0x010000
matches only that revision or that revision and later. That matters
when someone adds a new board or a second revision of one. Please can
you document the scheme, even if only as a comment block at the top of
this file? A short document elsewhere, linked from here, would also
work and would let other packaging tools rely on it.

Regards,
Simon
