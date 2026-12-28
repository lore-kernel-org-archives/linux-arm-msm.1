Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438180;
	b=WKwnV2AUDvFOGqBe+nNXujcftJcH0utDs26ciMfJNnR5IyK3Q2klW/PhA4ofE557u8nr
	 EN1qMMxdzyF6GSemFw1cOjXJCMo1EtibYMNWNq3WsBadM1KjLGwXXQuexH1slBSWzmhM/
	 1Mn1k76uHgsiHtxvx+qjLhmh8w9jZXvhfdrcZ5z6HnLDxQmTpaPy4bdwy2JYLY+kt9sS7
	 xHYnskIl4CridYQs3MUsUd7XQSozAlci6okpUoDGDZdPUgblHawncpG57UzSECYVfxk9W
	 5YDJDfgPJe8dfqiXPFdPfngxv7ZRaDOvvf1Eztk5iHlYV6Cjja9675vZsKvmu+fd/MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438180;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TG/ziukSRmoWoI2JK4oCOr60PuQQ7kmuyB9pLelNJrE=;
	b=jXXPKFuW1pXS5mWhZfEosGGjZEwMjsTZpNnhofaEta8OFo5GQqL8Z5ntW2+7kSVXsv0+
	 5c/3Vsga1NEex6QNjwUEQwLm7raNO9fPZwrOjcRPrfVB/8rxuXh7WqNKFqfQz3RIOb4r9
	 j/phyBiUaQVRndgmR+YxCfLjAkNJvzsEIGeb2+rjo7V15IK03HJjV2WJk+LPNjTsRSKh0
	 A4qWXOmvg/qRDZaX8eU14rtNsx80C4dSKw3zITzDq7bd2t6N6hXHlJjBV/9XEeDw04VCr
	 jTyLdGefxGT6QKRuKNi4+df8p3bNmr1G/sJf4tAGFPYZgtb/KpddnMcQ5gJ0v8R6cTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nW7Wz0fc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79394606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nW7Wz0fc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB6CC1F000D9;
	Mon, 28 Dec 2026 06:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798438180;
	bh=TG/ziukSRmoWoI2JK4oCOr60PuQQ7kmuyB9pLelNJrE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nW7Wz0fcZL7K/umGjO8mFaNdUhUEL7ObNxKrw+UNehy+3eMj2Ic1KeJOTRH4sbQtx
	 xySiwzpulCsyeSU6kguGKG2s+I5CweYwSAmtBaF3BZZXMpmReJGZVlH44sR+YxSLHU
	 drOyspPhaigUeR554yXaiY2cDGuBSxvkcCPU7bBRndJ1gKfhV+e1WX0WF2Seljnggh
	 +Ao7JteaOjSjYEZhwsJXcQKYIUdK4xRuWBfzFH0X4dlvw+r0LuVVsBggKjlVwHpT55
	 sLwwzmv4G0ZSf9u9WU+ijuApoDo69DXGEE1yIVOfpVU5MyTkmx/jME+d97F930vTe7
	 KMInGuOhok8Ag==
Message-ID: <sashiko-outbox-290046@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 26/26] accel/qda: Let the ADSP share a context bank
 between sessions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ekansh Gupta" <ekansh.gupta@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261228-qda-v2-v5-26-dedb074068b7@oss.qualcomm.com>
References: <20261228-qda-v2-v5-0-dedb074068b7@oss.qualcomm.com>
 <20261228-qda-v2-v5-26-dedb074068b7@oss.qualcomm.com>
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
Date: Mon, 28 Dec 2026 06:09:39 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/qda: exclusive bank exhaustion forces CAP_SYS_ADMIN
  onto shared bank
- [Medium] accel/qda: shared bank bypasses lingering-buffer guard while
  session_count > 0
--

commit 427ad661582b88f64c1f8490b5390dad1ff3a99c
Author: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

accel/qda: Let the ADSP share a context bank between sessions

This commit replaces exclusive single-session tracking on QDA context
banks with a session count and allows the last ADSP context bank to be
shared by up to five sessions once all exclusive banks are in use.

> diff --git a/drivers/accel/qda/qda_memory_manager.c b/drivers/accel/qda/q=
da_memory_manager.c
> index c9314bba65079..efacb56308f66 100644
> --- a/drivers/accel/qda/qda_memory_manager.c
> +++ b/drivers/accel/qda/qda_memory_manager.c

[ ... ]

> @@ -53,34 +54,63 @@ void qda_iommu_device_put_buffer(struct qda_iommu_dev=
ice *iommu_dev)
>  	kref_put(&iommu_dev->ref, iommu_device_free);
>  }
>
> -static struct qda_iommu_device *assign_available_device(struct qda_memor=
y_manager *mem_mgr,
> -							struct qda_session *session)
> +/*
> + * A bank that no session holds but whose buffers have not gone is not
> + * reusable: its address space still describes those buffers, so handing=
 it to
> + * another session would place them in that session's address space. A b=
ank
> + * that may serve several sessions is handed out again while it is alrea=
dy
> + * held, which is the whole point of the extra sessions, but it too is o=
nly
> + * taken from scratch once it is empty.
> + */
> +static bool iommu_device_take(struct qda_iommu_device *iommu_dev)
> +{
> +	guard(spinlock_irqsave)(&iommu_dev->lock);
> +
> +	if (iommu_dev->session_count >=3D iommu_dev->max_sessions)
> +		return false;
> +
> +	if (!iommu_dev->session_count && iommu_dev->buffer_count)
> +		return false;
> +
> +	iommu_dev->session_count++;
> +
> +	return true;
> +}

[Severity: Medium]
Can a newly opened session on the shared ADSP bank still see buffers that
outlived an already-exited session?

Because buffer_count is only checked when session_count is zero, if
session A and session B share the bank and session A exits leaving a
lingering buffer (such as an exported DMA-BUF), session_count remains 1.
A later, non-overlapping session C then passes this check and is admitted
to the bank while session A's buffer is still mapped in the SMMU address
space.

If a long-lived daemon or client holds a single fd open on the shared
bank, session_count never drops to zero and the lingering-buffer drain
guard is permanently bypassed, which also contradicts the commit
message's claim that outlived buffers cannot land in the next session's
address space.

[ ... ]

> +static struct qda_iommu_device *assign_available_device(struct qda_memor=
y_manager *mem_mgr)
> +{
> +	struct qda_iommu_device *selected_dev;
> +
> +	/*
> +	 * Exclusive banks first: a bank that may be shared is only handed out
> +	 * once every other one is held, so sessions are kept apart for as long
> +	 * as there is a bank to keep them apart in.
> +	 */
> +	selected_dev =3D take_device(mem_mgr, false);
> +	if (selected_dev)
> +		return selected_dev;
> +
> +	return take_device(mem_mgr, true);
>  }

[Severity: Medium]
Can an unprivileged client exhaust the exclusive context banks and force
a CAP_SYS_ADMIN session onto the shared ADSP bank?

On the same ADSP device node, qda_session_attach() and
qda_fastrpc_prepare_args_init_create() enforce a CAP_SYS_ADMIN boundary,
while qda_ioctl_gem_create() triggers qda_memory_manager_assign_device()
without any privilege check.  A non-CAP_SYS_ADMIN user with open access
to the node can open a file descriptor per exclusive bank, allocate one
GEM buffer on each, and claim a slot on the shared bank.

Any subsequent CAP_SYS_ADMIN daemon or signed-process session then falls
back to the shared bank under the same SMMU address space and stream ID,
letting a co-resident DSP workload DMA-read or corrupt the privileged
session's GEM buffers, process image, or kernel RPC buffers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-qda-v2-v5-=
0-dedb074068b7@oss.qualcomm.com?part=3D26
