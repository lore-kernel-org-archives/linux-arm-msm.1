Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792856;
	b=YriFDvSvj2a39p3BNiQJES+qZU2YPWsbyTzz3AhekjPG1q+sLEHJd5COMDz/hRh9V3tP
	 GTXmHdsdKBQtqZ6WzO7ISa8mgUkNK5M+jWrDemNwp5SslwzcUJtGAM/TmniXsl43livfG
	 m5abwUwfv0qXd8VoQMhBQj+DL/AOrR00aFyvraE7C4GXzq6CxSrdjDMnUeLbXc7tf0FAQ
	 kH2Zc53w2plYMQz7LtXwCxAlwnq9qLhBe10gsp1ToAmZ6L+n1Zc5KUa18M47lkc7VtowQ
	 Jti+skAYR0StAPQcGv2Ca1yniwFswbmZfIAsZGU8a38GhJnvalz53IYsAE+NmckE4Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5fUZp7aLArAUyevC3FRFfF/2XkfjunU4/KriwZrNMc8=;
	b=Eh1k4wNQWaVf4rCa4z3QkcBX5wlAAkt6OnAbTKICzo632LXN3dm68enn8RB4fwebGnQf
	 pNY73qL2e8BXXc8oITQM+SlUihkh8V6X8BLmZjoBlLT9L7/30M/E4m6jlL60fG+sgcOnB
	 YqRaa7COJd5TJANR+kDI/XRGi9JNY8oSbO9i6kO1REzalB6wuHTBpNY3egmVqYLam90lJ
	 +E7Uk2yylZ+yRWi7s7aXGAiz4yrUXeRJkUl+Pf1+BZlvBNoD0L9inrQLCNU1uORDJUxXF
	 ud9iICJfRLbo+lN+jIu/eOboCFdzMDOF5mKLRTi6NujDUOAH+FvxjT012juQyYgJAWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMJod2WR;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A662606A333
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 18:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A662606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RMJod2WR
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-49429181ce9so2292306fac.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 10:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797792855; x=1798397655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5fUZp7aLArAUyevC3FRFfF/2XkfjunU4/KriwZrNMc8=;
        b=RMJod2WRvA/2+BqrJWxzt5U0tw5m1BpniNXLz1RGtUcXN1b96oaFGWxGxx6p4m6MLU
         3RijUgvNJsknZhuCaXu1MU/IiiHC7UVsc+V1whEZemDVf0z2T0dSK1fnWvL34TRFJffR
         cOGCCMT9D2tRUJG+Ce+eEkfRgy28NGk/kEnRCl/WyGt4wBpcTDiTpSwxqk71lKPI9shp
         8UfmJuJi7nUtDNxHcHv6rbTjQ81Ii6B8e/eH6trXAr7uEXwEsJngriwmBtUFz/tV63R7
         7VY9H5PjmuAW4J2L7ye570jyG1B3suAPvdvgP1MfIeZspL4N7/ozs9urGojd/HWVrgJt
         M2Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797792855; x=1798397655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5fUZp7aLArAUyevC3FRFfF/2XkfjunU4/KriwZrNMc8=;
        b=uFzF+PBaM3mL48BNvK11aVNULRmP8NMb5TjyiohcpWk5X3QiQWUk86jyjROvvGU9fL
         oowc48/lWbM9TfAZsMJ9r6tQcHCWlLptwa3xuFgXYOUS+XP15S3LubY87dpQ/ASV7mIr
         7moTda6aOn6h4THLl94+bgJzQk+fWQFdW5j4BFNEv4X9QLLlSCy7Yu55XDW1bOP1uW0X
         GAxts6Cd/fOQTxHUiBmYcv8fxduMVGN0tKIpLVvthPm6ZJwdPok4jESc31qvY9bLnMZC
         td1gyXmHRmf+XVu7ERNOBkOKOCwFp4PK4xG3oVI55QHXBh1Xf/fSWowaZMEbeXwKUcQT
         6YYg==
X-Forwarded-Encrypted: i=1; AL+hErFgE0CV6ZUW3vuJpRqUBTRmGBiwiKE9qNIJ4nwWsdUTwkfuGqhYnZJAMSDVXNggYNIZMhk/lEMWlecaJn39@vger.kernel.org
X-Gm-Message-State: AB4q+uEUZJUa8zcniT35clDRnsLQCxXNDUmr5/NefrQHK0iJMjq+6Kv1
	a3YtYdxTK8WLWGC2/+IZ7xrGvSSmg9NFqkpJxZLzwbHjWeXjPrNgB0WaTLHvmA/Z
X-Gm-Gg: AZFdTZfw6YaGukkS6ANJYwn/voQZRuyngpSXCvy8reDoFCUHgKcSbCdWECBk8QpgQBu
	2nxUCBiryBVE986hJtMCsWAIY87pMdgB2845r/ln9XrVOWl7zh9fGcoOaFfI15fKpDTrzufLf7R
	QP2Lb3zacojLDZmMd0PYOwplXGKNmYqlMUeHCAhBLgqhdUJf0ezwvUOuuAeMmMW8ppdGNNKcQFV
	MvFp/EdaIMNOu5BvgK7LshOqEvOYH9pQxqGbGvA8Xbi01tcRLSGK3q4jxMB2lyUgEYFiL4Lz5Xh
	9hwwvTuiCXDIfTdLLQ75HW9pu5nKcHWvxBeIvQYmYISzbvjsZaFHbWGu84BxsmvbMuwzNdy6pGr
	YQ8jaxEr/N8iCa8eLRPDRsO4/1/JzjWcitKDPm+OkdPompN6/ywQffFD7nDX4W+cgUuRarSzKsI
	9UCu5i47t8QJXmNqhO0mMMpNApDiy/i6Od0dtN/91gf9LcYupdiF1iNqHFgYnTClHGi4EviZ+oy
	TigWcPOfA8WmxmLlzdqUye0qJeJ3a26cQ2uC8g32yY+n+8vNXxJiAzmebIcMGARtrIy8p1gqegy
	AVFXlxBx3vTf+W6iiCScgYv5uGkZcUdB5itoZtaqaVVOVuQnCJZBA/IUwJ/wOwkQkPkM+d8EFfI
	MR4iKqo5C7xyqazHaf47B6exBq5NzxZ53uiMkfXU=
X-Received: by 2002:a05:6870:21f0:b0:49e:691c:1bdb with SMTP id 586e51a60fabf-5121e80bef6mr4081365fac.32.1797792855015;
        Sun, 20 Dec 2026 10:54:15 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098a3e0esm5326183fac.3.2026.12.20.10.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:54:14 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Yuho Choi <oss.patchbox@gmail.com>,
	Frank Li <Frank.Li@nxp.com>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] bus: mhi: ep: Fix slab cache destroy order on registration failure
Date: Sun, 20 Dec 2026 18:54:09 +0000
Message-ID: <20261220185409.3912428-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mhi_ep_register_controller() creates ev_ring_el_cache, then
tre_buf_cache, then ring_item_cache, but the error labels release them
as ring_item_cache, ev_ring_el_cache, tre_buf_cache.

When creating ring_item_cache fails, the code jumps to
err_destroy_tre_buf_cache, which only destroys tre_buf_cache, so
ev_ring_el_cache is leaked. When creating tre_buf_cache fails, the code
jumps to err_destroy_ev_ring_el_cache and then also calls
kmem_cache_destroy() on the NULL tre_buf_cache, which is harmless but
shows the order is wrong.

Swap the two labels so the caches are destroyed in the reverse order of
creation.

This was found with an experimental script that looks for error labels
whose order does not mirror the order in which the function acquires
things. We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

I have no MHI endpoint hardware. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c, booted with slab_nomerge, with a test module
that fills a struct mhi_ep_cntrl with stub callbacks and calls
mhi_ep_register_controller() with the N-th allocation made to fail
(fail-nth), for N = 1..151. Without this patch, each of the 4
registrations that fail while creating the third cache leaves one
mhi_ep_event_ring_el cache in /proc/slabinfo. With this patch, 6
registrations fail at that step and no cache is left. Not tested with a
real endpoint controller.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: 62210a26cd4f ("bus: mhi: ep: Use slab allocator where applicable")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/bus/mhi/ep/main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/bus/mhi/ep/main.c b/drivers/bus/mhi/ep/main.c
index 4be20c368536..f84e409e75e0 100644
--- a/drivers/bus/mhi/ep/main.c
+++ b/drivers/bus/mhi/ep/main.c
@@ -1587,10 +1587,10 @@ int mhi_ep_register_controller(struct mhi_ep_cntrl *mhi_cntrl,
 	destroy_workqueue(mhi_cntrl->wq);
 err_destroy_ring_item_cache:
 	kmem_cache_destroy(mhi_cntrl->ring_item_cache);
-err_destroy_ev_ring_el_cache:
-	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
 err_destroy_tre_buf_cache:
 	kmem_cache_destroy(mhi_cntrl->tre_buf_cache);
+err_destroy_ev_ring_el_cache:
+	kmem_cache_destroy(mhi_cntrl->ev_ring_el_cache);
 err_free_cmd:
 	kfree(mhi_cntrl->mhi_cmd);
 err_free_ch:

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

