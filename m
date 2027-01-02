Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798865219;
	b=LL+PJmK7yA/4ocCHsY7pC/mzwx00bnlNMZFG47u4nBohNuEOOhelPJ3bLVWqeVPDbZnO
	 mxjuchYCxxKch+UhAcuy6oSA9Vtbn0g1vnISmkHZkwwM/AMxjTgQjqMQo6bwJxR3DF9z1
	 K39Lw71jd7XnGu7IBxD/Ozjaj589jgnKZOFeLAdGylmL2Dr/5tVv8pUMlQyWJe0HzyfNT
	 7VaI3P2P0kYZZWF0BHXncNu7qjsT702O9//lm9/hWdby/1Z8Z5LzCEBwHJD6ZWxbW5qaV
	 DwRRXpjfEqAkFx+cY9KpJJJWmdBTX4U8X+s/0omWxJeVdffpwMSY8fU3Ff7zPvo6SXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798865219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jDRfSttt6oyijWFfRK/Xjx8tSAHaQc6oHPebOThnTXs=;
	b=T9agLPL111fNLq7yeDgTruAr6ckFrF8mi0LgQpHlIcfFkTN5L7hwkTj8d21iUnxnByPp
	 kiy8XsGS4m3h4hdgs4A/L0TOsNYmS/YOlxYX86SDVtSQ3rcaahA6NguL/c3xRn7Hvmso4
	 aUGCoZtDiaq9VZu+MPxx1qkstxzfXEUw22NeSnKb/mvxl5SEfTWtSFTQcWX96bXgsPcxi
	 pSwLtlbbViyLOF8TumRkgf1XIG/NB1Tos9KrcyKP/hpvfHbPeBTCwztOV3ma9rzIRaANh
	 6enPB2azWJBTvFUIFElIe1/8N7R0W0W+wCcE95Xwfcq82JTLyTzoZRKlZjLDLGNKZXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lAcyy/hY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF81606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 04:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lAcyy/hY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F1661F000C4;
	Sat,  2 Jan 2027 04:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798865219;
	bh=jDRfSttt6oyijWFfRK/Xjx8tSAHaQc6oHPebOThnTXs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lAcyy/hY+tT9ddTUHb2rKnfzLi3ApPaYUK5kSMTxiN7h5OhPjJ4nG18TJT0d+63xX
	 AdotOWZxcSq3gIp6QLC/mr/T9tmmW/UnfjNkUwUQwi9CGeUVx5VzAuHRBczUzwtA3Y
	 GgvhIZtz+RSaKK3b416cFQyPxTsrTA6y0Qw1O/N68e8i/w2m42sMERBwHfbuR6+GA4
	 9mPqLeIuxkNabvm6BVy2HDjX17Y87k9vTOIU2rsSIVf60XAdANQNZQ31MCL+ANk5bv
	 EklsCWxJCVm072bpi03+E7+eRy5k4qIYVwgy8vlmpM1t+vcnoZ2FybNuOJ+XhSixmc
	 eMzOG5umPlf1A==
Message-ID: <sashiko-outbox-295175@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] media: venus: venc: use static capture buffer
 mode on HFI 1xx/3xx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Edward Jessen" <edwardjessen@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20270101-venus-hfi3xx-v3-4-723af9df0770@gmail.com>
References: <20270101-venus-hfi3xx-v3-0-723af9df0770@gmail.com>
 <20270101-venus-hfi3xx-v3-4-723af9df0770@gmail.com>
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
Date: Sat, 02 Jan 2027 04:46:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] media: venus: venc_queue_setup() error path leaves state and
  error flag stale
--

commit 3c816cca39086cd8572867b7cb8cca7008f9566f
Author: Edward Jessen <edwardjessen@gmail.com>

media: venus: venc: use static capture buffer mode on HFI 1xx/3xx

This commit forces static capture buffer mode for HFI 1xx/3xx encoder
sessions, restricting capture queues to MMAP buffers and disabling
VIDIOC_CREATE_BUFS.  It also queries output buffer count requirements
from firmware and tears down the HFI session on error in
venc_queue_setup().

> diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/pla=
tform/qcom/venus/venc.c
> index a80a89c86ba8e..520c7aca48a49 100644
> --- a/drivers/media/platform/qcom/venus/venc.c
> +++ b/drivers/media/platform/qcom/venus/venc.c

[ ... ]

> @@ -1164,10 +1182,20 @@ static int venc_queue_setup(struct vb2_queue *q,
>  		break;
>  	}
> =20
> -	return ret;
> +	if (ret && !inst->buf_count) {
> +		mutex_lock(&inst->lock);
> +		if (hfi_session_deinit(inst) || inst->session_error)
> +			hfi_session_abort(inst);
> +		mutex_unlock(&inst->lock);
> +	}

[Severity: Medium]
Can this error path leave inst->state stuck at INST_INIT and wedge
future VIDIOC_REQBUFS retries on the same file descriptor?

If hfi_session_deinit() fails and falls back to hfi_session_abort(),
neither function resets inst->state to INST_UNINIT.  A subsequent
VIDIOC_REQBUFS then sees -EALREADY from hfi_session_init(), which
venc_init_session() treats as success without re-creating the session.

Also, if inst->session_error is set when hfi_session_deinit() succeeds,
this still sends hfi_session_abort() for the already-ended session and
leaves inst->session_error sticky.  Resetting inst->state =3D INST_UNINIT
after abort and clearing inst->session_error would avoid both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-venus-hfi3=
xx-v3-0-723af9df0770@gmail.com?part=3D4
