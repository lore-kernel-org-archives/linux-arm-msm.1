Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455588;
	b=nlQEk+HKWTbKBqrhDV6pBFxkzd0rQDNlJW2MXjgi7TeLOg/zix0d/ulhcsF66EiaIO2h
	 qSkA+l8Dx5djggJ8PJOHH5CEjlTJPWioeRm3UKvBa1D2HEzFuZq9QsyfOh4DGexRPfBiJ
	 yrhAQfXOCJXHPS2avRjebSq3XsIQV0eDeOj0UTe8Oj1UKvIKSz4nF5Kn8BHL7gLPloNsY
	 CQbGyT9D9rrSqF+Yz4OT19OVa6Yp/UYimFwx0+cvy4Sl8LPEMfKoJYIITAuwG9OfTjxr4
	 VH1Y9hBCOyBKqyvXBfbxTTuT0/7D2KrGYxP5j2ERbEPaFM/WrnqXRgLV8vt5m9/k5+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=1oKCrbW3GrXbKs2/FECBimS5rfduSA4h4Kiz9mo6tb0=;
	b=ODA4QHqXqhD+HK1tsVRpQIJQmYMl87B3Juy77s5xYfG9ibKVypjT+H8OFaqs4joBjV28
	 FU37TuD9gSuig9ltceV74EMmjrcwTCAAdnnLnjt/bSxwJUAISRfqVi5SANWEwg3rwwezT
	 aym5nblfr5Te9wIO4EmUfSn7NH33IxHcY30pX8SJ4FQq4XvNjsYOJsJ32C6leSG/Jdu0/
	 DgXI/+QeXUTP2hW5MVgxcQcAg0DAjkhzpxKaoPIZD9zmHKOP+eCnZ0sk3X7hPkrMkLFMw
	 F5VCkDyukRCPijMoVpRitNyMMwczGgHS3+AwH4KEEuQrRKEKtUsx9QIH/nxuA8iiY9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYv2wevW;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C20606A337
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 21:13:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89C20606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYv2wevW
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-939a5f8d16aso1703185a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:13:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455586; x=1798060386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1oKCrbW3GrXbKs2/FECBimS5rfduSA4h4Kiz9mo6tb0=;
        b=hYv2wevWLZbqjQ4D39IZzksf9QQx7OvX12LiH/RGUEInJPF6oE8vnjquOFmIveci2S
         7cKCQNzE3NHW8ICW7qYS/5MIBr1hMsi7osKqxo57kcVGam5vtoartqbb7/NAAmpSdz8x
         REmcnhmfaAl4I0cvJwF9BglXhXdnX/NOrzrgSYKJLUCOalstQ2WezfU4ernJ7+Isxcx/
         uXQLfQ32xu2+OgBqAeV2jUE4cALlT5uxNnvSSP3WDyXseF9d+lXnKSXUWzqx7xAlyEj4
         agW8S51RtXOflUXII+Oq8n7Fcm1GLvM1yEweDvoT5nVRi0oDoVaKvq7iDksaUnJAknW8
         /YIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455586; x=1798060386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1oKCrbW3GrXbKs2/FECBimS5rfduSA4h4Kiz9mo6tb0=;
        b=FSAsYUAOW5oLH1US41YIDWyWfIQ7L7qH0nRuhTaQ3hPPWkFrZ+vxFT8OXmsT2AVbHh
         mph/G8335VF/i0pAjlw2r5FiBwxPBLsH/vkTJvJt2QX9XtdebWJXKbUqWsECp9MkDO+w
         Jf6S3/lZ/odnvy0SjP30e3jvxya+nrKV4pgnoVFe0MVTWxcqI4RSGlfw3Q1FX2N+qj7A
         MqkiX8y/q5UDhKjAEwIVqudYvNZVpq9BDNr3b3uQ6G0vAv2DIBvlPjH3mCVwRek9TWxD
         PR9mPI1aPEVoz3cUfN2kPOgx52k5d0nSlKfOufl2dRkKjii8EpnUvTv9nTj8NECQorXQ
         hlYA==
X-Gm-Message-State: AB4q+uFqzKaIv9bPa+erbZpiGtCXnY/zZ/IZDX4AIoBYkjJ6GZt24A06
	AnFnv/Qtvx92SZXAa5c43U2eVXvn9ruSxIy2o6IiTT3IjN+CCrYyYfJO
X-Gm-Gg: AZFdTZc7LiEydgcryKfxQ6A6HlpGgJziJJkAUi9nG6hKS5zgDrIAKM3VXEn42qQTDpx
	pW19Gvhwe5RC3LPaKQGw+Z+5cqcb4IX1xHSNti6e6sOJNlOw5dkaeE9+Gtb/zNt5jdA+BsEx/41
	KBMdZGxi913ssA+837DzokOE/ESdVQfOd96qa/zO7D7APumXXulJk+JGY494B1B1LgVsSn0pVeQ
	bUtOJSEZwLgL8n4JzgP5h1KBg1DSTmgUF2Agb3RZic8KSLe+uBLc4TG1NZf9MK179ZfekZkG/Js
	GJLglM7ZI+BymUKYSrscWlqSvZ3xlx9LBatGLOsyn80GL5/cJsWax2konOBbjVF9LDtoELB8a2J
	3OvXEBnycWzyDhknitUeZv6lXPu4UTcmQLaO9CSHexx7RRzUIHifNWNpvvluwX7hks3aKd0fS+I
	90gk8Q1NHjWxpeNakaQsXqQlo0knAb29/IuQS746AII8bl5E8eaBCmebgJ8slkLUR/MHxQAxbmX
	+RolnklZYX0pklFCJpKpO5DHcMWvTm9qx5GbFqLTj36FLTRAnUQtwEBjFfiXSobrdQW/f1gZ03b
	3LGftPZXwWJUd/oG3g2F0da+Z9dEZEE8E4xd2oO+/LHLqtTNwslPb5BGHqQ7ir+nDq91Bza05B5
	HJ8pUgGcYwg==
X-Received: by 2002:a05:620a:2403:20b0:94b:7909:b201 with SMTP id af79cd13be357-94d49c05617mr635348085a.4.1797455586550;
        Wed, 16 Dec 2026 13:13:06 -0800 (PST)
Received: from [192.168.50.20] ([142.255.23.46])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3ea7f459sm265005285a.26.2026.12.16.13.13.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:13:06 -0800 (PST)
From: Connor Abbott <cwabbott0@gmail.com>
Date: Wed, 16 Dec 2026 16:11:47 -0500
Subject: [PATCH v3 2/2] drm/msm: Fix MSM_PARAM_GMEM_BASE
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
Message-Id: <20261216-b4-msm-gmem-base-a7xx-v3-2-757f87bba9c5@gmail.com>
References: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
In-Reply-To: <20261216-b4-msm-gmem-base-a7xx-v3-0-757f87bba9c5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797455583; l=2418;
 i=cwabbott0@gmail.com; s=20240426; h=from:subject:message-id;
 bh=KWxs3AW4eF87vMnVFcvlg2ClzwcegCpTfLQ6epiNGG0=;
 b=7kmku6O9sIZDsaNTkoR322sRZx6Ke8ZuWASl2EkviZx0rWDa6D+AQCZXMIgicC+cu45/VWgAl
 jMRTDNex6cdC8ijSNItWJIokETnDJnD60XvuJ1EkasxXBn9c0zZrTEj
X-Developer-Key: i=cwabbott0@gmail.com; a=ed25519;
 pk=dkpOeRSXLzVgqhy0Idr3nsBr4ranyERLMnoAgR4cHmY=

Use the single source of truth to set it correctly.

This changes the value for certain GPUs including all A7xx GPUs after
A740, and A702:

- For A740+, we used to return 0 and now we return 16MB.
- For A702, we used to return 1MB and now we return 0.

On A702, we were adding the offset of 1MB incorrectly, but it happened
to work. Correctly returning 0 shouldn't make anything worse.

On A740+, we are supposed to not include the GMEM base in textures that
read from GMEM, but Mesa accidentally does. However it just so happens
that the hardware ignores the high bits of the offset, so an offset of
16MB is large enough that it still works. Mesa will fix this, but we
won't break old Mesa in practice by returning the correct value.

We bump the version so that new Mesa will know to trust a new-enough
kernel. Eventually we can drop support for older kernels in Mesa and
drop the workaround code in Mesa.

Signed-off-by: Connor Abbott <cwabbott0@gmail.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.c | 7 +------
 drivers/gpu/drm/msm/msm_drv.c           | 3 ++-
 2 files changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.c b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
index 2c0f4d4dad91..7d424bafeb32 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.c
@@ -383,12 +383,7 @@ int adreno_get_param(struct msm_gpu *gpu, struct msm_context *ctx,
 		*value = adreno_gpu->gmem;
 		return 0;
 	case MSM_PARAM_GMEM_BASE:
-		if (adreno_gpu->info->family >= ADRENO_8XX_GEN1)
-			*value = SZ_64M;
-		else if (adreno_gpu->info->family >= ADRENO_6XX_GEN3)
-			*value = 0;
-		else
-			*value = 0x100000;
+		*value = adreno_gpu->gmem_base;
 		return 0;
 	case MSM_PARAM_CHIP_ID:
 		*value = adreno_gpu->chip_id;
diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5..083930a52a9a 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -42,9 +42,10 @@
  * - 1.11.0 - Add wait boost (MSM_WAIT_FENCE_BOOST, MSM_PREP_BOOST)
  * - 1.12.0 - Add MSM_INFO_SET_METADATA and MSM_INFO_GET_METADATA
  * - 1.13.0 - Add VM_BIND
+ * - 1.14.0 - Fix MSM_PARAM_GMEM_BASE
  */
 #define MSM_VERSION_MAJOR	1
-#define MSM_VERSION_MINOR	13
+#define MSM_VERSION_MINOR	14
 #define MSM_VERSION_PATCHLEVEL	0
 
 bool dumpstate;

-- 
2.55.0

