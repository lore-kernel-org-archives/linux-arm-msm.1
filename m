Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110235;
	b=R90EK16F7elkCL7w6v6iUbQrKOX3aqm5PfmgYaRBs9TXMN5C0cO4uDB/tG6ls1ank8oQ
	 uMJN1ZGQG/59PenavlT9oEjHw9rnvtd+ql7V7rBYOK97RUo5DO1qOCCA+dVi5bd4keXsN
	 OSTWN+IEGJy/wQtCFpaJa4IowzsWP/aPc8XiyaCF6PUII8TPhGRSj/P331nVJIzqPf/5a
	 wmSPeB4tA8v0LpVPSRehXYCr0Xoe/jO61S1RV7rle000abOd3aiDpi678iV897xysM6O3
	 +i+8JsJWwiBqb/F5uvTA2evREOV2AhrSJcDqtF9wpF9A5wJa93sRJMy8pxvLfwGj4gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110235;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wKyozno7kjyF+e9LaqGuNngggA8/WLPoadSr008LEMI=;
	b=iJYpPjmmvzdXlGGdWYX3cFQ8HSMOPcJOCWwWFnyCk7+BPPn4U/Sa8UAd7Sv+UdWkofcc
	 2JJrd7NV5E50NGZ7kpVELHX+117jB+ER7zhDqLbC7at0UQ5OMgVcvaJp29lHTR6GRw+xg
	 zXieTN3dk0sTDJP+8UjJBw6GFdh4OJuG7wf/eC0SNR90stbd8w76pTBkq3MjkdyUxhOLu
	 zmOBC58ElJC8hNdIvLZY+hwG8p5ZGGiOJlHM6oIEqKVRufoHFjxwoSKLcwfqU3AIplSVr
	 B3FPYyzcGPt2T4pD7Y6G5kLjaWr37u4toV/CbAbOnyHvGZhbfvILpSfbu/dxuldcSnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QR5wRlyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7175606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:03:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QR5wRlyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D2991F000D9;
	Thu, 24 Dec 2026 11:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110235;
	bh=wKyozno7kjyF+e9LaqGuNngggA8/WLPoadSr008LEMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QR5wRlyErq/4eQVXIEUT9/j0bfgPofraoTNK5OasGqfpvFGbTw9iyvzEar2L45l2V
	 TGYMuCl+vM2ENHI1D5lpBzSlNTR4VQgurj1Juf38TVXCt5Racf66QoHQTpVX4VAnWQ
	 dKtXaDV96AdFB5znEJfKDEOlzmUpsK0u+ktJaZkW7emKTu5gJt4sLJFdd1XO1fx+23
	 Zllqer7pm89bPjNd5pCQvZzvkE0Udw/seUWOI4yzp+xm4RbI6iOkn+H0WAXKcb3zcR
	 fLJ16aqRXHh3zESJRoNJfiOOw9Ey7Z+rt3wgGjEvRRA2mbeRzmSh6qM11ZF+5jR16y
	 XQmhtVF+5vjZA==
Message-ID: <sashiko-outbox-287218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] media: iris: hold back input queued during a
 Gen1 decoder drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Rapaille" <alexandre@rapaille.org>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261224-iris-gen1-seq-unchanged-v2-3-82cafe095ddd@rapaille.org>
References: <20261224-iris-gen1-seq-unchanged-v2-0-82cafe095ddd@rapaille.org>
 <20261224-iris-gen1-seq-unchanged-v2-3-82cafe095ddd@rapaille.org>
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
Date: Thu, 24 Dec 2026 11:03:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: iris: iris_vdec_start_cmd() strands deferred input on
  release failure
--

commit cc15861af7c493419549eadbd1ee5fc7022252ce
Author: Alexandre Rapaille <alexandre@rapaille.org>

media: iris: hold back input queued during a Gen1 decoder drain

This patch defers input buffers queued after V4L2_DEC_CMD_STOP on Gen1
firmware until the drain completes and the client resumes with
V4L2_DEC_CMD_START or by restarting the capture queue.

> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media=
/platform/qcom/iris/iris_vdec.c
> index ae7b32dbb3faa..37248e7932c4e 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c

[ ... ]

> @@ -474,6 +474,17 @@ int iris_vdec_qbuf(struct iris_inst *inst, struct vb=
2_v4l2_buffer *vbuf)
>  	return iris_queue_buffer(inst, buf);
>  }
> =20
> +/* queue the input held back since V4L2_DEC_CMD_STOP, once the drain is =
over */
> +int iris_vdec_release_input(struct iris_inst *inst)
> +{
> +	if (!inst->hold_input || inst->sub_state & IRIS_INST_SUB_DRAIN)
> +		return 0;
> +
> +	inst->hold_input =3D false;
> +
> +	return iris_queue_deferred_buffers(inst, BUF_INPUT);
> +}
> +
>  int iris_vdec_start_cmd(struct iris_inst *inst)
>  {
>  	const struct iris_hfi_session_ops *hfi_ops =3D inst->hfi_session_ops;
> @@ -549,7 +560,11 @@ int iris_vdec_start_cmd(struct iris_inst *inst)
> =20
>  	inst->last_buffer_dequeued =3D false;
> =20
> -	return iris_inst_change_sub_state(inst, clear_sub_state, 0);
> +	ret =3D iris_inst_change_sub_state(inst, clear_sub_state, 0);
> +	if (ret)
> +		return ret;
> +
> +	return iris_vdec_release_input(inst);
>  }

[Severity: Medium]
Can this strand deferred input buffers and submit later frames out of
order if iris_queue_deferred_buffers() fails?

Both the drain sub-states and inst->hold_input are cleared before
iris_queue_deferred_buffers() runs.  If iris_hfi_queue_cmd_write_locked()
returns -ENODATA on a full command queue, iris_vdec_start_cmd() returns
the error without transitioning inst->state to IRIS_INST_ERROR.

Retrying V4L2_DEC_CMD_START then fails with -EBUSY because the drain
sub-states are gone.  Meanwhile, subsequent VIDIOC_QBUF calls on the
OUTPUT queue submit new frames directly to firmware ahead of the
remaining BUF_ATTR_DEFERRED buffers, stranding them until STREAMOFF.

Transitioning the instance to IRIS_INST_ERROR on failure in
iris_vdec_start_cmd() would prevent out-of-order submission.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-iris-gen1-=
seq-unchanged-v2-0-82cafe095ddd@rapaille.org?part=3D3
