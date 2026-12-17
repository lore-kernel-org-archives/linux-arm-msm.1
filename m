Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489910;
	b=ljMws0hbBt9Ij9zdVz0LK6DnFCGxOhmlZSmypmrquPklwPm9kku7YwunIiv673BqFJAD
	 DXQ7OXBCEpNqo/pG6XuQNs3cgMRVGDyBmoMCLpLsSLXhiUfy4TN6LdceCLxvu6jVzlz7w
	 8V3J58cPAdKQTPJ88RpaaKGay82BIpWl97b6rMO7ypT715QkX/lrwkec1R/ZWRWIm5rfm
	 h3/CcH7cDbixOH5yrCApDt9ljaHR1jdfcbYo/5S17FPiXD51/uMI9VccvoB5vL+l/TWXU
	 HmYEoLLyVP+OyfOiW/dPMqw8rAaQ17Ut9sm6cswtkeA2KAAL1Rj8TprzomM3pj5AUwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3aGQt4kRq1jK/UBq9GMzGVPhhKUP59Xkbq19OKhuU6Q=;
	b=TxLlXuDQXuyE8tuOGC3HarwQWIG6WwL4X0ZvpEiSzRLaWuMQd3+LoIDJrTBfT/DUhhbp
	 s6XMsANtKbqmnkwUYk/sg9DGSCNaVNppvSp865uaH6oQfvlNJX+XS5vhLk2J8AmUYB7eX
	 TQ3sVEyylhBEXRAJxevvn1GZmC1SdSfQDpgtPtgOdxSyNpuWwXWUyQ0I0C9i6sXi/ElrJ
	 mtBO6W3LC0NsmQtiN6ojF64KCBYJMVvbyGlNFbwcMHpyuwE9xIKXS+/9uqkeuaFFOIQdP
	 a7AagAC3Jm0tW2xreJ/QGW9frHnPbAbM+bkJz4RIHw1cj5SvnGztSM+/nAxrHrJnH4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tqguZBQd;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2410606A324
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2410606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tqguZBQd
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-945e6d9ceeaso46071885a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489909; x=1798094709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3aGQt4kRq1jK/UBq9GMzGVPhhKUP59Xkbq19OKhuU6Q=;
        b=tqguZBQdpS5bw8Oi5Sr8M+3Dn126QE14eBszXXiYfEpkpAaqB1FpHoGs+BgJdON587
         j0JlzubAyAWB2Lz+U1XXqrpQmF8lTH893wTJ/nlX//iXmUQuTL6XB1KONj7SqN9qL/Vm
         xIxNdfDhbmfXnzO+QIXjx8kt9qBrrrEt3dvIh/Wsv0wkpHqnz2h3IoEq71P0wEYJAd3n
         vwivy8G1ayuiGgl0+vvZBnJhXhIlTgz0/x177cay5GglZndqZRPyhFqh/6T4P1VACkJe
         bst4fAuyv4AtMGYeXrrBmy4GS+axGubh69Rgib6UygAFm63pSFSWVI/5ksiBzzk+v86R
         oyhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489909; x=1798094709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3aGQt4kRq1jK/UBq9GMzGVPhhKUP59Xkbq19OKhuU6Q=;
        b=B66CpvnrRa39QUOb6WQ67YxR1MHuylVbmTHPpwrjKiCGXnnwC2MpYyn/ozZSmsRVda
         3BEw8Zrn8NDtuLeLTeiIz/dKxPqQHyHDmRO/zRxl7jqIE5bMmXgQFWqKyxnORpF+eUTZ
         J00OpajsSWevD7SCA5zz5RbOHMXFERCacxVEtO/0od5LZlu9P526eint2qhHwtL9rj2I
         yp3wnyuwR0aNJv21GTUPDlTmcBoYmEQcsjoFVkqXMlT6nzdiWmSVrn/XCkVBQaJsmwe/
         VHWo/SYAhV3Lus7PVfJG5XhPR5QKLijAS/ItKiDQp9tCCEG39q7jB1ehR32d+nSf+ki/
         bfOQ==
X-Forwarded-Encrypted: i=1; AL+hErGkFunhTegH47xDaHimT8F96G9xHIQHbF5E3k6NHszLlrpgY10S901mCVpiGk2GqwgTYt2u/B6i4XLVQNW/@vger.kernel.org
X-Gm-Message-State: AB4q+uGQLCkixvDgA1ZtANVtacrkF8dpdPzWf40dplUIekRfaoWfRqN+
	N4Zf99pTKQJy3GZSPYrnClR6nbn0fLFfpKeQsC1VTb2j32It9u86NwoLTZL8nosi
X-Gm-Gg: AZFdTZe+8bpoOXU3XYRZEOvVB46j4N9y+/F/3CgReKucZpt2MVwFZKO+Hhvi7+w37yw
	q0/b3C+Lz8+nGeNN8tJkv6Cs09Lu2iJWlgn77G4PijPENmqLPt1lUYlkO9nknfvGN3XXakvem14
	AJPEiPdZRGzxzd0/Vsk2wlhDVP7W5aMObypn5gtILLlsWXBUaa424h+7mvRjFk7BjVNBdKANbaD
	1FQcKC+UaPdDt4byQ62Pkwo1n83cA9LRKHmqjXK4FOQOP0fC9sMsVvqXfrlPn0iPLS5bNZxW9nO
	7zmHxJoIE1c8O24dC/w0z5t8+3+rPtJLkfIlj52K7NphWpM/D0l5041stutSSwjN6yQtAHiNFTW
	PTk3YZiR7+vddNVT+IVXo2lo1EHPH9bq/JcqH+28wX3ecbRTU3QXhvM18eJaRm8ZU+88mO1RHLT
	9FtVks9IwIYXbBrNClTpW2FHUmcHd9H12PvGtdhmOTLDYi9h5RMI6sJs9H8fGO6XT4PzervYYKd
	bIbc4mMQ2sAyDTeB4UALScIyuIJ0jSBpPlsvweKgqMS1GPlgyYxap1c26Z+sjruTmdrbl7GSF9I
	Hj2xSkA3Gnfb07KFFuBAUXDC0XEki9ISAwk8VbtEHXLNnmQtztSb3tg89/pAFsIRcVCY1rgDkq/
	Z6RILJrw=
X-Received: by 2002:a05:620a:7113:b0:94b:e58c:ddfa with SMTP id af79cd13be357-94f11c0ba89mr128825585a.32.1797489908614;
        Wed, 16 Dec 2026 22:45:08 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb7c1c6sm357256185a.30.2026.12.16.22.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:45:08 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v4 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY when re-enabling RX
Date: Thu, 17 Dec 2026 11:44:40 +0500
Message-ID: <20261217064441.54496-4-vladislav.poplavskiy2004@gmail.com>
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

After a Hard Reset the PM8150B can miss the source capabilities and
leave a Xiaomi Pad 6 at 5 V. The PHY raises neither msg-rx nor
msg-rx-discarded.

Reset the PHY when TCPM switches RX from off to on. A repeated enable
during a Soft Reset must leave the PHY running. Unmask the interrupts
before accepting frames because unmasking clears pending edges.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_pdphy.c   | 106 ++++++++++++++----
 1 file changed, 87 insertions(+), 19 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 07eedf2..c601a3c 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -5,8 +5,10 @@
 
 #include <linux/err.h>
 #include <linux/interrupt.h>
+#include <linux/irq.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
@@ -101,6 +103,9 @@ struct pmic_typec_pdphy {
 	struct work_struct		receive_work;
 	struct regulator		*vdd_pdphy;
 	spinlock_t			lock;		/* Register atomicity */
+	struct mutex			rx_lock;	/* Serialize RX with start and stop */
+	bool				started;
+	bool				rx_on;
 };
 
 static void qcom_pmic_typec_pdphy_reset_on(struct pmic_typec_pdphy *pmic_typec_pdphy)
@@ -124,7 +129,7 @@ err:
 	dev_err(dev, "pd_reset_on error\n");
 }
 
-static void qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_pdphy)
+static int qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_pdphy)
 {
 	struct device *dev = pmic_typec_pdphy->dev;
 	int ret;
@@ -134,6 +139,8 @@ static void qcom_pmic_typec_pdphy_reset_off(struct pmic_typec_pdphy *pmic_typec_
 			   FRAME_FILTER_EN_SOP | FRAME_FILTER_EN_HARD_RESET);
 	if (ret)
 		dev_err(dev, "pd_reset_off error\n");
+
+	return ret;
 }
 
 static void qcom_pmic_typec_pdphy_sig_reset_work(struct work_struct *work)
@@ -404,10 +411,11 @@ static irqreturn_t qcom_pmic_typec_pdphy_isr(int irq, void *dev_id)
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
 
@@ -418,6 +426,56 @@ static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
 
 	spin_unlock_irqrestore(&pmic_typec_pdphy->lock, flags);
 
+	return ret;
+}
+
+static void qcom_pmic_typec_pdphy_disable_irqs(struct pmic_typec_pdphy *pdphy)
+{
+	int i;
+
+	for (i = 0; i < pdphy->nr_irqs; i++)
+		disable_irq(pdphy->irq_data[i].irq);
+}
+
+static void qcom_pmic_typec_pdphy_enable_irqs(struct pmic_typec_pdphy *pdphy)
+{
+	int i;
+
+	for (i = 0; i < pdphy->nr_irqs; i++)
+		enable_irq(pdphy->irq_data[i].irq);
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
+	/* A Soft Reset can re-enable RX within the same session. */
+	if (on && !pmic_typec_pdphy->rx_on) {
+		qcom_pmic_typec_pdphy_disable_irqs(pmic_typec_pdphy);
+		flush_work(&pmic_typec_pdphy->reset_work);
+		ret = pmic_typec_pdphy_reset(pmic_typec_pdphy, true);
+		/* Unmask clears latched edges. Open the frame filter last. */
+		qcom_pmic_typec_pdphy_enable_irqs(pmic_typec_pdphy);
+		if (!ret)
+			ret = qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
+	} else {
+		ret = qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, on);
+	}
+
+	/* TCPM ends the session even if disabling RX failed. */
+	if (!on || !ret)
+		pmic_typec_pdphy->rx_on = on;
+
 	dev_dbg(pmic_typec_pdphy->dev, "set_pd_rx: %s\n", str_on_off(on));
 
 	return ret;
@@ -450,7 +508,7 @@ static int qcom_pmic_typec_pdphy_set_roles(struct tcpc_dev *tcpc, bool attached,
 	return ret;
 }
 
-static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdphy)
+static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdphy, bool rx)
 {
 	struct device *dev = pmic_typec_pdphy->dev;
 	int ret;
@@ -473,7 +531,7 @@ static int qcom_pmic_typec_pdphy_enable(struct pmic_typec_pdphy *pmic_typec_pdph
 	if (ret)
 		goto done;
 
-	qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
+	ret = qcom_pmic_typec_pdphy_write_rx_ack(pmic_typec_pdphy, rx);
 done:
 	if (ret)
 		dev_err(dev, "pdphy_enable fail %d\n", ret);
@@ -493,7 +551,7 @@ static int qcom_pmic_typec_pdphy_disable(struct pmic_typec_pdphy *pmic_typec_pdp
 	return ret;
 }
 
-static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy)
+static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy, bool rx)
 {
 	int ret;
 
@@ -502,7 +560,7 @@ static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy)
 		goto done;
 
 	usleep_range(400, 500);
-	ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy);
+	ret = qcom_pmic_typec_pdphy_enable(pmic_typec_pdphy, rx);
 done:
 	return ret;
 }
@@ -511,25 +569,31 @@ static int qcom_pmic_typec_pdphy_start(struct pmic_typec *tcpm,
 				       struct tcpm_port *tcpm_port)
 {
 	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
-	int i;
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
-		goto err_disable_vdd_pdhy;
+		goto disable_phy;
 
-	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
-		enable_irq(pmic_typec_pdphy->irq_data[i].irq);
-
-	return 0;
+	qcom_pmic_typec_pdphy_enable_irqs(pmic_typec_pdphy);
+	ret = qcom_pmic_typec_pdphy_reset_off(pmic_typec_pdphy);
+	if (!ret) {
+		pmic_typec_pdphy->started = true;
+		return 0;
+	}
 
-err_disable_vdd_pdhy:
+	qcom_pmic_typec_pdphy_disable_irqs(pmic_typec_pdphy);
+	cancel_work_sync(&pmic_typec_pdphy->reset_work);
+disable_phy:
+	qcom_pmic_typec_pdphy_disable(pmic_typec_pdphy);
 	regulator_disable(pmic_typec_pdphy->vdd_pdphy);
 
 	return ret;
@@ -538,11 +602,11 @@ err_disable_vdd_pdhy:
 static void qcom_pmic_typec_pdphy_stop(struct pmic_typec *tcpm)
 {
 	struct pmic_typec_pdphy *pmic_typec_pdphy = tcpm->pmic_typec_pdphy;
-	int i;
 
-	for (i = 0; i < pmic_typec_pdphy->nr_irqs; i++)
-		disable_irq(pmic_typec_pdphy->irq_data[i].irq);
+	guard(mutex)(&pmic_typec_pdphy->rx_lock);
 
+	pmic_typec_pdphy->started = false;
+	qcom_pmic_typec_pdphy_disable_irqs(pmic_typec_pdphy);
 	cancel_work_sync(&pmic_typec_pdphy->reset_work);
 
 	qcom_pmic_typec_pdphy_reset_on(pmic_typec_pdphy);
@@ -581,6 +645,7 @@ int qcom_pmic_typec_pdphy_probe(struct platform_device *pdev,
 	pmic_typec_pdphy->regmap = regmap;
 	pmic_typec_pdphy->nr_irqs = res->nr_irqs;
 	pmic_typec_pdphy->irq_data = irq_data;
+	mutex_init(&pmic_typec_pdphy->rx_lock);
 	spin_lock_init(&pmic_typec_pdphy->lock);
 	INIT_WORK(&pmic_typec_pdphy->reset_work, qcom_pmic_typec_pdphy_sig_reset_work);
 
@@ -600,6 +665,9 @@ int qcom_pmic_typec_pdphy_probe(struct platform_device *pdev,
 						irq_data);
 		if (ret)
 			return ret;
+
+		/* Do not replay an edge from the previous PD session. */
+		irq_set_status_flags(irq, IRQ_DISABLE_UNLAZY);
 	}
 
 	tcpm->pmic_typec_pdphy = pmic_typec_pdphy;
