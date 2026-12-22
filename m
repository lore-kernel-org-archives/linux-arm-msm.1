Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971741;
	b=3G9lcIeWDa4+rOQujDKA5PB7otGLrZrdPmjbVgD0NzMgVKp8MS9wVcbDDBB2WReCMG36
	 urv+dxmL31Mo+HNwt+g6Ipwbuv2/rmtAz5BKCiGmL7EideuTo315CxcJfcjwHRJqcYeoM
	 y6lfuXyXcQKgYx8+9sVRauiCdn3fQih3Ye6kH307n/Hd+3Lw++WCMYU+mgBSrp+HlfMeq
	 dkBThDrh8e3N/bQo7etUt5bCPOL/21FiynFZMt2CQ54sr9q/Hws0M+sWC1tYZ5MaJSSfV
	 Iq23XcDf0+U+UOY7eyTdUyaIRMmINLaGmgZDIMXKQkL3FbhBu1Rp9qb0HWvnkIo2A6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BmZuJTpSV/mCjr0J0tr2k3tbZSkHza3NOY9rnO86VEo=;
	b=sXSZauQBPxrQi3tM0RQVdWpmw4zsPMClcphCZ0g03CdZtRmw6KkFRRX3o8wqhogL7eoV
	 aUJoomkogc3qSN5BBU8TiagDic1iQ78axkYKL/Ett2WMxBPd/m8pOjE22bUtBotbmEaXk
	 gIeSYCLfiB45mssTCOFfg1wq7SmmtjF36FWkUejEvpf4jJfknJKI3rEfCdbjtUz6PMw1A
	 GhG3oxuXc9S4nvC4jFVnU+deB73090JItubtlPDaWo0eqgaNEWENdkEdx4qWoErz7h/rQ
	 UL/xFKryUQsVTmKtp246BlUqo0pUGd52LNEfM67kYqly2dltYt7VteAsyFte3LPVpBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDADf54x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26837606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 20:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDADf54x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBA761F000D9;
	Tue, 22 Dec 2026 20:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797971741;
	bh=BmZuJTpSV/mCjr0J0tr2k3tbZSkHza3NOY9rnO86VEo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kDADf54xO2JbxbfJFxb+4G1X5YSDBJqTdrnUvBvy82XHZ7QHMx61EsmGINLafa4Dh
	 kW0B9Jg0QbSbtFgNpqQ/+W+jrFK2gXJKXVn5UFkS8TcD2bqgzx6U0pM/Gp3U1Djxu5
	 gEPoqjdNl2AlV4WfD89zNsRrSvMKD0tanseOMl4KQwLlyu5ViXWb62QahX+qzGaTA7
	 he0vRshOUdYn1vYtlkrIwfWdQVxKz13ZOGf0ZkPiFYMQ1yiFoNYbr/NVfsv1Qnl4wW
	 pbn/il1Tl0+D66KrNATHjMIlW5CwBPzsEOO1bXslAJKVxHeJkzw6DMxB0yg1p3tfdd
	 55Vr75FrrIUnA==
Message-ID: <sashiko-outbox-284942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/msm/dp: write the Qualcomm source OUI before eDP
 link bring-up
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jens Glathe" <jens.glathe@oldschoolsolutions.biz>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
In-Reply-To: <20261222-dp_send_qcom_oui-v2-1-9ee0346f01f0@oldschoolsolutions.biz>
References: <20261222-dp_send_qcom_oui-v2-1-9ee0346f01f0@oldschoolsolutions.biz>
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
Date: Tue, 22 Dec 2026 20:35:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dp: msm_dp_display_write_source_oui() checks buf after
  failed read
--

commit 3e43058df5818ce167b680f51bb5a0d1861d54f5
Author: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

drm/msm/dp: write the Qualcomm source OUI before eDP link bring-up

This commit writes the Qualcomm source OUI to DP_SOURCE_OUI for eDP
sinks in msm_dp_display_prepare_link() after PHY init and before link
training, if the sink does not already report it.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index 3493cffb989a3..e61c5fa1d50f9 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -645,6 +645,26 @@ static int msm_dp_display_set_mode(struct msm_dp *ms=
m_dp_display,
>  	return 0;
>  }
> =20
> +/**
> + * msm_dp_display_write_source_oui() - tell an eDP sink who the source is
> + * @dp: main display data structure
> + */
> +static void msm_dp_display_write_source_oui(struct msm_dp_display_privat=
e *dp)
> +{
> +	/* Not const: drm_dp_dpcd_write_data() takes a non-const buffer */
> +	u8 qcom_oui[] =3D { 0x8c, 0xfd, 0xf0 };
> +	u8 buf[sizeof(qcom_oui)] =3D {};
> +
> +	if (drm_dp_dpcd_read_data(dp->aux, DP_SOURCE_OUI, buf, sizeof(buf)) < 0)
> +		drm_dbg_dp(dp->drm_dev, "failed to read the source OUI\n");
> +
> +	if (!memcmp(buf, qcom_oui, sizeof(qcom_oui)))
> +		return;

[Severity: Low]
Should this memcmp() be in an else if branch so buf is not inspected
after drm_dp_dpcd_read_data() fails?

Zero-initializing buf does not guarantee that trailing bytes stay zero on
a failed short read.  msm_dp_aux_cmd_fifo_rx() writes each byte from
REG_DP_AUX_DATA into the caller's buffer before checking the byte index:

drivers/gpu/drm/msm/dp/dp_aux.c:msm_dp_aux_cmd_fifo_rx() {
    ...
	for (i =3D 0; i < len; i++) {
		data =3D msm_dp_read_aux(aux, REG_DP_AUX_DATA);
		*dp++ =3D (u8)((data >> DP_AUX_DATA_OFFSET) & 0xff);

		actual_i =3D (data >> DP_AUX_DATA_INDEX_OFFSET) & 0xFF;
		if (i !=3D actual_i)
			break;
	}
    ...
}

drm_dp_dpcd_access() turns that short read into -EPROTO without clearing
buf, and drm_dp_dpcd_read_data() returns the error with those bytes still
in place.  If they match qcom_oui, the early return skips writing
DP_SOURCE_OUI and leaves backlight controls broken until the next bring-up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-dp_send_qc=
om_oui-v2-1-9ee0346f01f0@oldschoolsolutions.biz?part=3D1
