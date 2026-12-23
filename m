Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026425;
	b=b8FKmBzs5+oJRmXExv8bO85fQP1YWd6wJRi32nh4vAxsiCIyH0/HVuY/stNpbtfq7L3a
	 D12VoqfJWOjKnMyz5OIi6YdroVlB2aEc6NrIFJ+Wo8cAKXChjmhglSoK2xNMHt5EMiwZg
	 NF0MJFAYun/4xvCVxSxMzDLVV9lL9D7CXlLMyeMA2/HBmItIrijvMeODcKkPgBieOTwIe
	 gbLmriHVyaF473sQ7x8id7jUYH7mLjahPJYdZ6gUdk1oUlsGyYGqR0sBjE/GzUoyHPUpn
	 8g800DG3z3qLRJlYt+z2vHmv7zP56UFt3NowVLSgZhh4PpX8Kw87XZyAhH2fB4yv4Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kAmv5T7RNqkMyDQVOs4PotrbdglB4c+OnHhsM46XIgc=;
	b=ka434XYZ2xsbB0DoPpFfWYIetOb7B7TC++U2tU9rwvKG6QKy0D81NCrIiO8rZAOJeED6
	 YJeyYc42MeEFcjP2tdrsg0kf/VatZ5OPqUXCwrTaF/fo7aW3D+Rlzy3APZNiajJQS/h/G
	 2r+YljDbM04e9lRNzvJge6z+rzb/IfVYcdUEPwMSnq0zfYfMnudIrq9pZnaBKLA+hoVQH
	 N8enpGDmb322tsfmbPAZD/ci7bb6kcL/n0WmXlXd64tosPRyNQZigpPkEh/9YfcYbRaYE
	 b8156F2CUJYT6qiF4DIANTqGgJEE4cRnPcfa024hkiusS0Tpunfmcy0AI1swT3lPQFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ditMEmxr;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429A3606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ditMEmxr
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so12248665e9.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026424; x=1798631224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kAmv5T7RNqkMyDQVOs4PotrbdglB4c+OnHhsM46XIgc=;
        b=ditMEmxr+pjyfQTOJNKUq8NS2d7S4LaL0jkWvDh2GRCAd9nLIV3dWo1diS8LzMiX51
         5jsIwMciJ3jdJlLZVQ2ckYT3NbOb++rLhH3P17W+IcrXrduos5v+q6V9kweeQEAeNy46
         Nrbv9zS5w5ANuLefkOx2nOYlNTnHbA+McP0uuE8mh1ArPxukG5lm7f7GAFGmtECF8ug0
         j/13x+ESyvJXpzHiahpfyWfbeSwXECDZMqWenZDTezH5+tEQNTsETHK4pgOndyWKP7LU
         ylu7MUNtYRWcKCy90NR83qzmo6A0NAwt+7O1K6u0WjO/hTA6Ka361iMC3FCScb7RLchn
         9GFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026424; x=1798631224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kAmv5T7RNqkMyDQVOs4PotrbdglB4c+OnHhsM46XIgc=;
        b=oxS+2XxtEHX41nCj1IRM9eswQb8BFY1n5yqblh6ORS1/nMeF0HMHBH+V5grJFV0spA
         Ujl0ORv/GLEvegVwcy2r67su+k9syGyqARi9YeA8GTJCDz8Ur1H0l+LUvwlA9q6yrsJo
         6YSJCNMX4G/AunMiilBXVud5yQ7QGsz5W9kW2z6+eArlUdAzHlpUwzmZ2jiwbAFDE3GP
         zd3ZBtrBQ89Q6PI7dPxZNR3pYQbfNj3ITM+UaGMtt3oDws0YCT7dcDY2n/2635M+PKqo
         jQ/n1C8EwJ7QKch3SPOjofIff8W+EYpaK8zvoahVTld80mZPOLeOXsU089+4gf/FVD6p
         NOxw==
X-Forwarded-Encrypted: i=1; AL+hErE6FUy84GhMgb53vImfuXTgx/PEBem6spJU1nPMKIOyu84CRStDsooogZtcAyqT4CaMgc3lc9drFm2j+7vb@vger.kernel.org
X-Gm-Message-State: AB4q+uGE2u5NDT6QDCHOx2BOF13J1hWYDdvQV71quBpg1qMzUeRk8p+K
	qigJWZyZ6+UcnqChkTbG2C+9KqQcv3TtH0Y2AkzynVouaP+1NsgZ/yFZ
X-Gm-Gg: AZFdTZelAFWRzwLOKXYEQfQqTfy0NbXal5MBxKK2gVVZzCf/E6s3cmbkjpEBAOsx1yg
	dMks0S85pAzmwfS/G3aqlo+hbrmqF2Q558R085q5bu/a0uTan/SzPX3AlyoMEG43gjAdoRj0h9c
	+pRAhVKi4r640TBfO+CEFwlYjb8p+XA05eZrXowdxidzM+umv/71bLkxhxON8mc0u3T4YSrKWJs
	Y9GrfBOxM9I7RX1AXYIc0zGUb50A3CMAdEUKg5bbQ3Jyg0KQPz/CR7DRvRMNHxGAN2MoM+3j/hB
	3s3jfMeKx5Lw37NQEBf+CY577oVPIVZUM4XNgluVHQnCJ4Y5ni7Ew4PAjNFY96foLQZjJO2mJ5r
	ultRR3g0EYb+oe+Rw71mAT8pXrB25q9RfHlil3Hl37JNmk0DZB8WZuxMgjI1eWz8IVfRedVf/K8
	6w2CzONCDCgaSXu14t14Jo9NmQsvXKxvHMzL+yu0pIH1P3QG0aOLTow0PSHrmzs4Ah64c/B1fID
	wdl88dP9jxZHhLFvKshpPPJ9AILD3UvfKZpaaQS5Blfedx2dOwlSCZgKsS6+ANQdkuk/C1x7w5W
	raeCLgohhxVi/P0fOCHto+VG1uX4iw1B7dNVwnf6/pSh+8gA2ApjoIbzwVrNtfZQBFHGSI6FJ13
	SyrixVYksEVQqzGgJMJmxBzHPU0ae10elQH2YWoRB
X-Received: by 2002:a05:600c:8b74:b0:4bd:972f:d350 with SMTP id 5b1f17b1804b1-4bdcf8911aamr90992175e9.8.1798026423525;
        Wed, 23 Dec 2026 03:47:03 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm28981814f8f.30.2026.12.23.03.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:47:03 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Mingxuan Guo <gmx472@qq.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/7] soc: qcom: pmic_glink: Deliver notifications from a freezable workqueue
Date: Wed, 23 Dec 2026 13:44:34 +0200
Message-ID: <f858301c7c31644b9a5da7bf21afd5d997beb38b.1798025833.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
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

The GLINK interrupt is not suspended, so notifications reach clients
during system suspend and resume. Client workers on the system workqueue
can then access suspended devices, such as the Type-C switches, muxes and
retimers that the UCSI connector work sets. On SM8750, unplugging USB in
s2idle reset the SoC this way, until dwc3 moved the register access in
question to its freezable role switch work.

Queue notifications and service state changes and dispatch them from
system_freezable_wq, which is frozen while devices suspend. Embed the
two state-change nodes so state transitions cannot fail under OOM,
allocate before evicting the oldest notification, and keep at most 64
deduplicated notifications. A notification is lost, with a warning, when
the queue is full or the allocation fails.

Dispatch PMIC_GLINK_REQ_RESP messages immediately, and let clients
register a response filter for completions that arrive as
PMIC_GLINK_NOTIFY (ucsi_glink during in-flight ucsi_sync_control_common()
and qcom_battmgr for BATTMGR_REQUEST_NOTIFICATION) so synchronous
requests cannot stall when the workqueue freezes. On SC8180X the altmode
client shares the owner and the opcode of the UCSI notifications, so
pass such a message only to the client that waits for it right away and
queue it for the others, which need the notifications in order.

Battery manager notifications that arrive once the workqueue is frozen no
longer abort suspend through the wakeup source of the power supply, which
they did under autosleep or the wakeup_count protocol.

Client work queued right before freezing, or by a message that the
response filter accepts, can still overlap device suspend.

Fixes: 58ef4ece1e41 ("soc: qcom: pmic_glink: Introduce base PMIC GLINK driver")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c |   8 +
 drivers/soc/qcom/pmic_glink.c       | 283 +++++++++++++++++++++++++---
 drivers/usb/typec/ucsi/ucsi_glink.c |  29 ++-
 include/linux/soc/qcom/pmic_glink.h |   2 +
 4 files changed, 298 insertions(+), 24 deletions(-)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 9015e735941d..539065978c1e 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -1724,6 +1724,13 @@ static void qcom_battmgr_sm8350_callback(struct qcom_battmgr *battmgr,
 	complete(&battmgr->ack);
 }
 
+static bool qcom_battmgr_is_response(const void *data, size_t len, void *priv)
+{
+	const struct pmic_glink_hdr *hdr = data;
+
+	return le32_to_cpu(hdr->opcode) == BATTMGR_REQUEST_NOTIFICATION;
+}
+
 static void qcom_battmgr_callback(const void *data, size_t len, void *priv)
 {
 	const struct pmic_glink_hdr *hdr = data;
@@ -1899,6 +1906,7 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 	if (ret)
 		return ret;
 
+	pmic_glink_client_set_response_filter(battmgr->client, qcom_battmgr_is_response);
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
diff --git a/drivers/soc/qcom/pmic_glink.c b/drivers/soc/qcom/pmic_glink.c
index 0e354fcd87c9..c018ecb02c02 100644
--- a/drivers/soc/qcom/pmic_glink.c
+++ b/drivers/soc/qcom/pmic_glink.c
@@ -6,6 +6,7 @@
 #include <linux/auxiliary_bus.h>
 #include <linux/cleanup.h>
 #include <linux/delay.h>
+#include <linux/list.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
@@ -14,8 +15,11 @@
 #include <linux/soc/qcom/pdr.h>
 #include <linux/soc/qcom/pmic_glink.h>
 #include <linux/spinlock.h>
+#include <linux/string.h>
+#include <linux/workqueue.h>
 
 #define PMIC_GLINK_SEND_TIMEOUT (5 * HZ)
+#define PMIC_GLINK_MAX_NOTIFICATIONS 64
 
 enum {
 	PMIC_GLINK_CLIENT_BATT = 0,
@@ -29,6 +33,23 @@ struct pmic_glink_data {
 	const char	*charger_pdr_service_path;
 };
 
+struct pmic_glink_event {
+	struct list_head node;
+	bool is_state;
+};
+
+struct pmic_glink_state_event {
+	struct pmic_glink_event event;
+	unsigned int state;
+};
+
+struct pmic_glink_notif_event {
+	struct pmic_glink_event event;
+	struct pmic_glink_client *served;	/* has got it, only compared */
+	size_t len;
+	u8 data[] __counted_by(len);
+};
+
 struct pmic_glink {
 	struct device *dev;
 	struct pdr_handle *pdr;
@@ -41,15 +62,25 @@ struct pmic_glink {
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
+	struct pmic_glink_state_event state_down;
+	struct pmic_glink_state_event state_up;
+	unsigned int num_notifications;
+	unsigned int num_dropped;
+	struct work_struct deliver_work;
 };
 
 static struct pmic_glink *__pmic_glink;
@@ -63,6 +94,7 @@ struct pmic_glink_client {
 
 	void (*cb)(const void *data, size_t len, void *priv);
 	void (*pdr_notify)(void *priv, int state);
+	bool (*is_response)(const void *data, size_t len, void *priv);
 	void *priv;
 };
 
@@ -103,6 +135,24 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 }
 EXPORT_SYMBOL_GPL(devm_pmic_glink_client_alloc);
 
+/**
+ * pmic_glink_client_set_response_filter() - identify immediate responses
+ * @client:	client from devm_pmic_glink_client_alloc(), not registered yet
+ * @filter:	called, in atomic context, for non-REQ_RESP messages matching
+ *		@client; returns true if the message completes a synchronous
+ *		request and must be passed to @client immediately instead of
+ *		being deferred to system_freezable_wq
+ *
+ * Other clients with the same owner still get the message in order with the
+ * other notifications.
+ */
+void pmic_glink_client_set_response_filter(struct pmic_glink_client *client,
+					   bool (*filter)(const void *, size_t, void *))
+{
+	client->is_response = filter;
+}
+EXPORT_SYMBOL_GPL(pmic_glink_client_set_response_filter);
+
 void pmic_glink_client_register(struct pmic_glink_client *client)
 {
 	struct pmic_glink *pg = client->pg;
@@ -149,13 +199,103 @@ int pmic_glink_send(struct pmic_glink_client *client, void *data, size_t len)
 }
 EXPORT_SYMBOL_GPL(pmic_glink_send);
 
+/*
+ * Pass a message on to the client that waits for it, if there is one. Returns
+ * true if other clients have to get the message as well.
+ */
+static bool pmic_glink_dispatch_response(struct pmic_glink *pg, const void *data, size_t len,
+					 struct pmic_glink_client **served)
+{
+	const struct pmic_glink_hdr *hdr = data;
+	struct pmic_glink_client *client;
+	bool others = false;
+
+	*served = NULL;
+
+	guard(spinlock_irqsave)(&pg->client_lock);
+
+	list_for_each_entry(client, &pg->clients, node) {
+		if (client->id != le32_to_cpu(hdr->owner))
+			continue;
+
+		if (!*served && client->is_response &&
+		    client->is_response(data, len, client->priv)) {
+			client->cb(data, len, client->priv);
+			*served = client;
+		} else {
+			others = true;
+		}
+	}
+
+	return others;
+}
+
+static void pmic_glink_dispatch(struct pmic_glink *pg, const void *data, size_t len,
+				const struct pmic_glink_client *served)
+{
+	const struct pmic_glink_hdr *hdr = data;
+	struct pmic_glink_client *client;
+	unsigned long flags;
+
+	spin_lock_irqsave(&pg->client_lock, flags);
+	list_for_each_entry(client, &pg->clients, node) {
+		if (client != served && client->id == le32_to_cpu(hdr->owner))
+			client->cb(data, len, client->priv);
+	}
+	spin_unlock_irqrestore(&pg->client_lock, flags);
+}
+
+static void pmic_glink_add_notification(struct pmic_glink *pg, const void *data, size_t len,
+					struct pmic_glink_client *served)
+{
+	struct pmic_glink_notif_event *ne;
+	struct pmic_glink_event *event;
+
+	lockdep_assert_held(&pg->event_lock);
+
+	/* An identical notification brings nothing new, keep the latest one */
+	list_for_each_entry(event, &pg->events, node) {
+		if (event->is_state)
+			continue;
+		ne = container_of(event, struct pmic_glink_notif_event, event);
+		if (ne->len == len && !memcmp(ne->data, data, len)) {
+			ne->served = served;
+			list_move_tail(&event->node, &pg->events);
+			return;
+		}
+	}
+
+	ne = kmalloc_flex(*ne, data, len, GFP_ATOMIC);
+	if (!ne) {
+		pg->num_dropped++;
+		return;
+	}
+
+	if (pg->num_notifications == PMIC_GLINK_MAX_NOTIFICATIONS) {
+		list_for_each_entry(event, &pg->events, node) {
+			if (!event->is_state)
+				break;
+		}
+		list_del(&event->node);
+		kfree(container_of(event, struct pmic_glink_notif_event, event));
+		pg->num_notifications--;
+		pg->num_dropped++;
+	}
+
+	ne->event.is_state = false;
+	ne->served = served;
+	ne->len = len;
+	memcpy(ne->data, data, len);
+	list_add_tail(&ne->event.node, &pg->events);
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
+	struct pmic_glink_client *served;
 
 	if (len < sizeof(*hdr)) {
 		dev_warn(pg->dev, "ignoring truncated message\n");
@@ -164,12 +304,19 @@ static int pmic_glink_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 
 	hdr = data;
 
-	spin_lock_irqsave(&pg->client_lock, flags);
-	list_for_each_entry(client, &pg->clients, node) {
-		if (client->id == le32_to_cpu(hdr->owner))
-			client->cb(data, len, client->priv);
+	/* The sender of a request is waiting for the response */
+	if (le32_to_cpu(hdr->type) == PMIC_GLINK_REQ_RESP) {
+		pmic_glink_dispatch(pg, data, len, NULL);
+		return 0;
 	}
-	spin_unlock_irqrestore(&pg->client_lock, flags);
+
+	if (!pmic_glink_dispatch_response(pg, data, len, &served))
+		return 0;
+
+	guard(spinlock_irqsave)(&pg->event_lock);
+
+	pmic_glink_add_notification(pg, data, len, served);
+	queue_work(system_freezable_wq, &pg->deliver_work);
 
 	return 0;
 }
@@ -210,13 +357,14 @@ static void pmic_glink_del_aux_device(struct pmic_glink *pg,
 	auxiliary_device_uninit(aux);
 }
 
-static void pmic_glink_state_notify_clients(struct pmic_glink *pg)
+static void pmic_glink_update_state(struct pmic_glink *pg)
 {
-	struct pmic_glink_client *client;
-	unsigned int new_state = pg->client_state;
-	unsigned long flags;
+	unsigned int new_state = pg->service_state;
+	struct pmic_glink_state_event *se;
 
-	if (pg->client_state != SERVREG_SERVICE_STATE_UP) {
+	lockdep_assert_held(&pg->state_lock);
+
+	if (pg->service_state != SERVREG_SERVICE_STATE_UP) {
 		if (pg->pdr_state == SERVREG_SERVICE_STATE_UP && pg->ept)
 			new_state = SERVREG_SERVICE_STATE_UP;
 	} else {
@@ -224,12 +372,87 @@ static void pmic_glink_state_notify_clients(struct pmic_glink *pg)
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
+	se = (new_state == SERVREG_SERVICE_STATE_UP) ? &pg->state_up : &pg->state_down;
+	pg->service_state = new_state;
+
+	guard(spinlock_irqsave)(&pg->event_lock);
+
+	if (new_state == SERVREG_SERVICE_STATE_DOWN)
+		list_del_init(&pg->state_up.event.node);
+	list_move_tail(&se->event.node, &pg->events);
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
+		struct pmic_glink_notif_event *ne = NULL;
+		unsigned int state = 0;
+
+		spin_lock_irqsave(&pg->event_lock, flags);
+		event = list_first_entry_or_null(&pg->events, struct pmic_glink_event, node);
+		if (!event) {
+			dropped = pg->num_dropped;
+			pg->num_dropped = 0;
+			spin_unlock_irqrestore(&pg->event_lock, flags);
+			break;
+		}
+
+		if (event->is_state) {
+			state = container_of(event, struct pmic_glink_state_event, event)->state;
+			list_del_init(&event->node);
+		} else {
+			ne = container_of(event, struct pmic_glink_notif_event, event);
+			list_del(&event->node);
+			pg->num_notifications--;
+		}
+		spin_unlock_irqrestore(&pg->event_lock, flags);
+
+		if (ne) {
+			pmic_glink_dispatch(pg, ne->data, ne->len, ne->served);
+			kfree(ne);
+		} else {
+			pmic_glink_notify_state(pg, state);
+		}
+	}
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
+	list_for_each_entry_safe(event, tmp, &pg->events, node) {
+		list_del(&event->node);
+		if (!event->is_state)
+			kfree(container_of(event, struct pmic_glink_notif_event, event));
 	}
 }
 
@@ -240,7 +463,7 @@ static void pmic_glink_pdr_callback(int state, char *svc_path, void *priv)
 	guard(mutex)(&pg->state_lock);
 	pg->pdr_state = state;
 
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 }
 
 static int pmic_glink_rpmsg_probe(struct rpmsg_device *rpdev)
@@ -260,7 +483,7 @@ static int pmic_glink_rpmsg_probe(struct rpmsg_device *rpdev)
 	pg->ept = rpdev->ept;
 	if (!pg->pdr_available)
 		pg->pdr_state = SERVREG_SERVICE_STATE_UP;
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 
 	return 0;
 }
@@ -278,7 +501,7 @@ static void pmic_glink_rpmsg_remove(struct rpmsg_device *rpdev)
 	pg->ept = NULL;
 	if (!pg->pdr_available)
 		pg->pdr_state = SERVREG_SERVICE_STATE_DOWN;
-	pmic_glink_state_notify_clients(pg);
+	pmic_glink_update_state(pg);
 }
 
 static const struct rpmsg_device_id pmic_glink_rpmsg_id_match[] = {
@@ -315,6 +538,20 @@ static int pmic_glink_probe(struct platform_device *pdev)
 	spin_lock_init(&pg->client_lock);
 	mutex_init(&pg->state_lock);
 
+	INIT_LIST_HEAD(&pg->events);
+	INIT_LIST_HEAD(&pg->state_down.event.node);
+	pg->state_down.event.is_state = true;
+	pg->state_down.state = SERVREG_SERVICE_STATE_DOWN;
+	INIT_LIST_HEAD(&pg->state_up.event.node);
+	pg->state_up.event.is_state = true;
+	pg->state_up.state = SERVREG_SERVICE_STATE_UP;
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
diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 74b7babe5d73..b6c645138ba1 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2019-2020, The Linux Foundation. All rights reserved.
  * Copyright (c) 2023, Linaro Ltd
  */
+#include <linux/atomic.h>
 #include <linux/auxiliary_bus.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -78,6 +79,7 @@ struct pmic_glink_ucsi {
 	bool ucsi_registered;
 	bool pd_running;
 	bool pd_restarted;
+	atomic_t sync_pending;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -182,6 +184,21 @@ static int pmic_glink_ucsi_locked_write(struct pmic_glink_ucsi *ucsi, unsigned i
 	return 0;
 }
 
+static int pmic_glink_ucsi_sync_control(struct ucsi *__ucsi, u64 command,
+					u32 *cci, void *data, size_t size,
+					void *msg_out, size_t msg_out_size)
+{
+	struct pmic_glink_ucsi *ucsi = ucsi_get_drvdata(__ucsi);
+	int ret;
+
+	atomic_inc(&ucsi->sync_pending);
+	ret = ucsi_sync_control_common(__ucsi, command, cci, data, size,
+				       msg_out, msg_out_size);
+	atomic_dec(&ucsi->sync_pending);
+
+	return ret;
+}
+
 static int pmic_glink_ucsi_async_control(struct ucsi *__ucsi, u64 command)
 {
 	struct pmic_glink_ucsi *ucsi = ucsi_get_drvdata(__ucsi);
@@ -233,7 +250,7 @@ static const struct ucsi_operations pmic_glink_ucsi_ops = {
 	.read_cci = pmic_glink_ucsi_read_cci,
 	.poll_cci = pmic_glink_ucsi_read_cci,
 	.read_message_in = pmic_glink_ucsi_read_message_in,
-	.sync_control = ucsi_sync_control_common,
+	.sync_control = pmic_glink_ucsi_sync_control,
 	.async_control = pmic_glink_ucsi_async_control,
 	.update_connector = pmic_glink_ucsi_update_connector,
 	.connector_status = pmic_glink_ucsi_connector_status,
@@ -344,6 +361,15 @@ static void pmic_glink_ucsi_register(struct work_struct *work)
 	}
 }
 
+static bool pmic_glink_ucsi_is_response(const void *data, size_t len, void *priv)
+{
+	struct pmic_glink_ucsi *ucsi = priv;
+	const struct pmic_glink_hdr *hdr = data;
+
+	return le32_to_cpu(hdr->opcode) == UC_UCSI_USBC_NOTIFY_IND &&
+	       atomic_read(&ucsi->sync_pending) > 0;
+}
+
 static void pmic_glink_ucsi_callback(const void *data, size_t len, void *priv)
 {
 	struct pmic_glink_ucsi *ucsi = priv;
@@ -479,6 +505,7 @@ static int pmic_glink_ucsi_probe(struct auxiliary_device *adev,
 	if (IS_ERR(ucsi->client))
 		return PTR_ERR(ucsi->client);
 
+	pmic_glink_client_set_response_filter(ucsi->client, pmic_glink_ucsi_is_response);
 	pmic_glink_client_register(ucsi->client);
 
 	return 0;
diff --git a/include/linux/soc/qcom/pmic_glink.h b/include/linux/soc/qcom/pmic_glink.h
index 7cddf1027752..044e3b1dd3d5 100644
--- a/include/linux/soc/qcom/pmic_glink.h
+++ b/include/linux/soc/qcom/pmic_glink.h
@@ -28,6 +28,8 @@ struct pmic_glink_client *devm_pmic_glink_client_alloc(struct device *dev,
 						       void (*cb)(const void *, size_t, void *),
 						       void (*pdr)(void *, int),
 						       void *priv);
+void pmic_glink_client_set_response_filter(struct pmic_glink_client *client,
+					   bool (*filter)(const void *, size_t, void *));
 void pmic_glink_client_register(struct pmic_glink_client *client);
 
 #endif
-- 
2.43.0

