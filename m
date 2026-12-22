Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797929519;
	b=qgSSwiC/9wu6lXdkCcGBNL9kLI0WT1PuRdTjJIr+uUgMasLETfQihwlGvnGZWG7Z5mOe
	 lEnSiVM6y1Ciu8cXomtPx8H0f4hpIBzZF4T0E+NLB9eO7UJIEyGFbZAOxYSSlAIXNvdA5
	 6z7UcOceM+KezeTP2i2xSpRBDcyMMNfe9f5tloYIMEi1b/89hPUqSv6fs4m4RVLAx40di
	 VtAUHM9WMPu81u9OwMnseTwiAAYKhU3FUcXKjvHx+Ij2x+b0hyMRgjFvs6k1XaIpQ1pCf
	 HdxPAKasXPXzdlIp8UYGHOqZgW3dWEYdw57OI2ywgJwQmV0n0jcDQkGTz3ekQS3ryQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929519;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7EzpsIe6kNJLXvcLizQvTataQJjkXByQpufojLCzzKo=;
	b=OoY9Ncon3hFwYRTDvIjUCMq85NZhdopBLprUkhQCCM0/WTNq9/5Ah+kH9dclF8NBy3Or
	 mvar3kWkkHQnZMhS/4C78iHnrbR9GQ1V2sIyUU+GYtfFgui7dCa4am6bjlmGhDP8EyAi1
	 LrCF0VlCVJwGqKRpYILS47q7HFow9JJOFoRTAznh4gosnY6qKn6thclzZKSSYnsZNcw8U
	 tx/jPdA7BobRCwdYd2gzCQDOX3sS0Hu8TzQylud80WOma6X/dEBde/cuBIvB0/4/K98+7
	 3xaHCAXUTp36Hkqz30rrhvyE3+v03BfuYq/q81OR9EERDtNZzrvrQNPskHkfDV7ZxqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDIIp4rQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB87606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 08:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CDIIp4rQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81C841F000DA;
	Tue, 22 Dec 2026 08:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797929518;
	bh=7EzpsIe6kNJLXvcLizQvTataQJjkXByQpufojLCzzKo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CDIIp4rQrEFa9B+fKRIlIqpGor5ew0I5ELQnbcZpOo2R/Huv0qNpx0SiAeEI0hGFh
	 xKXTMjIEJX9UjYbqZu5MJW2eSn1uU08feXdu/cMBNQHpy6EgoRB3Le4FtYvF5j7xzF
	 u3gmw6R7h//pHd5CBl76kxd6uEQUoX9QtlWF8AAcDhdt0aTvV7mUYTP/f4cIR+R2jM
	 7k4D92nGLjFx6A97fpByvep1RqZUpX8F51NRYZrn35INNFlS1So0pfOsg9JY11TZZo
	 PNPh/UXDxsUBQinPfwLtnXnXXeH0aXkbJlMIh7gkR77UkJu1SvqiC9JVHobHHSIttT
	 CpWR5l90Kvq+w==
Message-ID: <sashiko-outbox-284028@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: qcom-edp: bound the DP voltage and pre-emphasis
 levels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Weibin" <liuwb@xiaopeng.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261222084023.896845-1-liuwb@xiaopeng.com>
References: <20261222084023.896845-1-liuwb@xiaopeng.com>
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
Date: Tue, 22 Dec 2026 08:51:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: qcom-edp: wrong array axis in qcom_edp_set_voltages()
  p_level check
--

commit 72974dfbccbe12029c2a9e7b1ce7ef0ca5185f3e
Author: Liu Weibin <liuwb@xiaopeng.com>

phy: qcom-edp: bound the DP voltage and pre-emphasis levels

This commit adds bounds checks on dp_opts->lanes, v_level, and p_level in
qcom_edp_set_voltages() before indexing the per-lane arrays and lookup tabl=
es.

> diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/p=
hy-qcom-edp.c
> index a3c893f72908f..8e6d5171e94cf 100644
> --- a/drivers/phy/qualcomm/phy-qcom-edp.c
> +++ b/drivers/phy/qualcomm/phy-qcom-edp.c
> @@ -363,11 +363,18 @@ static int qcom_edp_set_voltages(struct qcom_edp *e=
dp, const struct phy_configur
>  	else
>  		cfg =3D edp->cfg->dp_swing_pre_emph_cfg;
> =20
> +	if (dp_opts->lanes > ARRAY_SIZE(dp_opts->voltage))
> +		return -EINVAL;
> +
>  	for (i =3D 0; i < dp_opts->lanes; i++) {
>  		v_level =3D max(v_level, dp_opts->voltage[i]);
>  		p_level =3D max(p_level, dp_opts->pre[i]);
>  	}
> =20
> +	if (v_level >=3D ARRAY_SIZE(*cfg->swing_hbr_rbr) ||
> +	    p_level >=3D ARRAY_SIZE(*cfg->pre_emphasis_hbr_rbr))
> +		return -EINVAL;
> +
>  	if (dp_opts->link_rate <=3D 2700) {
>  		swing =3D (*cfg->swing_hbr_rbr)[v_level][p_level];
>  		emph =3D (*cfg->pre_emphasis_hbr_rbr)[v_level][p_level];

[Severity: Low]
Should the p_level check use ARRAY_SIZE((*cfg->pre_emphasis_hbr_rbr)[0])?

p_level indexes the second dimension of these 2D tables, while
ARRAY_SIZE(*cfg->pre_emphasis_hbr_rbr) checks the first (v_level) dimension.
All four tables are currently 4x4 so it evaluates to 4 today, but non-square
tables would bypass the bound.

The check also always measures the *_hbr_rbr tables, even when
dp_opts->link_rate > 2700 indexes the *_hbr3_hbr2 tables instead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222084023.8968=
45-1-liuwb@xiaopeng.com?part=3D1
