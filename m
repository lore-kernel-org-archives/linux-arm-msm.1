Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476515;
	b=yo3tIYZeyRwWvWpEJbgkogk34QydOafcdPaaVX12eJaLjyIAIzRgH26XKupzG6RoHeQn
	 INQWPvE/lumufRNXvL0xD7kgnqmrV+rbi4swdCyT02sDnQeZzN8s//YUDzYSGUfRl7Yo0
	 fonA2t0AtX/EfisajzvtzWxTeeoa1KDx5Nqesh5EyVIU7Ox9QWcEtdIMMvm0VSBTVCg42
	 M08DdtTWPhS+Tx/SJDnPUN4TBNg+L+LSmevCTwtqc2SgGWbLBBzT6n1BwLYT88vvzMpj0
	 fpuYgpnJSxK9RJ7/XE9JxGVws7ecDa05V0wgTT/Ti1qUms9dy2ol5g5DLCqM7HDxaag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476515;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HicaFzg7awUvcrrmMWni7n4xrvqYSzw0+bi5TKzjso0=;
	b=B9OBLaFlSb0Z7x7/rZga0+2TRKP+NmW8JcT3gpF4TpeIeRt4xT8+xFc1SSzeOmRWfX2m
	 RDTzK1zSOs4IJq+7CXzJctK9AUa7ggPKqLA+vQW/M03vZTQdpJl8qjWIqDDC1bGKjXra0
	 6MDk4mvynAhWFLLt6kv9tedWs0gTGtGZjCD3fLAUwRB06A1qa6LvVIPlPg0F+RMx+u8H6
	 HpwhgOCofQvpmYxuRZtz1XurKu2XqOSQMiQvIJ6vMFneyhjm8Dacud3fiiQrsHmnNmxSb
	 9FY+/KDlGi5Qon2Y1Aoiql93Jrk7cKfdP+3vivNCEKeSvmbU1f9Z1L/l7YLxR+klllA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEJpLWH4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB4A606A68F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 16:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEJpLWH4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1102A1F000DB;
	Mon, 28 Dec 2026 16:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476515;
	bh=HicaFzg7awUvcrrmMWni7n4xrvqYSzw0+bi5TKzjso0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OEJpLWH4QTyMrwsVmFiA6W+TexlDmod5CM1Czj5uM/kaY1EgZiIiCuv7p08rbROPe
	 lZnnTYsWt/DKMIPlRic4otntHeqfUM+Bfb+E7CnvZ2zgqddvuapTzSK5OCJrFpyVJO
	 ucNT+xlc1Q/kCqGGIJghEgxae+jxb9A4rDfVYKQb3CdB/EJyVSkO4+sQm0uv9Z3C+v
	 OxscFEBYDlstq1rwcJ4uVMtHPZJu6TcrwgVEGMhsa+JCMg/40gHvqTIwdRaydsBzV7
	 rI0j9Mihq4GqopMeKD0rDE9KtarKtMg4kePNmFvXsAQQwC4RF4R+B5J7VkhZ+FFNpx
	 PSt2+Q53Mhvtg==
Message-ID: <sashiko-outbox-290630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] Bluetooth: hci_qca: apply two pending upstream
 candidates
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228162759.6710-1-riverzhou2000@163.com>
References: <river-v2-10-wireless-cover-20261228@163.com>
 <20261228162759.6710-1-riverzhou2000@163.com>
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
Date: Mon, 28 Dec 2026 16:48:34 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] Bluetooth: hci_qca: serport tty UAF via hdev->flush() before
  qca_port_close()
- [Medium] Bluetooth: hci_qca: incomplete error_reset cancellation in
  qca_setup()
- [Medium] Bluetooth: hci_qca: uncancelled vote-off works and stuck
  votes in power off
- [Medium] Bluetooth: hci_qca: IBS RX handlers ignore QCA_IBS_DISABLED
  in qca_power_off()
- [Medium] Bluetooth: hci_qca: racy cancel_work() and late rx_work flush
  in qca_setup()
- [Low] Bluetooth: hci_qca: missing Fixes trailers for bundled bug fixes
--

commit 71d2b55074d20da1d83f18dd7e453e15d4276cfa
Author: River Zhou <riverzhou2000@163.com>

> Bluetooth: hci_qca: apply two pending upstream candidates
>
> - Reset the in-band sleep state on power off: stop IBS work/timers and put
>   tx/rx IBS state back to asleep when the controller loses power.
> - Break endless crash and recovery loop: flush hci tx, rx_work and cancel
>   error_reset before retrying BT power on.
> Signed-off-by: River Zhou <riverzhou2000@163.com>

[Severity: Low]
This bundles two independent bug fixes without Fixes: trailers.  Should the=
se
be split into separate patches with their corresponding tags?

  Fixes: 035a960e7a27 ("Bluetooth: hci_qca: Disable IBS state machine and f=
lush Tx buffer")
  Fixes: bb2500ab0270 ("Bluetooth: hci_qca: Retry btsoc initialize when it =
fails")

> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index d693e28427251..769170ffa422c 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@ -2094,12 +2094,18 @@ static int qca_setup(struct hci_uart *hu)
>  		if (retries < MAX_INIT_RETRIES) {
>  			bt_dev_warn(hdev, "Retry BT power ON:%d", retries);
>  			if (hu->serdev) {
> +				if (hdev->flush)
> +					hdev->flush(hdev);
>  				qca_port_close(hu);

[Severity: High]
Can calling hdev->flush() right before qca_port_close() cause a use-after-f=
ree
on serport->tty?

For serdev devices, hdev->flush is hci_uart_flush(), which calls
__hci_uart_flush(hdev, true).  That re-enables hu->write_work and replays a=
ny
pending HCI_UART_TX_WAKEUP via hci_uart_tx_wakeup().  Immediately afterward,
qca_port_close() closes the serdev port without holding hu->proto_lock or
keeping hu->write_work disabled:

CPU0                                  CPU1
qca_setup()
  hdev->flush(hdev)
    __hci_uart_flush(hdev, true)
      enable_work(&hu->write_work)
      hci_uart_tx_wakeup(hu)
                                      hci_uart_write_work()
                                        ttyport_write_buf()
                                          tty =3D serport->tty
                                          test_bit(SERPORT_ACTIVE, ...)
  qca_port_close(hu)
    serdev_device_close(hu->serdev)
      ttyport_close()
        tty_release_struct(tty, ...)
        serport->tty =3D NULL
                                          set_bit(..., &tty->flags)
                                            <-- use-after-free

This reproduces the same flush-before-close race that commit 62fd917f6d2d
("Bluetooth: hci_serdev: stop write_work before closing the port") fixed in
hci_uart_close().

>  				ret =3D qca_port_open(hu);
>  				if (ret) {
>  					bt_dev_err(hdev, "failed to open port");
>  					return ret;
>  				}
> +				flush_work(&hdev->rx_work);
> +				if (cancel_work(&hdev->error_reset))
> +					bt_dev_warn(hdev, "Cancel hardware error 0x%2.2x recovery on retry",
> +						    hdev->hw_error_code);
>  			}
>  			retries++;
>  			goto retry;

[Severity: Medium]
Can cancel_work(&hdev->error_reset) miss an hci_error_reset() that is alrea=
dy
running?

When qca_setup() runs in process context (such as hci_dev_open() via
HCIDEVUP), hdev->req_workqueue is idle while qca_setup() holds hdev->req_lo=
ck.
An incoming HCI_EV_HARDWARE_ERROR starts hci_error_reset() immediately:

CPU0 (hci_dev_open)                   CPU1 (req_workqueue)
hci_dev_do_open()
  hci_req_sync_lock(hdev)
  qca_setup()
    /* HCI_EV_HARDWARE_ERROR arrives */
                                      hci_error_reset()
                                        hci_dev_do_close(hdev)
                                          hci_req_sync_lock(hdev)
                                            <-- blocks on req_lock
    cancel_work(&hdev->error_reset)
      /* returns false: running */
  hci_req_sync_unlock(hdev)
                                          /* tears down & reopens hdev */

Because hdev->error_reset is already executing rather than pending,
cancel_work() returns false, and hci_error_reset() tears down and reopens t=
he
controller right after qca_setup() releases hdev->req_lock.

In addition, flush_work(&hdev->rx_work) runs after qca_port_open() has alre=
ady
re-enabled RX, so incoming bytes on the reopened port can queue rx_work and
error_reset after the flush and race with reading hdev->hw_error_code.  The
flush should happen while the port is closed.

[Severity: Medium]
Does skipping this cleanup on retry exhaustion still leave the endless
recovery loop open?

When qca_setup() returns an error after exhausting MAX_INIT_RETRIES, on a
failed qca_port_open(), or on a non-serdev retry, hdev->error_reset is not
cancelled.  hci_dev_open_sync() then flushes hdev->rx_work without cancelli=
ng
hdev->error_reset and leaves HCI_UP clear, so hci_error_reset() sees
hci_dev_do_close() return 0 and calls hci_dev_do_open(), re-entering
qca_setup() with retries reset to 0.

Also, hci_qca is reaching directly into private HCI core fields
(hdev->rx_work, hdev->error_reset, hdev->hw_error_code) that no other
transport driver touches; suppressing or cancelling setup-phase hardware er=
ror
recovery belongs in HCI core.

> @@ -2268,7 +2274,22 @@ static void qca_power_off(struct hci_uart *hu)
>  	 */
>  	spin_lock_irqsave(&qca->hci_ibs_lock, flags);
>  	set_bit(QCA_IBS_DISABLED, &qca->flags);
> +	spin_unlock_irqrestore(&qca->hci_ibs_lock, flags);
> +
> +	/*
> +	 * The controller loses the IBS state with its power and comes back
> +	 * with both sides asleep, as qca_open() assumes.  Stop the IBS work
> +	 * and timers, drop what they queued and start over from there.
> +	 */
> +	cancel_work_sync(&qca->ws_awake_device);
> +	cancel_work_sync(&qca->ws_awake_rx);
> +	timer_delete_sync(&qca->wake_retrans_timer);
> +	timer_delete_sync(&qca->tx_idle_timer);
> +
> +	spin_lock_irqsave(&qca->hci_ibs_lock, flags);
>  	qca_flush(hu);
> +	qca->tx_ibs_state =3D HCI_IBS_TX_ASLEEP;
> +	qca->rx_ibs_state =3D HCI_IBS_RX_ASLEEP;
>  	spin_unlock_irqrestore(&qca->hci_ibs_lock, flags);

[Severity: Medium]
Can incoming IBS RX bytes defeat this quiescing while the serial port is st=
ill
open?

qca_power_off() runs before power is cut or the port is closed, but
device_want_to_wakeup() and device_woke_up() only check QCA_SUSPENDING (and
device_want_to_sleep() checks neither) instead of QCA_IBS_DISABLED:

CPU0 (qca_power_off)                 CPU1 (RX / workqueue)
set_bit(QCA_IBS_DISABLED, ...)
cancel_work_sync(&qca->ws_awake_rx)
...
qca_flush(hu)
qca->rx_ibs_state =3D HCI_IBS_RX_ASLEEP
                                     device_want_to_wakeup()
                                       queue_work(..., &qca->ws_awake_rx)
                                     qca_wq_awake_rx()
                                       qca->rx_ibs_state =3D HCI_IBS_RX_AWA=
KE
                                       send_hci_ibs_cmd(HCI_IBS_WAKE_ACK, h=
u)
                                       hci_uart_tx_wakeup(hu)
                                         <-- TX queued after flush

Similarly, an incoming HCI_IBS_WAKE_ACK between
timer_delete_sync(&qca->tx_idle_timer) and resetting tx_ibs_state runs
device_woke_up(), which re-arms tx_idle_timer after timer_delete_sync() has
already returned.

[Severity: Medium]
Should qca_power_off() also cancel ws_tx_vote_off and ws_rx_vote_off and vo=
te
off the serial clocks?

If hci_ibs_tx_idle_timeout() fires just before
timer_delete_sync(&qca->tx_idle_timer), ws_tx_vote_off stays queued and runs
qca_wq_serial_tx_clock_vote_off() asynchronously during power-off or port
close, calling hci_uart_tx_wakeup() and serial_clock_vote().

Conversely, when TX or RX is awake during qca_power_off(), deleting
tx_idle_timer and forcing both IBS states to asleep skips the normal vote-o=
ff
path without voting clocks off (unlike qca_suspend()), leaving qca->tx_vote
and qca->rx_vote stuck true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/river-v2-10-wireles=
s-cover-20261228@163.com?part=3D3
