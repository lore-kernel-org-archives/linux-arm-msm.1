Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749765;
	b=Kyh7pONRmirhtif1e6uMGhn6DbhUVhmhhw9iy1I5csXgRMeqFIv6wJe7xLhEpZgD6SZ1
	 oW66Q7W8Q8/JMyApl5NxCtJ0UMUrYB28hi84mcinBEGQhebahMqyt1VGzYVCNXOB7gB5j
	 qLJjWytFA04ZdnDk1rA2+qoT+9Vw0+7Ca4sYGwkXhK8+Hl/jqPcze1o0Y9YDAS1tAZtz4
	 0wEM8vOyKktI+sh5CSRDac21Y/s55HwEqZxPMBtBZny8K3cRgytrmHcTereb7gEEJ+l/z
	 stfozQt3wcHMtlTncnR9i5p9mkoOJKaoo9YU89pzANrr/3Gj+Q5b+77pzB+rtu7nPSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XE5W/6te+x3bKpn9qC9SY594Hyg0eWeEjqKt5AyX9Ao=;
	b=mAvPl8lYoIY+mZ+Pb1OwCUcltstfLgAGMn9pv//oxd55FYvuYpOqo12qOXKEMXqYOR7h
	 3Oh3um9+xbtZKAuKql8414rLJKWuUZ9eUVhSAADmcb13yTsJM28pL5e0h8XAY4eGF/iSg
	 k9yaQFLpNq4A82cVadB1qCtWYAWAMnMMrVbH9+fMd82yAdZoA6B34tL7ewWkqX59ajXbn
	 QuYjkuCj9BuAvJoqTSKeZNs+bMKf0T8TmRmcOLgWLGzafPLNgjCroj6HJGYtumiLfvLSw
	 8WT7v2NMIDI+CkTRID3N4boLYyoXlnGW2nSoXt+XXt7GUaXE7D7KXUvKa3muahRtfrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3myOS5B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B40606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 20:42:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3myOS5B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 975C51F000C4;
	Thu, 31 Dec 2026 20:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798749764;
	bh=XE5W/6te+x3bKpn9qC9SY594Hyg0eWeEjqKt5AyX9Ao=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V3myOS5Bcb+67prU5vW1Ce6mJiMNUkLvp3CLacPjkCvaSMAR3YQNUS4QD+dGkO5vv
	 D6O75MEhyElzEzq4rDKyJZQyv2RSMUXC98bECDN7nids5eomG/6KbMK4tuRMOJwvWR
	 k5mEJtzlQIjyWflH6kM4biaqGv7X8mGyR1Qw2aiQ2dK+64qEPiUTvQ0K8B5QgrdD/S
	 bsGYQZKj8T2WXkQy3NBQUBILp1TMXDd19F+nPYNBTlI4OwmnoDPpU7CpQvH+EZmzsl
	 i0yJ2fzkVitf/QRnow6WpKLHZVbQRg6Gc8yQJox/BZihLtWJhZwb8u4jSZNUaSoVe1
	 ymQ+BWVYQQaYw==
Message-ID: <sashiko-outbox-294255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] drm/msm/hdmi: free the IRQ on unbind
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuansheng Yang" <0xbeac@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261231203115.3228281-1-0xbeac@gmail.com>
References: <20261231203115.3228281-1-0xbeac@gmail.com>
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
Date: Thu, 31 Dec 2026 20:42:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/hdmi: wrong hdmi->dev guard triggers devm_free_irq()
  WARN_ON
- [Low] drm/msm/hdmi: commit message misstates sub-device removal IRQ
  lifetime
--

commit 71937db7bece809ba94ce23c38d34177233b9759
Author: Yuansheng Yang <0xbeac@gmail.com>

drm/msm/hdmi: free the IRQ on unbind

This commit frees the HDMI IRQ in msm_hdmi_unbind() before calling
msm_hdmi_destroy() so the IRQ cannot fire during HDMI teardown.

> The HDMI IRQ is registered against the aggregate DRM device during
> component bind, but msm_hdmi_unbind() destroys the workqueue and I2C
> adapter while the IRQ can still fire, and sub-device removal can free
> the hdmi structure with the IRQ still requested.

[Severity: Low]
Is the claim about sub-device removal freeing struct hdmi with the IRQ
still requested accurate?

On sub-device removal, msm_hdmi_dev_remove() calls component_del(), which
runs devres_release_group() on the aggregate device before returning.
The IRQ is therefore already freed before driver core frees struct hdmi;
the actual window is msm_hdmi_destroy() running before that release.

> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/h=
dmi.c
> index 6c41d064b440a..c4767149d2910 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
> @@ -252,9 +252,12 @@ static void msm_hdmi_unbind(struct device *dev, stru=
ct device *master,
>  		void *data)
>  {
>  	struct msm_drm_private *priv =3D msm_drm_get_priv(master);
> +	struct hdmi *hdmi =3D priv->kms->hdmi;
> =20
> -	if (priv->kms->hdmi) {
> -		msm_hdmi_destroy(priv->kms->hdmi);
> +	if (hdmi) {
> +		if (hdmi->dev)
> +			devm_free_irq(master, hdmi->irq, hdmi);
> +		msm_hdmi_destroy(hdmi);
>  		priv->kms->hdmi =3D NULL;
>  	}
>  }

[Severity: Medium]
Can devm_free_irq() trigger a WARN_ON() here when the IRQ was never
registered?

msm_hdmi_modeset_init() sets hdmi->dev before bridge/connector setup and
devm_request_irq(), and its fail path leaves hdmi->dev non-NULL.  If any
of those fail, msm_drm_init() unwinds via component_unbind_all() ->
msm_hdmi_unbind(), hitting WARN_ON(devres_release(...)) in devm_free_irq().

Because struct hdmi persists across unbind and hdmi->dev is never cleared,
a subsequent bind that fails before devm_request_irq() hits the same
warning.  Tracking IRQ registration with a dedicated flag set only after
devm_request_irq() succeeds and cleared when freed would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231203115.3228=
281-1-0xbeac@gmail.com?part=3D1
