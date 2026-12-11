Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998516;
	b=Rf/II8n5AH1qMTQaU9liqP1gc0WjmBRYEj5PUl+WJpmrUTFBXrTe85YpV3YnHQhpls7M
	 XIK6JzVW0gtg3cGjAxYdLtIEsAyI92LDEq9kiDSxSvdfKzN+0CCpmptSHUpzNZQfWJSKE
	 YtqNKDYgcQ2CkFsTtSjwGsz+su8zoJXi0DIsuacky2pUYiOcLuE9/m1lP4RW4gtUEK/fs
	 UnqKtovj8DSRoJ7XOYs0bW9vsryOB6VZk+8a+pQ4aXxeFhz0F8xZjcuTKDibVvEtkFQAW
	 cnVQo/GNm0KqnjSaWawFXq9ie1hgyjKdbVOEAMcW6S1GybNlyETyIIA9T1vD/D+45vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998516;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rZ44A77/9RUhMUS07lu3s5XJYY97CzhISg+IzGrkg/g=;
	b=ym8vDS/X4nc/UwsnyDtjC90Y+P2QVXWjBz28tfEYiQCxb45+BiJBZ2iMCD4ePBSCv/NS
	 fMgPiO+nzGvpfeKGg3So9DC1UlN4v6vr1vfewJ5Ti961lANifH/z5J10Omdwwa3L6nQ0W
	 4Q7lJ8Rma23zzhRo09GRO4irLuB3JGfIBiA3/u4eCBpvyGSW6oB+eoe6CKSnA3do9QVhw
	 BHosgWIXEDURF7yIfomf8T9TompLysaswm60VE7P6dGQRkyAU/aE4q0OXOn1eH+yMucE9
	 f96TB4hfEWIOaN/eiyjXGchab3QY/mwpTKtTn5utwcQQWb6dg7rViGv9hOu5xT1tc7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJrdm7xD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D4EC606A682
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJrdm7xD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB57C1F00A1C
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:15:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998515;
	bh=rZ44A77/9RUhMUS07lu3s5XJYY97CzhISg+IzGrkg/g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oJrdm7xDo0GCOrW7zLHyXWfaV8pXbRdhiNhOSMvEbSH9JtZZy700nNeepnMiZmKfr
	 nN/tG29IFQle5xq+rZTj4Q7LMpZj2WS6b6Z9HbEPWzwqnaz08E9TyzzaxOMUD/D8bG
	 0Mx8K9yrfEO5t5vbum0JXEYHSLiCloxFv6Z+kD4oHeBUWnxdxUqC9iPGbkKcKRXNKm
	 HCAzUeywhFwPvW78hcpmbEvUIkRbFRQ4MiR3/AtAI3OqeUQQDC2l9++EkJSEluNsMI
	 0pg0u9Rzwonytt7GLljjtF/8c0+VoKYUWkzz25jbfraGfnzJw+zWVvdcnaoKhFzsk/
	 JgdpilAoZz89w==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso829737e87.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:15:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGLEuarxiwGZ+3PaxaJyJ1sTHKjSqTK9y2VETcQhKUeD9c56eR7FpXe3KvLvr4TTdl/CsVrXgHBjLdEpLkY@vger.kernel.org
X-Gm-Message-State: AB4q+uFTGZT7+sMoVaSdM8Tfs5DfKnK+iT0bLm42jZ3Z8cfS2oKqKmoV
	PsiAme4L2CcQc9+GByYMo1VdTGXILGA31CvVPCPIXLS9tJi/6gsI7fVDlDPP0xugcxnZUOid7pU
	o4TmV6dhH1qaxNLDswvIf0Rkcn6ylv58=
X-Received: by 2002:a05:6512:6ca:b0:5bf:c239:71ad with SMTP id
 2adb3069b0e04-5c50552aecfmr682880e87.38.1796998514453; Fri, 11 Dec 2026
 06:15:14 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-stm32mp21-sdmmc-remap-v3-0-025f882cf760@foss.st.com> <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
In-Reply-To: <20261210-stm32mp21-sdmmc-remap-v3-2-025f882cf760@foss.st.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 15:15:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLnHHj4QeE5BDwc_ti+5haV86mWv_EreDXRKfCi6rCww8Q@mail.gmail.com>
X-Gm-Features: Aa3M54oNBgXLAe1nWBeR_fRAlwtdsorpZCv1N5PY8YcK_U3tS_UsMSi008Vao_M
Message-ID: <CAD++jLnHHj4QeE5BDwc_ti+5haV86mWv_EreDXRKfCi6rCww8Q@mail.gmail.com>
Subject: Re: [PATCH v3 2/7] dt-bindings: mmc: arm,pl18x: Require the
 peripheral ID on STM32MP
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

On Thu, Dec 10, 2026 at 5:43=E2=80=AFPM Christophe Kerello
<christophe.kerello@foss.st.com> wrote:

> Without arm,primecell-periphid, AMBA tries to read the peripheral ID
> from the controller register window. STM32MP1 and STM32MP2 need the ID
> to be supplied explicitly. Require it for their SDMMC compatibles.
>
> Signed-off-by: Christophe Kerello <christophe.kerello@foss.st.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

DEJA VU!

I feel I have added my review tag on this patch two times already!
Are you missing my mails?

Pick up review/ACK tags in new iterations please.

Yours,
Linus Walleij
