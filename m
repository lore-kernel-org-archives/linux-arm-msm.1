Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798150027;
	b=iguU7kmXa4PU1uresGZhTZy3W5C3XoMd6NCl/LfTD0OSqN09OgjAVaAT7vgsMayqubFq
	 0H/9BgJaaJZF6XI96Hu3Ka0hheVmrNTX2nrWuVdNcGwE8ya0FJYG2Pb5M2zww/ZNt4lG0
	 OAFoHOMNKy90273fu5t5hJgZDFSJlesdQUk3nyLEb1kdrvC0rmneLeStuGAEnyENOGj0E
	 HzsbIaxas06dCasmpBB9VOSLro6vtP9lgMTiI3cM3MeqDnDqMo8H68JdvZVtmtpPRaKIi
	 hHaJrmk/SQ23Pl3UoRtMRqp0l85ERQtmEEKKMPkvsY6/rXmB0may2U5e6XDmgFLtYvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pKTRqosPLQtf/QSbB4uuaXi2BZpoKvA0J+UeUgFAA2s=;
	b=zvozewcc+WWwwhdJ6RTaFtUJe6ulmnTnhI96Erv8eOj/zACY4WGkQlwFrFwjPVdLjndc
	 yXMXO+sljCFpxpFi4c2qBIB7i3ojFLrCiYYARZTgWQd4uhO/CPwK1FNn7n0klcaGQfKLd
	 SDFI57sGweUqESZ0Izvq8YsqnX5gnka1IGAOmkwmUraHmZMluVwOtK0/ciUhh7VFQIsa3
	 QwbHwxvqT9YmE8ohZuEwYYXlp+Cb9kSP8+eeLqIw9XYYXOUBt5bTAckuF2UDoGIbtTHje
	 bqJtTO3nNE1KOUwq9aSiq8Ns1PI8EmZA/jMqYU3Gx4hxH7Gpj6RnAvqGrCoP3XrUzEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejQpqp9y;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4EC6606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 22:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4EC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejQpqp9y
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efce145bdbso1837029f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 14:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798150025; x=1798754825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pKTRqosPLQtf/QSbB4uuaXi2BZpoKvA0J+UeUgFAA2s=;
        b=ejQpqp9yCdp9tcm/w20bWRfhKQ3FIy7OjEx/NCIznvrwHgkO9fNX70vnA8k0dtPTqD
         SKzl4QFXTjyoJingWLhAd5mlUhZ5Dg9rvZn6TVyajswv5CP628KccjGOA64asQpZFkZH
         fMM7ogda9Mv4VAsVSWuDBFhstLVJXRjrqF39vlQPAt13g+SbRzzHanS6yDY8M8qaqRO0
         NeOvVl9nXmJc/qOkitUIuKmE9y4le82fZo/VLj70DEkrfrerwfuS5CPgg9OHEGDbR7qh
         o5Le/e73jqV6sAJbmmty3kzwWfuPbF4bQjLslif2ImvrWpE2AGIGy0vNo1caoihY8TwV
         PNHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798150025; x=1798754825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pKTRqosPLQtf/QSbB4uuaXi2BZpoKvA0J+UeUgFAA2s=;
        b=uzAF8843J5urqt9jNd1Rss7pUPXFK+63gSeEPtCw+5TDq/27N2v7/6XFmR/xEyUtqL
         7+fqG8EWAkLg/5aT9kS0QkGsRsJp78U2d8Ful0wkxVWDI1j94JCAMXJsxkZiosZsbc5l
         xwnNWakP0PvONszQEzaBF7hfLJEaDWWoRgvg0KnzXPs8YyngmtsW+n/jl/8Nv4kM5vrL
         /5TFvYe9AYFY8DKgvdb9tu+9RANw8fmJ/WGB43nVQUOdbpD3FU1StmeAejn9v35Bh4k9
         qYzda2Euu0NeSMGhJ1QLoaG4W6ChpfRGwKyUk/1BALzmPmXdSJJZ5EMyYRz+u4gxQFYg
         BFfA==
X-Forwarded-Encrypted: i=1; AL+hErGiY7TMWbGkLBbHO0AL2Rj2G3cuMPoIXIfoJPWtdcfVP4RWvT6MP0U4Ll65OmTZawzZ2rbz0mPNViZPjfDE@vger.kernel.org
X-Gm-Message-State: AB4q+uHxzGt1mnfRD1B+kmAxwGgo0mTFaIqWwBWJotZv8ilUqbPJkhEr
	MT+vSB76MRBkbFOFrw9Ttx4lPPDEQoUoniEhNHwPvOTAISBXRHy1YQCl
X-Gm-Gg: AZFdTZfylNh7gaFrYYUWUAsh87RNcGayz0hiw7dk6VmZqQ/6uamNUWfwngWUY69KgaK
	gr1vd01+3NtXUpPOcDInNWncR/fjwtgGAXxUCn09dZvFumLS80ru5N8wuRVKCW9S2ISDVQTYvKD
	uIwzACmY8TYYTx1Jh4mQjsrHBvQ5/ocO090xN4TMz2Bsvo6uPgLU3kKylzxX7bILSlcs2474/nA
	9TeN1hjoVrIOr/Jt/BzSIaxdwfB/i5JM480Bu3UxcdzNrzFKl5KEFzssvRMwoDt6tO7efgNC/UA
	BBwZDfIwqxsR9ONDuG9XeIGB4Btf8oJVjpY5lFASoapfpefWqYOFFaiyJxe3izF7X5moNp/RseD
	vJU8zCG0NMoT1F85nZRs/kifbaewF16kxmdAZ8n09dZOViCx9apdxNVM+ZWFW612U9Dq8CQ7kQ1
	q+F51Vt+k/zFnPLXJR5Heko/pPS6SBimn0pPwziez3ZevKWygNHlKYgPDzO9Nh7fCvC3moXdHLQ
	62Nj1N/FHr+kJKgAD4Af7EOBROkl7qxRTTbBwe4mwF+fZGojoYKD8s+hQpkBGVfy/0Hiwyt309R
	kkhu7GDv2n+OgzgmiOw3luLtZdw9wQMdU2q/0AvX32IkZ/LEHymK0UhZrNIQUwoKk7q6aMTN/X/
	gw1m1NFuJlMVFQ9nKeIPtS2tDqeC96Zvg1FcFV0+C1I63n+avHUJEkM1vJSxji8jWcF9Y
X-Received: by 2002:a05:6000:2dc7:b0:4a7:35af:c83c with SMTP id ffacd0b85a97d-4f00dc04f6fmr18071279f8f.43.1798150024972;
        Thu, 24 Dec 2026 14:07:04 -0800 (PST)
Received: from hermes-agent.lan (136.red-80-29-143.dynamicip.rima-tde.net. [80.29.143.136])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm10981280f8f.14.2026.12.24.14.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:07:04 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH] misc: fastrpc: do not use the DMA API after the channel is removed
Date: Thu, 24 Dec 2026 22:06:47 +0000
Message-ID: <20261224220647.289033-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

A fastrpc_user outlives the channel while its file is open. Its maps and
buffers are then released through session devices that
fastrpc_rpmsg_remove() has already removed and that have lost their
IOMMU: dma_direct_unmap_sg() takes the IOVA for a physical address, and
dma_free_coherent() would free the wrong pages. On a Surface Pro 11
(X1E80100) this is an Oops in dcache_inval_poc() when the CDSP is stopped
while cdsprpcd is blocked in an invoke.

It was hidden while the pending context of such a daemon was leaked on
channel removal, which kept the user alive for ever.

Take a rwsem for reading around the DMA API calls on those devices, and
mark the channel dead under the write side before they are removed. After
that maps are only detached, and buffers are leaked: user space may still
have them mapped.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Tested on 7.3.10 with this change backported, except the hunk in the probe
    error path: 2 test_resume cycles and 3 hibernations, no Oops; without it,
    the Oops above. On linux-next, and for that hunk, it is only compile tested.

 drivers/misc/fastrpc.c | 99 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 91 insertions(+), 8 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 283521a70ecf..dca90e442de9 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -19,6 +19,7 @@
 #include <linux/sort.h>
 #include <linux/of_platform.h>
 #include <linux/rpmsg.h>
+#include <linux/rwsem.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -336,6 +337,13 @@ struct fastrpc_channel_ctx {
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
+	/*
+	 * Read side: DMA API calls on the session devices and on the rpmsg
+	 * device. Write side: fastrpc_dma_kill(), which sets dma_dead before
+	 * those devices go away.
+	 */
+	struct rw_semaphore dma_sem;
+	bool dma_dead;
 	bool secure;
 	bool unsigned_support;
 	bool poll_mode_supported;
@@ -393,6 +401,47 @@ static inline u64 fastrpc_sid_offset(struct fastrpc_channel_ctx *cctx,
 	return (u64)sctx->sid << cctx->soc_data->sid_pos;
 }
 
+/*
+ * A fastrpc_user, and with it its maps and buffers, can outlive the channel:
+ * the file stays open after fastrpc_rpmsg_remove() has removed the session
+ * devices. The DMA API must not be used on them from then on, so buffers
+ * that are still around at that point are leaked.
+ */
+static bool fastrpc_dma_get(struct fastrpc_channel_ctx *cctx)
+{
+	down_read(&cctx->dma_sem);
+	if (cctx->dma_dead) {
+		up_read(&cctx->dma_sem);
+		return false;
+	}
+	return true;
+}
+
+/* For callers that may hold a dma-buf reservation lock */
+static bool fastrpc_dma_tryget(struct fastrpc_channel_ctx *cctx)
+{
+	if (!down_read_trylock(&cctx->dma_sem))
+		return false;
+	if (cctx->dma_dead) {
+		up_read(&cctx->dma_sem);
+		return false;
+	}
+	return true;
+}
+
+static void fastrpc_dma_put(struct fastrpc_channel_ctx *cctx)
+{
+	up_read(&cctx->dma_sem);
+}
+
+/* Wait for DMA API calls in flight and refuse new ones */
+static void fastrpc_dma_kill(struct fastrpc_channel_ctx *cctx)
+{
+	down_write(&cctx->dma_sem);
+	cctx->dma_dead = true;
+	up_write(&cctx->dma_sem);
+}
+
 static void fastrpc_free_map(struct kref *ref)
 {
 	struct fastrpc_map *map;
@@ -417,8 +466,11 @@ static void fastrpc_free_map(struct kref *ref)
 				return;
 			}
 		}
-		dma_buf_unmap_sgt_unlocked(map->attach, map->table,
-					   DMA_BIDIRECTIONAL);
+		if (fastrpc_dma_get(map->fl->cctx)) {
+			dma_buf_unmap_sgt_unlocked(map->attach, map->table,
+						   DMA_BIDIRECTIONAL);
+			fastrpc_dma_put(map->fl->cctx);
+		}
 		dma_buf_detach(map->buf, map->attach);
 		dma_buf_put(map->buf);
 	}
@@ -486,8 +538,15 @@ static void fastrpc_buf_free(struct fastrpc_buf *buf)
 	if (!buf)
 		return;
 
-	dma_free_coherent(buf->dev, buf->size, buf->virt,
-			  fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr));
+	if (fastrpc_dma_get(buf->fl->cctx)) {
+		dma_free_coherent(buf->dev, buf->size, buf->virt,
+				  fastrpc_ipa_to_dma_addr(buf->fl->cctx,
+							  buf->dma_addr));
+		fastrpc_dma_put(buf->fl->cctx);
+	} else {
+		pr_warn_ratelimited("fastrpc: channel removed, leaking a %llu byte buffer\n",
+				    buf->size);
+	}
 	kfree(buf);
 }
 
@@ -511,8 +570,11 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 	buf->dev = dev;
 	buf->raddr = 0;
 
-	buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_addr,
-				       GFP_KERNEL);
+	if (fastrpc_dma_get(fl->cctx)) {
+		buf->virt = dma_alloc_coherent(dev, buf->size, &buf->dma_addr,
+					       GFP_KERNEL);
+		fastrpc_dma_put(fl->cctx);
+	}
 	if (!buf->virt) {
 		mutex_destroy(&buf->lock);
 		kfree(buf);
@@ -889,9 +951,14 @@ static int fastrpc_dma_buf_attach(struct dma_buf *dmabuf,
 	if (!a)
 		return -ENOMEM;
 
+	if (!fastrpc_dma_tryget(buffer->fl->cctx)) {
+		kfree(a);
+		return -ENODEV;
+	}
 	ret = dma_get_sgtable(buffer->dev, &a->sgt, buffer->virt,
 			      fastrpc_ipa_to_dma_addr(buffer->fl->cctx, buffer->dma_addr),
 			      buffer->size);
+	fastrpc_dma_put(buffer->fl->cctx);
 	if (ret < 0) {
 		dev_err(buffer->dev, "failed to get scatterlist from DMA API\n");
 		kfree(a);
@@ -936,11 +1003,17 @@ static int fastrpc_mmap(struct dma_buf *dmabuf,
 {
 	struct fastrpc_buf *buf = dmabuf->priv;
 	size_t size = vma->vm_end - vma->vm_start;
+	int ret;
 
 	dma_resv_assert_held(dmabuf->resv);
 
-	return dma_mmap_coherent(buf->dev, vma, buf->virt,
-				 fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	if (!fastrpc_dma_tryget(buf->fl->cctx))
+		return -ENODEV;
+	ret = dma_mmap_coherent(buf->dev, vma, buf->virt,
+				fastrpc_ipa_to_dma_addr(buf->fl->cctx, buf->dma_addr), size);
+	fastrpc_dma_put(buf->fl->cctx);
+
+	return ret;
 }
 
 static const struct dma_buf_ops fastrpc_dma_buf_ops = {
@@ -983,14 +1056,21 @@ static int fastrpc_map_attach(struct fastrpc_user *fl, int fd,
 		goto get_err;
 	}
 
+	if (!fastrpc_dma_get(fl->cctx)) {
+		err = -EPIPE;
+		goto attach_err;
+	}
+
 	map->attach = dma_buf_attach(map->buf, sess->dev);
 	if (IS_ERR(map->attach)) {
 		dev_err(sess->dev, "Failed to attach dmabuf\n");
 		err = PTR_ERR(map->attach);
+		fastrpc_dma_put(fl->cctx);
 		goto attach_err;
 	}
 
 	table = dma_buf_map_sgt_unlocked(map->attach, DMA_BIDIRECTIONAL);
+	fastrpc_dma_put(fl->cctx);
 	if (IS_ERR(table)) {
 		err = PTR_ERR(table);
 		goto map_err;
@@ -2909,6 +2989,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	rdev->dma_mask = &data->dma_mask;
 	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
 	INIT_LIST_HEAD(&data->users);
+	init_rwsem(&data->dma_sem);
 	spin_lock_init(&data->lock);
 	idr_init(&data->ctx_idr);
 	data->domain_id = domain_id;
@@ -2982,6 +3063,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&data->lock, flags);
 
+	fastrpc_dma_kill(data);
 	of_platform_depopulate(rdev);
 	fastrpc_remote_heap_release(data, rpdev);
 	fastrpc_channel_ctx_put(data);
@@ -3014,6 +3096,7 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 
 	fastrpc_remote_heap_release(cctx, rpdev);
 
+	fastrpc_dma_kill(cctx);
 	fastrpc_cb_devices_destroy(rpdev);
 
 	fastrpc_channel_ctx_put(cctx);

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0

