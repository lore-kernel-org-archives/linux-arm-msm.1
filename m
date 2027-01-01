Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798830686;
	b=bxm1LUMsC39Rm4DWeq6Rf6tvnDSaJfEuWB1WxOUJUrteAs7LgbBpXb/lVsYjKrPrfTXu
	 BJp/8/YVYlPUEn3WWESaRNORK8oJ/XpqadK5FMPaGDl59lfeECN0zrxNnY1lao09gDeHe
	 TJVQ1jon8rNbCFvIanpx83GjiTSaqLXiNMe8cfvDB3IPxwN36CAnfvA4p1FflMRtq9MQV
	 NyKgL44SSBwGSYQ9nHa89kWZ7kchsOTGswmrjgCfWCkOACDbzzsaSgtlCRE3p8ewsUPmx
	 Mkj+sWfMuIjNC3CSVNFF8Go0WxptbF3xkk6pfW8u6dhyxAPNE5ZVdy05oh6vgRaLftg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5zNnFQpSz5G0cCgKyMGVX6l9XB9CbB0Ux4SQ2TJ7Mco=;
	b=jmskagBrWGC1UbHTW77ppN3X5Jcj/H8D/1Ok63krpADo2yyQ25gFxmcY+NalkKwa3ed4
	 6ktBWciHY51s91Z1KBugAr8UdRIaNQOtS2frbB2LDjc5PSNpypv0d5/2Oen06kexC6+AV
	 kOKxe813Wh0WpwVezP72r5jRBHHEv0mapwti/qPW4tLueNZc/oLUJBHwxZm/FhTUDt9bN
	 eFPI960wuAUZboGMVvGzlr3HDiYKPuBLw2bba9pGXm2pBUD92L8+x71/lKlN8rsm25XEl
	 c7YCaIqxSaZni5fwaqUycj7ooo5pQm/jcPigGPZxQrYUvMd91l3+cJnCnkIROnPTTOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vzi4QMEk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0734C606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 19:11:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vzi4QMEk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84C351F000C4;
	Fri,  1 Jan 2027 19:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798830685;
	bh=5zNnFQpSz5G0cCgKyMGVX6l9XB9CbB0Ux4SQ2TJ7Mco=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vzi4QMEkTB6dBmXkNthySmQtpd65qoF87Kf8D3ujV/2TJ43uJXY++yI2tar78SQir
	 T5YA5XCXfZcW+9a7aVFd2BMVF5jYZ3BuDYhzb4Qs6MIuL3Ev3ycICXi5yzVXZgN4PL
	 fnPiX/YUZHRbpWReHa0RuJLZgCLHT0wf9k7RBgWR9OZa7ZpCMw6oIAKUkREde76wfN
	 sx3ghise4whsoToLccwbBx7qGjitTNJf+CMaiHuvZrT4PG9dVIwgItBcdGQR50Fs/A
	 tKrCMsOk1kZUNpVSrfv21Jk5RhFo0aG1nZHqvc4WDjygirbQ0ryjN5tyifuc1Zop6X
	 N5e2nhIehHFZQ==
Message-ID: <sashiko-outbox-294961@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] media: iris: fix disable_irq deadlock and preserve
 IRIS_CORE_ERROR in core_init
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nicola Nicodemo" <nicola084@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20270101184306.42173-3-nicola084@gmail.com>
References: <20270101184306.42173-1-nicola084@gmail.com>
 <20270101184306.42173-3-nicola084@gmail.com>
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
Date: Fri, 01 Jan 2027 19:11:25 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] media: iris: core->lock drop around synchronize_irq() causes
  DMA UAF
- [Medium] media: iris: UAF on iris_wait_for_system_response() timeout
  vs iris_remove()
- [Medium] media: iris: unbounded sys_error_handler loop on SYS_INIT
  timeout
- [Medium] media: iris: permanent IRIS_CORE_ERROR wedge on SYS_INIT
  failure
- [Medium] media: iris: stale init timeout corrupts recovered
  core->state
- [Medium] media: iris: incomplete core->lock serialization of
  core->state
- [Low] media: iris: inaccurate Fixes trailer citing abf5bac63f68
--

commit 2264437647ae8f57e349a79f99c205e61749a72a
Author: Nicola Nicodemo <nicola084@gmail.com>

> media: iris: fix disable_irq deadlock and preserve IRIS_CORE_ERROR in cor=
e_init
>
> iris_vpu_power_off() calls blocking disable_irq(core->irq) while callers
> hold core->lock, while iris_hfi_isr_handler() acquires core->lock.  If
> an interrupt thread runs concurrently with power-off (during
> iris_core_deinit(), iris_core_init() error unwind, or runtime
> suspend/resume), disable_irq() waits for the IRQ thread while the IRQ
> thread waits on core->lock, causing an AB-BA deadlock.
>
> Track power/IRQ state with core->hw_powered, disable the IRQ with
> disable_irq_nosync() before powering down the VPU, ignore interrupts in
> iris_hfi_isr_handler() when !core->hw_powered (re-enabling the IRQ to
> keep enable/disable depth balanced unless watchdog is set), and call
> synchronize_irq() outside core->lock in iris_core_deinit(),
> iris_core_init()'s error_power_off path, iris_pm_suspend(), and
> iris_pm_resume().
>
> Also preserve IRIS_CORE_ERROR on entry to iris_core_init() instead of
> overwriting it with IRIS_CORE_DEINIT, serialize core->state updates to
> IRIS_CORE_ERROR under core->lock, and schedule sys_error_handler when
> iris_wait_for_system_response() times out.
>
> Fixes: abf5bac63f68 ("media: iris: implement the boot sequence of the fir=
mware")
> Fixes: fb583a214337 ("media: iris: introduce host firmware interface with=
 necessary hooks")
> Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>

[Severity: Low]
Commit abf5bac63f68 ("media: iris: implement the boot sequence of the
firmware") only added firmware boot helpers and did not introduce the
blocking disable_irq() or the IRIS_CORE_ERROR overwrite.  Should it be
replaced with:

  Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-o=
ff")
  Fixes: d7378f84e94e ("media: iris: introduce iris core state management w=
ith shared queues")

> diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media=
/platform/qcom/iris/iris_core.c
> index 39299a57aa08d..9907e26aec44c 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c

[ ... ]

> @@ -24,10 +26,18 @@ void iris_core_deinit(struct iris_core *core)
>  		if (!ret)
>  			iris_vpu_power_off(core);
> =20
> +		core->state =3D IRIS_CORE_ERROR;
> +		need_sync =3D true;
> +	}
> +	mutex_unlock(&core->lock);
> +
> +	if (need_sync) {
> +		synchronize_irq(core->irq);
> +		mutex_lock(&core->lock);
>  		iris_hfi_queues_deinit(core);
>  		core->state =3D IRIS_CORE_DEINIT;
> +		mutex_unlock(&core->lock);
>  	}
> -	mutex_unlock(&core->lock);

[Severity: High]
Can dropping core->lock around synchronize_irq() cause a DMA
use-after-free?

Setting core->state to IRIS_CORE_ERROR does not block a second caller
from entering iris_core_deinit() while the first is waiting in
synchronize_irq().  If iris_sys_error_handler() runs in that window, it
can complete deinit and re-initialize the core with fresh DMA queues:

CPU0                              CPU1
iris_core_deinit()
  mutex_lock(&core->lock)
  iris_vpu_power_off()
  core->state =3D IRIS_CORE_ERROR
  mutex_unlock(&core->lock)
  synchronize_irq(core->irq)
                                  iris_sys_error_handler()
                                    iris_core_deinit()
                                      core->state =3D IRIS_CORE_DEINIT
                                    iris_core_init()
                                      iris_hfi_queues_init()
                                      iris_vpu_power_on()
                                      core->state =3D IRIS_CORE_INIT
  mutex_lock(&core->lock)
  iris_hfi_queues_deinit()        <-- frees live DMA queues
  core->state =3D IRIS_CORE_DEINIT
  mutex_unlock(&core->lock)

When CPU0 resumes, it frees the newly allocated HFI queue and SFR DMA
buffers while active firmware is using them and resets core->state to
IRIS_CORE_DEINIT while the VPU remains powered and the IRQ stays enabled.

The error_power_off path in iris_core_init() has the same lock-drop
window.  Using a dedicated transitioning state or flag checked after
re-acquiring core->lock would serialize teardown and re-init.

> @@ -43,7 +53,11 @@ static int iris_wait_for_system_response(struct iris_c=
ore *core)
>  	ret =3D wait_for_completion_timeout(&core->core_init_done,
>  					  msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
>  	if (!ret) {
> +		mutex_lock(&core->lock);
>  		core->state =3D IRIS_CORE_ERROR;
> +		mutex_unlock(&core->lock);
> +		schedule_delayed_work(&core->sys_error_handler,
> +				      msecs_to_jiffies(10));
>  		return -ETIMEDOUT;
>  	}

[Severity: Medium]
Can this timeout path trigger a use-after-free on core->lock and
core->sys_error_handler if iris_remove() runs while iris_open() is
waiting?

iris_remove() cancels sys_error_handler before calling
iris_core_deinit() and does not wake or wait for an in-flight
iris_open() blocked in iris_wait_for_system_response():

CPU0                              CPU1
iris_open()
  iris_core_init()
    iris_wait_for_system_response()
      wait_for_completion_timeout()
                                  iris_remove()
                                    cancel_delayed_work_sync(...)
                                    iris_core_deinit()
                                    video_unregister_device(...)
                                    mutex_destroy(&core->lock)
                                    devres frees core
      /* timeout expires */
      mutex_lock(&core->lock)     <-- use-after-free
      schedule_delayed_work(...)

Because iris_core_deinit() powers off the VPU without completing
core->core_init_done, the waiter is guaranteed to time out, either
re-arming sys_error_handler after cancel_delayed_work_sync() or touching
a destroyed mutex on freed devm memory.

[Severity: Medium]
Does scheduling sys_error_handler here create an unbounded recovery loop
when firmware persistently fails to respond to SYS_INIT?

iris_sys_error_handler() unconditionally calls iris_core_deinit()
followed by iris_core_init(), which re-enters
iris_wait_for_system_response().  Every 1000 ms timeout reschedules
sys_error_handler 10 ms later with no retry limit or check for open
instances.

This stalls a system_percpu_wq worker, repeatedly reloads firmware and
runs TrustZone PAS authentication calls, and prevents VPU runtime
autosuspend (1500 ms delay) indefinitely.

[Severity: Medium]
Can a stale timeout in iris_wait_for_system_response() overwrite a
recovered IRIS_CORE_INIT state back to IRIS_CORE_ERROR?

If a firmware system error occurs during SYS_INIT,
iris_sys_error_handler() runs 10 ms later without waking the existing
waiter, and the recovered SYS_INIT reply only calls complete() rather
than complete_all():

CPU0                              CPU1 / kworker
iris_open() -> iris_core_init()
  reinit_completion(&core_init_done)
  wait_for_completion_timeout()
                                  /* FW system error -> 10 ms later */
                                  iris_sys_error_handler()
                                    iris_core_deinit()
                                    iris_core_init()
                                      reinit_completion(&core_init_done)
                                      wait_for_completion_timeout()
                                  /* recovered FW replies */
                                  complete(&core_init_done)
                                    -> wakes CPU1 only
  /* CPU0 times out */
  mutex_lock(&core->lock)
  core->state =3D IRIS_CORE_ERROR   <-- corrupts recovered core
  schedule_delayed_work(...)

When CPU0 times out, it overwrites the healthy core->state without
checking whether recovery already completed and triggers a spurious
teardown.  Completing core_init_done with complete_all() during deinit or
tracking an init generation would avoid stale timeouts.

> @@ -61,7 +75,7 @@ int iris_core_init(struct iris_core *core)
>  		goto exit;
>  	} else if (core->state =3D=3D IRIS_CORE_ERROR) {
>  		ret =3D -EINVAL;
> -		goto error;
> +		goto exit;
>  	}

[Severity: Medium]
Can preserving IRIS_CORE_ERROR here permanently wedge the device if
firmware returns a SYS_INIT error?

When firmware replies with a failed SYS_INIT status,
iris_hfi_gen2_handle_system_init() and iris_hfi_gen1_sys_init_done() set
core->state =3D IRIS_CORE_ERROR without scheduling sys_error_handler.  If
that response arrives before iris_wait_for_system_response() checks
core->state =3D=3D IRIS_CORE_ERROR, it returns -EIO immediately and bypasses
the new schedule_delayed_work() on the timeout path.

Because iris_pm_suspend() skips power-off when core->state !=3D
IRIS_CORE_INIT and iris_sys_error_handler() is never scheduled, every
later open() fails with -EINVAL while VPU power and DMA queues remain
active until module unload.

[ ... ]

> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/=
drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> index 0c4ee6361e403..49c1dd160b6c6 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> @@ -280,9 +280,8 @@ static int iris_hfi_gen2_handle_system_error(struct i=
ris_core *core,
>  	if (pkt)
>  		dev_err(core->dev, "received system error of type %#x\n", pkt->type);
> =20
> -	core->state =3D IRIS_CORE_ERROR;
> -
>  	mutex_lock(&core->lock);
> +	core->state =3D IRIS_CORE_ERROR;
>  	list_for_each_entry(instance, &core->instances, list)
>  		iris_inst_change_state(instance, IRIS_INST_ERROR);
>  	mutex_unlock(&core->lock);

[Severity: Medium]
The commit message states that core->state updates to IRIS_CORE_ERROR are
serialized under core->lock, but several other sites remain unlocked.

iris_hfi_gen2_response_handler() writes core->state =3D IRIS_CORE_ERROR
without core->lock right before calling
iris_hfi_gen2_handle_system_error() on the watchdog path.  The same
unlocked writes remain in iris_hfi_gen1_sys_event_notify(),
iris_hfi_gen1_sys_init_done(), and iris_hfi_gen2_handle_system_init(),
and iris_wait_for_system_response() still reads core->state without
holding core->lock.

Concurrent writes from the threaded IRQ handler can race with core->lock
holders such as iris_core_init() and iris_core_deinit(), causing lost
state transitions and KCSAN data races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101184306.4217=
3-1-nicola084@gmail.com?part=3D2
