Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275083;
	b=l3pbI3J0oSeZbSHFVXal48ScIldHWRnI13HC7j2wr46LcLdbkH1HK01oIdotBQuSDylw
	 +XJNB0Ro0CnoFSKMK+zAQ7loy1zTYTSXuxtIWgOHApprZwb57H04HhY49ahXcXwEBmWSo
	 jorh92YCf0MYZZ03a8g0zIqGl7jl6jK6kELTYOp2RcUZfOyc4a8FCPbLD+osJDMy989XW
	 CX5z6YjOOvqv9dOfEtWO4EFhLBAIg2ikzlgfz/cHnUeBS8EXR5KKeu4d4Hkxz5VUiepQz
	 6qcvDHXsIHnWjK/5mW4DeEmEKeDXugXMhlbi6pFCkRNF7og8kdSADHcmpxHgOCgMh6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275083;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q1B93bp5027WYUbU5rvdFV+evhJrqHO1xVx7syorGyw=;
	b=fgSU45iNsxhXBdWsLvMKkZTn/l3vI+YbEI52ARmPsb1HnU/DBw6zZZMrYbxC+NEKoAZj
	 sEG0koTNiaBbZqFlrrf5xDjOH87DySW8iglLExK/+7BOIGQPH0wKdg5j6MNc/8s4n4eHk
	 N80eirlMSWRpRJkaxX7R7O6G2pLA1U2yM8X/K4078tSRf2f9hsFnCrcCMqdqbF+mvEgR6
	 idWs9H9ER9k246VXtpGaTYVoJBY6OHLpPjxW6jodZdR7rBvw3rRie38FAm63FMMAGfNdd
	 prnJds0FSKXWJrrQNI5rJxJdNfXFJyM6Nl1UEH/5uZ/XovLz5xi0oMjh3nVz3FesvnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kEvo/JWc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF87C606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 19:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEvo/JWc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550181F0156D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 19:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797275083;
	bh=Q1B93bp5027WYUbU5rvdFV+evhJrqHO1xVx7syorGyw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kEvo/JWcDJwCeWW82/gWvKDi9TxVAIm0cbT3b7RSwit/02wubWe/d+NAgQ+mLCfab
	 M8g3haBelMpxh6OdVujeHQ0AEIZTEVI8zyOxXHR+dX5J0qTq7RnDt7ssM0fcTBbRCP
	 o9f0cAWAF2D+IRtkdOrDH3eU92898ZXX4hK7SR2e5tIWGdl0VkmPbmFPfKf3vnjYks
	 Qbj+H1Bat6x4tXQNBN+CP8bJ33Qs3luGjXgY56NtaSpWZHwSxEtd1erpU3Zz6UzINT
	 iHmHya8uF2N6X0OyEYnrYVxAqoYt1lz9Iz3wIjBPiE9MMHdf8WhFYB0XkcFrpHbqUO
	 QK83evulK3SYQ==
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6c507d540a1so2031262a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:04:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGaa7/kF/zZ14ULaJF75519TxdRpwmRw4IqWEQQtlK6MmdxTs2umEOWK7ybPIlKyFO0KhQITceW2i+12Cn8@vger.kernel.org
X-Gm-Message-State: AB4q+uFtRvLHjQCKkIZd09irUK9QZ7JKg3AS/kxKO3GUiog8muwBfB+t
	pc+l8vQR948q2N4eIXOrQtc3tZOuD7xT8GBtOvRHkj8bpNy/nnFbiGE6kp1YVtT1MSQlwiMls82
	qtlL28TihZ3ZPy+O9CYk9PSX6dnNJtg==
X-Received: by 2002:a05:6402:2114:b0:6b6:efc4:9eb2 with SMTP id
 4fb4d7f45d1cf-6c3bf5389d3mr4091184a12.0.1797275081997; Mon, 14 Dec 2026
 11:04:41 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
In-Reply-To: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
From: Rob Herring <robh@kernel.org>
Date: Mon, 14 Dec 2026 13:04:27 -0600
X-Gmail-Original-Message-ID: <CAL_JsqJu2502NnwKiYV4qNkuJp99Nio9C96R9KZGVP-iWKS82g@mail.gmail.com>
X-Gm-Features: Aa3M54oK1CyDF891Z4Jb8mJY7tEomfeAvbH2ZV1TnlG36b-LYIkysZ9RDBFYqcA
Message-ID: <CAL_JsqJu2502NnwKiYV4qNkuJp99Nio9C96R9KZGVP-iWKS82g@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: usb: cypress,cypd4226: Allow pinctrl properties
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>, 
	Akash Kumar <akash.kumar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
	Conor Dooley <conor.dooley@microchip.com>, linux-usb@vger.kernel.org, 
	devicetree@vger.kernel.org, kernel test robot <lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:32=E2=80=AFPM Bjorn Andersson
<bjorn.andersson@oss.qualcomm.com> wrote:
>
> The CYPD4226 binding forbids pinctrl properties, causing dtbs_check
> to report "False schema does not allow" for the Arduino Monza
> controller node. That node uses its default pinctrl state to
> configure the host interrupt GPIO.
>
> Drop the CYPD4226-specific prohibitions and the explicit pinctrl
> declarations. Let the generic pinctrl consumer schema validate these
> properties for all three compatibles.
>
> Fixes: a11d61551ae9 ("dt-bindings: usb: cypress,cypd4226: Add cypd6129/cy=
pd6229 support")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/r/202610151448.T0qpz4x8-lkp@intel.com/
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml | 12 -------=
-----
>  1 file changed, 12 deletions(-)

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
