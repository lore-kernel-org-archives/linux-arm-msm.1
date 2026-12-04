Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427753;
	b=vUwLG7nphffF3NEZwsQNernJAcMPiSsiqLzZ7Z5fWbkkYg7MQgMJVD9HBlw/OHxqx/01
	 AnUXKD1Mz0AQ9kCzVNCZhaeJeCF7oufwvSZkQg4F95CuTZPTOV6zXbtvHFLd//KA99z8U
	 KV/ERCGBKxrXVEe1dplkUnGvhvGcbFz8hBC0kssfzdrEwuTbhEKLGy9c2rptzB67IiA3h
	 iWJ/eO/Qp2kYUoPYZdV+YylPopM4xkFyphavuNdb0jt/ektzI3LZ4HYQDKAcfwqQoCBbr
	 Y/8G9/8T0qDNv3xAzFAQI9gnR1jGyK0psfZfib7t9iWpg7vfcdRGYMB7rNG9V/zNUgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=aF7iQSu/0NQxmpbRAjmP5x0afKt9+t2a9N2OBHq7nYo=;
	b=KrXR1Exga3wF2+z51zekHreedNFZMHhLg+tU5DNjHALf/xJe6ZjDXyLL4pi/xI3TuTgm
	 Ec9p3qdm2MWUydbLUawP4+yAcEYzq9DdLtD1aeBxLPFpseGDnEWjAI23Eq45K0uBAg7L3
	 098LCIegvimhIQ5bzCDZtIpkbJICHVKy3OKeXXTr6iFF4wb5TcmkprPYf8eWuMMWlfptM
	 97xWDbDuP1KbYX0VpifB2KsfBM0n/4VUNJZwMFxVRg7BBVXTnylnZc+TO/Jq0ijrJqtlb
	 LGKBgKaOUB8o0jUz0sV1zWerlo13gocSLo4mvEEo74CZodSg+i3fGtI0A2zq2nDeVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SIzFFtgC;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7329B606A322
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7329B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SIzFFtgC
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a934be4c7so1039585a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 15:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796427752; x=1797032552; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aF7iQSu/0NQxmpbRAjmP5x0afKt9+t2a9N2OBHq7nYo=;
        b=SIzFFtgC0XfgIYTtt2CXRMjHO8NdlE0WARboBvg1Z8Xud3RRs1NTW3d/aj/hvv9rI+
         MJKB2kd4f9kXHjodD4f+R/1LvfgvdxYygDXKL0u3u/QzMkXyyPdLKhm3cM1Cp7O0rXdt
         Ghi75ye/8s9svM+B9RIh2eDXnlGsWoex/PCQb1XtwACnmO5oHTr/I5A3d1pRWxzOdW4y
         86asPx1P2Gf3GgFz9w0Wq+rRclmJ4jabK75eEUVQAW0NgnptTUtzACzr0vFsO6+vUd6a
         89hSxjB0usWLZ3zQHZdOFXqJmWqTo5zA+xnxe8X0Fuazryw723nmpFi5IH4bEEBYPixj
         JWfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427752; x=1797032552;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF7iQSu/0NQxmpbRAjmP5x0afKt9+t2a9N2OBHq7nYo=;
        b=Qh6qfKCVMRAZXwlLP6MaZGd44TfRf39ogkIFxwao9/0HqLzdQRq/KpLMnPwcayublD
         lM4A5sBPme9XfmxHEKCHMxRai66tSXHeFxyIz7q85aK6yZ8gcEy0d8gsEYUHZJBUSj5j
         FtWSk5SkeKAwM/B6VIx4Slo1F5rp25Jv9sdcNw7zDkbuqUmC5DUAR5lAeL+6Cn+GK4Qk
         54WHnanLlM9cFDwtEFVjdYuyQzNLUOQiqYTlHGRmtLNjrCtswNmLsfzonz+o0936dYGa
         dW7L1W0sKL0Sid50XBvWIoVIX6rMPZVlSe3gR6/GSr9ikT7APbiJ4xJzLeR0s4s0kAOY
         DBfA==
X-Forwarded-Encrypted: i=1; AL+hErFPkRCg77UQMVpAPqPo+fzZFo10uev+6SS7DaKlSqhkXHI1qQ1Dph3QtHXa/86WX0uDOjngydF+tc27HYak@vger.kernel.org
X-Gm-Message-State: APuU4Z975e01P8rnQqeGrIqzI6ZjjdMbg9KgleAmoyuOlqs1qS8SrS4m
	OeMS9ACulUTBa1ijEv0VIyj11wTd1AdlwrdIMiEDYCGdRjst+diPVlLlOZoF/f26bK3bAMhvO6F
	FPY8e0EV764FrSg==
X-Received: from qknvm2.prod.google.com ([2002:a05:620a:7182:b0:949:5752:bf6d])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id af79cd13be357-94a8268864emr589527985a.5.1796427752202;
 Fri, 04 Dec 2026 15:42:32 -0800 (PST)
Date: Fri,  4 Dec 2026 18:42:31 -0500
In-Reply-To: <20261111160814.21326-4-mwen@igalia.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com> <20261111160814.21326-4-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204234231.2131404-1-gildekel@google.com>
Subject: Re: [PATCH v5 03/15] drm/atomic: only add states of active or
 transient active colorops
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

Checked this against i915/xe (including intel_load_detect's
drm_atomic_add_affected_planes() call) and it looks good there. A few
small comments inline.

> Only consider affected colorop states those that are part of an active
> color pipeline or a pipeline that is about to be activated or
> deactivated in the same atomic commit, i.e., colorop is in the chain of
> old/new plane color pipeline property. To cover color_pipeline
> deactivation, remove the condition for plane_state->color_pipeline.
>
> Signed-off-by: Melissa Wen <mwen@igalia.com>

Should this carry a Fixes tag for the earlier commit adding affected
colorops with affected planes [1]?

> +/*
> + * This function walks old and new plane state color pipelines and adds all
> + * colorops in use by @plane to the atomic configuration @state. This is useful
> + * when an atomic commit needs to check all currently enabled or about to be
> + * enabled colorop on @plane, e.g. when changing the mode. This also avoids
> + * including colorop states that are not part of the atomic state.

"avoids including colorop states that are not part of the atomic state"
reads a bit unclear. Maybe "avoids pulling in colorops from inactive
pipelines"?

> +	/* Same color pipeline as new; no point walking old. */
> +	if (new_plane_state->color_pipeline == old_plane_state->color_pipeline)
> +		return 0;
> +
> +	drm_for_each_colorop_in_pipeline(colorop,
> +					 old_plane_state->color_pipeline) {
> +		colorop_state = drm_atomic_get_colorop_state(state, colorop);
> +		if (IS_ERR(colorop_state))
> +			return PTR_ERR(colorop_state);
> +	}

Small question: on deactivation (P1 -> 0) during a modeset, is there
still a consumer that needs the old pipeline's colorop states pulled
here once drivers fall back to committed state?

> +#define drm_for_each_colorop_in_pipeline(colorop, pipeline) \
> +	for ((colorop) = (pipeline); (colorop); (colorop) = (colorop)->next)

Worth adding brief kerneldoc here since drivers (i915, vkms, amdgpu)
will reuse this macro.

[1] https://lore.kernel.org/dri-devel/20260310113238.3495981-3-chaitanya.kumar.borah@intel.com/

Assisted-by: Gemini
Assisted-by: Claude:claude-fable-5.2

Thanks,
Gil
