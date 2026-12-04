Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427759;
	b=QmnSqaQs4F9l1kYoyKPngXY2NqC1gvKSG3nAfmdMqOJQ1Trbv/N1OUAi/lTmYgFkPEVk
	 fRvUY5Lh3Yh4b+QhBZRsn1HThzP6+wOTBhNFWSfaqGVdtBb+QDzf2C2LYnxqtjdHI9er4
	 L1l0Foe5WYQyLLcCzlcJmrdnHJVV7cQC6aU8mnapiaFz0H3IYKt6g/DmR9cblYAzoIpon
	 8wpP4a3RJMTrztV68a2uO1tXmgbXFf029Sk1BxGRLvg6OA9cE+0rsVmV8dpWnoEw0AcqM
	 ADAo8UaTqjRA/LTJ21ejYP1jOYFC2cyzjbLS1OLujbfPt6Df6gTPalk2JmUadGntXKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=AXRVNYfdG35mc4Rn5rkS3g0cVK4tQHsaGOKMU8rUJ5A=;
	b=m/w9Bvy8Co3VBloHD9iuB3cfFZSaC20/tx9WsSdJJLdzKDOkT1sxhmYAYwRjGJ12Yf8c
	 EX6mMkgqzkuaVz+Cen5T+3jznrmaWn4F/y46vb3Hg4klSPkGGZG7tABp/GA3X6fQTta7w
	 xaLS1JVThTEoE3yY65TIjiFzFuftEATCt/O8xiHm9bUV0c3W3m+vj4FR1f/M88RZMitdi
	 8TT4Iq+wnC0NxwKc8ei2d6G1e/Pc+cV8U6OJE9ueOVBjkX/+YHqpdmFrgplneFxGx1Zy+
	 1V3gyzrQdODmDi8Icbxxgrx2e5dIw2If7Hnl+LsUFs+AjtFy0K0BVLIul8r3R4JZfXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NNg2qAY0;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2082A606A333
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 23:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2082A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--gildekel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NNg2qAY0
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94961511b61so236192285a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 15:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796427758; x=1797032558; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXRVNYfdG35mc4Rn5rkS3g0cVK4tQHsaGOKMU8rUJ5A=;
        b=NNg2qAY0OGuEwnXhQqSWUNHVNDEMJ+aXqOJO+MDmOYKd2K1c2lxWoDL19kxAyqCpMd
         rXX1xZnvIJFHEgNRE/gkhapKDZEBeQ22Qr4BJDxBn6Jw//B6b+W38y4rloX+lb8WrE1b
         uPZTv8BlIlnLVmGwcc/hmaTYvdKOI9U8beHYfhPXgshYAC2M5m+aMU/TubGgXx0vfFmP
         JSDhrs78WBkF9RxYmGK4Wz+6uVmdVqK+A6FTd0JEHTMH8AlavGRm6bO293TQglgmkU+L
         VV0vRteyYRE79WrbJFCXKftq3B0zHQrbjxTxVNIWBSD3Y6g6wFtn4PUDs3/ZVhpYmnG4
         n42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796427758; x=1797032558;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AXRVNYfdG35mc4Rn5rkS3g0cVK4tQHsaGOKMU8rUJ5A=;
        b=sfg1UrpY5+VIapr0bww18ZO1gaikNdNp0YHg2kDbdf0G1PvmoZwPF9qQVJxYCa/N5h
         U2uhs/oenkqPBqhnHuPSY3ZIiEL+Td5C52PQEu1StW1moOKg9YwY4HgpwBX2Nk9KbaFl
         Cosj9ITxqg3bwB/CAVkclGUGwOXt/WXFK3LBLitZvTv1dNH4e/tecy4q8ZQzQceJ+kCU
         mAhg+0H1Rs+1Syd+jpo7KHNbgRwGskXr0xs8pk0tecPPhx+mGMxJfi34SDSmSQQwCXiQ
         N34IAcNoL12becluG3XeeUFh/lKkJnTcAMvDN9cQ9TqZ5Ob4NVc+yHW4xvNUnj8wkOMw
         GRcw==
X-Forwarded-Encrypted: i=1; AL+hErGtX+vbd4AJIgT2Fk98xJEoY3l/vXTJ2aOmgGcbaZuICkY+rlemrxyRJ+Y57F9IzZ0oqr452K7i/wxFdnJU@vger.kernel.org
X-Gm-Message-State: APuU4Z/Roh/nf8zGe2a6s5vAfnXGyyp+H5Q92Vb5o8eRXs1aMgSq4thc
	GjoDwgalSdEbKB/jSLaK08S2UKIEc/EzlHq8E42ELq0uThtbBdGZXKjeOZR8eGwf8dleYUdWrj0
	YgGwyxmXanOx0YA==
X-Received: from qkbd20.prod.google.com ([2002:a05:620a:31f4:b0:93f:2a4f:d0f6])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:480b:b0:949:ba11:9612 with SMTP id af79cd13be357-94a82df42dcmr620368985a.69.1796427757992;
 Fri, 04 Dec 2026 15:42:37 -0800 (PST)
Date: Fri,  4 Dec 2026 18:42:37 -0500
In-Reply-To: <20261111160814.21326-15-mwen@igalia.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261111160814.21326-1-mwen@igalia.com> <20261111160814.21326-15-mwen@igalia.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204234237.2132669-1-gildekel@google.com>
Subject: Re: [PATCH v5 14/15] drm/atomic: make drm_atomic_add_affected_colorops()
 static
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

Verified there are no remaining callers in i915, xe, vkms, or KUnit
after 13/15. One tiny commit-message typo inline.

> After refactoring the AMD colorop state lifetime,
> drm_atomic_add_affected_colorops() is no longer used anywhere but
> drm_atomic_duplicate_state. Move this helper to drm_atomic_helper.c,

Nit: drm_atomic_duplicate_state -> drm_atomic_helper_duplicate_state().

With that fixed:

Assisted-by: Gemini
Assisted-by: Claude:claude-fable-5.2
Reviewed-by: Gil Dekel <gildekel@google.com>

Thanks,
Gil
