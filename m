Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427758;
	b=VV7z2HqRpEgNSdJhbH9tJlRYtT93BdG7PIW99dBCKso/riOO5wQgymi1DYC5WB7uYLa+
	 eS4l39ivKecbUToVOy6ogd8jhbwhutd8f5naLyPCBL5cuj7IZJQflOt+2I5yA0lik1xvD
	 bi7r+RM4Z/IoG/6JevX0Xgoc9x7t0QMICt8Wy9TjT5KRxGrYEk4kTMSC+St/Fgv/dR43E
	 ZDI62fHQeixcNdr6+YaePKJtLf4Ed0hXv6fENtsG70r03JNgMz765bSpm9Oc9Vxk4RRnf
	 +dlqS3pkR5L9t3wFICmuvI9xzEDmwVWAQpfnomuPixdHQb8KshPyxCWa6O7GH3zsziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=06B9lsEJfQBaAaQRCoWHW+BURxK078Gyf28YEwao9wM=;
	b=jEpzi4MqK3ei85SmMWfnwluyxZGmuPboNPaNt3JDA8kWIbxns5qLVi5R3+n9TMmeZFEj
	 xgo+JupusrCciP3uFiVJrMn/qnhSBfEOznYMSXVwBalxKC6+AKjmUBQ+H4zxn97gLuPB+
	 ZBOVTjrsA5dL5r+sImrIVj+x7XDs98OLt5Z0Jn+7VNiCFFNWSlD5dwhg8TBaQ5zVX5kJJ
	 82IrJjGERj8eppdyEOgb8laM+lWXwkF56RzZtAzrJ69dMsx35J95mR3GXz+TZa2LaLjeu
	 agSdzSHPl5u0qcAhuJo3GAw6KXlR2luON8BWOYTR+6hrdGWfVXO2aq4MUcLdNsIbB/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RkH2aYrA;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC3EC606A333
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC3EC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RkH2aYrA
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so176972485a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 15:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796427757; x=1797032557; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06B9lsEJfQBaAaQRCoWHW+BURxK078Gyf28YEwao9wM=;
        b=RkH2aYrAjPacZrT7MamAtPnMgU+OjmLn+1s7GuQvEtszR5fQqUCF/Kgsz+sVLnYBln
         UqxKuQ1lC5MEYS5l2DJN8p0rXH0YXRjUkFWb7/k/RIabxuvrRjaUqAcm+rmdBbueRjj4
         nT5D7WCFnM3HwWn2fpPJj73hp6ePhEyLTzJK0tZmzVY+dc6nJYZ2+mcpdFM6kDLv9dk/
         dT7sVcUkay342gWlIEVDv6+cjXLPvVuc7jALZAxU9xq1XnDQ4PMAlhFLFyzYLoYqdPRw
         85zRaL1qj6S6avpHU6UMU4EY5/JXHajszIvJVVri5gYgBS6KxNuWTJChly8bfRHlLQRK
         S3Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427757; x=1797032557;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=06B9lsEJfQBaAaQRCoWHW+BURxK078Gyf28YEwao9wM=;
        b=szLQ0B+rACEnrQNysUlAYabhnpWzGtOvYmBSzPDOuusMCR96otUu2UpkbV238MgNF7
         /wIHmonOFFOr9tKYD2vjNtmQn8ZwdjXlDZcWK3at5TmvkDDWblcgYQOoNmQHo2hiUbp0
         iqyrxqxjuzIV25+EbTiGCIPRKN2JUVcroc7l9mg0DOK1xDORc/76HB1vsB3ZHhAwp354
         2uEiU1hA02HSNplXF7i9nrVNydIHBm7HPm9L86zZBl9FfFsBwX5txzB6F1NSE9taWEMT
         tBeAo/q/VUgiqpuWjlX9ru+Phrp41byTpmInZXzAKVHwWtEbNeViaH2MqqVh+jYSd54z
         6PAQ==
X-Forwarded-Encrypted: i=1; AL+hErFMCAGTvVGLm9PM/B6RG/hs9rXSDwCi66GNRaQ7jnELTbqoKA/kZAnjCggUEGz9lLE76xbKNluPIqd7iu/h@vger.kernel.org
X-Gm-Message-State: APuU4Z/lLS8ofAe6g4sZDrwdkL0nb8aSPtmgBMk1eiLPeSCEE7F/DRWT
	po+Tjx6+icuKTStSl9acRStUh7bplLaPc0I07RIHYOWQU1q01pnRdKzZXEiJOQro09kPdHl2N9a
	2mZld8BPw+gG04A==
X-Received: from qkjb6.prod.google.com ([2002:a05:620a:cc6:b0:94a:58bd:f31a])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:6313:10b0:94a:8337:5cb6 with SMTP id af79cd13be357-94a83375f31mr437483685a.45.1796427756606;
 Fri, 04 Dec 2026 15:42:36 -0800 (PST)
Date: Fri,  4 Dec 2026 18:42:35 -0500
In-Reply-To: <20261111160814.21326-9-mwen@igalia.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com> <20261111160814.21326-9-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204234235.2132255-1-gildekel@google.com>
Subject: Re: [PATCH v5 08/15] drm/atomic: check if an active colorop has a
 blob if its type requires one
From: Gil Dekel <gildekel@google.com>
To: Melissa Wen <mwen@igalia.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
	intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
	Uma Shankar <uma.shankar@intel.com>, 
	Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>, Sean Paul <sean@poorly.run>, airlied@gmail.com, 
	simona@ffwll.ch, mripard@kernel.org, tzimmermann@suse.de, 
	maarten.lankhorst@linux.intel.com, alexander.deucher@amd.com, 
	alex.hung@amd.com, aurabindo.pillai@amd.com, christian.koenig@amd.com, 
	harry.wentland@amd.com, sunpeng.li@amd.com, contact@emersion.fr, 
	daniels@collabora.com, sebastian.wick@redhat.com, siqueira@igalia.com, 
	Xaver Hugl <xaver.hugl@gmail.com>, Pekka Paalanen <pekka.paalanen@collabora.com>, 
	Matthew Schwartz <matthew.schwartz@linux.dev>, kernel-dev@igalia.com, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>, 
	Marijn Suijten <marijn.suijten@somainline.org>, linux-arm-msm@vger.kernel.org, 
	freedreno@lists.freedesktop.org, louis.chauvet@bootlin.com, 
	John Harrison <John.Harrison@igalia.com>
Content-Type: text/plain; charset="UTF-8"

Hi Melissa,

Enforcing DATA != NULL when !bypass makes sense in core (and by code
inspection looks like it also closes a potential NULL blob->length deref
on amdgpu, though I have not tested AMD). A few comments inline.

> Clarify this in the documentation and reject the atomic commit if
> colorop TYPE requires a DATA but set bypass to false and no blob
> submitted.

Worth briefly noting here that i915 and vkms previously accepted
BYPASS=0 + DATA=0 as pass-through and will now return -EINVAL
(including on a deactivating commit that clears DATA while leaving
BYPASS=0, if this behavior has not changed given the discussion on
patch 06/15).

> Fixes: e5719e7f1900 ("drm/colorop: Add 3x4 CTM type")

Because this patch edits drm_atomic_colorop_check() introduced in 06/15
(which has no Fixes tag), it cannot be cherry-picked to stable on its
own for [1]. Introducing drm_atomic_colorop_check() in this patch first
(before 06/15), or guarding !blob in drivers for stable, would avoid
that dependency.

> +	if (new_colorop_state->colorop->data_property &&
> +	    !new_colorop_state->bypass && !new_colorop_state->data) {
> +		drm_dbg_atomic(new_colorop_state->colorop->dev,
> +			       "[COLOROP:%d:%d] enabled without a DATA blob\n",
> +			       new_colorop_state->colorop->base.id,
> +			       new_colorop_state->colorop->type);
> +		return -EINVAL;
> +	}

Two notes here:
1. As noted on 06/15, returning -EINVAL here also triggers the caller's
   "isn't in an active color pipeline." log in drm_atomic_check_only().
2. __drm_colorop_state_init() initializes bypass = true unconditionally
   even when DRM_COLOROP_FLAG_ALLOW_BYPASS is not set, so a future DATA
   colorop without a BYPASS property would not hit this check. No
   in-tree driver creates one today, so should we either document that
   limitation or handle it (e.g. in __drm_colorop_state_init() or by
   checking !colorop->bypass_property here)?

[1] https://lore.kernel.org/dri-devel/20251115000237.3561250-19-alex.hung@amd.com/

Assisted-by: Gemini
Assisted-by: Claude:claude-fable-5.2

Thanks,
Gil
