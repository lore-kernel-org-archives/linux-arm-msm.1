Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686941;
	b=T6aF1gYWt/x7kJIUc27O5TFrMhhbk44mVgkWO88uHqD3dOvkB611rn0dYviY/dTUx6EH
	 6nvabLFZxeAvnZRBwR8l9FhHl1Td22po5vthFf1OI0baZvFiWfeTN5z8G4mUaub1noCEj
	 TtkFA1ZxUzSPdiiUgwIdvNIjbIoFwlHEZNhPbD9AnpJuvqVHD0N2wO/NhbFIoOUAS5KMA
	 JWSipbOxrrxO5UJ/V4DDMfow+fAamS2A36+kTF41nV4YvLV8GTcQ3G1riWd5Ib3O6dsAC
	 RS3R9lb9pCjIU9fMbTtJ0Q587Y1X344z3GpR6hDRoi/lenvmNM9wvuCVJKgga6y3v7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686941;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=D95x76OigoLiuAg03WnAMSMh80ykKbHA6794r3gDXZE=;
	b=BWgnqI6du7w/5+vRW9laopxU8mnnjtynYRX/fRYgsMLoEL4vxmrYeLGfp0XeOsu3+Pgd
	 34M7TQopGG2QCWOwJzJK7sWssgXiiAzQzaZy5siSJXPNKb/EdoxKM06nfrpxQoXzm8862
	 XHN6EV+5eukoDsNSNaYOh5xBZA0bGlrz2YxRXtiUneSwab5u7+G5grHKmrFriIHBMKJg2
	 pwEc7aRMgMT/HoHprac2dW26wMRMdz3IiILOci2R89GeCHRFBvCOfwrnZgldmXjG1Blcp
	 o+LdYWjbbF4IBvQo27lFnRlyGBG5UF/CbOJ3PjBG26WpoyCJQx/jAGawCmng29DCdPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RUbtla5I;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970EF606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970EF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RUbtla5I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=D95x76OigoLiuAg03WnAMSMh80ykKbHA6794r3gDXZE=;
	b=RUbtla5IrmTYrNWw9vWd1N8tigsFBZWivq2epKhBDr+IqdVX/6EFEKW7lAzPYq
	RPuhtiROslQ7EY+QXGxeiDdsQ8Aru4CgYO9jM/GhHnJK4KEpAa6lucCc3wmT4EsZ
	ODCkHUUCtmH7Aq2HZRgBHiX7BtN9kPcnuLn8lH/3pbNOU=
From: Hao Liu <15515732093@163.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Rob Herring (Arm) <robh@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>,
 Oded Gabbay <ogabbay@kernel.org>
Cc: Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org
Subject:
 [PATCH 1/2] accel/qaic: cap the number of entries in count-based ioctls
Date: Thu, 31 Dec 2026 03:15:00 +0000
Message-ID: <6d55d8bf-d528-49c1-b357-2be9b204b528@163.com>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:PygvCgCX1pC2yDVrbx75Ow--.61192S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtw13Gry7Ar17Cw1rWw4xtFb_yoWxXF1xpF
	Z5ZFyYqrZ8JrWxWry2va4DAw1Fgw48C3y5Jr97K34rAF12grn5Wa4YkryDJr1Fy34xAFZI
	qF9F9FZY9F1UJF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joLvtUUUUU=
X-CM-SenderInfo: zprvkiavxtjimztbiqqrwthudrp/xtbDAhqIgGs1yLqZCAAA3t

The attach-slice, execute/partial-execute and perf-stats ioctls take a
user-controlled hdr.count and use it, unbounded, to size a
memdup_user()/memdup_array_user() allocation and to drive loops over
the copied array. memdup_*() is kmalloc-backed, so a count that asks
for more than KMALLOC_MAX_SIZE triggers the allocator's WARN and a
huge-allocation failure path instead of a clean error; the loops also
iterate with a signed int against the unsigned count. A local user
with access to the accel device can trigger the WARN at will, e.g.
QAIC_EXECUTE with count =3D 0xffffffff.

Cap the count at 1M entries, the same bound drm/syncobj adopted for
its handle arrays, and switch the three allocations to kvmalloc so
the largest legitimate request (1M attach-slice entries) does not
need physically contiguous memory. Counts above the cap are rejected
with -EINVAL before any allocation. No legitimate workload attaches,
executes or queries anywhere near 1M BOs/slices in one ioctl; the
device FIFO depth bounds useful execute batches far below that.

Signed-off-by: Hao Liu <15515732093@163.com>

---
 drivers/accel/qaic/qaic_data.c | 64 ++++++++++++++++++++++++++++++++++++++++=
+++++++++---------------
 1 file changed, 49 insertions(+), 15 deletions(-)

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index 988b846..34c5d5a 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -17,11 +17,13 @@
 #include <linux/moduleparam.h>
 #include <linux/overflow.h>
 #include <linux/scatterlist.h>
+#include <linux/sizes.h>
 #include <linux/spinlock.h>
 #include <linux/srcu.h>
 #include <linux/string.h>
 #include <linux/types.h>
 #include <linux/uaccess.h>
+#include <linux/vmalloc.h>
 #include <linux/wait.h>
 #include <drm/drm_file.h>
 #include <drm/drm_gem.h>
@@ -990,6 +992,14 @@ static int qaic_attach_slicing_bo(struct qaic_device *qd=
ev, struct qaic_bo *bo,
 	return 0;
 }
=20
+/*
+ * Upper bound on the number of entries a single count-based ioctl
+ * (attach slice, execute, perf stats) may carry. Matches the 1M cap
+ * drm/syncobj applies to its user handle arrays; keeps the copied
+ * array allocation and the signed-int loops over it bounded.
+ */
+#define QAIC_MAX_IOCTL_ENTRIES	SZ_1M
+
 int qaic_attach_slice_bo_ioctl(struct drm_device *dev, void *data, struct dr=
m_file *file_priv)
 {
 	struct qaic_attach_slice_entry *slice_ent;
@@ -1004,7 +1014,8 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, =
void *data, struct drm_fi
 	struct qaic_bo *bo;
 	int ret;
=20
-	if (args->hdr.count =3D=3D 0)
+	if (args->hdr.count =3D=3D 0 ||
+	    args->hdr.count > QAIC_MAX_IOCTL_ENTRIES)
 		return -EINVAL;
=20
 	if (check_mul_overflow((unsigned long)args->hdr.count,
@@ -1039,12 +1050,17 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev=
, void *data, struct drm_fi
=20
 	user_data =3D u64_to_user_ptr(args->data);
=20
-	slice_ent =3D memdup_user(user_data, arg_size);
-	if (IS_ERR(slice_ent)) {
-		ret =3D PTR_ERR(slice_ent);
+	slice_ent =3D kvmalloc(arg_size, GFP_KERNEL);
+	if (!slice_ent) {
+		ret =3D -ENOMEM;
 		goto unlock_dev_srcu;
 	}
=20
+	if (copy_from_user(slice_ent, user_data, arg_size)) {
+		ret =3D -EFAULT;
+		goto free_slice_ent;
+	}
+
 	obj =3D drm_gem_object_lookup(file_priv, args->hdr.handle);
 	if (!obj) {
 		ret =3D -ENOENT;
@@ -1092,7 +1108,7 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, =
void *data, struct drm_fi
 	list_add_tail(&bo->bo_list, &bo->dbc->bo_lists);
 	srcu_read_unlock(&dbc->ch_lock, rcu_id);
 	mutex_unlock(&bo->lock);
-	kfree(slice_ent);
+	kvfree(slice_ent);
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 	srcu_read_unlock(&usr->qddev_lock, usr_rcu_id);
=20
@@ -1107,7 +1123,7 @@ int qaic_attach_slice_bo_ioctl(struct drm_device *dev, =
void *data, struct drm_fi
 put_bo:
 	drm_gem_object_put(obj);
 free_slice_ent:
-	kfree(slice_ent);
+	kvfree(slice_ent);
 unlock_dev_srcu:
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 unlock_usr_srcu:
@@ -1371,12 +1387,19 @@ static int __qaic_execute_bo_ioctl(struct drm_device =
*dev, void *data, struct dr
 	received_ts =3D ktime_get_ns();
=20
 	size =3D is_partial ? sizeof(struct qaic_partial_execute_entry) : sizeof(*e=
xec);
-	if (args->hdr.count =3D=3D 0)
+	if (args->hdr.count =3D=3D 0 ||
+	    args->hdr.count > QAIC_MAX_IOCTL_ENTRIES)
 		return -EINVAL;
=20
-	exec =3D memdup_array_user(u64_to_user_ptr(args->data), args->hdr.count, si=
ze);
-	if (IS_ERR(exec))
-		return PTR_ERR(exec);
+	exec =3D kvmalloc_array(args->hdr.count, size, GFP_KERNEL);
+	if (!exec)
+		return -ENOMEM;
+
+	if (copy_from_user(exec, u64_to_user_ptr(args->data),
+			   args->hdr.count * size)) {
+		kvfree(exec);
+		return -EFAULT;
+	}
=20
 	usr =3D file_priv->driver_priv;
 	usr_rcu_id =3D srcu_read_lock(&usr->qddev_lock);
@@ -1450,7 +1473,7 @@ static int __qaic_execute_bo_ioctl(struct drm_device *d=
ev, void *data, struct dr
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 unlock_usr_srcu:
 	srcu_read_unlock(&usr->qddev_lock, usr_rcu_id);
-	kfree(exec);
+	kvfree(exec);
 	return ret;
 }
=20
@@ -1843,12 +1866,23 @@ int qaic_perf_stats_bo_ioctl(struct drm_device *dev, =
void *data, struct drm_file
 		goto unlock_dev_srcu;
 	}
=20
-	ent =3D memdup_array_user(u64_to_user_ptr(args->data), args->hdr.count, siz=
eof(*ent));
-	if (IS_ERR(ent)) {
-		ret =3D PTR_ERR(ent);
+	if (args->hdr.count > QAIC_MAX_IOCTL_ENTRIES) {
+		ret =3D -EINVAL;
 		goto unlock_dev_srcu;
 	}
=20
+	ent =3D kvmalloc_objs(*ent, args->hdr.count, GFP_KERNEL);
+	if (!ent) {
+		ret =3D -ENOMEM;
+		goto unlock_dev_srcu;
+	}
+
+	if (copy_from_user(ent, u64_to_user_ptr(args->data),
+			   args->hdr.count * sizeof(*ent))) {
+		ret =3D -EFAULT;
+		goto free_ent;
+	}
+
 	for (i =3D 0; i < args->hdr.count; i++) {
 		obj =3D drm_gem_object_lookup(file_priv, ent[i].handle);
 		if (!obj) {
@@ -1893,7 +1927,7 @@ int qaic_perf_stats_bo_ioctl(struct drm_device *dev, vo=
id *data, struct drm_file
 		ret =3D -EFAULT;
=20
 free_ent:
-	kfree(ent);
+	kvfree(ent);
 unlock_dev_srcu:
 	srcu_read_unlock(&qdev->dev_lock, qdev_rcu_id);
 unlock_usr_srcu:
--=20
2.47.0

