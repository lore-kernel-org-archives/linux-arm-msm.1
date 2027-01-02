Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798858531;
	b=qNqkRwBgoEVJPIf2ZClwUeguLxea1ZWhCQNcT8UtjFWvHbtcs5k+dAQ0MtIqvNS7s3Pt
	 RcoUPDI9xRGc0dMKxNL/ax69sgH0pkwhYRXcUOiKU14SVpHBfwCm48VQLXQaDsu0ifxsh
	 /04/R8ERUZXAYnp/cFv+/7klpNugPj8NF4gUFn/k9or7/pEZUcA4k8ZqVfQDq1H1Aptw8
	 HH5RGiiq6nyvULWD/0hH9YAj19OlgcL+9i8A6OZPsjuHbRffvVoyKjPzjl+m1injY4JL4
	 H7bSuUR56Pf8q1GBl2XulWyKqQQ3RUgWxsN0s4P4oWVEwMpaJLWfzwuEzdJ3hJK14Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858531;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ge+EcdTLM4mDreYoej7x3p7EKThIityq8Gb21+FK1Oc=;
	b=mayCEYDfNprOtT1w8r7uNfp/h5bgsY23D1f3ANAzpB08FAn5DFeU1rDSk95TlaK9BtJS
	 UW9YtDwsMLiZ/W9uwzttLJiOYMBwrdZLTpB9AV3Avl0A6hKvW2kvhS4SCqKhN408e5CGa
	 1vOKtN+/WLKfYcPABVX9+kThakZNi2GU2KDWAbUFYJbrUHzisI4W6LajU5Pa147tHHbMD
	 BE+5tEwucLBnDh1J3ZymTIcbmfffsTfm8fufdscleO6R0Hg/UejKx0OY7SroRlHi/BrLA
	 eGlJ6M73xcz/QFAveic0jlBH7RoulPMiMmht0w7N29j8tDiekz2don8cGBs1CcqOMtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDB0CKx4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B253F606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 02:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DDB0CKx4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798858531;
	b=FovTUiK+0mzuEMl9/K+rd9Cjox4zz7HuxD/jNp4HnG+r7ykzlm1/7hKpZoQFhU9obobJ
	 wU8CYEV1AzkVvdzWx6ck90rOHrSh0e5sFPjBRnNglf68iWt7zXM5zM08SXFcP4MifinEK
	 XTz7F53gZ7mP9ChfwK7KYjeDb/Ao+PpVfHLcm1WqougpU9X6d79rjCUq+twbggP8BJyKR
	 qSnm7BrXEGoSoYVc0gAqDGO4+aQ9nQTiS3t9W9XDy6y9r5lhy9cpie2QI91Gync9nl2SJ
	 ya54mDnNmNRmniXjAbj+1G/MyNql9qBoh9A8hoDvZiLsaeg/sPVwcAwGOO1wVCKYfXQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798858531;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ge+EcdTLM4mDreYoej7x3p7EKThIityq8Gb21+FK1Oc=;
	b=zqGN7JQGMj/QkKHcTJzyzj3GFQ9u+agyY7cKg3D/h/W2hMBdX9hIqZ3HHX6hrSMtt8ll
	 B0k/KYBVVlQNAoY9m3STIMtZYvwp03gmkOV+9WeQuxVQvzRyCaZU9MQMLbQxudQz/QdYW
	 Ws8+kvZyfO1jd0sGy0paUIRdPGRc2sFherS52q2HM0fQROnKFzcLHePpGDe01EMgb6cF2
	 uZHTQb/NKQWfoI9WmEjVG1+FrQz+mQAPAPBRrt/zAIJqT9Mn8Y4aPmyCPmT5IvaTvOtlw
	 ricKA6SLjuhBje/M5+NziDFv7WVT3N5mtFqaWBdrZ7LSWsSW3FhWJHaqa1e34Zj9uXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 25D8D1F000CA;
	Sat,  2 Jan 2027 02:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798858531;
	bh=Ge+EcdTLM4mDreYoej7x3p7EKThIityq8Gb21+FK1Oc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DDB0CKx4AlXVkHeYcIXg7U9DQYoFZcbccto1xfB6xN5Ouy1qXi3qZMtmVwNpThjwd
	 nHze1asQdwJTq5rPs+2N/Yr6ObGGTlG9a685T4V8Fj834on1h2bNuKD+/v24VN/K2t
	 RdB4S0HkaLSZWmKLo8dVJsvyLA0c9n1d8gKSGSHEytDykBSCa3l51KmjUMw88EKQ77
	 D+ugh3AR9H4SqkgUptNnSWPj9csOUgw3FvKLjL/Ft+NH2UE9R0UC+NV9rmOPP7ikf2
	 0uZ+PsGfgAE6K59QUyjwfS3ZYLyTYcPQhwb/24+xkdE59glJm7HqnRGkE4RV+jJz0H
	 xzFZ1iKCtlvkQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A4810593FB;
	Sat,  2 Jan 2027 02:55:30 +0000 (UTC)
From: Edward Jessen via B4 Relay <devnull+edwardjessen.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 20:55:31 -0600
Subject: [PATCH] drm/msm/a5xx: Program UCHE highest_bank_bit on Adreno 508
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
Message-Id: <20270101-a508-uche-hbb-v1-1-2811a0a50254@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAxA0atI1hNoI1XxKjKLtkYbFyqtiiDe3
 Y6zfIv/L0gchRO0xQWRD0myzBn6U4APdh4Zpc8GUlQrrTRaoxrcfWAMzqFpqCdb0mCogtyskQc
 531/3/TvtbmK//SZw3w9A25IQcQAAAA==
X-Change-ID: 20270101-a508-uche-hbb-582d2a32f526
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Edward Jessen <edwardjessen@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798858530; l=2259;
 i=edwardjessen@gmail.com; h=from:subject:message-id;
 bh=cW/YgKpQLi0qN+snI/I/9nrR1qD6ErpbqRxOEEkCXpA=;
 b=BjmByRFArLZ3CLxBiTlDrPmYRX+gZV5ks8QCQ8wOmansk+uHo39NQuTUaNkh+RclkVaWRuGMJ
 Qj9lo2zNy/yBgJPw9F0pBJrN3yWm6VqE7QEKfHgdU8IlBroQ8rJUMLR
X-Developer-Key: i=edwardjessen@gmail.com; a=ed25519;
 pk=i/CaLjB/3M5LmIrYjEEcl4NadtmQXb5CS2fgn8A5PkQ=
X-Endpoint-Received: by B4 Relay for edwardjessen@gmail.com/default with
 auth_id=2081
X-Original-From: Edward Jessen <edwardjessen@gmail.com>
Reply-To: edwardjessen@gmail.com
Content-Transfer-Encoding: 7bit

From: Edward Jessen <edwardjessen@gmail.com>

On Qualcomm SDM630 (Adreno 508 / A508), ubwc_config reports
highest_bank_bit = 14 (hbb = 1), which a5xx_hw_init() writes into
REG_A5XX_TPL1_MODE_CNTL and REG_A5XX_RB_MODE_CNTL.

However, Adreno 508 was omitted from the condition programming
REG_A5XX_UCHE_DBG_ECO_CNTL_2 (which listed only A509, A512, and A540),
leaving UCHE's bank-bit configuration mismatched against TPL1 and RB.
With Mesa Freedreno's TILE5_3 hardware texture macrotiling enabled, this
bank-swizzle mismatch corrupts 2D tiled textures (such as Wayland/Phosh
launcher icons).

Include adreno_is_a508() alongside A509, A512, and A540 when writing
REG_A5XX_UCHE_DBG_ECO_CNTL_2 so hardware macrotiling renders cleanly on
SDM630 / Adreno 508.

Fixes: 1d832ab30ce6 ("drm/msm/a5xx: Add support for Adreno 508, 509, 512 GPUs")
Signed-off-by: Edward Jessen <edwardjessen@gmail.com>
---
Tested on Motorola Moto X4 (XT1900-1, SDM630 / Adreno 508) with Mesa
Freedreno TILE5_3 hardware macrotiling enabled: eliminates 2D tiled
texture corruption in Wayland/Phosh.

Tool-Generated Content Disclosure: Patch analysis and commit message
drafted with assistance from Google Antigravity and reviewed,
hardware-tested, and signed off by Edward Jessen.
---
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 4af6501ef463..ae22d46171ad 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -840,8 +840,8 @@ static int a5xx_hw_init(struct msm_gpu *gpu)
 	gpu_write(gpu, REG_A5XX_TPL1_MODE_CNTL, hbb << 7);
 	gpu_write(gpu, REG_A5XX_RB_MODE_CNTL, hbb << 1);
 
-	if (adreno_is_a509(adreno_gpu) || adreno_is_a512(adreno_gpu) ||
-	    adreno_is_a540(adreno_gpu))
+	if (adreno_is_a508(adreno_gpu) || adreno_is_a509(adreno_gpu) ||
+	    adreno_is_a512(adreno_gpu) || adreno_is_a540(adreno_gpu))
 		gpu_write(gpu, REG_A5XX_UCHE_DBG_ECO_CNTL_2, hbb);
 
 	/* Disable All flat shading optimization (ALLFLATOPTDIS) */

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20270101-a508-uche-hbb-582d2a32f526

Best regards,
--  
Edward Jessen <edwardjessen@gmail.com>


