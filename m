Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832524;
	b=MrjHu/UokVMNNoSy5ru3RKjhtwYMuv2di/rmHj+88/SQ0dk1E9fc78YR0cgQ0CiJY/rv
	 4YI/d3Hte/akKuKyB8zg08QmiNP2WnLmjit8pnFrFyzZMiGkmUAhWxTZpvTMg/q2J19EV
	 KUJ1qckKY9S/lJ6N6tdIr+yBZOdJli8KdnIYy3DCoA74LDDkoTy+AXK+aJZ3Afi0/MN8F
	 +YjVHydN2FhywkW6WbD2MRnwFxG5KDeD5XXXg52Dj+5b/wJZBT8w/Kr858D51V4R+nC77
	 DmujCWDUOgFdhwRM47zcvIGVsBTy4l9ZtRx/feejlCUQ91hS/Ja5ueXAQVrseJv30EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=36X+HwPyUpkCxjfa0XXPA1KRrfyWexr5l70+oE5oG9Q=;
	b=O2X5QU8zQWknPQ/dKObuQjYqWYJlCPQh8OeL6xgtFjCymgwlSB+cZo2q3evAD5hXlvmO
	 o9Yb2pa1WyWolmtdoQvs96fath2vl+wC2R5WO50yj7BpHlCDa15HDKUc222KENydurcMQ
	 zPGLZzH+mBvYPCJTfP8bs21Wv/HFdsURpZBYldfRRJ9GBjiryojy6VcpYWuLdjf+/QWMv
	 dMFLXn+H2tKwXiQou3YNkOUKsj0+p635PcTjzbVDcCiRhNScmxHQsnn1ctffd5mWolAvf
	 EJnz37TmgWwC40UhY2DLULQ9pqja0iWm21ZfJDViQkn9x04OcKDLdg3ZQVKoh1YduJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXAeoUYM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4786F606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 19:42:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXAeoUYM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093A61F000C4;
	Fri,  1 Jan 2027 19:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798832524;
	bh=36X+HwPyUpkCxjfa0XXPA1KRrfyWexr5l70+oE5oG9Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cXAeoUYMwhKFOrpFUJfFBpQesXQREPynPFKZuDW8D5Nf0pgQT8sxwgpfvZvEfgd0k
	 9m8gncXm60hDX8LdB9T76mAtCq/HfIOwnOcRGlSCdsCDw+ocEychfBIC+WastFVl9O
	 nRu12DiYHR70D/yZDLsHDKLpAyzhT8a2IxE8WVciouVhpbqhcAHZYuDLh/Xtt5xe4X
	 1LvO+0SXzRBSxtgv/l2098g7DOGDkPY+zkcMv+5PYitgEjfKc/ma/IC78C20tHt0CP
	 7NNMrieh0bRT4Gt6ddtxw9BhmqZhu5uBIuFAy386r2T6Zj1DwBSgl19QQvC5Sce5NW
	 kxveJ6NIGy+Zg==
Message-ID: <sashiko-outbox-294981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] media: venus: venc: use static capture buffers and
 fix m2m double-submit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Edward Jessen" <edwardjessen@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20270101-venus-hfi3xx-v1-2-9d1590128219@gmail.com>
References: <20270101-venus-hfi3xx-v1-0-9d1590128219@gmail.com>
 <20270101-venus-hfi3xx-v1-2-9d1590128219@gmail.com>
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
Date: Fri, 01 Jan 2027 19:42:03 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [High] media: venus: venc: static V1/V3 mode breaks DMABUF/USERPTR and
  DMA lifetime
- [Medium] media: venus: venc: venc_create_bufs() breaks V4L2 UAPI with
  -ENOTTY
- [Medium] media: venus: venc_queue_setup() hardcodes min =3D 8 instead of
  querying HFI
- [Medium] media: venus: venc_start_streaming() corrupts vb2 done_list
  on submit error
- [Medium] media: venus: venc_start_streaming() lacks rollback on
  initial submit error
- [Medium] media: venus: data race on inst->enc_state in
  venc_start_streaming()
- [Low] media: venus: venus_helper_m2m_device_run() left as unused dead
  code
- [Low] media: venus: missing Fixes trailers for pre-existing encoder
  bugs
--

commit 4af809e1a53998255c8a2785940d41b593c77349
Author: Edward Jessen <edwardjessen@gmail.com>

> media: venus: venc: use static capture buffers and fix m2m double-submit
>
> HFI 1xx/3xx encoder firmware operates in static output buffer mode even
> when SYS_INIT capabilities advertise dynamic mode, and rejects mid-stream
> buffer allocation on CAPTURE. In addition, using
> venus_helper_m2m_device_run() re-submits buffers already queued by
> venus_helper_vb2_buf_queue(), triggering a firmware assertion in
> VBUF_ReleaseByPtrEx (vbuffer.c:1219).
>
> - Return false from is_dynamic_bufmode() for encoder sessions on
>   IS_V1() || IS_V3().
> - Reject VIDIOC_CREATE_BUFS on CAPTURE_MPLANE and enforce min =3D 8
>   capture buffers on IS_V1() || IS_V3().
> - Process initial queued capture and output buffers once in
>   venc_start_streaming() and use a no-op venc_m2m_device_run(), matching
>   vdec.c.
>
> Tested on Motorola Moto X4 (sdm630-motorola-payton, Venus 4.4 /
> VIDEO.VE.4.4-00060).
>
> Signed-off-by: Edward Jessen <edwardjessen@gmail.com>

[Severity: Low]
This fixes two pre-existing encoder bugs: treating HFI 1xx/3xx encoders as
using dynamic capture buffers and double-submitting buffers through
venus_helper_m2m_device_run().  Should this include:

  Fixes: f03835204f70 ("media: venus: helpers: rename a helper function and=
 use buffer mode from caps")
  Fixes: aaaa93eda64b ("[media] media: venus: venc: add video encoder files=
")

> diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/=
platform/qcom/venus/helpers.c
> index 59eee3dd9e06c..e58ed2085b885 100644
> --- a/drivers/media/platform/qcom/venus/helpers.c
> +++ b/drivers/media/platform/qcom/venus/helpers.c
> @@ -547,6 +547,15 @@ static bool is_dynamic_bufmode(struct venus_inst *in=
st)
>  	if (IS_V4(core) || IS_V6(core))
>  		return true;
> =20
> +	/*
> +	 * HFI 1xx/3xx encoder firmware does not implement
> +	 * HFI_PROPERTY_PARAM_BUFFER_ALLOC_MODE and operates in static output
> +	 * buffer mode even when SYS_INIT capabilities list dynamic mode.
> +	 */
> +	if (inst->session_type =3D=3D VIDC_SESSION_TYPE_ENC &&
> +	    (IS_V1(core) || IS_V3(core)))
> +		return false;
> +
>  	caps =3D venus_caps_by_codec(core, inst->hfi_codec, inst->session_type);
>  	if (!caps)
>  		return false;

[Severity: High]
Does switching V1/V3 encoders to static capture buffer mode break
V4L2_MEMORY_DMABUF and V4L2_MEMORY_USERPTR capture queues and leave stale
DMA addresses registered in firmware?

In static mode, session_register_bufs() registers inst->registeredbufs once
at streamon, while m2m_queue_init() still enables VB2_DMABUF and VB2_USERPTR
with min_queued_buffers =3D 1.  For those memory types, videobuf2 defers
buf_init until QBUF, and when userspace re-queues a buffer index with a new
dmabuf fd or userptr mid-stream, videobuf2 calls venc_buf_cleanup() and
immediately unmaps the old DMA mapping.

venc_buf_cleanup() only unlinks buf->reg_list without calling
hfi_session_unset_buffers(), leaving the unmapped DMA address registered in
the active firmware session (risking a firmware DMA use-after-free or IOMMU
fault).  Any capture buffers not queued before streamon are also submitted
to firmware without ever being registered.

Should dst_vq->io_modes be restricted to VB2_MMAP on IS_V1() || IS_V3(), or
should mid-stream DMA backing replacement be rejected?

> diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/pla=
tform/qcom/venus/venc.c
> index 79acf7c1ec9a3..0ee76204d57e5 100644
> --- a/drivers/media/platform/qcom/venus/venc.c
> +++ b/drivers/media/platform/qcom/venus/venc.c
> @@ -569,6 +569,18 @@ venc_encoder_cmd(struct file *file, void *fh, struct=
 v4l2_encoder_cmd *cmd)
>  	return ret;
>  }
> =20
> +static int venc_create_bufs(struct file *file, void *fh,
> +			    struct v4l2_create_buffers *b)
> +{
> +	struct venus_inst *inst =3D to_inst(file);
> +
> +	if (b->format.type =3D=3D V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
> +	    (IS_V1(inst->core) || IS_V3(inst->core)))
> +		return -ENOTTY;
> +
> +	return v4l2_m2m_ioctl_create_bufs(file, fh, b);
> +}

[Severity: Medium]
Does unconditionally returning -ENOTTY here break the V4L2
VIDIOC_CREATE_BUFS UAPI for V1/V3 capture queues?

VIDIOC_CREATE_BUFS with count =3D=3D 0 is required to validate format.type =
and
memory, populate index, capabilities, and max_num_buffers, and return 0.
Returning -ENOTTY short-circuits count =3D=3D 0 probes, rejects pre-streamon
buffer creation, and causes v4l2-compliance failures since the ioctl is
supported on the device.

Allowing count =3D=3D 0 through to v4l2_m2m_ioctl_create_bufs() and returni=
ng
-EBUSY only when count > 0 while streaming is active (updating
inst->num_output_bufs in venc_queue_setup() if pre-streamon creation is
permitted) would keep UAPI compliance.

[ ... ]

> @@ -1150,6 +1162,8 @@ static int venc_queue_setup(struct vb2_queue *q,
>  		inst->input_buf_size =3D sizes[0];
>  		break;
>  	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
> +		if (IS_V1(core) || IS_V3(core))
> +			min =3D 8;
>  		*num_planes =3D inst->fmt_cap->num_planes;
>  		*num_buffers =3D max(*num_buffers, min);
>  		inst->num_output_bufs =3D *num_buffers;

[Severity: Medium]
Why hardcode min =3D 8 for V1/V3 capture buffers instead of querying
HFI_BUFFER_OUTPUT via venus_helper_get_bufreq(), as venc_out_num_buffers()
already does for HFI_BUFFER_INPUT?

venc_queue_setup() has already initialized the HFI session via
venc_init_session().  Hardcoding 8 doubles minimum contiguous DMA capture
allocations on V1/V3 platforms when firmware needs fewer buffers, while
venc_verify_conf() will still fail streamon with -EINVAL if a configuration
requires more than 8.

[ ... ]

> @@ -1296,6 +1310,14 @@ static int venc_start_streaming(struct vb2_queue *=
q, unsigned int count)
>  	if (ret)
>  		goto error;
> =20
> +	ret =3D venus_helper_process_initial_cap_bufs(inst);
> +	if (ret)
> +		goto error;
> +
> +	ret =3D venus_helper_process_initial_out_bufs(inst);
> +	if (ret)
> +		goto error;

[Severity: Medium]
Can an error from venus_helper_process_initial_cap_bufs() or
venus_helper_process_initial_out_bufs() corrupt q->done_list?

Both helpers call return_buf_error() -> v4l2_m2m_buf_done(vbuf,
VB2_BUF_STATE_ERROR) when session_process_buf() fails, placing the buffer on
q->done_list before returning the error.  vb2_start_streaming() then hits
WARN_ON(!list_empty(&q->done_list)), and when invoked from vb2_core_qbuf()
(due to min_queued_buffers =3D 1) resets vb->state without unlinking
vb->done_entry, corrupting q->done_list on a later completion.  When the
failing buffer belongs to the opposite queue from q->type, the error path
also leaves earlier opposite-queue buffers in firmware and unsubmitted ones
stranded.

[Severity: Medium]
Does jumping to error: after venus_helper_vb2_start_streaming() succeeds
permanently leak inst->internalbufs and leave the HFI session running?

The error path only returns buffers on q->type and clears streamon_out or
streamon_cap, without calling hfi_session_stop(), hfi_session_unload_res(),
venus_helper_unregister_bufs(), or venus_helper_intbufs_free().  Because
inst->streamon_out & inst->streamon_cap is then false,
venus_helper_vb2_stop_streaming() skips all teardown, and neither
venc_release_session() nor venus_close_common() frees inst->internalbufs,
leaking those DMA allocations while firmware still holds registered capture
buffer addresses.

> +
>  	inst->enc_state =3D VENUS_ENC_STATE_ENCODING;

[Severity: Medium]
Can submitting initial buffers before setting inst->enc_state =3D
VENUS_ENC_STATE_ENCODING race with venc_buf_done() and leave the new stream
stuck in VENUS_ENC_STATE_STOPPED?

venus_helper_vb2_stop_streaming() does not reset inst->enc_state, so reusing
an encoder fd that stopped mid-drain leaves it at VENUS_ENC_STATE_DRAIN.
venc_buf_done() runs in venus_isr_thread() without inst->lock:

CPU0                                  CPU1 (venus_isr_thread)
venc_start_streaming()
  venus_helper_process_initial_out_bufs()
    session_process_buf() [EOS]
                                      venc_buf_done()
                                        if (LAST && enc_state =3D=3D DRAIN)
  inst->enc_state =3D ENCODING;
                                          enc_state =3D STOPPED; <-- clobber

Once clobbered to VENUS_ENC_STATE_STOPPED, all subsequent queued buffers are
completed with zero payload instead of being encoded.  Setting
inst->enc_state =3D VENUS_ENC_STATE_ENCODING before submitting initial buff=
ers
avoids this race.

[ ... ]

> @@ -1403,8 +1425,12 @@ static const struct hfi_inst_ops venc_hfi_ops =3D {
>  	.event_notify =3D venc_event_notify,
>  };
> =20
> +static void venc_m2m_device_run(void *priv)
> +{
> +}
> +
>  static const struct v4l2_m2m_ops venc_m2m_ops =3D {
> -	.device_run =3D venus_helper_m2m_device_run,
> +	.device_run =3D venc_m2m_device_run,
>  	.job_abort =3D venus_helper_m2m_job_abort,
>  };

[Severity: Low]
With venc_m2m_ops.device_run switched to venc_m2m_device_run(),
venus_helper_m2m_device_run() has no callers left in the tree.  Should its
definition and EXPORT_SYMBOL_GPL() in helpers.c and its declaration in
helpers.h be removed (or turned into a shared no-op helper for vdec.c and
venc.c)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-venus-hfi3=
xx-v1-0-9d1590128219@gmail.com?part=3D2
