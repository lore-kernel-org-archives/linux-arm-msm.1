Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562027;
	b=yzmJRwvw6uxOW2baiA7fsjNTMEEcrNyeu9KKQhYvD8yGx/rGTa0sfWTc63zgGTTXD+go
	 hbrt+yHekoTO+HT73UhPqlKjH/EjWeXtuzOhZJgaT0zZCgel01wiSw+41yiDocWS6JtJ/
	 PXn3FVE/1hkrmeSG+wyYF1QXf1KfOwzkEDnVYpxsdctjuXln9Vmpzbmi82KsH40UFG8eG
	 CaRk+Nab2R79kLZ/gKEE8z40OcJ0GxAXkNPp5g6PibS14/CMw49tWvY+2k95vvrlXakLI
	 MEEa5BpcJTT8+3YINp+j+Hb8X5Qozf8CtUFWrMoWiGxUQEJTohy0kuzU3+BEruIwMXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562027;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ga0dSC8x1Cuiw8/7WcRW53Z6hevHMiGQ9uRkOkBi2hc=;
	b=BUBl07n3DW6oEDxP7kaazwAmpz72lz7hisUHiYseE8b8dLDoEsAOA5y1iSfc9MNKvY4z
	 84XNlJtm4uDo3fOEs4bQlw/Nlhyiaij6uyiSq45ej9vtvMzBQiemhhgunMMataekYgTJS
	 3nx/wSMRppxnhlfuVClzTPpoq1NwRjPkpMF0Lz5NRIE7at9YnFrJhOWNTXlYUcFG4YjHy
	 cgSauld9DPYFJRnEUvJ8VUoAu6EjsnvOQPIAlyu4a7snmiYHz8gHJzGOXZmIZ3A0lMT6t
	 4znA9tPKiPmV5UY/RpSoY9TvrVR7Ac4QbFhVpVMX4exLS1t8jq+3PmPD78uyaRUAA3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx3fZsX4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA6B3606A335
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 16:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cx3fZsX4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249DB1F000D9;
	Tue, 29 Dec 2026 16:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562027;
	bh=Ga0dSC8x1Cuiw8/7WcRW53Z6hevHMiGQ9uRkOkBi2hc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Cx3fZsX4wZkGB1GtctXg1Os4KMGXVQr8rMZ19LFYObLTY/4p8eypMjHfy1j+5i8Js
	 4sCktpR42h7FJZJJoXkjK+6zBFR/W66JMRcNn2bmpO/J3u3pTti7ELfe8YTLjWlaTL
	 XFz56ai4DuaQhlwA3tQs9QD3s5T5cF7erlFDcotbr4nYWrG8pZL55VaYq4Aljm6BG8
	 XS00QNKk/mIm1wEpP4sjgqePXDDuxDa7f1+doR/hMj79M7z4dZE88FhXcj3LS05/DN
	 YHDdqL/ucve4WSY9bik60X+mNYFYveZU60xqwWtLOCZBkCLBOP2VyETWmR6O8qTJbG
	 Cz5DdhBaQUDnQ==
Message-ID: <sashiko-outbox-291799@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 04/10] drm/msm: create the display connectors from
 common code
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-drm-msm-bridge-connectors-v2-4-24c961ad07cc@oss.qualcomm.com>
References: <20261229-drm-msm-bridge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com>
 <20261229-drm-msm-bridge-connectors-v2-4-24c961ad07cc@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:33:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] drm/msm: commit message cites removed ->hw_init() instead of
  kms_init()
- [Low] drm/msm: msm_kms_init_connectors() passes NULL encoder for
  unhandled MDP4 DSI1
--

commit 7b19b78c4c9b5e625c147baefaea050553307d9b
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/msm: create the display connectors from common code

This commit moves the msm_dsi_modeset_init(), msm_dp_modeset_init(), and
msm_hdmi_modeset_init() calls out of the mdp4, mdp5, and dpu1 backends
into a common msm_kms_init_connectors() helper in msm_kms.c, having each
backend record its created encoders in struct msm_kms.

> the msm_*_modeset_init() dispatch into a common msm_kms_init_connectors()
> called from msm_drm_kms_init() after the backend's ->hw_init(), where the

[Severity: Low]
Should this say ->kms_init() instead of ->hw_init()?  struct msm_kms_funcs
has no ->hw_init() callback, and msm_drm_kms_init() calls priv->kms_init()
right before msm_kms_init_connectors(), matching the comment above
msm_kms_init_connectors().

[ ... ]

> diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
> index 9fa770db7a480..58898f23a0005 100644
> --- a/drivers/gpu/drm/msm/msm_kms.c
> +++ b/drivers/gpu/drm/msm/msm_kms.c
> @@ -262,6 +262,57 @@ void msm_drm_kms_uninit(struct device *dev)
>  		kms->funcs->destroy(kms);
>  }
> =20
> +/*
> + * Set up the bridges and connectors for the display sub-blocks, using t=
he
> + * encoders the backend created in ->kms_init().
> + */
> +static int msm_kms_init_connectors(struct drm_device *ddev)
> +{
> +	struct msm_drm_private *priv =3D ddev->dev_private;
> +	struct msm_kms *kms =3D priv->kms;
> +	int i, ret;
> +
> +	/*
> +	 * The second link of a bonded DSI pair shares the first link's encoder
> +	 * and creates no connector of its own; msm_dsi_modeset_init() handles
> +	 * that internally, so it needs no special-casing here.
> +	 */
> +	for (i =3D 0; i < ARRAY_SIZE(kms->dsi); i++) {
> +		if (!kms->dsi[i])
> +			continue;
> +
> +		ret =3D msm_dsi_modeset_init(kms->dsi[i], ddev, kms->dsi_encoder[i]);
> +		if (ret) {
> +			DRM_DEV_ERROR(ddev->dev,
> +				      "modeset_init failed for dsi[%d]: %d\n", i, ret);
> +			return ret;
> +		}
> +	}

[Severity: Low]
Can this pass a NULL encoder to msm_dsi_modeset_init() for a non-bonded
DSI1 controller on MDP4?

On APQ8064, qcom-apq8064.dtsi defines dsi1 and apq8064_dsi_cfg maps it to
DSI ID 1, so a board DT enabling dsi1 populates kms->dsi[1], while
mdp4_modeset_init_intf() only handles dsi_id =3D 0 and leaves
kms->dsi_encoder[1] as NULL.

Previously MDP4 ignored kms->dsi[1], whereas now msm_dsi_modeset_init() ->
msm_dsi_manager_connector_init() -> drm_bridge_attach() returns -EINVAL
and aborts msm_drm_kms_init(), breaking working outputs as well.

If _dpu_kms_initialize_dsi() also recorded priv->kms->dsi_encoder[other] =3D
encoder for bonded pairs, this loop could skip entries with a NULL
encoder.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-drm-msm-br=
idge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com?part=3D4
