Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055131;
	b=MEVs7/Y6dPU+2hl/cRieRZZ6ePVTMuvWas+f8F1YJ30On0D/jTTB/k9J04R34hlfx1EK
	 2UfThtmCldtJ7LmokNkmBasLq49PybC8t4yYcvB4jHm3rmKxn2cPPlIH+ojPEvcqfobTR
	 i1+8B9HWm4CPzqGsIE3s+BVLMvmz9FAjUnKqoIaqkyJX6e5drkGgqHcIE629wQc+Rp4Ty
	 O/1HAJLX6rTOGstg48R1nZDs7iQMGPzm/zumcaJeDVbfmQKzKNi7uwI2Ek/tIDi92jj2c
	 EMPmi7nVDM95Cx+irB2htpc3XQsSlvmFShUU3J4BWzLhGoPvkP9t8iWrD0kYN6gj4rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055131;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:MIME-Version:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Report:X-Spam-Score:
	 X-Spam-Bar:X-Rspamd-Score:X-Rspamd-Action:X-Rspamd-Bar;
	bh=+A4Ib3byMqNll/nlNE7CgMw3T+8QFD4oYMO+iuoScLs=;
	b=vUG3wULHUdNKh6Kn5y85+JTRLXOHHYjVMfzSA20lhikW4pjI+TbLXtmMMTvYriZiBWTv
	 y73kz2mcuLuDItyOIhyDpES2dHW3J2MrLALUjSfW4VMOwV+vsnO+Ixgl0kuJFe50GDFHj
	 3dyAACrpRFSynqH4djCB2Y5MKvrOVrC+SbLehcZFvmEW10W6QPY/zyx/Ulrp0W+XJoW/8
	 Q7yCUoNndl6VjNUgO8j1YflfpuKE+KVESSxCbs0CEcuzz30Qjy1VLFORtD9IOWqYu860T
	 R4BDykJ+NHWHXKRyIumRT5BdMLh6cXNa2/YuShtLbvSYe7qxbynUuzJPOLThIaXsi+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=X0hbtwBi;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53326606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:45:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53326606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=X0hbtwBi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
	:From:Date:MIME-Version:From:Reply-To;
	bh=+A4Ib3byMqNll/nlNE7CgMw3T+8QFD4oYMO+iuoScLs=; t=1798055129; x=2113415129; 
	b=X0hbtwBiwZVEdanBUqn87NaD3gvy5y23zRGX+oMhNAAkqOqZxDabk8f1JmQmCJ3Z6lDDf6JbVJt
	IbgOyj0M9gbxPYOlOknov+k0yA8nShcsF+Fdt0b87wjhgaurry6g9H6/SoKYpBf40nnWoJKAhH5S3
	7ngKVlKRLo7AMip6xLgB19WxB8suNETlxbZ0zkZH8d9jNAiNXNkxP7Gse+eSvwlPEJospT2zSEn+X
	SaOLa8d+OXqVuQEIofjwGQJIAKwhDDcwGrV+25jqBgOLOePkWhqWH36GqhmUVX9aUgfzIfiBJ5spf
	5FTzN4rKHDjkQJwdGSHiYodmitwCEQ0vVUvQ==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
	by fanzine2.igalia.com with esmtps 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mwen@igalia.com>)
	id 1xgSGz-00000009aQ2-3Oob;
	Wed, 23 Dec 2026 20:45:17 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
	by mail.igalia.com with esmtp (Exim)
	id 1xgSGy-00000005NBb-3R5Y;
	Wed, 23 Dec 2026 20:45:17 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
	by webmail.service.igalia.com with esmtp (Exim 4.98.2)
	(envelope-from <mwen@igalia.com>)
	id 1xgSGy-00000006CPv-2kb5;
	Wed, 23 Dec 2026 20:45:16 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 18:45:16 -0100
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
Subject: Re: [PATCH v5 08/15] drm/atomic: check if an active colorop has a
 blob if its type requires one
In-Reply-To: <20261204234235.2132255-1-gildekel@google.com>
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-9-mwen@igalia.com>
 <20261204234235.2132255-1-gildekel@google.com>
Message-ID: <c79891f2e20f0851aefd0494444d9834@igalia.com>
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
> Enforcing DATA != NULL when !bypass makes sense in core (and by code
> inspection looks like it also closes a potential NULL blob->length deref
> on amdgpu, though I have not tested AMD). A few comments inline.
> 
>> Clarify this in the documentation and reject the atomic commit if
>> colorop TYPE requires a DATA but set bypass to false and no blob
>> submitted.
> 
> Worth briefly noting here that i915 and vkms previously accepted
> BYPASS=0 + DATA=0 as pass-through and will now return -EINVAL
> (including on a deactivating commit that clears DATA while leaving
> BYPASS=0, if this behavior has not changed given the discussion on
> patch 06/15).

Ack. I'll mention it in the commit message.

> 
>> Fixes: e5719e7f1900 ("drm/colorop: Add 3x4 CTM type")
> 
> Because this patch edits drm_atomic_colorop_check() introduced in 06/15
> (which has no Fixes tag), it cannot be cherry-picked to stable on its
> own for [1]. Introducing drm_atomic_colorop_check() in this patch first
> (before 06/15), or guarding !blob in drivers for stable, would avoid
> that dependency.

Ack. I'll rework this patch to remove dependencies.

> 
>> +	if (new_colorop_state->colorop->data_property &&
>> +	    !new_colorop_state->bypass && !new_colorop_state->data) {
>> +		drm_dbg_atomic(new_colorop_state->colorop->dev,
>> +			       "[COLOROP:%d:%d] enabled without a DATA blob\n",
>> +			       new_colorop_state->colorop->base.id,
>> +			       new_colorop_state->colorop->type);
>> +		return -EINVAL;
>> +	}
> 
> Two notes here:
> 1. As noted on 06/15, returning -EINVAL here also triggers the caller's
>    "isn't in an active color pipeline." log in drm_atomic_check_only().

Yes. I'll fix it.

> 2. __drm_colorop_state_init() initializes bypass = true unconditionally
>    even when DRM_COLOROP_FLAG_ALLOW_BYPASS is not set, so a future DATA
>    colorop without a BYPASS property would not hit this check. No
>    in-tree driver creates one today, so should we either document that
>    limitation or handle it (e.g. in __drm_colorop_state_init() or by
>    checking !colorop->bypass_property here)?

I'd handle it separately when a driver needs a colorop that can't be
bypassed.

Melissa

> 
> [1] https://lore.kernel.org/dri-devel/20251115000237.3561250-19-alex.hung@amd.com/
> 
> Assisted-by: Gemini
> Assisted-by: Claude:claude-fable-5.2
> 
> Thanks,
> Gil
