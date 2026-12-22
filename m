Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943850;
	b=SFYmXbX38uW2lOtPWLgtZUSk2+Yz1U6e+LflAloTQV1tqSdGtjOL8geOEkWfN2zKZK73
	 e/gUO+ZBaftl0hfkyXDviRYZ8FTehmNtM4+8ZoFo9fQWZqmALoPzsldkgPsF2uhD/gLxd
	 aT1JKEEPSss0OakSwWXLIZm118DluZet2R8XdC5di5tPNhfDN3e6BR1ynV0BCHC9nedfh
	 TLI+Mlk8cGy2+ThwvHBptseD849r+4wnGuFk1a9xQLa2cUP2OVd+Iwr9XWQ71ihGF7yvK
	 acKslB4d2Sg+See6h9F1UxNDxjNhKKj7PCo5tQiiV6ylBpa3QEusLTw7Oar/c+fcB9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yIgBMd5gIZCpI9hRw6GIHcRS+LIvwmGFyQ/g7OTNJ7M=;
	b=RnJMjRjdmSte6a10dRx3aYlPRBe0GfKWb++FSovd6pCieOw5+bFE7jz7vGXCB7IXcDRd
	 sq7mh5+T9Rbn3OzFueJoYagdvL5uoJsZNDSsbsdMw+LwelEy2wuGSO6OslKgZtTZuvKsE
	 076tubcUtf4ud7+WKo3Kew5f0Pag81hAcUrzHw5W6otAK+XBmBEsGXHNKRKJemlqA+suS
	 n7NupxgjAjstHPCnkBDtuDjb40H0Be7mCSdEA+x28mcEtcXHlZ6OaQhJw0mp5rJWcjHwU
	 P/MTQc/pmu1BycyLZDVqL6Lfgqn++ZzRnWUqsC2woNxgPZ+oUtkNjyNZtzRp6mUGwJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNawn8bs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50114606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iNawn8bs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE4F41F000D9;
	Tue, 22 Dec 2026 12:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943849;
	bh=yIgBMd5gIZCpI9hRw6GIHcRS+LIvwmGFyQ/g7OTNJ7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iNawn8bs043s3RG78XO4ghG/fWBbKd/AfmTxqwuc5aTgkpLPXymhxEgZp9IQ0h1JI
	 enJQLBAXXeU7Bth+rFyLJMiBxMY2j1G2DSe6G2m0aDFRhjSM1hUaaBkPuTHItfADPM
	 wmAhEVxZIjPPCFtxTNOg8pQR6GBO8CaWfqOEZWklusKH/eK+JDpyINpTeE1PP9L5co
	 08gIrF1AZ/2iixdq0qJJVQv5YxmS60Ca3Sp5gH8quVUHzJ/5ETLMHwFTQ+BW1YBjjv
	 jHxrsv6zOs8DyUUD/n2Z10kTTSm8eR0oBgPW4LCToMCIuLp/ucD9fuVnm8Sj57HPZL
	 NT5e96DgRYQuQ==
Message-ID: <sashiko-outbox-284310@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] media: venus: refuse to add capture buffers while
 streaming in static mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-venus-venc-v1-2-4ead6eabb812@oss.qualcomm.com>
References: <20261222-venus-venc-v1-0-4ead6eabb812@oss.qualcomm.com>
 <20261222-venus-venc-v1-2-4ead6eabb812@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 12:50:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: venus: venus_helper_create_bufs() misses started
  static vdec sessions
- [Medium] media: venus: venus_helper_create_bufs() bypasses vb2
  parameter validation
--

commit b2640da258adfbdda73a96c7c4fc9a2ae1dde591
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

media: venus: refuse to add capture buffers while streaming in static mode

This commit adds venus_helper_create_bufs() to reject VIDIOC_CREATE_BUFS on
a streaming capture queue with -EBUSY when dynamic buffer mode is not used,
and wires it into vdec and venc ioctl ops.

> diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/=
platform/qcom/venus/helpers.c
> index 59eee3dd9e06c..dea7d2b386c6e 100644
> --- a/drivers/media/platform/qcom/venus/helpers.c
> +++ b/drivers/media/platform/qcom/venus/helpers.c
> @@ -554,6 +554,21 @@ static bool is_dynamic_bufmode(struct venus_inst *in=
st)
>  	return caps->cap_bufs_mode_dynamic;
>  }
> =20
> +int venus_helper_create_bufs(struct file *file, void *fh,
> +			     struct v4l2_create_buffers *create)
> +{
> +	struct venus_inst *inst =3D to_inst(file);
> +	struct vb2_queue *vq;
> +
> +	vq =3D v4l2_m2m_get_vq(inst->m2m_ctx, create->format.type);
> +	if (create->count && V4L2_TYPE_IS_CAPTURE(create->format.type) &&
> +	    vb2_is_streaming(vq) && !is_dynamic_bufmode(inst))
> +		return -EBUSY;

[Severity: Medium]
Does checking vb2_is_streaming(vq) on the capture queue miss started static
vdec sessions?

vdec_start_output() calls venus_helper_vb2_start_streaming() before capture
is streaming, registering static buffers and moving the session to
INST_START.  vdec_stop_capture() also leaves the session in INST_START while
capture stops, and vdec_start_capture() never re-registers buffers.

In both windows, VIDIOC_CREATE_BUFS on the capture queue bypasses this check
and later submits unregistered buffers to the firmware, causing the same
fatal crash.  Gating on inst->state (between INST_LOAD_RESOURCES and
INST_STOP under inst->lock) would cover vdec as well.

> +
> +	return v4l2_m2m_ioctl_create_bufs(file, fh, create);
> +}

[Severity: Medium]
Does returning -EBUSY before v4l2_m2m_ioctl_create_bufs() bypass vb2
parameter validation?

v4l_create_bufs() only runs check_fmt(), which lets single-planar
V4L2_BUF_TYPE_VIDEO_CAPTURE reach this helper on multiplanar venus devices.
Short-circuiting here skips vb2_create_bufs() and vb2_core_create_bufs(), so
mismatched buffer types return -EBUSY instead of -EINVAL.

Doing this check in queue_setup() when *num_planes is non-zero would keep
the standard vb2 validation order and avoid wrapping vidioc_create_bufs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-venus-venc=
-v1-0-4ead6eabb812@oss.qualcomm.com?part=3D2
