Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798864846;
	b=qfD5Ydar5549BW4CpzehEh3BvOvVrQPI6y26JRhhTMYPIkbDTMHl8RSERQOvONrLKxl/
	 YMXTh1kNRMUvUOi8EGR/BNn9LUtRzB0RpKAAIw0bKOkBfLouLbkBHCrxekKhFmOnqZlmU
	 Fr1g6IibanOqAhax7ydXJpah1hN6RvNP023rLF42PHQTrzo3FOJrBny0OeZTlVvIZK69N
	 3dZ6MoJUa5wHsQLaIb4QRLQxe2W6BJ2rMkutl17Q5XU6fVnpXBWxyDrmyb1nXA97T99Jm
	 3e6GloX4sXfDz3kDE/nm3sQfhn5r+x9CKxmCGJRDb/Z697bbGxhgldY4En1dd5oaLRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864846;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hVbrsBOE6NdtSPir46A5+yEw6nDUdULhRzTrpORDeu8=;
	b=gi8hfvWs6pbEiitAi7BdMQpbc76h66UknMhP72jQUghfJODl4bl6fKU5MrWQ1Rxwom/Q
	 yToMxeYk+UAbW0ic/WUzw8n1VBLffHLEXxr4YbYiwgwhdtQT2l7+AJ4zLOlO+5BEAojSw
	 yBYYnbtA/KvCjlM/5pANn/bwg4GrZ5Qzsuw0KjlfjQRpI/hZMfNqgMXxyCzTcFUGyz/83
	 9DrLbKzWMt1aG/56fcNfFyKfBpJmT07DhCf6rbhCgMICNMVnEmuPsayjM1CrJaFxpmWDf
	 GA+bbf+7ywQ9Smz9flv+PT7RcKGPOdQ+OAfj4e6wHYdkHaiYWNbSETg+jyiL5cWCCGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0hGU3ye;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BA4606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 04:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0hGU3ye
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E64491F000C4;
	Sat,  2 Jan 2027 04:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864846;
	bh=hVbrsBOE6NdtSPir46A5+yEw6nDUdULhRzTrpORDeu8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T0hGU3yeJjm/X6j4qtlZ3umBXJZowam9C6OFAyKRN/5I4hrwxMDNc1nwjt0CwNhBL
	 nofr2VbEUCOshg0NQ8J/nFOZ5oZPRDY+1e8h3Jpyp3LRKLekvHLwwLZSrtrHZ/hNmL
	 KKDovJE2Ru1CnlalJE4GFCfehM+ONRiV65Eyo3sctbGv8RtmeKagEY2Jf5axxQqnPL
	 7SU0Zwi1/zkBDuoFle6G/zysGaWSzF8SsI5VCa/xFtE67iN+Hueg5jxeFCB8HkvvkA
	 dm0v3bQ0CIzu9QtYXxwgeF/rF2V/LnUZEPEyqUh3U4A9Ej5m7h/jGvnJzDRQhHR4Y/
	 GQNtN0j2NFhfg==
Message-ID: <sashiko-outbox-295169@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] media: venus: keep registeredbufs and re-init
 encoder session on STREAMON
Reply-To: sashiko-reviews@lists.linux.dev
To: "Edward Jessen" <edwardjessen@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20270101-venus-hfi3xx-v3-3-723af9df0770@gmail.com>
References: <20270101-venus-hfi3xx-v3-0-723af9df0770@gmail.com>
 <20270101-venus-hfi3xx-v3-3-723af9df0770@gmail.com>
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
Date: Sat, 02 Jan 2027 04:40:45 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] media: venus: venc_init_session() called after
  venus_pm_acquire_core()
- [Medium] media: venus: venc_start_streaming() leaks acquired core on
  error path
- [Low] media: venus: missing Fixes trailer for commit bbd770aee018
--

commit 03baed892aa1a4b3f15d964c137f99d0c6f32744
Author: Edward Jessen <edwardjessen@gmail.com>

> media: venus: keep registeredbufs and re-init encoder session on STREAMON
>
> venus_helper_vb2_buf_init() adds capture buffers to inst->registeredbufs
> only once when vb2 allocates them. Because venus_helper_unregister_bufs()
> detaches each entry with list_del_init() and
> venus_helper_vb2_stop_streaming() resets inst->registeredbufs, a
> VIDIOC_STREAMON retry after hfi_session_load_res() failure or a
> STREAMOFF/STREAMON restart without re-running REQBUFS registers zero
> capture buffers in static buffer mode and submits unregistered buffers
> to firmware.
>
> In addition, venus_helper_vb2_stop_streaming() calls
> hfi_session_deinit(), leaving inst->state in INST_UNINIT, while
> venc_start_streaming() relies on venc_queue_setup() having initialized
> the session. A subsequent STREAMON without REQBUFS fails in
> venc_set_properties() with -EINVAL.
>
> Leave entries on inst->registeredbufs in venus_helper_unregister_bufs(),
> remove the list reset in venus_helper_vb2_stop_streaming(), and call
> venc_init_session() in venc_start_streaming() while runtime PM and
> inst->lock are held (a no-op via -EALREADY when already initialized).
>
> Fixes: af2c3834c8ca ("[media] media: venus: adding core part and helper f=
unctions")
> Fixes: 5f2ca73dcca9 ("media: venus: venc: Init the session only once in q=
ueue_setup")
> Signed-off-by: Edward Jessen <edwardjessen@gmail.com>

[Severity: Low]
The removal of INIT_LIST_HEAD(&inst->registeredbufs) in
venus_helper_vb2_stop_streaming() fixes a bug introduced by commit
bbd770aee018 ("media: venus: init registered list on streamoff").
Should this also include:

  Fixes: bbd770aee018 ("media: venus: init registered list on streamoff")

[ ... ]

> diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/pla=
tform/qcom/venus/venc.c
> index 01e3e5ecee9d0..a80a89c86ba8e 100644
> --- a/drivers/media/platform/qcom/venus/venc.c
> +++ b/drivers/media/platform/qcom/venus/venc.c
> @@ -1275,6 +1275,10 @@ static int venc_start_streaming(struct vb2_queue *=
q, unsigned int count)
>  	if (ret)
>  		goto put_power;
> =20
> +	ret =3D venc_init_session(inst);
> +	if (ret)
> +		goto put_power;
> +
>  	ret =3D venc_pm_put(inst, true);
>  	if (ret)
>  		goto error;

[Severity: High]
Does calling venc_init_session() after venus_pm_acquire_core() still fail
with -EINVAL on a STREAMOFF/STREAMON restart without REQBUFS on V4/V6?

On STREAMOFF, venus_helper_vb2_stop_streaming() leaves inst->state at
INST_UNINIT and resets inst->clk_data.core_id to VIDC_CORE_ID_DEFAULT.
On the next STREAMON, venus_pm_acquire_core() -> decide_core() updates
inst->clk_data.core_id and calls hfi_session_set_property().

Because inst->state is still INST_UNINIT, hfi_session_set_property()
rejects HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE with -EINVAL before
venc_init_session() runs.  Since core_id is already modified, a retry
skips decide_core() and never configures firmware core usage.

Calling venc_init_session() before venus_pm_acquire_core() would ensure
the session is initialized before decide_core() runs.

[Severity: Medium]
If venc_init_session() fails here, can goto put_power leak the core
acquired by venus_pm_acquire_core()?

put_power calls venc_pm_put(inst, false) and falls through to error
without calling venus_pm_release_core(inst).  Because vb2 does not call
stop_streaming on a failed start_streaming, the core usage count, vcodec
clocks, and genpd PM references stay held while dev_enc suspends.

Moving venc_init_session() before venus_pm_acquire_core() avoids this
path, and calling venus_pm_release_core(inst) on the error unwind would
also cover failures in the subsequent setup steps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-venus-hfi3=
xx-v3-0-723af9df0770@gmail.com?part=3D3
