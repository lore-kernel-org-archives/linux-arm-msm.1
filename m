Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051732;
	b=CTvHWwlaDkiorgkJF9maASIxU9a4ODRwCgVBq0dkc19HeVTi6JORyaymPWtphUA+Wnj5
	 jLw7B3W6jCl8MPd6/gc5x/AXV6uf7o8HZgjVouIHuWwdjHMbv1PzWBFQ6ea4vD8YkG4FJ
	 th+WoYL64D8enFiE7AVAvpIA3MDMsqmOtOhWQI3x14hCu4UBLkCs4DRwfaORhw6h2ImMO
	 hwqYb8EEdBCG6528gzXXCnVycyLv4Gc2bmUcXW3n4/5sL1DCn2Mqfr72JPh6FQZX/wL7H
	 tCRoutwvJAoUQBqkxI39Buwe1JWfZi2kF98HAw5b5Bf+zROtffpFlrCg1qwK+hH60dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051732;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:MIME-Version:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Report:X-Spam-Score:
	 X-Spam-Bar:X-Rspamd-Score:X-Rspamd-Action:X-Rspamd-Bar;
	bh=rfgPbDrgB5CkLytNxwqybKBUy5DJqUK7HeiP2/zhfCU=;
	b=364RfLugpDR3l9VLnUhPdWlo3RMunbJvjLGgwnJJ7VOwca2GXpUIuXlZw/KLg6XrV0BT
	 y+NJ2CT1aDN7cyLA/VhQHt5JvhrXwoFRzxdZprWm9ska1rNy9bExzVEiVHsJH494mCD/d
	 LADo1i4gHrWWXl8me1L4ngzsAdmyiz10KWhDWoq/6TxQYK/JwDwiPIDuARvByLrMxVHWD
	 /MLajG4QyTkESwTAb8UpvnnYjZgZo9iZOizI2CnrqsMm5x5YBEDtcncjhtrfcdYuAIzu9
	 +qP+rsLZOs0qawadVCzCkSlaxcGXWxyDOywgClWcvZYDUMOW5/qga7cOQkGN+QI/c3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=dkQeLCK3;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FE1606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 18:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FE1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=dkQeLCK3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
	:From:Date:MIME-Version:From:Reply-To;
	bh=rfgPbDrgB5CkLytNxwqybKBUy5DJqUK7HeiP2/zhfCU=; t=1798051731; x=2113411731; 
	b=dkQeLCK3zbsRYUxlgo9TnAbLE7CCEfg6QjDkFnHcnV+de25Rkh++vLcEXzeefcRGkiuSjwU8wvv
	LWjdVHqaWNUlHIo7q13XBZUF+dAwHtHf3uYGd2etotsAImQAxQxGfucbvK5/LpOEUbBfRi09u+tOg
	AL20S0h5HFYzaw760Ko8sby1tjzrcyxiNr+nKyUz5Xw4Xcaver9pnBzbxSaBHooP4BZJDIBFnscgB
	2PJso5vLJunrNPUciFXxzXXAXmpkJ0nuk90XYzaM3bTWqyZlgHAYDJgelYbc256e2uIyO5HYPjMqP
	QvhVLJDpytyPN0JAYxb/HuhDOPMOeiWt9ytg==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
	by fanzine2.igalia.com with esmtps 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mwen@igalia.com>)
	id 1xgRO5-00000009Zc1-1Fr7;
	Wed, 23 Dec 2026 19:48:33 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
	by mail.igalia.com with esmtp (Exim)
	id 1xgRO4-00000005JlL-1CQi;
	Wed, 23 Dec 2026 19:48:33 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
	by webmail.service.igalia.com with esmtp (Exim 4.98.2)
	(envelope-from <mwen@igalia.com>)
	id 1xgRO4-00000006Bqy-0W6y;
	Wed, 23 Dec 2026 19:48:32 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 17:48:32 -0100
From: Melissa Wen <mwen@igalia.com>
To: Gil Dekel <gildekel@google.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, Uma Shankar
 <uma.shankar@intel.com>, Chaitanya Kumar Borah
 <chaitanya.kumar.borah@intel.com>, Sean Paul <sean@poorly.run>,
 airlied@gmail.com, simona@ffwll.ch, mripard@kernel.org, tzimmermann@suse.de,
 maarten.lankhorst@linux.intel.com, alexander.deucher@amd.com,
 alex.hung@amd.com, aurabindo.pillai@amd.com, christian.koenig@amd.com,
 harry.wentland@amd.com, sunpeng.li@amd.com, contact@emersion.fr,
 daniels@collabora.com, sebastian.wick@redhat.com, siqueira@igalia.com, Xaver
 Hugl <xaver.hugl@gmail.com>, Pekka Paalanen <pekka.paalanen@collabora.com>,
 Matthew Schwartz <matthew.schwartz@linux.dev>, kernel-dev@igalia.com, Rob
 Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 louis.chauvet@bootlin.com, John Harrison <John.Harrison@igalia.com>
Subject: Re: [PATCH v5 03/15] drm/atomic: only add states of active or
 transient active colorops
In-Reply-To: <20261204234231.2131404-1-gildekel@google.com>
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-4-mwen@igalia.com>
 <20261204234231.2131404-1-gildekel@google.com>
Message-ID: <f0c47bf493634f3e443e542ba89a72f3@igalia.com>
X-Sender: mwen@igalia.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Report: NO, Score=-4.9, Tests=ALL_TRUSTED=-3,BAYES_00=-1.9,KAM_DMARC_STATUS=0.007
X-Spam-Score: -48
X-Spam-Bar: ----
X-Rspamd-Score: -3.0
X-Rspamd-Action: no action
X-Rspamd-Bar: --

On 04-12-2026 22:42, Gil Dekel wrote:
> Hi Melissa,
> 
> Checked this against i915/xe (including intel_load_detect's
> drm_atomic_add_affected_planes() call) and it looks good there. A few
> small comments inline.

Hi Gil,

First of all, thanks for testing it on intel!

> 
>> Only consider affected colorop states those that are part of an active
>> color pipeline or a pipeline that is about to be activated or
>> deactivated in the same atomic commit, i.e., colorop is in the chain of
>> old/new plane color pipeline property. To cover color_pipeline
>> deactivation, remove the condition for plane_state->color_pipeline.
>>
>> Signed-off-by: Melissa Wen <mwen@igalia.com>
> 
> Should this carry a Fixes tag for the earlier commit adding affected
> colorops with affected planes [1]?

So Sashiko bot suggested the same, which I silently declined: drivers
currently expose only one color pipeline per plane, so I don't think
this patch here is fixing any reachable bug. This is a pre-requisite for
patch 06/15 ("drm/atomic: reject colorop update from inactive color
pipeline") to work correctly when reinforcing the uAPI contract agreed
in the discussions we had in earlier version of this series and on
#wayland. I also think that a Fixes tag would be bad for stable: we are
adding a new uAPI restriction rather than fixing a bug that users can
hit.

I think reference [1] in the commit message is a better approach. I can
do it in the next version.

> 
>> +/*
>> + * This function walks old and new plane state color pipelines and adds all
>> + * colorops in use by @plane to the atomic configuration @state. This is useful
>> + * when an atomic commit needs to check all currently enabled or about to be
>> + * enabled colorop on @plane, e.g. when changing the mode. This also avoids
>> + * including colorop states that are not part of the atomic state.
> 
> "avoids including colorop states that are not part of the atomic state"
> reads a bit unclear. Maybe "avoids pulling in colorops from inactive
> pipelines"?

Sure. Thanks for suggesting it!

> 
>> +	/* Same color pipeline as new; no point walking old. */
>> +	if (new_plane_state->color_pipeline == old_plane_state->color_pipeline)
>> +		return 0;
>> +
>> +	drm_for_each_colorop_in_pipeline(colorop,
>> +					 old_plane_state->color_pipeline) {
>> +		colorop_state = drm_atomic_get_colorop_state(state, colorop);
>> +		if (IS_ERR(colorop_state))
>> +			return PTR_ERR(colorop_state);
>> +	}
> 
> Small question: on deactivation (P1 -> 0) during a modeset, is there
> still a consumer that needs the old pipeline's colorop states pulled
> here once drivers fall back to committed state?

Good point. I think there isn't and the old-pipeline walking looks more
like a leftover before having a way to allow individual colorop changes.
drm_atomic_set_property() adds all colorops changed by userspace and
these are what we are interested in, so the old-pipeline walk only adds
unchanged copies of the committed state. I'll drop the old-pipeline walk
in the next version.

> 
>> +#define drm_for_each_colorop_in_pipeline(colorop, pipeline) \
>> +	for ((colorop) = (pipeline); (colorop); (colorop) = (colorop)->next)
> 
> Worth adding brief kerneldoc here since drivers (i915, vkms, amdgpu)
> will reuse this macro.

ack

Melissa

> 
> [1] https://lore.kernel.org/dri-devel/20260310113238.3495981-3-chaitanya.kumar.borah@intel.com/
> 
> Assisted-by: Gemini
> Assisted-by: Claude:claude-fable-5.2
> 
> Thanks,
> Gil
