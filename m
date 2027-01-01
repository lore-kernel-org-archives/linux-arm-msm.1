Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821413;
	b=Uhw1Z8gcOwplfXXV56C6QwJ28rnuI6nHlo2b/o6UYV4SGiZuqt6joHBeO9prC5nHrUVh
	 XfTF46bRh00fK/E84TOcdoXnXKSfGTTj9rA25JmpBOqJ0A5soIdR6bt3cIghfx+6skAB7
	 +QSbndcqfDA2pDyv1hmLOSMP1Vc5qWqBkclpUALjzOJ28qvFXhLTQfnCCndQQVwh4Q2pK
	 BK+C2VgJLdWO3s/orKtLOXBkVd3zBLM9Ta8BQlHIWU+d2JKiLFCjohrriZb8Ulq09cDMe
	 dKEe6DQ3pCi++eoa6GI1Rrg6R9TrlP8WLQa4G4l0VFU4uEbOnrcPILE+2Ag2vd39VrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=QGM56Y/AuLWHwX258MAwzJr7P1ICrB2dlbqytIjkLh0=;
	b=yuoVdjFt6PY7KTQ3TjkpsnAz+jO7r/kaDowq26gdPLaZrLYrQXpimyDgYhSEy/Aj4Dlk
	 Cp0S2gdBK/9fzrDVsqrofcU2E/co54NmN0RZyzMAl0ul+PaE8QL8AcvyZeleWCk/DhIpZ
	 AvojvzimAhaitos3mnfoGbskMwOPna2Cy8zXoP2zu4uUyuswvRkxb+4Vn8K3IpGi64fI1
	 9LMsBoeSQXqPLRdXIyXrz3KicqTGWhVsFwvQ9CZr6CnkCN5O3yb0YUDqTkKe4zadry/8d
	 MDdOnMx/XJCaZ8+s/Owy3KfR24xZOunc3BUjWHQeNtxbiNP56p/uy5kzUjv6biWHTPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqXy2jLI;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59549606A684
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 16:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59549606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HqXy2jLI
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so5784852f8f.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 08:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821412; x=1799426212; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QGM56Y/AuLWHwX258MAwzJr7P1ICrB2dlbqytIjkLh0=;
        b=HqXy2jLIjS3kDMsiqnldq8FjdxbQ4q/9xpoowrCoRK3OrMiu9q0NCvKJQddsAaJvyd
         uNDcR/IIeOFbqX2GhWJEpTddZ+5CvxHcDZAR/maNLO7ivqJRkgaeBKHBBGhPOEbqURKj
         ARHV5AezFu5OgDyTTvtuDFMq1e0Rn80SK5NgIFCppYo/PuwoJHtmIpsUjV0L30bX1bIc
         6FVExELCZUWLL3hL+bnZ59LR4/PDdw/d7k2Qo4mV3driuOI2KlnwJO6zjnq74FW7Ls25
         r1n3w+ybgQLvwzS8k9KgMnoRidhwRYx74wTj2AViDu4DlLPwr9wMNh4tArmwzVHXnCq8
         eYiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821412; x=1799426212;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QGM56Y/AuLWHwX258MAwzJr7P1ICrB2dlbqytIjkLh0=;
        b=ePnDOnsoBnE3r3yagihbpI78itg18VwiQW9uqMlrWFOgFVYHINYOz/ic9+6+R8x8D2
         +1Y2Klyph2H7YwACwhELq+RNjpucZx4Hzd+1mc9ILtl4RXJAikcM3yC+UVorc7Tj3hU/
         J9J3jYWhw4r9zQ7fZdbf+NbidfUQGAs7bQYFLRep9vTIrGWTREcxOp9dVb5xXbLsquf7
         LG5yLse9VbDjDOtmVFKM/KbH5Bl1+U9R+PO4783YGGuwNfBSsFHNG2yYV5+OqRkppAym
         BiokYE4LEmMPdHYbcazSheu6af+f/TAWFnm8BgVpzRwm4q2Vq/cre7KnSz0J+8FGQskV
         z3nA==
X-Forwarded-Encrypted: i=1; AL+hErHQFVnA45W/o40q5ANqAJtnjaSJ+3UqeROvpgK3J8uJ/uQipD2k8cz8KrqQsGkAbMvU3Amr5SxTlVz4VJxa@vger.kernel.org
X-Gm-Message-State: AB4q+uE4K3ligXU5mZkowy8os5KLkM2LK697MfuTVMfH20cIocmx7lQj
	HdE8SG85/QOUr3E1jgSWvXdvk54urOWd2ilR//u4lnF6CW//GxgKw2SJ
X-Gm-Gg: AZFdTZfmcTkNfjpH1Io8HB7hQvwRoD29qLBZOdZqb5XZ+ol1a+hSYJ70vi3pXdRSNd2
	SYxHnDbPXYSMC9FFSMk4LBz5aKSEoJloYwpjIYuzIBiL2YSH4Et2wkArSwEizTe7BWHMbQmsjCc
	HoE43VSd5CGPhBxWkrB0dF+4WtQk6YNyp812VPtbC6bVOQ2lKwIiOVxR4hwlsmKhIaSa/aIATup
	K4Uce1oCJqUlx4wIOKxIYePaGl9wP+t5SfB22RNqfvsco9Hz9K4BuPNnnotmO96NnaSgugIAwXE
	bJoAfws8u6y+QV0WmSXSbXfy3cn7EPNkC6+xDsnqF4zS4Zz8f+ufk8bjGfeLdME1XeqjzifJgKj
	QbBhxroTAitCYU3YHhnauRaV7U22hABkv0xPpf3fw7oLR4sKLCWP903cNAZUQvAnaVEYaGLjT0N
	8f4TW97sV0nwSa0OQ6r0ydOqjCCMN+sCiicAep8Ev/aJvDl3l8bbtCEzwjPMU1/xvIO+bKe5Z2/
	fpxZ3fZ8fShG+cE1XD4ygcj96XzXtQQckMJ8lEQ58ebf/QVTWajRK4i8FkMKKOI0LFdOvabX5cB
	CgiNKQ7KltAzH/1TUSufLWd1Sc6WXAtwSpVTm+NiO6rVqSkcyS8AiITYuwvEU2fkELycApKl6Ub
	08NTjB8eDZXMfHnoe0UG6Wlv6De8gioCmXM0vZg==
X-Received: by 2002:a5d:5887:0:b0:4f1:5df5:4fa9 with SMTP id ffacd0b85a97d-4f15df55293mr35922039f8f.13.1798821411392;
        Fri, 01 Jan 2027 08:36:51 -0800 (PST)
Received: from [192.168.1.11] (a109-51-194-97.cpe.netcabo.pt. [109.51.194.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm58026461f8f.28.2027.01.01.08.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:36:50 -0800 (PST)
Message-ID: <d20d46776a750eb0e5361a7d346bd8a9f9aa980b.camel@gmail.com>
Subject: Re: [PATCH 1/4] dt-bindings: display: panel: Add Samsung S6E3FA3
 and S6E3FA5
From: Vladlen Grachev <webholt@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Jessica Zhang	
 <jesszhan0024@gmail.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>,  Conor Dooley <conor+dt@kernel.org>, Bjorn
 Andersson <andersson@kernel.org>, Konrad Dybcio	 <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, 	dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, 	linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
Date: Fri, 01 Jan 2027 16:36:48 +0000
In-Reply-To: <20261231-conscious-quail-of-artistry-44f82d@quoll>
References: <20261230-op3t-panel-v1-0-86800fa5ea80@gmail.com>
	 <20261230-op3t-panel-v1-1-86800fa5ea80@gmail.com>
	 <20261231-conscious-quail-of-artistry-44f82d@quoll>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-31 at 11:36 +0100, Krzysztof Kozlowski wrote:
> On Wed, Dec 30, 2026 at 07:50:17PM +0000, Vladlen Grachev wrote:
> > +properties:
> > +=C2=A0 compatible:
> > +=C2=A0=C2=A0=C2=A0 enum:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - samsung,s6e3fa3
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - samsung,s6e3fa5
>=20
> Missing actual panel compatible.

The panel model names are not known. Would names based on the phones
be fine, like samsung,s6e3fa3-oneplus3 and samsung,s6e3fa5-oneplus3t?

> > +required:
> > +=C2=A0 - compatible
> > +=C2=A0 - reg
> > +=C2=A0 - vddio-supply
> > +=C2=A0 - vdda-supply
> > +=C2=A0 - enable-gpios
> > +=C2=A0 - reset-gpios
> > +=C2=A0 - port
>=20
> port should not be required, if this is DSI only.

Will drop it in v2.

Thanks,
Vladlen
