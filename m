Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829778;
	b=NUyX4Op+EPebEyUEWFC7wiJ8se8ijlr4yEbKD11iHzR+eMFis9h0SnYsl2I9UqBxhnjZ
	 2TR9gMpFXbQgoIGyy8zip/zgUzXC+vWbB78tEQ+KP7MmX6OzHO8mgag+qR5xu3GYuIzfr
	 o2PievJc5jSyXrGlQWlIIXaoQLyDB2IRr96tlcPDcWygf1vxdsBOFz0xKHsKUoDK+09db
	 bjrI8u8eQX0qvX92wlwWPYvCR0umpxp6ea5khZ4AoIcCVV1kceG4D4hYeBPKXLr4FXnAi
	 xGdV+L9hdh0Aak2m66fRyV2oRuWEhVwb8VMmpN6QNf8RUB2Iu2uzjw3TJFvXLwCOIOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2Xw9uVWlCVXKDzEaA6o2UpjtBeXRssM8CHBKv3+j/JA=;
	b=I9kI8QRriVdmcKzEeBpL0meTxXeShCCCtQUmwgDN250gaFPSVdbdR4L+Z8nI8xuVUgHu
	 SYJe0IUjDt9cUYj0mC6St66EeJLUA/cqTMmnikMRZN/lqGaxsrViWBdagPPqxF3AP3/Bb
	 UCEgMzLjvtt+1ufoKosjeKGJ4UE3pkZP2ltHOhcchkf//PgniK2y8FGbxLUaohTfVh1nE
	 N9Sg90NdNk94jD5PaSz3BOv8LWVGIE/MO2a/D7uhdSS7qGzqISJPv87GtS04FdQjaERhw
	 fdbj4w1nh5S5nIRhRVVDiXyL7qH+6QPFCdD6fm34dk6aiPf9Y0SUD8PZaQx0uPghrdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4U0L+Ag;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D068606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 18:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B4U0L+Ag
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22B61F000CA;
	Fri,  1 Jan 2027 18:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798829778;
	bh=2Xw9uVWlCVXKDzEaA6o2UpjtBeXRssM8CHBKv3+j/JA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B4U0L+AgQu9/LU/WKtN4I6g/H/1Vju3qprHTN1sUNRsswqi0CfWPm7kwcHajaEj4c
	 2eu4j6MNOHV3Ycbr1MGyUscAjL26BdmTX4Kmev1l9qZI4DCvYzAZ6Kj0og0yaOH4qq
	 IlTpMo2fji11GSlaA7gBg+ZUXok9kJ2SE2zTVYxaVmxtps2bMhq3zlReeRQscI4crz
	 Zi9Lk9YImdGBVvS0jxiE8JJzzaTQM0utjsE7Dxvd1sboJyyYIyhn+Yn/xaehskCYNl
	 Zh8Dd1jhKmew5IsmlNTuehbDyEilBvUIWfURbYyoZp/nMV0P9E9kYYfo/vQgtwBTq+
	 v+WYWFquE7jpw==
Message-ID: <sashiko-outbox-294937@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] media: iris: reinit core_init_done and hold runtime
 PM on sys error recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicola Nicodemo" <nicola084@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20270101184306.42173-2-nicola084@gmail.com>
References: <20270101184306.42173-1-nicola084@gmail.com>
 <20270101184306.42173-2-nicola084@gmail.com>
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
Date: Fri, 01 Jan 2027 18:56:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: iris: reinit_completion() races with waiter in
  iris_core_init()
- [Low] media: iris: missing Fixes trailer for runtime PM commit
  bb8a95aa038e
--

commit d20918542bfc227d24c2101939c3e8110939c0f0
Author: Nicola Nicodemo <nicola084@gmail.com>

> media: iris: reinit core_init_done and hold runtime PM on sys error recov=
ery
>
> When the core is reinitialised after a deinit or system error,
> core->core_init_done may still be signalled from the previous init,
> causing iris_wait_for_system_response() to return immediately before
> the firmware reports ready.
>
> In addition, iris_sys_error_handler() calls iris_core_init() after
> iris_core_deinit() has dropped its runtime-PM reference, without
> acquiring a runtime-PM reference for the reinitialisation.
>
> Reinitialise core->core_init_done before iris_hfi_core_init() and hold
> pm_runtime_resume_and_get() across iris_core_init() in
> iris_sys_error_handler().
>
> Fixes: fb583a214337 ("media: iris: introduce host firmware interface with=
 necessary hooks")
> Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>

[Severity: Low]
Runtime PM support in the iris driver was introduced in bb8a95aa038e
("media: iris: implement power management"), which wrapped
iris_core_deinit() but not iris_core_init() in iris_sys_error_handler().
Should this also include:

  Fixes: bb8a95aa038e ("media: iris: implement power management")

> diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media=
/platform/qcom/iris/iris_core.c
> index d558475986ff0..39299a57aa08d 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c
> @@ -92,6 +92,7 @@ int iris_core_init(struct iris_core *core)
>  	core->iris_firmware_data->init_hfi_ops(core);
>  	iris_session_init_caps(core);
> =20
> +	reinit_completion(&core->core_init_done);
>  	ret =3D iris_hfi_core_init(core);
>  	if (ret)
>  		goto error_unload_fw;

[Severity: Medium]
Can reinit_completion(&core->core_init_done) race with an earlier waiter
still blocked in iris_wait_for_system_response()?

iris_core_init() drops core->lock before waiting on core->core_init_done.
If firmware reports a system error instead of SYS_INIT_DONE, the error
handler sets core->state =3D IRIS_CORE_ERROR and schedules
core->sys_error_handler 10 ms later without waking the waiter.  Neither
does iris_core_deinit(), so recovery can re-enter iris_core_init() while
the original iris_open() caller is still queued on core->core_init_done:

CPU0 (iris_open)                CPU1 (kworker)
iris_core_init()
  mutex_unlock(&core->lock)
  wait_for_completion_timeout()
  [fw sys error schedules work]
                                iris_sys_error_handler()
                                  iris_core_deinit()
                                  iris_core_init()
                                    reinit_completion()  <-- data race
                                    mutex_unlock(&core->lock)
                                    wait_for_completion_timeout()
[fw init done: complete()]
  (wakes CPU0 in FIFO order)
                                    timeout: core->state =3D IRIS_CORE_ERROR

reinit_completion() writes x->done =3D 0 without taking x->wait.lock, so if
a late complete() wakes CPU0 concurrently, do_wait_for_common() can
decrement x->done past zero to UINT_MAX and permanently latch the
completion.

Even without the underflow, complete(&core->core_init_done) only wakes
CPU0 in FIFO order, leaving iris_sys_error_handler() to time out and set
core->state =3D IRIS_CORE_ERROR on the recovered core.  Waking waiters on
core->core_init_done when entering error state or during
iris_core_deinit() (for example via complete_all()) would avoid leaving
stale waiters queued across reinit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101184306.4217=
3-1-nicola084@gmail.com?part=3D1
