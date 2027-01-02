Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798860973;
	b=phzbX7iMHUMFvybc0v8FjzHGViZWBYBeEzj6ru/1pbw0BUVju8bo8+AsDAUWNnrPXV4a
	 Bo6KiyrH0zC3UKqPz1/gFZC7OnbQ1AfHzC5YbR7bVa3zbxbHeBtEoVYD/iayvQE//cgkO
	 B2CgcWcQ5L4F8R18Aa0IYMmDzw6wVjctDLo7NIe6Jvd1OvLXwxRXb/Qq7SRmBnRRPuSdQ
	 RfNuPUp/dVYC0HJcWtXsXXrWZi4XXqeTUSGfws3Kk1hNF6tVYsLvuq/8lClf4kN+ICG9p
	 fk+3kXDffQ8PRHvBy6qNv+s+R/fst4Un8TMhe3dy7SksYkm9VgwII5Md7rbhVJurSmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798860973;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PjXGCkzCDTIbgTxLcP2Sq2d97Au0s+l/Iwg8ahB/664=;
	b=CBxKMgD5XTjOF8uZzG3ozPC2gILqQvN5d+7LLxcFNQgPpZbFyS3rQnyH6gWAqQZKHXqg
	 uX2Ha/nyk2AwEiOTQPBkjVyVVTY3OpAFiPAmjH4Stqi9Aztk/EdIqgXoFbnfG4mtHFvnr
	 QNvY+bYH3myzZDaBYoM8lyNPAxvfAf2aPXY3padK1rv9l0/5G7OpRUYLHliJxlpZLufJH
	 6DyThvkIGkdEsJohGu8VtOOJjTNIgSBejhPiAkNcI7V0njxuB5bv1JqgSFPiCCiz0c2za
	 jqTvG4QFTmucwyYAnOfwkkvXYPaDRZm4KmciFlBudMhYUcpOKBfGQtLauI/IqkpjQOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcIltoRR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1671606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 03:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dcIltoRR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF2BD1F000CA;
	Sat,  2 Jan 2027 03:36:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798860973;
	bh=PjXGCkzCDTIbgTxLcP2Sq2d97Au0s+l/Iwg8ahB/664=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dcIltoRRp4SjKHCjkhQ3E/9WZLTSQL6hMBG5VNlEzllqBFUDRnNgU4B37SG72Wgw2
	 Ft005R20b9wgtYkTLQysWEyeHXwHmgPKHiPTcmlKV0LdqEwOUupTP8187LSxrtr6fF
	 Zfn8ewJQZrWRe3Fd2kt/8zSwLYnVR3qGDTb88lVR+NWnUhloHBqOBxDtGgXtyKBBM5
	 lRkeD2ZNdb/zNeW7WoGAw0ZRY1dHC67bQ9YZB7z9dQTJdlCAAgJihR0iEPm375DRV2
	 aab6J+W6JU7b9/htIHEYYy981uEjke34jvGiVW/bVWX8tI621vQphLjEyxdkjLIepl
	 Em+Nhx1gTAL5Q==
Message-ID: <sashiko-outbox-295158@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] media: venus: venc: use static capture buffer
 mode on HFI 1xx/3xx
Reply-To: sashiko-reviews@lists.linux.dev
To: "Edward Jessen" <edwardjessen@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20270101-venus-hfi3xx-v2-3-1e6b1c03d339@gmail.com>
References: <20270101-venus-hfi3xx-v2-0-1e6b1c03d339@gmail.com>
 <20270101-venus-hfi3xx-v2-3-1e6b1c03d339@gmail.com>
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
Date: Sat, 02 Jan 2027 03:36:12 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] media: venus: venc_queue_setup() calls venc_cap_num_buffers()
  after PM put
- [Medium] media: venus: venus_helper_unregister_bufs() breaks STREAMON
  buffer reuse
- [Medium] media: venus: venc_cap_num_buffers() ignores count_min in
  venc_verify_conf()
- [Medium] media: venus: venc_queue_setup() leaks HFI session on cap
  bufreq error
--

commit 80226f921f97945df11b374c78f3b522b9b54bdc
Author: Edward Jessen <edwardjessen@gmail.com>

media: venus: venc: use static capture buffer mode on HFI 1xx/3xx

This commit switches HFI 1xx/3xx encoder sessions to static capture buffer
mode by returning false from is_dynamic_bufmode(), restricting capture
buffers to VB2_MMAP, disabling VIDIOC_CREATE_BUFS, and querying output
buffer count requirements in venc_queue_setup().

> diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/=
platform/qcom/venus/helpers.c
> index 29eae5673d91f..aa064c072f1ab 100644
> --- a/drivers/media/platform/qcom/venus/helpers.c
> +++ b/drivers/media/platform/qcom/venus/helpers.c
> @@ -547,6 +547,15 @@ static bool is_dynamic_bufmode(struct venus_inst *in=
st)
>  	if (IS_V4(core) || IS_V6(core))
>  		return true;
> =20
> +	/*
> +	 * HFI 1xx/3xx encoder firmware does not implement
> +	 * HFI_PROPERTY_PARAM_BUFFER_ALLOC_MODE and operates in static output
> +	 * buffer mode even when SYS_INIT capabilities list dynamic mode.
> +	 */
> +	if (inst->session_type =3D=3D VIDC_SESSION_TYPE_ENC &&
> +	    (IS_V1(core) || IS_V3(core)))
> +		return false;

[Severity: Medium]
Does switching HFI 1xx/3xx encoders to static mode break capture buffer
reuse across VIDIOC_STREAMON?

Capture buffers are only added to inst->registeredbufs once in
venus_helper_vb2_buf_init(), while venus_helper_unregister_bufs()
unlinks them with list_del_init().  If hfi_session_load_res() fails in
venus_helper_vb2_start_streaming(), err_unreg_bufs empties the list.

Because the capture buffers stay allocated and inst->state stays
INST_INIT, a subsequent VIDIOC_STREAMON retry skips buf_init, registers
zero buffers in session_register_bufs(), and submits unregistered
buffers to static-mode firmware, causing session errors.

> diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/pla=
tform/qcom/venus/venc.c
> index 01e3e5ecee9d0..d901415ea515d 100644
> --- a/drivers/media/platform/qcom/venus/venc.c
> +++ b/drivers/media/platform/qcom/venus/venc.c
> @@ -1078,6 +1078,20 @@ static int venc_out_num_buffers(struct venus_inst =
*inst, unsigned int *num)
>  	return 0;
>  }
> =20
> +static int venc_cap_num_buffers(struct venus_inst *inst, unsigned int *n=
um)
> +{
> +	struct hfi_buffer_requirements bufreq;
> +	int ret;
> +
> +	ret =3D venus_helper_get_bufreq(inst, HFI_BUFFER_OUTPUT, &bufreq);
> +	if (ret)
> +		return ret;
> +
> +	*num =3D bufreq.count_actual;
> +
> +	return 0;
> +}

[Severity: Medium]
Should venc_cap_num_buffers() also account for
hfi_bufreq_get_count_min(&bufreq, ver)?

venc_verify_conf() fails VIDIOC_STREAMON with -EINVAL if
inst->num_output_bufs is less than either bufreq.count_actual or
hfi_bufreq_get_count_min(&bufreq, ver).  If firmware reports count_min
above max(4, count_actual), venc_queue_setup() allocates too few buffers.

[ ... ]

> @@ -1150,6 +1164,12 @@ static int venc_queue_setup(struct vb2_queue *q,
>  		inst->input_buf_size =3D sizes[0];
>  		break;
>  	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
> +		if (IS_V1(core) || IS_V3(core)) {
> +			ret =3D venc_cap_num_buffers(inst, &num);
> +			if (ret)
> +				break;
> +			min =3D max(min, num);
> +		}

[Severity: High]
Can venc_cap_num_buffers() issue an HFI command after the hardware has
runtime-suspended?

venc_queue_setup() releases runtime PM via venc_pm_put(inst, false)
before this switch block.  On HFI 1xx/3xx, venc_cap_num_buffers() falls
through to hfi_session_get_property() -> venus_soft_int(), which writes
CPU_IC_SOFTINT without checking hdev->suspended or hdev->power_enabled.

If dev_enc and core->dev suspend after venc_pm_put() (for instance with
autosuspend_delay_ms <=3D 0), venus_runtime_suspend() powers off the core,
so the MMIO write can cause a bus error or -ETIMEDOUT.  Querying before
venc_pm_put(inst, false), as vdec_queue_setup() does, would avoid this.

[Severity: Medium]
Does this error path leak the firmware HFI session if
venc_cap_num_buffers() fails?

venc_init_session() has already called hfi_session_init() earlier in
venc_queue_setup(), and venc_release_session() only runs when
inst->buf_count drops to zero in venc_buf_cleanup().

If capture VIDIOC_REQBUFS is called first and venc_cap_num_buffers()
fails, zero buffers are allocated, so venc_buf_cleanup() never runs and
venus_close_common() -> hfi_session_destroy() destroys the instance
without calling hfi_session_deinit(), leaking a firmware session slot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-venus-hfi3=
xx-v2-0-1e6b1c03d339@gmail.com?part=3D3
