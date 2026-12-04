Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427756;
	b=D3RJHtkXWSKCKySxbc8zqACW5eC5bYPXXeRq96dfsdtskvg3d33AKnUC3YUox2Lxqald
	 FCCVSHmHK9J0pZm5NgZIeHGJWj+0wNMmRt0buOHJsppYjypnFGJeJjLhD2DfGMZnZC4rW
	 S/LBnnFdeDHiQ7+cosfClyuyXuyFw6eqoWgMjnxdaGpaaC5CJly5uDZO4Xcf9Jijs53QC
	 vWcbi4yXN4iX5g+ccpcRe/Pv8PiNNdQnmmagfAHP21k1z4lzgz6t/EKpxMHz3Vq77t6HT
	 WF5s5PkrKlbSapCHtApeennxQfwIpvvQkdMRlb82nGChj5VHSWoIvy3VqMM9dJ4Keww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YitcLbx/Y1bv7B6x3KinwPyxxl7ultKxWoaN7oUj6os=;
	b=Pz9dnQf+ZK0Rk2xMQNXZ8l2aDRxdVPBM3mO3piuP8i/xHNx+KdZXf2PfWB3oibhIOsbr
	 ktVF199LgLr0mZpvtM1+IrvACzfvKuVb+R4rKxhBfxrgSwgcjjT1Pd6P27G8FNX0RL3Yi
	 0HObaIuF95cE5TS8a0VMTg3hDaEYHtcrnyF70JbfVVkrsR/t290WTrXNGFFoM8uwN1Ukk
	 341KfkNj37XMRzkt568TmMg3dCv7XbeInLIykbuKqk+u67/nFk0oydiZeNm1K0jZarQaU
	 IJZ+niS+QDWc3pXA7dVCZJ6P9hrNN+RN030uuzMmTbzFx2u0EPWWZdQ7vQTtd4iRJqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QgXzKNDY;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625AF606A333
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625AF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QgXzKNDY
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92135a58c91so39958776d6.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 15:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796427755; x=1797032555; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YitcLbx/Y1bv7B6x3KinwPyxxl7ultKxWoaN7oUj6os=;
        b=QgXzKNDY7FcrPhQwLt0DZqE6nWJAo8FJDcERyCgg02f5ReP0cXurPMYA1Qt0YHf5hq
         P97g06ceHlnPXe5FGGsyi1x4KT4bJUHKgCL46ff3fMqwtzAj2BkOetlSMGZIVGfpxS4W
         q3urMbh6Hw0tFUHkOf6KLr5796XyUYn3ae3C6IArOyt3Ea1tuEZ868qjoyRCv5vAouET
         NRb5aSdJqhCrXjBhmAvhNFxbqZadxdTZjgM2N95M6KBIA1RVivpEe8Dm6+JvJY4qEdlW
         8778vR2lddgi1Nmbf1FgKBWAgKeDVcPlK5I65YbpPL55S43eVotncOUUrmkRgaQ9Ng1z
         q47w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427755; x=1797032555;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YitcLbx/Y1bv7B6x3KinwPyxxl7ultKxWoaN7oUj6os=;
        b=LD9kEKcoxU1nMBdO6acaWzMeWVx46cifspW/Jz20tcWAGsHF1aP6W5ds/mCUMiQ2S/
         kEuvRfvxcZiX+ITmuRipNZjnOZwkedwQFVFMwbfBb482Y78dhNJnKv3Ej50ysuVxRvA8
         +kFyzs/8caKBAqy//aAPjXVLcBIKWYAkIub5XyFzFi4ps6ChScHsPNNdKL7cfWv5TNDN
         bD96zDoA3Okub+gfihrC2HEgqB27mlWFMuhXJDPC+oMP6O8kKA0KnyKY/EWSgADoDK0x
         at336vb1f3fbH/3v2tgNcn4Tz7+B5Xz3f9B7ILpT1CEKIeWeGaWQUrJrPqmE0phlxnqW
         iQJA==
X-Forwarded-Encrypted: i=1; AL+hErETmjyg+CLNruIkoSDJ7xw7VMJgPhV1mZ/LdK/x188rrW0OcSwC1C9qvedZN0HlPS7Wcitb87rNDKFJr9oi@vger.kernel.org
X-Gm-Message-State: AB4q+uFK/HfD1FXY9cP+Y7B4RN2ox/xYuKNKNnPe6JDy1HxtQIM23DBu
	q6Q76RkwMJMKoYi3+pT2UHAmTaKrfDguWQFNZvNHl5+R/5kD+QF4yT2N++AMoPKz4i68/TBG3r3
	269Y8KF9HYajFAg==
X-Received: from qvxr3.prod.google.com ([2002:ad4:5763:0:b0:921:d55d:e3d3])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:ad4:5ece:0:b0:921:d5e3:9c29 with SMTP id 6a1803df08f44-921e245b2b5mr60339966d6.23.1796427755080;
 Fri, 04 Dec 2026 15:42:35 -0800 (PST)
Date: Fri,  4 Dec 2026 18:42:34 -0500
In-Reply-To: <20261111160814.21326-8-mwen@igalia.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com> <20261111160814.21326-8-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204234234.2131912-1-gildekel@google.com>
Subject: Re: [PATCH v5 07/15] drm/atomic: duplicate state of all colorops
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

Checked this against i915/xe suspend/resume paths
(__intel_display_driver_pm_suspend() / intel_display_reset_prepare()).
This helps i915/xe as well, since drm_mode_config_reset() resets all
colorops on resume while i915/xe planes keep their color_pipeline, with
no regressions or blob ref leaks spotted.

> Depends on skipping drm_atomic_colorop_check() for duplicated state
> done in previous commit.

Note on Sashiko's suggestion to add a Fixes tag for the earlier colorop
duplication patch [1]: if tagged for stable, this depends on 06/15's
state->duplicated skip (and by inspection likely 05/15 on AMD as well,
though I have not tested AMD).

[1] https://lore.kernel.org/dri-devel/20260318163629.300627-1-mwen@igalia.com/

Assisted-by: Gemini
Assisted-by: Claude:claude-fable-5.2
Reviewed-by: Gil Dekel <gildekel@google.com>

Thanks,
Gil
