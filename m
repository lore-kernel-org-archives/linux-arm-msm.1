Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829000;
	b=bSwtcyxCfGEIJ0Q087jE7odcjD7xtxoVmFtjKIUh0+MkMPxlBHSvD4p0FslUfNnUJzhj
	 zCeTwQpUOM6PbihhU8TKlCibxAQqvTUzZbgitQDlBDBIgcjA7Ed9mX3K8yxTZC2TCTAIl
	 ChuFdxfPoP2XH56r/PPkfTThHVW1DLnjfBOc/CfUVu+sTmflQhgcVAH8if0Ni4RcB6EZD
	 cMgx3m1ikOpvdC+IZieW9sGp8J6kPMdm8GhHupBIdHxiTDWDyDW/fDZdyv5dowDxhrBK9
	 t03wtxRKWzpaLallpIv6+fKkuCKltGsCoHLi07f9v4NcPbgfnCf/+DIq9g8NbemIlFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XFFAGUSYhLQSpzyFKUNE/XtvgFEC/FqyKkNWschAdkI=;
	b=L5ma5J8WmzZrBB9xRRyt4XaYklYdYjTJ6cpsCjqHu+bbZbSEauWEfuHkKNi0UIkuYGoT
	 of4tq0qqLrT+6XCdvhS+1hW4FNjV1E+9HZHG2MqydSP71qRf5SkSxrdIYPrsM5lXq+ulC
	 dOl32L1og3ZPTQSBwqgiVe9fEuXwLK6F44AOWPPP7+v3KK4Ia6dEMKyPIZZKF8No49teP
	 qRr4pcdAe6xWchqACrgDGb6yEKw/DxWdL7r8sneyVKQE0H0U/h4CBlr/OvviqnT7LNcSf
	 W4mgvcQfUc0XJp8U5svzJM7DXJsWAdk9ZjM7muUYCCkaeeqzoFIcNjHGTXsjz1TOMFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9zbqqa6;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32B90606A691
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 18:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32B90606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9zbqqa6
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so63945835e9.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 10:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828998; x=1799433798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFFAGUSYhLQSpzyFKUNE/XtvgFEC/FqyKkNWschAdkI=;
        b=k9zbqqa65k6AIzqZmotnpqFFsqfa9CVdONbF/tagvnKwaIajJkyOJb9WEAK6uPpZoO
         2AaOJSVC2AVxuSVhbxCPW00G54ms2/huP394N325foyoQUeT8hWSODVVwm8jDb+ayM1x
         T3lcSuXCWkmQIXlk2RmMRFvjIJXV+l3nIrje1YmTPLuJtMGf+zmn+FxT+9bUlWxBifTT
         uModHVoxTcsK6Ivr1d0fhFv1Ds9MbWylIN2/XwJOE263XMg0F5nFj/BhV+Roj5DcjTJe
         /S+vN8v3O66wUWvv/ajaoTYmYMGVnbkBT/q4cyvZmCS3Wt1xdtjkzPC9EFzBpiuJWbom
         Kdsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828998; x=1799433798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFFAGUSYhLQSpzyFKUNE/XtvgFEC/FqyKkNWschAdkI=;
        b=RElB1PGOx3+zKiWMYcSA7xsgd5jmymOzC6EmpdVGLT6P389cMbzeG/aQrjBmrUgiGv
         3Kn1AI2c+9E/4llY+BHcNO179LRGC4zkmxrannfW3a0ohMG7VLcJmxC63ooo4PjZ8Qbo
         RdcaXGFLb+7MNRY91k1F10vAcspXV7bx/SQiPLuiYeoFwBgFcCMd6a5FI9I+5MgFWS/P
         0Sd0MWQ7CgtQrvTnJWh1wFcqQk+BAZOuLpYoI8YvJN4Q/aLpvLdDQbDvnVF87/dJWymM
         8wqMthRlB1BXYJWc3qXlHgm0kIgYTGBXGt6wGYQkdtQJtza0uj5e/z5v3pIFMHrXnnoQ
         7Vug==
X-Forwarded-Encrypted: i=1; AL+hErHdpqIvk2Py0o1rVqcDelcK0G/hPngRwetlIMSjE0xGnZcL60hxmjue+drilN86YMmNYtJ96kPlnMgzmgdI@vger.kernel.org
X-Gm-Message-State: AB4q+uF9aNv0c5ZSjtSL+xhBSBaik7zLRs2/atVtPt6gW/WHAF0I1tbY
	I+AOLNwsMOHwio1kmVAZWKrH7WGtCCr8fz0a9+lupf96LPnIuyw91Es=
X-Gm-Gg: AZFdTZdHpinMde63Mu5SRWmJdFNpAGwt5oS37pY7awN1lkqAswSID5OgRTcqZbCrfy6
	Z4j5WAddYzqkQTYa5jYsSz6vK6XiA1UuuHrPaYieK+pORCcmzr1h1LCJO9YeDax02I2/4LHtyNf
	yUQsLONHdGefxWoHSq6UCLhy+KmIdOjSmnEzFyRi2fEkEkEjv8rQkVdJhUv31Iw/8b4RFoV3AIJ
	r1qx9Vr2hE/EP/u0xDAcfr06OIlOkvl6r3H4R5n1aXkT1+pxAvhHNuuI+4E5Wr+5ai8cDVkg+xg
	xELbybxDWHpTpWPS8f7Rq+vkvmoYupAaETxVM3xR5abJ8/4KP15w4H2ujMT2zaJHvbcQ3ryS5vx
	oyQi19BCiD8CJ5X6oQwSEv9J1l+b2RX5VBoE11zs7lcoI89Ocw5xcth2DQctfkrZE+MyVdDSMMA
	wcROj4Sbg0BZo7XzmFU2R0Le73fF1Tr3KTCzYO6EG4L0DKJhNzB1Ylab3C/wb7Fyeo79bLe/3U7
	hTTyE0WnzsYjbtOsm9LYMZwAnD7nuI7k79sR3ycRZCyqWVwhlk1cBFv3YRlzPD9ybgrNGDdedke
	jZxa3t9irHtEg1w/jciJGBvphbCkXBnE6FmiILtfrCpef6wKa7X4tQhnpsHRG/2vODDXa0VcKHp
	8DHzahHahNTDco7YV8g==
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bdcf8c089emr527204435e9.34.1798828998507;
        Fri, 01 Jan 2027 10:43:18 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1062830215e9.6.2027.01.01.10.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:43:18 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 2/2] media: iris: fix disable_irq deadlock and preserve IRIS_CORE_ERROR in core_init
Date: Fri,  1 Jan 2027 19:43:06 +0100
Message-ID: <20270101184306.42173-3-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101184306.42173-1-nicola084@gmail.com>
References: <20270101184306.42173-1-nicola084@gmail.com>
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

iris_vpu_power_off() calls blocking disable_irq(core->irq) while callers
hold core->lock, while iris_hfi_isr_handler() acquires core->lock.  If
an interrupt thread runs concurrently with power-off (during
iris_core_deinit(), iris_core_init() error unwind, or runtime
suspend/resume), disable_irq() waits for the IRQ thread while the IRQ
thread waits on core->lock, causing an AB-BA deadlock.

Track power/IRQ state with core->hw_powered, disable the IRQ with
disable_irq_nosync() before powering down the VPU, ignore interrupts in
iris_hfi_isr_handler() when !core->hw_powered (re-enabling the IRQ to
keep enable/disable depth balanced unless watchdog is set), and call
synchronize_irq() outside core->lock in iris_core_deinit(),
iris_core_init()'s error_power_off path, iris_pm_suspend(), and
iris_pm_resume().

Also preserve IRIS_CORE_ERROR on entry to iris_core_init() instead of
overwriting it with IRIS_CORE_DEINIT, serialize core->state updates to
IRIS_CORE_ERROR under core->lock, and schedule sys_error_handler when
iris_wait_for_system_response() times out.

Fixes: abf5bac63f68 ("media: iris: implement the boot sequence of the firmware")
Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
---

Note: root-cause analysis and patch drafting were assisted by an AI
coding agent under my direction; I reviewed the changes and tested them
on Samsung Galaxy Book4 Edge 14" (X1E80100) hardware and compile-tested
against mainline 4282ca8931bb (W=1).
 drivers/media/platform/qcom/iris/iris_core.c  | 24 ++++++++++++++++---
 drivers/media/platform/qcom/iris/iris_core.h  |  2 ++
 .../platform/qcom/iris/iris_hfi_common.c      |  8 +++++++
 .../qcom/iris/iris_hfi_gen2_response.c        |  3 +--
 drivers/media/platform/qcom/iris/iris_probe.c | 16 ++++++++++++-
 .../platform/qcom/iris/iris_vpu_common.c      | 11 ++++++---
 6 files changed, 55 insertions(+), 9 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index 39299a5..9907e26 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2022-2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
+#include <linux/interrupt.h>
 #include <linux/pm_runtime.h>
 
 #include "iris_core.h"
@@ -13,6 +14,7 @@
 
 void iris_core_deinit(struct iris_core *core)
 {
+	bool need_sync = false;
 	int ret;
 
 	ret = pm_runtime_resume_and_get(core->dev);
@@ -24,11 +26,19 @@ void iris_core_deinit(struct iris_core *core)
 		if (!ret)
 			iris_vpu_power_off(core);
 
-		iris_hfi_queues_deinit(core);
-		core->state = IRIS_CORE_DEINIT;
+		core->state = IRIS_CORE_ERROR;
+		need_sync = true;
 	}
 	mutex_unlock(&core->lock);
 
+	if (need_sync) {
+		synchronize_irq(core->irq);
+		mutex_lock(&core->lock);
+		iris_hfi_queues_deinit(core);
+		core->state = IRIS_CORE_DEINIT;
+		mutex_unlock(&core->lock);
+	}
+
 	if (!ret)
 		pm_runtime_put_sync(core->dev);
 }
@@ -43,7 +53,11 @@ static int iris_wait_for_system_response(struct iris_core *core)
 	ret = wait_for_completion_timeout(&core->core_init_done,
 					  msecs_to_jiffies(HW_RESPONSE_TIMEOUT_VALUE));
 	if (!ret) {
+		mutex_lock(&core->lock);
 		core->state = IRIS_CORE_ERROR;
+		mutex_unlock(&core->lock);
+		schedule_delayed_work(&core->sys_error_handler,
+				      msecs_to_jiffies(10));
 		return -ETIMEDOUT;
 	}
 
@@ -61,7 +75,7 @@ int iris_core_init(struct iris_core *core)
 		goto exit;
 	} else if (core->state == IRIS_CORE_ERROR) {
 		ret = -EINVAL;
-		goto error;
+		goto exit;
 	}
 
 	core->state = IRIS_CORE_INIT;
@@ -105,6 +119,10 @@ error_unload_fw:
 	iris_fw_unload(core);
 error_power_off:
 	iris_vpu_power_off(core);
+	core->state = IRIS_CORE_ERROR;
+	mutex_unlock(&core->lock);
+	synchronize_irq(core->irq);
+	mutex_lock(&core->lock);
 error_queue_deinit:
 	iris_hfi_queues_deinit(core);
 error:
diff --git a/drivers/media/platform/qcom/iris/iris_core.h b/drivers/media/platform/qcom/iris/iris_core.h
index 3e4cf65..a668541 100644
--- a/drivers/media/platform/qcom/iris/iris_core.h
+++ b/drivers/media/platform/qcom/iris/iris_core.h
@@ -82,6 +82,7 @@ struct qcom_ubwc_cfg_data;
  * @inst_fw_caps_dec: an array of supported instance capabilities by decoder
  * @inst_fw_caps_enc: an array of supported instance capabilities by encoder
  * @iova_state: a pointer to an array of dma_iova_state entries reserved for restricted IOVA region
+ * @hw_powered: tracks whether VPU power/clocks and IRQ are currently enabled
  */
 
 struct iris_core {
@@ -129,6 +130,7 @@ struct iris_core {
 	struct platform_inst_fw_cap		inst_fw_caps_dec[INST_FW_CAP_MAX];
 	struct platform_inst_fw_cap		inst_fw_caps_enc[INST_FW_CAP_MAX];
 	struct dma_iova_state			*iova_state;
+	bool					hw_powered;
 };
 
 int iris_core_init(struct iris_core *core);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.c b/drivers/media/platform/qcom/iris/iris_hfi_common.c
index dad906d..2a1685e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.c
@@ -105,6 +105,14 @@ irqreturn_t iris_hfi_isr_handler(int irq, void *data)
 		return IRQ_NONE;
 
 	mutex_lock(&core->lock);
+	if (!core->hw_powered) {
+		bool wd = !!iris_vpu_watchdog(core, core->intr_status);
+
+		mutex_unlock(&core->lock);
+		if (!wd)
+			enable_irq(irq);
+		return IRQ_HANDLED;
+	}
 	pm_runtime_mark_last_busy(core->dev);
 	iris_vpu_clear_interrupt(core);
 	mutex_unlock(&core->lock);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index 0c4ee63..49c1dd1 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -280,9 +280,8 @@ static int iris_hfi_gen2_handle_system_error(struct iris_core *core,
 	if (pkt)
 		dev_err(core->dev, "received system error of type %#x\n", pkt->type);
 
-	core->state = IRIS_CORE_ERROR;
-
 	mutex_lock(&core->lock);
+	core->state = IRIS_CORE_ERROR;
 	list_for_each_entry(instance, &core->instances, list)
 		iris_inst_change_state(instance, IRIS_INST_ERROR);
 	mutex_unlock(&core->lock);
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 3c9bee9..0e651eb 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -5,6 +5,7 @@
 
 #include <linux/clk.h>
 #include <linux/interconnect.h>
+#include <linux/interrupt.h>
 #include <linux/module.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
@@ -381,6 +382,7 @@ err_unresv_iova_region:
 static int __maybe_unused iris_pm_suspend(struct device *dev)
 {
 	struct iris_core *core;
+	bool need_sync = false;
 	int ret = 0;
 
 	core = dev_get_drvdata(dev);
@@ -390,16 +392,22 @@ static int __maybe_unused iris_pm_suspend(struct device *dev)
 		goto exit;
 
 	ret = iris_hfi_pm_suspend(core);
+	if (!ret)
+		need_sync = true;
 
 exit:
 	mutex_unlock(&core->lock);
 
+	if (need_sync)
+		synchronize_irq(core->irq);
+
 	return ret;
 }
 
 static int __maybe_unused iris_pm_resume(struct device *dev)
 {
 	struct iris_core *core;
+	bool need_sync = false;
 	int ret = 0;
 
 	core = dev_get_drvdata(dev);
@@ -409,11 +417,17 @@ static int __maybe_unused iris_pm_resume(struct device *dev)
 		goto exit;
 
 	ret = iris_hfi_pm_resume(core);
-	pm_runtime_mark_last_busy(core->dev);
+	if (ret)
+		need_sync = true;
+	else
+		pm_runtime_mark_last_busy(core->dev);
 
 exit:
 	mutex_unlock(&core->lock);
 
+	if (need_sync)
+		synchronize_irq(core->irq);
+
 	return ret;
 }
 
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
index f277120..6ad0806 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
@@ -234,13 +234,17 @@ void iris_vpu_power_off_hw(struct iris_core *core)
 
 void iris_vpu_power_off(struct iris_core *core)
 {
+	if (!core->hw_powered)
+		return;
+
+	core->hw_powered = false;
+	if (!iris_vpu_watchdog(core, core->intr_status))
+		disable_irq_nosync(core->irq);
+
 	iris_opp_set_rate(core->dev, 0);
 	core->iris_platform_data->vpu_ops->power_off_hw(core);
 	core->iris_platform_data->vpu_ops->power_off_controller(core);
 	iris_unset_icc_bw(core);
-
-	if (!iris_vpu_watchdog(core, core->intr_status))
-		disable_irq(core->irq);
 }
 
 int iris_vpu_power_on_controller(struct iris_core *core)
@@ -525,6 +529,7 @@ int iris_vpu_power_on(struct iris_core *core)
 
 	core->iris_platform_data->vpu_ops->interrupt_init(core);
 	core->intr_status = 0;
+	core->hw_powered = true;
 	enable_irq(core->irq);
 
 	return 0;
-- 
2.56.1

