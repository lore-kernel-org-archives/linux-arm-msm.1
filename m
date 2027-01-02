Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900696;
	b=uATAE8U9pvscTan7iIUWwsA/Vs1Cmr8QEEY8cjaF4V9nkESEuQ0m6GTLtPwgotQI8ce+
	 Mts2YjRexRczn0pTNMd/zASQVfjl20lz8T6sjBcbpWIlb5zJ+/r8aJBiz0bKfbS9M2qce
	 Bj7gcFfLRozoTMHGJOSiTf7jeYkcTA6etTH1UxMe0PvBhxlA3/UZw8TGY3bmKPg4AFx+Y
	 KcfY9JjjTDkJmH7n22CB0JCnuc0XrmM7+a034q4Tb8pru0peEQcr8gSIgsjMq+wi/Hs9R
	 j/rb/h89myNmaAgYdXRPR3Yct1sEKZV6FKYXwKzQWXeJYOGi8ydqbO4a/srm7YuFFTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KuhHskjrCL9Axhb+6HKv7NhRPVLwWJmCW5GzoJiyDac=;
	b=qGGIOjysyq2DelSNntI1Fq/GANdi2kJcD1N1L9X+8QAu3tD472Rg4jH7PJLlgS99febu
	 pjULnUXo7MVxZfXxM8MfqCOpx5dbGWtuDS6eLZu12IDIQVLhyzNh8YfFfuVGi2IeALo82
	 7mPKf9GVSPy+W/ARROAWRxPXb0PyHiHPpo6B2PEv8g9B893Si7BMj/WTp0aZntmXOgtiI
	 sWhID0cLkU0qZALknsHsLKMmLhaenb4u9PiIvqDMnYRMLysnX43cefvn4/1m/pkQsrFn1
	 0q27EzYWwj+Xp385EjQ3wZJh4yIj2taHVqOaVNc6zg4huiyV7Z9gNqSGWq/EEiH6aug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAqSrsl5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D44B606A31F;
	Sat,  2 Jan 2027 14:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAqSrsl5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05D8B1F000C4;
	Sat,  2 Jan 2027 14:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798900696;
	bh=KuhHskjrCL9Axhb+6HKv7NhRPVLwWJmCW5GzoJiyDac=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EAqSrsl5zb9IdM8vEc8t5yuU2gqeRUgT3f5jqZSQW/XO1imorkyfwkmm2EroE9xL2
	 aZj5lagjBiOF9WC77xQ/F9r0WrFcpuOTGN2bmhYS/drxkbOsQd1BzdMUJQ2Q+ylaLx
	 oWoXASNqqycablj/wAHS091A9iDLUYxTnGTn1sbabaP0ZDE8SLy3Omqu2vwS/Ay3PM
	 EH2POuszDz3yQgMUwXtgDE5vQlnAi5J0q2gn4m2WCKE5rDqYCqAJxPf4ADEpIBybVO
	 5QHzye06/hMxkjyWPX2zlgm4DC/CpgstEKx4SxO1bwR9CnifTIKirs6AAWf20pAXgS
	 NTYCCTTIosElQ==
Message-ID: <sashiko-outbox-295540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: don't miss the QMI service
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
In-Reply-To: <20270102-slimbus-ngd-qmi-wait-v1-1-6e22c381e8e8@oss.qualcomm.com>
References: <20270102-slimbus-ngd-qmi-wait-v1-1-6e22c381e8e8@oss.qualcomm.com>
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
Date: Sat, 02 Jan 2027 14:38:15 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] slimbus: NULL deref on ngd->base when ngd_up_work runs during
  probe
- [High] slimbus: UAF and unlocked race in qcom_slim_ngd_remove()
  teardown
- [High] slimbus: unvalidated local QRTR server in
  qcom_slim_ngd_qmi_new_server()
- [Medium] slimbus: sticky qmi_up lets ngd_up_work re-enable during
  shutdown
- [Medium] slimbus: !qmi.handle guard wedges recovery after enable
  failure
--

commit f6e0839f6903a24a4d056c333a30fd48bcecf3b5
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

slimbus: qcom-ngd-ctrl: don't miss the QMI service

This commit changes qcom_slim_ngd_qmi_new_server() to use complete_all()
and schedule ngd_up_work directly, and replaces the timed wait in
qcom_slim_ngd_up_worker() with a non-blocking check on qmi_up and
ctrl->qmi.handle so the controller is enabled whenever the QMI service
appears.

> diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-c=
trl.c
> index 9edeeec146b9c..d5318bbea6297 100644
> --- a/drivers/slimbus/qcom-ngd-ctrl.c
> +++ b/drivers/slimbus/qcom-ngd-ctrl.c
> @@ -1459,7 +1459,8 @@ static int qcom_slim_ngd_qmi_new_server(struct qmi_=
handle *hdl,
>  	qmi->svc_info.sq_node =3D service->node;
>  	qmi->svc_info.sq_port =3D service->port;
> =20
> -	complete(&ctrl->qmi_up);
> +	complete_all(&ctrl->qmi_up);
> +	schedule_work(&ctrl->ngd_up_work);
> =20
>  	return 0;
>  }

[Severity: High]
Can scheduling ngd_up_work here cause a NULL pointer dereference on
ngd->base during probe?

In of_qcom_slim_ngd_register(), platform_device_add() runs before
ngd->base is assigned:

drivers/slimbus/qcom-ngd-ctrl.c:of_qcom_slim_ngd_register() {
    ...
		ret =3D platform_device_add(ngd->pdev);
		if (ret) {
			platform_device_put(ngd->pdev);
			kfree(ngd);
			return ret;
		}
		ngd->base =3D ctrl->base + ngd->id * data->offset +
					(ngd->id - 1) * data->size;
    ...
}

Because qcom_slim_ngd_driver is already registered and driver_override is
set, platform_device_add() synchronously calls qcom_slim_ngd_probe() ->
qcom_slim_ngd_qmi_svc_event_init().  When the ADSP QMI service is already
running, qcom_slim_ngd_qmi_new_server() schedules ngd_up_work immediately,
which can run qcom_slim_ngd_power_up() -> readl_relaxed(ngd->base +
NGD_STATUS) while ngd->base is still NULL.

This can also enable the NGD hardware and register child SLIMbus devices
before enable_irq() runs in qcom_slim_ngd_ctrl_probe().  Initializing
ngd->base before platform_device_add() avoids the NULL dereference.

[Severity: High]
Does scheduling ngd_up_work from qcom_slim_ngd_qmi_new_server() expose a
use-after-free on ctrl->ngd and ctrl->qmi.handle during teardown?

qcom_slim_ngd_remove() calls qcom_slim_ngd_enable(ctrl, false) and
qcom_slim_ngd_exit_dma() without holding ctrl->ssr_lock, stops QMI service
events only afterward, and never calls cancel_work_sync(&ctrl->ngd_up_work)
before freeing ctrl->ngd:

CPU0                              CPU1
qcom_slim_ngd_remove()
  qcom_slim_ngd_enable(..., false)
                                  qcom_slim_ngd_qmi_new_server()
                                    schedule_work(&ctrl->ngd_up_work)
  qcom_slim_ngd_exit_dma(ctrl)
  qcom_slim_ngd_qmi_svc_event_deinit(...)
  kfree(ctrl->ngd)
  ctrl->ngd =3D NULL
                                  qcom_slim_ngd_up_worker()
                                    qcom_slim_ngd_enable(ctrl, true)
                                      qcom_slim_ngd_power_up(ctrl)
                                        readl_relaxed(ngd->base + ...)
                                          <-- NULL deref / use-after-free

The same uncancelled ngd_up_work can also race with unlocked
qcom_slim_qmi_exit() on ctrl->qmi.handle, or dereference freed ctrl if
qcom_slim_ngd_ctrl_probe() fails in pdr_add_lookup() or
qcom_register_ssr_notifier() after of_qcom_slim_ngd_register() armed the
QMI lookup.  Teardown needs to stop QMI service events first, call
cancel_work_sync(&ctrl->ngd_up_work), and serialize
qcom_slim_ngd_enable(ctrl, false) under ctrl->ssr_lock.

[Severity: High]
Should qcom_slim_ngd_qmi_new_server() reject local-node registrations?

Any unprivileged local process in init_net can open an AF_QIPCRTR socket
and send QRTR_TYPE_NEW_SERVER for SLIMBUS_QMI_SVC_ID to QRTR_PORT_CTRL,
since net/qrtr/ns.c:ctrl_cmd_new_server() performs no capability check.

Because qcom_slim_ngd_qmi_new_server() now schedules ngd_up_work directly
without SSR or PDR gating, a spoofed local server can hijack
ctrl->qmi.handle (blocking the real ADSP service) and drive
qcom_slim_ngd_power_up() to access ctrl->base and ngd->base while the ADSP
has not clocked the hardware, risking a bus fault.  Ignoring
SELECT_INSTANCE_REQ also lets the process repeatedly stall ctrl->ssr_lock
on system_percpu_wq for SLIMBUS_QMI_RESP_TOUT.

Checking service->node =3D=3D hdl->sq.sq_node in qcom_slim_ngd_qmi_new_serv=
er()
would prevent local users from spoofing the remote ADSP service.

> @@ -1539,15 +1540,10 @@ static void qcom_slim_ngd_up_worker(struct work_s=
truct *work)
> =20
>  	ctrl =3D container_of(work, struct qcom_slim_ngd_ctrl, ngd_up_work);
> =20
> -	/* Make sure qmi service is up before continuing */
> -	if (!wait_for_completion_interruptible_timeout(&ctrl->qmi_up,
> -						       msecs_to_jiffies(MSEC_PER_SEC))) {
> -		dev_err(ctrl->dev, "QMI wait timeout\n");
> -		return;
> -	}
> -
>  	mutex_lock(&ctrl->ssr_lock);
> -	qcom_slim_ngd_enable(ctrl, true);
> +	/* Scheduled again once the QMI service is up */
> +	if (completion_done(&ctrl->qmi_up) && !ctrl->qmi.handle)
> +		qcom_slim_ngd_enable(ctrl, true);
>  	mutex_unlock(&ctrl->ssr_lock);
>  }

[Severity: Medium]
Can the sticky qmi_up completion let ngd_up_work re-enable the controller
during an SSR or PDR shutdown?

complete_all(&ctrl->qmi_up) leaves ctrl->qmi_up permanently signaled until
qcom_slim_ngd_qmi_del_server() runs asynchronously.  When
QCOM_SSR_BEFORE_SHUTDOWN arrives before the remoteproc stops,
qcom_slim_ngd_down() clears ctrl->qmi.handle and drops ctrl->ssr_lock
while ctrl->qmi_up is still done:

CPU0                              CPU1
qcom_slim_ngd_ssr_pdr_notify()
  ctrl->state =3D QCOM_SLIM_NGD_CTRL_DOWN
  qcom_slim_ngd_down(ctrl)
    mutex_lock(&ctrl->ssr_lock)
    qcom_slim_qmi_exit(ctrl)
      ctrl->qmi.handle =3D NULL
    mutex_unlock(&ctrl->ssr_lock)
                                  qcom_slim_ngd_up_worker()
                                    mutex_lock(&ctrl->ssr_lock)
                                    completion_done(&ctrl->qmi_up) =3D=3D t=
rue
                                    !ctrl->qmi.handle =3D=3D true
                                    qcom_slim_ngd_enable(ctrl, true)
  qcom_slim_ngd_exit_dma(ctrl)        qcom_slim_ngd_init_dma(ctrl)
                                        <-- races with exit_dma

If a queued ngd_up_work runs in that window, it re-registers the
controller against a shutting-down ADSP and runs qcom_slim_ngd_init_dma()
concurrently with unlocked qcom_slim_ngd_exit_dma(), risking a DMA buffer
double free or use-after-free.

[Severity: Medium]
Does guarding enablement with !ctrl->qmi.handle wedge recovery if
qcom_slim_ngd_enable() fails partway through?

qcom_slim_qmi_init() assigns ctrl->qmi.handle before hardware resume and
controller registration.  If qcom_slim_ngd_power_up() fails while
ctrl->state is QCOM_SLIM_NGD_CTRL_DOWN, qcom_slim_ngd_runtime_resume()
returns 0 while leaving ctrl->state at QCOM_SLIM_NGD_CTRL_DOWN and
ctrl->qmi.handle non-NULL.

Subsequent up notifications then skip enablement because !ctrl->qmi.handle
is false, and even a full SSR or PDR down-up cycle skips
qcom_slim_ngd_down() because qcom_slim_ngd_ssr_pdr_notify() checks
ctrl->state !=3D QCOM_SLIM_NGD_CTRL_DOWN, leaving SLIMbus unusable until
reload or reboot.  Similarly, if slim_register_controller() fails in
qcom_slim_ngd_enable(), it returns without calling qcom_slim_qmi_exit(),
leaving ctrl->qmi.handle set and blocking retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102-slimbus-ng=
d-qmi-wait-v1-1-6e22c381e8e8@oss.qualcomm.com?part=3D1
