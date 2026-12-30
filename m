Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630913;
	b=tTIK4plOd4IgsYHS+yPnJ3XXI4Uv5Xz/aF6AxBA+CmPbaig2eQZPYEvKoNg7gyaKKi63
	 ss2lsFyJkisWDKnUkl9cML7upG46yGzxExmc0Oze78WaxCatcJlQUtdKyshv1loy6FpeG
	 icuMDrzf1liHEHt5B/7YxdD9poUu44a26lJc4LzUDo62ebslIHlnhPk4g2rq0uEMCzCJv
	 voJz4GjArDD0NyRwphAuOZBqM7+6xYaQ8T/Gm75GxhXIT3HOaQVbtloQbcX5sev1un2zV
	 SSCPxIRl5mDql9Ao4oZyr6ZXTcZRDoG5YkddWTRhrkdIQ85X4uTEZTyWu/8X8dV5syA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qNgFEf5CjHUyP84Hy1nuIQXpTptLp3sPC/bqhme+Z1U=;
	b=JZ5dc/lTdYrQR2sRnVYm2O8WNc2TnSkO7Uviu7uHvBIWsjAdVct42kdu/hx9ObrN11cr
	 gFKIMRIc60x6ELWItPQFNAtyfzqq54RoZ9UI4fO7NQy40O20GF1QD24ROajIXhczkva94
	 efYrSD42NLH37gXvdNPz3kZmCXBV8wmEmB4C/iLq0PWSkszBNl9EcfDf77t+cXgG6f2uY
	 wjEn1uO7SwSBkxbbw0AUtLmSVd9rzNQUYZrxUcl1LYZ+73dvrvZBtn0bwxlYFgSSmdeNn
	 OTSNtiypRC7dx0gNGuq2nsk8UZGQPi67ncdmgcS7FIpxM3hE7FASbDm90pgR7M8/DwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8w7sxVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6959606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 11:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8w7sxVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75E3D1F000DE;
	Wed, 30 Dec 2026 11:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798630913;
	bh=qNgFEf5CjHUyP84Hy1nuIQXpTptLp3sPC/bqhme+Z1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I8w7sxVylwhGzJg6A3vOJV1oiqzbc/YcRy++zf0pBfNbS8qevUcr833jiX15U13e/
	 TqZtxTFxMd2H32MY7EPt+kUyElyqC9cN+5AyQgQJDOpg1skQSArpJiSXbVMTPV1iwP
	 2WORP8lmy0KuSoQ6Ifco39oyB+r34bFPodfS9qToxvkGeDI4rWy9vqblmNf+F6jQsg
	 jCkAM9JRqutnaHskd+KYWm2N4igP+5HApnsq6Xf9ZdvL5xKmKrD5ERQuXvliCmM18Q
	 IMEIWBQO/c86eCpAy4Ozkgr+ahROhn4xbJRx+FgimvZEHvanQVnGQxiCWkFMP0zDHE
	 nufBZw0E8+Mlg==
Message-ID: <sashiko-outbox-292761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] media: iris: hold back input queued during a
 Gen1 decoder drain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Rapaille" <alexandre@rapaille.org>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261230-iris-gen1-seq-unchanged-v3-3-789b0ff1effa@rapaille.org>
References: <20261230-iris-gen1-seq-unchanged-v3-0-789b0ff1effa@rapaille.org>
 <20261230-iris-gen1-seq-unchanged-v3-3-789b0ff1effa@rapaille.org>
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
Date: Wed, 30 Dec 2026 11:41:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: iris: UAF on m2m_ctx via iris_inst_change_state()
  during close
- [Medium] media: iris: data race on hold_input in
  iris_hfi_gen1_sys_event_notify()
--

commit 08ecb7e6a51b1154de8ef6c47f781a359c2ceb61
Author: Alexandre Rapaille <alexandre@rapaille.org>

media: iris: hold back input queued during a Gen1 decoder drain

This commit adds a hold_input flag on decoder instances so that input
buffers queued after V4L2_DEC_CMD_STOP on Gen1 firmware are deferred until
the client resumes or stops the OUTPUT queue, and signals queue errors if
the instance enters IRIS_INST_ERROR while input is held.

> diff --git a/drivers/media/platform/qcom/iris/iris_state.c b/drivers/medi=
a/platform/qcom/iris/iris_state.c
> index 5552725c614ea..dbf17faff29d1 100644
> --- a/drivers/media/platform/qcom/iris/iris_state.c
> +++ b/drivers/media/platform/qcom/iris/iris_state.c
> @@ -64,6 +64,10 @@ int iris_inst_change_state(struct iris_inst *inst,
>  		inst->state, request_state);
>  	inst->state =3D request_state;
> =20
> +	/* clients may wait for held input, which never comes back after an err=
or */
> +	if (request_state =3D=3D IRIS_INST_ERROR && inst->hold_input)
> +		iris_vb2_queue_error(inst);
> +
>  	return 0;
>  }
> =20

[Severity: Medium]
Can calling iris_vb2_queue_error() from iris_inst_change_state() cause a
use-after-free on inst->m2m_ctx when a Gen1 system error races with
iris_close()?

iris_close() frees inst->m2m_ctx via v4l2_m2m_ctx_release() before
iris_remove_session() unlinks inst from core->instances.  Concurrently,
iris_hfi_gen1_sys_event_notify() walks core->instances under core->lock
without inst->lock and calls iris_inst_change_state().

CPU0                            CPU1
iris_close()
  v4l2_m2m_ctx_release()
    vb2_queue_release(cap_q)
                                iris_hfi_gen1_sys_event_notify()
                                  mutex_lock(&core->lock)
                                  iris_inst_change_state(...)
                                    /* sees hold_input =3D=3D true */
    vb2_queue_release(out_q)
      iris_vb2_stop_streaming()
        inst->hold_input =3D false
        iris_hfi_queue_cmd_write()
          /* pm_runtime fails,
           * skips core->lock */
    kfree(m2m_ctx)
                                      iris_vb2_queue_error(inst)
                                        vb2_queue_error(q)
                                          <-- use-after-free

When pm_runtime_resume_and_get() fails in iris_hfi_queue_cmd_write(),
iris_vb2_stop_streaming() finishes without taking core->lock, so
v4l2_m2m_ctx_release() can free m2m_ctx while iris_vb2_queue_error() writes
q->error and wakes q->done_wq.

Even before kfree(), vb2_queue_error() updates the q->error bitfield
without q->lock while vb2_queue_release() modifies flags in the same word.

[ ... ]

> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media=
/platform/qcom/iris/iris_vdec.c
> index cd8ed15dc3cac..89bffd63bc7dd 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c

[ ... ]

> @@ -548,5 +570,8 @@ int iris_vdec_stop_cmd(struct iris_inst *inst)
>  	if (ret)
>  		return ret;
> =20
> +	/* Gen1 firmware doesn't pause after a drain, it would decode new input=
 right away */
> +	inst->hold_input =3D !hfi_ops->session_resume_drain;
> +
>  	return iris_inst_change_sub_state(inst, 0, IRIS_INST_SUB_DRAIN);
>  }

[Severity: Medium]
Is there a data race on inst->hold_input between iris_vdec_stop_cmd() and
iris_hfi_gen1_sys_event_notify() that can leave waiting clients without a
queue error wakeup?

iris_vdec_stop_cmd() sets inst->hold_input under inst->lock after
session_drain() has already released core->lock, while
iris_hfi_gen1_sys_event_notify() calls iris_inst_change_state() holding
only core->lock.

CPU0                            CPU1
iris_dec_cmd(V4L2_DEC_CMD_STOP)
  mutex_lock(&inst->ctx_q_lock)
  mutex_lock(&inst->lock)
  iris_vdec_stop_cmd()
    session_drain()
      /* takes & drops core->lock */
                                iris_hfi_gen1_sys_event_notify()
                                  mutex_lock(&core->lock)
                                  iris_inst_change_state(...)
                                    inst->state =3D IRIS_INST_ERROR
                                    /* hold_input is still false,
                                     * skips iris_vb2_queue_error() */
                                  mutex_unlock(&core->lock)
    inst->hold_input =3D true       <-- missed queue error wakeup
    iris_inst_change_sub_state()
      /* returns 0 on IRIS_INST_ERROR */

iris_vdec_stop_cmd() then returns 0 with inst->state already
IRIS_INST_ERROR and inst->hold_input set, and later calls to
iris_inst_change_state() return early on IRIS_INST_ERROR without ever
calling iris_vb2_queue_error().

Because the driver's lock order is inst->lock then core->lock, system error
handling cannot acquire inst->lock under core->lock; taking a kref on the
instance under core->lock and locking inst->lock after dropping core->lock
would avoid both this race and the close race above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-iris-gen1-=
seq-unchanged-v3-0-789b0ff1effa@rapaille.org?part=3D3
