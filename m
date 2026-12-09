Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808766;
	b=o55Gtl01Yn6/sIEQEZBKRW0VPhQal80I4hhkTe+p4u5OrN6A0Ns5vVNZ/0ZbZ52LkmC/
	 bh0fAfBpXa+ZJX+cEmJv/poBgPYPWmW908wCHSQuojA6uwFkxaPSilB8Yb6zHf49FK7Bt
	 fDYz0CHE1WNsqVSgruzPP8/xKauEnWjcahOQLzJpcpDLwjIfP2mghoYUoNDv1mLe2JQbc
	 EBZHEIYqy1cdFuinByNpOV7xbc99wLffmEPDYIBs6adreh5wOAA1h7sd3Vu0g+zmwRFC+
	 VhpB2J9wwc3gAhbdB/eSb6nlkzY9u9o5RHfWxaOhKdi/wmNkKjXqhU/Hsu3eQxBHG3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=opcdLXBv/6uez1PG+3rbnMHyUeybrO7S3vH9t3T8jgQ=;
	b=UOfeOqXC31bbEzC4CBIz/4SO9Fjjm/+FkrBiO5V+GXemBk3ovKKWIkgljVz0pmIu3sMe
	 Ih1BEmvlVtjXE+z/2s8cYv2uEYB/1LMEx7gpf+EjcVaHJi6wi267EhMGjrzImUAIyQoV5
	 rkpgUBBZKppp+QroVfllq4XH9erzAYNMpt0i6u90PTdqEcHZmyJtHypw9chi8LGmfNl8r
	 ZGlc6rYyhwZ5i57EOBKoU2VvqnwIiVM+gU0BlHvVzr1h5YLFacjMAcSSO8o5c+6MxMnFx
	 yWrs1MlJS7Cto67ClRcGJ7LJJuUbOW/xQLFnewefeBaglUdJXxZ/lpolh0F2mvILVMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkzfHSI3;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D174F606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:32:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D174F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkzfHSI3
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a440c9e13aso98378f8f.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808764; x=1797413564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=opcdLXBv/6uez1PG+3rbnMHyUeybrO7S3vH9t3T8jgQ=;
        b=nkzfHSI3xuQrN5p6ZVyvDXdDcjL6PlocHnDFXJqtcra7dAh3YHuMthUboGbnqgcqi3
         Ko1yQ9ZUreNye2lzllKWf1srfoAiggZoTOm5mm+cuiusKO/pAgT3NKYr8FOIRR2lfFGx
         bChougpWShw5dF3NgbjzbFXxKLrx1kbR3ZVuohbQlarK1qclbak/ywgDQffEYw9zcVXI
         ClLNw6+l+WzegJnuxhkFTvGSchKYzVP7WMwpSb+T2FZ2GmgsPzfFo6n3zNsZVMCPNVLN
         z2RcPdTHbAM3HMFOnXUn+nqykCIPN+fUiFhP/4h1gh8W9SEP7fvt0Dc2v1l+hvCJqtTY
         +pxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808764; x=1797413564;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=opcdLXBv/6uez1PG+3rbnMHyUeybrO7S3vH9t3T8jgQ=;
        b=zoCwJGLFVq9RaDfLkBon/tZumSCtlsbHEFxHExnv6aj/vmD3zoXy2+Vq+5WoaP3zmK
         D/5Tlxa1DSncgplxudDVw4IVi5VTWBJkzwsrNaWsv6ZIXORwlQUooTfWfcie+KVB/8lN
         VdbaiHGNtn8v1BbpZmPUUc2WZ3LjjOrjhYEcxqpdqueNzK5NBmMPqNQuL0rDogC+iafD
         +m1LjDApbKRNgF7loZmbiVnnpyD0qHkWFhbwI+fN6H8voEgvAGgUK1+lNjj56iqiLRaV
         iIfFJeoKGW2/yDhoGBNn8ISD0XrY77p35/5r2Z4syxhEjr9wvLafU6EGSYxYrxH5zAXk
         SQgw==
X-Forwarded-Encrypted: i=1; AL+hErGz5UshXEXeG8Jt4OzkqHZlXs47zEFS/ma2q+nNY473VsTmID5lz1gUS7cR1wQ1aI4x2uXn4CdaDyFFQ48M@vger.kernel.org
X-Gm-Message-State: AB4q+uFPxoiSkC3n533c/A8JDSvqMODVCC+S/gJx8bbbvZimIdSWMfnq
	n2NTMGSIHBAbfL9vnYoX8slXy06BhY83zOQEDvNxJY/BIDFmsb1oWB6X
X-Gm-Gg: AZFdTZeGNq9Cwe4JdCIRch7XWiPGQAHZMYXUqbf8k1aGc/Bx8Jru6b7nRnZOyAGTq74
	XANlB1+Jus5mvMSM3ndnDq5Y9z842RPa6BVURQzZRaFrFrklErkUe93m/z6eDy6o4P0h3Qgw/G/
	7COMEbp1RqHNnkTrr26nwRvzw6356GyvoJ4/OpMU2b2OEWisKwz9/mN1ABwT1+gKLTpoUklwf40
	ih//QnnTpJD2EhalFbfXljaaDrrY+QHPNLkg5nSr5jfQlJjZqHolCH4wc0yXB+uIxVmqGOkEqVx
	9Dipq9NX0TF5oDH0Y8wTcSCrhbgm9U4VmibYBHJWwwmKgxl1/LcU7+ZGOa9FKtI0nCUGmhBKz9M
	xjAQIkRG8cshR7M4c78nBE8xVYmzFjTxYydllJZGZAZZs9vEzd26e2nPAYQTeLh3OgSt3NWYRWD
	I50e11K30pdfM3mpF0rWqxVgDQeThIRMTih8g3t/s9GbO1Lvi4+IGCKd6ueOsj7+z8ENw2QwbSd
	Vxh1hw/zH/+hO6wbh6PM01VzyMgyM54vy1SXFgx+xuQP0Ntta5UNPpfODHMg8EDjpyrv8idVTrY
	LQZKJqJojJFIXG09Y5jS2H/G+7apNv/ACxXIyiW8
X-Received: by 2002:a05:6000:2c07:b0:48f:bb47:3d68 with SMTP id ffacd0b85a97d-4e0422f642dmr4593759f8f.1.1796808763993;
        Wed, 09 Dec 2026 01:32:43 -0800 (PST)
Received: from dkdwn.home ([2a01:e0a:1084:71f0:11d4:e079:1531:50f5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm5506220f8f.46.2026.12.09.01.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:32:43 -0800 (PST)
From: dankdown10256.dev@gmail.com
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Sumit Kumar <sumit.kumar@oss.qualcomm.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	mhi@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	Lucas Poupeau <dankdown10256.dev@gmail.com>
Subject: [PATCH] bus: mhi: ep: clients: loopback: fix double free on multi-TRE DL buffers
Date: Wed,  9 Dec 2026 10:31:16 +0100
Message-ID: <20261209093116.39035-1-dankdown10256.dev@gmail.com>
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

From: Lucas Poupeau <dankdown10256.dev@gmail.com>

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
Signed-off-by: Lucas <dankdown10256.dev@gmail.com>
Signed-off-by: Lucas Poupeau <dankdown10256.dev@gmail.com>
---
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

