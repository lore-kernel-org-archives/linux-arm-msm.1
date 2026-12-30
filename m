Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601302;
	b=TjbFFXH+epzpu0z4aztr3FyLZOJWjK+0ZsnSsKlRpHwdrjTiUt1mYJnS1ZSNFwZnb/Vv
	 weauS68w38MOwIOvGYNgYt9huQtT1M2R33RL8lb5P9Sv/MT9g+msg9+gP3BQ505FKzLQm
	 LQUCidjdqDLsH7mmait8IWCIYieeZjWUZUZH/LN8KHy9yjifQ5mr+1F7TMZr3F7TUl7jp
	 HcjCfNVFQZnJIQSTCnwff9BdCHAyOGbjHAUBk27/ztfEXyvUmyI44pPmwD822Mewb9EtP
	 pOdrxrL6Qt5BKsnKj06uLM3+VJatARW4zonuQeYIOCjjJKJJ97A3IeoOlXQT8DW/aFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601302;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BOgyTUlYN4WaQQsKRElRXyVumxCYDRQ9TLEVeM1lOoQ=;
	b=fE2+DJu1Z2LPKK0mRGbi6lwK1b/cZMj3MS3YEpmsE5004VQciWC18Ij0XvTKI99eYgTe
	 JqP2Rro+ZBE/P56zVpyFLeSj+6Q8pkIs7Du32PSLYeCgzdsfro9Tj/AOaMBatxWVWGkKF
	 EWwdZ9nIxBXl6clzWV3ZgZlu0W6Fwqe2gCAqcMSws3ccqjYXnAnQ3N89sYd6lkFeXJLVs
	 Ba0C2r6RRO95Ss1VqBsqngWxtRCEIxD8OvzSde9l4t9ET12+M2hqk2oXG9+A0y21VIrB3
	 C7WUCJQVqbkqqfLiVHexdFStcwVHj89iuoUA9KiAWyVMR6ZSVpAvD+T91P/osME2B4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loa+JS31;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B7C7606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 03:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=loa+JS31
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29AF1F000D9;
	Wed, 30 Dec 2026 03:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798601302;
	bh=BOgyTUlYN4WaQQsKRElRXyVumxCYDRQ9TLEVeM1lOoQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=loa+JS31J0Q3lA6k8eSU/jluC6FAzfxyZdy9Zh4mG48iotJ9bvxo5nSaWSbVntWXW
	 D1WbmrZWnA57N4pkWpsS6WT09FTlWKZRnB+aQg6/Q7l3/JZ7BRAENI/pnrzczyTEYv
	 Nu+9ZEf2fjwhX8TeG8aH9xdjy7Xzj8PtNSiC+vkqkvKdPqRG/kYYlb7MFLsEP04LZQ
	 Wn5ZY+BJFpg2SYtEa6NCXHckUDFM6GScZN4fei4mw4PrtFXamEmkOns49THHvLEk+L
	 4cCNMYm1TUmiiEo9i45Gg8eiE/aLU74ClYfR0geeadxiSZ1mY+mFe4NY+JinLzamel
	 QBaTFNM9vBo0A==
Message-ID: <sashiko-outbox-292276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] soc: qcom: qmi: Stop the receive work before using the
 socket
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ginger Li" <ginger.jzllee@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261230032025.357762-1-ginger.jzllee@gmail.com>
References: <20261230032025.357762-1-ginger.jzllee@gmail.com>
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
Date: Wed, 30 Dec 2026 03:28:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] soc: qcom: qmi: cancel_work_sync() before sk_user_data clear
  allows re-queue
--

commit 7dd88c8e9442b0f0c5546dbe98b5a984078e1a64
Author: Ginger Li <ginger.jzllee@gmail.com>

soc: qcom: qmi: Stop the receive work before using the socket

This commit moves cancel_work_sync(&qmi->work) ahead of reading qmi->sock
and clearing sock->sk->sk_user_data in qmi_handle_release().

> diff --git a/drivers/soc/qcom/qmi_interface.c b/drivers/soc/qcom/qmi_inte=
rface.c
> index 16e2e24b60968..ad25642e05860 100644
> --- a/drivers/soc/qcom/qmi_interface.c
> +++ b/drivers/soc/qcom/qmi_interface.c
> @@ -686,11 +686,13 @@ EXPORT_SYMBOL_GPL(qmi_handle_init);
>   */
>  void qmi_handle_release(struct qmi_handle *qmi)
>  {
> -	struct socket *sock =3D qmi->sock;
>  	struct qmi_service *svc, *tmp;
> +	struct socket *sock;
> =20
> -	sock->sk->sk_user_data =3D NULL;
> +	/* Cancel the data ready work first before accessing qmi->sock */
>  	cancel_work_sync(&qmi->work);
> +	sock =3D qmi->sock;
> +	sock->sk->sk_user_data =3D NULL;
> =20
>  	qmi_recv_del_server(qmi, -1, -1);

[Severity: High]
Can qmi_data_ready() re-queue qmi->work right after cancel_work_sync()
returns, before sk_user_data is cleared?

Unlike disable_work_sync(), cancel_work_sync() re-enables the work item
before returning.  Because sock->sk->sk_user_data still points to qmi at
that point, an incoming QRTR packet (for example from a local AF_QIPCRTR
socket) invokes qmi_data_ready() and queues qmi->work again:

CPU0                               CPU1
qmi_handle_release()
  cancel_work_sync(&qmi->work)
                                   qmi_data_ready()
                                     queue_work(qmi->wq, &qmi->work)
                                   qmi_data_ready_work()
                                     qmi_handle_net_reset()
                                       sock_release(qmi->sock)
                                       qmi->sock =3D NULL
  sock =3D qmi->sock
  sock->sk->sk_user_data =3D NULL    <-- NULL pointer dereference

Depending on timing, the same ENETRESET race still allows the
use-after-free and double sock_release() this patch aims to fix, or a
leaked replacement socket whose sk_user_data still points to the freed
qmi_handle.

Even without a net reset, the re-queued work runs concurrently with
qmi_recv_del_server(qmi, -1, -1) on the unlocked qmi->lookup_results
list, which can corrupt the list, double free struct qmi_service entries,
or leak a newly added service.

Using disable_work_sync(&qmi->work) instead prevents re-queuing before
qmi->sock is read and released under qmi->sock_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230032025.3577=
62-1-ginger.jzllee@gmail.com?part=3D1
