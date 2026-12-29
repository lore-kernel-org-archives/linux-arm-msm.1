Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561547;
	b=zc/58DucOg3P+BV8gcN6mnC3+0mqJfxhWbADNEGU/S8CQvuuXW/a6lCKyb3zDEjdq7qJ
	 jy4iQ+UAKkiC6GV5UBbzKdn+0LqlsAhJZRfXArABymad6u+Ab0E/GAg9EUlSktoklRe//
	 7NPx4NH/WZspcKPCfOfe+d/KoRFKE3TWU3X9Ns6nzpc/gnATLILf4GE8Vdc7D9gEDIoqw
	 WvESiseWtGXPBr3ldGri7UFiTbjyw2UZO/EzhsB06vi/bCJMTBB2FagX6EW3wDS8Ouh1q
	 WmWhyKoCTkXCrttKaWMY4WeFaQakZ53cjESEfysXQWULuR1AlrTsVHJDtokFe/FeMIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561547;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tr1Er6o7Kt/jsZdSWiyEOvnK1WDEemYUcAUNMZVMGK0=;
	b=2V3SUPcd6uIr0Q4LoB9x1DJ1BnKpOOMYtp2cQ0NYOnE73LAivcmKTgaaTExU3i8xsyP4
	 WkjzU46E/rHDpdIsEnnPSmoiuhiqewFum/V672sn+3Jb7fw225czKPITMRPwT07Y7DyB0
	 43yW1uuW8ZMjiYWOwv626bClVcHNrNst/gMZiUa0SqLTmE2OKjOjKFpiSJ95RzIca4xQk
	 7xvjg1DMZChYEkAbgwY3YTVZPrbfj1FYBkjTM7bk3kIwZLaSAr1WObMWpjk8mMPcm7+l3
	 twNYZspsx52e2iZ6SGezXwEpFlebnyqpg7wriF2hDul8wiF7mOaBGV/Ua3aiMxXdoeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXvvqFih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6EED606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 16:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXvvqFih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 620241F000D9;
	Tue, 29 Dec 2026 16:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798561546;
	bh=tr1Er6o7Kt/jsZdSWiyEOvnK1WDEemYUcAUNMZVMGK0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QXvvqFihdiwO7jgcED8MOTkvoUPFJAtePgg+w36OKQ/JAigx5+g5f7UTv0FJ3q2ez
	 IiEcFeN7/JsCBuWH0ymGdH0u/+J2YOnW6DZzXLP9dgqsUcl7UZUKXQ9hAvS1lqWaYA
	 VFM7hN5sc0JqWQ+qDOulUVaqZ03tVubJxRbhHIP/ARK330qkZLhAQv1PpRINs23pv5
	 RXZ5/VsTq11MC0+wZEAX4+kOZbMkSoagbpNd8/aj+g5hXCxAD1+Nd+ig5w4B410QyY
	 HG68Av5nqpY63RZ6hRGwm+cQQcDm0Rg4k9DBAHjG6fOU+Qucy7a6uIlK+Fty5DeXH3
	 X3eywg5XVCAIQ==
Message-ID: <sashiko-outbox-291766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 02/10] drm/bridge-connector: attach the DP
 subconnector property
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261229-drm-msm-bridge-connectors-v2-2-24c961ad07cc@oss.qualcomm.com>
References: <20261229-drm-msm-bridge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com>
 <20261229-drm-msm-bridge-connectors-v2-2-24c961ad07cc@oss.qualcomm.com>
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
Date: Tue, 29 Dec 2026 16:25:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/msm/dp: NULL deref in drm_object_property_set_value() on
  non-DP bridges
- [Medium] drm/bridge-connector: Acer Aspire 1 loses DP subconnector due
  to USB type
--

commit 14b9bdc6528704d99b5ba926cf5e484c7cc9b264
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

drm/bridge-connector: attach the DP subconnector property

This commit attaches the DP subconnector property in
drm_bridge_connector_init() when connector_type is
DRM_MODE_CONNECTOR_DisplayPort, and removes the open-coded attachment from
msm_dp_drm_connector_init().

> diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu=
/drm/display/drm_bridge_connector.c
> index a30938ec1a3e7..e2f7f7733e968 100644
> --- a/drivers/gpu/drm/display/drm_bridge_connector.c
> +++ b/drivers/gpu/drm/display/drm_bridge_connector.c
> @@ -1148,6 +1148,10 @@ struct drm_connector *drm_bridge_connector_init(st=
ruct drm_device *drm,
>  	    IS_ENABLED(CONFIG_DRM_DISPLAY_HDCP_HELPER))
>  		drm_connector_attach_content_protection_property(connector, true);
> =20
> +	/* The DP subconnector property applies to DisplayPort only. */
> +	if (connector_type =3D=3D DRM_MODE_CONNECTOR_DisplayPort)
> +		drm_connector_attach_dp_subconnector_property(connector);

[Severity: Medium]
Does checking connector_type =3D=3D DRM_MODE_CONNECTOR_DisplayPort drop the
DP subconnector property on Acer Aspire 1?

In sc7180-acer-aspire1.dts, mdss_dp terminates in the acer,aspire1-ec
bridge, where aspire_ec_probe() still sets ec->bridge.type to
DRM_MODE_CONNECTOR_USB.  Its USB-C DisplayPort output therefore loses
the previously exposed subconnector property through the series.

Updating drivers/platform/arm64/acer-aspire1-ec.c to report
DRM_MODE_CONNECTOR_DisplayPort before relying on connector_type would
avoid this regression.

[ ... ]

> diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_=
drm.c
> index 1e2ba6db8f167..fdbfb026e0ca2 100644
> --- a/drivers/gpu/drm/msm/dp/dp_drm.c
> +++ b/drivers/gpu/drm/msm/dp/dp_drm.c
> @@ -379,14 +379,5 @@ int msm_dp_bridge_init(struct msm_dp *msm_dp_display=
, struct drm_device *dev,
>  struct drm_connector *msm_dp_drm_connector_init(struct msm_dp *msm_dp_di=
splay,
>  					    struct drm_encoder *encoder)
>  {
> -	struct drm_connector *connector =3D NULL;
> -
> -	connector =3D drm_bridge_connector_init(msm_dp_display->drm_dev, encode=
r);
> -	if (IS_ERR(connector))
> -		return connector;
> -
> -	if (!msm_dp_display->is_edp)
> -		drm_connector_attach_dp_subconnector_property(connector);
> -
> -	return connector;
> +	return drm_bridge_connector_init(msm_dp_display->drm_dev, encoder);
>  }

[Severity: High]
Can removing drm_connector_attach_dp_subconnector_property() here cause
a NULL pointer dereference on non-DisplayPort bridges?

On single-DP boards whose mdss_dp ends in a non-DisplayPort bridge (such
as sc7180-ecs-liva-qc710.dts with its algoltek,ag6311 HDMI bridge),
mode_config.dp_subconnector_property is now never created.

However, msm_dp_display_process_hpd_high() and msm_dp_hpd_unplug_handle()
in drivers/gpu/drm/msm/dp/dp_display.c still call
drm_dp_set_subconnector_property() on every non-eDP output, passing the
NULL property to drm_object_property_set_value() which dereferences it.

This is fixed later in the series by commit "drm/msm/dp: guard
subconnector setup on the connector type", so ordering that patch before
this one would avoid breaking git bisect.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-drm-msm-br=
idge-connectors-v2-0-24c961ad07cc@oss.qualcomm.com?part=3D2
