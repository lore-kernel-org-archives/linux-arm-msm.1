Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630475;
	b=GVL5KYALIkZMFBDAt9soOHKdI38z+pjYcQA7DFgAaYcQfNEKIs18EGUkntarCetHOT3G
	 TwojhBFNLtYg0MYAyEtXHUhbmnX89+cfMTWVJY6LTwLej1Cwgb8GI9WyZji5mBiHr7BgY
	 eL4+3Q3YG8AkjiSPONdnD2gZVLUfpKpwT5Wu2zHoMN+Txy0hLInyKQQVMnDhjK8bEHg7R
	 imRYWgyYzaANncwn+8Ibkfl1BzjmqLcuAC6EgQ4gm9PBVMAPGBHdAxOK9H0GQuXgGof54
	 cBlU6AgmQtjz2XIRdprLY3jWjFDPaLs1zVJJaxP0C/7kG0q/vH/NU/LLRJMTD+g7MQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630475;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MJJrzxodHct/uh3oIQAAKCWowppUBFssZZNZTVhyBcU=;
	b=RbgRjOANA3+79xiIoOJNuxO+vCb3z2jzUdF4rLjuszDwY0rpFfkNh6nFqVwLGOxQlKc0
	 GQDt3baYxrNu3rsLCp8vn5gXjAGLgFVYsENDfBE9cSlTp7K1TErSrOu84/+VQUM3JhZ+i
	 45grleI+8oFGofEFROI1AMza56f9y2HTUuHdMhf2END64hxH8b63VmrNOJQXRlGcnWWA6
	 l2dFOGsyGt5Kgu9p2Ze0Rx4BY4/uU0UDUoeXQIR/M0Gmtc0FO9VlkxFoH6JqmNgWFdrrR
	 NbmvNPOJHsj4BiMHFXgnrptzbCW9GlxJ9DBioXQ6sl3v3cuCWIiYp2eAS8JtaWc1+1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a5/K8jfO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99874606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 11:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5/K8jfO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10F1E1F000D9;
	Wed, 30 Dec 2026 11:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630475;
	bh=MJJrzxodHct/uh3oIQAAKCWowppUBFssZZNZTVhyBcU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a5/K8jfO/ZIEiZcYv0gXUYkqvKsG0HwH1+CReRkl4kO12KMZuwNuNQNT/0pLyS0Hw
	 EXPD0cv24BpISICLi+zbDvLVULM9qIjIpRwi2SxDPKF5TTM2yU3+2xwE57/05U6cVh
	 XzVJ9mGf4Md//blTw4JSEQgAPXG0KLJWdXBzImYK5s+JLyZI962RWOVbUUlbJfkV9A
	 +nhdoCXDUh7x4tjcDJPW+ABrkxf/i5S7/U+Nq3K+Xq3CuwjKo0OVvNRNvV9nE3N5WA
	 +IlCCEU8PNHwXEhhmAFJU2jDb/m1VLsZ+w5eKwf9IwzZYxZc+r3EZadbU8tpXA9ScL
	 sQPIS5KmnshWQ==
Message-ID: <sashiko-outbox-292756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/5] media: iris: refuse decoder and encoder commands
 after a session error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Rapaille" <alexandre@rapaille.org>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261230-iris-gen1-seq-unchanged-v3-4-789b0ff1effa@rapaille.org>
References: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
 <20261230-iris-gen1-seq-unchanged-v3-4-789b0ff1effa@rapaille.org>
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
Date: Wed, 30 Dec 2026 11:34:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: iris: iris_allow_cmd() maps IRIS_INST_ERROR to -EBUSY
  instead of -EIO
--

commit 0677085cf9b664986d9fe14d2a67d0e8f686c542
Author: Alexandre Rapaille <alexandre@rapaille.org>

media: iris: refuse decoder and encoder commands after a session error

This commit makes iris_allow_cmd() return false when the instance is in
IRIS_INST_ERROR, refusing decoder and encoder start/stop commands after a
session error.

> diff --git a/drivers/media/platform/qcom/iris/iris_state.c b/drivers/medi=
a/platform/qcom/iris/iris_state.c
> index dbf17faff29d1..ee62947c2b365 100644
> --- a/drivers/media/platform/qcom/iris/iris_state.c
> +++ b/drivers/media/platform/qcom/iris/iris_state.c
> @@ -267,6 +267,9 @@ bool iris_allow_cmd(struct iris_inst *inst, u32 cmd)
>  	struct vb2_queue *src_q =3D v4l2_m2m_get_src_vq(inst->m2m_ctx);
>  	struct vb2_queue *dst_q =3D v4l2_m2m_get_dst_vq(inst->m2m_ctx);
> =20
> +	if (inst->state =3D=3D IRIS_INST_ERROR)
> +		return false;
> +
>  	if (cmd =3D=3D V4L2_DEC_CMD_START || cmd =3D=3D V4L2_ENC_CMD_START) {
>  		if (vb2_is_streaming(src_q) || vb2_is_streaming(dst_q))
>  			if (iris_drc_pending(inst) || iris_drain_pending(inst))

[Severity: Medium]
Should VIDIOC_DECODER_CMD and VIDIOC_ENCODER_CMD return -EIO rather than
-EBUSY when inst->state =3D=3D IRIS_INST_ERROR?

Both iris_dec_cmd() and iris_enc_cmd() map a false return from
iris_allow_cmd() to -EBUSY.  The V4L2 stateful codec specification
(dev-decoder.rst and dev-encoder.rst) requires -EIO on further operations
after a fatal session failure, whereas -EBUSY means a drain is in progress.

Because several IRIS_INST_ERROR transitions do not call
iris_vb2_queue_error(), returning -EBUSY leaves userspace unable to
distinguish a dead session from an active drain.

Checking inst->state =3D=3D IRIS_INST_ERROR in iris_dec_cmd() and
iris_enc_cmd() and returning -EIO would match the V4L2 specification.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-iris-gen1-=
seq-unchanged-v3-0-789b0ff1effa@rapaille.org?part=3D4
