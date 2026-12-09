Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809731;
	b=Nle9DZruVqEGpBLgShk6rDucZ0n7Pz7W+/WzXS+kTN7HtTJaWIih9s8/I8YB2zfJK7Yx
	 0GVKNMuZtFsM/6UYrqcVN/OOqwEdjVvNIqQx4vxOOtCwPVhb83inFTG2OkGz4GyJo7VTs
	 vsGC0Qleu7YG7boWEhvKZXUFcJ0qhEsOGeiWHU9M+y5hFninxzaZRVJJ50EfiZlXrediS
	 NGed8Z6QGons46PZquqKqByqfYxWhctkx9cBrLGXRrYeftZb7XuIkugdUzeV3wASeFOVA
	 p7YBRp8cXXxunvvXQwNWlxsM714SgX6J0BI545wfJtMzEEFPr2z+D/B/eefkkJkFOMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G7Y41ptXeiriDhOyDDLfGeimqJLn2dfKFXMwomlZcrI=;
	b=PjVSnGq55RW5rwxUyvwq3FsJxyDWFdgoVFe65WYI+KiV52F/fOQiBgnM3OX962kF7bKk
	 9u9cYWkByrnv1OfITYUzabe0KMiL3aVkDrDuf+jkwuzrvP8VgvGitCXBTUoKq82Q5NF8h
	 lAUfpf+vFgeLZKwSn3g+F9RRYDwSPZFo1+XWo1+nA4IlUQb6imoD6nNVJbgciCCBHmcRs
	 aNczXJ+BmACKPNvtAzA7Rq8MrWO+3u6RTU++XVPGwIyGHL0YPpctXWOBezat1zVxeg/V9
	 7NirbrlkSJs/yKb4n085Y/PeGhq4Ib05jVoSt0Docid/cuSkb6Wpw36Wyv7SwSzJ3Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMhWpMDc;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9572D606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:48:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9572D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yMhWpMDc
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb72b6e1b2so493915e9.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:48:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809729; x=1797414529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G7Y41ptXeiriDhOyDDLfGeimqJLn2dfKFXMwomlZcrI=;
        b=yMhWpMDcz9jszhsjZ6g1iN54WLOsomRYBaQ8z02Uo7UFgV9LLEavi/pxI9OKp8LX85
         omZthNT0pm+ouiMIx6B3IqcbEDalAGti8qKqMAS2ZpJ3LIPIpoT/0OT1B0nghJ/kaiWJ
         9Q50jQ1w4ojpHrLsr4gp9edo2q4YPC+5TmUCjQRANh6dGmIWrzkpjOio+r/ca8xyfv+Y
         xXfKjhJ8L04JrMUiWFzUJjcrnTt9hfxhXe701MZCyuEQ/hIrwrKwESJmInedAPQNCKuF
         l/mtWWT4yLHF6blK+d1ahpk5SICuV/vvwly0mTLxzvg7YaRrNGOSOl40w/TFnndkI6wA
         PeKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809729; x=1797414529;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G7Y41ptXeiriDhOyDDLfGeimqJLn2dfKFXMwomlZcrI=;
        b=Hu1LMj3tbChsH1evFZAR7SAt70QlJU8jB3uCKoQs7V32ZJZ9wb/xPJ50Cp7PWF0OhQ
         F8xxDPVcD1o6/GFoc/u1BfHZEwIPeVcSiB/AlLrmuSLX3VHdXf7INlcHxjTcDXTqFpx8
         c/43ZbNjo8ao/NolCcJW+vThD5Xtp2LtbdD1iIs+sIhKuiOSrfHV6f42coaT9TBgBAbm
         XtiFBIc+gRVWFZBc8k/QYmEZUz0oZFA1k01fqA9d8Qbq24tS93b1tiFPaYLXmUC4CQUa
         A/v85pP8WbvFMx4zj+63RtSh+KPgVPSNGym8baiMt6pKT4VaMxEaoad19UvCR7N4QPVy
         SBZg==
X-Forwarded-Encrypted: i=1; AL+hErGi92Xj9dySJihKBFaONRYs9DuWdKu21u0NJTWFFhHscTEvOFQn63cab1d+jY6IIP6MeZ5uEIAGx4nyhiHk@vger.kernel.org
X-Gm-Message-State: APuU4Z//I3500CJQYPrSqcAJ+ipUFnugz/HMeG2LuzlbmjTDtcRQOplg
	HZi1JbJ8GF51rWjS7LAGsu+QLsHlxIcNIDwnebrNgf7aoZydesfj2UoJ
X-Gm-Gg: AZFdTZchNU5yHSgatTHXnpIb0c2XTJasw9cZ0Gse4KhyvlpU0ZNeEt5nSsNY7E6dywb
	ddJD4XNMwocofvfm45Ukwx1VFI5EinS2i4Ao0yYradKSMQTxigKQ3mJ3tcPMObrRDZskIXFCPwa
	6mHOxVXJk4v2JWVddWugOLwQ8+UXoqrXTlXzkvidY14mQMDHN1h8/5P6KTk9i0aQjwqf5/uCakJ
	y49puWRTVqkQIkyfVBdTl+CoSex6hc6zUC/DfITreQWMX7dom67gRHwOXREaToJKBlPCL/KB1Xp
	+78HwM+ZdwhEeifAUlVllFSKDu7PW7b72ssp9Pn72brV+xkxMC3eUYxsSJ5MJb2RjgpFmOKcLjk
	zMaX1C5e+ygMjrH3vdH9L7TyZJQs7ic5nrLYyb+SpZk55N6BQ0nQdaPDdpQhdl2IkCahpHk5xw2
	eU71PV4S8h/7GsziMrZ7wwGjEhGBWe3Dtd/oELaPLhqnjyunpduBcVxHAV0f4MJn5ffDckHcRSp
	+tSDospIvQE2EGkayK8lMQQOgBxnYuJf4u9Vl8TZx2OOJDsXoQLIC/hngUCCqxkIDkScbjQQtys
	Awae4i5FsfemfUiF2AdHot5PKQz+Vnubq17XpxD3
X-Received: by 2002:a05:600c:620f:b0:4bb:7ad9:2f22 with SMTP id 5b1f17b1804b1-4bc11e2c97cmr12707865e9.0.1796809728740;
        Wed, 09 Dec 2026 01:48:48 -0800 (PST)
Received: from dkdwn.home ([2a01:e0a:1084:71f0:11d4:e079:1531:50f5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d8ffd9sm23115675e9.3.2026.12.09.01.48.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:48:48 -0800 (PST)
From: Lucas Poupeau <dankdown10256.dev@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v2] bus: mhi: ep: clients: loopback: fix double free on multi-TRE DL buffers
Date: Wed,  9 Dec 2026 10:48:27 +0100
Message-ID: <20261209094827.54446-1-dankdown10256.dev@gmail.com>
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

mhi_ep_queue_buf() splits a buffer across several host DL TREs when it
does not fit in one, and the DL transfer callback then fires once per
TRE, each time with the same buf_addr. This is documented in
include/linux/mhi_ep.h.

The loopback driver frees buf_addr in every DL callback. When the host
provides DL TREs smaller than the received UL data, the buffer is freed
after the first chunk, the next chunk is then copied from freed memory,
and the buffer is freed again. With the iATU path of pci-epf-mhi this
happens synchronously and deterministically.

The same double free happens when mhi_ep_queue_buf() fails after some
chunks were already sent: the completed chunks free the buffer from the
callback and the work handler frees it again on the error path.

Track the number of bytes not yet completed in a small header placed in
front of the data, and only free the buffer once all of them have been
reported by the DL callback. Also ignore the disconnect notification,
which carries no buffer.

This issue was found and the fix drafted by an AI assistant
(Claude Opus 5.5). I reviewed the analysis and the changes.

Fixes: 0b1883ca75c0 ("bus: mhi: ep: clients: Add loopback driver for data path testing")
Signed-off-by: Lucas Poupeau <dankdown10256.dev@gmail.com>
---
Changes in v2:
- Drop duplicated Signed-off-by
- Link to v1: https://lore.kernel.org/r/20261209093116.39035-1-dankdown10256.dev@gmail.com

Not tested on hardware: no MHI endpoint setup was available.
Build-tested only.

A remaining issue is outside this driver: with the eDMA path, if
mhi_ep_queue() fails after queueing some chunks, completions still in
flight may run after the caller freed the buffer (see the "Handle
partially formed TDs" TODO in drivers/bus/mhi/ep/main.c).

 drivers/bus/mhi/ep/clients/loopback.c | 46 ++++++++++++++++++++-------
 1 file changed, 34 insertions(+), 12 deletions(-)

diff --git a/drivers/bus/mhi/ep/clients/loopback.c b/drivers/bus/mhi/ep/clients/loopback.c
index e45e498b7764..9bf5ece0c99e 100644
--- a/drivers/bus/mhi/ep/clients/loopback.c
+++ b/drivers/bus/mhi/ep/clients/loopback.c
@@ -3,6 +3,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 
+#include <linux/atomic.h>
 #include <linux/mhi_ep.h>
 #include <linux/module.h>
 #include <linux/string.h>
@@ -12,24 +13,34 @@ struct mhi_ep_loopback {
 	struct mhi_ep_device *mdev;
 };
 
+/*
+ * The DL transfer callback fires once per host TRE used by a buffer, so a
+ * buffer larger than a host DL TRE completes in several steps. @pending
+ * counts the bytes not yet completed; the buffer is freed when it reaches 0.
+ */
+struct mhi_ep_loopback_buf {
+	atomic_t pending;
+	size_t len;
+	u8 data[] __counted_by(len);
+};
+
 struct mhi_ep_loopback_work {
 	struct mhi_ep_device *mdev;
 	struct work_struct work;
-	void *buf;
-	size_t len;
+	struct mhi_ep_loopback_buf *lb_buf;
 };
 
 static void mhi_ep_loopback_work_handler(struct work_struct *work)
 {
 	struct mhi_ep_loopback_work *mhi_ep_lb_work = container_of(work,
 								struct mhi_ep_loopback_work, work);
+	struct mhi_ep_loopback_buf *lb_buf = mhi_ep_lb_work->lb_buf;
 	int ret;
 
-	ret = mhi_ep_queue_buf(mhi_ep_lb_work->mdev, mhi_ep_lb_work->buf,
-			       mhi_ep_lb_work->len);
+	ret = mhi_ep_queue_buf(mhi_ep_lb_work->mdev, lb_buf->data, lb_buf->len);
 	if (ret) {
 		dev_err(&mhi_ep_lb_work->mdev->dev, "Failed to queue buffer: %d\n", ret);
-		kfree(mhi_ep_lb_work->buf);
+		kfree(lb_buf);
 	}
 
 	kfree(mhi_ep_lb_work);
@@ -40,7 +51,7 @@ static void mhi_ep_loopback_ul_callback(struct mhi_ep_device *mhi_dev,
 {
 	struct mhi_ep_loopback *mhi_ep_lb = dev_get_drvdata(&mhi_dev->dev);
 	struct mhi_ep_loopback_work *mhi_ep_lb_work;
-	void *buf;
+	struct mhi_ep_loopback_buf *lb_buf;
 
 	if (!mhi_ep_lb)
 		return;
@@ -49,20 +60,23 @@ static void mhi_ep_loopback_ul_callback(struct mhi_ep_device *mhi_dev,
 		if (!mhi_res->bytes_xferd)
 			return;
 
-		buf = kmemdup(mhi_res->buf_addr, mhi_res->bytes_xferd, GFP_KERNEL);
-		if (!buf)
+		lb_buf = kmalloc_flex(*lb_buf, data, mhi_res->bytes_xferd);
+		if (!lb_buf)
 			return;
 
+		lb_buf->len = mhi_res->bytes_xferd;
+		atomic_set(&lb_buf->pending, lb_buf->len);
+		memcpy(lb_buf->data, mhi_res->buf_addr, lb_buf->len);
+
 		mhi_ep_lb_work = kmalloc_obj(*mhi_ep_lb_work);
 		if (!mhi_ep_lb_work) {
-			kfree(buf);
+			kfree(lb_buf);
 			return;
 		}
 
 		INIT_WORK(&mhi_ep_lb_work->work, mhi_ep_loopback_work_handler);
 		mhi_ep_lb_work->mdev = mhi_dev;
-		mhi_ep_lb_work->buf = buf;
-		mhi_ep_lb_work->len = mhi_res->bytes_xferd;
+		mhi_ep_lb_work->lb_buf = lb_buf;
 
 		queue_work(mhi_ep_lb->wq, &mhi_ep_lb_work->work);
 	}
@@ -71,7 +85,15 @@ static void mhi_ep_loopback_ul_callback(struct mhi_ep_device *mhi_dev,
 static void mhi_ep_loopback_dl_callback(struct mhi_ep_device *mhi_dev,
 					struct mhi_result *mhi_res)
 {
-	kfree(mhi_res->buf_addr);
+	struct mhi_ep_loopback_buf *lb_buf;
+
+	/* Channel disconnect notification, no buffer attached */
+	if (!mhi_res->buf_addr)
+		return;
+
+	lb_buf = container_of(mhi_res->buf_addr, struct mhi_ep_loopback_buf, data);
+	if (atomic_sub_and_test(mhi_res->bytes_xferd, &lb_buf->pending))
+		kfree(lb_buf);
 }
 
 static int mhi_ep_loopback_probe(struct mhi_ep_device *mhi_dev, const struct mhi_device_id *id)

base-commit: a881f0a88e12fc971c84ea699875540ecc3681e0
-- 
2.56.1

