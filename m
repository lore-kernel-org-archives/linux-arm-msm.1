Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630657;
	b=TCT/Uyu4Q0aNg6Lu6Wa7SERbXp7aM+y/hGkvYskgIAwTFzDHmB+Ng1i9BfHvS9o7rJXU
	 GFLIWRz8p2m7QtmeFUpplxQ21J5/A6x7aG7tcg+sQDAUDLA90xaYmeHWna58HS4Au+kD0
	 z+ALS6k26kWY9kM7Gs+g+7yN++1ac+E0IPi+f6NoP0L5Ozq5MPzxskdgIJ4p7XZgLMTqv
	 rA4YtnS4nMnpZMFXwPGDFwI3tAHCJbVbCeYgqTAZonp8rmULkhdWONvHmBluYWla+QP1A
	 HTLdTVjfsrpMga8ThUu2D1/XKYVDl3MB7JRliP2LSv4lipUfcDoMyW0VPq0O4/i19Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630657;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=673USbeZqg7rG2MUJ9DNuO++I4Tr7jVzUsQ5leGdxwI=;
	b=y4iqCS1QSGGG24tmoyGSYX0oSnnUaIAQ6BtmxVE5uUdTfDNsHFijmzZlBldRkOkDEx/o
	 iMZz3QNkrAoQfaKRxF1/1efMDKsyXoPDLptvJ0UzCq8zOq9sm8c8z+C0WpsmBzZ3GgSTI
	 ZrXKMlb0B+5Rvfo4vmwZr6YsQ4bNagafi4Tm4rRlXqJav+WQQa3VXNs3Uho3z8Akno6Ll
	 c91CGBUVJRgc5UFbK1Q2BwwGdgI5t2dNZT/9YQBooHTjzW8VO+qUaZK6dS20qFGiWJikK
	 PNBbn5LojxA0CIaVR40dRv/kWgVDnZvHvY7wvT76t/oKDw6XBcWdM1vm9yrdcnR1Nrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuVycJks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F47606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 11:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NuVycJks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 065221F000DA;
	Wed, 30 Dec 2026 11:37:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630657;
	bh=673USbeZqg7rG2MUJ9DNuO++I4Tr7jVzUsQ5leGdxwI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NuVycJksDopS//pOFSwlc14gHVl/IW+UFHG92EGKjC4K7sAEJKSLMQ/yiQelOLF0C
	 tUOmxtg9hHcB/ouecTcc9VCq5sCfzcMqsQaaTUr81LjCdc89sr639SCZQylKD3fvjS
	 kedIYmrdk/Wrx+OXOwb4uRoRnUC/hk1BWpWq7g6LGN1zZedfmYjR4qE+cOQEU91L96
	 qGqzSEd0ucfMC3EXbkU2+Nw+vRzHOnFYM9lwUNoQIdMcssLIJu8bqKKcjVQR1aSWxV
	 MiHWbDifb5aSLytq3+j0zAUOiILEnU9TVq4Uqt8O5ZNo4qqMe5NVP/aAfTav4s2J3r
	 ycOvuXigcH6xg==
Message-ID: <sashiko-outbox-292759@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/5] media: iris: don't flush the Gen1 firmware after
 every drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Rapaille" <alexandre@rapaille.org>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261230-iris-gen1-seq-unchanged-v3-2-789b0ff1effa@rapaille.org>
References: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
 <20261230-iris-gen1-seq-unchanged-v3-2-789b0ff1effa@rapaille.org>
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
Date: Wed, 30 Dec 2026 11:37:36 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: iris: iris_hfi_gen1_session_ftb_done() skips
  packet_buffer on DPB
- [Medium] media: iris: iris_hfi_gen1_session_ftb_done() skips encoder
  packet_buffer
- [Low] media: iris: drain_last returns 0 on error state defeating Gen1
  flush guard
--

commit cb4982c2420289f4c976a7f62575ba9ffb97d0a1
Author: Alexandre Rapaille <alexandre@rapaille.org>

media: iris: don't flush the Gen1 firmware after every drain

This commit changes iris_hfi_gen1_session_ftb_done() to look up the
output buffer before handling an empty EOS packet, match decoder client
buffers by packet_buffer address as well, and only issue
HFI_CMD_SESSION_FLUSH when no client buffer is available to carry
V4L2_BUF_FLAG_LAST.

Link: https://lore.kernel.org/r/179861919574.6276.15289203165597266442@163.=
com # [1]

> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/=
drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index ffa98139f0eb8..ef753f9dbab1b 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c

[ ... ]

> @@ -424,21 +426,9 @@ static void iris_hfi_gen1_session_ftb_done(struct ir=
is_inst *inst, void *packet)

[ ... ]

> -	if (iris_split_mode_enabled(inst) && inst->domain =3D=3D DECODER &&
> -	    uncom_pkt->stream_id =3D=3D 0) {
> +	is_dpb =3D inst->domain =3D=3D DECODER && iris_split_mode_enabled(inst)=
 &&
> +		 uncom_pkt->stream_id =3D=3D 0;
> +	if (is_dpb) {
>  		buffers =3D &inst->buffers[BUF_DPB];
>  		if (!buffers)
>  			goto error;

[Severity: Medium]
Should the BUF_DPB lookup loop below this also check
iter->device_addr =3D=3D uncom_pkt->packet_buffer?

DPB buffers are queued with packet_buffer =3D buf->device_addr too.  If a
bufferless EOS arrives in split mode with stream_id =3D=3D 0,
packet_buffer =3D=3D 0, and a colliding output_tag and offset (such as 0/0),
the DPB loop will falsely match a live DPB buffer and clear BUF_ATTR_QUEUED.

When firmware later returns that DPB buffer, lookup fails into
IRIS_INST_ERROR, and iris_destroy_internal_buffers() can DMA-free it
during capture stream-on while firmware still owns it.

[ ... ]

> @@ -463,14 +453,38 @@ static void iris_hfi_gen1_session_ftb_done(struct i=
ris_inst *inst, void *packet)
>  				continue;
> =20
>  			found =3D (buf->index =3D=3D output_tag &&
> -				 buf->data_offset =3D=3D offset);
> +				 buf->data_offset =3D=3D offset &&
> +				 (inst->domain =3D=3D ENCODER ||
> +				  buf->device_addr =3D=3D uncom_pkt->packet_buffer));
> =20
>  			if (found)
>  				break;
>  		}
>  	}

[Severity: Medium]
Why is the packet_buffer address check bypassed for ENCODER?

hfi_msg_session_fbd_compressed_pkt carries packet_buffer, and
iris_hfi_gen1_queue_output_buffer() sets it for encoder buffers too.

Because HFI_CMD_SESSION_FLUSH is now gated on !found, a bufferless
encoder EOS with a colliding output_tag and offset will falsely match a
queued capture buffer, skip the flush, and hand a firmware-owned DMA
buffer back to userspace with V4L2_BUF_FLAG_LAST.

Extracting packet_buffer per domain alongside the other packet fields and
checking buf->device_addr =3D=3D packet_buffer for both domains avoids this.

> +
> +	if ((hfi_flags & HFI_BUFFERFLAG_EOS) && !filled_len) {
> +		ret =3D iris_inst_sub_state_change_drain_last(inst);
> +
> +		/* No client buffer to carry the LAST flag, flush to get one back */
> +		if (!ret && (is_dpb || !found)) {
> +			reinit_completion(&inst->flush_completion);
> +
> +			flush_pkt.shdr.hdr.size =3D sizeof(struct hfi_session_flush_pkt);
> +			flush_pkt.shdr.hdr.pkt_type =3D HFI_CMD_SESSION_FLUSH;
> +			flush_pkt.shdr.session_id =3D inst->session_id;
> +			flush_pkt.flush_type =3D HFI_FLUSH_OUTPUT;
> +			if (iris_hfi_queue_cmd_write(core, &flush_pkt, flush_pkt.shdr.hdr.siz=
e))
> +				goto error;
> +			inst->flush_responses_pending++;
> +		}
> +	}

[Severity: Low]
Can !ret fail to act as a one-shot guard if the session is already in
IRIS_INST_ERROR?

When inst->state =3D=3D IRIS_INST_ERROR, iris_inst_change_sub_state() retur=
ns
0 without setting IRIS_INST_SUB_DRAIN_LAST.

If an instance enters IRIS_INST_ERROR while IRIS_INST_SUB_DRAIN is set,
every subsequent empty EOS packet with is_dpb || !found will see ret =3D=3D=
 0,
reinitialize inst->flush_completion, queue HFI_CMD_SESSION_FLUSH, and
increment inst->flush_responses_pending.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-iris-gen1-=
seq-unchanged-v3-0-789b0ff1effa@rapaille.org?part=3D2
