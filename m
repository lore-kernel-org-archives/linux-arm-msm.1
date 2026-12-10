Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943628;
	b=edFqS0DxsFFR57J3gCpQIQWO8h7O137wZ2jwuZgbvr6yb7vKY+nlNUtMlBbvVO4qqpS1
	 8UplcN5tsQLJOzrwBbxtNCG+HT14LeMTG+U2w0UNd8MdbbNlIeOXPbkgp0lZu4sCcoQfe
	 9Y+zB7ww4Kdt74Oa/xc2pNcNQ4AEn4OYixH6mJ696p1fUI/Jjxyd9+XjZhYvLgc9g7Wa6
	 7c1Isn9M6YCC/X5CSTyTIoWEq0eDy/SFH45XfB9otCh2fpNWeVal/ZT1YzKgNcfcbIkE1
	 hWazN9qDMrrqdNQCkObjNF5qmzL7ugFFtySlCFfOJ5NjaLNRYrDzdocaWPcvPnXk3MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943628;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nM00Kz8KQcSn/c5nrM7VXVxKGEt3NzTu+urppuBUlYI=;
	b=YoAr/6udXboZrgLH4N7z6wYPoJr8/+v5XSz52E6HH/kDWkVpaMHzGwF4V1X/A6HZoHOq
	 FBSLiVppy2wso6ieiG7yp7Lh3fmreu9p5Y+/fDNA2HjsrBv61aAo+2f4/nudiXDtqgAWx
	 kT4w8eUxZdQk0M0Qhee49O0VSNSz4te0eoALMssl3n+ubAutu6g3WbSJuYfi82f1f4A8G
	 wsfiDX/087CL4Pw0KLfnDRLlYRVy3yLQnW+Tw0PfFmgbm8nAaB/VTmOu56RbMForwJLAI
	 YT8NmpOcxl7/hSHJlRfGThfERHsO7WEXWB1huRww96RGGrRVa2GIndEUgy0Citoq0Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfW+HxrO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AB7606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:00:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfW+HxrO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9A791F00A1A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943627;
	bh=nM00Kz8KQcSn/c5nrM7VXVxKGEt3NzTu+urppuBUlYI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HfW+HxrOTeuM83/NKZblY8ydRwzDRMnpxb08M7oDsmJLHgQ24Grh1H6xgLSWQ/ZLK
	 oRIA/nroyBDy9ixf9UGG+i67bTOClsyLOlJkc1Pd/FhdQUOBrXzClWA3Ysi7m34E18
	 5z3wV9NW0+9IsNeLcntqTkKz6wIYb5+x6hSneVMFkdU9OvqwZ82/DNpYqULfGBLTKg
	 MpxopNPLEabCe+geue8nr3Hnv4eojwwgsfbQrwh+vCqcT6TbFxHGUahwmmv80miQhw
	 Nrpqb4yH8i0LdUTuKGq2zo0DyAgEYPchQ18ByB5ey4qqeYJzR1j4x+00THFEfN1zgw
	 UiwGNmTMcqIHA==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so9260e87.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:00:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGBf+B3Axzm90c5uWpmR8kVmUpgXNmwO2WeCGmfJrVXJolnTNg5w77Tse9SxJUt0Rl5lg3Dw+rsxI6jaBNx@vger.kernel.org
X-Gm-Message-State: AB4q+uF1VkfOkRspifRfQ5UuG8dNNEKu58AI8zu0xSMXSmDHXx5NpYfi
	hTReazZdu8C+fTEshwzumYeawRHpEY/5P4q08PQ/Bos34cC3bduicSeu8QM1TiTmppsErafH3Se
	YoafjHhiRQcfl2HGwv3Pfx2IiaVCjU5U=
X-Received: by 2002:a05:6512:10d2:b0:5c3:9bc4:366e with SMTP id
 2adb3069b0e04-5c50556bf29mr126634e87.65.1796943626465; Thu, 10 Dec 2026
 15:00:26 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-stm32mp21-sdmmc-remap-v2-0-590a8679074c@foss.st.com> <20261209-stm32mp21-sdmmc-remap-v2-1-590a8679074c@foss.st.com>
In-Reply-To: <20261209-stm32mp21-sdmmc-remap-v2-1-590a8679074c@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 00:00:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLn7SGYFPP+faKwyj_sW_2u42JiA064uGbHTy=eDALW-Mg@mail.gmail.com>
X-Gm-Features: Aa3M54p7STgmm6_LQ4mEYqydVeameLFLGICSq96zb-HxDz8yfUslUi0WxFiTb6k
Message-ID: <CAD++jLn7SGYFPP+faKwyj_sW_2u42JiA064uGbHTy=eDALW-Mg@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] dt-bindings: mmc: arm,pl18x: Drop the PrimeCell
 reg size requirement
To: Christophe Kerello <christophe.kerello@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Russell King <linux@armlinux.org.uk>, linux-mmc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, 
	linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:40=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> The SDMMC register window on STM32MP2 SoCs is 0x400 bytes long. These
> devices supply arm,primecell-periphid, so the AMBA bus does not need to
> read the PrimeCell ID registers.
>
> Remove the fixed 4 KiB size requirement from the PL18x reg description.
> The ID-register discovery behavior is common to PrimeCell peripherals
> and does not need to be described in this peripheral-specific binding.
> Keep only the MMCI-specific register-window information.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
