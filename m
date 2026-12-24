Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110409;
	b=gF7BjIXXboE+aDxwDj65VciepyCv74CFvTHTl4dwXGIoHkM5COFexmHjbduwbsP9X41s
	 kN+eobSAo+c4YaJA0E58r3GJjKLAWxZJfxE7DlCBY7d8OHiebd9DhFGc9moIEXkhjzOeF
	 JgyQkU6TpDZorfY7qiZpjuXipT9Ywe84MrDIQ2purcUQtKs0sxeLD34Yf77ryWFsm7fxA
	 o74DSJauc2bC9DH3wv3UUoRWWYgARqeU6Yyawyo7kMSqrrSu/I9XysPFlYVHhBIfJ4EQZ
	 ib8+4FSiVQPBJaS1EPLE9n8epz1CdkzPeWLFpE9F+7DXl/Hpue9i2EwDk2mXHtiWLRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vK3JZM4WT65hqCXV0PH6luc7KzD7zv7syN6lANaVm2M=;
	b=UtkPTf0YoItfhvbjB3xo9hXbLdBQlbeZdAk0v41SfHCJgOqGW936xoWOH3+G6/0y5ssY
	 khc1tynJDxZ65XfDd3IQVlil9N6RIWPGWlcv/R47mFsCdscMbTMn4HRHNwDlrrr5+3hd2
	 7HpeRBFpu4h5iErjqnAtZY5VgbDJYopURTMNq1ftk3L8AVLA4CRiO9vrIgmlicM3tqOmy
	 92yr9sNo+TQl0bfKUpkd9cf2H9LXAdMqnQgcWUyXbiky/2SAEGDM/gMvMq2jE59p8Vr36
	 A1PWfLEFemsvyC2rt23ejqBwCJbAg0k4bEQiIehYEpBg36ZadWD9D6OJ1jZNSk6otkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGuGsFtB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AD8606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:06:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jGuGsFtB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC8E21F000D9;
	Thu, 24 Dec 2026 11:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110408;
	bh=vK3JZM4WT65hqCXV0PH6luc7KzD7zv7syN6lANaVm2M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jGuGsFtB4x6DwQLhTwcmrwfMCYKcoLJQ2apFOgFSaR99PZvZDv0vCgf3Ye2ggSXyn
	 /MoWX2SIv05uAWjX+hgC+s8hHD+Ltrt2NSlf6q/WvqTfBvR2AbFVeMKqr2FSlQ5laj
	 OMv5TvPffIv0c1C5AAEF0CXBDLFM+yKWuchxIdg+glcHoot9Y+/wVTNtSBPsVcbYe+
	 vjAQ5Y5/M8H/mHk71NWVVxZBdoQcScQBSRdtTj6jliUCxEw8qlbdEYOWgLyepF/uFV
	 2oSx/J8lcbU1REGCf+PtdWAzkhZc1AlmD1+vOZdKgMF4C27Vi+/8NzJcaw4ua1IMR0
	 OQQH0dx34c9vg==
Message-ID: <sashiko-outbox-287221@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] media: iris: requeue the DPBs when
 V4L2_DEC_CMD_START ends a drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Rapaille" <alexandre@rapaille.org>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261224-iris-gen1-seq-unchanged-v2-2-82cafe095ddd@rapaille.org>
References: <20261224-iris-gen1-seq-unchanged-v2-0-82cafe095ddd@rapaille.org>
 <20261224-iris-gen1-seq-unchanged-v2-2-82cafe095ddd@rapaille.org>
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
Date: Thu, 24 Dec 2026 11:06:47 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] media: iris: missing IRIS_INST_ERROR check before flush wait
  in START
- [Medium] media: iris: iris_vdec_start_cmd() skips IRIS_INST_ERROR
  check after flush
- [Medium] media: iris: flush_completion race and stale done in Gen1
  drain/DRC
- [Medium] media: iris: iris_vdec_start_cmd() ignores flush/sub_state
  changes after wait
--

commit ff9bad6338e510e5c977facdb04d3f6d91f15f8d
Author: Alexandre Rapaille <alexandre@rapaille.org>

media: iris: requeue the DPBs when V4L2_DEC_CMD_START ends a drain

This commit waits for the Gen1 drain flush to complete and requeues internal
DPB buffers in iris_vdec_start_cmd(), serializes iris_dec_cmd() with
STREAMOFF using inst->ctx_q_lock, and avoids overwriting size metadata on
returned DPBs.

> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media=
/platform/qcom/iris/iris_vdec.c
> index cd8ed15dc3cac..ae7b32dbb3faa 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> @@ -483,6 +483,15 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
> =20
>  	dst_vq =3D v4l2_m2m_get_dst_vq(inst->m2m_ctx);
> =20
> +	/* the DPBs come back with the flush at the end of a Gen1 drain */
> +	if (iris_drain_pending(inst) && inst->flush_responses_pending) {
> +		ret =3D iris_wait_for_session_response(inst, true);
> +		if (ret)
> +			return ret;
> +		if (inst->state =3D=3D IRIS_INST_ERROR)
> +			return -EBUSY;
> +	}
> +
>  	if (inst->sub_state & IRIS_INST_SUB_DRC &&
>  	    inst->sub_state & IRIS_INST_SUB_DRC_LAST) {
>  		vb2_clear_last_buffer_dequeued(dst_vq);

[Severity: Medium]
Can this block until timeout when the instance is already in IRIS_INST_ERRO=
R?

If a fatal session error (such as iris_hfi_gen1_event_session_error()) puts
the instance into IRIS_INST_ERROR after HFI_BUFFERFLAG_EOS queues the flush,
inst->flush_completion is never completed and inst->flush_responses_pending
stays non-zero.  Because iris_dec_cmd() only rejects IRIS_INST_DEINIT, a
subsequent V4L2_DEC_CMD_START enters this wait and stalls for
HW_RESPONSE_TIMEOUT_VALUE (1000 ms) while holding inst->ctx_q_lock, blocking
concurrent queue ioctls before returning -ETIMEDOUT instead of -EBUSY.

[Severity: Medium]
What happens if the flush fails before V4L2_DEC_CMD_START runs?

When HFI_MSG_SESSION_FLUSH returns with shdr->error_type !=3D HFI_ERR_NONE,
iris_hfi_gen1_handle_response() transitions inst->state to IRIS_INST_ERROR
and decrements inst->flush_responses_pending back to 0.  A later
V4L2_DEC_CMD_START then skips this block and its IRIS_INST_ERROR check,
marks DPBs BUF_ATTR_DEFERRED, clears last_buffer_dequeued, and calls
iris_inst_change_sub_state(), which returns 0 without clearing sub_state
when in IRIS_INST_ERROR.  The ioctl silently succeeds instead of returning
-EBUSY, leaving stale drain sub-states set.

Checking for IRIS_INST_ERROR unconditionally before the flush wait (or in
iris_dec_cmd()) would cover both cases.

[Severity: Medium]
Can reinit_completion(&inst->flush_completion) in the HFI response thread
race with this wait?

iris_wait_for_session_response() drops inst->lock across
wait_for_completion_timeout(&inst->flush_completion, ...).  While
inst->ctx_q_lock serializes V4L2_DEC_CMD_START with STREAMOFF, the HFI
response thread only acquires inst->lock:

V4L2_DEC_CMD_START            HFI response thread
iris_vdec_start_cmd()
  iris_wait_for_session_response()
    mutex_unlock(&inst->lock)
    wait_for_completion_timeout()
                              iris_hfi_gen1_handle_response()
                                mutex_lock(&inst->lock)
                                iris_hfi_gen1_session_ftb_done()
                                  reinit_completion(...)
                                    <-- unlocked x->done =3D 0

Because reinit_completion() writes x->done =3D 0 without x->wait.lock, it
races with complete() and do_wait_for_common(), risking a lost wakeup (a
timeout into IRIS_INST_ERROR) or underflowing x->done to UINT_MAX and
breaking later flush waits.

Separately, if a drain flush completes before V4L2_DEC_CMD_START runs,
flush_completion.done remains 1; a subsequent DRC flush from
iris_hfi_gen1_event_seq_changed() increments flush_responses_pending without
reinitializing flush_completion, so this wait can immediately consume the
stale completion while the DRC flush is still in flight.

[Severity: Medium]
Should this re-check flush_responses_pending and sub_state in a loop after
iris_wait_for_session_response() reacquires inst->lock?

Because inst->lock is dropped during the wait, the HFI response thread can
process another EOS or HFI_EVENT_SESSION_SEQUENCE_CHANGED packet before
iris_vdec_start_cmd() reacquires it:

V4L2_DEC_CMD_START          HFI response thread
iris_vdec_start_cmd()
  iris_wait_for_session_response()
    mutex_unlock(&inst->lock)
    wait_for_completion_timeout()
                            HFI_MSG_SESSION_FLUSH -> complete()
                            HFI_EVENT_SESSION_SEQUENCE_CHANGED
                              flush_responses_pending++
                              set IRIS_INST_SUB_DRC | IRIS_INST_SUB_DRC_LAST
    mutex_lock(&inst->lock)
  enters DRC branch           <-- skips DPB requeue, flush still pending

With a single if check, iris_vdec_start_cmd() can either requeue DPBs while
a new flush is still in flight or divert into the DRC branch, skipping
iris_queue_internal_buffers(), leaving IRIS_INST_SUB_DRAIN and
IRIS_INST_SUB_DRAIN_LAST set, and calling session_resume_drc() before the
flush completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-iris-gen1-=
seq-unchanged-v2-0-82cafe095ddd@rapaille.org?part=3D2
