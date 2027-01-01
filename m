Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828980;
	b=IOtoKi+gvZs9zGwWHZ3bN6QeNWDGx63yeUEqRDDIJ1C2zrcHLGxD9SwcskY/2Wt9pzx+
	 tJONTIJh/8GX2UVsM/cd0gE63vJ8KRz84So9fhhyZMHSL/as0QGLKXsTrCCPGX/EWg/eN
	 GBGI+iAnMrDzkikKqhWpdLFu9B+21vQaLnk9m/fRQxSCg+XPrtzEqiQKvsg1KoZaVVXhQ
	 jx1HssJpHoPx/AdeftmiGrbQv+W1mtb3ToCEjrFWv4w+K4Q1EBXaraeL7gUVErXKSM2e7
	 GNf0+FoKZ/QyVPOTH935r/lVd86LhL/QNMSa8JFN7aFmnH0IawFjE0RXf+jtXc/9cYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CPnGYnbnDo5LRW0MguYMdrGQJ0VYx7FpthjQeTNZDa4=;
	b=0IMMjdZMo3M1QzYOg+J9j+WDkHRCBXV7BIH3NBAU6v+wsu8BCYJQso1O4PGTpaXGtGFm
	 yp2RluETIXzoGm9ftIVKIm+eQbWttN+fnG9RlqVKbMoZ6ToLkUFXkIpaEEHu5eA0ec/Tg
	 ko6U1qRCoFOakT1ZSHxfRmZjl7Ee3fCUg3RcaY8PYdXBiA4c/RShxIHVvIhFoyMkBJtld
	 TvbkzCuBmlU2d1cNqTuzEtCZWSH0yZMc8SUrapOuyVHtIyS8IYMn5G4vyGNyGdPIf3I37
	 lXT3XUMmbafdoyUpWgOFyPY8QrHjqIL2iD/Tnr16WQgudKM4ecUDQk5koGeqWYugOAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZyfVNhp;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E20606A685
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 18:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E20606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZyfVNhp
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso85118875e9.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 10:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828978; x=1799433778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CPnGYnbnDo5LRW0MguYMdrGQJ0VYx7FpthjQeTNZDa4=;
        b=fZyfVNhpG3dTpmlud1fXAVyXNBVdsukjhPbGT7c4UvWAKZ39S6X2TNYMT9qoamRCEV
         nrTEP+KdCCA/FYtGgeHBsiuV2cd0nCKxwUipcQO49fPBjH0mYg56vU692/fVGfEPqh/P
         CQtKpaolIKNwGZgu1r9lkBwvV4hea6XLvwFlI+v+nk9dDm0UCAF2OCLN6BWBIF3+Mn2n
         /5sUqTSStRH3QG81DC9Jiq7ziT10qAnKTCfnSybLhGz/NKexePBYBpKxYQyI89vE4wzu
         +OJEYNE3u+U09xVaUJ8yf2KIRSqtHSa1tS1uHoIeHhs4LZPCckcSU/OHH5LYfzPkMHfW
         o6Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828978; x=1799433778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CPnGYnbnDo5LRW0MguYMdrGQJ0VYx7FpthjQeTNZDa4=;
        b=Ni5TcZ1Ee+cFClZB5zha5vIa39EXgr8MuXnMQ4rRnb8TUe+C4Hn/BClN7unjxJ5vMi
         4mAOkB1+HZDhMjMdOqYBBhikU0LZFon1E4fdZ/NDIh3DQq8WxIL4af1wxLz6uZbISzUH
         lfoBEJTM8xatTgyQKUYY3ZE9+0JRyQpN3bgAkjCAUWD1rboTPp/HJmmtWuRvL0u/xNRu
         dTw37h6e8NjdAiBRd64jxszhoEHLAybYK7ZFc+9a0q5h4vFAacmsfrVPuVLk1NLxH2kt
         WejJUjA0Y6FlXXJQnMnR6RCODa7rNKomh8lyWqbZQHaN1lemHx0pFcOwz0IMr7BN4aXs
         YvxQ==
X-Forwarded-Encrypted: i=1; AL+hErGoya7BanWbYzM8uYUifKXg3xmrg3dgLZeBE/PUGEdZh0znhqKYKS2SPO0jg9qFmmPZzgJM6cky9ArRNHJ+@vger.kernel.org
X-Gm-Message-State: AB4q+uFNZv3Xj5+jXnxBjy8mzbsqe38c/P/Iqmt/bpY7BBPsW7+SzxzE
	xcHGNRBKMZ1tsqnY9pKWimMU2fSKTFGUAv6uqjfMbsI9cbAGA+/iEUQ=
X-Gm-Gg: AZFdTZfG4KYLlj32wQftWeXlZxN5S1n8LTV+jTALO+Ncexx/c/SpP52rZXTQe6YLqB/
	aheMAH+x5+4m4iqh2UUjkJQH3ft6IrGDs1TNUofKOUIonAtDq1hPQbuXCEFXbwmM5MSGeDlPmOd
	Ewwrn3MVeqw0xcCWrliFRi8AQST8K6T4pQPeSE0gDDGHRMku1mVm6bNY7EM46MCb1Blr6EdAPTG
	2me+ApB7M418wBBhOotEQrzmevOSHGrjdk94+Uk9svoW3J8JSJv3bnrkzlK98qmb3PoHCNZyIBg
	6Esst4OiStBy95mo544h9If0M1n1Fa+xGmbgb0hD9UK6tiTrbQoKnjKA7/ZNa3JAhcsqHaAEnEs
	0GQwOKmtXuMHMNoQSOtBADlO08onngUOt5vOMKzTWjIkn+fCDS6z04mYlz50W+VbIz+1xFsaUnm
	aIPGE3+zyKkkQgZIYJhi4t2b2OLnzzoHzZZ1GMo00AQJ80yOQvL1ffEYxX9o1uh1Op505y11a6X
	AoI1Wb7dwQdzM/A40wONx5k2aAQbQPTJwbndzRMffT/9FYL3MUc9sC39LYWCl3tTZEILtJqERF8
	yRcP6vJ6yXefRb2C4p2HPjye15kMZxiyJqdIMrKYCFPOMrZijqb9YTY9rBrY1lombfBFL3rTFnP
	c/NxH/gVwm9SMUHDbRg==
X-Received: by 2002:a05:600c:470a:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bdcf8ce2f8mr518777155e9.19.1798828978490;
        Fri, 01 Jan 2027 10:42:58 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1331873765e9.8.2027.01.01.10.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:42:58 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 2/2] soundwire: qcom: defer slave status handling to a workqueue
Date: Fri,  1 Jan 2027 19:42:39 +0100
Message-ID: <20270101184239.41819-3-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101184239.41819-1-nicola084@gmail.com>
References: <20270101184239.41819-1-nicola084@gmail.com>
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

Calling sdw_handle_slave_status() synchronously from
swrm_runtime_resume() or the threaded IRQ handler causes a runtime-PM
self-deadlock whenever a peripheral reports SDW_SLAVE_ALERT (as
wcd9380-codec does):

- From swrm_runtime_resume() (when clock_stop_not_supported is set),
  sdw_handle_slave_alerts() calls pm_runtime_get_sync(&slave->dev)
  while the parent controller is still in RPM_RESUMING, deadlocking on
  its own runtime resume and leaving ASoC/userspace wedged in D state.
- From qcom_swrm_irq_handler(), calling sdw_handle_slave_alerts()
  inside the threaded IRQ handler deadlocks with
  synchronize_irq(ctrl->irq) in swrm_runtime_suspend() if the
  controller is concurrently runtime-suspending.

Defer sdw_handle_slave_status() to a dedicated status_work work_struct
(as cadence_master and amd_manager do) that reads SWRM_MCP_SLV_STATUS
into a local array under pm_runtime_get_sync(ctrl->dev).  Mask
SLAVE_PEND_IRQ in the IRQ handler until status_work handles and clears
the alert, mark the controller active before qcom_swrm_init(), and call
disable_work_sync(&ctrl->status_work) in the remove and probe error
paths.

Fixes: 74e79da9fd46 ("soundwire: qcom: add runtime pm support")
Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
---

Note: root-cause analysis and patch drafting were assisted by an AI
coding agent under my direction; I reviewed the changes and tested them
on Samsung Galaxy Book4 Edge 14" (X1E80100) hardware and compile-tested
against mainline 4282ca8931bb (W=1).
 drivers/soundwire/qcom.c | 77 +++++++++++++++++++++++++++++++++++++---
 1 file changed, 72 insertions(+), 5 deletions(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 4ff7004..c704565 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -17,6 +17,7 @@
 #include <linux/slab.h>
 #include <linux/pm_wakeirq.h>
 #include <linux/slimbus.h>
+#include <linux/workqueue.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/soundwire/sdw_registers.h>
 #include <sound/pcm_params.h>
@@ -236,6 +237,7 @@ struct qcom_swrm_ctrl {
 	struct mutex port_lock;
 	/* Interrupt mask and broadcast completion lock */
 	struct mutex intr_lock;
+	struct work_struct status_work;
 	struct clk *hclk;
 	int irq;
 	u32 ee;
@@ -834,6 +836,66 @@ static void qcom_swrm_complete_broadcast(struct qcom_swrm_ctrl *ctrl)
 	}
 }
 
+static void qcom_swrm_update_intr_mask(struct qcom_swrm_ctrl *ctrl,
+				       u32 clear, u32 set)
+{
+	guard(mutex)(&ctrl->intr_lock);
+
+	ctrl->intr_mask = (ctrl->intr_mask & ~clear) | set;
+	if (ctrl->version < SWRM_VERSION_2_0_0)
+		ctrl->reg_write(ctrl,
+				ctrl->reg_layout[SWRM_REG_INTERRUPT_MASK_ADDR],
+				ctrl->intr_mask);
+	ctrl->reg_write(ctrl, ctrl->reg_layout[SWRM_REG_INTERRUPT_CPU_EN],
+			ctrl->intr_mask);
+}
+
+static void qcom_swrm_read_slave_status(struct qcom_swrm_ctrl *ctrl,
+					enum sdw_slave_status status[])
+{
+	u32 val;
+	int i;
+
+	ctrl->reg_read(ctrl, SWRM_MCP_SLV_STATUS, &val);
+	status[0] = SDW_SLAVE_UNATTACHED;
+
+	for (i = 1; i <= SDW_MAX_DEVICES; i++)
+		status[i] = (val >> (i * SWRM_MCP_SLV_STATUS_SZ)) &
+			    SWRM_MCP_SLV_STATUS_MASK;
+}
+
+static void qcom_swrm_status_work(struct work_struct *work)
+{
+	struct qcom_swrm_ctrl *ctrl =
+		container_of(work, struct qcom_swrm_ctrl, status_work);
+	enum sdw_slave_status status[SDW_MAX_DEVICES + 1];
+	int ret;
+
+	ret = pm_runtime_get_sync(ctrl->dev);
+	if (ret < 0 && (ret != -EACCES || pm_runtime_status_suspended(ctrl->dev))) {
+		if (ret != -EACCES)
+			dev_err_ratelimited(ctrl->dev,
+					    "pm_runtime_get_sync failed in %s, ret %d\n",
+					    __func__, ret);
+		pm_runtime_put_noidle(ctrl->dev);
+		return;
+	}
+
+	qcom_swrm_read_slave_status(ctrl, status);
+	sdw_handle_slave_status(&ctrl->bus, status);
+
+	/*
+	 * Clear any slave alert latched while status handling ran, then
+	 * unmask SLAVE_PEND_IRQ so subsequent alerts are delivered.
+	 */
+	ctrl->reg_write(ctrl, ctrl->reg_layout[SWRM_REG_INTERRUPT_CLEAR],
+			SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ);
+	qcom_swrm_update_intr_mask(ctrl, 0, SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ);
+
+	pm_runtime_mark_last_busy(ctrl->dev);
+	pm_runtime_put_autosuspend(ctrl->dev);
+}
+
 static irqreturn_t qcom_swrm_irq_handler(int irq, void *dev_id)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_id;
@@ -864,7 +926,9 @@ static irqreturn_t qcom_swrm_irq_handler(int irq, void *dev_id)
 					dev_err_ratelimited(ctrl->dev,
 					    "no slave alert found.spurious interrupt\n");
 				} else {
-					sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+					qcom_swrm_update_intr_mask(ctrl,
+						SWRM_INTERRUPT_STATUS_SLAVE_PEND_IRQ, 0);
+					schedule_work(&ctrl->status_work);
 				}
 
 				break;
@@ -878,7 +942,7 @@ static irqreturn_t qcom_swrm_irq_handler(int irq, void *dev_id)
 				} else {
 					qcom_swrm_get_device_status(ctrl);
 					qcom_swrm_enumerate(&ctrl->bus);
-					sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+					schedule_work(&ctrl->status_work);
 				}
 				break;
 			case SWRM_INTERRUPT_STATUS_MASTER_CLASH_DET:
@@ -2003,6 +2067,7 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	dev_set_drvdata(&pdev->dev, ctrl);
 	mutex_init(&ctrl->port_lock);
 	mutex_init(&ctrl->intr_lock);
+	INIT_WORK(&ctrl->status_work, qcom_swrm_status_work);
 	init_completion(&ctrl->broadcast);
 	init_completion(&ctrl->enumeration);
 
@@ -2095,6 +2160,7 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 		goto err_clk;
 	}
 
+	pm_runtime_set_active(dev);
 	qcom_swrm_init(ctrl);
 
 	if (ctrl->mm_role == QCOM_SWRM_MM_PRIMARY && ctrl->peer_ctrl) {
@@ -2118,7 +2184,6 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	pm_runtime_set_autosuspend_delay(dev, 3000);
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_mark_last_busy(dev);
-	pm_runtime_set_active(dev);
 	pm_runtime_enable(dev);
 
 #ifdef CONFIG_DEBUG_FS
@@ -2135,6 +2200,7 @@ err_master_add:
 	if (ctrl->wake_irq > 0 &&
 	    !irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
 		disable_irq(ctrl->wake_irq);
+	disable_work_sync(&ctrl->status_work);
 	sdw_bus_master_delete(&ctrl->bus);
 err_clk:
 	/* tear down cross-link + mask peer IRQs before devres frees us */
@@ -2149,6 +2215,7 @@ err_clk:
 		ctrl->peer_ctrl = NULL;
 	}
 	clk_disable_unprepare(ctrl->hclk);
+	pm_runtime_set_suspended(dev);
 err_init:
 	return ret;
 }
@@ -2170,6 +2237,7 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	if (ctrl->wake_irq > 0 &&
 	    !irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
 		disable_irq(ctrl->wake_irq);
+	disable_work_sync(&ctrl->status_work);
 	/* delete bus before dropping peer_ctrl; in-flight ops deref it */
 	sdw_bus_master_delete(&ctrl->bus);
 
@@ -2233,8 +2301,7 @@ static int __maybe_unused swrm_runtime_resume(struct device *dev)
 		/* wait for hw enumeration to complete */
 		wait_for_completion_timeout(&ctrl->enumeration,
 					    msecs_to_jiffies(TIMEOUT_MS));
-		qcom_swrm_get_device_status(ctrl);
-		sdw_handle_slave_status(&ctrl->bus, ctrl->status);
+		schedule_work(&ctrl->status_work);
 	} else {
 		reset_control_reset(ctrl->audio_cgcr);
 
-- 
2.56.1

