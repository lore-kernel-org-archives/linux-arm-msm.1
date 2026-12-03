Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326170;
	b=Pp4OBMXJgorfc166md67azfRPkkYQjm31xmS2Krs9YQWx+5ciiftyBlVFz357++tl5XH
	 z/0sW+eUwstuMkTH2kAhwyuPTsSwz/uj/YrOkcjdXRYI8+EnVseL7cVg90aShzQhNfWk3
	 7cw9gd2WSVA4zY7RQ9pPzALZmM0Qa/OJRCPhANx0SIPjTJbvykaIhKAO3XpTk0shi5zCF
	 1yR37W+CcAzmB3RR5Tya3slkXlUrot7AY2DqZXqQVlTqeMCxqsPtwhid/cDI5bojQ7p+7
	 S5KYvAVLu3s54ZhXXOD7R2e9Tqpb/E0gjqa4D/zKnfnDxdtZaSLBkAT8majNGPVaZEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326170;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=nEsXnho0pS4ZwPYip2U45ZjNNv5HoatDk35Ke5LrIX0=;
	b=U3DGL2hK23qn8NfMFIYf86tbAjJGvzvluMeVaxay9f7w+BrMKwyXMoZP/NlLWro7U9k9
	 y3CdqWnudkLeXmtu4XRzeXQJnoAEi6GC/VXxpg3ZK3qPw7BsAZ5o22D4VPEIc5csbYxnD
	 LatLwqStLe+MMzntfCJvCD/z0hxxQLqiPmvieOOEim4dK7bMHSJ1sQ3w5jG5eRSndgg0U
	 qM6u3pJABGcT1pDBfo3KMyIde189hhqNatC1KrYlK8e/zqX2SKY7xRz7IcUBNX0AhDx83
	 SnWJFQBLZT6wabhtwsSJpvDYv6D3xLYIy9aKPXkmg00BCm+KQC7zyDuSkt7dWcy8dWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=YBSMlchi;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E164606A698
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 19:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E164606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=YBSMlchi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=nEsXnho0pS4ZwPYip2U45ZjNNv5HoatDk35Ke5LrIX0=; t=1796326165; x=2111686165; 
	b=YBSMlchijV3WG3GKCwn7aiPl+Lhz36N6AJLK55nn9PrB/C2+1ghuXiulzIUOiBJZcy30fLSXbPa
	9Au6UlKNvDubGv8GTZa1SufBv0AhvTYkgRK4PVT8gnRhVzn50yn49MUxwLDgpJgEwFawHQRRXWU1X
	zfpccKgkRb8v049gfh/Gxcx2e3RA/JkBTVYMmOXSmMYBMvsa0xgCqN4N0y06UpLHS9TamK89zGKJs
	EzKXyc5APQzc8NoDXxFcZrWsHhnTYpzxy/pyc/CrB9hUqABZ0N6tfUNjnwKJKxefZSUxGJImN5tsc
	TrsfHCoNvyRpMtaM6xeUO5lrykuvn9xgwq+A==;
Received: from [179.105.94.163] (helo=[192.168.0.6])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <mcanal@igalia.com>)
	id 1xZCUM-00000001mdd-3PyD;
	Thu, 03 Dec 2026 20:29:07 +0100
Message-ID: <a0744d15-47da-4db7-9fbf-fcc6c6d93a78@igalia.com>
Date: Thu, 3 Dec 2026 16:29:00 -0300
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
Subject: Re: [PATCH v2 00/10] drm/sched: Entity handling cleanups
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Philipp Stanner
 <phasta@kernel.org>, Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 freedreno@lists.freedesktop.org, etnaviv@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
From: =?UTF-8?Q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Content-Language: en-US
Autocrypt: addr=mcanal@igalia.com; keydata=
 xsBNBGcCwywBCADgTji02Sv9zjHo26LXKdCaumcSWglfnJ93rwOCNkHfPIBll85LL9G0J7H8
 /PmEL9y0LPo9/B3fhIpbD8VhSy9Sqz8qVl1oeqSe/rh3M+GceZbFUPpMSk5pNY9wr5raZ63d
 gJc1cs8XBhuj1EzeE8qbP6JAmsL+NMEmtkkNPfjhX14yqzHDVSqmAFEsh4Vmw6oaTMXvwQ40
 SkFjtl3sr20y07cJMDe++tFet2fsfKqQNxwiGBZJsjEMO2T+mW7DuV2pKHr9aifWjABY5EPw
 G7qbrh+hXgfT+njAVg5+BcLz7w9Ju/7iwDMiIY1hx64Ogrpwykj9bXav35GKobicCAwHABEB
 AAHNIE1hw61yYSBDYW5hbCA8bWNhbmFsQGlnYWxpYS5jb20+wsCRBBMBCAA7FiEE+ORdfQEW
 dwcppnfRP/MOinaI+qoFAmcCwywCGwMFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQ
 P/MOinaI+qoUBQgAqz2gzUP7K3EBI24+a5FwFlruQGtim85GAJZXToBtzsfGLLVUSCL3aF/5
 O335Bh6ViSBgxmowIwVJlS/e+L95CkTGzIIMHgyUZfNefR2L3aZA6cgc9z8cfow62Wu8eXnq
 GM/+WWvrFQb/dBKKuohfBlpThqDWXxhozazCcJYYHradIuOM8zyMtCLDYwPW7Vqmewa+w994
 7Lo4CgOhUXVI2jJSBq3sgHEPxiUBOGxvOt1YBg7H9C37BeZYZxFmU8vh7fbOsvhx7Aqu5xV7
 FG+1ZMfDkv+PixCuGtR5yPPaqU2XdjDC/9mlRWWQTPzg74RLEw5sz/tIHQPPm6ROCACFls7A
 TQRnAsMsAQgAxTU8dnqzK6vgODTCW2A6SAzcvKztxae4YjRwN1SuGhJR2isJgQHoOH6oCItW
 Xc1CGAWnci6doh1DJvbbB7uvkQlbeNxeIz0OzHSiB+pb1ssuT31Hz6QZFbX4q+crregPIhr+
 0xeDi6Mtu+paYprI7USGFFjDUvJUf36kK0yuF2XUOBlF0beCQ7Jhc+UoI9Akmvl4sHUrZJzX
 LMeajARnSBXTcig6h6/NFVkr1mi1uuZfIRNCkxCE8QRYebZLSWxBVr3h7dtOUkq2CzL2kRCK
 T2rKkmYrvBJTqSvfK3Ba7QrDg3szEe+fENpL3gHtH6h/XQF92EOulm5S5o0I+ceREwARAQAB
 wsB2BBgBCAAgFiEE+ORdfQEWdwcppnfRP/MOinaI+qoFAmcCwywCGwwACgkQP/MOinaI+qpI
 zQf+NAcNDBXWHGA3lgvYvOU31+ik9bb30xZ7IqK9MIi6TpZqL7cxNwZ+FAK2GbUWhy+/gPkX
 it2gCAJsjo/QEKJi7Zh8IgHN+jfim942QZOkU+p/YEcvqBvXa0zqW0sYfyAxkrf/OZfTnNNE
 Tr+uBKNaQGO2vkn5AX5l8zMl9LCH3/Ieaboni35qEhoD/aM0Kpf93PhCvJGbD4n1DnRhrxm1
 uEdQ6HUjWghEjC+Jh9xUvJco2tUTepw4OwuPxOvtuPTUa1kgixYyG1Jck/67reJzMigeuYFt
 raV3P8t/6cmtawVjurhnCDuURyhUrjpRhgFp+lW8OGr6pepHol/WFIOQEg==
In-Reply-To: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Tvrtko,

On 03/12/26 11:01, Tvrtko Ursulin wrote:
> Stricter rules around entity initialization, removing the single scheduler
> special case which fixes the priority override for amdgpu single IP instance
> entities and addressing of fence_seq FIXME by pulling the entity->lock up from
> drm_sched_entity_select_rq().
> 
> In the last round sashiko complained about the first patch breaking legacy v3d
> but Maíra has confirmed that is an unused path so no problem to make it
> stricter. Lets see what sashiko finds in this round.

Just to let you know, I already submitted a series to remove V3D < 4.2
[1]. I'm just waiting for DT maintainers feedback.

Thank you for the series!

[1] 
https://lore.kernel.org/dri-devel/20261122-v3d-remove-33-41-v1-0-52152b454ad8@igalia.com/T/

Best regards,
- Maíra

> 
> v2:
>   * New patches in the series:
>     * Fix amdgpu VCN potential usage of un-initialized schedulers.
>     * Make entaviv and msm check drm_sched_entity_init return value.
>     * Mark drm_sched_entity_init as __must_check.
>     * Clamp priority levels against all schedulers in drm_sched_entity_init().
> 
> Cc: Christian König <christian.koenig@amd.com>
> Cc: Danilo Krummrich <dakr@kernel.org>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Cc: Philipp Stanner <phasta@kernel.org>
> Cc: Maíra Canal <mcanal@igalia.com>
> Cc: Lucas Stach <l.stach@pengutronix.de>
> Cc: Russell King <linux+etnaviv@armlinux.org.uk>
> Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
> Cc: Rob Clark <robin.clark@oss.qualcomm.com>
> Cc: Dmitry Baryshkov <lumag@kernel.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: freedreno@lists.freedesktop.org
> Cc: etnaviv@lists.freedesktop.org
> Cc: amd-gfx@lists.freedesktop.org
> 
> Tvrtko Ursulin (10):
>    drm/amdgpu/vcn3: Fail job submission if VCN0 decode is disabled under
>      SR-IOV
>    drm/etnaviv: Release context id on failure
>    drm/etnaviv: Check drm_sched_entity_init() return value
>    drm/msm: Check drm_sched_entity_init() return value
>    drm/sched: Mark drm_sched_entity_init() as __must_check
>    drm/sched: Disallow initializing entities with un-initialized
>      schedulers
>    drm/sched: Clamp priority againsts all provided schedulers
>    drm/sched: Ignore stopped entity attempt to change its run-queue
>    drm/sched: Remove the single scheduler special case
>    drm/sched: Address the fence_seq fixme
> 
>   drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c    |  4 ++
>   drivers/gpu/drm/etnaviv/etnaviv_drv.c    | 26 ++++---
>   drivers/gpu/drm/msm/msm_submitqueue.c    |  9 ++-
>   drivers/gpu/drm/scheduler/sched_entity.c | 89 +++++++++++++++---------
>   drivers/gpu/drm/scheduler/sched_fence.c  |  6 +-
>   drivers/gpu/drm/scheduler/sched_main.c   |  7 +-
>   include/drm/gpu_scheduler.h              | 59 +++++++++-------
>   7 files changed, 129 insertions(+), 71 deletions(-)
> 

