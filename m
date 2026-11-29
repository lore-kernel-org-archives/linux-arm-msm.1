Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795981160;
	b=jEvYDHFo2fwVGjUTtuwXDUxYbZOpiA9m4TJRqFvNBjIOuxPgbm5ubffywmCFZYUv9bPa
	 xN8bu96Qk98ZFtqFUtNinunEVGB+eMJAfO6VTPXAOljFEF3Mv96c0hqOofZsTfpyjAUQd
	 UeYrdjHTEMhru7XJ8xPed9eaftPISIISWRK2mufao3jWaUu9yiWgSII4JElcvjIjAVwMO
	 vfBo5AaIu6ze38x5UnILIZl0KUpPJ5PMbMMYo3cLXT7wAQ1T9b8vGFb3H9GEZKDeKpGnG
	 6m08Kk9fKBpCRO327Q4mYy4ruBrCDhJikg/cr38L1VzKcbNGw7uuD5bjo7HKpDkCPjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795981160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DiyXfaebQ5RUyfALRnYMEWqEJlliA0178f9kO9IieBM=;
	b=mzT9KbqaKu6guXZ/e90987vcUBAd9oEHKWtuJOS5DhnWbRXQtZsP+jEbS3XfF2dZDJDz
	 RF7y7R1OGjSPvQPcj3IGZod+sr2tjsSTDPK5DhgAYcJqTdxro4FUEoptlHYkQMrRU4/Un
	 2ZWc/c3C8Jq45RZAWfsWAgjiBCqmKgq8AKBw8HQCLqiv52czOcBo68y3Hqo/L3Tt/RLPL
	 +S61/UJ9DgxfZbsiM6nSrJLriPhILHURjtHthZEguty8edojFC+QXR1rKQ00tMyPSo8Q3
	 /6rrG2d+Khb4n2FAcE90Izj9aNuC53+4VKoCAeH0YUGeeGwIO9dxSEGdSlAQwpThTow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+Q6bXPD;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1E8606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 19:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C1E8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+Q6bXPD
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso8013099e87.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 11:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795981158; x=1796585958; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DiyXfaebQ5RUyfALRnYMEWqEJlliA0178f9kO9IieBM=;
        b=e+Q6bXPDV7k2Rl0seuTe6Ry5IoRYvFJlpxXEWxB50f2vVJIKnl5Ou5kXz+NfEvr1Q7
         XsRCEZJj3zIcmC/RJ4Gs8krvwe/6d5GNAaARuNscZ93pfTGNqYjAAVCeImiD+DRGHm0M
         /vEjF9BOsedKY61PMfwqQoKxUhWdOyIFaBqgXjfiBeNzboLd1k1v0cB8Z28T7tit/3h6
         HWShBMgqs0XnN7nDFPFc1pxzijJIBAsoP0NMsjhGwv0Y3bzmFfms3eOVZ39Q2XQi9jti
         THKRv1r0xaL/zESrFd/jIobAiqp4z5b/wZQTAXa/38XEcLGPAcYO+23EpV2z//XlbYjX
         qNJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795981158; x=1796585958;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DiyXfaebQ5RUyfALRnYMEWqEJlliA0178f9kO9IieBM=;
        b=YeQO8sItYkI3ZITMAHjtlmQjxyTHKKojcXzuFyDZ+tEVpNwmL2ZDdL8ug5UQCL2d2g
         XQWxXYUdVeM6ZODxHe4JTiWNzdIJ/C/m82BKz2EgyHEmqdlp06Zk82YNCjDev+zR+n6i
         iXMuYMUF9toZIZy7hJ3Jk05jSCYm4K4AppC4/ktn3eNWke++Ck2epY1aP/3euhAksTKH
         gNsNoD8cQylT1EdumeamGsqeLuLzc/iK24TnPq0M6ehV3PE25OvJl4PVNSLsmuATkxIz
         v5cT9xqUETjQhampV1lcgYGrQtq4sfjJb6kldf4NVzOIeyq6G7zeITZvx9PO0xDihiK8
         Ub8A==
X-Forwarded-Encrypted: i=1; AL+hErFZLjgUgYxu8e51O+tVA7WJSjte4AVS5Nti2lWkoJdp90L+uhTc5KWUuxwUtvKf6iOLiovETrYlO4kTX+yC@vger.kernel.org
X-Gm-Message-State: APuU4Z+8lKiJMClX6vai2dcVzQpjIuLUa/M+L3fgFnmFmmg3Co+2Pp/H
	JeIczOlzpJ5QCWNWOGwC3qkikbiz79U+nltv0r4OSNGLrgU2/1lvSB+LNaFm8prE
X-Gm-Gg: AZFdTZcn/vSqdspLK3JjbyXupYBnsbd3hgVeyo+HwG+RlDd/uOVd87FqDziQF4VSlP1
	fOhw2Yfl+G+x9t753rrg2Dsi9UjmZEFAf6w6XJpjPo0413MAL1ZX8xJbjcBKxYRoZUyEe/aVcQg
	t3jLDCeVEPuvi/Z79kfgFSGL8M4VUPNs3oL91SvO//JTCBNolfvdwGHcaRSV5/bFc9jiD15PTfD
	lUrq/zoZwxgKz4WbUICvLLjaMZqEpF0ZdptmSrqbvED0JuBZIP09QTlCWodMAIBsZ5wImWBVh5L
	lcWed6lZYKOXVJFfb95H2B7B7xGOQreD3r9HybujkWC0KPrtag6hy31uxPOAymo4b86+vXGO/6I
	iHxE+X5KDUiofcqArU+Tx8BJE173eR2RLliMXoYsA/yW+fLmKrSlQlEK8C0YPKwF54p/zaeE68T
	+0vz8fNsUeCNZAZmDuQcrqGwYVTup0RdLK3tnYo+cFWxSC1sL9RaMizUUjXAzNneBzPgZ3zXqoU
	MuZIz85rBICT3Yd/jwE+O/3tfOWPzo+63cPuiRC5lNvQTWoUdC1/dVvOrGn3bYs0soADuHeiHWF
	zh6bWNrPpakKU9wQhcMgQbK/L3J3h0pWxBscLZctjLWUoascjrI=
X-Received: by 2002:a05:6512:39d1:b0:5bf:b22f:19af with SMTP id 2adb3069b0e04-5c1bc7c4514mr10707585e87.18.1795981158299;
        Sun, 29 Nov 2026 11:39:18 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:39:17 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>, linux-arm-msm@vger.kernel.org,
 dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: qcom: adm: Propagate reset errors from probe
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598034305.2.8178651388048278541.pattern-ext-136.24@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

With fw_devlink=off on IPQ8064, GCC can unbind while ADM is probing.
If GCC unregisters its reset controller after ADM asserts reset, the
reset core invalidates the held handles. Deassertion then returns
-ENODEV. ADM ignores the error and can program its registers and
register a DMA provider while the block is still in reset. A NAND
client can then time out waiting for DMA completion.

Check each reset assertion and deassertion and return the first error
through the existing clock cleanup path, before programming ADM
registers, requesting the IRQ or registering the DMA provider.
Keep the reset order and the 2 us delay.

Verification included a source trace of the reset and clock unwind
paths, a 32-bit ARM qcom_adm.o build with QCOM_ADM, IPQ_GCC_806X and
RESET_CONTROLLER enabled, git diff --check and checkpatch.
Runtime and hardware reproduction were not performed.

Fixes: 78ebbff6d1a0 ("reset: handle removing supplier before consumers")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/dma/qcom/qcom_adm.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/dma/qcom/qcom_adm.c b/drivers/dma/qcom/qcom_adm.c
index b38ee75a96378..2c6896b71a780 100644
--- a/drivers/dma/qcom/qcom_adm.c
+++ b/drivers/dma/qcom/qcom_adm.c
@@ -812,17 +812,33 @@ static int adm_dma_probe(struct platform_device *pdev)
 		goto err_disable_core_clk;
 	}
 
-	reset_control_assert(adev->clk_reset);
-	reset_control_assert(adev->c0_reset);
-	reset_control_assert(adev->c1_reset);
-	reset_control_assert(adev->c2_reset);
+	ret = reset_control_assert(adev->clk_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_assert(adev->c0_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_assert(adev->c1_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_assert(adev->c2_reset);
+	if (ret)
+		goto err_disable_clks;
 
 	udelay(2);
 
-	reset_control_deassert(adev->clk_reset);
-	reset_control_deassert(adev->c0_reset);
-	reset_control_deassert(adev->c1_reset);
-	reset_control_deassert(adev->c2_reset);
+	ret = reset_control_deassert(adev->clk_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_deassert(adev->c0_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_deassert(adev->c1_reset);
+	if (ret)
+		goto err_disable_clks;
+	ret = reset_control_deassert(adev->c2_reset);
+	if (ret)
+		goto err_disable_clks;
 
 	adev->channels = devm_kzalloc_objs(adev->dev, *adev->channels,
 					   ADM_MAX_CHANNELS);
-- 
2.34.1
