Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548051;
	b=qemHKoIktpbkYzBmT/PoJ4p6EwcMZIL9sVEj2upowexGaC953ez85tkPTawFGOwSZkgE
	 IlTFZSuVczkWxpgs0tTm75WtJacT0r+lqnWH/yevZleZpwg+wDbsZqRUG/o3C/ODiO3Xn
	 1jxy+nM/2VlER3xEv0/BbfvN45fRySz3XXmH7hpQ0+AZrq22uRFOBE0XKOhKdfScLo4Jj
	 lISwMo82nBs7/2sXkRYCZtjgehNCMl6xpD3ZNdhzdzvqKElfs8BSmYRORVXyphSsOYxNW
	 1KX5TQ/s14eVZ98YwtJ+RcoZ/SnGLxuODQX+bu2YVbcAk4/uQ2V/Gt2qOgmAy/cERsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
	b=sk++tEDmqH7WeTMZjvsVha6o0QVc1Nb30q1v/oo8xw27f0ygVmblBLkcX7G9prECcXgh
	 dnjj57Ex88/Vl3vL2/dS+T1RJM6UNoE9GfTBN3MjBQJBRZz60rhcMbEEfiqVfBWVTUyYM
	 MSCTR/xvnJQdveJSjfKOgJCT33OASHubvW8sRr2vTJGBW61o1DYziXpY/rgFQ+1Ug561k
	 LUX2jEmZ15xhG9x46EDXfvrw+usefWmBTn+Zk7EvjRIi/7NIM7kgUpogXhat1SwAeTZsP
	 6QdKBWiMAEsrV/tyggSh0jDHzRc4sK8h7SFEORvxLLTOxKba6dquTMEn/wThc1VvOVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i1SLX2Ij;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC3E606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC3E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=i1SLX2Ij
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c567956a12fso240186666b.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:54:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548049; cv=none;
        d=google.com; s=arc-20260327;
        b=kgva+a2vXYo+C2VWzmuIuRruu4KUup5kBX0a7ma+zsWJtF8M9QIgDx2N/PZoApbTTh
         HkX/zBUuqJHFJL/BdDKSCuZ6/toFmKb9hP9rfzOYNIg9EAzqLnIgFjynmrv92b7NMFjo
         1Ubd4XJaEcgPlaP0MncacN0wF64X6XQvw31uVU+7u+dmohByXhMcxzVwuYzFKL7W2Dmb
         HfaxCAWEswfqNxtY9FXTe/M+O3+hE6T63F1rDp8KCByeMZ7Pu4ygWx8oP120+mlxHaHC
         eA6YW9gD8hGTgo0oRA96bJFAIq4mr2inAmnyewIamfa3gqd8Ay7Z1KK+G3e7ZW8uu+Ed
         pBBg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        fh=YDB4yo/DMQFMBd3/HmGTwElHmBD/nIE/58SPNf8IU/o=;
        b=TL81LmM8ZGlMOwCyMWK+Wt2dzeTlEo+1naYLbHUX7Q8wUpkBQtFV4ar9J56K9tOfOV
         86m28jr5GrfFEPtOYnrba0wK4cdv7oP7y4ToIcw9QAbw/hPszetG2QgoJyotuHKqd8hO
         3kt0krUDyruQ1JWOwLBQXufMkPX5cYFeMvAbW6Y0hzG+Rpes6BQzPYy2qNVyqsQcOyR+
         xlxLWpgRQT3Qoshs8LsBzH8u4qfQ+jSe2zaj1X0tiYsmtEiNqGPJq6RGSt3Z67Yq04Dg
         0EolnPmdP+21QgQXdyCpzMdchjiPar9C92rdBBLJUkb1jXHkc0EK7Wj0CtQgLww89w/i
         0sWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548049; x=1798152849; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=i1SLX2IjoBecLAlVnbbodwFD/kaMdM899jXEDEuS9SVrT5as5SWo1MM4NUdVxpU6h+
         YLHvOKWx3b+ybDav7RNXS1TtGkSvuXcn29Jq5Own86srluiSeAUkc0dBhl6KBQtgqwE0
         iHUPEcPGsAxZtvtD5p8mcWcRZnHnTWz+pu6zY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548049; x=1798152849;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cPAYV2wkJExc23yPfMFMDBXTsYHAye1kQRvxnPqEkKk=;
        b=sUX2oSnD7CwGCNYTjpsz+Jru0J9OrwX/+ajzQrWWkd/XHdcOnvAaM3T02q+lGQ3Vf/
         ZiAlbIW40pdm+K+WQrG6fmVYl7dcXHTvZVNBexhWrjWrlKvvlpBMQFv56SUpzyg9WgJZ
         uoleKioj9G21EbvzfX6LoxqCW75o+5e/i6PFPY+KAmO6cDFFRFIAIueJiQkVpuppgliO
         6ut+e/abyd0BVnLswRTA9a+vlNKa0eCU2aJ1flGfYZr5WDylSJKRsORZUx9INDrdMO1U
         Vgkdr+eXk/rI8ew5U2JspnU22THD7/CbVG4NeL5ifUTpGVksmcQybooKCSUYQTdhmvdL
         dN+A==
X-Forwarded-Encrypted: i=1; AL+hErGGZ3452Bzji+rmYeETWynDWggULQR+i8cNNOYZVZV9fSTy0Gn7/YStIaJhybpsEkXLHhXoXvnfVW//ENoQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGu6p2b7OBpoGb+gAJsgkGOo4a5kj0tnWYS51vLLi1HVz/Z8vdA
	v0DUJHYb5otTbbN8eIpLgmzMWeZwPjLWtMt99/eLx+DkCfJ7c2CTnx+Hm8N+qDjKCdu1oQrKD/O
	DL3YLSrH2aGs7KKohIORLkgLrrxybJ/L8IqCGXO8Q
X-Gm-Gg: AZFdTZejBFVbYG+BmbxWifF5PXVVdARtjtcx3Gw6SqBdeKy/2jEz7Lh4dc1Dk+RWqCq
	wLPB16cJm8G1wsONKM4I5wc8SziIVgv210xgyH/fwzQ0AqLTkVlwrStcrK2+TZIphIMJlplnIFQ
	AB7J7yWG36mYo2lbpNDpr5NE/BYl6BJORxPqlRJOQ4+Jfv4TGST8+BqxsetlFAhzGvQOtKyaVAb
	2o5jB5/wrB/OYIO3GZruCsmFRC1d1LLwEKpKCdnJDzX9pvOPR2c8onA4eT7ugiL6s3XE9jxYYu1
	uIVMm0UNWLe646JqfSn3Wy9l8UluqT9YypA3XFbK8rPAHR8Hf7VWrFaW6hWLrguKI63yXL7c7U4
	NFjoszfGprbcFfR9YgORGYNTTE5qI4ilPFaOu8PQZ5POrLfPEHx5a4bdDViac4DzV2li0z0xByb
	ur/STdOC1QgRRMk1kd
X-Received: by 2002:a05:6402:2115:b0:6ba:7bee:e0b0 with SMTP id
 4fb4d7f45d1cf-6cb340f682amr2141604a12.8.1797548048956; Thu, 17 Dec 2026
 14:54:08 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:07 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:27 -0600
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:07 -0500
X-Gm-Features: Aa3M54q4cYjPw8DIFRpDr4BrbB1-B4YIGRkMjWiN3CoEy_7cHDZQj_oNwlWqN1I
Message-ID: <CAFLszTgjKC1ef3Qbg5FRLgWHn78xe7+-7qg+boSgFo3_beoTZQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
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
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: qcom: sc7180: Add sc7180-trogdor.fitconfig FIT config file
>
> Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> FIT image to be built with:
>
>   make \
>     FIT_CONFIG=qcom/sc7180-trogdor.fitconfig \
>     FIT_COMPRESSION=lz4 \
>     FIT_FACTOR_DTBS=1 \
>     image.fit
>
> Having an in-tree `.fitconfig` configuration file for Trogdor produces a
> FIT image matching what downstream ChromeOS build scripts
> programmatically generate, makes it easy to use `fdtfactor` on the
> Trogdor kernel image, serves as a template for future Chromebooks (which
> could encode board/SKU matching metadata in configuration match subnodes
> rather than combinatorial `compatible` strings), and helps community
> users building upstream kernels for `sc7180-trogdor` devices.
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  arch/arm64/boot/dts/qcom/sc7180-trogdor.fitconfig | 49 +++++++++++++++++++++++
>  1 file changed, 49 insertions(+)

Reviewed-by: Simon Glass <sjg@chromium.org>
