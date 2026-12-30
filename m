Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630572;
	b=r9D4ORN/xHUFLgLL7x0m5NvOt0jgonoHqL2QHh4nTgrqx8F9MTp4w8V8UDe3HigNEgwo
	 vrjsrDuiZnSR/AdAMITqvgTHt81xQUfFUgPSg+tnQ5S+/4O6CgUzXNDp8v+xVAKGeelWh
	 VrErY7tx6zhBeXc+Sn6QTVW82KcKYmvB+WYbhyAndlqyeQZvXE9n+riN07yKVgNiBBdaw
	 tDyNeqi2634Dt5ESWJs6eM1Vb+r0ZaoyAeDpQXiA6uX2JxAaEEVCu00s9Xt+s/9JznNQM
	 VRh2OmgB+bNQ+H6jxKK3ZAUtypcAxvQUmERwwad6sBKgrAKUlNRTha3Mue+q2ol9Kqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630572;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xF4riY6uLj3PZlTwBEL0B+JkmP8gudXyCAKvw35JjXY=;
	b=wJ1Wvrsj6ogjFLZbZGAmBzYL4Qixsk+f+Xf+n1MeIqhONjE9+qL3SKKpfJiy32XGU5v2
	 xdF28MV5RO5zGYsGtr5YLAqcRXuAJNARwsisry72wCcFVW/pRjAlBPOXN8cyMgdQsYA/m
	 75vIYj0m6p9dwUcc1/wRbBw2o9Z6j7mqQz4cow/dMiJYiOFVrbWSL+AlsL+Y+mmv3LBZx
	 OE0CaUg/rDCtDDdbyZLz6VbGDs/OFeEQI7Q5loA4MDKqnaKIj0mYBfhqQOMhVA01/2DKF
	 HYTLGIoPpUj2agIH6uKPfc4G30SYMfqxntTjDFkpvnFXWvPi0IfzxcYAZCUrLFMUUcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oP5dXzeg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5697606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 11:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oP5dXzeg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DA321F000DA;
	Wed, 30 Dec 2026 11:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630571;
	bh=xF4riY6uLj3PZlTwBEL0B+JkmP8gudXyCAKvw35JjXY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oP5dXzegXbPLE2UqSF0vGwJuH/G/x3YzJoVGux8mHXte9FLQaDy9zbyrJCQjjqK+R
	 TRA0dojDdy9Udx0U8XIGLdeCV5va9Yoba0keAjwMLflq0Rbj62s5rSrOEQbUER1ziw
	 +gsHJDBkw5JejSMT3ESCoCemYkRyCg+gmmkM5v31MGWoY0NAlyYOE7otwiig5l8uh2
	 rjPo+JfpINrcciGhQIbhXUPUJNXjHKVhvYHErTjYeZrgqhA/weFEHzRBQHW5hhp5oM
	 rFyoF5+9YpsVrxBHeyImPEYUf7IorQ4Dua3+NURq648rzWOpBP5VOno+d5w41Zj4sa
	 BiBo18Ap5/a+g==
Message-ID: <sashiko-outbox-292758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] media: iris: don't restart Gen1 decoding when
 the sequence is unchanged
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Rapaille" <alexandre@rapaille.org>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261230-iris-gen1-seq-unchanged-v3-5-789b0ff1effa@rapaille.org>
References: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
 <20261230-iris-gen1-seq-unchanged-v3-5-789b0ff1effa@rapaille.org>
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
Date: Wed, 30 Dec 2026 11:36:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: iris: iris_hfi_gen1_event_seq_changed() suppresses
  source change
- [Medium] media: iris: iris_vdec_s_fmt() crop reset breaks
  iris_hfi_gen1_seq_unchanged()
--

commit 405261ac3187717c55e74e31eaf55f9ac7d984f3
Author: Alexandre Rapaille <alexandre@rapaille.org>

media: iris: don't restart Gen1 decoding when the sequence is unchanged

This commit skips the output flush and dynamic resolution change restart
when Gen1 firmware reports a sequence-changed event with sufficient
buffers and unchanged format, crop, and minimum buffer count.

> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/=
drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index ef753f9dbab1b..1eddc62332d14 100644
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
Does this crop comparison always fail for streams whose visible crop
differs from their coded dimensions?

When userspace responds to the initial source-change event by calling
VIDIOC_S_FMT on the capture queue while the output queue is streaming,
iris_vdec_try_fmt() replaces the capture width and height with the coded
dimensions from inst->fmt_src, and iris_vdec_s_fmt() unconditionally
resets inst->crop to those coded dimensions.

When the firmware later re-emits the unchanged sequence-changed event,
old_crop holds the clobbered coded dimensions while
iris_hfi_gen1_read_changed_params() restores inst->crop to the visible
crop (for example 1920x1080 versus 1920x1088).  memcmp() then returns
non-zero, bypassing iris_hfi_gen1_skip_drc() and falling back into the
flush and capture-restart loop that crashes the firmware.

[ ... ]

> @@ -200,6 +237,18 @@ static void iris_hfi_gen1_event_seq_changed(struct i=
ris_inst *inst,
> =20
>  	iris_hfi_gen1_read_changed_params(inst, pkt);
> =20
> +	/*
> +	 * Nothing changed, just continue. On Agatti, a capture restart makes t=
he
> +	 * firmware send this event again for VP9 at some sizes.
> +	 */
> +	if (pkt->event_data1 =3D=3D HFI_EVENT_DATA_SEQUENCE_CHANGED_SUFFICIENT_=
BUF_RESOURCES &&
> +	    inst->state =3D=3D IRIS_INST_STREAMING &&
> +	    iris_hfi_gen1_seq_unchanged(inst, &old_ip, &old_op, &old_crop,
> +					old_fw_min_count)) {
> +		iris_hfi_gen1_skip_drc(inst);
> +		return;
> +	}

[Severity: Medium]
Can this suppress the initial V4L2_EVENT_SOURCE_CHANGE when the firmware
requires more capture buffers than userspace allocated?

On Agatti (where query_buffer_requirements is true), streaming on queries
HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS and
iris_hfi_gen1_session_buffer_requirements() sets inst->fw_min_count to
req->count_actual without updating V4L2_CID_MIN_BUFFERS_FOR_CAPTURE or
dst_q->min_reqbufs_allocation (both remain at 4).

If a client allocates 4 capture buffers and starts both queues upfront,
inst->state is already IRIS_INST_STREAMING when the initial
sequence-changed event arrives.  iris_hfi_gen1_read_changed_params()
raises V4L2_CID_MIN_BUFFERS_FOR_CAPTURE and dst_q->min_reqbufs_allocation
above 4, but because inst->fw_min_count already matches old_fw_min_count,
iris_hfi_gen1_seq_unchanged() returns true and iris_hfi_gen1_skip_drc()
skips iris_vdec_src_change(), leaving the decoder starved of capture
buffers.

Checking whether dst_q->min_reqbufs_allocation changed (or whether the
capture queue has at least inst->buffers[BUF_OUTPUT].min_count buffers
allocated) would avoid suppressing the source-change event here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-iris-gen1-=
seq-unchanged-v3-0-789b0ff1effa@rapaille.org?part=3D5
