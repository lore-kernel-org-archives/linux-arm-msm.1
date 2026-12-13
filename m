Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170827;
	b=osmHWr1jpnLfEQCiUacXIVrzBokexSkzaga/KrxmhdYWB8f8WaQk1PNJ4NcQeD5i4Qmz
	 cPfUcmgAvdP7j9g4Sj9bpOuUTpCxwvFtnStjQafSKn1K7imbv78moFMCpxhv2uhb7B1FD
	 CrGlOXbrvX24ccCTOVKhZM6zgbF+zacd7kTFfFzC+V/sjgJowvPp+lt3hIWMAb7Hk/lE3
	 6YrnzQR4bzqmgPgiRINB2ZPmOh5zDI2Kzl2jIgBx/mXMogYBo5h/EDGriZ9am3j7aXkNN
	 U1spIz/ZQ4Qz9isBdXbLxWwzPyHwjG+GYw/HO3mZQi0VP8436rzXPPh7m17JlIuzZ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170827;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XyWJQyZA8Jha05HmHXrflKT+IIM6pis74Qf0vsa5hv0=;
	b=XWZnkFhjdGqA0fIDUvtH6qJyZz1fcYVe9Wed7ybuNgbCp3howa8OCU0/Ugo213ZU8xI2
	 6Or+LTYo0RNGnUVeHmV53A1cp/SGxA7HEkYSCt8kVN4AOEEYbgDdesbQuB7EE/YNDd2ex
	 NS9ZLobJNXdJ8Zd7SvO41g31KpUM79GUS2azrhRTtjfTV9LcVv7Mp5lDDExfO0PlsGpxw
	 Ce9ifzN7af9eR+Gm7Qxzu58Rf3NFpEJ9NRGtg9MNQy4ncDd5XP/SAXm0cohH35uIgwjEb
	 svHZdK33HFPXAXJSZ2LIVBFX6SH+1S1qW+goO0LGx5ghzgfaMDza55d23iOFFsP8lrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HEHz8kuK;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20356606A31D
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 14:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20356606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HEHz8kuK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Xy
	WJQyZA8Jha05HmHXrflKT+IIM6pis74Qf0vsa5hv0=; b=HEHz8kuKyztbfTilk7
	2CMk/yVEzH0woQXXshRJEcjL15X9S3HlsHWssF5NX8tHGsUWm1W5oif4baVAKPqO
	P1zE65Zr7sOFqEiW/s9GjNy1mv4dLYIJzpaeId7JJyo2bdAlzDI/6InHEFAS4HlJ
	OZ/f/rVV1Hnwc0aoXGNN766Iw=
Received: from localhost (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wBXNRFHph5r10eyOQ--.38971S2;
	Sun, 13 Dec 2026 22:06:00 +0800 (CST)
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
Subject: [PATCH] drm/msm/dsi: don't log an error when the DSI PHY is not ready
Date: Sun, 13 Dec 2026 22:05:58 +0800
Message-ID: <20261213140558.9935-1-zy349931@163.com>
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
X-CM-TRANSID:_____wBXNRFHph5r10eyOQ--.38971S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kr1DGw13AFy3Ar15CF17ZFb_yoW8GF13p3
	y3G3Wa9r1kAayava4Yk3W8ua4xAa48WayxGFWUC347uFs8AFs5Xr9Iga1kKry3AFyxGFWa
	y3Z7CFWkJFy8Jr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pEBMKJUUUUU=
X-CM-SenderInfo: t21tkmqztrqiywtou0bp/xtbC6QgeI2sepkiAtAAA3z

dsi_get_phy() reports "phy driver is not ready" with DRM_DEV_ERROR()
when the DSI PHY has not probed yet.  Deferred probe is a normal part of
bringing the display stack up, so a board where the PHY probes after the
DSI host logs an error on every boot.

Return -EPROBE_DEFER quietly instead; the probe will be retried as usual.

Tested on the Xiaomi Pad 6S Pro (sm8550): the message is gone and the
display still works.

This change was developed with AI assistance: the analysis, initial patch
text and the device testing were done with an AI coding assistant, and the
submitter reviewed the result and takes responsibility for it.

Signed-off-by: Yong Zhang <zy349931@163.com>
---
 drivers/gpu/drm/msm/dsi/dsi.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/dsi.c b/drivers/gpu/drm/msm/dsi/dsi.c
index 090726be5..cb458116f 100644
--- a/drivers/gpu/drm/msm/dsi/dsi.c
+++ b/drivers/gpu/drm/msm/dsi/dsi.c
@@ -44,13 +44,11 @@ static int dsi_get_phy(struct msm_dsi *msm_dsi)
 
 	of_node_put(phy_node);
 
-	if (!phy_pdev) {
-		DRM_DEV_ERROR(&pdev->dev, "%s: phy driver is not ready\n", __func__);
+	if (!phy_pdev)
 		return -EPROBE_DEFER;
-	}
+
 	if (!msm_dsi->phy) {
 		put_device(&phy_pdev->dev);
-		DRM_DEV_ERROR(&pdev->dev, "%s: phy driver is not ready\n", __func__);
 		return -EPROBE_DEFER;
 	}
 
-- 
2.56.1

