Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242351;
	b=5JtcW55bL52UL9beRWEoULp2PAVcAiqtDy6qUf1wlUWN1ss4QbA9byp7kttWlccIIYwL
	 06VaW8h1jZHmezfPP5G9M0wdTeGfRZN5F5rj5qGvg2BBMLVrrSso0wE81fy+TGRwkTE8o
	 wuotx0RLom2I7eRXDwpoeSMz0fswkEZekVmzuuQaDvetUWmt6GVXvmCtZx3OY9BM9NltB
	 A6ZvNGO7QgDFcTp5AYuICaNhy+hjm0oSM3CeVeGIWEXopA5dF5Ryoo14pxPkMVEqGCLF+
	 q3Ye9d4mR5sM3iIeZcBP1Jn/DVZYENrToTXQyESy9pNghy0iE1zQ1JWPQ3xUNCmsMQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=hpIL2tIAqn8v2yX3jOYU+DkYJHLXYAbntBZwuIMatxg=;
	b=Q83cMdoryfPYpLRIIkRchGrs6qc/3Dk2xudwzB2c8bx4zTbKcElV7mgaR3I53UiC5VYi
	 W3Egyp8B9/U3mKwHvxJD1BsbxR0rsiUf6sbI3yVgKSAN//kQR2IkYbp42qijfOZPE3bcP
	 NVP3LjU1uJ93CS7vVJSge1+eEvLqx0EBSzXN0Wj1yHUu/2QzXV3lfGoUD9VElddY8uZW7
	 jN0R26pBaFEIvcq/lNqCCSJ7YRO3SKEczZKwzakshYSsYvsORu4/EdcDQ4Cy171dkkUTa
	 ufFJftEyG94pNr5tlGIt0kmMvCnrY14oxLunYSivijIxzIB6altC8VD40lh8PW/gQBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=z4XhEgqw;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C8A60A2605
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C8A60A2605
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=z4XhEgqw
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so2279944a12.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797242348; x=1797847148; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hpIL2tIAqn8v2yX3jOYU+DkYJHLXYAbntBZwuIMatxg=;
        b=z4XhEgqwVwjzXozBrqHwFxT5mNvrP3dskV5P9vd7CFY7ZnHDbJzGfFA73xyXCB1Yrd
         8uSGvhToNHtfY1voGmy+Tbmj63pScdG2WXo0ha4gN36nUEsflPyi6cm1IJgGW0ZwD3jD
         d2JjqcNMSPwzZIsfCJRl30cb03CBL6sRO1KpewvbOdLIGRVCkPc/1VnvyldYR1ArSz6j
         LhEN21J/x3Bk8IKyfFJk/C1W1M2DrPRt5FJZxmFPIOcD4kM7siuI3+JzrIAhdmDBYr1J
         4HJjpMZRDH/nLskYDlgTQZN42XCpjjsRwG/Xyl/lgylTcAl4qxM0ha7ISPF4rRmmPwP2
         GTew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242348; x=1797847148;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hpIL2tIAqn8v2yX3jOYU+DkYJHLXYAbntBZwuIMatxg=;
        b=NnxaWXQdRJhVTIOWzPpWgJ/ksrFzTlC7dSHGt3/hFpcGx/BoaF3KWK+C44gcTgStfp
         kM7Hwmzz/DlwbzESRC7scBe7XK+rYcbuWzZ/1kfUnuhHfOsOcGrZ8+Fevmg6ALpq+2Rt
         UheBD5Tzrx5Ie2lVU54xmwJbTVDgTGdemFOmRvRrBiBjFDDZYxCipRzqkg5YLUTX+xgn
         wV6dd5DjS0GOhdej+AK92yEKMt8d97M2AFhdaQWZ6LU7mgWCL3l5ly0MoDyyMgAIpnHX
         QqduIVomNLtjlRmKjgXynC1NLoyEXztRFTs9jQ6QTc/PGFeNnzjkDkhWUXL0MsvTY+Sr
         cxjQ==
X-Forwarded-Encrypted: i=1; AL+hErHmX9IriHvFec5oguPy9F92OFojWCb/bI4td4q+y73POGZrQW7MaDJuDM89NF8EPSA7hqVqHeuqc0U0t6pj@vger.kernel.org
X-Gm-Message-State: AB4q+uFwhVjpHUN0zly6kSsIbDEhdb/Z1Z7hkIdyjgrB/G+Ob+BPOE2I
	UIDTgWAGxcQc9xH20dGxDlQRXQUqrTElfju7OMgo2JGUQ3SA4W8gcK+QUtoxNAhzLhg=
X-Gm-Gg: AZFdTZd33c5qx7SLL0aTageCrZa8tp6y37FjEQCvvPkVf+OMm1BpjYYIiA+oFzbs4eR
	Jq+EwVinH7bDVRTjpqalDGr+ydZgEObkX5/n2dlKAudCUnXw1En/xlGCvRtKzvoRbGJhX6TrjI/
	vcvaFE7SwEDN3kKCD0TKeaZ6jm+rUu8t8XLHvTSy7IQH/8SeCq2VagQCm0mmsKt1lMpIQUtxoxU
	tcDfDRJ0iRWbC8mnxkM/mdmns1mNpAnzLpadBmDpcZvTwU2EKmEUfqV0z46PgU9AQFEGP5xL4TC
	P9cGBSdaAMRUrvuhcEqUJ7t2fvpMDkEacBp0BFq5z5JQyXniWx4eAx1+DuQPf4fphr9NrsdCt0d
	/ZpOH/cExFHySg5kcdh2e78CAcKrOJGurPfFFwpeVSJtqTNeZd5M9f/n6Pw+5gPol3polk0UCUg
	5cLSl1CuxVpK6yMBXIKQI5zJOY6I63/hbNS8Q8xcXFJivjwkfwvV1sQSUpamtV0sNlrJoT5EW0e
	Fihxj9PAY23vpZL45vmT5yU2xNBF1jq6wVwXBjt+a5saTD6tgHPiDK2en+sUIciuBtXQEfjsPv3
	abj2w1xjRMl4cCpX6g+E7Jh/kjlx3Ke/DIG1h2nFMmH+keSMNyCm4dZhwpBE+pokInvNW4y1Kng
	zikYcetP49L1qcHJGtiQ=
X-Received: by 2002:a05:6402:1594:b0:6bc:9242:fa87 with SMTP id 4fb4d7f45d1cf-6c36c383eb7mr2861405a12.16.1797242348505;
        Mon, 14 Dec 2026 01:59:08 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0faa0dsm1969696a12.32.2026.12.14.01.59.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:59:08 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 10:59:07 +0100
Message-Id: <DNKD8O8YBEAE.1P53T18JJ5ZQM@fairphone.com>
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Loic Poulain" <loic.poulain@oss.qualcomm.com>, "Bryan O'Donoghue"
 <bryan.odonoghue@linaro.org>, "Vladimir Zapolskiy"
 <vladimir.zapolskiy@linaro.org>, "Mauro Carvalho Chehab"
 <mchehab@kernel.org>, "Todor Tomov" <todor.too@gmail.com>, "Hans Verkuil"
 <hverkuil@kernel.org>
Cc: <linux-media@vger.kernel.org>, <linux-arm-msm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Allan Siriani" <allan@fatecpompeia.edu.br>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
In-Reply-To: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>

Hi Loic,

On Thu Nov 5, 2026 at 4:08 PM CET, Loic Poulain wrote:
> The VFE write masters are programmed with a single base address per
> plane and then write the whole plane from there. video_buf_init() took
> that address from sg_dma_address() of the first scatterlist entry of a
> vb2_dma_sg buffer, which is only correct when the whole plane is mapped
> as one contiguous range in the device address space.
>
> Neither the driver nor the hardware can handle a plane split across
> several DMA segments, so scatter-gather buffers were never really
> supported here. The issue stayed dormant because vb2_dma_sg gives no
> IOVA contiguity guarantee but still tries hard to keep the number of
> segments low, and with an IOMMU dma_map_sgtable() usually maps the
> whole table into a single IOVA range. The mapping therefore almost
> always came back contiguous in the device address space, so reading
> only the first entry happened to work.
>
> Where that does not hold, the write master runs past the first segment
> and writes the rest of the frame into memory belonging to someone else.
>
> This recently surfaced as patch proposals enforcing contiguity in
> camss itself, walking the scatterlist to verify that the DMA segments
> follow each other, which amounts to re-implementing what the dma-contig
> framework already provides.
>
> Use vb2_dma_contig instead. It guarantees that each plane is mapped as
> a single contiguous range in the device address space, one IOVA range
> when an IOMMU is present, physically contiguous memory when there is
> none.
>
> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video devi=
ce nodes")
> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
> Link: https://lore.kernel.org/all/20261104202313.72494-2-allan@fatecpompe=
ia.edu.br/
> ---
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/Kconfig       |  2 +-
>  drivers/media/platform/qcom/camss/camss-video.c | 14 ++++----------
>  2 files changed, 5 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/pl=
atform/qcom/camss/Kconfig
> index b51745c942c9fd71a95d09993213bde4b7e877e2..e1967bc20cf03ea1b0b159c51=
75294eeb40fe1c1 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -5,7 +5,7 @@ config VIDEO_QCOM_CAMSS
>  	depends on (ARCH_QCOM && IOMMU_DMA) || COMPILE_TEST
>  	select MEDIA_CONTROLLER
>  	select VIDEO_V4L2_SUBDEV_API
> -	select VIDEOBUF2_DMA_SG
> +	select VIDEOBUF2_DMA_CONTIG
>  	select V4L2_FWNODE
>  	select GENERIC_PHY
>  	imply PHY_QCOM_MIPI_CSI2
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/me=
dia/platform/qcom/camss/camss-video.c
> index 0852eb6f13154cfae7147ce39d22de64d14a5cba..5de6ff5ecc76a2863e536fca1=
c40ae6b2de6dc0c 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -13,7 +13,7 @@
>  #include <media/v4l2-device.h>
>  #include <media/v4l2-ioctl.h>
>  #include <media/v4l2-mc.h>
> -#include <media/videobuf2-dma-sg.h>
> +#include <media/videobuf2-dma-contig.h>
> =20
>  #include "camss-video.h"
>  #include "camss.h"
> @@ -154,16 +154,10 @@ static int video_buf_init(struct vb2_buffer *vb)
>  						   vb);
>  	const struct v4l2_pix_format_mplane *format =3D
>  						&video->active_fmt.fmt.pix_mp;
> -	struct sg_table *sgt;
>  	unsigned int i;
> =20
> -	for (i =3D 0; i < format->num_planes; i++) {
> -		sgt =3D vb2_dma_sg_plane_desc(vb, i);
> -		if (!sgt)
> -			return -EFAULT;
> -
> -		buffer->addr[i] =3D sg_dma_address(sgt->sgl);
> -	}
> +	for (i =3D 0; i < format->num_planes; i++)
> +		buffer->addr[i] =3D vb2_dma_contig_plane_dma_addr(vb, i);
> =20
>  	if (format->pixelformat =3D=3D V4L2_PIX_FMT_NV12 ||
>  			format->pixelformat =3D=3D V4L2_PIX_FMT_NV21 ||
> @@ -699,7 +693,7 @@ int msm_video_register(struct camss_video *video, str=
uct v4l2_device *v4l2_dev,
> =20
>  	q =3D &video->vb2_q;
>  	q->drv_priv =3D video;
> -	q->mem_ops =3D &vb2_dma_sg_memops;
> +	q->mem_ops =3D &vb2_dma_contig_memops;
>  	q->ops =3D &msm_video_vb2_q_ops;
>  	q->type =3D V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>  	q->io_modes =3D VB2_DMABUF | VB2_MMAP | VB2_READ;

Funnily enough, most of this commit is what I've had for msm8974 in 2022

https://lore.kernel.org/linux-arm-msm/20220522162802.208275-15-luca@z3ntu.x=
yz/

To quote myself from then why this change:
> Taking a photo without this works but is offset and doing weird stuff.

And now I see, the original patch that sparked this topic
https://lore.kernel.org/all/20261104202313.72494-2-allan@fatecpompeia.edu.b=
r/
mentions msm8226, so kind of full circle (same family as msm8974)

Regards
Luca

>
> ---
> base-commit: 8b7179210b22f8e48a82c5ceacb9d56a9c4cfec4
> change-id: 20261105-camss-fix-dma-c32288664dd2
>
> Best regards,


