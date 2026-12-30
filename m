Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619146;
	b=Er1qi2yNVO1KTsdfE69BTc92RYisicIpcbsaOgr8ERkJ9XLgxvu6eHK8CtN4w0rc932V
	 WyLB01uhp/ze7j4ecHiVxp3yP6l/qOtw/G4A0s50xhv1bCjPkBIawFb+ZgZPnnc09NOy/
	 YlLE23nHOm9k9oRkLDM+p69ckc0Dx5U0uSonagAKH+l99DG718yJnlzrXp6yq9bHU5oyI
	 lBgBY6nNnPI+Z9BRzz30HhBNlZ89gPIMBzD5igxYKOQXg+wPvwLb3Avo2oPQutf5aBuph
	 Rvf8vunmorkX/2spuM8rcUdpyCBVz2HE5wFVUAHgFFuBwYgQTsbqAMevXgP4HaEHwmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cm2Orc1RW10qnBO1593u7YCvq/yAC4yMu+fQYO9CdHU=;
	b=e2n1tqpgMACN0Obdbml30UVl7deqR87BEw7tEW6Cbi5iNfBlJHB13VtPtzMG/2A2AP8t
	 nN+wsetmFciDPguKA4anNSj8xIQk+aoS/GJQdmtKikq5CdmhnAgD0y6S3Z+kky7mAe7Ln
	 8NfeEc9Z2UekDgGSsK32E6HBRn6bd57BHqt/mwtlEJil1fKrylVyBMeqwitbxMb5y6NTW
	 r9H7g0Tzznk7ISINPE61hb5PrXL2l+y+9bxO1YcTzteH/XMK4HEJqpPI4HOwjtx6shlHT
	 VpqCaX88Da/k01CgTXgembqJeOrhRVaPiYXTUtF4X6g2FGQ6AjMU0LIY/atACoeuBYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="M8fe/sP9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F60A606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M8fe/sP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C54C1F000DA;
	Wed, 30 Dec 2026 08:25:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619146;
	bh=Cm2Orc1RW10qnBO1593u7YCvq/yAC4yMu+fQYO9CdHU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M8fe/sP9UzMuS7HoEgPyjXZj6X0YVttxig6HiMSgcXiimSRIgRbvevM39EO8YNxdX
	 wMUbqzZSRKr1njZA4TRWjkRZjHot36sx/6+jeVqfcA70voQxcszIZ34YZC9eamRWFU
	 WAf9u1XqrsDwUsHLlIWT0w3zCJB0dc3WhuuZBoSZ1clpnMW6Gdx0cDX9fi0mYzW4zB
	 pYxfvyews2eY4t0722e9UV6VI8OcaJX/KfwVBIT/NN82Z+/9aSEFH5UzSqs5xC+Fjv
	 m8n2+1ho2aWBX7H4flDNn5tsCP2DFRcVgrjiyLKIK7ggEX46LyxGqPwKAGqta+laky
	 /ZD+plXUxplJg==
Message-ID: <sashiko-outbox-292477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] media: iris: fix SM8250 HFI Gen1 decode EOS and
 drain handling
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <179861828972.16808.2520638837629133446@163.com>
References: <179861828923.16808.2897437674128774030@163.com>
 <179861828972.16808.2520638837629133446@163.com>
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
Date: Wed, 30 Dec 2026 08:25:45 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] media: iris: SM8250 drain workaround matches SM8350/SC8280XP
  and newer fw
- [High] media: iris: separate drain EOS falsely matches queued capture
  buffer 0
- [Medium] media: iris: iris_hfi_gen1_session_etb_done() misses NULL EOS
  responses
- [Medium] media: iris: duplicate drain EOS re-triggers flush and
  reinit_completion()
- [Medium] media: iris: separate drain EOS fails in
  IRIS_INST_INPUT_STREAMING state
- [Low] media: iris: missing Fixes trailers for drain regression commits
--

commit 5e2961f7f81aaddaee3532f33c98023e0fe11d1b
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
This fixes two decoder drain regressions in iris HFI Gen1.  Should it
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
Does gating on of_device_is_compatible(..., "qcom,sm8250-venus") also apply
this NULL EOS quirk (and the FTB-done suppression below) to SM8350, SC8280X=
P,
and SM8250 systems running newer firmware?

In arch/arm64/boot/dts/qcom/sm8350.dtsi and sc8280xp.dtsi, qcom,sm8250-venus
is the fallback compatible for qcom,sm8350-iris and qcom,sc8280xp-iris.

As shown in drivers/media/platform/qcom/venus/vdec.c from commit 47f867cb1b=
63
("media: venus: fix EOS handling in decoder stop command"), only SM8250
firmware <=3D 1.0.87 requires a NULL EOS address, while newer firmware expe=
cts
a non-NULL address, so this breaks decoder drain on those platforms.

Since iris_hfi_gen1_sys_get_prop_image_version() already queries the firmwa=
re
version at init, parsing and storing it would allow gating this quirk to the
affected SM8250 firmware revisions.

[Severity: Medium]
What happens in iris_hfi_gen1_session_etb_done() if firmware returns an EBD
completion for this NULL-addressed EOS packet?

iris_hfi_gen1_session_etb_done() only skips pkt->packet_buffer =3D=3D 0xdea=
db000
and then matches queued output buffers solely by buf->index =3D=3D pkt->inp=
ut_tag
without checking buf->device_addr.

Because ip_pkt.input_tag is 0, an EBD response with packet_buffer =3D=3D 0 =
(for
example on newer firmware or an error EBD path) either prematurely completes
queued output buffer 0 while firmware still owns its DMA mapping or moves t=
he
session to IRIS_INST_ERROR if buffer 0 is not queued.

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
Can a separate drain EOS packet with output_tag =3D=3D 0 and offset =3D=3D =
0 falsely
match queued capture buffer 0 before reaching this if (!found) check?

The v4l2_m2m_for_each_dst_buf_safe() loop right above matches only on
buf->index =3D=3D output_tag && buf->data_offset =3D=3D offset without veri=
fying
buf->device_addr =3D=3D uncom_pkt->packet_buffer.

When capture buffer 0 is queued during drain, found becomes true and
iris_vb2_buffer_done() hands buffer 0 back to userspace with
V4L2_BUF_FLAG_LAST and V4L2_EVENT_EOS while firmware still owns its DMA
mapping prior to HFI_FLUSH_OUTPUT completing.

That can cause IOMMU faults or buffer corruption if userspace unmaps or
reuses buffer 0, breaks V4L2 drain ordering, and fails the session if real
buffer 0 later returns with decoded data.  Matching uncom_pkt->packet_buffer
against buf->device_addr (as iris_hfi_gen2_response.c does) would avoid thi=
s.

[Severity: Medium]
Does keeping the session alive for a duplicate zero-length EOS packet cause
iris_hfi_gen1_session_ftb_done() to trigger a redundant flush and
reinitialize inst->flush_completion?

Earlier in iris_hfi_gen1_session_ftb_done(), the
(hfi_flags & HFI_BUFFERFLAG_EOS) && !filled_len block runs unconditionally
before the buffer lookup and this early return.

A duplicate zero-length completion with HFI_BUFFERFLAG_EOS set calls
reinit_completion(&inst->flush_completion), queues another
HFI_CMD_SESSION_FLUSH, and increments inst->flush_responses_pending again,
which can corrupt flush accounting or race with VIDIOC_STREAMOFF.

[Severity: Medium]
Does this guard still fall through to goto error when V4L2_DEC_CMD_STOP is
issued in IRIS_INST_INPUT_STREAMING (before capture streamon or after captu=
re
streamoff)?

iris_allow_cmd() permits V4L2_DEC_CMD_STOP when only the output queue is
streaming, but iris_inst_allow_sub_state() rejects IRIS_INST_SUB_DRAIN_LAST
in IRIS_INST_INPUT_STREAMING.

Because iris_hfi_gen1_session_ftb_done() ignores the -EINVAL return from
iris_inst_sub_state_change_drain_last(), iris_drain_pending(inst) stays fal=
se
and the separate drain EOS moves the session to IRIS_INST_ERROR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179861828923.16808.=
2897437674128774030@163.com?part=3D1
