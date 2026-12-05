Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796439561;
	b=x3u3ZcTNLDEBnGDz4Q3qtjQTd9BmbtVOzUvI/gCT3yykiZCC4V8e7SLofHFYTFtGxxg7
	 zmAwrlb4rX65+l2GdVd6h+iS+sZmab2ihqGDhyTRbxHBCxzXgYOm0A0vwRcBpM6fbOLgT
	 Ix1JFBHeDMFIR8cTD3BrhTAdS6SZ+DbfdIISwA8tg9VKuUAmUPt2PE0yNBxaOMLywfLjh
	 MpnohdJWr7+p71Z5mwrozkc+evKFf2fjtJaUI4Hp09/2KIQk/W1orrqtkkPIigj2hi4Hc
	 rzQB6QGXaGgKiePDkXjlITjVr9kABObn5AbHvB+HK17x1A7z6cTcOT6O6YWJgjaHF4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lRRj/cQF0fzZCj7nV42CwgTkajGnUcGxi/THqPrb9U4=;
	b=tBCwbZ/Z9C7TOxMZ2k9pydGBJiOH6hR+Dk4pb7gPK4/U6oHq0rZ2vvtk4WITkKlJOIcl
	 yOmsu7VTFu7bTYVE/29PYNX2O1+GJN9wB6h9yykcmguXtZLRQ9aqqVcDV+mFdlZzYN3t4
	 2CmjMpNiiF61IILnuWIzFgflKTAzmpG23jQK6lBrx7xJvmAwJcTe4VAF9k3fFKyosbOnz
	 oMfkiCPRV4EiylMpIiKOROiA6/oSR3TxhgKDD4sO6WaWUoM/57ISoYnvQ3QVCODB3XJGX
	 KdwInIZOmdaUGuozYAbVUF5TnM7vqKTY+CzItuSB8s9SH/kIqIoi3nObL10h/iGF0tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pvmajK2l;
	arc=none smtp.remote-ip=74.125.224.70
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E61606A336
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 02:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E61606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pvmajK2l
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67bec5d62ebso2658518d50.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 18:59:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796439560; x=1797044360; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lRRj/cQF0fzZCj7nV42CwgTkajGnUcGxi/THqPrb9U4=;
        b=pvmajK2lelBjtIFMFj6Ttde8Q7JkFEb4p1OpXpv8xqOkonHdxUQVLhZwZvg7mSCwry
         wTmADyWaC20O3BJdKOfAxeavDFb5Bj11sDGI95c1Xl2ZDF137ilvWkG7b1LtbHqP1Cl9
         pd9gsA/RIDJH7mwy8R71GlIWW094Vk/sBfwezA0UdZnlN953jOvr01M8yfoO+k6qpYUq
         96mrwQ/j2RcETaezklpvisFRz5xvO7HF1I12qwMo72ntwzgAv/shh5k2a3tOtrDu7rYq
         S3GnZwxD3tq4ur0oVYN2jy37CF9MElgvjtbung8gTYdD4Wqvj6zbnP/xlx8Q2lOdAkqI
         OnqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796439560; x=1797044360;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lRRj/cQF0fzZCj7nV42CwgTkajGnUcGxi/THqPrb9U4=;
        b=m8qETKkiKm+1jEicRpO8HVVsQAacaWKWbcYJhfRoW31efn16uaGX6n/W14kEHT7hoz
         1gQM+eRbXBEXi7oht/jJBn4whWV9y6V02aGtYxenD/pLkkPh0K8ArYSzyX0JMJvuRI+n
         FFSF0tkvsMN/BAZr202iTOQmYlxEYB/OfqwD5NxyeP5MRowFXyZjw4P9RsIODtShA/91
         5k15giqxRwwh4YAse/ISSNlK7OtSex6tX1o+XzpehVU2abbyn50wKTeC6ntoecRO8yyf
         bV8grk35Qo9JKgTgxFXp3NCAybaGU8/S5hc34wSpriE+iqW6/qXEGGhlk1/6MdWGSq/8
         yn0g==
X-Forwarded-Encrypted: i=1; AL+hErFUi/SxXF2AIQgbwCh5IE1NfLk/eVWa29yqiojTFWr+RNFUfqkYlX32I/Qkq6fPoIf6TXMpe7AURHeHb4qo@vger.kernel.org
X-Gm-Message-State: AB4q+uHWfOofgw6lEWI+bZHwhpKfjECqnGtJYX7J+k9lsatNT++l3idW
	8pRsZ8utUkV25UEkrNVnCu3WdB/0YdsbBzcAhvWmo9yFi+u+i9VzD/mVPhG3sbEprAjItGD9Wuk
	aMgG9YOLTFSkOzg==
X-Received: from yxn17.prod.google.com ([2002:a05:690e:91:b0:67b:ebbb:a796])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:134a:b0:67d:c046:4f80 with SMTP id 956f58d0204a3-67f6ec4adb7mr2094903d50.17.1796439560409;
 Fri, 04 Dec 2026 18:59:20 -0800 (PST)
Date: Fri,  4 Dec 2026 21:59:19 -0500
In-Reply-To: <20261111160814.21326-1-mwen@igalia.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205025919.4072537-1-gildekel@google.com>
Subject: Re: [PATCH v5 00/15] drm/atomic: only add states of active or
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

Follow-up from hardware testing of the DRM core patches in this series
(03, 06, 07, 08, 14) backported onto a 6.18-based kernel on Intel
Panther Lake (xe / i915 display, eDP + 2x DP; AMD patches not tested):

- IGT: kms_colorop (check-plane-colorop-ids passes; plane subtests skip
  without writeback), kms_color (degamma, gamma, ctm, deep-color), and
  kms_vrr (flipline) all pass with zero regressions and zero kernel
  warnings or FIFO underruns.
- Direct DRM atomic + Pipe-CRC checks (3x4 CTM on primary plane):
  * 03/15: DPMS off/on modeset (ACTIVE=0 -> 1) preserves the active
    pipeline CTM on both stock upstream i915 and with committed-state
    fallback.
  * 06/15: mutating an inactive colorop (COLOR_PIPELINE=0) returns
    -EINVAL; clearing colorops (BYPASS=1, DATA=0) in the same commit
    that deactivates P1 -> 0 succeeds, while repeating those same
    no-op writes when already 0 -> 0 (or writing BYPASS=1 on an
    already-bypassed inactive colorop) returns -EINVAL, matching the
    question raised on 06/15.
  * 08/15: BYPASS=0 + DATA=0 returns -EINVAL and reproduces the double
    debug log noted on 08/15 ("enabled without a DATA blob" followed by
    "isn't in an active color pipeline.").
- i915/xe note (Chaitanya, Uma): no regressions on stock upstream i915.
  As expected, stock i915 still clears plane_state->hw on normal
  FB_ID-only flips and does not reload persisted colorop state on
  0 -> P1 re-selects until i915 adds the committed-state fallback
  counterpart to 13/15; with that i915 fallback applied locally, flip
  persistence, P1 -> 0 disable, 0 -> P1 re-select, and post-DPMS
  re-select all match expected CRCs.
- Internal Googlebook display/color, compositor, and HAL test suites
  also passed with zero commit failures.

Holding off on Tested-by tags for now while the 06/15 and 08/15 items
are settled (and since the AMD patches were not tested); happy to
re-test and add Tested-by on the DRM core patches in v6.

Assisted-by: Gemini

Thanks,
Gil
