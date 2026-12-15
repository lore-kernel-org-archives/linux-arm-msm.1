Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347420;
	b=3VJ+u8ZHKE64cYaE36M0lM2uWL2z3tYtukcQn7yeqVmn3FIC02yk0Q1hCs65Qc5RlKpv
	 TIIImMSt13GabJ5aVOmBjD4W29YumirMAbDqfwo83Vy8BBdYFLGvk5jPaGQL+/oT62APW
	 oKYb3XO9HzvPSQ55H6XC9XvN7zipmtd1m5XEetPLGVEn2CrnaWcskbKHjIUNsuKSH576U
	 UA+4XvuKyhCAGSlF/D3wMuntl62AY1rlIxfdp4qNvdHY1e3sLqMOq1T/cN1WfV0CAznFe
	 1Ki93xvHGVIzz5wbaA/0aEtUQBMXfQ3Bs+wDmILfBzBp6CjrbTko7N09HJJU1RZEuRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=34hb9B/D28N1tChudHHPNDqslSkOP3d5Q/22lkezvVg=;
	b=4I5DXlCxWye/lCf+gtq2eqJbtEjt2IGVPnbwiuYW0hJE9+jjt3sKhNxYnrwldlU6tEy4
	 wa75LtLrqIxeEfsWXsQADGRjonROyZ0JOQOw3pBUVAiJLwWyvkPNf7HEJ2iU+K03m5pvf
	 BFU8tRmJRP3YdwQZ3YEiP3jD3TFcQhEGpH2XHfdO5UEqozOOrJ/DMgBp5rXchK5qPWv11
	 ofKwqPNe63QXM9ycLjfGXGgy7ORpNVTwZRUJXwquZlxcvlbytdbPbRycXO89mJO3GOPld
	 H64ClwJ+JasRVUr/eNfB1yCZyeRvTLeWk4MGIxfbmSAdOWkPJWWhRuuIsgsMOOy4Btw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIbGjfW7;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214B8606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214B8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wIbGjfW7
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ceef2408so132993366b.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347418; x=1797952218; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=34hb9B/D28N1tChudHHPNDqslSkOP3d5Q/22lkezvVg=;
        b=wIbGjfW7Zvof5YP7NTnBe/7iNQNhiKOEIpLFuTV53KSiI1eMdB01WNoW8Pl02C9v+W
         3UfuOwKqb4yF3nzu4RQD27uMliREXE9AY6D2+acfDttcz/roaQ0sAoh4ik61+okCXWpe
         xuFer2hUTuREr2l3AUPpRCQQMczyb3oTkw7dVb+n09iYyeKryKt4JN6peKxt4IJS7W1p
         8eBWKxrBvJYLB6tnD7V8HYYqwPgV1qDEyw+zXIbjigRi4h5aabN3D/gk4AnURjm1s3Af
         vczwXjawfv0JH4ZT0gIOxN/sgJm93ZdMpGexZZbwDpa7OW+aQbybJWEstSgwUOMWqYhs
         gx/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347418; x=1797952218;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=34hb9B/D28N1tChudHHPNDqslSkOP3d5Q/22lkezvVg=;
        b=EsGmPnlNGyWrH1z92aEhZ6tG3wAm5/MKwohmXWMyHGi9Ym5brljHkg46sXC3Wd/4PM
         7rJqfsNo/4xB0rfCBeLCKF6MwC3JTidQbyFomHS4KA6+qVukmra8lRy56Y9HpgJI6ZBq
         sZZ+D6iL9BMlk3Hwf0wIEW3/nu6S6x12GXhLrJchEqkE+F5edXq9lUDqh6cE5FuYrj+3
         YVxt7UjvZINEVG1Xx0WsS9QJdjjKTZ+RxPFIPHumKmH6B/Hj/LuQhBfDqKnjAL5MJL7J
         nFoATsyjZyeCbGgShAnPeCfDhzlLztU9ZVGNNMqh81X6u48CoaiakUxBHhJgGJQ/2/J4
         Yvvw==
X-Forwarded-Encrypted: i=1; AL+hErHcNSePiUpmdMekYRGWGOIfydD26+Cb3CR6lCNHllV0QwwpPsVGfAB38eEpkq6+rYhz8/6SnL6O2oXHD2fK@vger.kernel.org
X-Gm-Message-State: APuU4Z/5BTl9QOpZo3pWtgkownbzWXIoDuYuT0DS2PSR0RB3EGg+H/Kt
	labdda1eoICmV+4qUSTE9fNvaIxwhL5jbANl5oVp4+5gANSiMwqKeY5p
X-Gm-Gg: AZFdTZeyD63H+GII3bbuqWXyKoYyT8osEaRRgMtxs5QCStlEPrKPyKK0JR3jtPVOy6r
	/Yf3CvajVw2ozbs20ZX7TbB7rYqvSkJLJnQ1/+hfxNiYDjDvS2eh6xIqcY4NQ5dfAnLS5Ln+3E1
	HAFOXAzhk+ux6pmnMSu0rJSTooF6PsquB/00PwQbQ8VKf4s5X5NYrV78ywizaMro6L237R8XlZf
	diFEBlGsm3etEzX5tUWo9pFU28VZK+Z/N4LiywBgpUO1tjaMLTSOkFMW4/sluPVH12HaQeiVJYb
	tqTaeAmDnCDrHsgP7BJCFYHu74qSEdO0asRBhlGQnoY/thBkqg8Dn5XHyONVzBm9ZzBjSRKpiX5
	1ojG08JgwXRf1H0FF/bDvjUVIrZ9/Vsi7ZUnIO6E6ZnsoNhuQ+9l8tnsVL6iMM6bxoN0lYAtcCR
	h+OM1ieMYDVUtYRJw9+Tn55qmFf9ZfZGxMQUEY1vr9tWpxH+jjfZLShl+PDa2DYBhvrdxOfgmtH
	LsMBjU2LgNI16LO+cQBFMpey6l0pyKmnS17VGfhqLjkKBgPoHrVUj8X1sJSXqRUIuBcaa51zXxK
	TaIEMrsueIJe2Upatq0GwL5RUcPyW64vRtJk3sdtt006o0PUiBcGJwQstiuyFXpUQacT
X-Received: by 2002:a17:907:7b86:b0:c50:5005:8ecf with SMTP id a640c23a62f3a-c55f3a7b647mr721304966b.8.1797347418153;
        Tue, 15 Dec 2026 07:10:18 -0800 (PST)
Received: from [127.0.0.1] ([104.28.225.250])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed40sm70084166b.38.2026.12.15.07.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:10:17 -0800 (PST)
Message-ID: <be966525cae3496380cd0f9e2fad6a7c0799d470.1797346316.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Tue, 15 Dec 2026 20:09:49 +0500
Subject: [PATCH v3 4/4] usb: typec: qcom-pmic-typec: support wakeup on attach
 and detach
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
    Heikki Krogerus <heikki.krogerus@linux.intel.com>,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
    Neil Armstrong <neil.armstrong@linaro.org>,
    linux-usb@vger.kernel.org,
    linux-arm-msm@vger.kernel.org
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

spmi-pmic-arb masks non-wakeup interrupts across suspend and clears
their latched status when it unmasks them, so a Type-C attach or detach
during suspend is lost: after resume TCPM still sees the old state. A
charger plugged in during s2idle stays at default USB power, as the
charger driver finds a BC1.2 DCP, and no PD contract is negotiated until
the cable is replugged.

Make the port wakeup capable and, when wakeup is enabled, arm the
attach-detach and cc-state-change interrupts, which are wakeup sources in
the downstream driver too. Wakeup stays disabled by default. On resume
let TCPM re-read CC and VBUS, so a change made while wakeup was disabled
is noticed as well. Defer port IRQ notifications until resume so that
TCPM cannot start mux transfers from a wake IRQ before early resume.

Keep a pending CC notification across debounce and retry it from the
timer work if get_cc() races with a new interval. Hold a wakeup event
while TCPM debounces CC and negotiates the contract.

Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c |  25 ++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |   2 +
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 122 +++++++++++++++---
 3 files changed, 128 insertions(+), 21 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6aae..aae8430d6 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -110,6 +110,9 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 	if (ret)
 		goto pdphy_stop;
 
+	/* Off by default, userspace enables it through power/wakeup */
+	device_set_wakeup_capable(dev, true);
+
 	return 0;
 
 pdphy_stop:
@@ -134,6 +137,27 @@ static void qcom_pmic_typec_remove(struct platform_device *pdev)
 	fwnode_handle_put(tcpm->tcpc.fwnode);
 }
 
+static int qcom_pmic_typec_suspend(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	tcpm->port_suspend(tcpm);
+
+	return 0;
+}
+
+static int qcom_pmic_typec_resume(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	tcpm->port_resume(tcpm);
+
+	return 0;
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(qcom_pmic_typec_pm_ops,
+				qcom_pmic_typec_suspend, qcom_pmic_typec_resume);
+
 static const struct pmic_typec_resources pm8150b_typec_res = {
 	.pdphy_res = &pm8150b_pdphy_res,
 	.port_res = &pm8150b_port_res,
@@ -155,6 +179,7 @@ static struct platform_driver qcom_pmic_typec_driver = {
 	.driver = {
 		.name = "qcom,pmic-typec",
 		.of_match_table = qcom_pmic_typec_table,
+		.pm = pm_sleep_ptr(&qcom_pmic_typec_pm_ops),
 	},
 	.probe = qcom_pmic_typec_probe,
 	.remove = qcom_pmic_typec_remove,
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
index 3c75820c9..f39278bd9 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
@@ -20,6 +20,8 @@ struct pmic_typec {
 	int (*port_start)(struct pmic_typec *tcpm,
 			  struct tcpm_port *tcpm_port);
 	void (*port_stop)(struct pmic_typec *tcpm);
+	void (*port_suspend)(struct pmic_typec *tcpm);
+	void (*port_resume)(struct pmic_typec *tcpm);
 };
 
 #define tcpc_to_tcpm(_tcpc_) container_of(_tcpc_, struct pmic_typec, tcpc)
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index 97eb45259..28b5fe16f 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -161,6 +161,7 @@
 
 struct pmic_typec_port_irq_data {
 	int				virq;
+	bool				wake_armed;
 	int				irq;
 	struct pmic_typec_port		*pmic_typec_port;
 };
@@ -178,6 +179,8 @@ struct pmic_typec_port {
 	struct mutex			vbus_lock;		/* VBUS state serialization */
 
 	int				cc;
+	bool				suspended;
+	bool				cc_pending;
 	bool				debouncing_cc;
 	struct delayed_work		cc_debounce_dwork;
 
@@ -227,24 +230,41 @@ static void qcom_pmic_typec_port_cc_debounce(struct work_struct *work)
 	unsigned long flags;
 
 	spin_lock_irqsave(&pmic_typec_port->lock, flags);
+	/* A new CC setting may have rearmed the timer while we waited. */
+	if (delayed_work_pending(&pmic_typec_port->cc_debounce_dwork))
+		goto out;
+
 	pmic_typec_port->debouncing_cc = false;
+	if (pmic_typec_port->cc_pending && !pmic_typec_port->suspended &&
+	    pmic_typec_port->tcpm_port) {
+		pmic_typec_port->cc_pending = false;
+		tcpm_cc_change(pmic_typec_port->tcpm_port);
+	}
+out:
 	spin_unlock_irqrestore(&pmic_typec_port->lock, flags);
-
-	dev_dbg(pmic_typec_port->dev, "Debounce cc complete\n");
 }
 
+/* CC debounce, Source_Capabilities wait and up to two Hard Resets */
+#define PMIC_TYPEC_WAKEUP_HOLD_MS	5000
+
 static irqreturn_t pmic_typec_port_isr(int irq, void *dev_id)
 {
 	struct pmic_typec_port_irq_data *irq_data = dev_id;
 	struct pmic_typec_port *pmic_typec_port = irq_data->pmic_typec_port;
 	u32 misc_stat;
-	bool vbus_change = false;
-	bool cc_change = false;
 	unsigned long flags;
 	int ret;
 
 	spin_lock_irqsave(&pmic_typec_port->lock, flags);
 
+	if (irq_data->virq == PMIC_TYPEC_CC_STATE_IRQ ||
+	    irq_data->virq == PMIC_TYPEC_ATTACH_DETACH_IRQ)
+		pm_wakeup_event(pmic_typec_port->dev, PMIC_TYPEC_WAKEUP_HOLD_MS);
+
+	/* The mux bus may not be resumed yet; resume resyncs TCPM. */
+	if (pmic_typec_port->suspended)
+		goto done;
+
 	ret = regmap_read(pmic_typec_port->regmap,
 			  pmic_typec_port->base + TYPEC_MISC_STATUS_REG,
 			  &misc_stat);
@@ -253,24 +273,20 @@ static irqreturn_t pmic_typec_port_isr(int irq, void *dev_id)
 
 	switch (irq_data->virq) {
 	case PMIC_TYPEC_VBUS_IRQ:
-		vbus_change = true;
+		tcpm_vbus_change(pmic_typec_port->tcpm_port);
 		break;
 	case PMIC_TYPEC_CC_STATE_IRQ:
 	case PMIC_TYPEC_ATTACH_DETACH_IRQ:
-		if (!pmic_typec_port->debouncing_cc)
-			cc_change = true;
+		if (pmic_typec_port->debouncing_cc)
+			pmic_typec_port->cc_pending = true;
+		else
+			tcpm_cc_change(pmic_typec_port->tcpm_port);
 		break;
 	}
 
 done:
 	spin_unlock_irqrestore(&pmic_typec_port->lock, flags);
 
-	if (vbus_change)
-		tcpm_vbus_change(pmic_typec_port->tcpm_port);
-
-	if (cc_change)
-		tcpm_cc_change(pmic_typec_port->tcpm_port);
-
 	return IRQ_HANDLED;
 }
 
@@ -370,6 +386,14 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 	bool attached;
 	int ret = 0;
 
+	/* A CC change can race with a new debounce after notification. */
+	scoped_guard(spinlock_irqsave, &pmic_typec_port->lock) {
+		if (pmic_typec_port->debouncing_cc) {
+			pmic_typec_port->cc_pending = true;
+			return -EBUSY;
+		}
+	}
+
 	ret = regmap_read(pmic_typec_port->regmap,
 			  pmic_typec_port->base + TYPEC_MISC_STATUS_REG, &misc);
 	if (ret)
@@ -377,11 +401,6 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 
 	attached = !!(misc & CC_ATTACHED);
 
-	if (pmic_typec_port->debouncing_cc) {
-		ret = -EBUSY;
-		goto done;
-	}
-
 	*cc1 = TYPEC_CC_OPEN;
 	*cc2 = TYPEC_CC_OPEN;
 
@@ -452,8 +471,8 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 static void qcom_pmic_set_cc_debounce(struct pmic_typec_port *pmic_typec_port)
 {
 	pmic_typec_port->debouncing_cc = true;
-	schedule_delayed_work(&pmic_typec_port->cc_debounce_dwork,
-			      msecs_to_jiffies(2));
+	mod_delayed_work(system_percpu_wq, &pmic_typec_port->cc_debounce_dwork,
+			 msecs_to_jiffies(2));
 }
 
 static int qcom_pmic_typec_port_set_cc(struct tcpc_dev *tcpc,
@@ -684,7 +703,14 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 	if (ret)
 		goto done;
 
-	pmic_typec_port->tcpm_port = tcpm_port;
+	/* TCPM can already have sampled CC during registration. */
+	scoped_guard(spinlock_irqsave, &pmic_typec_port->lock) {
+		pmic_typec_port->tcpm_port = tcpm_port;
+		if (pmic_typec_port->cc_pending && !pmic_typec_port->debouncing_cc) {
+			pmic_typec_port->cc_pending = false;
+			tcpm_cc_change(tcpm_port);
+		}
+	}
 
 	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
 		enable_irq(pmic_typec_port->irq_data[i].irq);
@@ -707,6 +733,58 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
 	disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
 }
 
+static void qcom_pmic_typec_port_set_wake(struct pmic_typec_port *pmic_typec_port, bool on)
+{
+	struct pmic_typec_port_irq_data *irq_data;
+	int i;
+
+	for (i = 0; i < pmic_typec_port->nr_irqs; i++) {
+		irq_data = &pmic_typec_port->irq_data[i];
+
+		if (irq_data->virq != PMIC_TYPEC_ATTACH_DETACH_IRQ &&
+		    irq_data->virq != PMIC_TYPEC_CC_STATE_IRQ)
+			continue;
+
+		if (on) {
+			if (!enable_irq_wake(irq_data->irq))
+				irq_data->wake_armed = true;
+			else
+				dev_warn(pmic_typec_port->dev, "Cannot arm IRQ %d\n",
+					 irq_data->irq);
+		} else if (irq_data->wake_armed) {
+			disable_irq_wake(irq_data->irq);
+			irq_data->wake_armed = false;
+		}
+	}
+}
+
+static void qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+
+	scoped_guard(spinlock_irqsave, &pmic_typec_port->lock)
+		pmic_typec_port->suspended = true;
+
+	if (device_may_wakeup(pmic_typec_port->dev))
+		qcom_pmic_typec_port_set_wake(pmic_typec_port, true);
+}
+
+static void qcom_pmic_typec_port_resume(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+
+	qcom_pmic_typec_port_set_wake(pmic_typec_port, false);
+
+	/* Non-wakeup IRQs may have been lost. Always sample both signals. */
+	guard(spinlock_irqsave)(&pmic_typec_port->lock);
+	pmic_typec_port->suspended = false;
+	if (pmic_typec_port->debouncing_cc)
+		pmic_typec_port->cc_pending = true;
+	else
+		tcpm_cc_change(pmic_typec_port->tcpm_port);
+	tcpm_vbus_change(pmic_typec_port->tcpm_port);
+}
+
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct pmic_typec *tcpm,
 			       const struct pmic_typec_port_resources *res,
@@ -787,6 +865,8 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 
 	tcpm->port_start = qcom_pmic_typec_port_start;
 	tcpm->port_stop = qcom_pmic_typec_port_stop;
+	tcpm->port_suspend = qcom_pmic_typec_port_suspend;
+	tcpm->port_resume = qcom_pmic_typec_port_resume;
 
 	return 0;
 }
-- 
2.56.1
