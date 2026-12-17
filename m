Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548044;
	b=feW6z11mLNqjeGagD2uKHM2NemMKyh4YPG06tYMKMRyBgoSEXT0a5IFvw5qSaKu5d1B8
	 HA8g6lvfnITTuk6zjDN+rZwIeEn5hn7BC+0kUNhm8thVPEN81EFyilFlPcSHQ6WnFYmAh
	 qFBxggLLIpwacpobgstH/CYsnql5yN3bs4k0Jb0QEGkjyGL6jxwkWUsyix+4N+1IYOKZ0
	 arOm9k33g9+XZmeLEcg+QNbysx2CXW1DPkSlPkR9HLShDTTeKxXa7neClYQG90S+SzrbR
	 rw7ThseiM5L5mulYO7a801DTsglNOU9kjisSNkzw2BNrAS3jtiKSAb1tEAt3ZNwETMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
	b=PM24XPQiuzwvPdJb8tm2Rz/BQERJHB7tMM7MGGeiSeClysR5SBnVZE6YzvRvTxLuGEmW
	 jfwHCXzYrh5MsS7vrH1pao7O1COMpyiLVZWiWE74BZcM3EcwmwOPYmUJjubqncjayk3wS
	 OPsYZh+RVzMgOzw37huAQkn64cThMiChQ7bboSOzP4eOnEMQ43WFVELiJvpEb0i5+ReHx
	 iX+FQYI7FihdeMpzFMQVbgE/OfIAs5NfJ+xV+Ge21vxngIfrI2ZLLZ51K/xvbgYWzjJ3b
	 IMZC7H8ql+HVF8ob/MyAbwRSg8HmWgN5Wglm9r/lrtPn2foNfvPOLNMzWKHw8qSjw9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46AE606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46AE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=MogvpL07
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso1333296a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 14:54:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548042; cv=none;
        d=google.com; s=arc-20260327;
        b=cVMyVNSikeEyMt/TrxW53vw3UFV32QZhfohgXS83ZpOynm+PBB3iIY+xlwmNSRjHVG
         icMjBgytgQz06WhsyrHSUG0a49a4C5dT4WhiBd14Zvhz1JPpFCjHhMbvsMMTliPAOf7c
         Ziu1VX+4wI0X2YLNM97WqAXoslOUx7MZtNVjC6lBelXbMQ1JqA21QgZnsq2n2vqpKeAi
         9jHMWrim3nxLcKBPD0AGKEreCisoaSfxOsBOlQPKXBa2V9iGvMMKbR8F9vdPBInScw7b
         5KrqQK3v6ZaXrXxDAHQmvQdIjGVjS4cw7RVQx08GLY4mMWhF7xbEBqy0GDVwlU+kEjoi
         4atg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        fh=XJueaot2BSHUX/ZV98+hk1afOt87LVjl1SZ94UffP70=;
        b=CSKBLy7RrDDAxzAsnXKMiku9KsXmijjyDuVcCSIzF4x/wxqT2U2uiXk8k8+c4gNqk3
         SxOc1F8kMPfKnKhW98aNF+4hggwV1i9kvWp4djfWkATTqv9nM8ZIwpDSHu3mnYmsOJWF
         R5i78PePMHIrWhgL/O/tjC8Uw/kMVb3g6yjTvwA1no1hoK3FLmsE1LGONJ0Q+QNOobWD
         q5SJcwvgoVOAUHwWqLIySVZbkMC1yf/MIgJh1ei3aVsCxb0EvC8Vjrqx/yybfqRMcH1X
         6Dm+5qZobaLMJXCJIAFNuDdJqriCqgC0O5DX5x5+xdaZFvzQg2nsMm4qjOHpz4QMcqlA
         iHeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797548042; x=1798152842; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=MogvpL07pnwXrKZFsH/KPgrHADCFei7Z6oskC8/TQbdcHBb1XZ1Vn72MHycqr/BgT7
         1GworE+8d/bujoZgzGjAHI0/uwn1WX6CO39yihFZP4JQy1k3S14TKK3VHiLYNZSb6+z5
         PW0HfM1uKF1KY4uq+qjBc5i5wPVGUQPHzGDzE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548042; x=1798152842;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+VNUoEuQxCmYCAwyZxmU5zWLk/dWD5+AF/H6VTW5xao=;
        b=C8GuRQuhSCX3Tapgv+ahwxcRTkPoMyYlW1VFsKfwgYATjtUy5J3dPslXFofXj6QZRa
         1RHd6ikiiQkEjuHkf/u6aPiHSco7eAeMDTbuYKq/mvWPrV4nPfQ317Z+aBxTTui8GjMF
         Bwc47KqG67VuZoAaSheQyMo/WoBTFAaOW41eHdJY98hdWlw8Re8TurhqybYoCdAF9L+J
         DxubpCnv9v0ncU2KBCFYVTc5YvI/JR317xq/7YzOXHwfOyJEuYmfhZ5XyOYgxCfNVoOt
         f/boEQVDgnjiF8HQSMibTvPQKEieZhB1f61zcs1ItLxYsQxjFU5qv3f37VCpjEu0yro2
         aYAQ==
X-Forwarded-Encrypted: i=1; AL+hErHlGXwiau+I62nhWId7U7JscxiQ8g4qmgvqln/Libsxj6Jaggjgxdn9QqHGdSvGGGOyKE6DlyghNY1uoapY@vger.kernel.org
X-Gm-Message-State: AB4q+uHjnMCPme96rcgmgSmhMbAj2181KXwTqFkrf7DZgoknhSUOc5rm
	DPJ4+Z8K+UHccigkQwkuINT/nNF6OpGO1XumSSWZpzu4di6fV+MVnuuzH4o9gOvpmHbilHFOFzq
	LQJWXFIU3EF1aG9vffFW28r6MWfbunDTrApmbHwd3
X-Gm-Gg: AZFdTZeWwLLrD2z8qjJIUa9V+GN+inrgpDU0la/gDJnLkORoAbxWCmNISD6bDGCDC03
	kExERZYkMcInQgFqSkCMziz9SpLmqfftfAgVNpuAcX9rr61wEpaknKHu3eQ5uHweVFpJUP3RSzg
	WnzaM7zo2T4B1Yji07sM1o/LJxLihNhlKrgEK3kQyQOzu2ZksWMvpA2XeDVhYbvNVhkSiAtqPCw
	oV+akpXXjpF7jNhe1WXV8GNYBK/X4MHRfDX6P573yr7+2ZrYqbvx7NepSKlHJ7Oh9EgFtio3T1A
	d7whqiPTxxdQCdQRF4Xrj/1k0ACgN/ioFY0rgHOTn1h6OuNqffbOVl6oCck484nkFBj+C1oNThI
	ioA6wdXCcOvrtDpWfzfFYzYRxzWBebtskds8ImBxE6K5147UjJKAb5yU6UbN1GoA58fESmH+2qu
	lF726soAQSqhy0eFJP
X-Received: by 2002:a05:6402:5d3:b0:6c8:6d97:e61a with SMTP id
 4fb4d7f45d1cf-6cb35865dc3mr1940942a12.8.1797548042178; Thu, 17 Dec 2026
 14:54:02 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 17:54:00 -0500
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 10:38:23 -0600
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.3.I4a691041bb6d31e5ab2fde8cd4139ca72ee72c5b@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 17:54:00 -0500
X-Gm-Features: Aa3M54rsxst6spubQHi0zkA_Ha-CfT9SmtXXzZI__pBEVzQEfAswRG5sNYCPRpc
Message-ID: <CAFLszTjL_RkAgyWjn0MuCkpERKsz4r_UCwh82aQ4x2WOpMbLmQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 3/5] kbuild: fit: Add opt-in FIT_FACTOR_DTBS
 support using fdtfactor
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
	Alice Ryhl <aliceryhl@google.com>, Jonathan Corbet <corbet@lwn.net>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Marco Elver <elver@google.com>, 
	Mark Rutland <mark.rutland@arm.com>, Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
	"Peter Zijlstra (Intel)" <peterz@infradead.org>, Randy Dunlap <rdunlap@infradead.org>, Rong Xu <xur@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org, 
	workflows@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> kbuild: fit: Add opt-in FIT_FACTOR_DTBS support using fdtfactor
>
> When packaging many board DTBs from the same SoC family into a FIT
> image, full per-board `.dtb` blobs duplicate the vast majority of the
> SoC and board-family device tree across every FDT node in `/images`.
> Because each FDT blob in a FIT image is compressed independently,
> standard per-node compression cannot deduplicate those repeated common
> nodes across boards. Factoring the common nodes into a shared base DTB
> and small per-board `.dtbo` overlays yields substantial space savings
> (for example, reducing the 47 LZ4-compressed `sc7180-trogdor` DTBs from
> 1.71 MB to 213 KB, an 87.5% reduction). In addition, some bootloaders
> (such as the Pixel 10 bootloader) specifically require a shared base DTB
> plus per-board `.dtbo` overlays rather than monolithic per-board DTBs.
>
> Add opt-in support for factoring the DTBs inside a compiled FIT image
> into shared base DTBs and per-board overlays using `fdtfactor` (from the
> upstream `dtc` project [1]) when `FIT_FACTOR_DTBS=1` is passed to make:
>
> - When `FIT_FACTOR_DTBS` is set, pass `-@ -L` to `dtc` for the DTBs
>   included in the FIT image so they retain `/__symbols__` and
>   `/__local_fixups__` metadata needed for factoring.
> - Run `$(FDTFACTOR) $(FDTFACTOR_ARGS) -F $@` (with `FDTFACTOR_ARGS`
>   defaulting to `--strip-local-fixups`) at the end of `cmd_fit` when
>   `FIT_FACTOR_DTBS` is set. `fdtfactor` transparently handles both
>   uncompressed and compressed (e.g. `gzip`, `lz4`, `xz`) FDT image nodes
>   inside the FIT.
>
> Because `fdtfactor` is a Python tool that depends on `pylibfdt` (similar
> to `scripts/make_fit.py` itself) and Kbuild does not build `pylibfdt`
> from `scripts/dtc/`, `fdtfactor` (along with a matching `pylibfdt`) is
> an optional external host dependency documented in
> `Documentation/process/changes.rst` and
> `Documentation/kbuild/kbuild.rst`.
>
> [1] https://lore.kernel.org/r/20261101220224.1436242-1-dianders@chromium.org
>
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Documentation/kbuild/kbuild.rst   | 14 ++++++++++++++
>  Documentation/process/changes.rst | 10 ++++++++++
>  arch/arm64/Makefile               |  2 +-
>  scripts/Makefile.dtbs             |  8 ++++++++
>  scripts/Makefile.lib              |  7 ++++++-
>  5 files changed, 39 insertions(+), 2 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
