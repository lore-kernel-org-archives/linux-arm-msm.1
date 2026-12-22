Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943328;
	b=c3X+MLv8aYNuNc45iNdbPrOf2DN1xgSkYSxgb7XjOFFsb3EbcXSR/fqFVKqwL77jezi0
	 DfVM7TYe4UaglGRsSQhDv9/UBJGdF/KnfLcLWu2BRUu1wZOHmYmkmmpJ/IZjde2UIPpUQ
	 gGT4Yb2aLPF8uSjIqB2zPjnJS38bikA1iQBolw4VnmK75RJHSGF/D8AQ11RK0q7t5yxo6
	 xL8o4HCA0EaPAH9lyDeaBFWy2K1/BY4NRlap33fsd/6tzFoJy0HSxoEpEjIRiVLf9YamY
	 VFz+/Ll1W5OM22q7stSffuoRWUWUUdDEaQPquLxnGLyUy5267dForTgCRN8lophruRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WbEc9UutXUCy5JPHkuWS0c8smkq+fyogBgHZ3MKFu80=;
	b=LE+tJFD76YkBVpZ65qzlhIitib/7OOCl/htlCCO91oQ/gqUWWWjU+vo4QA39zSQaq65i
	 k9VE0WzmA1apELuexu/wrGsFcS/y6+JIb9RNSmRK5mVDST/Fot5x9mYP4gypwCQZY6vFb
	 NAB27ErZ/rPDTP1aKnyVpfB0w1zHfKGvdn0LjBovLtK5X7T/Lnvl5y2rBwAr3ZeA+lCUU
	 GCVKf4MKJ4KqoIMe9jFXuUhN296ZZgqTxww2vEYp6U+n37CTNQUj9d48BCzUyPo8G+Qmg
	 EpSqNk4RfIY6GruDBAm/199YFaIcjNoppvpzTQn+0lCQJaYvTWfnpGoyMqaBLevDOeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7F9Zjoa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35ABA606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7F9Zjoa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB3BE1F000D9;
	Tue, 22 Dec 2026 12:42:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943328;
	bh=WbEc9UutXUCy5JPHkuWS0c8smkq+fyogBgHZ3MKFu80=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b7F9ZjoaYCpfBmdL/qAhKHW2VXpjB/Zirb7Ne+U0trwMRpZTRVpW9Px4GxSjLfbgy
	 tSHx8rO/G1iElbcrYgnly0kdsZkDtGLAt8Ba33Ps1psjwrP4AYIJBAw7aLJL7D27tQ
	 7W/IL/lur81E5A3wl9v+udN6hOs4tXGX02GgChQuhiosACaqojqZOSEiwA5PjwtG+f
	 k97S4wSbeP1+Z9RIW227SKbfMGcuXvu+56Hh4PcFKMcY+APFN8ggW5iiJ+qju0gTvt
	 ZcvLdDn1iFLfm1wtTRxx5sIy4E07jFG1atwDvcOVpBCICZ1wGRoW5LAPs8+mxZfmOY
	 IW5kEZDXgTFsA==
Message-ID: <sashiko-outbox-284284@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] media: venus: fix H.264 encoding on HFI 1xx and 3xx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-venus-venc-v1-1-4ead6eabb812@oss.qualcomm.com>
References: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
 <20261222-venus-venc-v1-1-4ead6eabb812@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 12:42:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: venus: duplicate 8x8 transform case in
  pkt_session_set_property_3xx()
--

commit def7a0d8b074dce3eaddff35a49af7eaf3e6c752
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

media: venus: fix H.264 encoding on HFI 1xx and 3xx

This commit handles HFI_PROPERTY_PARAM_VENC_H264_TRANSFORM_8X8 in HFI 3xx
packetization and returns -ENOTSUPP for it on HFI 1xx so H.264 encoding
can start.

> diff --git a/drivers/media/platform/qcom/venus/hfi_cmds.c b/drivers/media=
/platform/qcom/venus/hfi_cmds.c
> index 3ae063094e3e1..f70fb93c9cb63 100644
> --- a/drivers/media/platform/qcom/venus/hfi_cmds.c
> +++ b/drivers/media/platform/qcom/venus/hfi_cmds.c

[ ... ]

> @@ -1174,6 +1175,13 @@ pkt_session_set_property_3xx(struct hfi_session_se=
t_property_pkt *pkt,
>  		pkt->shdr.hdr.size +=3D sizeof(u32) + sizeof(*intra);
>  		break;
>  	}
> +	case HFI_PROPERTY_PARAM_VENC_H264_TRANSFORM_8X8: {
> +		struct hfi_h264_8x8_transform *in =3D pdata, *tm =3D prop_data;
> +
> +		tm->enable_type =3D in->enable_type;
> +		pkt->shdr.hdr.size +=3D sizeof(u32) + sizeof(*tm);
> +		break;
> +	}
>  	case HFI_PROPERTY_PARAM_VDEC_CONTINUE_DATA_TRANSFER:
>  		/* for 3xx fw version session_continue is used */
>  		break;

[Severity: Low]
Can the identical HFI_PROPERTY_PARAM_VENC_H264_TRANSFORM_8X8 case in
pkt_session_set_property_4xx() be dropped now that it is handled here?

pkt_session_set_property_4xx() delegates unchanged properties to
pkt_session_set_property_3xx() in its default branch, so keeping both
cases leaves duplicate packetization logic for 4xx and 6xx.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-venus-venc=
-v1-0-4ead6eabb812@oss.qualcomm.com?part=3D1
