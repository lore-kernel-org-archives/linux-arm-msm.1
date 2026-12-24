Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110271;
	b=sYql2DkGDIRuTM5nY8mFFKRwm1WTdvLVinNGRhXuxJ8x5pCpXqH78PnLaZqgvFHbzSkA
	 jCUj5Hmc/GV9sYpdyVkF/8tKZjS+zxR0FCvpDSMS5j8cx9jG8qCmrnIsbZrJOQG2ThuBw
	 WBVNS/rT8RgbKos6KxPQfJ9YMlm05HvPB2moTFU3Q5SdNwGVL+rzM9O0QTqzXk6LJcS0w
	 zi8ZGlE6PLapVH7uYn+B2GLybhAfEtw1WAlUqU303OPGIFaa6ZCv6NR3thG0u+B9JTQpU
	 n3xrxnuKzm2cDV70iBX08jg5MGW4QvOPFkrvMC2d7IQRtkN28qui97lmtHTEuF3bsVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110271;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Oi6JjtOpoptpLwrrGwbm5i4xjuO7ItintBlmqW5Anjo=;
	b=UWgUPRosXgqb3PsPeYtojkP5pKuQtixjC3qc66s43+A/IGVPQBYgeU3vVcswj8y63LLJ
	 PZ9Faml6Ce58pLiApoa9vjW4YOaSLXe2g3Qc5/x3xmnVnIc74LT4Ms86Xb4OlzwC6t/a7
	 3jSWStopMoJ7+9ZziLzs2d/JT6v3VmlQD5Tjxnvnyh+/KyrIgJ+uToo5rM8cpNwh7r8p+
	 3SUMTcavsfXStwpQ3DVkmgboptBydwOyqy7DG8mOBfbfLASMUDpjLb2+W3WTIUN/prtOZ
	 y84LcD6f82DxZemuMvW0b/rhIJlVxTxyv02kX+6/+6BApHRAJqCoCCAHC5dx48gf/mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y/kq5hJy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB975606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y/kq5hJy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 791051F000D9;
	Thu, 24 Dec 2026 11:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110271;
	bh=Oi6JjtOpoptpLwrrGwbm5i4xjuO7ItintBlmqW5Anjo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Y/kq5hJyOHcl89u3APSZoYYqIvyoB0ht7nZGX8RgIq1U7OjXnqJ2gq/ZilFhuwmoY
	 tuFEYE1X6DmPqG2/aKXhFTH1xrZy/M2XuzbAdlXgiw1/MVQsz/XkBgmSJlHRsv9eEC
	 6j0IbGkh30fT8FbAi4tYZNSFNN70CjAmDYhOq2NSgGdBMpG323tbHGWdMwYfbGM9Ed
	 AyiqyvK3pr5IN2ytDLoCG4koIk2xI6hTiRlABdNnQhq1dtEgv+Rtwt53A71rHwRKcA
	 aDz6NRJieBblxPZZm2cjTVCfLGh0xyI8NJ50082gDE1uo4CgEBIAf6RbJmBd3QiqTe
	 F06CVZrC3VreQ==
Message-ID: <sashiko-outbox-287219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] media: iris: don't restart Gen1 decoding when
 the sequence is unchanged
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Rapaille" <alexandre@rapaille.org>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261224-iris-gen1-seq-unchanged-v2-4-82cafe095ddd@rapaille.org>
References: <20261224-iris-gen1-seq-unchanged-v2-0-82cafe095ddd@rapaille.org>
 <20261224-iris-gen1-seq-unchanged-v2-4-82cafe095ddd@rapaille.org>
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
Date: Thu, 24 Dec 2026 11:04:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: iris: iris_vdec_s_fmt() crop reset breaks
  iris_hfi_gen1_seq_unchanged()
--

commit 6c646888fc3dc1df0cd04e4dc49a579b08a9bf48
Author: Alexandre Rapaille <alexandre@rapaille.org>

media: iris: don't restart Gen1 decoding when the sequence is unchanged

This patch skips flushing and dynamic resolution change handling on Gen1
firmware when a sequence-changed event reports sufficient buffers and
identical format, crop, and minimum buffer count parameters.

> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/=
drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index b41f60dcc0b5e..b4683c9609d65 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -172,9 +172,46 @@ static void iris_hfi_gen1_read_changed_params(struct=
 iris_inst *inst,
>  	}
>  }
> =20
> +static bool iris_hfi_gen1_seq_unchanged(struct iris_inst *inst,
> +					const struct v4l2_pix_format_mplane *old_ip,
> +					const struct v4l2_pix_format_mplane *old_op,
> +					const struct iris_hfi_rect_desc *old_crop,
> +					u32 old_fw_min_count)
> +{
> +	if (memcmp(&inst->fmt_src->fmt.pix_mp, old_ip, sizeof(*old_ip)))
> +		return false;
> +
> +	if (memcmp(&inst->fmt_dst->fmt.pix_mp, old_op, sizeof(*old_op)))
> +		return false;
> +
> +	if (memcmp(&inst->crop, old_crop, sizeof(*old_crop)))
> +		return false;

[Severity: Medium]
Can this crop check return false when nothing actually changed on streams
whose visible crop differs from the coded size (such as 1920x1080 coded as
1920x1088)?

When userspace configures the capture queue with VIDIOC_S_FMT while the
output queue is streaming, iris_vdec_try_fmt() sets f->fmt.pix_mp width
and height to the coded dimensions from inst->fmt_src, and
iris_vdec_s_fmt() overwrites inst->crop with those coded dimensions:

drivers/media/platform/qcom/iris/iris_vdec.c:iris_vdec_s_fmt() {
	...
		inst->crop.top =3D 0;
		inst->crop.left =3D 0;
		inst->crop.width =3D f->fmt.pix_mp.width;
		inst->crop.height =3D f->fmt.pix_mp.height;
	...
}

When the firmware re-emits the same sequence-changed event, old_crop
holds the coded dimensions while iris_hfi_gen1_read_changed_params()
restores event.input_crop.  The memcmp() then fails, bypassing
iris_hfi_gen1_skip_drc() and re-entering the firmware-crashing loop.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-iris-gen1-=
seq-unchanged-v2-0-82cafe095ddd@rapaille.org?part=3D4
