Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798832288;
	b=fjVt5EaWKK3IXm7llcDP4fb9wOjlxfVoqM7qJtvimT75fDcKzyQzPFf0HcvSWHte7AR2
	 T6K7+ffPtTLy6XN6Q9DKek/lDDsnPothwVx63YmUsJo4+RhtYnPF9ylnkJmn/dMynV+Sg
	 GdlpocddvVtRAV4gexxtK8MQ11CNjKIrsmgzhohuusjBjBB3L1jDCC5j6UKmZQDzZoYh8
	 s2G7NkxSS1EF46Kr2zN7/aK5p7atZ7AzmVgaoJvQ4htuEWpWqPmOJp4ykoW1w6TZMrKTm
	 AwgneqY3vM/nADtWT9nvCDV1HCBMLm4UbffSmXEGDiWwFs1dlbsrGRuwQUlCTT9jeNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798832288;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tdB1uROcqf4cJhMfcEvCAWeDelGDWsYeRJes1odz2Zk=;
	b=atx2CSebIkBNzOprSAMByRFEyA2vzXzSOw5UUNTCTSrHkNW93zSwH5bcH74OsJLZcSYg
	 gsvwpWwOqmQouG6OnrH1rtBkFalvT6ECvqz+/TPftT+5i9Tmj6B30uw5oDDkC28/EfHpt
	 ErFBuuboF3CNkKQ3BQX4g3y6V1Ta2pdbQelOuSw+Uh+9DNdINhk6IJ2alQYu5w0pP5tHo
	 bvO5ytXGW8uhNBsEGh5HNc0iOUMBbSxqGIIEBdAbNLI57Rne+ARnVombIgD5CUyTJsoXm
	 op79hwxd7zwFNyUNyvJy3nCUuttYlYPash+n4z9N3KL0UrWm5pm7JPiT9cMwvdhXOWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZyrOjbM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 835C0606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 19:38:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZyrOjbM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D13A1F000C4;
	Fri,  1 Jan 2027 19:38:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798832288;
	bh=tdB1uROcqf4cJhMfcEvCAWeDelGDWsYeRJes1odz2Zk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fZyrOjbMtbbt1pJeLWrUhIb3fkIWp1PfVB9XGDgGhj7kom7fGpNsMLeGRzip9f2dv
	 6vpX0kCgetYDNZMwZmiKyud2clIXWPjw5h1V5jy3+ZRMTlx8hL5nXozGu9o2qZgNIE
	 gD0X0MuNpuYaFlrlEh4ZmT7p7tWRWeCXncEfn9BFPYZWn8ZddXO4UgYrAkeFtQoeFr
	 qpYeEReC7JsBef8IIoofScro4Awr0ywQ6rR6JjmebJt76UryNIvy7BwIrzgxYoWgAV
	 RnSCg5FqiLFXbHIYapjiW5nxHca9haIyTZh7FpxqgnfwbxPy26BdM0who1nSGYvIH3
	 ZaT/Qh6Z3OXhQ==
Message-ID: <sashiko-outbox-294979@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] media: venus: handle untagged EOS FBD and queue
 V4L2_EVENT_EOS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Edward Jessen" <edwardjessen@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20270101-venus-hfi3xx-v1-3-9d1590128219@gmail.com>
References: <20270101-venus-hfi3xx-v1-0-9d1590128219@gmail.com>
 <20270101-venus-hfi3xx-v1-3-9d1590128219@gmail.com>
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
Date: Fri, 01 Jan 2027 19:38:07 +0000

Thank you for your contribution! Sashiko AI review found 14 potential
issues to consider:
- [Critical] media: venus: vdec_buf_done() leaves popped READONLY buf on
  delayed_process
- [High] media: venus: untagged EOS fallback steals firmware-owned DMA
  capture buffers
- [High] media: venus: vdec_vb2_buf_queue() sends spurious LAST/EOS on
  initial STREAMON
- [High] media: venus: vdec_buf_done() misroutes DPB EOS FBDs and leaks
  DPB buffers
- [High] media: venus: unlocked dst_buf_remove in buf_done() races with
  rdy_queue
- [High] media: venus: stale STOPPED state breaks encoder
  STREAMOFF/STREAMON restart
- [Medium] media: venus: untagged EOS fallback lacks validation and
  leaks FBD metadata
- [Medium] media: venus: vdec queues duplicate V4L2_EVENT_EOS on
  empty-queue untagged EOS
- [Medium] media: venus: stale next_buf_last wedges vdec_start_output()
  in DRC after seek
- [Medium] media: venus: untagged EOS outside DRAIN state fails to
  deliver LAST flag
- [Medium] media: venus: unlocked state/queue races between buf_done()
  and buf_queue()
- [Medium] media: venus: OUTPUT buffers submitted to firmware in
  VENUS_ENC_STATE_STOPPED
- [Medium] media: venus: venc_vb2_buf_queue() tags multiple STOPPED
  buffers as LAST
- [Low] media: venus: missing Fixes trailers for encoder and decoder EOS
  drain fixes
--

commit a76d535484e06588081c59edf6fd78b6c7d427bf
Author: Edward Jessen <edwardjessen@gmail.com>

> media: venus: handle untagged EOS FBD and queue V4L2_EVENT_EOS
>
> When draining on HFI 3xx, firmware can return an EOS FBD packet with
> packet_buffer =3D 0 and output_tag =3D -1. venus_helper_find_buf() returns
> NULL for this packet, leaving the drain hanging and never signaling
> V4L2_EVENT_EOS to userspace.
>
> Handle untagged V4L2_BUF_FLAG_LAST FBD packets in vdec_buf_done() and
> venc_buf_done() by popping an available CAPTURE buffer (or setting
> next_buf_last in vdec) and queueing V4L2_EVENT_EOS. Also ensure queued
> CAPTURE buffers in VENUS_ENC_STATE_STOPPED carry V4L2_BUF_FLAG_LAST and
> deliver next_buf_last in VENUS_DEC_STATE_STOPPED.
>
> Tested on Motorola Moto X4 (sdm630-motorola-payton, Venus 4.4 /
> VIDEO.VE.4.4-00060).
>
> Signed-off-by: Edward Jessen <edwardjessen@gmail.com>

[Severity: Low]
This fixes drain hangs and missing V4L2_EVENT_EOS / V4L2_BUF_FLAG_LAST
handling in both the encoder and decoder.  Should this include:

  Fixes: 7493db46e4c4 ("venus: venc: add handling for VIDIOC_ENCODER_CMD")
  Fixes: e69b987a9759 ("media: venus: reimplement decoder stop command")

> diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/pla=
tform/qcom/venus/vdec.c
> index 6a43ea191da15..3be99c1d15ff5 100644
> --- a/drivers/media/platform/qcom/venus/vdec.c
> +++ b/drivers/media/platform/qcom/venus/vdec.c
> @@ -1382,7 +1382,8 @@ static void vdec_vb2_buf_queue(struct vb2_buffer *v=
b)
>  	mutex_lock(&inst->lock);
> =20
>  	if (inst->next_buf_last && V4L2_TYPE_IS_CAPTURE(vb->vb2_queue->type) &&
> -	    inst->codec_state =3D=3D VENUS_DEC_STATE_DRC) {
> +	    (inst->codec_state =3D=3D VENUS_DEC_STATE_DRC ||
> +	     inst->codec_state =3D=3D VENUS_DEC_STATE_STOPPED)) {
>  		vbuf->flags |=3D V4L2_BUF_FLAG_LAST;
>  		vbuf->sequence =3D inst->sequence_cap++;
>  		vbuf->field =3D V4L2_FIELD_NONE;

[Severity: High]
Does matching VENUS_DEC_STATE_STOPPED here break initial decoder startup?

During initial header parsing, vdec_event_change() sets inst->next_buf_last
to true, and vdec_queue_setup() then transitions inst->codec_state from
VENUS_DEC_STATE_CAPTURE_SETUP to VENUS_DEC_STATE_STOPPED.  On the first
VIDIOC_STREAMON, vb2_start_streaming() calls vdec_vb2_buf_queue() on every
pre-queued capture buffer before vdec_start_capture() clears
inst->next_buf_last.

That completes the first capture buffer empty with V4L2_BUF_FLAG_LAST and
queues a spurious V4L2_EVENT_EOS, causing subsequent VIDIOC_DQBUF calls to
fail immediately with -EPIPE.  The same regression hits post-DRC capture
restarts.

[ ... ]

> @@ -1425,6 +1426,21 @@ static void vdec_buf_done(struct venus_inst *inst,=
 unsigned int buf_type,
>  		type =3D V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
> =20
>  	vbuf =3D venus_helper_find_buf(inst, type, tag);
> +	if (!vbuf && type =3D=3D V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE &&
> +	    (flags & V4L2_BUF_FLAG_LAST)) {
> +		vbuf =3D v4l2_m2m_dst_buf_remove(inst->m2m_ctx);

[Severity: High]
Can v4l2_m2m_dst_buf_remove() steal a capture buffer that Venus firmware
still owns?

Buffers queued through venus_helper_vb2_buf_queue() stay on
m2m_ctx->cap_q_ctx.rdy_queue while firmware holds their DMA addresses.
Popping one on an untagged EOS FBD returns it to userspace while firmware
still owns it, and once codec_state moves to VENUS_DEC_STATE_STOPPED,
vdec_stop_capture() skips hfi_session_flush(), so STREAMOFF + REQBUFS(0)
unmaps and frees DMA buffers still in use by firmware.

The same v4l2_m2m_dst_buf_remove() call in venc_buf_done() has the same
ownership problem, and resuming with V4L2_DEC_CMD_START or
V4L2_ENC_CMD_START resubmits the same DMA address and index tag a second
time.

[Severity: Critical]
What happens if v4l2_m2m_dst_buf_remove() pops a buffer that is still
linked on inst->delayed_process?

When a capture buffer with HFI_BUFFERFLAG_READONLY is re-queued,
venus_helper_vb2_buf_queue() places it on cap_q_ctx.rdy_queue and
is_buf_refed() links buf->ref_list onto inst->delayed_process.  Removing
it here and completing it to userspace leaves buf->ref_list linked.

If userspace then calls VIDIOC_STREAMOFF and VIDIOC_REQBUFS(0) on capture
while output remains active, vdec_buf_cleanup() only unlinks buf->reg_list
and __vb2_queue_free() frees struct venus_buffer, causing a kernel heap
use-after-free when delayed_process_buf_func() later walks
inst->delayed_process.  Re-queuing the buffer while HFI_BUFFERFLAG_READONLY
is still set also corrupts inst->delayed_process.

[Severity: High]
Does this intercept split-mode DPB EOS FBDs before
venus_helper_change_dpb_owner() can run?

On Venus v4/v6 and >1080p v3, both inst->dpb_buftype and inst->opb_buftype
map to V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE, and DPB tags (>=3D VB2_MAX_FRAME)
always make venus_helper_find_buf() return NULL.  Without checking
buf_type !=3D inst->dpb_buftype (or tag =3D=3D (u32)-1), a DPB FBD carrying
V4L2_BUF_FLAG_LAST hijacks an unrelated OPB capture buffer or ends drain
early.

Because venus_helper_change_dpb_owner() is bypassed in both branches,
dpb_buf->owned_by stays FIRMWARE and venus_helper_free_dpb_bufs() skips
freeing it, permanently leaking struct intbuf and its dma_alloc_attrs()
buffer on vdec_close().

[Severity: High]
Can this unlocked v4l2_m2m_dst_buf_remove() race with
venus_helper_vb2_buf_queue() on cap_q_ctx.rdy_queue?

vdec_buf_done() and venc_buf_done() run from venus_isr_thread() without
inst->lock, while venus_helper_vb2_buf_queue() publishes vbuf on
cap_q_ctx.rdy_queue before calling session_process_buf():

CPU0 (venus_isr_thread)               CPU1 (VIDIOC_QBUF)
                                      venus_helper_vb2_buf_queue()
                                        v4l2_m2m_buf_queue(m2m_ctx, vbuf)
vdec_buf_done()
  v4l2_m2m_dst_buf_remove(m2m_ctx)
  v4l2_m2m_buf_done(vbuf, ...)
                                        session_process_buf(inst, vbuf)
                                          <-- submits completed buffer
                                        return_buf_error(inst, vbuf)
                                          v4l2_m2m_dst_buf_remove_by_buf()
                                            <-- list_del() on LIST_POISON

On error this crashes on LIST_POISON, underflows num_rdy, and calls
v4l2_m2m_buf_done() twice; the same race exists in venc_buf_done() and
against the unlocked v4l2_m2m_for_each_dst_buf_safe() loop in
venus_helper_process_initial_cap_bufs().

> +		if (!vbuf) {
> +			const struct v4l2_event ev =3D { .type =3D V4L2_EVENT_EOS };
> +
> +			inst->next_buf_last =3D true;
> +			if (inst->codec_state =3D=3D VENUS_DEC_STATE_DRAIN) {
> +				inst->drain_active =3D false;
> +				inst->codec_state =3D VENUS_DEC_STATE_STOPPED;
> +			}
> +			v4l2_event_queue_fh(&inst->fh, &ev);
> +			return;
> +		}
> +	}
>  	if (!vbuf) {
>  		venus_helper_change_dpb_owner(inst, vbuf, type, buf_type, tag);
>  		return;

[Severity: Medium]
Should this fallback verify packet_buffer =3D=3D 0, tag =3D=3D (u32)-1, and=
 drain
state, and avoid applying FBD metadata onto the popped buffer?

When v4l2_m2m_dst_buf_remove() succeeds, both vdec_buf_done() and
venc_buf_done() fall through to the normal completion path and apply
bytesused, data_offset, timestamp_us, and hfi_flags (including
HFI_BUFFERFLAG_READONLY in vdec) from the untagged FBD onto an unrelated
buffer firmware never populated, which can expose stale DMA memory or
taint the buffer.  Outside drain state, unmatched V4L2_BUF_FLAG_LAST FBDs
also emit spurious V4L2_EVENT_EOS events.

[Severity: Medium]
Does this queue two V4L2_EVENT_EOS events for a single empty-queue drain?

vdec_buf_done() queues V4L2_EVENT_EOS here while setting
inst->next_buf_last =3D true and entering VENUS_DEC_STATE_STOPPED, and then
vdec_vb2_buf_queue() queues V4L2_EVENT_EOS a second time when the next
capture buffer arrives.  Because vdec_subscribe_event() subscribes
V4L2_EVENT_EOS with 2 slots and no merge callback, userspace receives both
events.

[Severity: Medium]
Can inst->next_buf_last stay stale and wedge vdec_start_output() in
VENUS_DEC_STATE_DRC after a seek?

Neither vdec_stop_output() nor V4L2_DEC_CMD_START clears
inst->next_buf_last.  If userspace reacts to V4L2_EVENT_EOS by seeking
(STREAMOFF/STREAMON on output) before queuing another capture buffer,
vdec_start_output() treats inst->next_buf_last as an active DRC, enters
VENUS_DEC_STATE_DRC without calling venus_helper_queue_dpb_bufs(), and
venus_helper_vb2_buf_queue() then drops all subsequent capture buffers.

[Severity: Medium]
What happens if an untagged EOS FBD arrives with an empty capture queue
after a zero-byte output buffer EOS?

Both vdec and venc set allow_zero_bytesused =3D 1, and session_process_buf()
sends HFI_BUFFERFLAG_EOS for zero-byte output buffers while leaving state
in VENUS_DEC_STATE_DECODING / VENUS_ENC_STATE_ENCODING.  Because the
transition to STOPPED is gated on DRAIN in both vdec_buf_done() and
venc_buf_done(), the next queued capture buffer is never marked
V4L2_BUF_FLAG_LAST and drain hangs (leaving inst->next_buf_last stuck true
in vdec).

[Severity: Medium]
Can unlocked updates to inst->codec_state and inst->next_buf_last race
with vdec_vb2_buf_queue() and hang drain?

vdec_buf_done() runs without inst->lock while vdec_vb2_buf_queue() checks
state under inst->lock:

CPU0 (venus_isr_thread)               CPU1 (VIDIOC_QBUF)
                                      vdec_vb2_buf_queue()
                                        mutex_lock(&inst->lock)
                                        next_buf_last && STOPPED -> false
vdec_buf_done()
  v4l2_m2m_dst_buf_remove() -> NULL
  inst->next_buf_last =3D true
  inst->codec_state =3D STOPPED
  v4l2_event_queue_fh(EOS)
                                        venus_helper_vb2_buf_queue(vb)
                                          <-- queued to fw after EOS

The same race occurs between venc_buf_done() and venc_vb2_buf_queue(), and
a fast untagged EOS FBD can also race with vdec_decoder_cmd() /
venc_encoder_cmd() setting DRAIN after hfi_session_process_buf(), leaving
the session stuck in DRAIN.  Note that buf_done() cannot simply take
inst->lock because stop paths hold it across blocking HFI waits; a
dedicated spinlock would be needed to synchronize these fields.

> diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/pla=
tform/qcom/venus/venc.c
> index 0ee76204d57e5..67ada787b0ee5 100644
> --- a/drivers/media/platform/qcom/venus/venc.c
> +++ b/drivers/media/platform/qcom/venus/venc.c
> @@ -1345,7 +1345,9 @@ static void venc_vb2_buf_queue(struct vb2_buffer *v=
b)
> =20
>  	mutex_lock(&inst->lock);
> =20
> -	if (inst->enc_state =3D=3D VENUS_ENC_STATE_STOPPED) {
> +	if (inst->enc_state =3D=3D VENUS_ENC_STATE_STOPPED &&
> +	    V4L2_TYPE_IS_CAPTURE(vb->vb2_queue->type)) {
> +		vbuf->flags |=3D V4L2_BUF_FLAG_LAST;
>  		vbuf->sequence =3D inst->sequence_cap++;
>  		vbuf->field =3D V4L2_FIELD_NONE;
>  		vb2_set_plane_payload(vb, 0, 0);

[Severity: High]
Does setting V4L2_BUF_FLAG_LAST here break restarting the encoder via
VIDIOC_STREAMOFF and VIDIOC_STREAMON after a drain?

venus_helper_vb2_stop_streaming() never clears inst->enc_state from
VENUS_ENC_STATE_STOPPED, and dst_vq->min_queued_buffers is 1, so
vb2_start_streaming() invokes venc_vb2_buf_queue() on pre-queued capture
buffers before venc_start_streaming() resets inst->enc_state to
VENUS_ENC_STATE_ENCODING.  Those buffers are immediately completed empty
with V4L2_BUF_FLAG_LAST, causing subsequent VIDIOC_DQBUF calls on the
restarted stream to fail with -EPIPE.

[Severity: Medium]
Does restricting this check to capture buffers cause output buffers queued
in VENUS_ENC_STATE_STOPPED to be submitted to firmware immediately?

venus_helper_vb2_buf_queue() does not check VENUS_ENC_STATE_STOPPED and
calls session_process_buf() while both queues are still streaming.  That
violates the V4L2 stateful encoder specification (stopped encoders must
accept but not process newly queued output buffers until restart) and is
not mentioned in the commit message.

[Severity: Medium]
Can venc_vb2_buf_queue() tag multiple capture buffers with
V4L2_BUF_FLAG_LAST and break V4L2_ENC_CMD_START?

Unlike vdec's one-shot inst->next_buf_last, every capture buffer queued
while in VENUS_ENC_STATE_STOPPED is completed onto cap_q->done_list with
V4L2_BUF_FLAG_LAST.  When userspace resumes with V4L2_ENC_CMD_START,
vb2_clear_last_buffer_dequeued() does not flush cap_q->done_list, so the
next VIDIOC_DQBUF dequeues a stale LAST buffer and subsequent dequeues
fail with -EPIPE.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-venus-hfi3=
xx-v1-0-9d1590128219@gmail.com?part=3D3
