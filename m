Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347411;
	b=qGaQW6zI+7/axx8zZzWIaWR2S+kuXoaW2RQozGZOnnmN+/8qSQjWvMWXJNc+gvB2Obk7
	 195aIODM+wla/SuqYnUjpGRtHZW4UxJ9NbZEaSj0y1ffXKK/vVKzIMq2Ow19c2iLpqQcE
	 SbKw3P4FJlw4MKbY5jHNKseXTPquWoB+TF3BOf4EyHL7g3PhGTZrzwOEV3Q8k5R7m5TF2
	 q+zo1h88F2Yxo1meSLW+MIV7Y4GHjctoBGpQLYJ5ZcVIKy9Qb7HeWTfAGnKe8WUGKgaJX
	 wNNNepQSSYfBrQP9vOM/UJCUcd1DAwBNhE4trhvPcUiN8dxXI4uSoWAX4Z3qWXNtcQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=8W/JEEHRtvmGAzSPs9SQYlpuMAXQflgDYhGZht0PR3Y=;
	b=ZaOmAwCyJ7VQZDCAmVDjupZjVLNRslct2772/SlZBqhc1fyAAJQCJzgbqhl2W3d6MjKx
	 VT0aaf8jzoYwnN0rxpEzZoZn5qB/dsUmVYZH53/ehSMiG5zrycTQ8o4WGsSGvA2T62+59
	 J/HnI/D0+F+j9ilvCDX8Nb736tYJ9WDWwu293ASFAGU1NnPyQIWDoqq2mZN1npz987CXN
	 EhI6N1ijcT+4tO/IUM9ncVsjfxyNwD4RRIWRJ0oBK5+4SU4hIr2P1dCMDV9RaRX7IEiZj
	 vxrMRPgpbF9fCUDpdcR1WCDjPxFte/KZh+k6yTkDvOWFCyv0O+G3gArPhYQAWoNUFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khH9rwEc;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9694D606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9694D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=khH9rwEc
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so1214475a12.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797347409; x=1797952209; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8W/JEEHRtvmGAzSPs9SQYlpuMAXQflgDYhGZht0PR3Y=;
        b=khH9rwEcsSMRDch0a//xw8/CvvcSunl/2/uz+tWjr/BFXhgPu5fKgZQAmwnnsbTE84
         B7UICACdVUijcJdXsPcrn5G1muR8w+dIrbUrkSN+51HXp86UknEHFvcFyNppHHmZBwCI
         GzU00Hd1hI9/XspvDj0IRpQxZ532B1L1Ivi4i2sBbZ03y58tL8PIXoC+Cay4oxhOU515
         9ceETZ0Yutqkd+CoMWSQDcYCm826dMp4B+nNpIH092ezBQTUBdgw5zUI7GCU1Mwu7u0e
         +2bzSrZVkmpiQzfLBSxzXGd0iLtELsz4a1uG/NDcdo3GRoVZAKVfNNQh1ZmYbNwxPV3S
         91cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347409; x=1797952209;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8W/JEEHRtvmGAzSPs9SQYlpuMAXQflgDYhGZht0PR3Y=;
        b=gKp7RHt5bux0kmawNf4GgdByZiyWb7I+cp2Lof4+5mkEZjcqKWo9An1t/54x6zneCG
         P5A1bUMby6jDFjQ0a+MTbdRljr9sMy11O99hWCJUSA3t/ess6j3JpavRgvuJspePaQz+
         PwG26kkOL3ejIJ0zE96YcbUHyc5LgWmvGIs/5pPavnYyoEQ6zcKgqOfoqKLqIZ3Caqqg
         N+jtDfby8oOWdf4WkDq0YnqqSseMIkW/xww1rSNo6G8YoqUFW/ZgzEnTl9Bu++9NZHyc
         qsnJ/umtcNOiAeBh6J3Bj7R1Wi26CRbM4sDUmqVTvEnqomwoUyU53ufpYQL2RObqFX14
         oDrw==
X-Forwarded-Encrypted: i=1; AL+hErE9th77e4TfUwzQMYqUvU8kRCipBftEi1WSCmX08FGt37/MBYOUZm4xhXFdsrZQ1IKjVQ0H+ISKGssV9PGe@vger.kernel.org
X-Gm-Message-State: AB4q+uEvl/OQl1ZSh9iYqV70rXQhNQoo8JnFCYfFl2cfI+hWTmRLTFuL
	+469Z9grPBPmSufGmlmSo/HAaIIYz4xptDa8Q/Dlk0glwpqOVAMb9w+e
X-Gm-Gg: AZFdTZeLLwJLId3m6Dw0rW6KSloQEJl4ZSMFfnp/Xvv8x0h+a+vLHAXGTZG+vyXfPG0
	+rp9ZZ2APrxGelKpOQ4Q7nLzTwDcxB/cwaRpcmRIEVTWSh2X/UsCyzxJzP1Q2bdDa1NemlPPlbf
	gzdCF0P4BXRz7BOm9X/JjABBHKshj7IzSmhgGCSyDiGG0U+BaVmOZd+vnkfPyV89J5ubW59Lft3
	9NSKbT1Y0gB7dSZ+5VDRSp8u0KTUGCOnD1+v/B8M16Uh+362UjIXSA9YSdOYBWnK60mhbsvDHwY
	8RnwXrtveYKOZz7JFJKJFjsW2dh4wyv9ByMamI+ghuM/GqKLR3M6wots3WtELKMV7T8LeJFzSj0
	hBt2VcHgg/1luZJoVsFysfVgOs2GFn4YnCsDTxp8SlzSD/i0Mn1qeyL0Qtf34DYeh7Z7nv4IRM/
	g8FLizzrmdk1G/oCBM4zqoPQkThNqZF2vNzCNXezwpf07Q0EE/JTQ6oFg/1T1H1jBdeguRYAi87
	2p9PVBhSwwHjfDnS9lfE8XdRAk4ps0qQnL3py3Z8p7Q3ou+B2LPg7N8TIdo1fg4QmJHnJ6/XtAh
	+IrGXFI4Bt+TB4VwlzxobEXmXbPy1qeVqFTd5oMVrhntpz5LJUlmUKl662tWlIXD6HoO
X-Received: by 2002:a17:906:c115:b0:c56:2fb7:7d50 with SMTP id a640c23a62f3a-c564b2f39f4mr193640466b.45.1797347408857;
        Tue, 15 Dec 2026 07:10:08 -0800 (PST)
Received: from [127.0.0.1] ([104.28.225.250])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578936acsm70883266b.62.2026.12.15.07.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:10:08 -0800 (PST)
Message-ID: <89ef9ac354a76e756273a14c5557a510ce8b0c8f.1797346316.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1797346316.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Tue, 15 Dec 2026 20:09:48 +0500
Subject: [PATCH v3 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY for
 each PD session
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

The PD PHY is enabled once, in qcom_pmic_typec_pdphy_start(), and is
never reset for a new PD session. After a Hard Reset that follows an
unanswered Soft_Reset, the PHY on PM8150B receives nothing: no msg-rx and
no msg-rx-discarded interrupt while the source re-sends
Source_Capabilities, so the next Hard Reset fails as well and the port
stays at 5V.

The downstream driver re-initialises the PHY at every attach
(pd_phy_open() from usbpd_startup_common()). Do the same when TCPM turns
RX on after it was off, which it does at attach and after a Hard Reset.
TCPM also re-enables RX within a live session, for instance after
accepting a Soft_Reset; track the RX state, so that does not reset the
PHY. Keep the PHY interrupts disabled and the Hard Reset work flushed
across the reset. Return the RX buffer before enabling the frame filter.

TCPM is registered before the PHY starts and unregistered after it
stops. Serialize RX changes with both transitions. Cache early requests
and apply them at startup without touching an unpowered PHY.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 85 +++++++++++++++++--
 1 file changed, 76 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 07eedf280..f7c7952eb 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -7,6 +7,7 @@
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
@@ -101,6 +102,9 @@ struct pmic_typec_pdphy {
 	struct work_struct		receive_work;
 	struct regulator		*vdd_pdphy;
 	spinlock_t			lock;		/* Register atomicity */
+	struct mutex			rx_lock;	/* Serialize RX with start and stop */
+	bool				started;
+	bool				rx_on;
 };
 
 static void qcom_pmic_typec_pdphy_reset_on(struct pmic_typec_pdphy *pmic_typec_pdphy)
@@ -124,7 +128,7 @@ static void qcom_pmic_typec_pdphy_reset_on(struct pmic_typec_pdphy *pmic_typec_p
 	dev_err(dev, "pd_reset_on error\n");
 }
 
-static void qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_pdphy)
+static int qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_pdphy)
 {
 	struct device *dev = pmic_typec_pdphy->dev;
 	int ret;
@@ -134,6 +138,8 @@ static void qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_
 			   FRAME_FILTER_EN_SOP | FRAME_FILTER_EN_HARD_RESET);
 	if (ret)
 		dev_err(dev, "pd_reset_off error\n");
+
+	return ret;
 }
 
 static void qcom_pmic_typec_pdphy_sig_reset_work(struct work_struct *work)
@@ -404,10 +410,11 @@ static irqreturn_t qcom_pmic_typec_pdphy_isr(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
-static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
+static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy, bool rx);
+
+static int qcom_pmic_typec_pdphy_write_rx_ack(struct pmic_typec_pdphy *pmic_typec_pdphy,
+					      bool on)
 {
-	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
-	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
 	unsigned long flags;
 	int ret;
 
@@ -418,6 +425,55 @@ static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
 
 	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);
 
+	return ret;
+}
+
+/*
+ * Start a PD session from a freshly reset PHY, as the downstream driver does
+ * on every attach (pd_phy_open()): after a Hard Reset the PHY may otherwise
+ * receive nothing at all. Keep its interrupts and the Hard Reset work out of
+ * the way meanwhile, and hand the RX buffer to the PHY before they are back.
+ */
+static int qcom_pmic_typec_pdphy_restart(struct pmic_typec_pdphy *pmic_typec_pdphy)
+{
+	int i, ret;
+
+	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
+		disable_irq(pmic_typec_pdphy->irq_data[i].irq);
+
+	flush_work(&pmic_typec_pdphy->reset_work);
+
+	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy, true);
+
+	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
+		enable_irq(pmic_typec_pdphy->irq_data[i].irq);
+
+	return ret;
+}
+
+static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
+{
+	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
+	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
+	int ret;
+
+	guard(mutex)(&pmic_typec_pdphy->rx_lock);
+
+	/* TCPM can request RX before start or after stop. */
+	if (!pmic_typec_pdphy->started) {
+		pmic_typec_pdphy->rx_on = on;
+		return 0;
+	}
+
+	/* TCPM also enables RX within a session, e.g. after a Soft_Reset */
+	if (on && !pmic_typec_pdphy->rx_on)
+		ret = qcom_pmic_typec_pdphy_restart(pmic_typec_pdphy);
+	else
+		ret = qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, on);
+
+	if (!ret)
+		pmic_typec_pdphy->rx_on = on;
+
 	dev_dbg(pmic_typec_pdphy->dev, "set_pd_rx: %s\n", str_on_off(on));
 
 	return ret;
@@ -450,7 +506,7 @@ static int qcom_pmic_typec_pdphy_set_roles(struct tcpc_dev *tcpc, bool attached,
 	return ret;
 }
 
-static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdphy)
+static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdphy, bool rx)
 {
 	struct device *dev = pmic_typec_pdphy->dev;
 	int ret;
@@ -473,7 +529,10 @@ static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdph
 	if (ret)
 		goto done;
 
-	qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
+	/* Give the PHY the buffer before it can accept a frame. */
+	ret = qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, rx);
+	if (!ret)
+		ret = qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
 done:
 	if (ret)
 		dev_err(dev, "pdphy_enable fail %d\n", ret);
@@ -493,7 +552,7 @@ static int qcom_pmic_typec_pdphy_disable(struct pmic_typec_pdphy *pmic_typec_pdp
 	return ret;
 }
 
-static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy)
+static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy, bool rx)
 {
 	int ret;
 
@@ -502,7 +561,7 @@ static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy)
 		goto done;
 
 	usleep_range(400, 500);
-	ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy);
+	ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy, rx);
 done:
 	return ret;
 }
@@ -514,22 +573,26 @@ static int qcom_pmic_typec_pdphy_start(struct pmic_typec *tcpm,
 	int i;
 	int ret;
 
+	guard(mutex)(&pmic_typec_pdphy->rx_lock);
+
 	ret = regulator_enable(pmic_typec_pdphy->vdd_pdphy);
 	if (ret)
 		return ret;
 
 	pmic_typec_pdphy->tcpm_port = tcpm_port;
 
-	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
+	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy, pmic_typec_pdphy->rx_on);
 	if (ret)
 		goto err_disable_vdd_pdhy;
 
+	pmic_typec_pdphy->started = true;
 	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
 		enable_irq(pmic_typec_pdphy->irq_data[i].irq);
 
 	return 0;
 
 err_disable_vdd_pdhy:
+	qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
 	regulator_disable(pmic_typec_pdphy->vdd_pdphy);
 
 	return ret;
@@ -540,6 +603,9 @@ static void qcom_pmic_typec_pdphy_stop(struct pmic_typec *tcpm)
 	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
 	int i;
 
+	guard(mutex)(&pmic_typec_pdphy->rx_lock);
+
+	pmic_typec_pdphy->started = false;
 	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
 		disable_irq(pmic_typec_pdphy->irq_data[i].irq);
 
@@ -581,6 +647,7 @@ int qcom_pmic_typec_pdphy_probe(struct platform_device *pdev,
 	pmic_typec_pdphy->regmap = regmap;
 	pmic_typec_pdphy->nr_irqs = res->nr_irqs;
 	pmic_typec_pdphy->irq_data = irq_data;
+	mutex_init(&pmic_typec_pdphy->rx_lock);
 	spin_lock_init(&pmic_typec_pdphy->lock);
 	INIT_WORK(&pmic_typec_pdphy->reset_work, qcom_pmic_typec_pdphy_sig_reset_work);
 
-- 
2.56.1
