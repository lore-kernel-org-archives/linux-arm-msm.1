Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053160;
	b=GGNqBL3gqNE8OqI6hk0MjUZWhipFZUWIlS71BF4P89L+YadLeZgxlytumEGVGVnha0g3
	 B7aX0pXyfgEQbiU/D6/fTs6W2FiFKkTiA1nLwoxXHG/aWT/z7Vn1moI839bDpQkm2B/4g
	 e592W9wfIeMCk5V8msYPiJKgZmEsVOm6pjAOPdR4AlOy7XpLcfTlOizqTbyFoYSWhJc31
	 QApr1CS514cyB/dyTgkc/FZ0BuVGGERnjIfhZMcAWqsEEzXcLkUNPPlvwdvdwXyaKLdNM
	 KPHITqpjLAjRSaRs21NsVWpwr44ijiKE6Fyud3bsG5RBQ27eKalpObHeav6rMPIpi+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053160;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:MIME-Version:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Report:X-Spam-Score:
	 X-Spam-Bar:X-Rspamd-Score:X-Rspamd-Action:X-Rspamd-Bar;
	bh=zrQqaUy1u4NnwARTc/0cxa6IL8XbaV/i8AccuXFuNpw=;
	b=Q1MV8TKhKhyGAXh6/9Jj2/Z8vgbaLctsx7vUGZdvcGNTHBCZ1zTwBFKeQ9G7wGH93a/r
	 1crM1I+FdwnU9mVTAjBjG65Mzms7TWzr2UzCKGIYbVkqKrj2i/UGAPLvE2yyV/ESlzr4M
	 W7IjgVdij6XoyJRf597TaXp+nFCRzOAfQt5pQpYM7qxUz+ne5UkJIPRWnd1YcKj6ekvq8
	 85fjVw/r2i7xPLr/oO16ftJxFrD+ClgKNsUyd+NPLV7vYNRele8IGI+pZXnK97d7yNRVt
	 PqWr6mI6N0IjdLdQ0YiiU9Ja5sPWBnrP0EWA3gCI74ecQoj4TWAJNb8/hTya3oXIwtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b="XeJ/h97Z";
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162D7606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=XeJ/h97Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
	:From:Date:MIME-Version:From:Reply-To;
	bh=zrQqaUy1u4NnwARTc/0cxa6IL8XbaV/i8AccuXFuNpw=; t=1798053159; x=2113413159; 
	b=XeJ/h97ZZYguaSKvYBm7HxDlFO3m65t8SoPIVeZkkgEUvhBKzUp7OHzGqsohWeLZQhl2FPA40Ej
	KUtCzxNuMdS2MEiGgCzJw1n52jNNKvMVkpXKqkQAwkv819yPD4qQRMZ6xK7Iz+pQMF+Pvo7cLaZqz
	hdEoRMcFzP0QwAqi4SKxJZdYmeX3NVPupxcSEo6fvYjZHrNCzkVEdRTXInZ4m/MWqmJNwCOpaZ3sB
	3Ft2HCQy+DnP3jdePwbryDS4YRGAoDTEceLiAT97P6MiWyZON2LgB/opk+7dNYfSd6LqqldTJoZA6
	0pyih17e93ZW2ysxYZMXxRfJmvgfhKtTuZvA==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
	by fanzine2.igalia.com with esmtps 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mwen@igalia.com>)
	id 1xgRl9-00000009Zw2-2ZhN;
	Wed, 23 Dec 2026 20:12:23 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
	by mail.igalia.com with esmtp (Exim)
	id 1xgRl8-00000005L9t-2frJ;
	Wed, 23 Dec 2026 20:12:23 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
	by webmail.service.igalia.com with esmtp (Exim 4.98.2)
	(envelope-from <mwen@igalia.com>)
	id 1xgRl8-00000006C6P-1y5T;
	Wed, 23 Dec 2026 20:12:22 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 18:12:22 -0100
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
Subject: Re: [PATCH v5 06/15] drm/atomic: reject colorop update from inactive
 color pipeline
In-Reply-To: <20261204234232.2131698-1-gildekel@google.com>
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-7-mwen@igalia.com>
 <20261204234232.2131698-1-gildekel@google.com>
Message-ID: <8c473e63e7686e1bc67dc5d25f605631@igalia.com>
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
> Checked this against i915/xe and userspace behavior. Main question
> inline is whether rejecting idempotent no-op writes on inactive colorops
> is actually intended by the uAPI contract, plus a couple of smaller
> items.
> 
>> A colorop can only be changed while it is part of an active color
>> pipeline, or in the same commit that activates or deactivates that
>> pipeline. Enforce this contract by checking that the colorop belongs to
>> the color pipeline of a plane in its current, new or old state, and
>> rejecting the state change otherwise.
> 
> Unlike patch 08/15, this patch does not update DOC: overview in
> drm_colorop.c. Documenting the active/transitioning-only update rule,
> the -EINVAL behavior, and inactive-state persistence there would make
> the uAPI contract clear to userspace.

ack

> 
>> +	/* No changes in the plane state. Check current-committed plane state */
>> +	if (!new_plane_state) {
>> +		drm_for_each_colorop_in_pipeline(colorop, plane->state->color_pipeline)
>> +			if (colorop == new_colorop_state->colorop)
>> +				return 0;
>> +		return -EINVAL;
>> +	}
> 
> drm_atomic_get_colorop_state() already holds plane->mutex, so reading
> plane->state here is safe; adding
> drm_modeset_lock_assert_held(&plane->mutex) would make that invariant
> explicit.

ack

> 
>> +	/* Same color pipeline as new; no point walking old. Colorop isn't active */
>> +	if (new_plane_state->color_pipeline == old_plane_state->color_pipeline)
>> +		return -EINVAL;
> 
> Because drm_atomic_set_property() calls drm_atomic_get_colorop_state()
> before checking whether the property value changed, even an idempotent
> no-op write (e.g. BYPASS=1 when already 1, DATA=0 when already 0) adds
> the colorop to state->colorops[] and fails the entire commit here (and
> in the !new_plane_state branch above) with -EINVAL.
> 
> The commit message and contract forbid changing properties of an
> inactive colorop, and drm_atomic_uapi.c already treats unchanged writes
> as no-ops (!replaced). Unless the uAPI contract explicitly forbids even
> mentioning an inactive colorop in a commit, shouldn't unchanged/no-op
> writes keep succeeding rather than failing the commit?

That's intended: for me, there is no reason for the userspace writes to
a colorop of an inactive pipeline even if it's not actually changing any
value, except that userspace is getting things wrong. So I chose to go
with a more strict rule as a way to make the contract clear. If in the
future there is a good reason for that, we can relax it later without
breaking userspace and it's better than breaking the userspace that has
come to rely on unchanged writes.

Anyway, you are right that it wasn't discussed and the commit message
isn't explicit about it.
I'll add it to the DOC overview so userspace folks can also take a look.

> 
>> +	for_each_new_colorop_in_state(state, colorop, new_colorop_state, i) {
>> +		ret = drm_atomic_colorop_check(new_colorop_state);
>> +		if (ret) {
>> +			drm_dbg_atomic(dev, "[COLOROP:%d:%d] isn't in an active color pipeline.\n",
>> +				       colorop->base.id, colorop->type);
>> +			return ret;
>> +		}
>> +	}
> 
> Once patch 08/15 adds the missing-DATA check inside
> drm_atomic_colorop_check(), failing that check prints both "enabled
> without a DATA blob" and the false "isn't in an active color pipeline."
> message here. Moving the inactive-pipeline log into
> drm_atomic_colorop_check() and logging "[COLOROP:%d:%d] atomic core
> check failed" here would match the plane/crtc/connector checks below.

Ack. I'll move 08/15 to come first, so we can easily go to stable and do
the changes on debug log.

> 
> (Side note on IGT: tests/kms_colorop_helper.c:279 still calls mutative
> igt_colorop_try_prop_enum() for KMS_COLOROP_FIXED_MATRIX instead of
> igt_colorop_has_prop_enum_value(), which looks like it will hit -EINVAL
> here during YUV subtest probing. Happy to send a 1-line fix on igt-dev.)

Yes, please. I guess it happens because the fixed_matrix tests were
developing in parallel to the other colorop fixes.
Thanks for pointing it out.

Melissa

> 
> Assisted-by: Gemini
> Assisted-by: Claude:claude-fable-5.2
> 
> Thanks,
> Gil
