Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798769271;
	b=EN9+0PMZ6Kx/CB8/I1hz8/bQdjG/udkHgjiYS2Uwb4DEgLF2JB4wd+LvyFsTokPSrJ7q
	 csB3I6o6W46P/OpuaJguFuNBUF7TqU5poxcTlgEMB1FuynOD/Ipql+vhPIGMkqoYkX05n
	 D8ltApvKUBM00E+2V0iKS+zn4Dex9bmsQNg3GVh6SP+Ej7e2BaG1UN2vrJrXhR7IFrvF4
	 rcXSaWYMAJIBySnRZ2wFMu1/5GxXNChXE4nQndN9cPyprWr3CQznGewmSKdfKCoLBnEnx
	 ldYZuN2otVbvwoJcfJm26yBa6JAaBT0jh2BL2Mlzp5BKUL+/W+Zjudufc1qD6M/5BCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ijzqg6kw5IJPbLTFj3JSZhUH/yxt+gK2E6RGZDxRwcc=;
	b=sqs8eunWUT7Ut635DH7mIwgC1OYekIhm4u3KEVmOyXok4V/oUJgo0WKyWdHoVVEGou4D
	 z5dtXufFPNQ800UeHGu3p6j/nH4HrztvVHHfljwaU2ShFMpqL8FOIk3h4nYoKjtT/VCej
	 yY1nBwVgf8S1IkTZkK8kWR8wK4OjjpEvXiIqsanl+QPRgjCdW8OzocHcD6+MjdV3RlMEo
	 eb1ofJAZxqsif4+Bw+zucTdQZLh9f0dnqGphz7bR1+KOEo3MQND7rDNCgS4oiWDuO2OG5
	 5QGfTs8riTOUaT5sA1GGu0+qxxpZzu9RMEY3aOGwO8s6ZtHktHDmUSnVmo3oPnsSVMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrUL7txt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5426606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 02:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lrUL7txt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401A01F000C4;
	Fri,  1 Jan 2027 02:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798769271;
	bh=Ijzqg6kw5IJPbLTFj3JSZhUH/yxt+gK2E6RGZDxRwcc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lrUL7txtxqXGTCrv0hWGTWVvWN+oGCzBARmXpYgOPxptvj98oKAedGhnj5BYeDd9F
	 oqGaDYYF5PsCZW9+MEba2o1Z9gFn62Uc2wNfW7ePT2SZQM2q/Cc1j6qqLHajewkvBs
	 HVr1yVqvyfeXaC9PYv8SD0RBytuaRKQe9ftWV5USWkkN3x2DPzNsS7+EcgRJDLMWc7
	 r/mGrhwKxhIEUxzi4pKkTlgM0CYNG2/Kb4kQX4RHg9ClVZBZnq8enJVYcFkt50Syr0
	 N/fcGs3pag5oYapgl4qcWIkA6NMoaf5gGCWqWXcfBTSldvbCEilN3Leg6s49L24Hz2
	 IYnF+XcGk/hQg==
Message-ID: <sashiko-outbox-294453@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] accel/qaic: record BO metadata only after prepare
 succeeds
Reply-To: sashiko-reviews@lists.linux.dev
To: 15515732093@163.com
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
In-Reply-To: <179876868887.6329.422235625523487865.prepare.e2622a1b9161740f@163.com>
References: <179876868887.6329.422235625523487865.prepare.e2622a1b9161740f@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 02:07:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] accel/qaic: pasted mbox headers in commit body and Author/SoB
  mismatch
--

commit 571ce52c2d9c5d83291e5a721f945399fcdfeac6
Author: 15515732093@163.com <15515732093@163.com>

> accel/qaic: record BO metadata only after prepare succeeds
>
> From Hao Liu <15515732093@163.com> Fri Jan  1 00:00:00 2027
> From: Hao Liu <15515732093@163.com>
> Date: Fri, 1 Jan 2027 00:00:00 +0000
> Subject: [PATCH] accel/qaic: record BO metadata only after prepare succee=
ds
>
> If qaic_prepare_bo() fails, it still records the BO direction, DBC, and
> slice count. The attach ioctl returns before setting bo->sliced, so
> the metadata does not match the BO state. Consumers reject unsliced
> BOs. Record the metadata only after the BO mapping succeeds.
>
> Fixes: 76d42aa951ae ("accel/qaic: Update BO metadata in a central locatio=
n")
> Signed-off-by: Hao Liu <15515732093@163.com>

[Severity: Low]
The commit body starts with pasted mbox and email headers, and the commit
Author is recorded as 15515732093@163.com instead of Hao Liu, mismatching
the Signed-off-by line.

Because the mbox "From " line precedes the in-body "From:" header, git am
leaves all four lines in the changelog and keeps the email address as the
Author name.  Resending without the pasted mbox headers (keeping only an
in-body "From:" line first if needed) will fix both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179876868887.6329.4=
22235625523487865.prepare.e2622a1b9161740f@163.com?part=3D1
