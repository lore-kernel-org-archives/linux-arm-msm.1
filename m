Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798018255;
	b=CcIQixgIHhUuWpB4ZLNFcvW9qoCcICtvcUMuY6ily0KQObtwJarlOQWEWorJWz6R3wGT
	 YbQT7PP5fUCFSldiADUhnN5RTOp6BnVPYPq6SqtBJudKSjCUrwr/TqvqMU/pUxOlDvT5k
	 Dju0wdQQ5cw24vnucshR44czx4G6/iAUMmEkZ2chqcCdrlm1qL5Lod2KBZWQ7s5BeMnTb
	 d/BF6wMfArqs8kRZCORTJZbuNNnPGqTrtjrTsQI6Uc7ldwmHpBrLMkYdx1G8YS298hHoK
	 2A1+hiNb1MxlYZSNoHiKmJhN51P0yfnS04WDvuXxZIelDnjkLbaxG46i35bzUuCH2gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798018255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/hzPHxanH9CtWaI9Dvo3/ZvQixOAMxaQA8zbAmU88d4=;
	b=ZPSQj7mPoHiuVCxIaqIy0gFnzaujsQDWKkHXLgyQXxbhCzq+TrdISBATgfanwUqmj/22
	 6wuD4JOcAvsv08NUIZw9BEK4feXgfT849u/R6Ke26H7PhATzbkg13yyVhBmrv4fNf4ygZ
	 WfuQ0twqYrF+4HC9NiA7tX+W6t9nQxy6jAJ4sDCfMkUzdgFqgGPNv/R8P7z63260OVX7O
	 quoBMykCb/Zd0xvuibQjr1zLOkmuH+ZVKXB4h51sNXtF+wg7MHV9lwjOfKcRa6VCImRIu
	 T3qNIwmClAiSDJhI/rR1M04+ysEqwnJjudsP7Ce0BLZC++GPsCP0wWNJqcrvtOkAPnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHCeyx7R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0293F606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 09:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHCeyx7R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F7111F000DA;
	Wed, 23 Dec 2026 09:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798018254;
	bh=/hzPHxanH9CtWaI9Dvo3/ZvQixOAMxaQA8zbAmU88d4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NHCeyx7RwWhltqbYykiyjHSO38sbJhXLViqEOL4LGKQfOmePzZewzu/T3MAkomTRT
	 x7GCDK7IRRx996+NTAQjDPc5SVPgqjVKgiGfWTpOASHQrLfOdlbnKOwVnA3M4sNYXY
	 4zg43hqrnHV48oCkmokG61khIfhiDTXg/1FA8mN2ndaiqMOUdleBtmBbhzF9MR0oM+
	 6dkHiBwogjwwTJqUwsWz6Kq32xHOapTKhDkgLue7EUuyGy4yJ8w4xbfUpbb1zE7GVg
	 S5r0EGu+6uEoYox8/bXqvcJkBSp7PaAeOweDubN0XFlhWTsuW6+bv1IK51EmuGrhQ1
	 dyCkXHxfparFw==
Message-ID: <sashiko-outbox-285867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] media: iris: don't restart Gen1 decoding when the
 sequence is unchanged
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Rapaille" <alexandre@rapaille.org>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261223-iris-gen1-seq-unchanged-v1-1-3daa31ff751e@rapaille.org>
References: <20261223-iris-gen1-seq-unchanged-v1-1-3daa31ff751e@rapaille.org>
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
Date: Wed, 23 Dec 2026 09:30:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: iris: unlocked vb2_get_num_buffers() in
  iris_hfi_gen1_seq_unchanged()
--

commit 41672d139034cb241115953e6b7c227b653c1110
Author: Alexandre Rapaille <alexandre@rapaille.org>

media: iris: don't restart Gen1 decoding when the sequence is unchanged

This commit avoids restarting Gen1 capture when a sequence-changed event
reports identical stream parameters and sufficient capture buffers,
resuming decoding directly instead.

> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/=
drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index ffa98139f0eb8..91c676df01ce3 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -172,9 +172,38 @@ static void iris_hfi_gen1_read_changed_params(struct=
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
> +	const struct v4l2_pix_format_mplane *ip =3D &inst->fmt_src->fmt.pix_mp;
> +	const struct v4l2_pix_format_mplane *op =3D &inst->fmt_dst->fmt.pix_mp;
> +	struct vb2_queue *dst_q =3D v4l2_m2m_get_dst_vq(inst->m2m_ctx);
> +
> +	return ip->width =3D=3D old_ip->width && ip->height =3D=3D old_ip->heig=
ht &&
> +		op->width =3D=3D old_op->width && op->height =3D=3D old_op->height &&
> +		op->plane_fmt[0].bytesperline =3D=3D old_op->plane_fmt[0].bytesperline=
 &&
> +		op->plane_fmt[0].sizeimage =3D=3D old_op->plane_fmt[0].sizeimage &&
> +		op->colorspace =3D=3D old_op->colorspace &&
> +		op->xfer_func =3D=3D old_op->xfer_func &&
> +		op->ycbcr_enc =3D=3D old_op->ycbcr_enc &&
> +		op->quantization =3D=3D old_op->quantization &&
> +		inst->crop.left =3D=3D old_crop->left && inst->crop.top =3D=3D old_cro=
p->top &&
> +		inst->crop.width =3D=3D old_crop->width && inst->crop.height =3D=3D ol=
d_crop->height &&
> +		inst->fw_min_count =3D=3D old_fw_min_count &&
> +		vb2_get_num_buffers(dst_q) >=3D inst->buffers[BUF_OUTPUT].min_count;
> +}

[Severity: Medium]
Can vb2_get_num_buffers(dst_q) race with concurrent buffer removal or
creation on the capture queue?

iris_hfi_gen1_handle_response() only holds inst->lock, not dst_q->lock
(inst->ctx_q_lock) or dst_q->mmap_lock.  Because iris_v4l2_ioctl_ops_dec
exposes VIDIOC_REMOVE_BUFS and VIDIOC_CREATE_BUFS, userspace can mutate
dst_q->bufs_bitmap while streaming:

CPU0                                 CPU1
iris_hfi_gen1_handle_response()      v4l2_m2m_ioctl_remove_bufs()
  mutex_lock(&inst->lock)              mutex_lock(&inst->ctx_q_lock)
  ...                                  vb2_core_remove_bufs()
  iris_hfi_gen1_seq_unchanged()          mutex_lock(&dst_q->mmap_lock)
    vb2_get_num_buffers(dst_q)           __vb2_queue_free()
      bitmap_weight(bufs_bitmap)           clear_bit(..., bufs_bitmap)
                                             <-- data race

This causes a data race on dst_q->bufs_bitmap and lets
session_resume_drc() resume decoding even as capture buffers are removed
below inst->buffers[BUF_OUTPUT].min_count.

Note that taking inst->ctx_q_lock here would invert the lock order used
by vb2 callbacks, which acquire inst->ctx_q_lock before inst->lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-iris-gen1-=
seq-unchanged-v1-1-3daa31ff751e@rapaille.org?part=3D1
