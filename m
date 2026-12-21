Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816233;
	b=SaWxF3VU3iCgd99p8zrBUnUl7rU/KmXTGica5TD4nW5TnPpM64LfV89jWfm42qmk8TTB
	 QlCNB2QsIzofdvveDsZ7tZ9MN9iowNuzraQKECs3Tf+neSk5L5WMG5aYAb79LiT8jtfQY
	 xJx36fNPYKj3qBf/c1xYY5Z9QuwmIg1oJx+14iC6LyY7fGyLqW31Vdon+ZiuByaTEDENX
	 8hb0x74sxBPeSugfs/SBTea4kkf+qRsfNapltKEIVQVDApx8GGscaz+zH5+L2ZwQ8qoW3
	 w5Ux6Cp3m0BXd7c9+a6bToH005XPL0NIRBJ+kfgP7NbwaO0FTjV955QgoCkMHjfVzrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7UAQuTqlznbdpwCzHoAk9ApP4nmcLjQS5zltGIDYmk0=;
	b=MQnwvsk0ZdaUrExgTDUEJKQBDGPRsNmL7UU9EvPorJitMZqgnkmBOA3gwalDKuNE2vwe
	 JY5vkOr88rnUH6ginFXVaRasvXL/9aVnYYRTA5F7R13QdXxC37nUVxsCLvHEmg8KiFG3L
	 cZbSPzbG+eJ1LiuKyVZtWzc42cEbZtShDub3td8FSnzt9vAhLevYNg8gZVNjbDIXA7/v6
	 qLf4wp6dYakJeo4CZ963/6ix0uouAYTvsrxtU7OkR1o7Yln7HRqE3U7oG7InP6zndeG5d
	 Dcoh9u5Skr20Xhpib3ICECL4PUTqfV8WnH6ECu2agisXkJnDKX2iusObu2JHC4xDCNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS5fbpWn;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C938606A691
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C938606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DS5fbpWn
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-92478ee798fso12266396d6.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 17:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816232; x=1798421032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7UAQuTqlznbdpwCzHoAk9ApP4nmcLjQS5zltGIDYmk0=;
        b=DS5fbpWnCBILDaZfS8nXayMxaTRt0XKfhb53WXYml6V0VVkOgDA+muGjjYdNrxa+2D
         wuwflcAOl/13vx2d4Ix6HIhx7qT12vvmu5X4lXiIpHTF6m1/LrTLbXg5EHJnMZw7ArJm
         wrnT1c5hxnRAQ9aDxQoo0YpHxEz0K+M0svk4bai/ktsqRGJyiQtfVsnD6QQW9T1Q6iOZ
         DxwJ25GzpUuKTzoK3jQv+/P+SyrJ21TEwNz69+5O/IUFA/5Tdi2/yZjXEk1zeC49pI0r
         xg9pYMp7wAjv1kuOTau1GoTWsqJ7VCk30RqtG8H1nkd3CZyZM6x1fs0J+iUOb0z7DrdP
         xRLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816232; x=1798421032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7UAQuTqlznbdpwCzHoAk9ApP4nmcLjQS5zltGIDYmk0=;
        b=uUBeJ9lofFtPuRSh9keZ/oTenrM5PvUQuXQt3nq97j6KFaE9IK1TMbaU1eEjZNsfti
         FAsnv9/BQol5gckZObXCvPLlqxFueToXe3w9cIFWhyGGZpgulPMHs3CW5pNXMG5oWj9n
         kDUl2o66ZlfmEcL/gJTRwLIU0+lv8IWTZu1v5glSnGh0zdiaZ1qoyCBUZW67kYEDpYgK
         YQnY0O8wrsORne/NxusmAzj9HhIaBA2PwI1FY0FhXz+riqtmVeX3dfDuPfyJoL1evcfv
         4iG+RXoa4WXDT+ZdjnXd/94gtNjA4oDfkXuBt5JYS7IHf+/a1Q4Mw7GQ4z5pXQyETnS4
         p0Cg==
X-Gm-Message-State: AB4q+uGtZbHWlyMu6gcTXhuropfQNNduIwY/zF2Frzpo0IK5EdN+bI79
	g89btmeTVbKvp0v+gfICffigxdUIEdZ/eMmr/s7qTikwJTU3ewyFdjLffqtTww==
X-Gm-Gg: AZFdTZeWO4IHQ8lev0oKS00xOPSQL0c3DY4+w/Y3KPgxImg/GbScTfQa1xthY9KDOoi
	0a6Zv6neXSyUeVyDqX5vFiveEZEhG9LRev+9MttsKSaSaZN4nMUB3zBptcbxvs3u5cf9pLeBYIc
	Y9S5oJPEuR6/d90a7JU8IZYi33T7Fv/sSIvTZz+KPzvtf17fcISk7ECnW3r6vwHl2GDYfcIv1w0
	pDhLwZM5xXRhU7hfVN5sdk3JvDr6YxyjRgl9mitmrsIp8PD676Ngx9atxbUugLA3eFw+6fHEjBv
	XReBPGo1XbfHMdU5WXK/k7sIuy5MdSc3jFj6Zi7ED72Pqq711E2E0WPDcNM2+Zytfzn/hPd6HC/
	KTMWfDQYd6z2BuT7mO/dWFF8Z0wwmUu5SHfs/wPw9F2adyiq+XCzeTpbe0mRBqhSQhWWYh83383
	GqmyyYnlyIYvFn83Rcldr0aOH7YuTXzWOoB9XD+Wq8MfMatuoAE9iNvLx0GQugUYzAYHj/NV6FZ
	m5lV0Bh5GJovZxfXg+gKTmJJr4IhfdJ7oWqfGDTklmJwRwmzKOWwejuP5MAbj4XGDZBGoa5cwXv
	+r95QRKBmbBfit+1RXyHyQX4oX8Abcj10FDOoApBGBOZ6IzCoNtKI7EIIlnVJrlKXbxtS2U2wxi
	Tem7hNUMFrfozgYzVltCRtVSt1blb9hKyDqyAFgX8+nv8mFeRspo=
X-Received: by 2002:ad4:5c8b:0:b0:924:81f0:39c3 with SMTP id 6a1803df08f44-92481f03ac5mr70042706d6.47.1797816232150;
        Sun, 20 Dec 2026 17:23:52 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:51 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 5/5] slimbus: qcom-ngd-ctrl: Serialize system sleep with SSR/PDR handling
Date: Mon, 21 Dec 2026 01:23:37 +0000
Message-ID: <20261221012340.24138-6-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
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

The system sleep callbacks call the runtime PM callbacks directly
through pm_runtime_force_suspend() and pm_runtime_force_resume(), and
take no driver lock. ngd_up_work runs on the non-freezable system
workqueue and, once runtime PM is disabled, calls
qcom_slim_ngd_runtime_resume() directly, so it can power the controller
up during system suspend while runtime PM considers it suspended. The
SSR/PDR "down" teardown can also run concurrently with the sleep
callbacks and release the DMA channels twice.

Queue ngd_up_work on system_freezable_wq, and take ssr_lock in the
system sleep callbacks.

Found by static analysis.

Fixes: a899d324863a ("slimbus: qcom-ngd-ctrl: add Sub System Restart support")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 30 +++++++++++++++++++++++++++---
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index 317473c1a..ea72f29a4 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1571,7 +1571,7 @@ static int qcom_slim_ngd_ssr_pdr_notify(struct qcom_slim_ngd_ctrl *ctrl,
 		break;
 	case QCOM_SSR_AFTER_POWERUP:
 	case SERVREG_SERVICE_STATE_UP:
-		schedule_work(&ctrl->ngd_up_work);
+		queue_work(system_freezable_wq, &ctrl->ngd_up_work);
 		break;
 	default:
 		break;
@@ -1834,9 +1834,33 @@ static int __maybe_unused qcom_slim_ngd_runtime_suspend(struct device *dev)
 	return ret;
 }
 
+static int __maybe_unused qcom_slim_ngd_suspend(struct device *dev)
+{
+	struct qcom_slim_ngd_ctrl *ctrl = dev_get_drvdata(dev);
+	int ret;
+
+	/* Serialize against the SSR/PDR down teardown */
+	mutex_lock(&ctrl->ssr_lock);
+	ret = pm_runtime_force_suspend(dev);
+	mutex_unlock(&ctrl->ssr_lock);
+
+	return ret;
+}
+
+static int __maybe_unused qcom_slim_ngd_resume(struct device *dev)
+{
+	struct qcom_slim_ngd_ctrl *ctrl = dev_get_drvdata(dev);
+	int ret;
+
+	mutex_lock(&ctrl->ssr_lock);
+	ret = pm_runtime_force_resume(dev);
+	mutex_unlock(&ctrl->ssr_lock);
+
+	return ret;
+}
+
 static const struct dev_pm_ops qcom_slim_ngd_dev_pm_ops = {
-	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend,
-				pm_runtime_force_resume)
+	SET_SYSTEM_SLEEP_PM_OPS(qcom_slim_ngd_suspend, qcom_slim_ngd_resume)
 	SET_RUNTIME_PM_OPS(
 		qcom_slim_ngd_runtime_suspend,
 		qcom_slim_ngd_runtime_resume,
-- 
2.34.1

