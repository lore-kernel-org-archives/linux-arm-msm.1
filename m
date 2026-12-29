Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555753;
	b=Evp58Md2Y6bX1+JaLsVqv63mj5j0pcVOy6/RGa/4LgG0xw0niSf/lNIx7c0fEPHWYo9Q
	 HV73wSuah0NhFjti9zMHOg9nTm2BrlAyvPDs2H4j4upxkn1fYaccvNODc2vKz+1/eXGnl
	 GoAKkoZVWe8B8Z/5Ounfik8aExdTJP++qP2dOagbRmbR3n6caLxMEVLj9/w/ugIOcO+K1
	 zTKs4wNRNdug3gdpYIUh+9DTHBcA2ogPbWdt8+kzUf4qhjPmnlwSR4GRm5IgXsEZraLED
	 Qf0Wf6cXToiCzz6EUVH/EQcl1zBsdiD59BF+wo2Mq4LV6yL7UxvyK9WQ7Q/lKDCwhPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555753;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=THM2luUXbVZXxgLuuNABpDHR4hmbK1SZpejWAHYfs7A=;
	b=Zsi3SoX5pDtuO/NtrbKDr2d8De4jBqOITNkzLPqQNo3sWh59xDhiU9wobzQIE2wjPXjk
	 6tUUTPnBHj75VdD43Sxrot9yXL1t5uWHu8oPotHw2aoK5b3GduZhXLB/mJxoX5vYzf/QF
	 TBemc2Y597zpJteDtm6gOfy4AfXWljmjY+8d+d3p7PLaILlwifIB9sjfZSrK9bFPxc2Kn
	 v2sjYrZhCDr+1htcEIzUephnUrWInvk4p/iVLBRwLpI34iixyhHPDhal7jMD2F3952vt7
	 hzbJgSRPCT+fYuHxk4itVro52fYj3HbysuCVOEypMqTi8jJQAOiGSDRC1a3YJ+gkyIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqNvsv1m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89592606A687
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 14:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SqNvsv1m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66EC31F00936
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 14:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555753;
	bh=THM2luUXbVZXxgLuuNABpDHR4hmbK1SZpejWAHYfs7A=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=SqNvsv1mqhz8p3NrI3uWKd+uw88ZX31RABgMTwkxwAjAujsf56s72zGSCXyWS0tp2
	 aRCgmyzsPQwKyxsaCcq6JfTTmgBtSvEuFMKoScJbkVEK89yNfd7eMrwYzqqfbNuAEY
	 qDkHguOQHsIj/sEAvc6Lb95N35Y9L0wjR9W4eXE0ni79L0MQLe019e2FSjJ6DmHcNm
	 Qh3hvLfKYDpcZYml2xyMg5j2VJPPlGTZvHikMlVJIMqotI9iTsr3VUpxxG+ex9y99Y
	 sKXulXYsmh7lmBbRk7bFK+FU+9ShgU61doXlXMP5FrLDOMxibdEdxoOfymuyOjYvUv
	 z4gOLoLIzZWsQ==
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so1405396241.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 06:49:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFw7XCsAxgLqq/lOIvxAdTmmKqOTfgZSYzaIV5znZBeSem6dPy3GGwo8Odr7RouJO8AXS2AdHwjREdMtdHe@vger.kernel.org
X-Gm-Message-State: AB4q+uG+/a7sa8yxHCXPYVMTji/EroULqQsq5/HHVo2fC7PBIPteTvsF
	8ROBNWl7uVlpol5QQs7loTa3tdAGvPI4WyV+KH1bLBNM6IwY2RG/0OXlgco+pW9NUhmKJuFAmP2
	ke2oxaU3d8yUMe7rW9b9VMBMytoKZrsg=
X-Received: by 2002:a05:6102:5345:b0:7db:2cf2:cf04 with SMTP id
 ada2fe7eead31-7ddc00495d0mr4943116137.12.1798555752071; Tue, 29 Dec 2026
 06:49:12 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229-clk-divider-get-val-checks-v1-0-7a2384e5ab56@amlogic.com>
 <20261229-clk-divider-get-val-checks-v1-11-7a2384e5ab56@amlogic.com>
In-Reply-To: <20261229-clk-divider-get-val-checks-v1-11-7a2384e5ab56@amlogic.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Tue, 29 Dec 2026 22:48:59 +0800
X-Gmail-Original-Message-ID: <CAGb2v67R7LDV7uv83VQrn+xTfHpTZSuBLqxqwuN1fVnujpi7ng@mail.gmail.com>
X-Gm-Features: Aa3M54oziBiTWlsOfvQ8QqfhhMpkrMiySbCq8ihHTFPPUM3lcW-jzel_od2l_dg
Message-ID: <CAGb2v67R7LDV7uv83VQrn+xTfHpTZSuBLqxqwuN1fVnujpi7ng@mail.gmail.com>
Subject: Re: [PATCH 11/12] clk: sunxi-ng: Handle divider_get_val() errors
To: jian.hu@amlogic.com
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, =?UTF-8?Q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
	Manivannan Sadhasivam <mani@kernel.org>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Zhangfei Gao <zhangfei.gao@linaro.org>, Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Jorge Ramirez-Ortiz <jorge.ramirez@oss.qualcomm.com>, Bintian Wang <bintian.wang@huawei.com>, 
	Michael Turquette <mturquette@linaro.org>, Jacky Huang <ychuang3@nuvoton.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Krzysztof Kozlowski <krzk@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Vladimir Zapolskiy <vz@mleia.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Michael Turquette <mturquette@baylibre.com>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>, Chen Wang <chen.wang@linux.dev>, 
	Inochi Amaoto <inochiama@gmail.com>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, Rob Clark <robin.clark@oss.qualcomm.com>, 
	Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
	Marijn Suijten <marijn.suijten@somainline.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Archit Taneja <architt@codeaurora.org>, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-actions@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
	Inochi Amaoto <inochiama@outlook.com>, sophgo@lists.linux.dev, 
	Chen Wang <unicorn_wang@outlook.com>, Stephen Boyd <sboyd@codeaurora.org>, 
	linux-sunxi@lists.linux.dev, linux-arm-msm@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 7:44=E2=80=AFPM Jian Hu via B4 Relay
<devnull+jian.hu.amlogic.com@kernel.org> wrote:
>
> From: Jian Hu <jian.hu@amlogic.com>
>
> divider_get_val() returns -EINVAL when the requested rate cannot be
> represented by the divider table or flags. ccu_div_set_rate() stores the
> result in an unsigned long and writes it shifted into the register
> without checking for an error, so an invalid rate corrupts the divider
> field instead of failing.
>
> Store the result in an int and return the error before updating the
> register.
>
> Fixes: e9b93213103f ("clk: sunxi-ng: Add divider")
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>

Reviewed-by: Chen-Yu Tsai <wens@kernel.org>
