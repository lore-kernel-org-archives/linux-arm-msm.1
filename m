Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427760;
	b=owrZtDeyUbEUC5KbGMhweNcT3F9h25+f+af+Pcy+ZtcC6Xwp+2TCJvOlahqTg066ar2t
	 ugsYN7LsgHPbB3B90a23ZqcY1ZJ6wFqQJhn2RxgSQm7D4/OOt6MqNhPOQ06aiYg/utiRU
	 kY0aJiYJlMrakf3+e4lWVi/tKqHeC2hJtDe6cKM9JCWNDcduRG1Q9nR604Tp0R2YxHt4C
	 MGDELNJ7+h6Owha47eIVzri584t1+at88uDm6ck95PQQeyKhdmLo4UmWU4beRnBb8ub9T
	 vAgxNMiqdffZym/lYaf74aL/VA7ThevaizUkhNC8/H6b8XBEuLb5DznOHxO6tFwD5bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ysNrSP9/hrQYrM/tMcbCYMzJpRmjeUEzNGxb2K1NhAA=;
	b=2Kxg/l2BIYuld0rmqHtpnKii73h+2PeszWDmcLXm4YVxqp2b2JmdgQSKyFGR5qMViVNa
	 l8MWYdeUp/xPHGhkMz4SG7vErd3Q2tjUU8JEQ7A+HEPT8LPyxV9PwOoRn7MwtOlPMHOul
	 x0voJcsduyqd8e1TlA2FT4luyax9R4p3t/4IwwfMnmY0CEx7WZtvFar5GkD6ftljq1S5u
	 7SSVWIoT8gZwyuZPFzxmnhe+hXw3KOYhVOh/eG1F+lQdy/TP44vujoekHUQznGZ1Q+foV
	 JaVjJVQKAdvvxBJEBzOmCdgLrPSA4kwGGGchddiwsR2+QmDe0nzmJcPezpNWT1dEpDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eICxtgnI;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83734606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83734606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eICxtgnI
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-92111028a03so29868136d6.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 15:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796427759; x=1797032559; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ysNrSP9/hrQYrM/tMcbCYMzJpRmjeUEzNGxb2K1NhAA=;
        b=eICxtgnIIsQWg+NDBZ7pIJoXIX2WA/8xx9cfoKOpw3mPk7kODmWnnLPazIhVi/7PqC
         0nAaS+mm4nov/G53EpH7NZLu3wsx0s4F9l0yit5lVqW8mm6E1uMKVDw8VFHfEz7tkaUK
         D2woDxNBuTs8cq3oU4x92uMkPZdRwGUw+GTqQyjA6Vt4CuqyNLXxXeo7YZ3STENGWvyx
         O7ZvwwWDHOmQWySIfYvIqheUdktAT/LUaqqmwZXoVoSeeFkt8/MDm5CHmgL61/rwLmdj
         UQCo+zRsZGldcUHK0L+H+DP1jLXkaHBhIslwrZ19cI42jNV1XCS56LjoOt7I554jqeT5
         IXQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427759; x=1797032559;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ysNrSP9/hrQYrM/tMcbCYMzJpRmjeUEzNGxb2K1NhAA=;
        b=BN3bNYnGl1i0Y/x+FIeHevUY5Kwjdqp0HQvGL2uLHwmmuk4/Xpw41Ymh8w/ianFiPA
         H1nV9TPfDd60O/jWMgAHy3npSOlZoftfwNYNMrWPJ2EOFc6Iie/RKGqdpy3a+DIPhS84
         33UngVQt808uuxq/n6pqPOGbK2e37IvjZHGwb+IbjU0wzmVHgrnUr3q9L4mSIlmPpUds
         OM0Zae7dmAyApT756e2iEMF0imuIJJdlCJj0Bsz25GG8jclUgJZaUHs2JBvd224yClZG
         lJ6+ozzZMwjeT8y3MUp9RSbW6bZUsHkCc3FbIdX7fx8DKUJZt9TsHhvcnR6bhHusaZWT
         s8GA==
X-Forwarded-Encrypted: i=1; AL+hErHWUUSCMVdCKOSWG8iIPrVbJLY19MGmM+T2prsS6xaQdpEFBuAiNgb9u7Jq04SR8d/Q2GnGGDzKIUGH+WJE@vger.kernel.org
X-Gm-Message-State: AB4q+uHujeF5C7yDME3nnTDRaNh2h3BHn/HS3YprHVn1FO7VHplGR2s7
	zFmcnHTYIEEHHckVIgFi3Pyh4aJUYb3vJY4D4mycVz5pCxvIsrwzUx3OgJVeITnffT4zyE0H078
	pDcFLV+13bgXTvg==
X-Received: from qvbre18.prod.google.com ([2002:a05:6214:5e12:b0:921:26ff:214c])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:2b82:b0:921:8919:8cd6 with SMTP id 6a1803df08f44-921e244f479mr59608816d6.11.1796427759457;
 Fri, 04 Dec 2026 15:42:39 -0800 (PST)
Date: Fri,  4 Dec 2026 18:42:38 -0500
In-Reply-To: <20261111160814.21326-14-mwen@igalia.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com> <20261111160814.21326-14-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204234238.2132948-1-gildekel@google.com>
Subject: Re: [PATCH v5 13/15] drm/amd/display: allow individual colorop changes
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

Caveat: I am not involved with AMD and have not compiled or tested this.
I read through it because we hit the same committed-state fallback
pattern on i915, so take these as inspection-only observations that
might be worth double-checking.

> +	colorop_state = drm_atomic_get_new_colorop_state(state, colorop);
>  	if (!colorop_state)
> -		return -EINVAL;
> +		colorop_state = colorop->state;
>  
>  	return __set_colorop_in_tf_1d_curve(dc_plane_state, colorop_state);

Every other refactored helper in this patch validates colorop->type and
returns -EINVAL on mismatch, except __set_dm_plane_colorop_degamma(),
which dropped its previous BIT(curve_1d_type) &
amdgpu_dm_supported_degam_tfs check without adding an explicit
`colorop->type != DRM_COLOROP_1D_CURVE` check.

Also, since this pattern appears nine times across 05/15 and 13/15 (and
i915 and vkms need the exact same lookup), would it make sense to pull a
shared lock-asserting drm_atomic_get_new_or_current_colorop_state()
helper into this series?

> +	drm_dbg(dev, "3x4 matrix colorop with ID: %d\n", colorop->base.id);
> +	blob = colorop_state->data;
> +	if (blob->length == sizeof(struct drm_color_ctm_3x4)) {

This relies on 08/15 rejecting NULL blobs in drm_atomic_check_only(). A
defensive `if (!blob) return -EINVAL;` might be worth adding in case a
direct KUnit caller invokes this without going through core atomic
check.

Assisted-by: Gemini
Assisted-by: Claude:claude-fable-5.2

Thanks,
Gil
