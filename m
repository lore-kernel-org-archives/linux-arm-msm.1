Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285854;
	b=gRpoA7DxykyXe1SJlJVVaQGJEuO5qsokv2LC/BCZCLY7jpi9fhp0dFxpp4pDuAgV2qNo
	 7qdVEtEA8IsRsFwjyE2iOD6BrRpeoVrnQrpyXT44eq/T+Tsc7Nu5ElcBRA50sOjKVhuVO
	 m+0ByKBv21BfbHagVljy16w1Tkh5SuZr5Bg+I19qWS3HpmZflabCbDR2WelSYtce4zpvL
	 +H5BTX6unDDp0NGrTs9dm7qfDy7p+vNuQfS+sv8g1m5wSJCuLHHxYAvupq+7O3pjt+FhR
	 YzJ1ZJHp7iR6WtNVssn0i73QLr4vZi5MivlGurywqMW0gOc/2fiPLK9Y0RD79/6cewQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285854;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BmbPyN0Ocu/TutesAALWqZQiT5x6ASe6+a/U0ER/um0=;
	b=HrYq1RLe5It2Yb8TmpRV8jMEvgx20//FWoWrejc4J1Kh1Gj4zUYgWcthzpG3/FT3VJYL
	 fQnxA/1FWVQQOBVjy0D2u0HMubVxULAAYq1m7CvcmdhYR+I9Im6fB6EjVcArX88th57Kh
	 URP5MG00GDHdTgsGXInK6DmwMNJL8i9Bmch1FoqkoKaEaAwWVr2Rh0HMbY9vlucSThwpk
	 jS+M6JQk5zv/qY4Gg6nar8RuSvZxx2iLwdWhnxKT7dG3PR+iy8yw8yYBz0nrP8K7KJxgy
	 CrEd2tLN6FhMdNBZ9P47+4sjWY/z1O+2pMDeLA3DWtYx9EE93FEMb8fTyj2kiMT9z3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEChYdR+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7FB606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 11:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fEChYdR+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 430391F000DA;
	Sat, 26 Dec 2026 11:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285854;
	bh=BmbPyN0Ocu/TutesAALWqZQiT5x6ASe6+a/U0ER/um0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fEChYdR+BStK5ZCcKqfBpBCT2bO8i8l90buGULBuSCt6YnL5YGla1QGfxF8Z1Ykwq
	 6M7FqgzSE24rPT/rMGOu7G+4Gw7Gda9utz5hL9uTeL7Dl82e0aCjkRDTshhd3pFdQo
	 nXDwTk7/9Nk92rVYgXSfWsw6ljOErPljCsmMJjHWTmtE/O10dbXwya4K7QVdAGG16i
	 +idWWkI3XySj4f8SGKDY3kCUpLpsEAvPIlmE3PU6qdNlDbL7oFyv8hxgYsTwBMwDuc
	 5bzpA/AO75i9qFk54qY11uMssG2dvaCo+0uJTBBTmxAxWixMNoqu/36uAv0fan0DTl
	 wjnEQmPVtrE8w==
Message-ID: <sashiko-outbox-288864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y v2 3/3] Bluetooth: hci_serdev: Unregister HCI
 before freeing the TX buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yun Wang" <arsenova@a7snv.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261226113552.1325999-4-arsenova@a7snv.com>
References: <20261224174346.3616894-1-arsenova@a7snv.com>
 <2026-12-25-1-daily-reply-r2-0001@kernel.org>
 <20261226113552.1325999-1-arsenova@a7snv.com>
 <20261226113552.1325999-4-arsenova@a7snv.com>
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
Date: Sat, 26 Dec 2026 11:50:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] Bluetooth: hci_serdev: TOCTOU on HCI_UNREGISTER skips serdev
  TX flush on close
--

commit 16e4f6cb38257a5529803b6ad574a63622827417
Author: Michael McAllister <me@michaelmcallister.org>

Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

This backport moves hci_unregister_dev() before clearing
HCI_UART_PROTO_READY and freeing hu->tx_skb in
hci_uart_unregister_device(), and adds HCI_UNREGISTER checks to
hci_uart_flush() and hci_uart_close().

> diff --git a/drivers/bluetooth/hci_serdev.c b/drivers/bluetooth/hci_serde=
v.c
> index 57836a3e4ad16..8a2656409ddbf 100644
> --- a/drivers/bluetooth/hci_serdev.c
> +++ b/drivers/bluetooth/hci_serdev.c
> @@ -97,6 +97,9 @@ static int hci_uart_flush(struct hci_dev *hdev)
> =20
>  	BT_DBG("hdev %p serdev %p", hdev, hu->serdev);
> =20
> +	if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
> +		return 0;
> +
>  	if (hu->tx_skb) {
>  		kfree_skb(hu->tx_skb); hu->tx_skb =3D NULL;
>  	}
> @@ -144,6 +147,9 @@ static int hci_uart_close(struct hci_dev *hdev)
> =20
>  	BT_DBG("hdev %p", hdev);
> =20
> +	if (hci_dev_test_flag(hdev, HCI_UNREGISTER))
> +		return 0;
> +
>  	if (!test_bit(HCI_UART_PROTO_READY, &hu->flags))
>  		return 0;
> =20

[Severity: Medium]
Can this double check of HCI_UNREGISTER skip serdev_device_write_flush()
during close?

Because hci_uart_close() calls hci_uart_flush() directly, HCI_UNREGISTER
can be set between the check at entry to hci_uart_close() and the second
check inside hci_uart_flush().  On a controller with
HCI_QUIRK_NON_PERSISTENT_SETUP, hci_uart_close() still clears
HCI_UART_PROTO_READY and calls serdev_device_close():

CPU0                              CPU1
hci_dev_close_sync()
  hci_uart_close()
    HCI_UNREGISTER is clear
                                  hci_uart_unregister_device()
                                    hci_unregister_dev()
                                      set HCI_UNREGISTER
                                      hci_dev_do_close() (waits)
    hci_uart_flush()
      sees HCI_UNREGISTER         <-- skips serdev_device_write_flush()
    clear HCI_UART_PROTO_READY
    serdev_device_close()         <-- drains unflushed TX bytes
                                  proto_ready is false (skips flush)

serdev_device_close() then drains buffered TX bytes instead of discarding
them, which can stall close or unbind if the controller cannot accept
bytes, and hci_uart_unregister_device() also skips the flush because
proto_ready is now false.

Extracting an internal __hci_uart_flush() helper without the
HCI_UNREGISTER check and calling it from both hci_uart_flush() and
hci_uart_close() after their entry checks avoids this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226113552.1325=
999-1-arsenova@a7snv.com?part=3D3
