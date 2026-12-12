Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074461;
	b=J0ObwHkZYsrxENoOlEHC8Q9amT+YFBgnlkDPodkSFNNKF6Y0mmfgI4w5o2YSb7pKrwd9
	 z2JDqnqMi5JDkrN2mglygCKKYzsYvzPF03ncY1LsBM87+e0Nx5AoBux0ZbdKtxTjGDY/B
	 BPtuMXCYBWza+hGeHP9yRNlZ+3qK4Iam9eDFUYeDeBjXTdp/G3ec7Av0D5NfSFndmvCKw
	 SFS6ikAFqZhxpaRZMBYFc7AyowsNh55/BH5RKzUm8FM5olk6b0O6Ph0ZVgTMP+7rygoNB
	 GYt3pF4nAnbxHpqZVaxaaWsWqvjBcRajh84JkFdx0Q7BNPvif+/uPm7LY4qq47GyipQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=aeNgM5juMX65dyQhtV/lTTbE2pIt/iyv8jW9QtJ5lGI=;
	b=c7BLWui+D60EwkUMb4r9LEqanyK6fqUXWkRM95Or9+Nv8AQZfznZOtgNhOpckKPgY9y0
	 vVIJXk7diBODVeBnF7baUO19ZvqpfExBTeKg0I2WvhKAxKDKVNkKHYkXq9FMwORTqB5NX
	 ia0n16HZjIt/Xnm/hi2cZ1Nao3C1VZ3oKpCbIz8kxwuLWDob9IHkt7WpsOERc/pJE2y6L
	 bgraNKlnu2ioxDqkfB53HlrYpH6jjnRZJuMV0lpMnD7M71jpvoXC0rwtZnXpowYqTR30F
	 nKnwyftMG8AF0rLEIWYXVuGZ5rJcjhFN1Sgwj6hhrvWKP4IYiLiNlREVwzSFDM+BRgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpP1nzOf;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 235E4606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 11:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 235E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WpP1nzOf
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so867770a91.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 03:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074460; x=1797679260; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aeNgM5juMX65dyQhtV/lTTbE2pIt/iyv8jW9QtJ5lGI=;
        b=WpP1nzOfpq/+uaLt6TXldfOXpSDacATi+JNaVD55Khlec8QS7IMe8Q145ov2LbUPTW
         hpbdr27G358Z4plKlQHzJcCUgW80gEfMhzjDyGmUYugbr5daUh8WI/GThqAVbZUirj5T
         KuU2NleW18VDkGvN3BPvfQUaViUiDyYH/UL0Mx6o4zZLSUrp6OVUsz47gpc9UpLbu1mp
         Qctc66WwT1ez7oco0sa4p3LlQ8Z1JeXUf0WuRDozoUDfAM5T5DCkGyJbyF57h0BNl+7L
         zyRywkrHxxENSRIy4wDg0WDsOAvrXc1Lo3WkrfZONzEzzwEEVOMVTV4rmZrSDFDZ7i45
         NQHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074460; x=1797679260;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeNgM5juMX65dyQhtV/lTTbE2pIt/iyv8jW9QtJ5lGI=;
        b=Ls9zhgy/8aLGs9HcgZmEfL39glv5dLOCLxYr3oplCpqA8q4Phia3qe9Ijf3W5QYxaV
         PmR6mhVmtOXEUM66jM/zGSeVlOMo1WQap7BvlLggmIQUUKBRy1Xm/vB5ixTeo5+gvm8M
         609EYAygFvRfWDHtTigKy9vI1BruljhQRWqMrP2zhKNFue5Tsgq1EVCw3nOFyMcHdMqy
         /sSfP5DqzF8sx8h9MEAwDhC2puufXdyoB2ktfg9WgXzDSY62albe7cwHvifD3eGT/3YN
         Kg2OebfNJ0LhqLtpC1ZcmHqqCz729lk3IUm1GUaFAfyWavbx37T1c7RCzD0jOV8Lihpz
         n0VQ==
X-Forwarded-Encrypted: i=1; AL+hErEhmijFs7IM3ehDBTcftPPGDY7VzZP+MgY6b17iyNtM9qZeKi8CW4StuZr8Hexc78genTSc5YtYx4FdClmw@vger.kernel.org
X-Gm-Message-State: AB4q+uFxozTrER7Z4dyWEDAoM95hbRgsKCG6ZCtBX5euzbIn3ZfXuEeM
	TSnzdOwDEYU1Uc6wLrmmwxKIq6l0d87rPcZS9MwwgrdCOX7u/u0YwVP86YcxDt3k
X-Gm-Gg: AZFdTZf+cIO2zI1WiuBihTB2324skWPS1IGekXBuiK0b4oKLeFke+SEWrzlCTbiR9q6
	bckxHTcAqE9dYNWkAuU77rjmrc6TayeeYsQVARmf0M4FnjkFQ2HyTXrRlIR+rXmu2tBii3hqjQt
	Ek6uTuKj+8oSOQyb2EHZO7dlRe+GVwL2NyeKn7W9tAKI30mh/b9KgMCQZ51MflovPY2lhYm9hG9
	gxlZmW9Dxnq9ZTPOLm9Y8errox+5RHJ5wMU2zy+n6ZCDvriZIMO4WgmK0fd97NogMsyM1ePB3fz
	pw4bdWaYJizaG1pACO8RlNCoVgSxTrm8FuJSjYhxelwwkJ3c88u1x9LCU4zaFCwZ/vj1ipoyMwN
	ADYi3OP/O65Ryg5Siv9X1ykxlsS93CRNPicFbGBain1XPoMl6/1sbhkoSRb8cDTyEaC0YOBQyzL
	i08EGaF2BqXygIBk5vnqTEwMLWNMahoSBCf1WgyADHli7wriIdpz6u0t22bo9iFOx3McYyxMiGd
	aPsYOumNIorsTpIxtUPJi8hrrvJLcYgOV1FpCAr/q43/2mqYP7JWdrbcA0Y+t/goAYmGXDkz6lg
	dC4Pfpmn0KC98Mjq+5C1vij1VRGJjLcOizEgD6RI0E7MG8x11QX+R3cGoHE=
X-Received: by 2002:a17:90b:5348:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b8e9fd50d2mr358907a91.31.1797074460309;
        Sat, 12 Dec 2026 03:21:00 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm5223733a91.1.2026.12.12.03.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:21:00 -0800 (PST)
Message-ID: <204cd803f0de99e423fd3932f4b2e655dd641b2e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Sat, 12 Dec 2026 16:19:32 +0500
Subject: [PATCH v2 4/4] usb: typec: qcom-pmic-typec: support wakeup on attach
 and detach
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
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
is noticed as well; flush the CC debounce first, as get_cc() fails while
it runs and TCPM drops the event. Report attach and detach as wakeup
events held for long enough to debounce CC and negotiate a contract,
which also aborts a suspend that races with them.

Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
v2: flush the CC debounce before resyncing TCPM on resume; hold the
    wakeup event 5 s; suspend/resume moved into the port backend.

 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 25 ++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |  2 +
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 59 ++++++++++++++++++-
 3 files changed, 85 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6a..aae8430 100644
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
index 3c75820..f39278b 100644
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
index 97eb452..2f065e4 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -233,6 +233,9 @@ static void qcom_pmic_typec_port_cc_debounce(struct work_struct *work)
 	dev_dbg(pmic_typec_port->dev, "Debounce cc complete\n");
 }
 
+/* CC debounce, Source_Capabilities wait and up to two Hard Resets */
+#define PMIC_TYPEC_WAKEUP_HOLD_MS	5000
+
 static irqreturn_t pmic_typec_port_isr(int irq, void *dev_id)
 {
 	struct pmic_typec_port_irq_data *irq_data = dev_id;
@@ -268,8 +271,15 @@ done:
 	if (vbus_change)
 		tcpm_vbus_change(pmic_typec_port->tcpm_port);
 
-	if (cc_change)
+	if (cc_change) {
+		/*
+		 * Report it, so an attach while suspending aborts the suspend,
+		 * and keep the system up while TCPM debounces CC and negotiates
+		 * a contract.
+		 */
+		pm_wakeup_event(pmic_typec_port->dev, PMIC_TYPEC_WAKEUP_HOLD_MS);
 		tcpm_cc_change(pmic_typec_port->tcpm_port);
+	}
 
 	return IRQ_HANDLED;
 }
@@ -707,6 +717,51 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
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
+		if (on)
+			enable_irq_wake(irq_data->irq);
+		else
+			disable_irq_wake(irq_data->irq);
+	}
+}
+
+static void qcom_pmic_typec_port_suspend(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+
+	if (device_may_wakeup(pmic_typec_port->dev))
+		qcom_pmic_typec_port_set_wake(pmic_typec_port, true);
+}
+
+static void qcom_pmic_typec_port_resume(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+
+	if (device_may_wakeup(pmic_typec_port->dev))
+		qcom_pmic_typec_port_set_wake(pmic_typec_port, false);
+
+	/*
+	 * The PMIC interrupt controller masks non-wakeup interrupts across
+	 * suspend and drops what latched meanwhile: let TCPM re-read CC and
+	 * VBUS. get_cc() fails while CC is debouncing and TCPM then drops
+	 * the event, so let the debounce finish first.
+	 */
+	flush_delayed_work(&pmic_typec_port->cc_debounce_dwork);
+	tcpm_cc_change(pmic_typec_port->tcpm_port);
+	tcpm_vbus_change(pmic_typec_port->tcpm_port);
+}
+
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct pmic_typec *tcpm,
 			       const struct pmic_typec_port_resources *res,
@@ -787,6 +842,8 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 
 	tcpm->port_start = qcom_pmic_typec_port_start;
 	tcpm->port_stop = qcom_pmic_typec_port_stop;
+	tcpm->port_suspend = qcom_pmic_typec_port_suspend;
+	tcpm->port_resume = qcom_pmic_typec_port_resume;
 
 	return 0;
 }
-- 
2.56.1
