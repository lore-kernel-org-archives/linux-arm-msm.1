Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797187380;
	b=rBf1pLkeSLEQoBbmsWgY1j9jdTElnC4QOYL6EgYCMPJX66U2MXuubgzCrDi42C7IYx5A
	 g16toQRQE/OStEvyroCZbFI0oIpk0LDXUz5DsU17JMYAEop54ddJrbY+esf34K3YJE2ia
	 GMU3GK3rFZY+T33VvclIISHJ4aR2+5m8X6kpZe3tEkUlMSyy15XqudgGfW1aKHMy0AY/g
	 0d1EHX/4uWEvvYWBEeDtDbHX3+4106lubwTMbuzGc/117UPJinE4v4Cjsd0OKCrSvHxeo
	 zjxNrjRbA5b5lJWhe3rxjpJrmgcw3z6Hwdyk/O03og0Ty0OFM4Lo8PuPJsaTRYYcLeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797187380;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fBRQVLIw3SCtTsRS1fqiZ+pny1Q0vx4UipYA32gSxBw=;
	b=TclyGdR6Mjy1Deel88+FeZAwOjxXCyAcH2v5K+lnwp5TM6TzCu6k7tzAYM+jWpaYtX58
	 xe4rtEVw69bn6BKTs3Y4fVkW/lqn15lmOQFBV0cZUStpR6LEtMmPJhtYicj/UUu/lGtPI
	 mvQ7pxJGdsRktXSu3S7uVK0Xk2JIPM8/MJPtRK13oxPEAqYft0Lw2rzZCkYhMXL4OTe5g
	 6z2rDZ9iTQwORy48VbMFJXB5rFYNkOtKGtWA9GjWfOD6Skz4PQIoTH4/lUqAhvekQN02y
	 Mvksi0qdZFmj6MLvH2JQJYZ7oKyYtoC+W6yQXpQnjn8N/aQoWNs7GNzubhAW04nn3Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=7x5c6ms6anby5l43iso75i5hca.protonmail2 header.b=Oc0tBHTv;
	arc=none smtp.remote-ip=109.224.244.24
Received: from mail-24424.protonmail.ch (mail-24424.protonmail.ch [109.224.244.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81950606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81950606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=7x5c6ms6anby5l43iso75i5hca.protonmail2 header.b=Oc0tBHTv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=7x5c6ms6anby5l43iso75i5hca.protonmail2; t=1797187376;
	x=1797446576; bh=fBRQVLIw3SCtTsRS1fqiZ+pny1Q0vx4UipYA32gSxBw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Oc0tBHTvNIMc3bp2cRI2ykoZ7t/nB3/rY5yoXOYizIVp+TCn3lalGV8HRbLW9Xkx6
	 SIWWWEbKw6v1E20sxzGvJA5XiVbt2pJW8LnrpZTzfYDh2tiaVNQGgaYY3085ALAsHr
	 INxLq21TWlKE7imWnY7izXc/sIHsKroz1kkic1OjUfNDGZUUJrJoxWjo97TKA84OuC
	 ap9pY+3ZHFf6/Z2HR4w89dvn0gNV4ItiYXNDTpVqLXbFxyoEJR52Mgqcbh46qMBrG6
	 SDNBiL+6JIOH4mwhjFGD4fj3ZHOJ+L3SVNPUlrWNTMBbrfPYO+3AHoIZ+gxA5T5uDG
	 Ks27hhmKzKljg==
Date: Sun, 13 Dec 2026 18:42:52 +0000
To: =?utf-8?Q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
From: Devon Openheim <devopenm@proton.me>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
Message-ID: <V8Q7Hev-AXhjLsLnYFuvcPyXiKTdT2ktDgFEFZ8-rXSVGdfsSq-xEKWbATk2vcK6_yI_HSU94kyCYal0tmxrUAtJjfJZMBcsKUOgtvZV7uU=@proton.me>
In-Reply-To: <f05fb2b4cfa79492b21f20646d368e4a@mainlining.org>
References: <20261212-b4-montana-dts-v2-0-df7648bf1c51@proton.me> <20261212-b4-montana-dts-v2-2-df7648bf1c51@proton.me> <f05fb2b4cfa79492b21f20646d368e4a@mainlining.org>
Feedback-ID: 195534043:user:proton
X-Pm-Message-ID: 7f702147ce73b1bdbd80eece7e2e164355f3087b
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

> +/ {
> +=09model =3D "Motorola Moto G5S (montana)";
> Is this booting without lk2nd, should not be at least qcom,msm-id=20
> necessary?

This boots via lk2nd, which matches the DTB using the standard
compatible string rather than qcom,msm-id / qcom,board-id (same as
other upstream MSM8937/MSM8917 boards like msm8937-xiaomi-land.dts).

> +&usb {
> +=09dr_mode =3D "peripheral";
> +=09usb-role-switch;
> nitpick: one empty line here
> +=09status =3D "okay";

Will add the blank line in v3.

Thanks.
