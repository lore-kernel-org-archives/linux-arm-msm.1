Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663906;
	b=Kuu5ZUnaoJKNoPZ8tBOAf8x244XdOBrKwV1tJi1mTb1JPKjaNplSFXDHL4hwSFPgaXbp
	 j+ZsNWgh4Nbja0fVNaN3Z2FcfLjgSXz+gBy7x+fkfg3DAkkrW1SaX8KH6mxYaycEfuHvT
	 qfxgrIdx2vWy5Y+QFIgDCZ3qIxKPrj+g0XBD6Qzm5sQ9drjN6+0Gs9MpjdVYXTXmCDZ87
	 gLjm6zIbGWYhGb9UM7H48d/S5BlInTb8PkvZsVCtQWC6IskNfWXAWX1iJKVFU8g6JSn9p
	 LAQfF7O4u4YpG2DSNXxO2RqaNhfDAGPF9VxPYuVoq+BAsMjGPKQGAYjFXehLEK7OR0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U3emBp6wPr+bmOBFlMlXagVY+yRfKnbG128e2JZDG1Y=;
	b=NmwVOU8jN7b0LeMEgO2VBHcajTI53JJn4eJt4kMwZdyw99QLOhQ5C0xkLt7cVnX4x4u4
	 h7cFQBi4w1lrDQnkV1G3PjY78oBXIzU+Cs2yTKm2pqS25bpO3mpPS2ALYiPOVIy1PkvZn
	 QC7y+DqYVW/dbYBX0+4CA7BBhJaMgk8+oqYgzFB69/MSETNK7/s5th+/vSCFDUfPOD72J
	 /aewBa7IZtyLVh0URwvozbeR5h6A3ubUEpt9mmIrnWRBOxBR20WwRzK/Od5zy8kyL7qvs
	 zisWzcgxTG1jn3DBVY/IU3zjG056mpNEe1/1G3JVMWYJML9hMcPYqg1A1zvHMtW6ZyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNJAA8Sg;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED03606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 17:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED03606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pNJAA8Sg
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so699484b3a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663906; x=1797268706; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U3emBp6wPr+bmOBFlMlXagVY+yRfKnbG128e2JZDG1Y=;
        b=pNJAA8SgxDvKb9FJE9K7dWHxudfpqp9d2hhiocNA3NGDjxY9Xe/A8h8k4B8Kn53elh
         h1c9WYJPtW6vyr+25LBqfIY5qbAt2WJvJAknnQt38kB8H1UnpY1NaeRiWfjyKCuruM1F
         NUvPekQ+qP9ewqg36v7+ROiPR4h0MoaPGeV+cxPkX/j6Fi4qY8uEzuQ9+Sg3oDk40t6m
         lkrkISNuYAR8vq5yaL9GJfduBRcP5O/VhoWDA32T0BqZupOSfdS/nk3GdYXl6fMQhTUF
         EqNgIMBOVR/sFCfX5nTSh0Qkjc4OprDJcy+DXHzFi+jQJGoDof5gNzLfi0WHWdhvKM0T
         pMAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663906; x=1797268706;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U3emBp6wPr+bmOBFlMlXagVY+yRfKnbG128e2JZDG1Y=;
        b=aYJzc2yE+WZCKCeukCg1eXnYrz0vcgKUnLoxddqHznezYI5FDLmM1pRm+P0ZPQNsHa
         FINgNSdpogQn1yPs7B3UgSJlZaGhXVAaepk2UgiOG/Q7EKn/QTayoFfs+FHv+hqaF0ix
         Q6qLePvPPIEozdms1KiASk3+ef421oi6Al7KwfytgO/Y6q7jD78MyQIAkCXz9F5WSRXa
         OWjG4avbk+r/NYqpJlXOj31ZnOZtW/h3XAgVGKh/2mIL9DiCMbgeqBXcqz5Tp4WLSKNG
         iG6TkIJKpflEvMPb6dkd4dmkyeJz1ETHarbEg3zF+X1OYatthLaQbODg7UmabVS2ejOa
         xvgA==
X-Forwarded-Encrypted: i=1; AL+hErFAC/r86m3vVdV4bxQ8uDnp+zDoBcx7ffunNUB+1cA4sXC5awksMENi9GWwz6CVNoU1II8yVt5eeKvi7M6C@vger.kernel.org
X-Gm-Message-State: APuU4Z80zqYY8tI9Gw1HatmPfFhBJr9ON55IR9fVbgwq6XJf5sJbZJYU
	VmmKo5ns585dRcHY0926GbAIi8SRMmVA6zs4+WO8VARdatxkJRLtc2/c
X-Gm-Gg: AZFdTZc3wnbP6Uo2ipu2jVZSKlgb4Med2RFbCLBHWzu29C7wF4IKoTln6iWKIONwYS4
	1RaufzmgO2WDGCIAn/Znkuq1mlIU75CEwj/MbS7K4rqMlZyX/sHqsUbEvG7x232FqzWJf32sTDv
	0zUUNLAwCu5y3Mcp5pleDM4WHfyaOGticvdmKs9fFpsvE8rkejberSK+r+7aJ9uyQVEKE1iGEWW
	SlZm68Pzh3ORcs56WXB4qRI4M2EP5/PjFu5d0LlIg82t52jui9ZAMmNFynU0T4XReQ0+qs9fVwv
	qXqhVpYtP0hiq6CEkhCZ1l1GfITtcQUVvPumyPBndGvmmZ548UHmSEROEImn/tGw+yGFAUFj1dU
	L/v2wwFEYF0XU8tq14HhEjdiADnn8XuSp7QvyIvsyvLGJnLoRYldUDeKcgBzFMZL333g1rN1Jk4
	wHGMTlotSidAczRqpdx3mAZj0/S/9rBtoQkSjLdp8/y1+uJBTv/Frz/HWM3t4Xpnge7lMP6fhAR
	e7wdD2Kr1sieh3fKO7PoeT0aDu82n/irDNmnxrJDjvr6c4YMRdg7Df/KS3W/KTegMPk11jnIzKN
	q9ximqQI0v6/pyYnRXouLhPyNEmrgFU1T9W450Lah3QFZWyN7dpsuLHUyeNc+pilFDN8pgC1TW9
	0HARmKqQosat4F0akpZfS8c3xaZxHR++eg5VRfBNYsN8=
X-Received: by 2002:a05:6a00:929d:b0:8e1:c350:dc87 with SMTP id d2e1a72fcca58-8e1c350ded5mr3532559b3a.55.1796663905730;
        Mon, 07 Dec 2026 09:18:25 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c407asm6326554b3a.30.2026.12.07.09.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:18:25 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dmaengine@vger.kernel.org
Subject: [PATCH] dmaengine: qcom: bam_dma: Fix runtime PM usage counter leak
Date: Tue,  8 Dec 2026 01:17:40 +0800
Message-Id: <20261207171741.58862-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/dma/qcom/bam_dma.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8b..20fa16dfe76f0 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -602,7 +602,7 @@ static void bam_free_chan(struct dma_chan *chan)
 	u32 val;
 	int ret;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return;
 
@@ -795,7 +795,7 @@ static int bam_pause(struct dma_chan *chan)
 	struct bam_device *bdev = bchan->bdev;
 	int ret;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return ret;
 
@@ -820,7 +820,7 @@ static int bam_resume(struct dma_chan *chan)
 	struct bam_device *bdev = bchan->bdev;
 	int ret;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return ret;
 
@@ -926,7 +926,7 @@ static irqreturn_t bam_dma_irq(int irq, void *data)
 	if (srcs & P_IRQ)
 		tasklet_schedule(&bdev->task);
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return IRQ_NONE;
 
@@ -1042,7 +1042,7 @@ static void bam_start_dma(struct bam_chan *bchan)
 	if (!vd)
 		return;
 
-	ret = pm_runtime_get_sync(bdev->dev);
+	ret = pm_runtime_resume_and_get(bdev->dev);
 	if (ret < 0)
 		return;
 
-- 
2.34.1

