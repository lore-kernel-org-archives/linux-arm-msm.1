Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959960;
	b=4CFitw1/Ljzdsumxx3kiKmWl8mnRNK2oBXgAYTUrkE121Fz6L57TDlUycOXVKUXJ0b1e
	 rGb5X9Gw+/ujtVuGdD2xdib7hjLymCCI7VJLS1FqPTJ0FW01/9XRTUrxfjBLkcY8OhwYZ
	 MawUVV/gbsCLhpNkHg+vyThIcAln2pzAXDZ4aOGFJnzwbx8qB5zGT8aq8zViS6EfAQ2lG
	 JCtjhNWTCCOaZ2Q5KYUGydw2X7ZEcQsQWiYVr+Xod8YaQHNTpsODrR2jvqmvRpvSgodLj
	 svh8gHsU8rkh7lcFgrWgjqoErpdeed/5Ybjv7VcgTTIT/UpDhzQ+Ko0bz5cMxDWJocw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AsoIIXiyfDv1AlIfcDBYOZnaJWG6MnRlZzc9xCJWvlI=;
	b=N4OckxjfFHxXAuHylf7BCUKapvdAMRteDLbbVujFqcWFk8IaxWEjShKtqs/Evs0UuCkt
	 2pwU0nn8jAgdJYwy/On9+h5r7IPrTxeGGF69b7t2mjhPHJma8ZXz5mNdlfOVgDMpzGVG0
	 KkXysWb4/j51VA8SFJvbrmGzg0LGbXs+dkWHiZdIC+p8U2E2wVUMo0eNQcmWqg3oir2mF
	 GhuvVh4CGG9zczbmz6aJvax+gParq2qg0YwkIriQVrTpFlLGRJ9fUM+YhE6e3YghhWqdC
	 QGl1lJ1+01w0FLKLK9eOV7bm4sLK4+JM8i1hHRI3N2ghqcXjQmLbviRljCWebp4tfhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPJSJUmc;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5911606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 13:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5911606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lPJSJUmc
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so46517645e9.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 05:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795959958; x=1796564758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AsoIIXiyfDv1AlIfcDBYOZnaJWG6MnRlZzc9xCJWvlI=;
        b=lPJSJUmc2SFzfTFDKHHK0VkWAAaL7pwgPPSn7kMfvLSkAe8DdKz9zzACfYO5+vtaMK
         W4SRze7L4itoML9QbMgWB/MSak7b+QSb9YZchbfNg1/8KmsywLVmqGorN2x6S/HzfCej
         hLEqBDE6NI/P+kivkHxV6eUg7m6+Ns5kKO7JNZjYCt+Q8vkUBmoAZtJ8jKcNGTbVBcWW
         bfZj2VlwxuEvmenjrkXesyl3Aq8bnkQaAwZWwIDsvD+zPBzWboQ7dk+QWz1kfz3os02t
         xUtYGAMauDwgqwk7x0hz7KiJuAPZWqrndBM96QhAn1s0TfydihdvLdcVXHoACQTpECUL
         fo5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795959958; x=1796564758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AsoIIXiyfDv1AlIfcDBYOZnaJWG6MnRlZzc9xCJWvlI=;
        b=Vsp/EC8sbL+t6rILi6XdVVl/zli9FCKIzr5BQo/Y2+QlYXgG1MZvqN+cGHsc5XH09F
         rkLCKA7CSNHVk1VPITMjZqEGVrGBxWzoZbCj4Mzi6dP/HIdY0g0VHQaWRJydX2uvJqzg
         YsckRBVie7yJJ1EOlP1fudsZ0pdjBnRHEq/4xuZNbAyFN9H3L6EkxIeMI3rqsMZsyBem
         +yBvjAlGxzy48qD/cYOkxp3nMaxxWFv86F5pe3xAC5eAq24lOGvSI7e4n0f9sVga3NxC
         NQEcwJXdZS+j3LyE6HJaV+jwU/uCYyNI6aRJeLVMXRsflYraCqPeKTAS121RwfTtj3uy
         s46g==
X-Forwarded-Encrypted: i=1; AL+hErEouJI54A1ANsRHTsBuUcgZiA8VpQsBrJM8R6mAor2Puu8ffAXZAvWe7dvsl0EgfDkuaIqYYE5kEP0CFENC@vger.kernel.org
X-Gm-Message-State: APuU4Z9dOSVZ2SlfQqnGD9ihT44HmbyutSIvfyVhbNhU7UQ//0AUdgB4
	nWfgy1DMRA+UaZnzEg60ntxx2HIPV3rQ2hqPfHMi0AznujHOjPfKwRIo
X-Gm-Gg: AZFdTZeBR4tc8+EfZhYAqlzG1W5nE1BgNotkRey+A1cwYg6lZnt7lnRh0SGYtWcsMUr
	CkSDhzLjKPeIdR3j8OliySIjGEupjABL5eAB2BsC8oBPmi3A9b5idMdhE/HkozIm85mcDx9L1nP
	6n9nvxPlN8E3GmEWC3nUauzMENqgvoKzNh8ujQVeMTKrOkY0z4A2swwSX0u5oD+bMp0lj6NwLNc
	IzhbBsVM7jKQVpVi4knZ65Q+tv1RciHV1bg+qBaKegQewZwj/4iXt7lqNtN1zyHkPnRDA1ErIin
	9229S6MZsbXBgnyrWPdrzUksWoRyWITAAIU//0DBIZw9JjQEmp3b6zoCZnfeSKsUeZOwMAPppeV
	PlzqEN87Q8qu1rEchk96FTbjxNe3ZbemPBYYBCduH/gza5bnfFDxb+przYPyrcZJX3LQGx8DT7v
	25thT0dPiYQlSqRe1OI9icCaWxkU1cXZpCnGRmMNfXeEYh2XILW1WeScLYaiCvCXOvO7oJOYNa0
	bek91kvu6FV009UGxwSvbCcjMVz3o6it6kr0BilgUyrLMIY0OHhzeQ0PyZ6vYor/YVOL3ryn8go
	JVBGwqAZJWT4ZweApdu6lt1W44VA0PXnw79cHs4lAeT6l6Sz9XJOcBeItQ==
X-Received: by 2002:a05:600c:3e1a:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bb8881921cmr604869365e9.25.1795959957855;
        Sun, 29 Nov 2026 05:45:57 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm480676775e9.1.2026.11.29.05.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:45:57 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/5] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
Date: Sun, 29 Nov 2026 15:44:38 +0200
Message-ID: <20261129134442.579-3-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

The GLINK interrupt is not suspended, so notifications reach the clients
during system suspend and resume. The clients handle them in work on the
system workqueue, which can then use devices that are suspended. On
SM8750, unplugging USB in suspend-to-idle makes dwc3-qcom access its
registers with the clocks off, and the SoC resets.

Queue the notifications, and pass them on from work on
system_freezable_wq, which is frozen before the devices suspend and
thawed after they have resumed. Queue changes of the service state as
well, so that the clients see both in order. Responses are passed on
right away, as the sender of the request is waiting for them.

Clients treat a notification as the latest state or as a hint to read
it, so keep only the latest of identical ones, and at most 64.

Fixes: 58ef4ece1e41 ("soc: qcom: pmic_glink: Introduce base PMIC GLINK driver")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/soc/qcom/pmic_glink.c | 192 ++++++++++++++++++++++++++++++----
 1 file changed, 169 insertions(+), 23 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
index 0e354fcd87c9..805c4ee85bba 100644
--- a/drivers/soc/qcom/pmic_glink.c
+++ b/drivers/soc/qcom/pmic_glink.c
@@ -14,8 +14,11 @@
 #include <linux/soc/qcom/pdr.h>
 #include <linux/soc/qcom/pmic_glink.h>
 #include <linux/spinlock.h>
+#include <linux/string.h>
+#include <linux/workqueue.h>
 
 #define PMIC_GLINK_SEND_TIMEOUT (5 * HZ)
+#define PMIC_GLINK_MAX_NOTIFICATIONS 64
 
 enum {
 	PMIC_GLINK_CLIENT_BATT = 0,
@@ -41,15 +44,23 @@ struct pmic_glink {
 	struct auxiliary_device ps_aux;
 	struct auxiliary_device ucsi_aux;
 
-	/* serializing client_state and pdr_state updates */
+	/* serializing client_state, service_state and pdr_state updates */
 	struct mutex state_lock;
-	unsigned int client_state;
+	unsigned int client_state;	/* last state passed on to the clients */
+	unsigned int service_state;	/* last state queued for the clients */
 	unsigned int pdr_state;
 	bool pdr_available;
 
 	/* serializing clients list updates */
 	spinlock_t client_lock;
 	struct list_head clients;
+
+	/* serializing the queue of events for the clients */
+	spinlock_t event_lock;
+	struct list_head events;
+	unsigned int num_notifications;
+	unsigned int num_dropped;
+	struct work_struct deliver_work;
 };
 
 static struct pmic_glink *__pmic_glink;
@@ -66,6 +77,14 @@ struct pmic_glink_client {
 	void *priv;
 };
 
+/* A notification, or a change of the service state if @len is 0 */
+struct pmic_glink_event {
+	struct list_head node;
+	unsigned int state;
+	size_t len;
+	u8 data[] __counted_by(len);
+};
+
 static void _devm_pmic_glink_release_client(struct device *dev, void *res)
 {
 	struct pmic_glink_client *client = (struct pmic_glink_client *)res;
@@ -149,13 +168,62 @@ int pmic_glink_send(struct pmic_glink_client *client, void *data, size_t len)
 }
 EXPORT_SYMBOL_GPL(pmic_glink_send);
 
+static void pmic_glink_dispatch(struct pmic_glink *pg, const void *data, size_t len)
+{
+	const struct pmic_glink_hdr *hdr = data;
+	struct pmic_glink_client *client;
+	unsigned long flags;
+
+	spin_lock_irqsave(&pg->client_lock, flags);
+	list_for_each_entry(client, &pg->clients, node) {
+		if (client->id == le32_to_cpu(hdr->owner))
+			client->cb(data, len, client->priv);
+	}
+	spin_unlock_irqrestore(&pg->client_lock, flags);
+}
+
+static void pmic_glink_add_notification(struct pmic_glink *pg, const void *data, size_t len)
+{
+	struct pmic_glink_event *event;
+
+	lockdep_assert_held(&pg->event_lock);
+
+	/* An identical notification brings nothing new, keep the latest one */
+	list_for_each_entry(event, &pg->events, node) {
+		if (event->len == len && !memcmp(event->data, data, len)) {
+			list_move_tail(&event->node, &pg->events);
+			return;
+		}
+	}
+
+	if (pg->num_notifications == PMIC_GLINK_MAX_NOTIFICATIONS) {
+		list_for_each_entry(event, &pg->events, node) {
+			if (event->len)
+				break;
+		}
+		list_del(&event->node);
+		kfree(event);
+		pg->num_notifications--;
+		pg->num_dropped++;
+	}
+
+	event = kmalloc_flex(*event, data, len, GFP_ATOMIC);
+	if (!event) {
+		pg->num_dropped++;
+		return;
+	}
+
+	event->len = len;
+	memcpy(event->data, data, len);
+	list_add_tail(&event->node, &pg->events);
+	pg->num_notifications++;
+}
+
 static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 				     int len, void *priv, u32 addr)
 {
-	struct pmic_glink_client *client;
 	struct pmic_glink_hdr *hdr;
 	struct pmic_glink *pg = dev_get_drvdata(&rpdev->dev);
-	unsigned long flags;
 
 	if (len < sizeof(*hdr)) {
 		dev_warn(pg->dev, "ignoring truncated message\n");
@@ -164,12 +232,16 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 
 	hdr = data;
 
-	spin_lock_irqsave(&pg->client_lock, flags);
-	list_for_each_entry(client, &pg->clients, node) {
-		if (client->id == le32_to_cpu(hdr->owner))
-			client->cb(data, len, client->priv);
+	/* The sender of a request is waiting for the response */
+	if (le32_to_cpu(hdr->type) == PMIC_GLINK_REQ_RESP) {
+		pmic_glink_dispatch(pg, data, len);
+		return 0;
 	}
-	spin_unlock_irqrestore(&pg->client_lock, flags);
+
+	guard(spinlock_irqsave)(&pg->event_lock);
+
+	pmic_glink_add_notification(pg, data, len);
+	queue_work(system_freezable_wq, &pg->deliver_work);
 
 	return 0;
 }
@@ -210,13 +282,14 @@ static void pmic_glink_del_aux_device(struct pmic_glink *pg,
 	auxiliary_device_uninit(aux);
 }
 
-static void pmic_glink_state_notify_clients(struct pmic_glink *pg)
+static void pmic_glink_update_state(struct pmic_glink *pg)
 {
-	struct pmic_glink_client *client;
-	unsigned int new_state = pg->client_state;
-	unsigned long flags;
+	unsigned int new_state = pg->service_state;
+	struct pmic_glink_event *event;
+
+	lockdep_assert_held(&pg->state_lock);
 
-	if (pg->client_state != SERVREG_SERVICE_STATE_UP) {
+	if (pg->service_state != SERVREG_SERVICE_STATE_UP) {
 		if (pg->pdr_state == SERVREG_SERVICE_STATE_UP && pg->ept)
 			new_state = SERVREG_SERVICE_STATE_UP;
 	} else {
@@ -224,13 +297,78 @@ static void pmic_glink_state_notify_clients(struct pmic_glink *pg)
 			new_state = SERVREG_SERVICE_STATE_DOWN;
 	}
 
-	if (new_state != pg->client_state) {
-		spin_lock_irqsave(&pg->client_lock, flags);
-		list_for_each_entry(client, &pg->clients, node)
-			client->pdr_notify(client->priv, new_state);
-		spin_unlock_irqrestore(&pg->client_lock, flags);
-		pg->client_state = new_state;
+	if (new_state == pg->service_state)
+		return;
+
+	event = kzalloc_obj(*event);
+	if (!event)
+		return;
+
+	event->state = new_state;
+	pg->service_state = new_state;
+
+	guard(spinlock_irqsave)(&pg->event_lock);
+
+	list_add_tail(&event->node, &pg->events);
+	queue_work(system_freezable_wq, &pg->deliver_work);
+}
+
+static void pmic_glink_notify_state(struct pmic_glink *pg, unsigned int state)
+{
+	struct pmic_glink_client *client;
+	unsigned long flags;
+
+	guard(mutex)(&pg->state_lock);
+
+	spin_lock_irqsave(&pg->client_lock, flags);
+	list_for_each_entry(client, &pg->clients, node)
+		client->pdr_notify(client->priv, state);
+	spin_unlock_irqrestore(&pg->client_lock, flags);
+	pg->client_state = state;
+}
+
+static void pmic_glink_deliver_work(struct work_struct *work)
+{
+	struct pmic_glink *pg = container_of(work, struct pmic_glink, deliver_work);
+	struct pmic_glink_event *event;
+	unsigned int dropped;
+	unsigned long flags;
+
+	for (;;) {
+		spin_lock_irqsave(&pg->event_lock, flags);
+		event = list_first_entry_or_null(&pg->events, struct pmic_glink_event, node);
+		if (!event) {
+			dropped = pg->num_dropped;
+			pg->num_dropped = 0;
+			spin_unlock_irqrestore(&pg->event_lock, flags);
+			break;
+		}
+
+		list_del(&event->node);
+		if (event->len)
+			pg->num_notifications--;
+		spin_unlock_irqrestore(&pg->event_lock, flags);
+
+		if (event->len)
+			pmic_glink_dispatch(pg, event->data, event->len);
+		else
+			pmic_glink_notify_state(pg, event->state);
+		kfree(event);
 	}
+
+	if (dropped)
+		dev_warn(pg->dev, "%u notifications lost\n", dropped);
+}
+
+static void pmic_glink_release_events(void *data)
+{
+	struct pmic_glink *pg = data;
+	struct pmic_glink_event *event, *tmp;
+
+	disable_work_sync(&pg->deliver_work);
+
+	list_for_each_entry_safe(event, tmp, &pg->events, node)
+		kfree(event);
 }
 
 static void pmic_glink_pdr_callback(int state, char *svc_path, void *priv)
@@ -240,7 +378,7 @@ static void pmic_glink_pdr_callback(int state, char *svc_path, void *priv)
 	guard(mutex)(&pg->state_lock);
 	pg->pdr_state = state;
 
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 }
 
 static int pmic_glink_rpmsg_probe(struct rpmsg_device *rpdev)
@@ -260,7 +398,7 @@ static int pmic_glink_rpmsg_probe(struct rpmsg_device *rpdev)
 	pg->ept = rpdev->ept;
 	if (!pg->pdr_available)
 		pg->pdr_state = SERVREG_SERVICE_STATE_UP;
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 
 	return 0;
 }
@@ -278,7 +416,7 @@ static void pmic_glink_rpmsg_remove(struct rpmsg_device *rpdev)
 	pg->ept = NULL;
 	if (!pg->pdr_available)
 		pg->pdr_state = SERVREG_SERVICE_STATE_DOWN;
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 }
 
 static const struct rpmsg_device_id pmic_glink_rpmsg_id_match[] = {
@@ -315,6 +453,14 @@ static int pmic_glink_probe(struct platform_device *pdev)
 	spin_lock_init(&pg->client_lock);
 	mutex_init(&pg->state_lock);
 
+	INIT_LIST_HEAD(&pg->events);
+	spin_lock_init(&pg->event_lock);
+	INIT_WORK(&pg->deliver_work, pmic_glink_deliver_work);
+
+	ret = devm_add_action_or_reset(&pdev->dev, pmic_glink_release_events, pg);
+	if (ret)
+		return ret;
+
 	pg->data = of_device_get_match_data(&pdev->dev);
 	if (!pg->data)
 		return -EINVAL;
