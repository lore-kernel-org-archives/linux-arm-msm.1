Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798054653;
	b=qCV/aO5ZYXo+N7Wzn+i+nA72qOklTvqjckuQf/63dWWYwF9eyL4fZOckXZSUMyKHB8t5
	 HnOcDCNyhvOsbv2js63dBRwsosTSVUPA2nDDTK6QYd5FC7ZkDRdMmuKseXoJbD2bLpfUh
	 1G+Y0skk06FB0iFO75EFT6jMD9cmYQxtTd056gDolL4Io4mkdFBH9dPLwBF49oZtxEsz/
	 C1I4VZoMfsDHOS9g79OrPyG88un8NHIU7bn17Vn3Z8BjprDGTRsoxJee04hn1bq7dlplR
	 g1OlLobxaiZ22osC1sGrFYVKvFB5eNPPJIQTMb/CJ06/ZLll0xXz/Zy2UZ9aD34KNbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798054653;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:MIME-Version:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Report:X-Spam-Score:
	 X-Spam-Bar:X-Rspamd-Score:X-Rspamd-Action:X-Rspamd-Bar;
	bh=QZLEvjPlTBS9aePd9iv+9BRbc1drKGmIZERfvzlz4A0=;
	b=u175SD1HRT1X0PvcerALgmJr56OOGKF/FsUUoSnrH/tH5BhJysA9ae702clvVgLIVeC7
	 pu33E8vOtajEiKOnaby+vJ0vmGLST11dUMscgjIw7Co/IqoqYh08VKyjNt9QkMwwUPlc5
	 VS63NvYSRtq55sSX1zchVY0S2J7+1WbjA2njps58EA3pXU5XHkb7IcQGO5VeJottQJLPI
	 /gBghj/RZyo+VAfMirIED+j2wom+7r8NbKBhHOZ+fcDPo+r+dD77X3V4yh/VtUJOdP5E4
	 Q/ojq1GibT0pF4yfcjbnQSrY92u6TEf57qHPovUiKvHoqWGAZQg5lX4ObSvTFSuNfqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Uog9WnL5;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F2B606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F2B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Uog9WnL5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
	:From:Date:MIME-Version:From:Reply-To;
	bh=QZLEvjPlTBS9aePd9iv+9BRbc1drKGmIZERfvzlz4A0=; t=1798054652; x=2113414652; 
	b=Uog9WnL5ieQp5KVtVUTwe6KtWtO7iWJ7llC+nXm1qJg2CM44kyLGfipMeaFx5BnIkiIKWhmmWHy
	2MK+AREP2R1eQTjvgNeqpZMENTdDYhi2tx2RFgA2B4ZIw4GJSx6nQjppvwfhNieshWW/415a0adTo
	zM6snCi1YybTUAHU0Sb3aZdCeDxdIYyFny+0F3OVU75skmXJRFHPm8kHzeVKsiq6m431uV6Y8GElB
	Pa0IJJcKG2BQcqHs8x1pgtb851RhGgLC4btF3OIt58vufPyFR6Pc49d0CoTkfTGB6RJGsmZNtSyIO
	JaKgRvxYJzkLoxVugi684uLh3hZvN65UD/Yg==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
	by fanzine2.igalia.com with esmtps 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mwen@igalia.com>)
	id 1xgS9D-00000009aGd-2eRA;
	Wed, 23 Dec 2026 20:37:15 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
	by mail.igalia.com with esmtp (Exim)
	id 1xgS9C-00000005Mfp-0vwJ;
	Wed, 23 Dec 2026 20:37:15 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
	by webmail.service.igalia.com with esmtp (Exim 4.98.2)
	(envelope-from <mwen@igalia.com>)
	id 1xgS9C-00000006CJo-0IDo;
	Wed, 23 Dec 2026 20:37:14 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 18:37:14 -0100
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
Subject: Re: [PATCH v5 07/15] drm/atomic: duplicate state of all colorops
In-Reply-To: <20261204234234.2131912-1-gildekel@google.com>
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-8-mwen@igalia.com>
 <20261204234234.2131912-1-gildekel@google.com>
Message-ID: <192b0d800ea0f17710675d4835edfecc@igalia.com>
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
> Checked this against i915/xe suspend/resume paths
> (__intel_display_driver_pm_suspend() / intel_display_reset_prepare()).
> This helps i915/xe as well, since drm_mode_config_reset() resets all
> colorops on resume while i915/xe planes keep their color_pipeline, with
> no regressions or blob ref leaks spotted.
> 
>> Depends on skipping drm_atomic_colorop_check() for duplicated state
>> done in previous commit.
> 
> Note on Sashiko's suggestion to add a Fixes tag for the earlier colorop
> duplication patch [1]: if tagged for stable, this depends on 06/15's
> state->duplicated skip (and by inspection likely 05/15 on AMD as well,
> though I have not tested AMD).

Dependencies within this series is right.

So, my reason to not add a Fixes tag here was similar to the one I
mentioned in patch 03/15 ("drm/atomic: only add states of active or
transient active colorops"): before this series, inactive colorop
settings persisting wasn't part of the contract, so it wasn't a promised
behavior. So I see it as a new guarantee rather than a fix for something
that wasn't mentioned as expected.

Melissa

> 
> [1] https://lore.kernel.org/dri-devel/20260318163629.300627-1-mwen@igalia.com/
> 
> Assisted-by: Gemini
> Assisted-by: Claude:claude-fable-5.2
> Reviewed-by: Gil Dekel <gildekel@google.com>
> 
> Thanks,
> Gil
