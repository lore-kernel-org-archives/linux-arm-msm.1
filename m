Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307877;
	b=dsPDj7KX2hH9us1XbtvwmsXxhVeHIs1G+s5KuOB3PL7Plg4ow1RfIi7FznEXx9NvVX49
	 L3b2EYtCQcmopibbBcJZ//x2kAcqdyOlUV1fT2qNK+rJIxEYphqSIPvZ9RAAohXS/3a/X
	 qOPshRs/NcuhAP057ndd+UzcP3qrAXMjVzkW43tBxUgAnu47F0lNmrO43GinreLJmCMhw
	 241SlmYmuJTISdlcXmWteIQByDOhkqSw2zQ1nmI0ACegbYUAmdBLeGvF4Ri9QDG2rCz1U
	 VZREhwvolmpzFLZcK6UlujNYNL+IJT1Z1sASl0RvTdHy94Lbj1iu6o0uVTdu4zklPxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307877;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=jnEwyb/yIKQpXKW/VojZBQdmSRZ6NyQSa9Gic53pMm8=;
	b=mgviSwS0hF8ZBCzcRr619U1pUkoiAOSlLmaFNzdru6DtIk4baWlAOOi7Zc4xRk3EK6yx
	 LJCaordrxT/LiPgQYxya0FJwSlbzk1/PGBqBwgQgHemkPu0H2nUJ68j/ebOho0aSuNzem
	 MOO7hfsPWwiWgN5LlosUl6zpapYS9xaZSCymvR/iXTeR2a1p0FGzwCGhPsdw86BzjTxus
	 40owRztxodTzkJwPby9e3lpSQtScxzUAvfvfAaRzN3SvoR8VDrWv25uHxlhpH6IQ5Dwle
	 7HTuCKhsHyfiZBP4XWxWwp3NhXtQBXYM1qXcFcr/Q03SoEUQmZDSFVEHQVZzizlyPUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=iZGtxBbL;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9663606A33A
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9663606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=iZGtxBbL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=jnEwyb/yIKQpXKW/VojZBQdmSRZ6NyQSa9Gic53pMm8=; t=1796307876; x=2111667876; 
	b=iZGtxBbLvcSJzx5bkVaXwKKlaxIzH2CdL/uB+hII8phkBFRFEuu5qRZzb2VfOpYdxuXB12oum7m
	tgW6uXqGBdcd40ifeGeoKEBxsAi1s0Nd/mWvHQ8Ztak/OdyAN3MtAbuM/sYUzWqdAi28Q3TkNEHhc
	Wam+Yu56xPtBMKzUF1DbphrTP4V8BDPm+hnXCVstLpTwhsKlV5iHwo0xCOBN+BWwyU7Et9dAO6gON
	pbBIvM0QhxVs5OappZcsMbE+PUayzUJP0jM2QU455diWdkACCxFVaAhF5BU2PqcCDYmYwqHKEMp3m
	K8ouvaQims9Ybma5h3I0BtQ1/jA9MZUo5Wow==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xZ7jd-00000001g8T-1QpV;
	Thu, 03 Dec 2026 15:24:33 +0100
Message-ID: <64518510-8dc9-4ff3-b675-44e2cffee29b@igalia.com>
Date: Thu, 3 Dec 2026 14:24:33 +0000
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 04/10] drm/msm: Check drm_sched_entity_init() return
 value
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
 <20261203140128.6813-5-tvrtko.ursulin@igalia.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261203140128.6813-5-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 03/12/2026 14:01, Tvrtko Ursulin wrote:
> Start checking drm_sched_entity_init() return value in preparation of
> making that API a bit stricter.
> 
> No functional change intended as the failure path should never trigger in
> this driver given drm_sched_init() happens before and it's failure is
> always fatal.

Sashiko raised a good point, it can still fail on memory allocation 
failures. Need to rewrite the commit message and add the below tags

> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Cc: Rob Clark <robin.clark@oss.qualcomm.com>
> Cc: Dmitry Baryshkov <lumag@kernel.org>
> Cc: linux-arm-msm@vger.kernel.org
> Cc: freedreno@lists.freedesktop.org

Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
Cc: <stable@vger.kernel.org> # v7.2+

Regards,

Tvrtko

> ---
> Compile tested only.
> ---
>   drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
> index 8d550d281704..16852cf0c081 100644
> --- a/drivers/gpu/drm/msm/msm_submitqueue.c
> +++ b/drivers/gpu/drm/msm/msm_submitqueue.c
> @@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
>   
>   		queue->entity = &queue->_vm_bind_entity[0];
>   
> -		drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_KERNEL,
> -				      &sched, 1, NULL);
> +		ret = drm_sched_entity_init(queue->entity,
> +					    DRM_SCHED_PRIORITY_KERNEL,
> +					    &sched, 1, NULL);
> +		if (ret) {
> +			kfree(queue);
> +			return ret;
> +		}
>   	} else {
>   		queue->ring_nr = ring_nr;
>   

