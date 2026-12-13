Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182258;
	b=3ZBhP7Cx7ujSa7krPwZH8E2SzLHyeL853j5qRi2HfNY6Sze99yxFwmx9NJgv+CUQt/9M
	 LT3gxVSTr4cXmV214FcbeLpqGPTEU4tkppaOj+tPm3g8260u7y1WOK73qjFunmZlaiC8q
	 dmcsDdFWRPzjH8869hxqHwTsyj2bOLwAFaE+dQTdJusgLkPikmnpY1DtTMj07Rt8vctzn
	 jaw1/8s74C2xrlqJ5HgFLmAGWWnaTlPF/yG7egJjLmbiJUZIZ2Afa6bktPbqQ+m1kwbFn
	 UydL0/NX85SotdosHNHk0MSD5lmSv1mcr+MgNMzEEtb5qMnkKrewOgknjQSDXZkgzMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182258;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=o+PoLEBS4fUlkF7+KWrvhqkbHlSGQtsMJhykheEu8x0=;
	b=JeIPfivn9GgZCPBVVtJ7NVvcd0TKz2CxqMyM0bredAwwVy5S2hSjHdtFKSVQJ0lqrbYC
	 +r1aavJljCl7QXkF1SwxV7TIvI16XwWY86GpwpAMEY04ujVGr5u4D9ZYglLP1Sr/xm7C2
	 TTYKZOIgm6XJC242QhD+MEsDcLIOJk/nmddwg/88Qizo0RPLh5LSg0Si1XCnlBi4UACCx
	 SS/6DRoLKXrhXxABxUgKXEaE6rVRNIIJsYCd29O4aNqHO+Kx3YzbDAeSYSdmnvfb3EQjM
	 wfEe4EXXOCfvcuJH6RSUmyiN3s7ZFDNA0yVHGobTd5NHY45ylkv/VmT3vkuITbREpjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qOJtYE+G;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8936606A698
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 17:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8936606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qOJtYE+G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=o+
	PoLEBS4fUlkF7+KWrvhqkbHlSGQtsMJhykheEu8x0=; b=qOJtYE+Ga5WXmQ4Nwi
	Qf3LcgEcuWWlUlpKlnEsoGsiZJ5KYDUchefhWTvm/dtBqSz+HeIWwR/LcihUD8/N
	P+JrvHUJy2FQSg1Ocqi5OLM5QJGiqd1M2dDXD84LUCQpIdM40x/Pgf5mUjVxgIBj
	yxuRXp5RZdPCtx+xOmTazVpjQ=
Received: from localhost (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgB3Gwvz0h5r_Be_Kw--.12451S2;
	Mon, 14 Dec 2026 01:16:36 +0800 (CST)
From: Yong Zhang <zy349931@163.com>
To: robin.clark@oss.qualcomm.com,
	lumag@kernel.org
Cc: abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Yong Zhang <zy349931@163.com>
Subject: [PATCH v2] drm/msm/dsi: don't log if the DSI PHY isn't ready
Date: Mon, 14 Dec 2026 01:16:34 +0800
Message-ID: <20261213171634.25231-1-zy349931@163.com>
X-Mailer: git-send-email 2.56.1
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
X-CM-TRANSID:PSgvCgB3Gwvz0h5r_Be_Kw--.12451S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr1DGw13AFy3AFyrWrW3KFg_yoW8Ww48pa
	9rG3WYvrnrAayfZ345Ga18ua4rA347GayxGFWUCa43urs0yr4kXrWSga10gryfJF97CrWa
	ywnrCayktF18Jw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMHqcUUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6hRUWWse0vQYIAAA3Y

dsi_get_phy() reports "phy driver is not ready" with DRM_DEV_ERROR()
when the DSI PHY has not probed yet.  Deferred probe is a normal part of
bringing the display stack up, so a board where the PHY probes after the
DSI host logs an error on every boot.

Use dev_err_probe() instead: it stays quiet for -EPROBE_DEFER while
keeping the deferral reason in /sys/kernel/debug/devices_deferred, like
msm_hdmi_get_phy() does.

Tested on the Xiaomi Pad 6S Pro (sm8550): the message is gone and the
display still works.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/gpu/drm/msm/dsi/dsi.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi.c b/drivers/gpu/drm/msm/dsi/dsi.c
index 090726be5..35c7ba492 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.c
+++ b/drivers/gpu/drm/msm/dsi/dsi.c
@@ -44,14 +44,14 @@ static int dsi_get_phy(struct msm_dsi *msm_dsi)
 
 	of_node_put(phy_node);
 
-	if (!phy_pdev) {
-		DRM_DEV_ERROR(&pdev->dev, "%s: phy driver is not ready\n", __func__);
-		return -EPROBE_DEFER;
-	}
+	if (!phy_pdev)
+		return dev_err_probe(&pdev->dev, -EPROBE_DEFER,
+				     "phy driver is not ready\n");
+
 	if (!msm_dsi->phy) {
 		put_device(&phy_pdev->dev);
-		DRM_DEV_ERROR(&pdev->dev, "%s: phy driver is not ready\n", __func__);
-		return -EPROBE_DEFER;
+		return dev_err_probe(&pdev->dev, -EPROBE_DEFER,
+				     "phy driver is not ready\n");
 	}
 
 	return 0;
-- 
2.56.1

