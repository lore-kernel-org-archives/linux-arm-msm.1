Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627831;
	b=Wf0oeLbqwmCmjJyP+fLpP2kjsCoqetLn50FRZ7xKQLA0IfyCdHRnxwZfgqjlsYXAyzS0
	 VdudIQ3Q+zj6IzjnJYpRG5Qh0Y4VKvycf0O7kN+a0Q5/oCLMb4CjQjRPfU1iZOlfinlj0
	 TM8D68qleV9qPEnRKZqebXtFHd060cDeP4ztvMKeXN6NErKPECFibQgCjZOVmegoDJrkH
	 PGfBlVfJNfsrMFL0o0CI0b3sb4doep5g9w/eHMHVvxFUratNygmLW+tI9FRLPWQt53Vbs
	 DSuKvQe7zg5jmQKTZRdpB2ojDHxMOJhQoJml+28OpbmzF4Eb9p91YrYqRD8zFaa216A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DMNFZUExbGvQqeqZgLqcF9Fq68VYi8Zji6AgSySYWEQ=;
	b=MThF11XDiBSfvjog6xIstAcckYxhlu2cuxvNpnGHxeG++4tykPLDxJmr5WocXRnHoSvi
	 FiX7S/KUmx4h2HGNpxyvUT0IcwtizutB5oFpkJUNXtoq/I4yugc3ZB5RjZ9eqSfgFmV1x
	 3rha2tvDrOPs4gV7oGf0BZBfasSmLD0r75pGxqhLf3Mv2NqeY0l+DI5uxUylQWkmol2KQ
	 uudOV2Fu9jTNtUDOX/o2iDykkl+zP+C7j2DwjyyBsSOn7YkmGFczoSfJp+8FxLDpEdijF
	 MxHucY5IPdzeYHkNRrr/cVAWySRtC3mJUGNEtqJIzf0VeumpkH5N+G4/vjMV7ZWQGNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFwTr0Xv;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B7A606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15B7A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFwTr0Xv
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598e30a5a8so1004618266b.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 02:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627829; x=1799232629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMNFZUExbGvQqeqZgLqcF9Fq68VYi8Zji6AgSySYWEQ=;
        b=VFwTr0XvY8LTnWA8VeoAllO17vB5XBrtX92/TzPZ2M3NZj7XwHqkp1FrkDQPsdLO5e
         Dbr/l0R8FeadfMNNtZw/M81Jc0GupBdbtZUHyzLtVYaO/V37H8DJiZxv8nwNLv81dW1t
         qcnz1cyBQSujj8od/9xBL64JdDxT+eCDJGCWyJYzorfPcTj9HkJrF46mlWUgs27kJatQ
         V83NSxObqL9eKV7GIL3WBd/C/zqIKjdVlaffR/GBYJBy1WDDHTN9UVRcShd/IMB6Ots+
         QL20+mXQsi0HWgzwAk1iEr8wJWqUSk2C2xBuaRWowSHAU3jjXPF0iF/m+ZBB+0IgXb0r
         O/5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627829; x=1799232629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DMNFZUExbGvQqeqZgLqcF9Fq68VYi8Zji6AgSySYWEQ=;
        b=MxWZzX9XulKhMivz//tXvgbna9OZpWBwcuBKeYNNozWwn7xLGn+a+eAMJS3QxShHij
         t62KnXQ9cRzph9+kDjtgIx5mfXt49qOT3aQFkI0npfO4QcHXhYiSCKwJ1b5Bz8cpT7H9
         Syy8KeSDll7GndZS3nIqdkLcX2PjC9YeQ1/RvX/R0J6ZufvHlScT662e9Zx9ApP95hya
         vLrVIwmxDjvtKw/zoT6/7Zu4HcuC2uPHufvDTojnHUfRqw0UbH6r+oJVkqhF1TIO7xpM
         yc/ovC0GgwaBeZtKdlz4R/SkAaZDSb6l2SodS29XJgzONtdYvlG0qBSO9FBqugmWvfL/
         Ypmw==
X-Forwarded-Encrypted: i=1; AL+hErFiWIDyz7PZw0zH5JFM8/nwC5DZ40+qZejl0lPwHXIPOvw4dBMQMAc7BzhduU7ybURc4GD5c+NsNssxcYLR@vger.kernel.org
X-Gm-Message-State: AB4q+uEEhlDkmg3pUeiItrwUkmx2NVq7Q+LSQWXXPcyFMMraXn1PrMUF
	Tzp30tgqPMtmB6KiT0XtOeNCFJ431F60VVwemOW7zion45vn+7UyatZD
X-Gm-Gg: AZFdTZf3fKUG93jLsxVwHFxFXPuOA9rEEXbpQKsQfiPHv/MXTNZS6icRH/sO3C9OU0K
	O/i1DYb8Yg3iS2K+BcYCvyjKZ3E8Rfw9NrrtZwiLXmnfZdqu9EBe4vFI5Q1KZrbcTBLl4qtzVZl
	o9qn7lVt6TjKWSkLG+Yqa9RGBPIpPMKxOAGdxNnuIhEWYi0D7DYg7jT4qVOkdrzWkou0UmyC3tQ
	QegL9Cbafvy3+gInOxm5RYksIKbzX3wJN2azFSO7AwVKvGQV68UcJB3Y/M67wmsQalduL9gNOHY
	HXeO9F+l7NQgRGtBBsLPqtIin7I/tmvwFhGIKRRY5arHpO7osIbQrkLihZEr/w1RewaEx2tEkDe
	RaA3DpNkZ9O0ZcAyE56Pga6RDhsbEl9ydzE8fHBesmTQCEZFMMrrrn6AkGLy8nPxjOw7ld+BGQ3
	cMB+wmxnhd8+JPaGGc4wk6eyAWUG7k2/dtrqz4qtc4dKsvOlX+ycq3R8GPJRhdJ5CzXM2yP2ZQu
	uMH6UKy4kT9I0q5Ql+LmiPi15c3BTnow9bE3kWG6DgoWy5VN7UN0BSSRSdjQJMFexDi78DUJNDQ
	7419XfEPTYwIoMtUDE+26F8iz2obmwyXIO36mH64J2HBpbHh0a6T6HSAyz+vVhWKaK2aJLz7TkS
	Cn1orzw==
X-Received: by 2002:a17:907:3f1b:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c59ea7ef535mr1582163166b.12.1798627829357;
        Wed, 30 Dec 2026 02:50:29 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm982190266b.1.2026.12.30.02.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:28 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 6/6] usb: typec: qcom-pmic-typec: pdphy: turn the PHY off with RX
Date: Wed, 30 Dec 2026 15:50:00 +0500
Message-ID: <20261230120000.62001-7-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
References: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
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

After a Hard Reset the PM8150B can miss the source capabilities and
leave a Xiaomi Pad 6 at 5 V. The PHY raises neither msg-rx nor
msg-rx-discarded.

The driver enables the PHY once at probe and keeps it running. The
downstream driver closes and reopens it for every PD session.

Disable the PHY when TCPM turns RX off and enable it when TCPM turns RX
on. TCPM turns RX off for a Hard Reset, so the next session starts with
a fresh PHY. As a sink, TCPM enables RX again after a Soft Reset without
turning it off first, so the PHY keeps running.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 52 ++++++++-----------
 1 file changed, 21 insertions(+), 31 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 07eedf2..d63e0fc 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -404,25 +404,6 @@ static irqreturn_t qcom_pmic_typec_pdphy_isr(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
-static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
-{
-	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
-	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
-	unsigned long flags;
-	int ret;
-
-	spin_lock_irqsave(&pmic_typec_pdphy->lock, flags);
-
-	ret = regmap_write(pmic_typec_pdphy->regmap,
-			   pmic_typec_pdphy->base + USB_PDPHY_RX_ACKNOWLEDGE_REG, !on);
-
-	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);
-
-	dev_dbg(pmic_typec_pdphy->dev, "set_pd_rx: %s\n", str_on_off(on));
-
-	return ret;
-}
-
 static int qcom_pmic_typec_pdphy_set_roles(struct tcpc_dev *tcpc, bool attached,
 					   enum typec_role power_role,
 					   enum typec_data_role data_role)
@@ -462,14 +443,14 @@ static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdph
 	if (ret)
 		goto done;
 
-	ret = regmap_write(pmic_typec_pdphy->regmap,
-			   pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG, 0);
+	ret = regmap_update_bits(pmic_typec_pdphy->regmap,
+				 pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG,
+				 CONTROL_ENABLE, CONTROL_ENABLE);
 	if (ret)
 		goto done;
 
 	ret = regmap_write(pmic_typec_pdphy->regmap,
-			   pmic_typec_pdphy->base + USB_PDPHY_EN_CONTROL_REG,
-			   CONTROL_ENABLE);
+			   pmic_typec_pdphy->base + USB_PDPHY_RX_ACKNOWLEDGE_REG, 0);
 	if (ret)
 		goto done;
 
@@ -493,17 +474,25 @@ static int qcom_pmic_typec_pdphy_disable(struct pmic_typec_pdphy *pmic_typec_pdp
 	return ret;
 }
 
-static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy)
+static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
 {
+	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
+	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
+	unsigned long flags;
 	int ret;
 
-	ret = qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
-	if (ret)
-		goto done;
+	spin_lock_irqsave(&pmic_typec_pdphy->lock, flags);
+
+	/* TCPM can repeat "on" after a Soft Reset. That leaves the PHY running. */
+	if (on)
+		ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy);
+	else
+		ret = qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
+
+	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);
+
+	dev_dbg(pmic_typec_pdphy->dev, "set_pd_rx: %s\n", str_on_off(on));
 
-	usleep_range(400, 500);
-	ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy);
-done:
 	return ret;
 }
 
@@ -520,7 +509,8 @@ static int qcom_pmic_typec_pdphy_start(struct pmic_typec *tcpm,
 
 	pmic_typec_pdphy->tcpm_port = tcpm_port;
 
-	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
+	/* set_pd_rx() enables the PHY for each PD session. */
+	ret = qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
 	if (ret)
 		goto err_disable_vdd_pdhy;
 
-- 
2.50.1
