Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728929;
	b=fmAVAVsgEOPcOpHQatEippBvfT4+M+/QBr0NqUpIEa3jVSTjcgEAs205s4S5ubsinb93
	 6iLrJ4eRnjgh1xXrxFGTKn0Ekc4czHeGzNIDPrdYlmLpAOGcr4ImRpfhQHYUG8DZ8NX48
	 9kZzSAL51JJyDKgRW6JkPY0b/3DaQGGicotPKmJQKvLRw7MQN+87ysaE0irLHFO73Ga2R
	 vmn7ZbQ7s4i88DtUibbhZuZdunZERtY3lgao4YkYWWGGHI/KllW6DOd60/g2T/OqF5RU/
	 NxBL5DLsqZJhhoWTQMVYMTIT0q+OemuCl3Z3zaxDRxN7mK2lxx11sUgtRUJUsb8t70g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728929;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=pGOF8EZLIlJZn3MT3mkLYjjvdGV72g0tx2V7o2ohI5c=;
	b=Hmezft3WOFLIIfxR0vW+YggAFuvjBGsZV7h6wbT8ueijFmriULB9gTbzBMJO/fRJ9FVY
	 5Jh8hsHokWFwMqEv7PfxFBVxCVZQuiC0MYRnWSrCoy1v5xjZlv+f1ePF4Q6FbbS6RlGcz
	 3yfAfTRMHU6Y8SLD33dIHugJvCqTobfnLWHXAJDRKSzCcUhJqPu1l8y/ugheYKpPsj69K
	 nHNTgG0VHlwMvsi+UCTPAzG7YBISeRLkYQ4jNXuGL4MjasLWPPurN+nENdMUksS/PrPJU
	 GGUar5iCdnfRJ9Ti+PrPf9X8GvbUIFGq04jAY+UEkDYJcnvRo2oNMg5sDmhLQQFOhkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bqN3dHNb;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BA2606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 14:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89BA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bqN3dHNb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=pGOF8EZLIlJZn3MT3mkLYjjvdGV72g0tx2V7o2ohI5c=;
	b=bqN3dHNbXEeYD6L8VMKRBG7OG4nFpNVsRCjwjk6IraseOmV0zC9ykE8ML/VfRx
	+RntUfwsEdk79Gk/LYJkafXlN3ekH4CMSDrVeZUI8ai4uivn6MRY/CM3jVcly/ej
	2C8JX6jagS2Y1nGX424ZIWtcK2nkS4DCrOKgB1pEQkYxc=
From: Hao Liu <15515732093@163.com>
To: jeff.hugo@oss.qualcomm.com, carl.vanderlip@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject: [PATCH v3] accel/qaic: bound attach-slice entry processing
Date: Thu, 31 Dec 2026 14:54:56 +0000
Message-ID: <590cb0382c2a4c2bbcab2c46f9c66b0a.v3.15515732093@163.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wDnPxLCbDZrZJyGSg--.15265S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF1UZryrZw1fCryUWFW8Xrb_yoW3ur45pF
	WrAas0qr45trWIgrWjq39rA3WYkwn293y8Kry8G3sayw1YywnYga4YyFyYkF1rJ34kCF13
	tFnFq3WY9r4UAaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U6wZxUUUUU=
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbDAQa0rGs2bMbceAAA3M

 drivers/accel/qaic/qaic_data.c |  155 ++++++++++++++++++++++++----------------
 1 file changed, 92 insertions(+), 63 deletions(-)

v3: Narrow the patch to attach-slice bounds after Sashiko review. Share
SG range traversal between precheck and cloning, add overflow-safe range
validation and capacity early-stop, and document the 4096-entry budget as
an intentional per-ioctl processing limit rather than a hardware bound.
The clone change is limited to using the shared locator and skipping
zero-length SG entries while copying the selected range.
v2 to v3: The SG locator skips zero-length SG entries consistently in
precheck and cloning, with capacity early-stop at remaining DBC entries.

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index 9ae0a82..f3aadef 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -53,6 +53,7 @@
 		})
 #define NUM_EVENTS	128
 #define NUM_DELAYS	10
+#define QAIC_MAX_ATTACH_SLICE_ENTRIES	4096
 #define fifo_at(base, offset) ((base) + (offset) * get_dbc_req_elem_size())
 
 static unsigned int wait_exec_default_timeout_ms = 5000; /* 5 sec default */
@@ -171,48 +172,71 @@ static void free_slice(struct kref *kref)
 	kfree(slice);
 }
 
-static int clone_range_of_sgt_for_slice(struct qaic_device *qdev, struct sg_table **sgt_out,
-					struct sg_table *sgt_in, u64 size, u64 offset)
+struct qaic_sg_range {
+	struct scatterlist *first;
+	struct scatterlist *last;
+	unsigned int first_offset;
+	unsigned int last_offset;
+	unsigned int nents;
+};
+
+/* Locate the non-empty SG entries covering the half-open range [offset, end). */
+static int qaic_walk_sg_range(struct sg_table *sgt_in, u64 size, u64 offset,
+			      unsigned int limit, struct qaic_sg_range *range)
 {
-	struct scatterlist *sg, *sgn, *sgf, *sgl;
-	unsigned int len, nents, offf, offl;
-	struct sg_table *sgt;
+	struct scatterlist *sg;
+	u64 end;
+	size_t next_len;
 	size_t total_len;
-	int ret, j;
-
-	/* find out number of relevant nents needed for this mem */
-	total_len = 0;
-	sgf = NULL;
-	sgl = NULL;
-	nents = 0;
-	offf = 0;
-	offl = 0;
+	unsigned int len;
+	int j;
 
 	size = size ? size : PAGE_SIZE;
+	if (check_add_overflow(offset, size, &end) || end > SIZE_MAX)
+		return -EINVAL;
+
+	memset(range, 0, sizeof(*range));
+	total_len = 0;
 	for_each_sgtable_dma_sg(sgt_in, sg, j) {
 		len = sg_dma_len(sg);
-
 		if (!len)
 			continue;
-		if (offset >= total_len && offset < total_len + len) {
-			sgf = sg;
-			offf = offset - total_len;
+		if (check_add_overflow(total_len, (size_t)len, &next_len))
+			return -EINVAL;
+		if (!range->first && offset >= total_len && offset < next_len) {
+			range->first = sg;
+			range->first_offset = offset - total_len;
 		}
-		if (sgf)
-			nents++;
-		if (offset + size >= total_len &&
-		    offset + size <= total_len + len) {
-			sgl = sg;
-			offl = offset + size - total_len;
+		if (range->first && end > total_len && end <= next_len) {
+			range->last = sg;
+			range->last_offset = end - total_len;
+			range->nents++;
+			if (range->nents > limit)
+				return -ENOSPC;
 			break;
 		}
-		total_len += len;
+		if (range->first)
+			range->nents++;
+		if (range->first && range->nents > limit)
+			return -ENOSPC;
+		total_len = next_len;
 	}
 
-	if (!sgf || !sgl) {
-		ret = -EINVAL;
+	return range->first && range->last ? 0 : -EINVAL;
+}
+
+static int clone_range_of_sgt_for_slice(struct qaic_device *qdev, struct sg_table **sgt_out,
+					struct sg_table *sgt_in, u64 size, u64 offset)
+{
+	struct scatterlist *sg, *sgn;
+	struct qaic_sg_range range;
+	struct sg_table *sgt;
+	unsigned int offf;
+	int ret, j;
+
+	ret = qaic_walk_sg_range(sgt_in, size, offset, UINT_MAX, &range);
+	if (ret)
 		goto out;
-	}
 
 	sgt = kzalloc_obj(*sgt);
 	if (!sgt) {
@@ -220,24 +244,27 @@ static int clone_range_of_sgt_for_slice(struct qaic_device *qdev, struct sg_tabl
 		goto out;
 	}
 
-	ret = sg_alloc_table(sgt, nents, GFP_KERNEL);
+	ret = sg_alloc_table(sgt, range.nents, GFP_KERNEL);
 	if (ret)
 		goto free_sgt;
 
 	/* copy relevant sg node and fix page and length */
-	sgn = sgf;
+	sgn = range.first;
 	for_each_sgtable_dma_sg(sgt, sg, j) {
+		while (!sg_dma_len(sgn))
+			sgn = sg_next(sgn);
 		memcpy(sg, sgn, sizeof(*sg));
-		if (sgn == sgf) {
+		if (sgn == range.first) {
+			offf = range.first_offset;
 			sg_dma_address(sg) += offf;
 			sg_dma_len(sg) -= offf;
 			sg_set_page(sg, sg_page(sgn), sg_dma_len(sg), offf);
 		} else {
 			offf = 0;
 		}
-		if (sgn == sgl) {
-			sg_dma_len(sg) = offl - offf;
-			sg_set_page(sg, sg_page(sgn), offl - offf, offf);
+		if (sgn == range.last) {
+			sg_dma_len(sg) = range.last_offset - offf;
+			sg_set_page(sg, sg_page(sgn), range.last_offset - offf, offf);
 			sg_mark_end(sg);
 			break;
 		}
@@ -972,22 +999,37 @@ static int qaic_attach_slicing_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 				  struct qaic_attach_slice_hdr *hdr,
 				  struct qaic_attach_slice_entry *slice_ent)
 {
+	struct qaic_sg_range range;
 	int ret, i;
 
 	for (i = 0; i < hdr->count; i++) {
-		ret = qaic_map_one_slice(qdev, bo, &slice_ent[i]);
-		if (ret) {
-			qaic_free_slices_bo(bo);
-			return ret;
+		if (bo->total_slice_nents > bo->dbc->nelem) {
+			ret = -ENOSPC;
+			goto free_slices;
 		}
+
+		ret = qaic_walk_sg_range(bo->sgt, slice_ent[i].size,
+					 slice_ent[i].offset,
+					 bo->dbc->nelem - bo->total_slice_nents,
+					 &range);
+		if (ret)
+			goto free_slices;
+
+		ret = qaic_map_one_slice(qdev, bo, &slice_ent[i]);
+		if (ret)
+			goto free_slices;
 	}
 
 	if (bo->total_slice_nents > bo->dbc->nelem) {
-		qaic_free_slices_bo(bo);
-		return -ENOSPC;
+		ret = -ENOSPC;
+		goto free_slices;
 	}
 
 	return 0;
+
+free_slices:
+	qaic_free_slices_bo(bo);
+	return ret;
 }
 
 int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_file *file_priv)
@@ -998,18 +1040,11 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 	struct dma_bridge_chan	*dbc;
 	struct drm_gem_object *obj;
 	struct qaic_device *qdev;
-	unsigned long arg_size;
 	struct qaic_user *usr;
-	u8 __user *user_data;
 	struct qaic_bo *bo;
 	int ret;
 
-	if (args->hdr.count == 0)
-		return -EINVAL;
-
-	if (check_mul_overflow((unsigned long)args->hdr.count,
-			       (unsigned long)sizeof(*slice_ent),
-			       &arg_size))
+	if (args->hdr.count == 0 || args->hdr.count > QAIC_MAX_ATTACH_SLICE_ENTRIES)
 		return -EINVAL;
 
 	if (!(args->hdr.dir == DMA_TO_DEVICE || args->hdr.dir == DMA_FROM_DEVICE))
@@ -1018,6 +1053,11 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 	if (args->data == 0)
 		return -EINVAL;
 
+	slice_ent = vmemdup_array_user(u64_to_user_ptr(args->data), args->hdr.count,
+				       sizeof(*slice_ent));
+	if (IS_ERR(slice_ent))
+		return PTR_ERR(slice_ent);
+
 	usr = file_priv->driver_priv;
 	usr_rcu_id = srcu_read_lock(&usr->qddev_lock);
 	if (!usr->qddev) {
@@ -1037,18 +1077,10 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 		goto unlock_dev_srcu;
 	}
 
-	user_data = u64_to_user_ptr(args->data);
-
-	slice_ent = memdup_user(user_data, arg_size);
-	if (IS_ERR(slice_ent)) {
-		ret = PTR_ERR(slice_ent);
-		goto unlock_dev_srcu;
-	}
-
 	obj = drm_gem_object_lookup(file_priv, args->hdr.handle);
 	if (!obj) {
 		ret = -ENOENT;
-		goto free_slice_ent;
+		goto unlock_dev_srcu;
 	}
 
 	ret = qaic_validate_req(qdev, slice_ent, args->hdr.count, obj->size);
@@ -1092,11 +1124,8 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 	list_add_tail(&bo->bo_list, &bo->dbc->bo_lists);
 	srcu_read_unlock(&dbc->ch_lock, rcu_id);
 	mutex_unlock(&bo->lock);
-	kfree(slice_ent);
-	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
-	srcu_read_unlock(&usr->qddev_lock, usr_rcu_id);
-
-	return 0;
+	ret = 0;
+	goto free_slice_ent;
 
 unprepare_bo:
 	qaic_unprepare_bo(qdev, bo);
@@ -1107,7 +1136,7 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct drm_fi
 put_bo:
 	drm_gem_object_put(obj);
 free_slice_ent:
-	kfree(slice_ent);
+	kvfree(slice_ent);
 unlock_dev_srcu:
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 unlock_usr_srcu:

