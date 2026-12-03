Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317545;
	b=gw+HOHL9HAy2dKJczZh58M2b3Ea2Qs0fP7ySd5q2xJJtYN1u7A3s6vG4iD0DLGD1u3Tj
	 /1omR75XKvEVKxSckyV2zcnNON0g+CAFqcblDhbpH2xcK/r/3+patlTCIWEzFehaGZbPz
	 ItGRwcONdWNireEm5CM12XW1I7GoIfeocSEgJ9Vx8/nZkmPLVSuAF+mZGXxfvW13Uhwur
	 abMoCWNq9sLTbLyhgY4LzLWaoPt2sRMQeWci/DPVGV0fp5ucBtJ7NbdtOZrio6/NVnLOw
	 3jVOjEh2ZbqdhnVvdtPOSfTDX7VmMxGMdhs9JZdspMCRUQEQ4sXSpVRO+0xuQtXuKCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0cmEWEYCfu/yVHlo6Lr5uyymJ8p6x0sokNpZ00iZ9Ik=;
	b=QGGnSqQ0CyCKF1qhs1FdHvGTQ1xblL2GIr+yqpi0AREXF9LMOg+FTyv+f7ThlIQlkyA3
	 /tPIYlUyRQ6kqHSTYuxZHVAlHvjim7XbZ3f0Ry9neyJLirh3IT9mDfaOjs0CkRWbahnNb
	 IA0TvBwCf8vRcVEySXJBvkNHJGqd5ixmu8OSxccb8Zqy8QnrGP1iVKJZZjm/a59QTY5b1
	 neeOnTFXs3LCTdV9F5/SodaCi4/2uJ09xBmAA5N85q6jFSTNxx5bwaobO/7WJjGZzFcQo
	 U8oD41/mn+QTMx0BAPXLS3bExBzBHkKGE0pgkzMQ/NRKv8eYaDAQHgUQBMyryRg1zJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kh4a1FRV;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F312606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 17:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F312606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kh4a1FRV
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3adef977ad9so109181151fa.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 09:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796317543; x=1796922343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0cmEWEYCfu/yVHlo6Lr5uyymJ8p6x0sokNpZ00iZ9Ik=;
        b=Kh4a1FRVv5Zzd3lpinapnxa92EdkVUrwWmpC9BtanjCKDMftUW3ctR5aKbPmB0U70P
         rYnpVhrXro08DZatUAaujoOyqZOC1jEe3PggZBGV4+/2fpxDgL95iHEyX3L2yAhAgNsK
         1qUICSL/eVM7L6+W6HxkOo7GvU3K4sFm0CI/Y91BhZNlKkPGHumODgGXAa3TOom8Cy/A
         M4rP5ANRgoD7lqaLienFWq4jyWTulM398I/0KX/OyGhITb4O00IFh+jMoGuwAInQ4mma
         le4fVplepC01Vc34OlGAn9GfSzIJHtTxv7CcqIPO5eakfJw2OG9r9U2i8ITnQVQvtXtC
         cWsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317543; x=1796922343;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0cmEWEYCfu/yVHlo6Lr5uyymJ8p6x0sokNpZ00iZ9Ik=;
        b=RJxHNTd4Jttqsh9LTIqHuIjZCpdzBo4fNx+AQMKcWc+cdMdqIDqRW3BY37PvTSjy3M
         UqOd/vrwM1lo/bt3OS60wSUxlOtUqAWB+aQNxJP2vd37ISQt3pmDvWt4p0rh2zxavTvR
         K4BrrFS47HCvXND+zTCUW96DM0IFmjAUcMKWNWFmlGdcYp8J5xhioiUZAokVWkZ+t/ll
         JRMlUxjSaAxldRRIU9TkzAS4Q8vsVQyj19zCpMLiesyxg2e0uhOzX6rITQJ/jjNJWn6T
         4R2VBWqrHB0zvBnI29OafF0auHyQ2PvuBBkautkzW5+YCk29tcUaNhYW9Vo0ENUhzNYp
         Nc7w==
X-Forwarded-Encrypted: i=1; AL+hErGRuDM3+WmdAKhaAGpVEdXK9YDa3HVgQvb9TlUde8bR4aKZp0x4kaCKR0KuEu1I3YlyPqjv10Gx5XmekkF/@vger.kernel.org
X-Gm-Message-State: APuU4Z8dWobCM0sZVannMe155cl6b25z/VHfAlgX3G4jZ1TJown0bUJZ
	HUDOLWGjXW18Bxr+6rGd43FCXjLvCTy3l/t9FAxLhLcA/kxqFAw18dCJ
X-Gm-Gg: AZFdTZd/gFUVEVuKgXugBVYR7VUa7PMWts+J5OJa0UfCUmTLCzwUL9qGV7kTpbrFR+l
	EY4DuiWQoSr68ScgcLodWP+lEKCsPMIPmzpKFGAT8UgfiRa1YFhbuTD7ivqWriBKL/IXp13g1fM
	K/sUe8IXwk/5SqMFXvFwRnDbsrhA1c8ED6QqS6n1XX4ZJhotXBHqZZcZerxccjd3JfsOFZicc/d
	JEAlCugayZ1iTUOjyfGt0vnmbrfp+QGknJf18Kfm7A0J/qanNEWN41z3PAmYwbB9iX/mKlQm33z
	8z1ThcCIO6D3BN19euecSk9N+Dmkeu1/L/Q/c72cXI8ORZyI5x8HQLd9uRPa6UHAHxRtXdZyusm
	Ki/RjYXa+BBHPBPptZai5tVvTATQ0bkvCZqgnUWexui91t3+BeSeJxH4TNjjbokChX3/Zeb9sXx
	LN8iOA/zG4jQpZPHodAc0pUErhdQ5SyzL6sRcZdtrWGmsZlSoiwKHkiAfrOBMg4r1COgBJC17yV
	bb1/FP36Ug1DAk5AsEkdWM2hrnVU2b96o5yQYQxQKfExIBemZL8Z7BYiecbmPfWwif943Krw/pa
	rq++AlrRUUWku8FqRUUaNdeiuOpz5bwgycloTCue1zik7JUYMbDsq7p6KqN6O5DHYYzrRc9MLdb
	mDDwokeELrbm6L5q3k1a2T8CemFCTGYpS1X5yangCIxCbYXDsnadx3k3bv2+mhhpf+FtzL/AVTN
	bsUs14Ktz6c9VzPj+VKtkCrbkvTPpcWhhv0OOKaf/apwgMJXu4qkSx
X-Received: by 2002:a05:6512:131e:b0:5bf:e72a:7a08 with SMTP id 2adb3069b0e04-5c1bc82089amr12674217e87.35.1796317543115;
        Thu, 03 Dec 2026 09:05:43 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c37968a544sm747471e87.81.2026.12.03.09.05.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:05:42 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH net] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Thu,  3 Dec 2026 19:05:32 +0200
Message-ID: <20261203170532.3598521-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The rpmsg core opens the channel before it calls qcom_smd_qrtr_probe(),
and probe sets the driver data only after qrtr_endpoint_register(). A
packet that arrives in between finds no driver data, and the callback
returns -EAGAIN. SMD delivers such a packet again later, but GLINK
ignores the return value, so the packet is lost. GLINK can also drop
such a packet even earlier; that is fixed in a separate GLINK patch.

The first packet the modem sends is its QRTR HELLO. If it is lost, our
name service never tells the modem about TFTP or the service locator.
The modem then never loads its WLAN firmware and crashes 40 seconds
later ("fatal error without message"). On two sdm636 phones (Lenovo S5
Pro, Xiaomi Redmi Note 5 Pro), where udev loads qrtr-smd when the modem
opens the channel, the HELLO is lost on some boots, here or in GLINK.
With a 50 ms delay added to probe it is lost here on every boot. When
qrtr-smd is built in or already loaded, probe runs in the GLINK worker,
which answers the modem's request for a receive buffer only after probe,
so nothing can arrive early.

Keep the packets that arrive during probe in a device resource and pass
them on once the endpoint is registered. The held packets are passed on
and the driver data is set under one lock, so they go out before any
packet that arrives later. If probe fails or the driver is unbound, the
driver core frees whatever is still held.

Fixes: 5052de8deff5 ("soc: qcom: smd: Transition client drivers from smd to rpmsg")
Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
GLINK can lose the same packet one step earlier, before the endpoint
callback is set. That is fixed in "rpmsg: glink: set up the endpoint
before sending the open-ack":
https://lore.kernel.org/r/20261203170512.3597156-1-gabin278@gmail.com/
The two patches don't depend on each other.

Tests, with qrtr-smd loaded by udev when the modem opens IPCRTR:
- Redmi Note 5 Pro (sdm636), with the GLINK patch. This patch on the
  net tree's net/qrtr, built for a 7.3-based kernel (devm_kzalloc_obj()
  changed back to devm_kzalloc() for that): 0 of 29 boots bad
  (normal boots, a 50 ms delay in probe, udevd held off its CPU during
  probe, a failed first probe). Without it, 6 of 6 boots where the
  HELLO arrived before probe had finished were bad. The same change
  on the 7.3 tree: 0 of 23 bad.
- Lenovo S5 Pro (sdm636), 7.3, an earlier version of this patch, no
  GLINK patch: 5 of 18 normal boots bad before, 0 of 3 with it; with
  the delay 2 of 2 bad before, 0 of 2 with it.

Not tested: a full mainline kernel; only the net tree's net/qrtr on a
7.3-based kernel.

Who is affected: the modem crash needs the modem to open the first
IPCRTR channel. With the ADSP booting by itself, the ADSP opened
IPCRTR 1.5 s before the modem on all 13 boots. qrtr-smd was then
loaded for the ADSP's channel, the modem's channel was probed later in
the GLINK worker, and the modem was fine on all of them, also with the
delay (2 of 2 bad without the ADSP). The ADSP sends its HELLO about
42 ms after it opens IPCRTR; on normal boots probe had finished by
then. With the delay, the ADSP's HELLO was lost on 3 of 3 boots: it
sent no second one, our name service never told it about our
services, and its DIAG service never showed up. Nothing else visibly
broke in 5 minutes (audio and sensor drivers were not loaded). With
this patch the ADSP's HELLO was held and passed on (2 of 2).

qcom_smd_qrtr_remove() has a separate ordering problem (it unregisters
the endpoint before it clears the driver data); I'll send that fix on
its own.

 net/qrtr/smd.c | 118 +++++++++++++++++++++++++++++++++++++++++++++----
 1 file changed, 109 insertions(+), 9 deletions(-)

diff --git a/net/qrtr/smd.c b/net/qrtr/smd.c
index 8b30b8275..e9e984db1 100644
--- a/net/qrtr/smd.c
+++ b/net/qrtr/smd.c
@@ -16,15 +16,28 @@ struct qrtr_smd_dev {
 	struct device *dev;
 };
 
-/* from smd to qrtr */
-static int qcom_smd_qrtr_callback(struct rpmsg_device *rpdev,
-				  void *data, int len, void *priv, u32 addr)
+/* The rpmsg core opens the channel before it calls our probe, so the remote
+ * may send packets before the QRTR endpoint is registered. SMD retries a
+ * packet whose callback fails, but GLINK drops it, and losing the remote's
+ * HELLO this way leaves the link without any service announcements. Packets
+ * that arrive while the driver data is not set are therefore held in a
+ * device resource. Probe posts them once the endpoint is registered; if
+ * probe fails or the driver is unbound, the driver core frees them.
+ *
+ * One lock for all devices is enough: the callback takes it only while the
+ * driver data is not set, and before probe there is no per-device place to
+ * keep a lock.
+ */
+static DEFINE_SPINLOCK(qrtr_smd_held_lock);
+
+static void qcom_smd_qrtr_held_release(struct device *dev, void *res)
 {
-	struct qrtr_smd_dev *qdev = dev_get_drvdata(&rpdev->dev);
-	int rc;
+	__skb_queue_purge(res);
+}
 
-	if (!qdev)
-		return -EAGAIN;
+static int qcom_smd_qrtr_post(struct qrtr_smd_dev *qdev, void *data, int len)
+{
+	int rc;
 
 	rc = qrtr_endpoint_post(&qdev->ep, data, len);
 	if (rc == -EINVAL) {
@@ -36,6 +49,91 @@ static int qcom_smd_qrtr_callback(struct rpmsg_device *rpdev,
 	return rc;
 }
 
+static int qcom_smd_qrtr_hold(struct rpmsg_device *rpdev, void *data, int len)
+{
+	struct qrtr_smd_dev *qdev;
+	struct sk_buff_head *held;
+	struct sk_buff *skb;
+	unsigned long flags;
+	int rc = 0;
+
+	spin_lock_irqsave(&qrtr_smd_held_lock, flags);
+
+	/* probe may have finished in the meantime */
+	qdev = dev_get_drvdata(&rpdev->dev);
+	if (qdev) {
+		rc = qcom_smd_qrtr_post(qdev, data, len);
+		goto out;
+	}
+
+	held = devres_find(&rpdev->dev, qcom_smd_qrtr_held_release, NULL, NULL);
+	if (!held) {
+		held = devres_alloc(qcom_smd_qrtr_held_release, sizeof(*held),
+				    GFP_ATOMIC);
+		if (!held) {
+			rc = -ENOMEM;
+			goto out;
+		}
+		__skb_queue_head_init(held);
+		devres_add(&rpdev->dev, held);
+	}
+
+	skb = alloc_skb(len, GFP_ATOMIC);
+	if (!skb) {
+		rc = -ENOMEM;
+		goto out;
+	}
+	skb_put_data(skb, data, len);
+	__skb_queue_tail(held, skb);
+
+out:
+	spin_unlock_irqrestore(&qrtr_smd_held_lock, flags);
+
+	return rc;
+}
+
+/* Post the packets held during probe, then publish @qdev so the callback
+ * posts directly. Both happen under the lock, so held packets are posted
+ * before any packet that arrives later.
+ */
+static unsigned int qcom_smd_qrtr_post_held(struct rpmsg_device *rpdev,
+					    struct qrtr_smd_dev *qdev)
+{
+	struct sk_buff_head *held;
+	unsigned int count = 0;
+	struct sk_buff *skb;
+	unsigned long flags;
+
+	spin_lock_irqsave(&qrtr_smd_held_lock, flags);
+
+	held = devres_find(&rpdev->dev, qcom_smd_qrtr_held_release, NULL, NULL);
+	if (held) {
+		while ((skb = __skb_dequeue(held))) {
+			qcom_smd_qrtr_post(qdev, skb->data, skb->len);
+			consume_skb(skb);
+			count++;
+		}
+	}
+
+	dev_set_drvdata(&rpdev->dev, qdev);
+
+	spin_unlock_irqrestore(&qrtr_smd_held_lock, flags);
+
+	return count;
+}
+
+/* from smd to qrtr */
+static int qcom_smd_qrtr_callback(struct rpmsg_device *rpdev,
+				  void *data, int len, void *priv, u32 addr)
+{
+	struct qrtr_smd_dev *qdev = dev_get_drvdata(&rpdev->dev);
+
+	if (!qdev)
+		return qcom_smd_qrtr_hold(rpdev, data, len);
+
+	return qcom_smd_qrtr_post(qdev, data, len);
+}
+
 /* from qrtr to smd */
 static int qcom_smd_qrtr_send(struct qrtr_endpoint *ep, struct sk_buff *skb)
 {
@@ -59,6 +157,7 @@ static int qcom_smd_qrtr_send(struct qrtr_endpoint *ep, struct sk_buff *skb)
 static int qcom_smd_qrtr_probe(struct rpmsg_device *rpdev)
 {
 	struct qrtr_smd_dev *qdev;
+	unsigned int held;
 	int rc;
 
 	qdev = devm_kzalloc_obj(&rpdev->dev, *qdev);
@@ -73,9 +172,10 @@ static int qcom_smd_qrtr_probe(struct rpmsg_device *rpdev)
 	if (rc)
 		return rc;
 
-	dev_set_drvdata(&rpdev->dev, qdev);
+	held = qcom_smd_qrtr_post_held(rpdev, qdev);
 
-	dev_dbg(&rpdev->dev, "Qualcomm SMD QRTR driver probed\n");
+	dev_dbg(&rpdev->dev, "Qualcomm SMD QRTR driver probed, held packets: %u\n",
+		held);
 
 	return 0;
 }

base-commit: 90ae4042bd9f35a9098d14b1a12a43df9b326e2b
-- 
2.53.0

