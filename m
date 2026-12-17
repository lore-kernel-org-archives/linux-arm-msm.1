Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489916;
	b=xrwQyOVuFfDjd+2CkEWDOulDGh86c/0LbfxzGNIvomAktcChOdpsndqQxDTjQmsQrjBP
	 pvqxdADfQ7n5fNamEUTGc4yQ58UY11sxoMLEc/10SW9meSPXDOoE0++0WNOLa0zWCSns+
	 l0McDeifZrlANQ3Yusszd5K3Wpcoa8E+qhDRQM03FHVHMcueMHcyZtHJDrLgUcjV+8Pr5
	 th+PrifhLzqmQbiTdbaNPZdeCwEKPE1/r3Y4QervlMPbSaGJm0o5y1mr8Bsplr/et+ZA9
	 RC7GzgJmcq/ep05fMmU7rAQ2y0611kQijqzALhtb2ObhkldBIX5Hxgjs7GOK/a5L2KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VqainpyotVLkfre7ZpItBjM2TcY3b008hTbo1X8imnE=;
	b=ero13FMlRQNMPJi4bsaZyJcD0al0UHt7xuZFp5wcRYK008JvqblFCAeNA3O1NB0Xc0hJ
	 TQ+7kklXRj1OocwT4LCTgX+Nw0uI1Noat9Pf966GuF4U+gFjl4uMjXGuz9bmY6kw08/iU
	 hTOJoM1LFOX3V+Yp50VETRj+NYCwBFPCJTOJkzoWdKBMIkZcFPlKWAW4bFhzCCNc/xZv7
	 LzZHD79BO0hiBHjo+AcscwJgqpPMa/swaw8VVjT1AP8bK+x55UBvFLOQz64rL9VtdI5v/
	 vSi9Wouhu/isBiy5zo2u/gtMKnLql73HsAxZtUUkWk8tvoeAL9rntM6E3LtsRTO3nrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIZMLXQY;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22910606A322
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22910606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIZMLXQY
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5604006459aso3747081cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489914; x=1798094714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VqainpyotVLkfre7ZpItBjM2TcY3b008hTbo1X8imnE=;
        b=kIZMLXQYGCpJHhUSwoNY+W3JHUheQCL+0NTR63wMRt5NUNybX/OFvhPGh2Yv1ehwc8
         kBj7prAEnLmP9co0ZNiGlqv00l5hmw7n01Sn5MTeq8GP+ZCjLaMC18i1zXZ5m4QDvtep
         s0gtmy5MEAsCbhIwLWWlzT7iDNhPirhURBl8izw9MYSFzKlWGdRHct5X3BDKdQOI+5Rw
         hGi5N4hpBxo5dc5Bubbutq9/G6UuEwrpz6VuP+me0JllsUr4rn3GBgAW/sP1+gkT6DQ4
         dptBJeWTKO5O4633aGeirQYTOAo/dKStiSKLv7+X2KDr1HQQdgx89UtoweNvEuVexObd
         x8vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489914; x=1798094714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VqainpyotVLkfre7ZpItBjM2TcY3b008hTbo1X8imnE=;
        b=mouE1j7I3WAa5P+jUBLPCKWfDmas64oEfu4DDa9jTL4+dbjOdrX+xng/+aWJpbhlgv
         /L61x3eQA9gX49iQffVriI+JVbqX6U6Mx06OJdxaF4dwTsfwYrKCLT1yUYn0IQBD3+KH
         VANn2PBPK7pMEHa043dxPRKl4IOO3+TmqeBzujrW7w247Uh27VFf2q16clhEiPXGXVZP
         z39SFBItQlSNDVa4r5QUp+UnaHhyxPPQ23iRJKTIPn/6mDvkKJDF414RHyU7byvF8tZP
         SDLzzi9jhm95iLeZHlDovzR+83uWqYLOty3JQK9aFqd23b5RxAzQECed9SLquNLXgCqu
         uHvQ==
X-Forwarded-Encrypted: i=1; AL+hErFGowmWBpgbjyAnBh7V1x62kb+AUOhwaVkXViI+c+7oKRJdam1sRmGHUn0GY4b4/QX0E9NkbaBNmMqKM8PO@vger.kernel.org
X-Gm-Message-State: AB4q+uHRVa4oIGcYlrapLgovmzCqnUA+UG6yXGMFo7qozy7YkPXI7+ht
	C1SszQ5R8+zwrR6JMV8h+jEyJ//mcVkWoN+6mU0/QlJBBMTfdnnbn5Th
X-Gm-Gg: AZFdTZfjJj4LkK14HeLybDSJ83yF3EUFbShMB8TEeFt61WIaB1FpO6xtqQoDiSMV5er
	SNEwbU2GYSYwsG5sckuRZtav7tWeOj68LQVyk8CF7TcdnU1FLmfVUoQDqOQkETuDfaEhsSjmeJr
	fuwDoD3CitfTtPelNmyTvrUU6bJaQFGO8mk/eLsPF34tniq8VpT7nJMxUSSUeVO5A2oDpan9B61
	FuWGrEA4zwEI9+jAj6emgruSGkg8UJHSUNdYKVRlJvJLjfTmBTQFY5BacbhfG3ja6jKh3AnzVO1
	OI2Cf5sVYWbYie8XuShaqkhUtPreLBV86stoKJIKPjWcsOFV8skwPGJUvOvybUKFXk55JQHRF/Q
	UuMy1yLvNlcoPmmgzzHw3iCYVoOeUgcsyMRDG/tkGAb6wA41pOuJbE4BYgjB8UgFRD/Bb5Bjsa7
	neswog7xrTDOzSyRyxRKXsjjtvzwBObmtzjYKAbxrG8fThds8RJzRO59V0Ldz1otupsMmUGSz7e
	GtxsFOcq/2RVjymvSDk7KAD3eUiyrtG5xUbOYeRh/d0L73O7qj4ICGDnkv+2StArO69POGxXDBt
	TuedtT/jmlNM9opRToFgANPif/cMWfgDflBKUpDNX3p11p7wReGaH65weNtB3R6ESzrTrWUoESn
	JDKXJgIhf
X-Received: by 2002:ac8:5985:0:b0:533:438a:2aa9 with SMTP id d75a77b69052e-56050b0bfdcmr11092001cf.61.1797489913920;
        Wed, 16 Dec 2026 22:45:13 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086eefsm38442381cf.9.2026.12.16.22.45.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:13 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v4 4/4] usb: typec: qcom-pmic-typec: support wakeup on attach and detach
Date: Thu, 17 Dec 2026 11:44:41 +0500
Message-ID: <20261217064441.54496-5-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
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

Plugging a charger into a suspended Xiaomi Pad 6 can leave the port at
5 V after resume. TCPM can miss the cable change while the port
interrupts are masked.

Defer port notifications until resume so TCPM can safely access the
mux. Sample CC and VBUS again on resume, waiting for CC debounce if
needed.

Let userspace enable wakeup on cable changes through power/wakeup.

Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c |  26 ++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |   2 +
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 125 +++++++++++++++---
 3 files changed, 133 insertions(+), 20 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6a..1f12679 100644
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
@@ -130,10 +133,32 @@ static void qcom_pmic_typec_remove(struct platform_device *pdev)
 
 	tcpm->pdphy_stop(tcpm);
 	tcpm->port_stop(tcpm);
+	device_init_wakeup(&pdev->dev, false);
 	tcpm_unregister_port(tcpm->tcpm_port);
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
@@ -155,6 +180,7 @@ static struct platform_driver qcom_pmic_typec_driver = {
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
index b6c3471..955e82a 100644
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
 
@@ -220,6 +223,14 @@ static const char *rp_sel_to_name(int rp_sel)
 #define misc_to_cc(msic) !!(misc & CC_ORIENTATION) ? "cc1" : "cc2"
 #define misc_to_vconn(msic) !!(misc & CC_ORIENTATION) ? "cc2" : "cc1"
 
+/* Called with the port lock held. Coalesce CC changes until we can sample CC. */
+static void qcom_pmic_typec_port_cc_change(struct pmic_typec_port *port)
+{
+	port->cc_pending = port->debouncing_cc || port->suspended || !port->tcpm_port;
+	if (!port->cc_pending)
+		tcpm_cc_change(port->tcpm_port);
+}
+
 static void qcom_pmic_typec_port_cc_debounce(struct work_struct *work)
 {
 	struct pmic_typec_port *pmic_typec_port =
@@ -227,24 +238,38 @@ static void qcom_pmic_typec_port_cc_debounce(struct work_struct *work)
 	unsigned long flags;
 
 	spin_lock_irqsave(&pmic_typec_port->lock, flags);
+	/* A new CC setting may have rearmed the timer while we waited. */
+	if (delayed_work_pending(&pmic_typec_port->cc_debounce_dwork))
+		goto out;
+
 	pmic_typec_port->debouncing_cc = false;
+	if (pmic_typec_port->cc_pending)
+		qcom_pmic_typec_port_cc_change(pmic_typec_port);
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
@@ -253,24 +278,17 @@ static irqreturn_t pmic_typec_port_isr(int irq, void *dev_id)
 
 	switch (irq_data->virq) {
 	case PMIC_TYPEC_VBUS_IRQ:
-		vbus_change = true;
+		tcpm_vbus_change(pmic_typec_port->tcpm_port);
 		break;
 	case PMIC_TYPEC_CC_STATE_IRQ:
 	case PMIC_TYPEC_ATTACH_DETACH_IRQ:
-		if (!pmic_typec_port->debouncing_cc)
-			cc_change = true;
+		qcom_pmic_typec_port_cc_change(pmic_typec_port);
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
 
@@ -367,9 +385,20 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
 	struct device *dev = pmic_typec_port->dev;
 	unsigned int misc, val;
+	unsigned long flags;
 	bool attached;
 	int ret = 0;
 
+	/* Debounce may have restarted since the notification. */
+	spin_lock_irqsave(&pmic_typec_port->lock, flags);
+	if (pmic_typec_port->debouncing_cc) {
+		pmic_typec_port->cc_pending = true;
+		ret = -EBUSY;
+	}
+	spin_unlock_irqrestore(&pmic_typec_port->lock, flags);
+	if (ret)
+		return ret;
+
 	ret = regmap_read(pmic_typec_port->regmap,
 			  pmic_typec_port->base + TYPEC_MISC_STATUS_REG, &misc);
 	if (ret)
@@ -377,11 +406,6 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 
 	attached = !!(misc & CC_ATTACHED);
 
-	if (pmic_typec_port->debouncing_cc) {
-		ret = -EBUSY;
-		goto done;
-	}
-
 	*cc1 = TYPEC_CC_OPEN;
 	*cc2 = TYPEC_CC_OPEN;
 
@@ -452,8 +476,8 @@ done:
 static void qcom_pmic_set_cc_debounce(struct pmic_typec_port *pmic_typec_port)
 {
 	pmic_typec_port->debouncing_cc = true;
-	schedule_delayed_work(&pmic_typec_port->cc_debounce_dwork,
-			      msecs_to_jiffies(2));
+	mod_delayed_work(system_percpu_wq, &pmic_typec_port->cc_debounce_dwork,
+			 msecs_to_jiffies(2));
 }
 
 static int qcom_pmic_typec_port_set_cc(struct tcpc_dev *tcpc,
@@ -640,6 +664,7 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 				      struct tcpm_port *tcpm_port)
 {
 	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
+	unsigned long flags;
 	int i;
 	int mask;
 	int ret;
@@ -680,7 +705,12 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 	if (ret)
 		goto done;
 
+	/* TCPM can already have sampled CC during registration. */
+	spin_lock_irqsave(&pmic_typec_port->lock, flags);
 	pmic_typec_port->tcpm_port = tcpm_port;
+	if (pmic_typec_port->cc_pending)
+		qcom_pmic_typec_port_cc_change(pmic_typec_port);
+	spin_unlock_irqrestore(&pmic_typec_port->lock, flags);
 
 	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
 		enable_irq(pmic_typec_port->irq_data[i].irq);
@@ -703,6 +733,59 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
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
+	struct pmic_typec_port *port = tcpm->pmic_typec_port;
+	unsigned long flags;
+
+	spin_lock_irqsave(&port->lock, flags);
+	port->suspended = true;
+	spin_unlock_irqrestore(&port->lock, flags);
+
+	if (device_may_wakeup(port->dev))
+		qcom_pmic_typec_port_set_wake(port, true);
+}
+
+static void qcom_pmic_typec_port_resume(struct pmic_typec *tcpm)
+{
+	struct pmic_typec_port *port = tcpm->pmic_typec_port;
+	unsigned long flags;
+
+	qcom_pmic_typec_port_set_wake(port, false);
+
+	/* Non-wakeup IRQs may have been lost. Sample both signals. */
+	spin_lock_irqsave(&port->lock, flags);
+	port->suspended = false;
+	qcom_pmic_typec_port_cc_change(port);
+	tcpm_vbus_change(port->tcpm_port);
+	spin_unlock_irqrestore(&port->lock, flags);
+}
+
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct pmic_typec *tcpm,
 			       const struct pmic_typec_port_resources *res,
@@ -783,6 +866,8 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 
 	tcpm->port_start = qcom_pmic_typec_port_start;
 	tcpm->port_stop = qcom_pmic_typec_port_stop;
+	tcpm->port_suspend = qcom_pmic_typec_port_suspend;
+	tcpm->port_resume = qcom_pmic_typec_port_resume;
 
 	return 0;
 }
