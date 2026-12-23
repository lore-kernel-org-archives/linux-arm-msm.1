Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055717;
	b=wxYEtO+LKAzZvgKfYPox1A0WgOdTYvQ+ufkmst8tizd7VEfTQYNaf8nyaK0ah3GKh0WB
	 KKd8qkx5PZFz2H33q/H6WQiD0WOb9FucosIixuaN5KDjYBHlOWriWiMKYnALbO+Iy7EFW
	 bZZ4AhaBHYaqcDXHiRE0ambNeW5YGMIZmuTNaUd7VvNOZScVZWb0OQel60hkwc1MyxweS
	 xbAA/3SxLDjC4FhQjJCpDWMgq6sCvcTiVej6HR9d+0FfR3va3Ar+pe9FnT58c8i1Gku2E
	 BYMsbfIRT8bHXV539b0ix64SgePV3n4eBB3RhjeKcGvDt1+R6TJxZVMr2UF0VJMJ1gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055717;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:MIME-Version:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Report:X-Spam-Score:
	 X-Spam-Bar:X-Rspamd-Score:X-Rspamd-Action:X-Rspamd-Bar;
	bh=2mRPx4H4SUAvzTxz89uhhYn6bjsYXbHb1cEKCXCrtJQ=;
	b=M+jtwTZIUoxpCotQ8CML+3c5JiLFMmMbH49KFXtpAMXCb+YzlBh3wlBvH3TvvFnHiEco
	 Mn7iwqfK0ehSWBJrBIDl4j6jN7cMuXYxuAbD7kYfHDxKJFX24UEZugCp/tz+V3nslisLr
	 Xz5xXMF6jwUkdLDu+hHe6J+SLMjXv4Yn0+goUjnZG0hcXyKfz4rAe78yx6rPLbYKPdtcA
	 Qm2sgFE5tvtTSJgH+Oi5yO/d1TxFu185nwYnuXF5Lcwvk+HeyEuCjRx+VXAU/OO8iEwO0
	 6b1Y2p05ldC1SW90aSVfOW00u9LRYKaiLImM71Qlw+cJeajmKA9opwV6aWiGijulQ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Ev7nzzcs;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139A8606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Ev7nzzcs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
	:From:Date:MIME-Version:From:Reply-To;
	bh=2mRPx4H4SUAvzTxz89uhhYn6bjsYXbHb1cEKCXCrtJQ=; t=1798055716; x=2113415716; 
	b=Ev7nzzcsXYh5rVZuZqTWE3SYNxrtEx0+K94y0pi3fd2f/MisNunI6E6zqmaePBtOABXgkPw0nY9
	aDPKVIfybzQHJzIMzcRehnIb53ywCr+o4UmATkZetNIvKQrSm/i1eGR0tZ9nkxgJsJgcMLTBAB6Gi
	BLG25YJsRcMrYihMzqdoJBKpks637mKTn4YCuDbyX7M06seE15DVd5NZtB/hF5kAHwiXzt5+D2MFB
	JP5KBnfQQTBWT0a+vmjhmwY+8QyLzFmSkzL4IL26NothuuQlzJc3Ri8lqNyfBVjCD+/jsEDi8TFZo
	YqpS/Fuk1KxfyimafeQ8fAolG8qoeIUqjmSg==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
	by fanzine2.igalia.com with esmtps 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mwen@igalia.com>)
	id 1xgSQP-00000009aZx-3wWo;
	Wed, 23 Dec 2026 20:55:01 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
	by mail.igalia.com with esmtp (Exim)
	id 1xgSQP-00000005Nqe-14yP;
	Wed, 23 Dec 2026 20:55:01 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
	by webmail.service.igalia.com with esmtp (Exim 4.98.2)
	(envelope-from <mwen@igalia.com>)
	id 1xgSQP-00000006CWX-0P18;
	Wed, 23 Dec 2026 20:55:01 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 18:55:01 -0100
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
Subject: Re: [PATCH v5 13/15] drm/amd/display: allow individual colorop
 changes
In-Reply-To: <20261204234238.2132948-1-gildekel@google.com>
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-14-mwen@igalia.com>
 <20261204234238.2132948-1-gildekel@google.com>
Message-ID: <6040872ed1de89ce457edb30cedd9899@igalia.com>
X-Sender: mwen@igalia.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Report: NO, Score=-4.9, Tests=ALL_TRUSTED=-3,BAYES_00=-1.9,KAM_DMARC_STATUS=0.007
X-Spam-Score: -48
X-Spam-Bar: ----
X-Rspamd-Score: -2.9
X-Rspamd-Action: no action
X-Rspamd-Bar: --

On 04-12-2026 22:42, Gil Dekel wrote:
> Hi Melissa,
> 
> Caveat: I am not involved with AMD and have not compiled or tested this.
> I read through it because we hit the same committed-state fallback
> pattern on i915, so take these as inspection-only observations that
> might be worth double-checking.
> 
>> +	colorop_state = drm_atomic_get_new_colorop_state(state, colorop);
>>  	if (!colorop_state)
>> -		return -EINVAL;
>> +		colorop_state = colorop->state;
>>  
>>  	return __set_colorop_in_tf_1d_curve(dc_plane_state, colorop_state);
> 
> Every other refactored helper in this patch validates colorop->type and
> returns -EINVAL on mismatch, except __set_dm_plane_colorop_degamma(),
> which dropped its previous BIT(curve_1d_type) &
> amdgpu_dm_supported_degam_tfs check without adding an explicit
> `colorop->type != DRM_COLOROP_1D_CURVE` check.

__set_colorop_in_tf_1d_curve() already do these checks, so doing it here
again would be redundant.

> 
> Also, since this pattern appears nine times across 05/15 and 13/15 (and
> i915 and vkms need the exact same lookup), would it make sense to pull a
> shared lock-asserting drm_atomic_get_new_or_current_colorop_state()
> helper into this series?

Yes, common helper makes sense, but I'd prefer to handle it in a
follow-up series.

> 
>> +	drm_dbg(dev, "3x4 matrix colorop with ID: %d\n", colorop->base.id);
>> +	blob = colorop_state->data;
>> +	if (blob->length == sizeof(struct drm_color_ctm_3x4)) {
> 
> This relies on 08/15 rejecting NULL blobs in drm_atomic_check_only(). A
> defensive `if (!blob) return -EINVAL;` might be worth adding in case a
> direct KUnit caller invokes this without going through core atomic
> check.

Yes, sounds good. I'll add the blob check.

Thanks,

Melissa

> 
> Assisted-by: Gemini
> Assisted-by: Claude:claude-fable-5.2
> 
> Thanks,
> Gil
