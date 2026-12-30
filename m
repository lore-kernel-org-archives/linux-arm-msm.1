Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620142;
	b=Mzv7fn4dhxEtMlDZKddVyDoFzx6Nou0WzigIHz0z114y3VRd+VOsTtFybwvibEF/fF9g
	 RfhG+Nc1jgAw8/T1yYtWsquiucUjpQ0wcbHEOw2nUjQlS+uWDnfRrdpbT8XdxLXbMNZvF
	 ZeylxiRVUuwc8qE9GzKuy+bEYXAehfqxDixr/DFVs7eAhf64PzYU9F4g7TpSBLxOCH0mm
	 +omBC+3EJzHMO2F3GMkCJYOr1G9j/t4tZvDV0bYC+ghqglxLMY7h8dicM65SinrG4Kd/o
	 nUoXoXrh1ByEcFo6/NknnpJdLEC3R9CpBOvy4fMKJzIQGNMjTxZVJdsO5PLQXNUh6eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620142;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MPpUY1vDJxU1bz3hXp77ckGIKSVAUZyoTdyz9guYBQU=;
	b=4jj+4XcLM/YTxXSri9tCxr5foUnJuy1GgMAP4IOHeprGUXxVeciO7JCQv8CW5PaEswUV
	 lptcgguwIa9rsRO5MfOss9btk8mSKt9hCNj2UuQMSIxjF4BayGeU/X/7HFARk0oWHxas2
	 GJ0qZuSTXkFY1cByuIXKGYW/pCsLN1Za96U9rLhiCGd2yP0e+FpsLDFtVg21dSuKqDnzb
	 WxQBv/v8lGDVdV21ctpIRmcbqELxoH0LdGjtx9J363ivb+rsKmJFUqpw7SXL2luTtqZIz
	 aZ+ic/Ql17/QVg4nucAJVQWPnp5VajJAquQ9tE5CD95mdtyO5vhqItDhOfxydC0pfPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTXajhpz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1973D606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lTXajhpz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD5AB1F000DA;
	Wed, 30 Dec 2026 08:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798620142;
	bh=MPpUY1vDJxU1bz3hXp77ckGIKSVAUZyoTdyz9guYBQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lTXajhpzAxHe04WrBRO5CH5vWDHUUpiD46enaBBIxfo1C2mRSRu+fRvzCeQjCNxhA
	 W+GKNVLInB+qgr3gIYXmdK9213Jd3ln7PC/JhaWT97Zon4wQ5BazaZo9+MypsckzCa
	 KF1LDXUCJr7pEptChKqkyJaDRieOWTSvlgCAZJM1igb2c46KU5Jxw1P7QA3HyJGK0L
	 NOwIAoOMuI3V5Ak+XJDzlewghyRDpwx+uVdNk3WC2bHD2tmEm0g9TjGPpzemeCmoix
	 aN2666Dkr7US4xYNI8Xho0Qz7aoSnvxEeQL7bMNLFrCtEH/tVeqZgsHJ48so6jC75c
	 +oP/fqCKPKtQw==
Message-ID: <sashiko-outbox-292505@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/1] media: iris: fix SM8250 HFI Gen1 decode EOS and
 drain handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <179861919574.6276.15289203165597266442@163.com>
References: <179861919524.6276.1601401174261651784@163.com>
 <179861919574.6276.15289203165597266442@163.com>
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
Date: Wed, 30 Dec 2026 08:42:21 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] media: iris: NULL EOS quirk lacks firmware check and matches
  SM8350/SC8280XP
- [High] media: iris: separate drain EOS hijacks queued capture buffer 0
  in ftb_done()
- [Medium] media: iris: duplicate drain EOS re-triggers flush in
  ftb_done()
- [Medium] media: iris: iris_hfi_gen1_session_ftb_done() ignores flush
  write failure
- [Low] media: iris: missing Fixes trailers for SM8250 drain regressions
--

commit 82d9e969c855c4b46e121b91e8db50abb1055673
Author: River Zhou <riverzhou2000@163.com>

> media: iris: fix SM8250 HFI Gen1 decode EOS and drain handling
>
> The SM8250 Venus firmware used by the Lenovo Legion Y700 needs a NULL EOS
> input address for H.264/HEVC decode. It can also report the drain EOS
> separately from an actual capture buffer, and emit a duplicate zero-length
> capture completion after the last buffer. Without these fixes the decoder
> moves the session to ERROR on the first drain or on the extra completion.
>
> Use a NULL packet_buffer for the SM8250 HFI Gen1 decoder EOS (except for
> VP9, which uses the normal address), and accept the separate drain EOS and
> the duplicate zero-length completion while the drain is pending. This kee=
ps
> the session alive until the queued capture buffers are returned.
>
> Tested on the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux
> 7.3.11 and the corresponding board support.
>
> Signed-off-by: River Zhou <riverzhou2000@163.com>

[Severity: Low]
This looks like a bug fix for SM8250 decode drain regressions.  Should this
include:

  Fixes: dec073dd8452 ("media: iris: Send dummy buffer address for all code=
cs during drain")
  Fixes: 8172f57746d6 ("media: iris: Fix missing LAST flag handling during =
drain")

> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/d=
rivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> index 47e9147a9b6d3..06c8fea3f25b9 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c

[ ... ]

> @@ -460,6 +462,10 @@ static int iris_hfi_gen1_session_drain(struct iris_i=
nst *inst, u32 plane)
>  		ip_pkt.shdr.session_id =3D inst->session_id;
>  		ip_pkt.flags =3D HFI_BUFFERFLAG_EOS;
>  		ip_pkt.packet_buffer =3D 0xdeadb000;
> +		if (inst->codec !=3D V4L2_PIX_FMT_VP9 &&
> +		    of_device_is_compatible(inst->core->dev->of_node,
> +					    "qcom,sm8250-venus"))
> +			ip_pkt.packet_buffer =3D 0;
> =20
>  		return iris_hfi_queue_cmd_write(inst->core, &ip_pkt, ip_pkt.shdr.hdr.s=
ize);
>  	}

[Severity: High]
Will this regress newer SM8250 firmware as well as SM8350 and SC8280XP?

Both sm8350.dtsi and sc8280xp.dtsi list "qcom,sm8250-venus" as a fallback
compatible, so of_device_is_compatible() matches them too.  In addition, as
seen in drivers/media/platform/qcom/venus/vdec.c:vdec_decoder_cmd(), the NU=
LL
EOS address quirk only applies to SM8250 firmware <=3D 1.0.87, while newer
firmware expects a non-NULL address.

iris_hfi_gen1_sys_get_prop_image_version() already receives the firmware
version string and logs it with dev_dbg(); parsing and storing that version
and scoping SoC quirks via core->iris_platform_data instead of calling
of_device_is_compatible() in HFI command and response paths would avoid
breaking those platforms.

> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/=
drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index ffa98139f0eb8..8026f9b2a3568 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c

[ ... ]

> @@ -469,8 +471,21 @@ static void iris_hfi_gen1_session_ftb_done(struct ir=
is_inst *inst, void *packet)
>  				break;
>  		}
>  	}
> -	if (!found)
> +	if (!found) {
> +		/*
> +		 * Some SM8250 firmware reports drain EOS separately from
> +		 * an actual capture buffer. Await the queued buffer returns
> +		 * from the output flush above instead of failing the session.
> +		 */
> +		if (inst->domain =3D=3D DECODER && uncom_pkt->stream_id =3D=3D 1 &&
> +		    !filled_len && !output_tag && !offset &&
> +		    ((hfi_flags & HFI_BUFFERFLAG_EOS) || inst->last_buffer_dequeued) &&
> +		    iris_drain_pending(inst) &&
> +		    of_device_is_compatible(core->dev->of_node, "qcom,sm8250-venus"))
> +			return;
> +
>  		goto error;
> +	}

[Severity: High]
Can a separate drain EOS packet falsely match and prematurely complete queu=
ed
capture buffer 0 here?

The capture buffer loop right above only compares buf->index =3D=3D output_=
tag &&
buf->data_offset =3D=3D offset without checking uncom_pkt->packet_buffer ag=
ainst
buf->device_addr (unlike iris_hfi_gen2_handle_output_buffer()).  When captu=
re
buffer 0 is queued in firmware, an unbacked drain EOS notification with
output_tag =3D=3D 0 and offset =3D=3D 0 sets found =3D true and bypasses th=
is new
if (!found) guard.

Buffer 0 is then returned to userspace with V4L2_BUF_FLAG_LAST while the VPU
still owns its DMA address until HFI_FLUSH_OUTPUT completes, risking SMMU
faults or DMA corruption if userspace unmaps or reuses it, and a later retu=
rn
of real buffer 0 with filled_len > 0 moves the session to IRIS_INST_ERROR.
Checking buf->device_addr =3D=3D uncom_pkt->packet_buffer in the match loop=
 (or
handling !uncom_pkt->packet_buffer EOS packets before the loop) would preve=
nt
the false match.

[Severity: Medium]
When a duplicate zero-length completion with HFI_BUFFERFLAG_EOS arrives, do=
es
the earlier EOS block in iris_hfi_gen1_session_ftb_done() re-trigger a flush
before reaching this early return?

The (hfi_flags & HFI_BUFFERFLAG_EOS) && !filled_len block runs unconditiona=
lly
without checking whether IRIS_INST_SUB_DRAIN_LAST is already set, so it cal=
ls
reinit_completion(&inst->flush_completion), queues a second
HFI_CMD_SESSION_FLUSH, and increments inst->flush_responses_pending before
this early return executes.  That can clobber an in-flight flush wait during
STREAMOFF and cause spurious flush timeouts into IRIS_INST_ERROR.

[Severity: Medium]
What happens if the HFI_CMD_SESSION_FLUSH write earlier in
iris_hfi_gen1_session_ftb_done() failed?

That block ignores a non-zero return from iris_hfi_queue_cmd_write() (for
instance if pm_runtime_resume_and_get() fails from iris_hfi_isr_handler() or
the command queue is full) and still calls
iris_inst_sub_state_change_drain_last(inst), making iris_drain_pending(inst)
true.  Taking this early return without verifying that the output flush was
queued skips both V4L2_BUF_FLAG_LAST delivery and the error path, leaving
already-queued capture buffers stuck in firmware and stalling userspace
waiting in poll() or VIDIOC_DQBUF.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179861919524.6276.1=
601401174261651784@163.com?part=3D1
