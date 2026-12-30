Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619015;
	b=QPVYK0nOPQJIpulvLgN6BQBV+AMW8RVhD85kbcJUBh0CsVPRdJsMaf6RUF3Zsg6IcZs8
	 0dtplbHIjLoByHU+37XHo+oUkWn7OtEPI7VDK40zNAghgGi2P7OiqqButj7LMOMF0tnas
	 s2Z+6/7L94OwCLwwnE+9OPTN47yaEiZ1hlpO9qM+CF5owQa7j837YRPrAaca5xVkXT6c7
	 Vg8JMAd90NZqfo05QhgV6JA/bTTUh6IsiKbJfhR0VwYmefiyYyzx10dAmaDa6qwx8rZ8k
	 BcGqwMA6/YhcSK9C9+rAKL1wIyG6b3D9WHFQEbXxARuZNlHzpW6BVYNyAZv1zr1yPAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619015;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2R8ZBQ1RtNjUbiwmcp6oIgo9BQ3yBAXKjtchHyxG07c=;
	b=wcqgng9xgxoNQ8TZHCuZohjpMF7DPlIU1nUrZNpTD1fn/a6Gr95AAxWBgpt4tBD/ZI3v
	 T/4QLVeYSSwRYb2Hy/ymnlREM/xJI0vXSx9LX1rBDQpRufvRazNlMaov4uYj7zPuMJdA7
	 /s493DjLjDYAVaSMjMjzkK0OJB9KUGY3/283FYSLUWCbxjiHNgDtJWNE0HFc6wKo7oAD1
	 1fUhftlBkP2ssdIYSEWF+j+KpkKTfV4IHBhDTDkaGcxQJ/fmSGuE2f4mPthp4oXfZmRVp
	 C9s7pVCDOO6AugF/8MHyuUzGq/1UWyk53DacyZEyyicaPSOzZ24+XtWhCP+dENGOQtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FY+XBHBv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802A0606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FY+XBHBv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261241F000DA;
	Wed, 30 Dec 2026 08:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619015;
	bh=2R8ZBQ1RtNjUbiwmcp6oIgo9BQ3yBAXKjtchHyxG07c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FY+XBHBvMzMq7jLLnjQ2osqELcX7GdT0paHTfLkJZ8IfS6r8v2ENBoRwS200oN6C6
	 0BwTfmNGbqLktf1hCUidt+b049pqOi8wo4mgry7BdWBv8wnz4z5l5q+Q03dYt4pvEC
	 DVCkSSDZzSljGPs+45igWqs+JU+KL1il0V3L0CHNyfDgHnTm5LftlNgd6nij0RUTG6
	 dI5xupzpfJh3r0VqwPJ2BgVZBvJuBHcOnV6xPn0xleigbIPVsD84t9lFvEepsB5Il0
	 EJZWQi6+KUFkKuOm+ShRyzP7oENiAgR0XuNdQohR3wZMhn1SP6oHDg5xhb/s85C6rM
	 P6jKuRtUvgFkQ==
Message-ID: <sashiko-outbox-292476@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] media: iris: add VA-API and 10-bit decode
 support for SM8250 HFI Gen1
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <179861829223.16808.995041389682383205@163.com>
References: <179861828923.16808.2897437674128774030@163.com>
 <179861829223.16808.995041389682383205@163.com>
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
Date: Wed, 30 Dec 2026 08:23:34 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] media: iris: iris_hfi_gen1_packet_session_set_property()
  ignores P010 stride
- [Medium] media: iris: Gen1 10-bit decode mishandles V4L2_PIX_FMT_QC10C
- [Medium] media: iris: Gen1 accepts 10-bit streams on 8-bit-only AR50LT
- [Medium] media: iris: data race and TOCTOU on DISPLAY_DELAY_ENABLE
- [Medium] media: iris: 64-buffer capture queue mismatches 32-buffer
  driver limits
- [Low] media: iris: u32 overflow in Gen1 P010 stride and buffer size
--

commit 303f820c8702ea819da913876538543beb9760d3
Author: River Zhou <riverzhou2000@163.com>

media: iris: add VA-API and 10-bit decode support for SM8250 HFI Gen1

This commit adds DISPLAY_DELAY and DISPLAY_DELAY_ENABLE capabilities, the
HFI output-order property, a 64-buffer decoder capture queue, and 10-bit
P010/TP10 decode support for SM8250 HFI Gen1.

[ ... ]

> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/d=
rivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> index 06c8fea3f25b9..cb1acddee3351 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c

[ ... ]

> @@ -839,21 +843,24 @@ static int iris_hfi_gen1_set_raw_format(struct iris=
_inst *inst, u32 plane)
>  		pixelformat =3D inst->fmt_dst->fmt.pix_mp.pixelformat;
>  		if (iris_split_mode_enabled(inst)) {
>  			fmt.buffer_type =3D HFI_BUFFER_OUTPUT;
> -			fmt.format =3D HFI_COLOR_FORMAT_NV12_UBWC;
> +			fmt.format =3D pixelformat =3D=3D V4L2_PIX_FMT_P010 ?
> +				HFI_COLOR_FORMAT_TP10_UBWC : HFI_COLOR_FORMAT_NV12_UBWC;
> =20
>  			ret =3D hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
>  			if (ret)
>  				return ret;
> =20
>  			fmt.buffer_type =3D HFI_BUFFER_OUTPUT2;
> -			fmt.format =3D pixelformat =3D=3D V4L2_PIX_FMT_NV12 ?
> -				HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
> +			fmt.format =3D pixelformat =3D=3D V4L2_PIX_FMT_P010 ? HFI_COLOR_FORMA=
T_P010 :
> +				(pixelformat =3D=3D V4L2_PIX_FMT_NV12 ?
> +				 HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC);
> =20
>  			ret =3D hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
>  		} else {
>  			fmt.buffer_type =3D HFI_BUFFER_OUTPUT;
> -			fmt.format =3D pixelformat =3D=3D V4L2_PIX_FMT_NV12 ?
> -				HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC;
> +			fmt.format =3D pixelformat =3D=3D V4L2_PIX_FMT_P010 ? HFI_COLOR_FORMA=
T_P010 :
> +				(pixelformat =3D=3D V4L2_PIX_FMT_NV12 ?
> +				 HFI_COLOR_FORMAT_NV12 : HFI_COLOR_FORMAT_NV12_UBWC);
> =20
>  			ret =3D hfi_gen1_set_property(inst, ptype, &fmt, sizeof(fmt));
>  		}

[Severity: Medium]
Does this break V4L2_PIX_FMT_QC10C capture decoding on UBWC-capable Gen1
platforms?

SM8250 and SC7280 advertise V4L2_PIX_FMT_QC10C via iris_vdec_formats_cap[]
and allocate 10-bit QC10C buffers in iris_get_buffer_size(), but this check
only handles V4L2_PIX_FMT_P010.  Selecting V4L2_PIX_FMT_QC10C therefore
programs 8-bit HFI_COLOR_FORMAT_NV12_UBWC for both DPB and capture buffers
instead of HFI_COLOR_FORMAT_TP10_UBWC.

In addition, iris_hfi_gen1_set_format_constraints() only returns early for
V4L2_PIX_FMT_QC08C and sends linear plane constraints for QC10C.  Similarly,
iris_hfi_gen1_read_changed_params() overwrites QC10C with P010 on 10-bit
sequence changes, and fails to revert QC10C on 8-bit sequence changes.

> @@ -878,12 +885,14 @@ static int iris_hfi_gen1_set_format_constraints(str=
uct iris_inst *inst, u32 plan
> =20
>  	pconstraint.buffer_type =3D HFI_BUFFER_OUTPUT2;
>  	pconstraint.num_planes =3D 2;
> -	pconstraint.plane_format[0].stride_multiples =3D 128;
> +	pconstraint.plane_format[0].stride_multiples =3D
> +		inst->fmt_dst->fmt.pix_mp.pixelformat =3D=3D V4L2_PIX_FMT_P010 ? 256 :=
 128;
>  	pconstraint.plane_format[0].max_stride =3D 8192;
>  	pconstraint.plane_format[0].min_plane_buffer_height_multiple =3D 32;
>  	pconstraint.plane_format[0].buffer_alignment =3D 256;
> =20
> -	pconstraint.plane_format[1].stride_multiples =3D 128;
> +	pconstraint.plane_format[1].stride_multiples =3D
> +		inst->fmt_dst->fmt.pix_mp.pixelformat =3D=3D V4L2_PIX_FMT_P010 ? 256 :=
 128;
>  	pconstraint.plane_format[1].max_stride =3D 8192;
>  	pconstraint.plane_format[1].min_plane_buffer_height_multiple =3D 16;
>  	pconstraint.plane_format[1].buffer_alignment =3D 256;

[Severity: High]
Are these 256-byte P010 stride multiples silently dropped before reaching
firmware?

hfi_gen1_set_property() serializes the packet in
iris_hfi_gen1_packet_session_set_property(), which ignores pdata and
hardcodes stride_multiples to 128 for both planes:

drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c:iris_hfi_gen1_pack=
et_session_set_property() {
	...
	case HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_CONSTRAINTS_INFO: {
		struct hfi_uncompressed_plane_actual_constraints_info *info =3D prop_data;

		info->buffer_type =3D HFI_BUFFER_OUTPUT2;
		info->num_planes =3D 2;
		info->plane_format[0].stride_multiples =3D 128;
		...
		if (info->num_planes > 1) {
			info->plane_format[1].stride_multiples =3D 128;
	...
}

Firmware therefore still uses 128-byte row strides while
iris_hfi_gen1_read_changed_params() reports ALIGN(event.width * 2, 256)
bytesperline, corrupting decoded P010 frames on widths whose 128-byte and
256-byte aligned strides differ (such as 1600 pixels).  Copying the
constraints from pdata in iris_hfi_gen1_packet_session_set_property() would
fix this.

Also, max_stride is set to 8192 here while platform_inst_cap_vpu2 allows
max_frame_width =3D 8192, which is insufficient for P010 streams wider than
4096 pixels.

> @@ -1132,6 +1141,15 @@ static int iris_hfi_gen1_session_set_config_params=
(struct iris_inst *inst, u32 p
>  		}
>  	}
> =20
> +	if (inst->domain =3D=3D DECODER && V4L2_TYPE_IS_OUTPUT(plane) &&
> +	    (inst->fw_caps[DISPLAY_DELAY_ENABLE].flags & CAP_FLAG_CLIENT_SET)) {
> +		u32 order =3D inst->fw_caps[DISPLAY_DELAY_ENABLE].value ?
> +			    HFI_OUTPUT_ORDER_DECODE : HFI_OUTPUT_ORDER_DISPLAY;
> +
> +		return hfi_gen1_set_property(inst, HFI_PROPERTY_PARAM_VDEC_OUTPUT_ORDE=
R,
> +					    &order, sizeof(order));
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Can reading fw_caps[DISPLAY_DELAY_ENABLE] here race with a concurrent
VIDIOC_S_CTRL?

iris_register_video_device() leaves vdev->lock NULL, so iris_op_s_ctrl()
runs under only inst->ctrl_handler.lock while
iris_hfi_gen1_session_set_config_params() holds inst->ctx_q_lock and
inst->lock.  Because vb2_core_streamon() runs vb2_start_streaming() before
setting q->streaming =3D 1, vb2_is_streaming(q) remains false in
iris_op_s_ctrl() during streamon:

CPU0 (VIDIOC_STREAMON)             CPU1 (VIDIOC_S_CTRL)
vb2_core_streamon()
  vb2_start_streaming()
    ...
    iris_hfi_gen1_session_set_config_params()
                                   iris_op_s_ctrl()
                                     vb2_is_streaming(q) -> false
                                     cap[id].flags |=3D CAP_FLAG_CLIENT_SET
      reads flags (set)
      reads value (stale 0)  <-- data race, sends HFI_OUTPUT_ORDER_DISPLAY
                                     cap[id].value =3D 1
  q->streaming =3D 1

In the other ordering, CPU0 misses CAP_FLAG_CLIENT_SET and skips
HFI_PROPERTY_PARAM_VDEC_OUTPUT_ORDER while VIDIOC_S_CTRL still returns 0
instead of -EINVAL.

[ ... ]

> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/=
drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index 8026f9b2a3568..c253fa6ab2118 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -108,9 +108,21 @@ static void iris_hfi_gen1_read_changed_params(struct=
 iris_inst *inst,
>  	pixmp_ip->width =3D event.width;
>  	pixmp_ip->height =3D event.height;
> =20
> +	/* Gen1 reports 10-bit as 2 per component, unlike Gen2's 10. */
> +	if (event.bit_depth =3D=3D 0x20002) {
> +		inst->fw_caps[BIT_DEPTH].value =3D BIT_DEPTH_10;
> +		pixmp_op->pixelformat =3D V4L2_PIX_FMT_P010;
> +	} else if (!event.bit_depth) {
> +		inst->fw_caps[BIT_DEPTH].value =3D BIT_DEPTH_8;
> +		if (pixmp_op->pixelformat =3D=3D V4L2_PIX_FMT_P010)
> +			pixmp_op->pixelformat =3D V4L2_PIX_FMT_NV12;
> +	}
> +
>  	pixmp_op->width =3D ALIGN(event.width, 128);
>  	pixmp_op->height =3D ALIGN(event.height, 32);
> -	pixmp_op->plane_fmt[0].bytesperline =3D ALIGN(event.width, 128);
> +	pixmp_op->plane_fmt[0].bytesperline =3D
> +		pixmp_op->pixelformat =3D=3D V4L2_PIX_FMT_P010 ?
> +		ALIGN(event.width * 2, 256) : ALIGN(event.width, 128);
>  	pixmp_op->plane_fmt[0].sizeimage =3D iris_get_buffer_size(inst, BUF_OUT=
PUT);

[Severity: Low]
Can ALIGN(event.width * 2, 256) and iris_yuv_buffer_size_p010() overflow
32-bit unsigned arithmetic if firmware reports out-of-range dimensions?

event.width and event.height are copied directly from
HFI_PROPERTY_PARAM_FRAME_SIZE without bounds checks, so extreme values (such
as event.width >=3D 0x7fffff80) wrap bytesperline or sizeimage to a small
number that persists into iris_vb2_buf_prepare() when resuming decode via
V4L2_DEC_CMD_START.

> @@ -167,7 +179,9 @@ static void iris_hfi_gen1_read_changed_params(struct =
iris_inst *inst,
>  	dst_q =3D v4l2_m2m_get_dst_vq(inst->m2m_ctx);
>  	dst_q->min_reqbufs_allocation =3D inst->buffers[BUF_OUTPUT].min_count;
> =20
> -	if (event.bit_depth || !event.pic_struct) {
> +	if ((event.bit_depth &&
> +	     !(event.bit_depth =3D=3D 0x20002 && pixmp_op->pixelformat =3D=3D V=
4L2_PIX_FMT_P010)) ||
> +	    !event.pic_struct) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct =3D=
 %x\n",
>  			event.bit_depth, event.pic_struct);
>  		iris_inst_change_state(inst, IRIS_INST_ERROR);

[Severity: Medium]
Does this regression accept 10-bit streams on 8-bit-only Gen1 hardware such
as QCM2290/AR50LT?

Earlier in iris_hfi_gen1_read_changed_params(), event.bit_depth =3D=3D 0x20=
002
unconditionally sets pixmp_op->pixelformat =3D V4L2_PIX_FMT_P010 without
checking platform 10-bit support, making the pixelformat check here always
true for 0x20002.  On QCM2290/AR50LT, which shares the Gen1 handlers but
supports neither 10-bit decode nor UBWC, 10-bit bitstreams will no longer
transition to IRIS_INST_ERROR and will instead program
HFI_COLOR_FORMAT_TP10_UBWC and HFI_COLOR_FORMAT_P010.

[ ... ]

> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media=
/platform/qcom/iris/iris_vidc.c
> index 0101983c45055..02ba14abca356 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -138,6 +138,8 @@ iris_m2m_queue_init(void *priv, struct vb2_queue *src=
_vq, struct vb2_queue *dst_
>  	dst_vq->drv_priv =3D inst;
>  	dst_vq->buf_struct_size =3D sizeof(struct iris_buffer);
>  	dst_vq->min_reqbufs_allocation =3D MIN_BUFFERS;
> +	if (inst->domain =3D=3D DECODER)
> +		dst_vq->max_num_buffers =3D 64;
>  	dst_vq->dev =3D inst->core->dev;
>  	dst_vq->lock =3D &inst->ctx_q_lock;

[Severity: Medium]
Can raising dst_vq->max_num_buffers to 64 corrupt frame timecode and
timestamp-source flags when more than 32 frames are in flight?

struct iris_inst still sizes tss[] to VIDEO_MAX_FRAME (32).  Once more than
32 OUTPUT buffers are queued while earlier CAPTURE buffers remain pending,
iris_set_ts_metadata() wraps metadata_idx modulo 32 and overwrites live
entries, causing iris_get_ts_metadata() to miss the match and copy the
latest input buffer's flags and timecode onto unrelated capture frames.

In addition, iris_hfi_gen1_set_num_bufs() still configures Gen1 firmware
with VIDEO_MAX_FRAME (32) buffers, and V4L2_CID_MIN_BUFFERS_FOR_CAPTURE in
iris_ctrls_init() remains capped at 32 so v4l2_ctrl_s_ctrl() silently fails
with -ERANGE if min_count exceeds 32.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179861828923.16808.=
2897437674128774030@163.com?part=3D2
