Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074444;
	b=S5JxMqG5GAhFfqz5C30qi3VKfBxNkyiRtF7mmKLO2u332JbXHxAU756WHHmZzzuL7NhC
	 i+sCWZRUnbh4vAxR7ADlt7oti3t15TxMhnCHixqadMt2JqAJJxDAG09R5/kXvI2H97xHP
	 Fq6M9KyEdRgvV07MfSgSzRR6XdSFravNoKqSBaSTPIyc41tvjWNlsV1RItV+fZJr04hr2
	 fJQVCcdn2qVUMXNGKSYvc2TPOFkJe4lptQoIn29bhyt1PEtRCgfZudmaVEkcdWH2PWvSZ
	 pR/7TkRt/zvEaQQazTeSBrFaTncTCsFjgFgVnWfAiXohADL+mlqw5VTG7524rgQwqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=uuf9C/G67yPADsonWCNsTEYC0zlzHIrIo1tDYAz/r6I=;
	b=JOCwwhZrVsvYabaux0de3nsOODX2eFnHYAhb1DdJUUjeLuIVu1ksoux+Jo4+mJ0Xd8fO
	 wBo6RoSxy50uhyc7SMh4Kz+DlcMq8WSn/NOeQT7RMaO8Szd65I6TbBKcjj6T5dL1/8gB1
	 fz0xOb7CnSauonPDETOLMOtbhdewBoXKzQe9n8euUlGXKYyOIkvn4Rtt0UuwnQLwdXiQW
	 W9I6JpoofTWT7evJnLgpr9gvWl2u1m+fL/hUapnOjuPl4DonZ0MfbIBcJcFj/F/jILUfM
	 G/Kvvq2w9YnOB9aSzc4tX4rOhN2bFSJ+QqbxvO2HDzCEzaiOmx6SeaY05BIkd5kFgvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xulT+AmG;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B34606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 11:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B34606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xulT+AmG
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso840790b3a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 03:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074443; x=1797679243; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uuf9C/G67yPADsonWCNsTEYC0zlzHIrIo1tDYAz/r6I=;
        b=xulT+AmGeJUTvFeIrr0BvxotNemLQEm814lBgB8/p7KbvKoaoCXHKe3wZSaXWXZ480
         l2i0dYmHFIiD2dqr7/+UWrtkDlPWuXXwT3EGgLI0VFP/eNnqpjZ9ZmZAn/Go62oKtdFX
         fXYMbEZjvHvyC9xZX1Y0Wni6+y+zadT//9XrDofioCGgz2uboGPH1QhY6cCM0lMDIBMM
         1CaImT3xYpi7MUuknV/eaXPA2NZS8djtzQ/zLn/EVPtqHPEAnJ3FwkEpv7xFipyslwsY
         +37CW56irYVRxRi2WD7AevrSQAqTPl5W5HnmvqKMgmztauYvoQr0ajyLNnTl/EE9q/Zx
         7ifg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074443; x=1797679243;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uuf9C/G67yPADsonWCNsTEYC0zlzHIrIo1tDYAz/r6I=;
        b=FBPZJ+Fi4iiyZuRIbnnPIHwTIIEYtes0xNVqdnw35Q35XGvqvslYZfMZtrU7QWBW+e
         7487K6poWBCnKoABzsDuOn0UZDv/nlNVnpnFPMSTv8wDEHKzpIyVCC/WIxidPuMem51j
         MK/zAYEmJ5dGnBrLOZ2jtEp+kX5qq7MYl/QZLCF8u4v8K7KSi6uVDHyUHMZwxzCGsmPS
         I38UXNH600V5KNv0z/RH/4twNcmlkEA9EimC7E3EFImppUC7sh8QZui1WJKhLFV9VJDO
         sE/LK4gB3c+5Ja4lcrfVkjwUYZhv/b1Jc3nzBNb89yo7l0/wpVA5Axq0WeY9nd1gDQod
         ALlA==
X-Forwarded-Encrypted: i=1; AL+hErHbM4BlYfn2CTb+o7phHNF45MMgOqYi4gqXvY1UscxnoafqGRUV9sodkEyC5e6tJEdD+/iZc/qTDNiCmWr8@vger.kernel.org
X-Gm-Message-State: AB4q+uHQeB0A1HW7t2RRDYylkVdytDE+nM2NanQ51870o2SHV4O1pwCD
	/4P3L4sxgj5TXgBYRBy/CE/yxF1b1QdVwD5lwLLc+Hcm2XQMYniGr8Y0
X-Gm-Gg: AZFdTZfp5eXtwnVfIBAzguePiAy7jSc3SwWfzpxzbBsiam8e5n0qeIb3YhQlJk7vf7W
	R39FVPPfI2qu23iBEsHoAcsP9JvVeD92CuaRn4dsryR99QI+1y36ssjkOn1+h/HYf47l6WSB+Xo
	KKSCBjOB9NdMx5ick0PEXtlyNgnxSdCIW77RQAZcELz4T/h/kq93qN5mmuZcieOK40V+4+uPmF3
	YT5hPIsDEUu3nL8lG3UyZgjD5javAHAnXYjXfl2gXu6W4VAf03gpwd2ufWXKzEmfizEX4K3G0Us
	AO9jmjoSTkup+CJ5KMl0T3p1ymlPBAuOfVV2Wajqo1MOZ0FSFLm2zhLJ2RdjSdBHB0RUHwQqk4v
	9fCH/fMiY9izs3m7FpYJCWGSgXp4zmsq9FmY4TNduX+pnll/MCCgEtxEISUQRpjPsHEKw/D4oSX
	hnhTvQ0iw8r0D6tH8KpLBY7N/RRVk8skyZ3yKll+a/dyYOoguiOzD7FacP7xYZPV3Sz020+JVvc
	QLR+sDLmh+UB3pVPUdnza413aK9TC4Lur05ginj6e7k99MVZgA3RJsQD6T9Mluk4S9LrogH2tdE
	KxVlkhPbAP35L6eMpd64ywpg/UeKewqDyQec4lhC1IfdrRaqC+mrlDpep+8=
X-Received: by 2002:a05:6a00:4507:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8e983e39274mr1168211b3a.35.1797074443204;
        Sat, 12 Dec 2026 03:20:43 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422fee7dsm89115b3a.5.2026.12.12.03.20.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:20:42 -0800 (PST)
Message-ID: <bd6a7fd9755e6d0e9cd34bed8944151695f8f83e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Sat, 12 Dec 2026 16:19:31 +0500
Subject: [PATCH v2 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY for
 each PD session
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
across the reset, and hand the RX buffer back before the interrupts are,
as pd_phy_open() does.

With this the same sequence negotiates 9V after the first Hard Reset
(Xiaomi Pad 6, Apple 30W adapter).

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
v2: reset only on RX off -> on, with the PHY interrupts disabled and
    reset_work flushed; hand the RX buffer back before re-enabling them.

 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 52 +++++++++++++++++--
 1 file changed, 49 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 35c30b2..56c286e 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -101,6 +101,7 @@ struct pmic_typec_pdphy {
 	struct work_struct		receive_work;
 	struct regulator		*vdd_pdphy;
 	spinlock_t			lock;		/* Register atomicity */
+	bool				rx_on;
 };
 
 static void qcom_pmic_typec_pdphy_reset_on(struct pmic_typec_pdphy *pmic_typec_pdphy)
@@ -405,10 +406,11 @@ static irqreturn_t qcom_pmic_typec_pdphy_isr(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
-static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
+static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy);
+
+static int qcom_pmic_typec_pdphy_write_rx_ack(struct pmic_typec_pdphy *pmic_typec_pdphy,
+					      bool on)
 {
-	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
-	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
 	unsigned long flags;
 	int ret;
 
@@ -419,6 +421,49 @@ static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
 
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
+	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
+	if (!ret)
+		ret = qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, true);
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
@@ -520,6 +565,7 @@ static int qcom_pmic_typec_pdphy_start(struct pmic_typec *tcpm,
 		return ret;
 
 	pmic_typec_pdphy->tcpm_port = tcpm_port;
+	pmic_typec_pdphy->rx_on = false;
 
 	ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
 	if (ret)
-- 
2.56.1
