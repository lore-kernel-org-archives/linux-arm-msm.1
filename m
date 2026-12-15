Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357537;
	b=emiYPBX8WqWoRaT++fhrpWbFBDECuDZZ2I6le4YpWMtRHvvzHNpAaf/QZGam/sGt2FtY
	 QO38Pt0nyR42l8IDQQjaWcRej39C62XEUCrF/kihpzFyb7WXp2BBTOgiq7hfnbx/Gz448
	 x2KkozAYVajL25JZyU5gAz7sFpaMX4V8XSjimmVNqadpPYHTw2mEDklaosRhzeYf2JokL
	 csjJIBDRkr6b/5t+dzuX1QO5YyEBNCDD8ooi0If/3HMbCsMjEj1NJqmvss6S31Iu0sVk9
	 6ngUryKuGDXMIdeaVQ/qcsBPV2OxDsno1KHpNnZQ2R6KQb4jj51aLy6R3lMy57SHozA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357537;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=TVm14bYK+HfrqRrbaq6TMkxhEbBkZImdEkzywbLF2Ps=;
	b=nM5LySTV0uXSr8P/F8Acbv/reek1dMHxDI5Ifri0NaOdaTgERDorHjJDbBf+8XwXySFp
	 WcfD/ug1FW2b7YPE4yzq+0liNhakxUYaJGNZpoiJgwg2JhOkQm4qfvSeBcjvb08UavzZ4
	 9RwnjpR/klYH5Pr+bLYwgWom4mdskYjbNi2iNqJZKNaDqfuuiDrC20pBuiq6wNRXvQUVt
	 Ofg12Vd9am3+qFwb+qUVxgn56c1x2hcxyb87rPQK/mzcM+rAgAYfGTsBr84Ny4VB+sfle
	 p2pQZ0zbkVMbr208sf5JudhUHWIlUcQGLooFsAbPkmofonEcQB0xrogGq5cBD1y0nIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D00606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7a6e560f580so596433137.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:58:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797357536; x=1797962336;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TVm14bYK+HfrqRrbaq6TMkxhEbBkZImdEkzywbLF2Ps=;
        b=NwSgZq/o6raOHfhJpVA0RVlVz2q7uehalFl2tBd6C8LNnO0Mk1le2wvWJQ6NyRwly1
         hfYpSPvMBEtuCyL5KovG5C7B87TX8uKJnQ8fQ7jPrSdT27LxYXAyclUNcABbP8+6+zXB
         jev8Wy46H7GIwFiGM/N6Bau3YhcicsuAZKDLoz560la9PjZRbz/wfqb8j/7wYqUI5mp1
         9qYRyxCxrF/X7sKu8d/lqRssYoUAmtvb7OMnziXuonjWQAVG9mTMVv0/EMT2kQRI8VDJ
         212+7Kl6oDIeupFX31E2dZYtP0HWU03FGBky4oBy0pd9eT4hCIf8c+EizTLcACwmNihd
         pjAA==
X-Forwarded-Encrypted: i=1; AL+hErFGZz2RG/gWUZmLoApSvGvHmV0lTaC4mlPEM77WcZ/e/crA3Tx7cOZjZUmP/CdbLRCI+qZeqIbFs5rD3VMw@vger.kernel.org
X-Gm-Message-State: AB4q+uGfQ6QvdmG1wurxH+xOC9ci/XKDgkshqTUyKA6faASS5K/MFsxu
	NLlVL3aY8i90ZICrWPKCl3tRKUc/qjaEoxpv/7/VL6IRpoZ2esPgVNy4peS6s4wC
X-Gm-Gg: AZFdTZfo0mh4EzrjoBcG8OGPmzMq7GnphVkISk2gdUmzuyOQM5e0BjaOA/UCH+IzZSp
	gfSaIp3jnCzDNpFK/cF3t2U4YRUsa/gbbcZ2o8Ri0UnhYXXJOVWu9WtZRRqTV7McTQnhfbS1cZP
	PO3bbrtqdCGQhRAStOAzHGl7IEGgeeiPjNuHnjCeagCxGE3cmqVrntuab1BF4As/9Jkjf/GOU2k
	4vk0aYF/byJaL8mVYMy7ZyoDqhxuzD6Y7E0WFN/pxMTjIWxccS74LKhbLVGYgWc/VYk2j9C649R
	xMcDzMJBBrSMDyr6ktfSnnIBOZlcfdHwj0dL8IdLwlapkTF8PjW37Goas8kfE0lYcppsF/0QaEY
	nwQXhllcocm6DHjEECDTFPQXO1kcby09LOpI1wlaTKcCWvN++Znvtz4a9jSDZuxIzBg277njq/Z
	HON6W3CdubVnbwiXk9biRHMOPKndvof7yoNE78NCTSLV4K+xzHVPMPnKLm50cKwZZS/pYsR2Tys
	ckr2BFPYpSFdLprRS3uQM13WV3JREkSQtmWHft7+Uz7YLZM7xhRezxnOpv6NvOzoH4Qcw1q++AA
	Edy/s5PsUAm+eSh8Zr+tLaT2qIemaONAnam1GR5O1upW2xwqMsuQxdtzdGXz9/EJQO7U/ZW+9+g
	MzOXzQfzj1sDe9V2iZPxTSJe+CalOj+gQ5Q==
X-Received: by 2002:a05:6102:2910:b0:7db:142f:23a5 with SMTP id ada2fe7eead31-7dbd026d0b7mr185382137.33.1797357536180;
        Tue, 15 Dec 2026 09:58:56 -0800 (PST)
Received: from mail-vs1-f44.google.com (mail-vs1-f44.google.com. [209.85.217.44])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc052e12dsm883373137.2.2026.12.15.09.58.56
        for <linux-arm-msm@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:58:56 -0800 (PST)
Received: by mail-vs1-f44.google.com with SMTP id ada2fe7eead31-7d2bf046d7fso505924137.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:58:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGnCXcxLK8tsMg7Xobr7jMu4mkRQgkKQyxz7hQ1ha0e2GOWSgDPrBz2ymBqKlWI3ZAzhF4I4SEXoMAhptGm@vger.kernel.org
X-Received: by 2002:a05:6102:5490:b0:7d5:c1e0:2482 with SMTP id
 ada2fe7eead31-7dbd01a0f30mr175036137.11.1797357222525; Tue, 15 Dec 2026
 09:53:42 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209141839.1235590-1-elder@riscstar.com> <20261209141839.1235590-4-elder@riscstar.com>
In-Reply-To: <20261209141839.1235590-4-elder@riscstar.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Tue, 15 Dec 2026 18:53:31 +0100
X-Gmail-Original-Message-ID: <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
X-Gm-Features: Aa3M54rgRmWjPYZY3hWKtKtDQT5XzAKLzTMlNfGxx4g3av--TcujzoLl7yQ7P9c
Message-ID: <CAMuHMdX0DyAONBXUL1id6cLa59k7=hNi-eWZTAAPtjzsKq9KZg@mail.gmail.com>
Subject: Re: [PATCH v7 3/4] clk: toshiba: introduce a TC9564 clock driver
To: Alex Elder <elder@riscstar.com>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
	robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	p.zabel@pengutronix.de, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org, 
	daniel@riscstar.com, mohd.anwar@oss.qualcomm.com, 
	lorenzo.bianconi@oss.qualcomm.com, fabrice.gasnier@foss.st.com, 
	alexandre.torgue@foss.st.com, marex@nabladev.com, 
	changhuang.liang@starfivetech.com, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

On Wed, 9 Dec 2026 at 15:18, Alex Elder <elder@riscstar.com> wrote:
> Define a new platform driver that manages clocks implemented by the
> Toshiba TC9564 SoC.  There are 21 gate clocks that can be enabled
> and disabled, but currently only the clocks that are (or will soon be)
> used are defined to be controllable.  The I2C and PCIE clocks marked
> as CRITICAL to prevent their state from ever changing.
>
> Two registers in an MMIO region manage the state of the clocks.  The
> region is provided via a BAR on one of the PCI functions embedded in
> the TC9564 SoC.
>
> This driver creates an auxiliary device responsible for managing the
> reset controller implemented within the SoC.  Definitions found in
> <linux/soc/qcom/tc9563.h> specify the interface between this driver
> and the reset auxiliary driver.
>
> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> Signed-off-by: Alex Elder <elder@riscstar.com>

Thanks for your patch!

> --- a/drivers/clk/Kconfig
> +++ b/drivers/clk/Kconfig
> @@ -186,6 +186,16 @@ config COMMON_CLK_CDCE706
>         help
>           This driver supports TI CDCE706 programmable 3-PLL clock synthesizer.
>
> +config COMMON_CLK_TC9564
> +       tristate "Toshiba TC9564 clock support"
> +       select AUXILIARY_BUS
> +       imply RESET_TC9564
> +       help
> +         This enables support for the clock controller embedded in the
> +         Toshiba TC9564 SoC.  It is also required to support the embedded
> +         reset device, which is represented as an auxiliary device created
> +         by the clock controller driver.
> +
>  config COMMON_CLK_TPS68470
>         tristate "Clock Driver for TI TPS68470 PMIC"
>         depends on I2C

> --- a/drivers/misc/Kconfig
> +++ b/drivers/misc/Kconfig
> @@ -574,6 +574,7 @@ config TC9564_PCI
>         tristate "Toshiba TC9564 PCI function support"
>         depends on PCI_DYNAMIC_OF_NODES
>         depends on PCI_QUIRKS
> +       imply COMMON_CLK_TC9564

This conflicts with commit 50116671ec4397e3 ("irqchip: Introduce
TC9564 SoC MSIGEN support") in irqchip/irq/drivers, which already added
"imply TC9564_MSIGEN".

>         default m
>         help
>           This enables support for two PCI functions implemented by the

Surely all these TC9564 Kconfig symbols (TC9564_MSIGEN, TC9564_PCI,
COMMON_CLK_TC9564, RESET_TC9564, ...) should depend on some common
gatekeeper symbol, so people who configure a kernel without TC9564
support aren't faced with a bunch of question about it?

Perhaps TC9564_PCI can be that gatekeeper?
As that symbol already implies the other symbols, perhaps the other
symbols can just be made visible depending on COMPILE_TEST?

Thanks!

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
