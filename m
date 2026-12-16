Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442445;
	b=ToDCvf5o/JNW7OJZeoef8EB2wlTrsJ8PTnmlV3WKSQgePClb2aOqHn5d6yi4+W1r0Lbq
	 46QvKW4OqwX3lHTp32c0QqKZG4PWfGeYZRHLJYJK2s/I0Ib3ZhJaQDgCqoI9syC4FEgdK
	 s2udVrd+qWZifcmMW7lJkda0+WIIM0uU3e/n9e11rkygtV4PA0TFnBXUsx9GIhc/6ySiT
	 pqZeS/NIMFsezO+fCinNaUkZt1zRFKvXmwz5cquYyLRQUZg7uv5WLP2WVfItpWcADA5Qa
	 WU643ONgaL+/Fbmwb48zC/RnjPKXFXXUq76DtBrYIX7EXLTNCAaBf/wJ2NFkCwY9l4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=CMWPvF05sggkQXn0g1hMi4Io1MdD+uptbJmEQLyQxFk=;
	b=e34mbGuXyo0N/PqJBUfbNGBMFNOjdmaAaX9uvpM3I1LjxX8WtoZMm44sA3HSiGGT+NIR
	 ik1GgcYX+OfP85NsGKimIjckCdOGF1TqNqj2iUOsb65Jb5xO9r/NkDW4F3tfvsMNE5zRr
	 lvXsrpf7vmeVb0ho8pTKycz684Dkw4J2Y1Tb8Mcq5XjE1AHVSj8qynyPeChYkVilMuC/x
	 M32W7/zjXHjxBMdUUTZCggKw6mfNFqliy2XIZPbO8kZZvvN2CjrZEVNQx/08XBW8XINmD
	 /JrTfC7GIUHPKlEsi1Vsq1IamHieQPQqp22LhPT7CFRJn31LEzBXPnKh6OhQOjP3RfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCtQ4vyq;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F9EB606A680
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F9EB606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DCtQ4vyq
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-920fa86531fso1867446d6.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442444; x=1798047244; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMWPvF05sggkQXn0g1hMi4Io1MdD+uptbJmEQLyQxFk=;
        b=DCtQ4vyqrnlHA3ng/5RP1BsXnezNuH948V9ZSIc0WHt9Pn4O6bpF/PWwhuqzK3XTMb
         NtEJYScTkZzhUkZyd7594ysvFVyBdwiniRmYUa5dUQb6DFveKRmbrYwRftGHfgxWiSxM
         FrVJKxgFuVg88+Ue4WJUuqPrscXLUjDeQ/7eQqW9QqS0wN8wLuO3e5Jx3pVTWUkyrAc2
         qRutjgo9Di+Ji+BT7C6SGYtlpDXkXduGZmTyll+tBDD7PUHexaOIDyf00Twm6gMHMHhu
         VXxm4ICHhcIK/odbXhLmkIDI1PTWfgTVcNlx0zcrkospGwSN0suybayqel2p6TTC3Mt6
         JJaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442444; x=1798047244;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CMWPvF05sggkQXn0g1hMi4Io1MdD+uptbJmEQLyQxFk=;
        b=xwgV7w2zcPR/H2jeXqzSAocALaheS0zF1euv8Wbkb1DRl50HjSyCv/IHN/Ickz/1nc
         hkToIoW/YEbIaCf4wWqrseQW484swmGKhocuxQgjAexk+ppUIalgXXTmb/P7XkqsJJSJ
         rxWtcfrzX8UdVRqdXQhKMHf2uogdwuRmcU1m0RfjkTUmKgwEB5D1dIzxDATaREdM0Ns+
         WuXIsFUUD5cQ03yTBdqJFW5+qPqNQwYZFKGAup6v4fsWeDxrN4ueLuLHyV1Ye/qm8UDn
         WgRnH4HoDhDazLIT8gidTNT3AeyO6W8J6Gadp4zbx3CgVQG7XrrXKe5xYUeiy5Qi1RuV
         Cxew==
X-Gm-Message-State: AB4q+uFYRc93+Q6UX8e1QGKRLS/uqyniIt70KnUdnkP4+9RnuMp2NC3Q
	PlvYx/ml6PWOr/8TIVXC3FEZocWBU+K0tI/S3d+N73W3rQd4LWuUUKr6
X-Gm-Gg: AZFdTZdoF82HWSRbPDeoasXzWH5icVfGRVq84KQGfy9KijjTI7EhvfZWEEiyEiyPP1N
	eKLHBlnWSx9N1SS+OSAQXHm2vFLiSM623sAfmLPfgIhE62662iC0taXbfBERcQabRgXwMYcgSp6
	p1JoFH359Ju1ZqomBV2m5w11PpQVVfo7yafXLLC+Njcg9Q4dGdH+bep7q3RmueR3iB7brH6oY9f
	XWIGOM2UwQxqUicgPTpyolgwXB2mLVoIht9vvk8jmwN9YtEolwqgtld1CQ4vebmHlucoMio67EM
	Dnc2ehYX3hIlamwbtwL8CeT++dh5XcRWAWe0m272V3436KI14WRFgfk3Dn/JSsasNde0qq/ISKH
	JcehWnmr6vXkfyhRFD0G+WCGpYiIcYQHpR54t0cm/1PUg2EMU+o5Pa9zss+L7NbjFn2Dsjs85s+
	kuvDXDuFusKCwu7ToSBWHZqn8J4xIjo7MmsArmTl/FPqGbGnZrrlCKUrYD9EVGZOUi3tSW8HF0C
	Z70a2qO89jB89F0KORHENrMAxbzbZTbdvGqNmX/yZQykr5Qlr0UCZoJ1nkvUceEOKhm5M4JuHd6
	fVcGffKaXV9WFIxta6Vi16on5hmpoaLjErWWXiRFnwcKCkl7F83fwTkW3QXWGkvCLuJJ5IbX9WK
	NjIZIPp/jcw==
X-Received: by 2002:a05:6214:2502:b0:921:e1b1:77cb with SMTP id 6a1803df08f44-924352a6ce0mr75633746d6.0.1797442444356;
        Wed, 16 Dec 2026 09:34:04 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d1b4bsm23142926d6.14.2026.12.16.09.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:34:04 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 12:32:52 -0500
Subject: [PATCH 2/2] drm/msm: Add MSM_PARAM_GMEM_BASE_V2
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v1-2-cbbab670f691@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v1-0-cbbab670f691@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Connor Abbott <cwabbott0@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442441; l=2316;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=A0r5g6Nl8xweW4/hLSLAyRfhNCvtGMTFB2Nzf3xzQtY=;
 b=8bLuoqEEWau5NRaaTR5mKS8EVH/E58Pun5jMhxGApNe2DzxcFFa7fUU8BKEMSD8JjXmr9nRTz
 2Q0XrOTbFHZDqrXuBYd0+eWhXxJoqvA4aOL0E6Ns4QF2l+A9BfVdJXN
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=

We can't fix the existing MSM_PARAM_GMEM_BASE since old userspace
accidentally relies on us returning the wrong value on some a7xx GPUs.
Instead we have to create a new parameter and migrate everything over to
it. However we can fix MSM_PARAM_GMEM_BASE to use the single source of
truth for GPUs where Mesa doesn't rely on it being broken.

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 14 ++++++++++++--
 include/uapi/drm/msm_drm.h              |  1 +
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index 2c0f4d4dad91..c0cda17d9e2f 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -383,13 +383,23 @@ int adreno_get_param(struct msm_gpu *gpu, struct msm_context *ctx,
 		*value = adreno_gpu->gmem;
 		return 0;
 	case MSM_PARAM_GMEM_BASE:
+		/*
+		 * This is wrong! However it is kept for backwards
+		 * compatibility with (broken) old userspace. Older Mesa relies
+		 * on this being 0 for ADRENO_6XX_GEN3 up to A7xx, but the
+		 * actual value is non-zero for some A7xx. It still relies on
+		 * it being correct up on A6XX_GEN1 through A6XX_GEN2, so still
+		 * return the correct value there.
+		 */
 		if (adreno_gpu->info->family >= ADRENO_8XX_GEN1)
-			*value = SZ_64M;
+			*value = adreno_gpu->gmem_base;
 		else if (adreno_gpu->info->family >= ADRENO_6XX_GEN3)
 			*value = 0;
 		else
-			*value = 0x100000;
+			*value = adreno_gpu->gmem_base;
 		return 0;
+	case MSM_PARAM_GMEM_BASE_V2:
+		*value = adreno_gpu->gmem_base;
 	case MSM_PARAM_CHIP_ID:
 		*value = adreno_gpu->chip_id;
 		if (!adreno_gpu->info->revn)
diff --git a/include/uapi/drm/msm_drm.h b/include/uapi/drm/msm_drm.h
index 3d363f12f66a..d48db0f5085b 100644
--- a/include/uapi/drm/msm_drm.h
+++ b/include/uapi/drm/msm_drm.h
@@ -118,6 +118,7 @@ struct drm_msm_timespec {
  */
 #define MSM_PARAM_EN_VM_BIND 0x16  /* WO, once */
 #define MSM_PARAM_AQE	     0x17  /* RO */
+#define MSM_PARAM_GMEM_BASE_V2 0x18 /* RO */
 
 /* For backwards compat.  The original support for preemption was based on
  * a single ring per priority level so # of priority levels equals the #

-- 
2.55.0

