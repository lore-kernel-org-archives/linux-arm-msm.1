Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043463;
	b=z7rAhHZW1LRMTOv8K3rL3Rt9wta5MRLHM2Ejh/T24ukZARWjZfGZ2/brRCSRXG9DrcXw
	 SrNIvFSxph9VmDftA2o7uk4PKibkxP6AACAEZk0rcDBiQ1qnGahAs+hykGW5TSwRfP3eq
	 F42ZKsIe1DbRYKuC04ETe3sW+kK81Pq/nxsTV/HUPqeirO066iD1pdGK6xB+Ez2u5p6Z5
	 LkxbreWM664u8LTRAjilhey9L9KCyo3RBbbfzmWh29YQVaEsZ2+XSANbPn76h7c9GKagS
	 UQPzbTbB/gGfM3RE+kB7sbvrSTW6oxca0xiSlvYRwMnBjyGKX5XG7GXn5Cdzo0yxm4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
	b=5Tsdi5u49ZJ9ohXWZ1NyMTiLzzRTqztxEIdZeZFsVxhh8We2XqSILZZTj/HrqBw0dY7z
	 hPdT0BfsgWy3dkaMNNXxw9aFucLMGTp01YCxCLO8pljxbcuDdGbJWph1xE26cFLCeKcoX
	 wY3bqoCslMWZbtHe9VMA5SUflqJOl0JyOK9HIr1l0/RcsoUupSuUuG0TQwAJTrKgXRjgN
	 irWSlWgV4EB77WtGZnymiDWwHOnw7QGeWrVG5MY/r9fNkGYQFaWC2M2ubbP3WPX4Y1yDQ
	 ZgEyd11jRGKx+txn2MBUdMSriYGwToQ9MogMRzB8XsUldxx2NozvU3iZ2GkWTqYX9VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="JptebYl/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF90D606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF90D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JptebYl/
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9212dac247aso105184316d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043462; cv=none;
        d=google.com; s=arc-20260327;
        b=Ev6OYhdtiNtAQqzxkAHzP4JF6EKOvvYTxTyQG00Rhnw1LWLKfz7lkCS8uCyW2XbsTN
         qvFWIm51DdK6Vf3yh6CRhAyY6l56kxsJtHEhP4oWS9TpimwBeAbMRJnUqrdfnEVKyyei
         BbO28OHNaB3yi79CM2oY5fkm75RF6E2JBIWknLJeMcFSdVt+KQmmrzAX1G8jRXUH3Bvy
         Xavl9i9ABHsP70bctnkadX4heS053VjACMGLWiUuXxU/911M3llNg0GbkObKnGNF69gR
         tC/rv9yRf43H+w5nMt8Ux5f2qE2EEhZnndLg5oFUHGIzXALSNl0lo2QeMD2gYOorUwlz
         BCdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        fh=YZdBMDi9tzwFEWvz/4DDhhj+AgR4xk6HV8G9LLH7VV8=;
        b=NIVDx7YlmHGgq3vw+43njjKhobSmj3QfJ0/ab+bqvKhCeemSbb4xMStmr635erPs8h
         JaPxUOgD/Dp5iU3lp24JycYP9maKYDZFmhn1ADV3rXENwNRakZnOZt1TC1mrcN1ye+Na
         dr5e4eiYQojqiJwgZPU+mv8kdS7POuf+SZFNDM27+H+J1+rAi5JNPNMUAjuR8VnN8Cms
         zcQOjIJjyMIdwqODjihSpf3/U9XSPmgMC4usK7RbRBNZttltqMWi2swam+oYvToKsyJw
         kMjRrgLc1hhJn3MwGTrv30zGcXcBPg03i6+BttMN9l5wNQtfXbYNXyLfBGN23rqMsjyt
         2XQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043462; x=1796648262; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=JptebYl/XTDhJjd3q2knRs+p8l5QCYb/JfwwpUwHM1sFxcgSkoxicWIJA2cMU8xh9P
         g4fsNKOyPsfFkQCUl4NRNd+0CQj8WZ3uIgyEtgYjT8xnbPJ2ATgF3XU02OKKVsocJG3d
         wi6SjrcEM0J/URpoYgtkl2yx6Rfg3DD6XyE9txPrOyb5VtXnqoSh8n5GqYSvODFIXbWX
         K/3jAre3czitjokbtrtMF297ADqifVI/RTJJK/1iB5FsWayHP6IMVC1wKN0Cb/nQ+TZ3
         acGYsWxrLF7CkwPqcOqtDAwlx5+oe5p8r4SEVSTgao7laSfMqDEh3SfFVnNi72UoqeY3
         qoxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043462; x=1796648262;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=be8c6MUXV6h9ps1uNw0d2fTbMl3QEMnyaQjpg9V5/5YFz+8MGP/SdXT6dNTCfUMkxV
         OI4zwDhung/GQWEqeHezj2WYfSV4MKEHEKntJkFuZIWoeV6UQYFHi1lTMw2v4T2OmQ7+
         HcNO1EJOVFpMHPuFfBfp6sxiDf/YEMUJiRKX3Zx+0cl+7dMQ6TMjwSJPEoW2Uxyk2pR4
         6bteh5CeWJYlS9xEUlCVIfehX1GEFqW4qXx9lEhVXRr70j5sriBWB/C19lhqCb9yDSQ2
         yxwih4RUmQDXVWqwXSQJOItman/XEQ0Efw3DK19QznTJMXcSn/wz5Nc4+iBLVql8Xo3C
         tiFw==
X-Forwarded-Encrypted: i=1; AL+hErERjKc65Lgqtocq4Oj57rGVWYrUS7vYQjaVIc2hEVC1dACgwUjdMs7xBBm/f1kn9qj6D3jeTSEss86E9oLv@vger.kernel.org
X-Gm-Message-State: APuU4Z8+wFUBhYGX14UukrZAHQP2Zjs3y7eBp3sf5zsXH3AxNfDJds40
	iViuadqXPM/NBKV0qfI7t97LkZGMkcFm38P9eN1O2aDg7mMTkJ9t6HanX8wovBaZQHA50GKDEat
	2QaqjgsD2xsCKvd3ytRHWVJrthubjEPtig4uJN3QaBQ==
X-Gm-Gg: AZFdTZeixQK9xZDWXvopZZsFiYBiIvRbwpmB/EU7hEHpNJL0I1JjG52oyMpZ54t5ija
	mSO3kkvGg4Y92Hw2ehNq6aiHtBj9t/o5lUr+Mf56Y5sZSfbEAy4BqviEslWvfsPKYbGhRkwcslJ
	pL9b2sDAu+8pGj1OLINCEZS+EWVw+lGGM0hfsN0LQO/Pru0VlN3sPgenjWYIVYcH9l7imJ7t6My
	x7HZWGQvr7BbNTLc/rKmq1mYELV+lFeRuhMd5Er1GxwL18zY4JhTPQPVLKBiR64+7seDqdIx77T
	3cRgLTbzgrLb6yVhQ2CmNoyLfaowDzzrAAiS20wHu8zTDThkZr9NXHQ2xoHwBrDbjkO9UdmlHCb
	7X8pr5oEpBq2tS44SasvZOlQEdyz/3u5RYuK+ON24p5MaQP6qdotupfGlwKeoF0DpsMhlko1rWq
	a8nxT65y2uCebYRliQidGygkcgl11cDOI=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id
 6a1803df08f44-92134a5d8b5mr642493416d6.28.1796043461809; Mon, 30 Nov 2026
 04:57:41 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
 <20261125-acpi-mtd-v1-2-42ad2f645bee@thegoodpenguin.co.uk> <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
In-Reply-To: <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:57:30 +0000
X-Gm-Features: Aa3M54oukolaST3QxU3isSbw9kbduP0DGCi_etP6gp1oqynrtkV2EP5aXXJAc6M
Message-ID: <CAA6zWZL4eO4cyyi6M2eEyuqaae7EaOSiiw3RLv_rW4j-t5vJag@mail.gmail.com>
Subject: Re: [PATCH 02/10] mtd: spi-nor: Use named initializers for spi_device_id
To: Michael Walle <mwalle@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Alexander Usyskin <alexander.usyskin@intel.com>, 
	Joern Engel <joern@lazybastard.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Michal Simek <michal.simek@amd.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Brian Norris <computersforpeace@gmail.com>, Kamal Dasu <kamal.dasu@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, Han Xu <han.xu@nxp.com>, 
	Paul Cercueil <paul@crapouillou.net>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Keguang Zhang <keguang.zhang@gmail.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Liang Yang <liang.yang@amlogic.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	imx@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset="UTF-8"

> Honestly, this is old legacy code and it's not expected that there
> will be any new entries. And I'm not sure this improves readability.
> Since they don't use the data pointers, this is not really needed
> for the conversion, correct?
Yes, that's correct. This patch is not crucial to complete the task
outlined in the cover letter; it's more for completeness to align with
other arrays and can be dropped. I do think it improved readability
but I do not really care if it goes in or not.
