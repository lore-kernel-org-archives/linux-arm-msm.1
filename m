Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722457;
	b=LLlpikkSsDWr/hzLLm6ZBdU/EfTpEXpwzI46AVvpM/sHRQdHq9pxhaHLRQIaPAzcVh/D
	 Za4vZbv1Fwt1EBhSgEejz1Xh6Q8csmYaarU1SxkGuDqizCnt8qjBaxDozQuDMCJjQHlYB
	 PYx1UxkBIwpmLcxpAh0zrW3Otmv7ktIG9kLeAkBcomFkhgZEPPTzd/3Gl9VeqiUyJF8T/
	 pDI+FTrihSjO5OGHUIS3vu+iR6xkZ30smtDPLsof2JEyCugP+U/8dPdcLv+H4BTEeplm8
	 q7Ri73q9jVFNw0J4pxNjVMVwYey1krS3F3Oa5DUeRWcamse9/4qGOmyQMdJbx7wb5jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722457;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RcEsiBPcmGFNwpNZMq6xwHInmhMbcFMYj7WJzT8JNQw=;
	b=H7acd16OL2NE2UmbE64waWft2hdglp2xIVkSoJb1jSKqKc/xa2p+W7YgzXg60fTYfDCQ
	 t4/4vXsdiKuRdh6JhTiPb7lZ1Wjj20ny6FaUnKob5LbdrX1pUP1b3prKsEWIrpqkKMYP1
	 yCofcPvmb7E6MnIpYIZruU9NidhEae7LLdCi9iEp3xNsBqOU4jEB/zUnXBJ4QZZNKaATv
	 ecpgKxDcizeIWAC9wCjccXXFXkGXiCW0bV1CICa21GF/Q5E5XndzkxyGfVI7Sw8YXzG26
	 xHvlFMYtUTe8PqT5Qn/GTO+9VIDyXlz6k7LgEiQ5ILk8332o89jw6gmzAT/e3F58XqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2l+TDMi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFEA9606A69F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 13:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2l+TDMi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12E6C1F008B3;
	Thu, 31 Dec 2026 13:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798722456;
	bh=RcEsiBPcmGFNwpNZMq6xwHInmhMbcFMYj7WJzT8JNQw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I2l+TDMidFqD5yXqQFlLqchqIFZXh+yCDxUHOA8rYCc5Fq0ppPB/uA6zMAE/PBfGO
	 Q6kGtsVRv3CFacAb0PwDtgzv3Sa10UrXxbf10nqEGqqzo7mzqpWVIBEWLA7OBxa26X
	 q/Lk6aKCbuX6U5J0j71WH9t5BuVZZm8/F+5kLUL/mWXAwldy0LJamnrieHIWy4OCz0
	 hNG9LaLWh6WzXomSGLKdbS73UN1nhGP0lKvfH7aki5frDzJOak0YYA4YvKt9NM6NKJ
	 KLdNGOBQ6BnGWHsgAZKG668GpbzXPdnt5n3oMOJ2m/FMNTLOpAWzwRaLjFpGnVpPN0
	 3i8xbW5tU65pQ==
Date: Thu, 31 Dec 2026 07:07:31 -0600
From: Rob Herring <robh@kernel.org>
To: Hao Liu <15515732093@163.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
	dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH 2/2] accel/ethosu: cap the number of jobs in a submit
 ioctl
Message-ID: <20261231130731.GA134969-robh@kernel.org>
References: <6d55d8bf-d528-49c1-b357-2be9b204b528@163.com>
 <419db16a-a0ab-40b0-a482-8ae0a850b2b6@163.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <419db16a-a0ab-40b0-a482-8ae0a850b2b6@163.com>

On Thu, Dec 31, 2026 at 03:15:00AM +0000, Hao Liu wrote:
> ethosu_ioctl_submit() takes a user-controlled job_count and uses it,
> unbounded, to size a kvmalloc_objs() allocation, a copy_from_user()
> of job_count * sizeof(*jobs), and the loop that creates and submits
> one job per entry. kvmalloc() requests above INT_MAX bytes trigger
> the allocator's WARN, so a local user with access to the accel
> device can splat the kernel log at will (e.g. job_count =3D
> 0xffffffff); below that, a merely huge count still forces a
> multi-hundred-MB allocation and copy before any job is validated.
> 
> Cap job_count at 1M, the same bound drm/syncobj applies to its user
> handle arrays. That keeps the copied array at 40 MB worst case and
> far above any real submission batch -- jobs run sequentially on one
> NPU, so batches anywhere near the cap are not useful. Counts above
> the cap are rejected with -EINVAL before any allocation.
> 
> Signed-off-by: Hao Liu <15515732093@163.com>
> 
> ---
>  drivers/accel/ethosu/ethosu_job.c | 11 +++++++++++
>  1 file changed, 11 insertions(+), 0 deletions(-)
> 
> diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_=
> job.c
> index d656b3e..d46ab6b 100644
> --- a/drivers/accel/ethosu/ethosu_job.c
> +++ b/drivers/accel/ethosu/ethosu_job.c
> @@ -8,6 +8,7 @@
>  #include <linux/iopoll.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
> +#include <linux/sizes.h>
> =20

Your patch looks corrupted and doesn't apply.

Also, this doesn't need to be a series as the 2 patches aren't really 
related.

Rob
