Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798874657;
	b=5ZDIbXtRk+jWZ7WSEYBNuOwINb4AelGO/GAPesIvaM/3vEucv004gZ7PEU7nGCktVImQ
	 b/7Pzvfz9boNcqCvcEVv4t7e+IKRJbT8jp07dca9K1Sip8QErya6a1tf6EmyIcywvHCH+
	 iGLSWf9ND+g3aro+c5YqdGeEetMWFaG4tRZ7apmbOo/4+r5PWGMX7huXcXpA5DPOOdiId
	 swy0Li8RWTOagQ7dNQSJqGNLF9wnGg7eNBXofSgFcHQi3aj8/CH5B6p0MbLaVEx34X2Js
	 XgdpHStTvEkFbLf7k3g39TMJfugbe40ZA/lAT9zFRePE8Bt4rGeoSkkssFAEFjtSaCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798874657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jXGh4GBQHIkO/Omg+tsSLQK8S7BYNRtBmEQEVtWxChI=;
	b=ZoDpfPiyYtPS+q+b67YEn5xg0j4XFp6fSfAiUkla0DnpteoEBpyHtxFm/9VqoTrtJLXs
	 aqzYdfUAg23dh9F5ORI4eAEkVDJxQEZ28yTCceMQ64S7NkIGSb9UGFipAigXUj5HKQgw3
	 Va116rX9yea/XtLCE5HfetHWRIiaWse9Z/PHZEJyIcmn3TrEi9CB/Lw1qouIOmOKcAu7M
	 olNtiuyD3EfYL8T95NodjfBrw7DrTLs3scnG0zHtuhN+mWt1Va3mtT2HAYYEp5+Ev6tZx
	 HRTBPyBS4DUVvuHkkNjwsYQOrD3S3NNOejRdJttgIYBOt50Q3a+ScNozkr/OII2GWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQwhX0iF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933A8606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 07:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQwhX0iF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D7D01F000CA;
	Sat,  2 Jan 2027 07:24:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798874657;
	bh=jXGh4GBQHIkO/Omg+tsSLQK8S7BYNRtBmEQEVtWxChI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hQwhX0iFiFM6G+hIHryVr47ME6k1OcndSauCUZS7wE9MKpY/JAOU5HBAU/U1A9lsW
	 jZNbRxbT5OJ8w9PjU2Un7nhxkY9aEEwaveWJJINwpyD1/SVoMFidYq4QXL4QqYqTLc
	 IrdUFzh/XAUs7ylIIG2BBb/NakKPblFdeKR4aViPAV5HltFtSpFZOfAah39QzMNN5f
	 ApKg3b+wB+ohk7jZSMrBE1iHW5xXfY/vl3WVniKS5fz38yCrXHv/RnDXXvAVG5/23q
	 ckhE9Ijt/WAdNJl6Q98g5ElXRZ9q/Mv0wcL80Cx2CxpIZSUZzia83rGNziNXjCJbN7
	 68u79Cmb/BD8g==
Message-ID: <sashiko-outbox-295234@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v18 1/6] power: Extend power_on_reason.h for upcoming
 PSCRR framework
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faruque Ansari" <faruque.ansari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20270102-pscrr-framework-v18-1-51cecce4faf5@oss.qualcomm.com>
References: <20270102-pscrr-framework-v18-0-51cecce4faf5@oss.qualcomm.com>
 <20270102-pscrr-framework-v18-1-51cecce4faf5@oss.qualcomm.com>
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
Date: Sat, 02 Jan 2027 07:24:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] power: patch revision changelog committed after Signed-off-by
  trailer block
--

commit 65a9e6f701a9e8df65f431d15ff74c75be72051a
Author: Faruque Ansari <faruque.ansari@oss.qualcomm.com>

> power: Extend power_on_reason.h for upcoming PSCRR framework
>
> Prepare for the introduction of the Power State Change Reason Recorder
> (PSCRR) framework by expanding the power_on_reason.h header. This
> extension includes new power-on reasons:
> - POWER_ON_REASON_OVER_CURRENT for over-current conditions.
> - POWER_ON_REASON_REGULATOR_FAILURE for regulator failures.
> - POWER_ON_REASON_OVER_TEMPERATURE for over temperature situations.
> - POWER_ON_REASON_EC_PANIC for EC panics.
> - POWER_ON_REASON_EXTERNAL for an external reset source.
>
> Co-developed-by: Oleksij Rempel <o.rempel@pengutronix.de>
> Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
> Reviewed-by: Sebastian Reichel <sebastian.reichel@collabora.com>
> Reviewed-by: Matti Vaittinen <mazziesaccount@gmail.com>
> Reviewed-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
> Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
>
> changes v12:
> - add POWER_ON_REASON_EXTERNAL
> changes v10:
> - add Reviewed-by: Sebastian Reichel ...
> changes v6:
> - add POWER_ON_REASON_EC_PANIC
> - s/POWER_ON_REASON_OVERTEMPERATURE/POWER_ON_REASON_OVER_TEMPERATURE

[Severity: Low]
Should the patch revision changelog (changes v12, v10, v6) be moved below
the --- separator?  Leaving it in the commit message after the
Signed-off-by trailer block puts transient mailing-list notes into the
permanent git history and breaks canonical git trailer parsing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-pscrr-fram=
ework-v18-0-51cecce4faf5@oss.qualcomm.com?part=3D1
