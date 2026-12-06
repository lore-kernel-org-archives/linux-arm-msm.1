Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574867;
	b=uaHXAQ0Itb1OcnplBeEX0fSP/N1gEcODAljlHBjezXdnxsFio4P+e1yYb1C1HX41Cmgg
	 7JfXx9cPdLmZ7e9vHXf86WtKczYbJofkC5+7scUhDybrC9l2YCBbdRzpJQGXLoeB8MjPc
	 zENlMiR9ZcnIbHN1Tduq7Cbi9zhN4H8rcicKnrMzZSjU/p0i4EEZ1WviY6tM8mSOg+TGg
	 wYkhLoQLoECltmISSEAKEnv0Ytmi0LvMoDRLSQJ32vNIpwsL+6sa17+IqeStkf5BNbvIj
	 s5a7W+p0VlubkPQTWN7oQ1s6tBtAfVhqM9YCzUg54Hw3epZD7JABIule0V+EmE+2sYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574867;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=RmKAIuMkP2JWQcECgbDlFFz7omd3HzkcJIs0e8ikKl0=;
	b=WoPIFzbRi/VBDDn9HAHrCOF/dDuXryj2fWzMhzV+zbwzq7eNCsWiL3OntGD6DTW/rboi
	 GVZ+sKgHN6JY1e+8iIqtfDEXmWJ2pA2fek1c/ay+8NVKwmoEDc0eayOhkI68MSiBIJnDE
	 sx2hVi04eUXh8gM48kqip/4qAEBq353cSrlOUG8Px/NfCWUoJh/GEHmclS0OL1n26LUlX
	 c3DE4WHVqQGFy8181HDRVcAVLpRtJBb5KXYsC+ETi7jgQQGmo/0+YghaXJx4SrwyholZH
	 madTicdB1OdXSSwtm3gEmHzRrURAJyqMHiJrte5g8bI4YVvLDikSYhvj1ucnbj8tNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EQdshWjE;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD0F606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 16:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD0F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EQdshWjE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Rm
	KAIuMkP2JWQcECgbDlFFz7omd3HzkcJIs0e8ikKl0=; b=EQdshWjEtSO/rmEjSu
	GYPV5QSzFc0OvsUcwyo8v4+e3XtNSoNOrph+bt1E59gMnsLj6zGl9aAogNyFofZw
	mG6CqlKgwabcvsBICw6K8M0t+niO52gtKEvIuPmPbEldNX7hKUXnQcbyb0FqE0lL
	IVKdYx49ojkWnrtbWK7GJeI+g=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wBHNDYLjhVrChsHNA--.37790S2;
	Mon, 07 Dec 2026 00:32:13 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: robin.clark@oss.qualcomm.com,
	sean@poorly.run,
	konradybcio@kernel.org,
	akhilpo@oss.qualcomm.com,
	lumag@kernel.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	jordan@cosmicpenguin.net
Cc: linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] drm/msm/a6xx: Clean up the GMU MMU if VM creation fails
Date: Mon,  7 Dec 2026 00:32:09 +0800
Message-Id: <20261206163209.3626174-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wBHNDYLjhVrChsHNA--.37790S2
X-Coremail-Antispam: 1Uf129KBjvdXoWruF1ftr1rXrWrZF1kWFWktFb_yoWkZFX_Ga
	1jgrZ7Ww47JF9YqF43A34fZFy2kFyrur4Fywn5K3yfJryUCw48AryaqrnxXFy5uF4xJF98
	Aw1DWw13Arn7KjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRR7PEUUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7Q3GNWsVjg1soAAA3i

msm_iommu_new() allocates an MMU and attaches its IOMMU domain to
the GMU device. If msm_gem_vm_create() fails, the caller still owns
the MMU. Returning immediately leaks the MMU and leaves its domain
attached to the device. Detach the domain and destroy the MMU before
returning the VM creation error.

Fixes: ccac7ce373c1 ("drm/msm: Refactor address space initialization")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index a1561ca41a5b..c9adde950f48 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1609,8 +1609,11 @@ static int a6xx_gmu_memory_probe(struct drm_device *drm, struct a6xx_gmu *gmu)
 		return PTR_ERR(mmu);
 
 	gmu->vm = msm_gem_vm_create(drm, mmu, "gmu", 0x0, 0x80000000, true);
-	if (IS_ERR(gmu->vm))
+	if (IS_ERR(gmu->vm)) {
+		mmu->funcs->detach(mmu);
+		mmu->funcs->destroy(mmu);
 		return PTR_ERR(gmu->vm);
+	}
 
 	return 0;
 }
-- 
2.25.1

