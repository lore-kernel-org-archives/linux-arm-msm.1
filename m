Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923564;
	b=TPyydl4s+GpMo4mK8DQ5lNshZ0IkQ2erqWBT/y3NVuT1uQYI1uTlcxWObI1fLJ0N1z2c
	 thLL9VfgcBLpSc50CNqhuD6MFBC52RF1CFpaKC88GULT7Hj10fwelQFrV15QvvABQ/EDf
	 jYbH0pstYH6KT/2HkfjMgp5t1oT8382BOIa0RY5TC/IdNs5ZOWK/Xsgp41FkWzyzITm6x
	 gx6Mj+MRSB8D/to29gsPAevPvKxRqVV07rVT245l5Kgl3sFw9nJ+HTtvCKGgCCys3lUuq
	 Vpi10Dcp4LsYUyBF6f9BxHPc2J1bk6XlCoEPnYr3kZUIoSPSe0BFVn0K+BLDCRTC1Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923564;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eHifbzYmKcP7yJRZU+sNI4rjgpUM78RuNbbRl0Fh2U8=;
	b=AEWdt1Fl6bPrZ3dbisAf5qq6X/HY0y+BWa/CanTpmJlVe9OOjzX2ord/TnEnHeIq/VGD
	 AXvEYkV6q0FOGmdKHavQAQL7RIGITguqqGkLueLfLhrJ/b0z1W8G0n9TiLjL0NjhQZ3Dx
	 g7Fga/LhD4K7sTaCDo65kCk7SgO0+xFiYRlAT5jETTT7lTCd2EYF7ssChoYWRvNuWCBth
	 4JqFD527rS8xktqxlJkuCnCtx/oaOZJu1SY+XsKgt8ULV7hwilkkV4dSBwYcRJHj/goOq
	 cqV0FotdXdFFMtB4tP7mNWITAPTJrQGWRL76o3braxZnkTr1b/GZWFxUnPdXcv9hIrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kejbmb++;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77216606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 07:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kejbmb++
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68C71F000D9;
	Tue, 22 Dec 2026 07:12:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797923564;
	bh=eHifbzYmKcP7yJRZU+sNI4rjgpUM78RuNbbRl0Fh2U8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kejbmb++BeHaYUQ79CGnGSbd83RvJFglA5clC8y/n5LHi5lAmsZzLhP2gGc9oAkjP
	 Sr+OLRWClcoPHSG30dlbzm8ouRUBL+nV8Ed4CHodeYEYWAVUuSg5ZnE2blxyJmvcmG
	 Zh2OyR/NEaupXIw6PDl2eePg+gXvZNvNDRGXY1WEqU6W6oB/Ao/EJFvVUM973QjX6C
	 2LlnvI9w0UEyGYYEi+m8ao0GaKertoV0b94WxIrxOrv2ffEWdlAEtoPIKMO+9C02sN
	 h3lUa5te0rSEwmizyIYBP2qh0ZS+JXSwl8WpzEvFgI3WovwyRDN0eEYqe99CeLyRLg
	 S0K20pd53uIaA==
Message-ID: <sashiko-outbox-283918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/5] media: iris: Tear the core down when the
 firmware does not become ready
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gourav Kumar" <gourav.kumar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-1-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
 <20261222-iris-core-open-error-fixes-v2-1-b07d9f17564c@oss.qualcomm.com>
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
Date: Tue, 22 Dec 2026 07:12:43 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] media: iris: iris_core_deinit() tears down core under
  concurrent iris_open()
- [Medium] media: iris: iris_sys_error_handler() race on core_init_done
  tears down core
- [Medium] media: iris: uncanceled sys_error_handler work runs after
  iris_core_deinit()
- [Medium] media: iris: watchdog ISR clobbers core->state causing
  unclocked VPU power-off
- [Medium] media: iris: unlocked core->state write on timeout causes
  double core deinit
--

commit a95466c32b9eba0b791819a1aeec74a393972ac9
Author: Gourav Kumar <gourav.kumar@oss.qualcomm.com>

media: iris: Tear the core down when the firmware does not become ready

This commit calls iris_core_deinit() in iris_core_init() when
iris_wait_for_system_response() returns an error, so that firmware, VPU
power, and HFI queues are cleaned up on timeout or failure.

> diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media=
/platform/qcom/iris/iris_core.c
> index d558475986ff0..e9b2c11f255ff 100644
> --- a/drivers/media/platform/qcom/iris/iris_core.c
> +++ b/drivers/media/platform/qcom/iris/iris_core.c
> @@ -98,7 +98,11 @@ int iris_core_init(struct iris_core *core)
> =20
>  	mutex_unlock(&core->lock);
> =20
> -	return iris_wait_for_system_response(core);
> +	ret =3D iris_wait_for_system_response(core);
> +	if (ret)
> +		iris_core_deinit(core);
> +
> +	return ret;
> =20
>  error_unload_fw:
>  	iris_fw_unload(core);

[Severity: Medium]
Can iris_core_deinit() tear down the core underneath a concurrent
iris_open()?

iris_core_init() sets core->state to IRIS_CORE_INIT and drops core->lock
before waiting in iris_wait_for_system_response().  Another thread opening
either the decoder or encoder device sees IRIS_CORE_INIT, returns 0
immediately, and registers an active session on core->instances via
iris_add_session():

CPU0                              CPU1
iris_open()
  iris_core_init()
    core->state =3D IRIS_CORE_INIT
    mutex_unlock(&core->lock)
    iris_wait_for_system_response()
                                  iris_open()
                                    iris_core_init()
                                      /* sees IRIS_CORE_INIT, returns 0 */
                                    iris_add_session(inst)
    /* times out */
    iris_core_deinit(core)  <-- tears down core under active session

When CPU0 times out, iris_core_deinit() unloads firmware, powers off the
VPU, frees the HFI DMA queues, and resets core->state to IRIS_CORE_DEINIT
without transitioning active sessions in core->instances to IRIS_INST_ERROR.

[Severity: Medium]
What happens if iris_sys_error_handler() recovers the core while
iris_core_init() is still waiting on core->core_init_done?

If firmware hits a system error or watchdog timeout during boot, the
response handler sets core->state to IRIS_CORE_ERROR and schedules
core->sys_error_handler after 10 ms without completing core->core_init_done.
Ten milliseconds later, iris_sys_error_handler() reboots the core and also
waits on core->core_init_done:

CPU0                              kworker
iris_core_init()
  wait_for_completion_timeout()
  /* fw error schedules work */
                                  iris_sys_error_handler()
                                    iris_core_deinit(core)
                                    iris_core_init(core)
                                      wait_for_completion_timeout()
  /* complete() wakes CPU0 */
                                      /* times out */
                                      iris_core_deinit(core)
                                        <-- tears down recovered core

Because iris_hfi_gen1_sys_init_done() and iris_hfi_gen2_handle_system_init()
use complete() rather than complete_all(), only one waiter is woken when the
recovered firmware reports ready.  The other waiter times out and calls
iris_core_deinit(), tearing down the healthy recovered core.

[Severity: Medium]
Should iris_core_init() cancel core->sys_error_handler before returning on
error?

If firmware reports a system error during init, the response handler
schedules core->sys_error_handler with a 10 ms delay.  When
iris_wait_for_system_response() fails, iris_core_deinit() resets core->state
to IRIS_CORE_DEINIT without disarming that work item:

CPU0                              kworker
iris_core_init()
  /* fw error schedules sys_error_handler (10 ms) */
  iris_wait_for_system_response() /* -EIO */
  iris_core_deinit(core)          /* state =3D IRIS_CORE_DEINIT */
iris_open()                       /* retry succeeds */
                                  iris_sys_error_handler()
                                    iris_core_deinit(core)  <-- kills sessi=
on
                                    iris_core_init(core)

If a retry iris_open() succeeds within the 10 ms window, the stale work item
tears down and reboots the core underneath the new session.  If no retry
happens, iris_sys_error_handler() still runs iris_core_init() in the
background after iris_open() already dropped its runtime PM reference via
pm_runtime_put_sync().

[Severity: Medium]
Could a watchdog interrupt racing with an init timeout cause a second
iris_vpu_power_off() on unclocked hardware?

iris_hfi_isr_handler() clears the interrupt under core->lock (recording the
watchdog bit in core->intr_status), drops core->lock, and runs
iris_hfi_gen2_response_handler() unlocked.  If iris_core_init() times out
and calls iris_core_deinit() in that window, iris_vpu_power_off() skips
disable_irq(core->irq) (and therefore synchronize_irq()) when
iris_vpu_watchdog() is true:

CPU0                              irq/iris_hfi_isr_handler
iris_core_init()
  wait_for_completion_timeout()
                                  iris_vpu_clear_interrupt() /* watchdog */
                                  mutex_unlock(&core->lock)
  /* times out */
  iris_core_deinit(core)
    iris_vpu_power_off(core)      /* skips disable_irq() */
    core->state =3D IRIS_CORE_DEINIT
                                  iris_hfi_gen2_response_handler()
                                    core->state =3D IRIS_CORE_ERROR
                                    schedule_delayed_work(...)

kworker: iris_sys_error_handler() -> iris_core_deinit()
  pm_runtime_resume_and_get()     /* iris_pm_resume() skips power-on */
  iris_vpu_power_off(core)        <-- unclocked MMIO & double power-off

When iris_sys_error_handler() runs iris_core_deinit(), iris_pm_resume() sees
core->state =3D=3D IRIS_CORE_ERROR and returns 0 without powering on the VP=
U.
iris_core_deinit() then calls iris_vpu_power_off() a second time with clocks
and power domains off, performing unclocked MMIO accesses and
double-disabling clocks and power domains.

[Severity: Medium]
As reported by Bryan O'Donoghue on v1 [1], is the unlocked core->state write
in iris_wait_for_system_response() safe now that iris_core_init() calls
iris_core_deinit() on timeout?

iris_core_init() unlocks core->lock before calling
iris_wait_for_system_response(), which writes core->state =3D IRIS_CORE_ERR=
OR
without locking on timeout.  If a concurrent iris_core_deinit() from
iris_sys_error_handler() or iris_remove() runs during the wait, that
unlocked write overwrites IRIS_CORE_DEINIT back to IRIS_CORE_ERROR:

CPU0                              CPU1
iris_core_init()
  mutex_unlock(&core->lock)
  iris_wait_for_system_response()
    wait_for_completion_timeout()
                                  iris_remove() / iris_sys_error_handler()
                                    iris_core_deinit(core)
                                      iris_vpu_power_off(core)
                                      core->state =3D IRIS_CORE_DEINIT
    /* times out */
    core->state =3D IRIS_CORE_ERROR /* unlocked write */
  iris_core_deinit(core)
    /* sees IRIS_CORE_ERROR */
    iris_vpu_power_off(core)      <-- double power-off & unclocked MMIO

CPU0's iris_core_deinit() then observes core->state !=3D IRIS_CORE_DEINIT a=
nd
runs iris_fw_unload() and iris_vpu_power_off() a second time on
already-powered-off hardware, issuing unclocked MMIO accesses,
double-disabling clocks and power domains, and calling disable_irq() twice.

[1] https://lore.kernel.org/r/3d6e5cfd-fb7f-4ed5-9f1e-9475e44c65f8@kernel.o=
rg

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-iris-core-=
open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com?part=3D1
