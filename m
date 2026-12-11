Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005811;
	b=qQ4HB14jCmdObCaNwqBwwQ1VaPyqj8MlXJoU7/Rb2a3Sny4DdRhYhl0dJcGssTln0l4/
	 dtpL/FU/4ApW/Kw3mQ0EryFv7CQ5Khjii/xEQwshFo4MfqIB0sFU0f1o82K7AQJU3dKHV
	 lEZqulVJ7GnYjCK/ln9Hy9RcD21YtzCXdDSzgqmmVW5oizLQ0GGKOrQGtUQ7eP7U/kAVM
	 EnZxssq4KJrcBgrvP4kUsu8ZQF0A9MS9HazgCTSEriTaOpgAtO9d0lUyozapiLIQtRL1I
	 XFJjOoi0R6xO/L4KjwU/rBHAR6QsII7TL/sWsBrdxFibBG4vJEfFwm08zYfCV1M1WnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JI/OBYeGPAQxeAm/uHe4sJGZzAhW/FTpvoJ61SbbFxI=;
	b=MnhQsoLHyL0JLNYHZph5p3xNTs9CRNQ0Rwg5DoUDq7vEceQkD4vM5RPrw4qI7dA9psao
	 Npy9Q/sd9dvgcot/LWfByTR2RF3WAUTXJH1GfLCZhgfu04x0VLIqbHzFAyrEJ3jGPt/bv
	 gPnTOMRpvLRGL0pYTQMqMw/p2hLnKhMHoG29Wf59JoGAeWvDon475JytLLpWdJ2Evkvg1
	 z3dZq4tQ61TIgwZ5oZtKTJOn2S1w6iv2XneHM3k2e+MhgWociU45cMyhkIlxbidwL2ZVt
	 ZbSTGbuxbzQD5t3/Okg1+r+FiTM4hr6IQEYJiiCfw6lXhwUiisBPJ7KvQtwErnEMIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8TwIFG1;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE5D606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BE5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V8TwIFG1
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so6731525e9.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005809; x=1797610609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JI/OBYeGPAQxeAm/uHe4sJGZzAhW/FTpvoJ61SbbFxI=;
        b=V8TwIFG1Cgi3SZ74c23Ud25KULvIfBoX0THhrAEgAoFlUGKoVE6xNnp/J3mZG1KByv
         7H48bhLYmdVdjep/qDaenIYtkQ+KTC8gWomT9p6xE9z995KTJHssiremLxRbCCJ3YvJx
         RoJvKz5xJFbUIyA0Ptp6GdUbs9erkC9GTLEwFU3XREM+5yYF6hlJE3LLVj1JadvWA4J1
         dbkLpRyttrUu81RbDdZuEf4pXetfvSDuwrrfaqCeLnGJFHF/jHVZIKlOs9hELGDMEV6t
         CcKucTUw8fsFTwvKmP+MLTE4HWSj5OmPwrfKLwY2UM942DYTu+4eobo5HxnFtnhWPcmk
         3avg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005809; x=1797610609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JI/OBYeGPAQxeAm/uHe4sJGZzAhW/FTpvoJ61SbbFxI=;
        b=obhAOvt76BgXQUvzr/cO9pM38W5G9bFDYF/zklyL5HtMxns4PZqaBcKaOjzcXaPpyO
         +TqQEvr5w6alqIvAZNQ80pqmdF8SDAKtpixka579MOp/cdmEnl7I+5rWPEm4VmMU2jK4
         U0NWlwF6Ht2hKIHOisvTxMWrUQta+Em3juGWigS8PVMCuee+mE0n3JP0I6yXs28exPlt
         rmzg783JkQpxdpQ1/jy3WJcejSOqUoTdbvvPCbrbeLoRy+DuzEBeSQmoVbW6BAj252bo
         7ytWkAAue700P4CneJJZ/JwXuWDDtxTFkZVRHGDXtHzJEEY6F3AjQ/bHRP+pz/uTzwSs
         zl6w==
X-Forwarded-Encrypted: i=1; AL+hErHXe5f3lqf2jE8MYe+JMddJLAb1/fKrIewblXZ9LRuMUp4mTCGNhTQozR2PguFdQZqH3sxu+UiMZDfwn6xz@vger.kernel.org
X-Gm-Message-State: APuU4Z+pgvOQP+utxcEQP/w1IzacgdAlEUa1ZvAYjNs1ROZbnd89qbLu
	gtnoPzY59wEDUMVbfC77t9EnLY4n+bltuchiPQW0r4ugstQcEanAMh8y
X-Gm-Gg: AZFdTZf9kfW+wko+Vx11rISH68JeXoidaRBy9PilubkYbXiKMysAUegbyZAgdKlXm/i
	BfZ5ZOjoVyo7h5XKfSP4jEvprXYiW+OVTsB7YiMmovhAH9jbJk4Dbcf9UkkRJ3/0r4rfyfycJQ8
	xLwlIp6Mu9pXOZIMlcPj9tIwLvVQVQC6hqir+GQcRfCc3LCv6Mhd+q9rCy1KyaDY3fXGXeZWctb
	ee1ELEy9VhrTsqt+PYYGpJG0FBrQsw6m8hOIsh1vHIY5cAGG+JgbDFOzNfYIe/q+hrwDb3kRxl+
	+mS5dZykdnWad0tUb80IQraa3vvoJSawSIdJwSg7uVjmZn/r3cCDuyOhC9VuynAOtqWrVTkPp/X
	Zd3vHPqSbrkadkb5tUnllwS65TNDebdYgp9hKQDTx8/1nd/9yRkKWwd1HYwJlacYrUz/HLYxjow
	0zpIfc+3mHTOh5B3KmHdfPQQZGjP0X6hsCplsVihM90pFLFkugzi8xA0rn2J7TvgtOzusGjSwJY
	rJlVPfkr5hDkh15+3vpqitb8FewNHNYP7wHhjb3+R6xRY2NpnIKMuylJbfJfRwPy1hGvL/PC7Iz
	ccr+i9+iHv0jBaJDYhexcFgm7DT1tRQPRoOfRXFwkQeBPW+UU0xw7xxf2XBGL6HRFvkambSXQQ=
	=
X-Received: by 2002:a05:600c:6215:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bc27b6b4a6mr68050795e9.12.1797005809415;
        Fri, 11 Dec 2026 08:16:49 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm58712885e9.0.2026.12.11.08.16.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:16:49 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Fri, 11 Dec 2026 18:16:02 +0200
Message-ID: <20261211161608.1773-2-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

Glue drivers such as ucsi_ccg, ucsi_stm32g0 and ucsi_glink register the
same UCSI instance again after unregistering it. ucsi_unregister() leaves
ucsi->connector pointing to freed memory, ucsi->ntfy set and
EVENT_PENDING possibly set, which leads to use-after-free, double-free
on a failed re-init, or dropped connector change events.

Clear all three on unregister, and serialize ucsi_connector_change() with
updates to ucsi->ntfy and ucsi->connector using a spinlock so a
concurrent notification cannot schedule work on freed connectors.

Fixes: e32fd989ac1c ("usb: typec: ucsi: ccg: Move to the new API")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260903030356.58597-1-ivanrwcm25@gmail.com/
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 29 ++++++++++++++++++++++++-----
 drivers/usb/typec/ucsi/ucsi.h |  3 +++
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 9e453d216c16..ea8a8972317d 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -6,7 +6,9 @@
  * Author: Heikki Krogerus <heikki.krogerus@linux.intel.com>
  */
 
+#include <linux/cleanup.h>
 #include <linux/completion.h>
+#include <linux/spinlock.h>
 #include <linux/property.h>
 #include <linux/device.h>
 #include <linux/module.h>
@@ -1561,7 +1563,10 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 num)
 {
 	struct ucsi_connector *con;
 
-	if (!(ucsi->ntfy & UCSI_ENABLE_NTFY_CONNECTOR_CHANGE)) {
+	guard(spinlock_irqsave)(&ucsi->ntfy_lock);
+
+	if (!(ucsi->ntfy & UCSI_ENABLE_NTFY_CONNECTOR_CHANGE) ||
+	    !ucsi->connector) {
 		dev_dbg(ucsi->dev, "Early connector change event\n");
 		return;
 	}
@@ -2140,7 +2145,8 @@ static int ucsi_init(struct ucsi *ucsi)
 	 * enabled below, and ucsi_connector_change() indexes into
 	 * ucsi->connector, so it must not be NULL at that point.
 	 */
-	ucsi->connector = connector;
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->connector = connector;
 
 	/* Enable all supported notifications */
 	ntfy = ucsi_get_supported_notifications(ucsi);
@@ -2149,7 +2155,8 @@ static int ucsi_init(struct ucsi *ucsi)
 	if (ret < 0)
 		goto err_unregister;
 
-	ucsi->ntfy = ntfy;
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->ntfy = ntfy;
 
 	mutex_lock(&ucsi->ppm_lock);
 	ret = ucsi->ops->read_cci(ucsi, &cci);
@@ -2162,7 +2169,8 @@ static int ucsi_init(struct ucsi *ucsi)
 	return 0;
 
 err_unregister:
-	ucsi->connector = NULL;
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->connector = NULL;
 	for (con = connector; con->port; con++)
 		ucsi_unregister_port(con);
 	for (i = 0; i < ucsi->cap.num_connectors; i++)
@@ -2365,6 +2373,7 @@ struct ucsi *ucsi_create(struct device *dev, const struct ucsi_operations *ops)
 	INIT_DELAYED_WORK(&ucsi->resume_work, ucsi_resume_work);
 	INIT_DELAYED_WORK(&ucsi->work, ucsi_init_work);
 	mutex_init(&ucsi->ppm_lock);
+	spin_lock_init(&ucsi->ntfy_lock);
 	init_completion(&ucsi->complete);
 	ucsi->dev = dev;
 	ucsi->ops = ops;
@@ -2424,6 +2433,7 @@ EXPORT_SYMBOL_GPL(ucsi_register);
 void ucsi_unregister(struct ucsi *ucsi)
 {
 	u64 cmd = UCSI_SET_NOTIFICATION_ENABLE;
+	struct ucsi_connector *connector;
 	int i;
 
 	/* Make sure that we are not in the middle of driver initialization */
@@ -2433,6 +2443,8 @@ void ucsi_unregister(struct ucsi *ucsi)
 	ucsi_debugfs_unregister(ucsi);
 
 	/* Disable notifications */
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock)
+		ucsi->ntfy = 0;
 	ucsi->ops->async_control(ucsi, cmd);
 
 	if (!ucsi->connector)
@@ -2444,7 +2456,14 @@ void ucsi_unregister(struct ucsi *ucsi)
 		lockdep_unregister_key(&ucsi->connector[i].lock_key);
 	}
 
-	kfree(ucsi->connector);
+	scoped_guard(spinlock_irqsave, &ucsi->ntfy_lock) {
+		connector = ucsi->connector;
+		ucsi->connector = NULL;
+	}
+	kfree(connector);
+
+	/* The canceled work can no longer clear it */
+	clear_bit(EVENT_PENDING, &ucsi->flags);
 }
 EXPORT_SYMBOL_GPL(ucsi_unregister);
 
diff --git a/drivers/usb/typec/ucsi/ucsi.h b/drivers/usb/typec/ucsi/ucsi.h
index c695b7e7420d..0192ce0c02ae 100644
--- a/drivers/usb/typec/ucsi/ucsi.h
+++ b/drivers/usb/typec/ucsi/ucsi.h
@@ -8,6 +8,7 @@
 #include <linux/completion.h>
 #include <linux/device.h>
 #include <linux/power_supply.h>
+#include <linux/spinlock_types.h>
 #include <linux/types.h>
 #include <linux/usb/typec.h>
 #include <linux/usb/pd.h>
@@ -498,6 +499,8 @@ struct ucsi {
 
 	/* The latest "Notification Enable" bits (SET_NOTIFICATION_ENABLE) */
 	u64 ntfy;
+	/* Serializes connector change events with ntfy and connector updates */
+	spinlock_t ntfy_lock;
 
 	/* PPM communication flags */
 	unsigned long flags;
-- 
2.43.0

