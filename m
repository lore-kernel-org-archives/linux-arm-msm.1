Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980056;
	b=XW66rz6B15qhygHie6mdQkuIZ3w1cMWgz8Th23W6rHn9pIMrXpy7Xe/x2FzmlLDAJbuK
	 uaTNm8FagKgQeKs9wPYfUDh6w1efQG4uD/unAMgw54K6qCjspJZ+fC+AfzGc7ymbS2r4F
	 9FmPLkI6oEB+HwtN3TvsNataJg1tbno9rbd20MKLeslHM4nCrOvAeLP/rbUsz6lLG7zAu
	 pgAsCpd+Tz0SP3/apbzI8FdccBiVeseGr/LsphA1sgWsk3WrAj/2/UzsqlOtM4Se92SOQ
	 cfZfiv2pjQGV68zmE7bfqc7uxRJDlSIE93sgoavsAAcrhmiEJ9sbbKwdXv//STk8ypQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=DnMVYkdITHpcn+QQY63B21PUA3ge3u0c70vaxg5UXpo=;
	b=3sIk009QLcwi55ClHEwA6My6/BDktl98XsKt+h5ivVPOHHJaer5AiJty6+IdH6eIORTl
	 TMg3SFfZ/eQSb79QMrDF8IKBL5WlJEI2NAPli8p6dgyoNrSYg13oNey/+9uqUOednLSnA
	 VMMSEjFoXn6W+fFvt+ipoOTs+PHUwMNI7CQbGfpKurJyIXimjYGqLcjVucp+pBZZtZygo
	 KgQj1wgM6TViasu8Q4oaPtc3WIYR2U9ADvSJiHqFe1Ycl64Epm2pzsj3zQVonFt0xOueY
	 yyqrqnZnpiWsPAttjd8Frn03xMocxm2rQU+pj1p74LuXq+p8WF3KUJczrq2IMqIVzbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POm1ph7x;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE2E606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POm1ph7x
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55410acdb0so108332866b.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980054; x=1797584854; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DnMVYkdITHpcn+QQY63B21PUA3ge3u0c70vaxg5UXpo=;
        b=POm1ph7xo2NDbV3TPdJlHulC1oDx9jlLh26xVs8wGmJod1bKdmmWMv0xPBEyBzzpXW
         JXa8MAsf0d0cyAhfxXdKgHoDq2qGix+HopTzRu2PuzQRqYb65v7a6KSk0msrSVsN87Nj
         O6V345i0bTLHhuDTmKj0mKUVpwvx1aZjn1FaEHP1GBjPnZuWn2PNKKjVu0XQLhozvmbP
         Y2OZRaZpLakcq5eUhcb8S2Xzsc+1Z6KHvRXqgummDEskuWYEIAyZ29yLE+zF3vwkxMzb
         ZnygcKgK+HmX1F2dfRhBHlmSExo8f3RydxPKabdtlPrR5AYm4HkDo5AScfYYCbNqsbUj
         +K0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980054; x=1797584854;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DnMVYkdITHpcn+QQY63B21PUA3ge3u0c70vaxg5UXpo=;
        b=Ltm1sjW4RWnzsNdIZaH1N8wS4knglLVGCPBih0E7phMmS7e4Hr/DyUcoTUTPr1k/PE
         3aj0v+egbJ9tzykGjJ9eDBdABot3q0NW34qNrkIuSVbqiXeU91oE9pBOUtBbkyrJ2IDX
         ACgPFA5ZbtO57R4WxHJFI55U6wzyuHbAko8WLyOkQzQ6G2RjdLnThkbIXaMsJG4xYABq
         suCoefGCCHSfTNA2XNIuWgF5bg8JkJopUOtRz8DTGQAJB+/i3BgLGQXv8mdh6VZRldUn
         JPdyTJf5maIfn13x/hq4R9AmyNQu3nrZtR0LmRhyyJcsR9uBPGyjm7dlV//ryJSFhuvs
         azSw==
X-Forwarded-Encrypted: i=1; AL+hErF7NtMDR2z3XyO6H23J4mwWD8i3aE05fScL8KEhCTb6326NR9pGkuHrbLyPxG9weuWnYoJrwueVvB92W03G@vger.kernel.org
X-Gm-Message-State: APuU4Z+Nzx73CDHzv7rnRYP6xhuxJf7GFBi0hVepa2VxQIVu2lcerHGY
	ySdW2HmMK5bT75XJ6T9DdGbM+pRBEYc14Uk1Xd7tcQuLsV4YiWesp8ir1/Ap8LE9
X-Gm-Gg: AZFdTZdeRqiXav+OUmxrtyIEYxROfoGr2gaf//hwC9BLRvtlvKCpA9L1snUQJ3VrHoV
	j9Sw3GOlgbcu9i7U4HJOZrZ+Nh1xrvTGlPj+essVwD4nv9tyKMatOUmM3rrUJMUo/naHA6II+JX
	V0lHg2zcVa3HYjQkU3U1ys6Mo+skStNmBq2eAc9EyP1BDRFFp3QgQZjZwjBRYZQVoABjWa+I65a
	gjFFgZPr440kFIwTNb65IvRAw/yS0taoZLeCgayhn+r9Qo9H06b0QW1SqXbtnqxp22LSp9+uTp8
	pQqRQ3uvlb51an/ec3oMQF8dBeVYTXc2OUquP6ABWUxwTW+RF2mGv+5UbYzaTJhZhC/5S4JCLaB
	40ELcw859iT892WHE8VB7bt3p6dGBkTJyq+dJy0IJldm/2/c7pYRUJcjEUQGButSKIaArEz9iMU
	gwrNEmjTq1H9m4tR/VQLLchXStGMCX9+iEWZCy2cHcl21WIARuROpbMtWhbiDEcLletnVYNfEZC
	FIteWHl2o67YmieAnPsHxq1Cv2vU6brZEONslYPmJbRAh6MvFRRYB6VQOw8dYzvcJcZYJjsnUA1
	6MphB+jBW700oG/hVomomUj3meEiJ+/xN5KEXSbz88vkkF5DP67krp+dfIu3Uy+NjSfFIwnNx3+
	9Rk6Bzg==
X-Received: by 2002:a17:907:3e1b:b0:c55:9f2c:c351 with SMTP id a640c23a62f3a-c55d1198501mr147052266b.34.1796980053990;
        Fri, 11 Dec 2026 01:07:33 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bf14b3sm58257266b.86.2026.12.11.01.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:07:33 -0800 (PST)
Message-ID: <b8939799776df266f96c0efc8b7b5f412365e124.1796979655.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Fri, 11 Dec 2026 09:00:45 +0000
Subject: [PATCH 4/4] usb: typec: qcom-pmic-typec: support wakeup on attach and
 detach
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
is noticed as well. Report attach and detach as wakeup events, which
also aborts a suspend that races with them.

Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 34 +++++++++++++++++++
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h |  1 +
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 26 +++++++++++++-
 3 files changed, 60 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6a..e024f94 100644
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
@@ -134,6 +137,36 @@ static void qcom_pmic_typec_remove(struct platform_device *pdev)
 	fwnode_handle_put(tcpm->tcpc.fwnode);
 }
 
+static int qcom_pmic_typec_suspend(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	if (device_may_wakeup(dev))
+		tcpm->port_set_wake(tcpm, true);
+
+	return 0;
+}
+
+static int qcom_pmic_typec_resume(struct device *dev)
+{
+	struct pmic_typec *tcpm = dev_get_drvdata(dev);
+
+	if (device_may_wakeup(dev))
+		tcpm->port_set_wake(tcpm, false);
+
+	/*
+	 * The PMIC interrupt controller masks non-wakeup interrupts across
+	 * suspend and drops what latched meanwhile: re-read CC and VBUS.
+	 */
+	tcpm_cc_change(tcpm->tcpm_port);
+	tcpm_vbus_change(tcpm->tcpm_port);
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
@@ -155,6 +188,7 @@ static struct platform_driver qcom_pmic_typec_driver = {
 	.driver = {
 		.name = "qcom,pmic-typec",
 		.of_match_table = qcom_pmic_typec_table,
+		.pm = pm_sleep_ptr(&qcom_pmic_typec_pm_ops),
 	},
 	.probe = qcom_pmic_typec_probe,
 	.remove = qcom_pmic_typec_remove,
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
index 3c75820..2ac8f90 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.h
@@ -20,6 +20,7 @@ struct pmic_typec {
 	int (*port_start)(struct pmic_typec *tcpm,
 			  struct tcpm_port *tcpm_port);
 	void (*port_stop)(struct pmic_typec *tcpm);
+	void (*port_set_wake)(struct pmic_typec *tcpm, bool on);
 };
 
 #define tcpc_to_tcpm(_tcpc_) container_of(_tcpc_, struct pmic_typec, tcpc)
diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index 97eb452..849681c 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -268,8 +268,11 @@ done:
 	if (vbus_change)
 		tcpm_vbus_change(pmic_typec_port->tcpm_port);
 
-	if (cc_change)
+	if (cc_change) {
+		/* Report it, so an attach while suspending aborts the suspend */
+		pm_wakeup_event(pmic_typec_port->dev, 0);
 		tcpm_cc_change(pmic_typec_port->tcpm_port);
+	}
 
 	return IRQ_HANDLED;
 }
@@ -707,6 +710,26 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
 	disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
 }
 
+static void qcom_pmic_typec_port_set_wake(struct pmic_typec *tcpm, bool on)
+{
+	struct pmic_typec_port *pmic_typec_port = tcpm->pmic_typec_port;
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
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 			       struct pmic_typec *tcpm,
 			       const struct pmic_typec_port_resources *res,
@@ -787,6 +810,7 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 
 	tcpm->port_start = qcom_pmic_typec_port_start;
 	tcpm->port_stop = qcom_pmic_typec_port_stop;
+	tcpm->port_set_wake = qcom_pmic_typec_port_set_wake;
 
 	return 0;
 }
-- 
2.56.1
