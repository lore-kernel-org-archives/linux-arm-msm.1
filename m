Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938258;
	b=FUYt7bob0cjdDbOTW0OfuB82Q6MVI4E1JGwlNsGBvGmkwNLWmtg63SRXfISAsej1bc4K
	 Kw6G5hi6BtANIj3cJxniVhM3kevyRolQ5qeqkmExI4dlCEttaMszLQ1wwkEJXEidK8Lqc
	 lDXVGMYQCK2j+azLypxzGaQwwmgsgE/ht699H3pYfzkXus8YN0EAmBvHuCWrKdR/9caOj
	 DmWTxbvk4+o1jzJs1L2mLGQw1SoeiMIHqm1xsKLYfLEBmqCABwIfdnAkTWdLsH5Tnm0Kq
	 cybUUZGJn1Fq8lbFZ/Q2jHg3qUeg6roD05co3nvNOCG/bTiJGsPyvyQ7R6wgn3tIzAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938258;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DqkbFO5/M2OVIh5UFh8jIzVDGQ7eH3UeuPiD+OOpcZw=;
	b=gvLIH0EhZmInttJlc5fc4B8nYs4QPdzSYb+FSd7ehkZC6sjzAvx/Fnf4eZObSUMZMxcx
	 DTJLlnHMzLJGEwBSmVBBCJfcXbsQazegXzWbLUBcGGAYgDKcqbNs8Q8v6t0GgPUMI3GCc
	 swG2sYdIFSM/64bNu47RzckVcJmTZCBY2DoQoLwhWIOxtNRUslST9MTdA+8BUjdfkd4C6
	 bGmb8ihSjaER04ooigUJf1BY+ycfRf0L4r4l9wBg8h2hW/tbE6FuCs0yyRtEbaClYaFta
	 Ji5GohpEZg3iJYZ8ySAcvfov33tC5vi+ONtHP8ZK8mm9dIzvd4Py5aLkC2Pq1tqz4Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4NEcjH0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA26606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 21:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4NEcjH0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9F31F00A20
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 21:30:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938258;
	bh=DqkbFO5/M2OVIh5UFh8jIzVDGQ7eH3UeuPiD+OOpcZw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=e4NEcjH0njFRVfrdPUc+egMiuCeEHnCRCC09YlJjWIfi8igYpocQ1gI7oBloLk6xL
	 ZAyESxbau3E784MzkYkvDzVeM0hSVOM+gGGKe0UAaQ3+wd6iveaCZ3f8nOdMVbRN4U
	 KIYnN//4yCcN9Dxk8VgsZVYQpWA/lbmtI9E2muFQgg6dKdgutkg6Y5KUfQgi1fVRD3
	 qi4VbxrdRW1ZYzaBkHCi4S/PSIQeAz2nUeTdpRN+c1YXTmX5+xVKi1oKZJUXNEH7/Y
	 6oe5/KqkOE+37zNBDWa6QDaGGEQfl77PF4tI4Ux6ayiXADa3PS9QP7/6pF02SLwKeN
	 8RB9ElolmJUKA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so108961e87.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:30:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFeSt1PcwfZYU9Yktim7/2ELbO81v5YBUfdM8Pnw/uPjNdjW0saMZ/zA7V9nuyhZ785CJYZZzTnHQHc3DKS@vger.kernel.org
X-Gm-Message-State: AB4q+uFSkhDvzy5vaT98cgkTBeUI1EwCIjPye6biWZmiG3Z0J/Q1p90l
	C6zF9mQadK1Y34RoEIiIm2IqO/4thFj04AlBLlPaHp443REMUyLo6ONG98JKInxrhDUB5DhJ2FL
	WBb0Bh4nzCNKebFUOiuGvw/3HKVEJS5k=
X-Received: by 2002:a05:6512:1093:b0:5bf:b74b:3fb8 with SMTP id
 2adb3069b0e04-5c505571ae5mr105775e87.22.1796938257414; Thu, 10 Dec 2026
 13:30:57 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126134508.320700-1-vz@kernel.org> <20261126134508.320700-4-vz@kernel.org>
In-Reply-To: <20261126134508.320700-4-vz@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:30:44 +0100
X-Gmail-Original-Message-ID: <CAD++jL=rP3hMoq5VqJRm4270_KD9HB89dQdVuw=uF-+Rt-0oiw@mail.gmail.com>
X-Gm-Features: Aa3M54qUAMflZ-fMbSVlV5THGiv3-pPXsuT8x9knlurrgsu55k-L-Yb7qpLt4l8
Message-ID: <CAD++jL=rP3hMoq5VqJRm4270_KD9HB89dQdVuw=uF-+Rt-0oiw@mail.gmail.com>
Subject: Re: [PATCH v2 03/10] drm/panel: novatek-nt36672e: Fix the reset GPIO polarity
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang <jesszhan0024@gmail.com>, 
	Ritesh Kumar <quic_riteshk@quicinc.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	dri-devel@lists.freedesktop.org, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 2:45=E2=80=AFPM Vladimir Zapolskiy <vz@kernel.org> =
wrote:

> The RESET_N pin of NT36672E panels is an active low signal, however
> the driver drives the reset GPIO with inverted logical values, thus
> the reset GPIO has to be described as active high in device trees,
> which contradicts the panel hardware as well as the panel-common.yaml
> convention.
>
> Fix the driver to assert the reset GPIO to put the panel into reset,
> and to deassert it to release the panel from reset along with adding
> a gpiolib-of quirk, which enforces the active low polarity of the
> NT36672E panel reset GPIO. With the quirk the reset signal levels
> remain unchanged for dtbs, which describe the reset GPIO as active
> high, and device trees, which describe it as active low, start to work.
>
> To: Linus Walleij <linusw@kernel.org>
> To: Bartosz Golaszewski <brgl@kernel.org>
> Cc: linux-gpio@vger.kernel.org
> Signed-off-by: Vladimir Zapolskiy <vz@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
