Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627816;
	b=wH0j7/9pBJ4PrOLoxdrRIzj/Dpsnld7YNoTW6kaj9U+pTkM184xPfpKOg5EAvdI46mlH
	 yQiYcm/aRr8wUInULutrR098B6LIc78SCp94tOZF9bY0SqjBxsgqLK4uhET+zwBNzjwY8
	 gXJG7erzK36IgNjOPC1omldMMKZArv4g+hL7PC5OsJ9sK/J3fto0KfIhKIwlmRnxU7le8
	 KxIanrQQGpUeTRxq9BDlIEazgXTMiEpzjJKDAHFYHnZIrPA5pi9Kwm8Ijj8dXaiii28x3
	 umR6wmj0I+jzo3dTNSqDLwBgggu67ChlXpbrzGC3r2ZFRYOpu2FRNePoabQjn0oMAAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tgIFMZoFLzTeuCRoWmL1CSbtNDQMuqfw+2MNGS/Lvv8=;
	b=wZXtmfsp9EdCzJOlgjULKUgeBwOlcLW5f4rJYUAMLBpGX+WsVwdCLbOUqRoVOPi6xJJd
	 hJRzwK/3ByPF/A49L4UazhtQK+E1YaAjrQajgWzelmsSetbcuoWQUc+Ua2FtA42sjtDCN
	 VwuZxvp32Sxzjs8dXdbCiF8xaDqQ/5bIZdeidfN9bE/Kz7Ly/x/9zKgU8UBf8JNeCu8xs
	 upQWADZFYCEqzXx0b+j5l/7nsMTJoCWUpI3KHNeX/pgDdm8C5RSRKem/wKlTc6OqhgJ6v
	 MjT6mbDnX1+CPt2ROiQeRPmjhTSKFARP1O8xKv/EB2DhmGiG8VGkhR+6Hi5kVp9RyQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TICaSzZh;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 065B8606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 065B8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TICaSzZh
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5a81651150so156646266b.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 02:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627813; x=1799232613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tgIFMZoFLzTeuCRoWmL1CSbtNDQMuqfw+2MNGS/Lvv8=;
        b=TICaSzZh86xAQqwPLAlVHJ/tJ8a293LnYrGR74BwM//mhrzepWNpMxVkXDukLfvP1w
         p8wQsOkCVS2EB/32exiAEsNlpIjT/vHzTYRltBvoowZGoifKSnDv8MQtLRhgi4g40RwT
         NmDS7FhVREGe0jJwj/ErdpzXq1DUJbfDbcv7xYZnrm6SMYm+JkU6Z5JEVoOjJ5zjrGjE
         CHOM3rk1RBgWODSfCDHLoAd00lRwUl+IOieBDDvyMkcXVe5ljrfhJrvJ86JUwehch9TZ
         0A7FieZkbcSgp5QIyrw9g6k+Ar6LPrl9d4PqxnCWLpx9hoFAG+N9qZvlJ8ePRie8AMmx
         qbbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627813; x=1799232613;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tgIFMZoFLzTeuCRoWmL1CSbtNDQMuqfw+2MNGS/Lvv8=;
        b=gcWhku/LTOVHmnJ1yDMEhyi4+Ad209zkqtXnm0bpTlOgRHnsJzdgOpRz1K17uT1F+P
         QmyVFdP9JDrRLu/yh1LNYR7OpGfevsWmgLXGqFurgN+kD1zMFX6b+o+EFkNKzLMoJtHO
         lSJ7WxF/HS5RXqOtqci0TEFesB5RpQhSH0bEnNFe26PkEsqhItxG1UB+EbBRo+hoQ6bi
         TNbOM7cjMG763oXoihpZzE5cQHm11wLct6HbVNaFNuakCTQOXu6KsbMElH/E0b+ISf/x
         XUPScltg0oP/ULvwjOO8gPZHHC7jVR1wDemX7HKhdGBi/U9wS95LrytYL5h3K1pH6Tq3
         9iVQ==
X-Forwarded-Encrypted: i=1; AL+hErFyBAMDzHADmy9ZiwtD1nIWCJu0RJMgPWZsKiO70oO/IhIpq6CHnYTEj+Pvg3REI+25sa0QFbs86C4t+bFZ@vger.kernel.org
X-Gm-Message-State: AB4q+uF0PCYPStXLJcNyNNFJpNkYDgxqEOCGeUPjXCpiF49lv8l6Ug+/
	kiWzFuD72NEdiiEWCy/yD0FbD/tXNU4y5n14Tvt42JS6FtwQJeRj7hcz
X-Gm-Gg: AZFdTZfVxi9bLdO7tN6ohazZVpfeyF+zO5fdM4pfowAUbJ3JDE07+dldm/kUi16MPOv
	iiPegCPlqetefNu+Vh5Mouelpi385rQufFgorJ3b7RkkVPLpEb8IIX5JbrlyvrexgO7dOhxXVVI
	AhOHmbOWxptWw8UIQIrKJC+NkwYJN3qpXE3jOjWNk/Cr7SEj8fBr0pbxI7AENRVvJKsA6Fg4NSB
	qzz0JM0PNCi3IIeaINrfnHyG2x06ay/Tb5eTH6H3wZeJVD4vgX3Wj5re7saB9LcjvpjH9ClFEwu
	xoTROsCY8GaUxBIKgU4+VhpV3IWdSoDl/9tH/f/CNLkf+L0CeDwSoPeSI/CPwlGRUAgDxcJikNu
	gbXKx6niPHjrjC3+HYYu3qy5W1m1XwKuYxn0aI1ZGVFfw0zrX3bRa7XZUCMdrfKn8X//SJQWaX5
	9mHyn1VG9dlioLGULDU00VKfmD3G/puwT3yCi5KRNIOCskNKMmfzKhX6RqkfwAErbqURg8YJsK/
	lt0ZMNBpBdQD4+222iP+FplLLawqV5Alv1DsPY3yvzAdwU4ospeql3sYT+yKeAcH4ElYROxvM1v
	EG5ERSHGA4DufSynYmIo04jm9mv49pzPRRidFU1GkZCGAcY6DzaJAm3dHTrO2gYKRvnv50Y5DD7
	MsAgBeg==
X-Received: by 2002:a17:907:608c:b0:c55:8bbc:fb with SMTP id a640c23a62f3a-c59ea7f07bcmr1474949766b.9.1798627813101;
        Wed, 30 Dec 2026 02:50:13 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2905sm974888566b.36.2026.12.30.02.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:12 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 2/6] usb: typec: qcom-pmic-typec: drop the software CC debounce
Date: Wed, 30 Dec 2026 15:49:56 +0500
Message-ID: <20261230120000.62001-3-vladislav.poplavskiy2004@gmail.com>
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

The driver ignores CC interrupts for 2 ms after it changes the CC
setting, then treats CC as valid. The PM8150B also debounces CC when a
partner changes it. On a Xiaomi Pad 6, TYPEC_DEBOUNCE_DONE was clear
8.8 seconds after the last software debounce had ended.

get_cc() now checks TYPEC_DEBOUNCE_DONE. Remove debouncing_cc, the
delayed work and the interrupt filter.

Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_port.c    | 59 +++----------------
 1 file changed, 9 insertions(+), 50 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index ea2376e..b5d9ef4 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -17,7 +17,6 @@
 #include <linux/string_choices.h>
 #include <linux/usb/tcpm.h>
 #include <linux/usb/typec_mux.h>
-#include <linux/workqueue.h>
 
 #include "qcom_pmic_typec.h"
 #include "qcom_pmic_typec_port.h"
@@ -178,8 +177,6 @@ struct pmic_typec_port {
 	struct mutex			vbus_lock;		/* VBUS state serialization */
 
 	int				cc;
-	bool				debouncing_cc;
-	struct delayed_work		cc_debounce_dwork;
 
 	spinlock_t			lock;	/* Register atomicity */
 };
@@ -220,19 +217,6 @@ static const char *rp_sel_to_name(int rp_sel)
 #define misc_to_cc(msic) !!(misc & CC_ORIENTATION) ? "cc1" : "cc2"
 #define misc_to_vconn(msic) !!(misc & CC_ORIENTATION) ? "cc2" : "cc1"
 
-static void qcom_pmic_typec_port_cc_debounce(struct work_struct *work)
-{
-	struct pmic_typec_port *pmic_typec_port =
-		container_of(work, struct pmic_typec_port, cc_debounce_dwork.work);
-	unsigned long flags;
-
-	spin_lock_irqsave(&pmic_typec_port->lock, flags);
-	pmic_typec_port->debouncing_cc = false;
-	spin_unlock_irqrestore(&pmic_typec_port->lock, flags);
-
-	dev_dbg(pmic_typec_port->dev, "Debounce cc complete\n");
-}
-
 static irqreturn_t pmic_typec_port_isr(int irq, void *dev_id)
 {
 	struct pmic_typec_port_irq_data *irq_data = dev_id;
@@ -257,8 +241,7 @@ static irqreturn_t pmic_typec_port_isr(int irq, void *dev_id)
 		break;
 	case PMIC_TYPEC_CC_STATE_IRQ:
 	case PMIC_TYPEC_ATTACH_DETACH_IRQ:
-		if (!pmic_typec_port->debouncing_cc)
-			cc_change = true;
+		cc_change = true;
 		break;
 	}
 
@@ -377,11 +360,6 @@ static int qcom_pmic_typec_port_get_cc(struct tcpc_dev *tcpc,
 
 	attached = !!(misc & CC_ATTACHED);
 
-	if (pmic_typec_port->debouncing_cc) {
-		ret = -EBUSY;
-		goto done;
-	}
-
 	*cc1 = TYPEC_CC_OPEN;
 	*cc2 = TYPEC_CC_OPEN;
 
@@ -462,13 +440,6 @@ done:
 	return ret;
 }
 
-static void qcom_pmic_set_cc_debounce(struct pmic_typec_port *pmic_typec_port)
-{
-	pmic_typec_port->debouncing_cc = true;
-	schedule_delayed_work(&pmic_typec_port->cc_debounce_dwork,
-			      msecs_to_jiffies(2));
-}
-
 static int qcom_pmic_typec_port_set_cc(struct tcpc_dev *tcpc,
 				       enum typec_cc_status cc)
 {
@@ -522,17 +493,15 @@ static int qcom_pmic_typec_port_set_cc(struct tcpc_dev *tcpc,
 	}
 
 	pmic_typec_port->cc = cc;
-	qcom_pmic_set_cc_debounce(pmic_typec_port);
 	ret = 0;
 
 done:
 	spin_unlock_irqrestore(&pmic_typec_port->lock, flags);
 
-	dev_dbg(dev, "set_cc: currsrc=%x %s mode %s debounce %d attached %d cc=%s\n",
+	dev_dbg(dev, "set_cc: currsrc=%x %s mode %s attached %d cc=%s\n",
 		currsrc, rp_sel_to_name(currsrc),
 		mode == EN_SRC_ONLY ? "EN_SRC_ONLY" : "EN_SNK_ONLY",
-		pmic_typec_port->debouncing_cc, !!(misc & CC_ATTACHED),
-		misc_to_cc(misc));
+		!!(misc & CC_ATTACHED), misc_to_cc(misc));
 
 	return ret;
 }
@@ -617,8 +586,6 @@ static int qcom_pmic_typec_port_start_toggling(struct tcpc_dev *tcpc,
 	dev_dbg(dev, "start_toggling: misc 0x%08x attached %d port_type %d current cc %d new %d\n",
 		misc, !!(misc & CC_ATTACHED), port_type, pmic_typec_port->cc, cc);
 
-	qcom_pmic_set_cc_debounce(pmic_typec_port);
-
 	/* force it to toggle at least once */
 	ret = regmap_write(pmic_typec_port->regmap,
 			   pmic_typec_port->base + TYPEC_MODE_CFG_REG,
@@ -662,26 +629,26 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 			   pmic_typec_port->base + TYPEC_INTERRUPT_EN_CFG_1_REG,
 			   TYPEC_INTR_EN_CFG_1_MASK);
 	if (ret)
-		goto done;
+		return ret;
 
 	ret = regmap_write(pmic_typec_port->regmap,
 			   pmic_typec_port->base + TYPEC_INTERRUPT_EN_CFG_2_REG,
 			   TYPEC_INTR_EN_CFG_2_MASK);
 	if (ret)
-		goto done;
+		return ret;
 
 	/* start in TRY_SNK mode */
 	ret = regmap_write(pmic_typec_port->regmap,
 			   pmic_typec_port->base + TYPEC_MODE_CFG_REG, EN_TRY_SNK);
 	if (ret)
-		goto done;
+		return ret;
 
 	/* Configure VCONN for software control */
 	ret = regmap_update_bits(pmic_typec_port->regmap,
 				 pmic_typec_port->base + TYPEC_VCONN_CONTROL_REG,
 				 VCONN_EN_SRC | VCONN_EN_VALUE, VCONN_EN_SRC);
 	if (ret)
-		goto done;
+		return ret;
 
 	/* Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms */
 	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC;
@@ -689,18 +656,14 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 				 pmic_typec_port->base + TYPEC_EXIT_STATE_CFG_REG,
 				 mask, mask);
 	if (ret)
-		goto done;
+		return ret;
 
 	pmic_typec_port->tcpm_port = tcpm_port;
 
 	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
 		enable_irq(pmic_typec_port->irq_data[i].irq);
 
-done:
-	if (ret)
-		disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
-
-	return ret;
+	return 0;
 }
 
 static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
@@ -710,8 +673,6 @@ static void qcom_pmic_typec_port_stop(struct pmic_typec *tcpm)
 
 	for (i = 0; i < pmic_typec_port->nr_irqs; i++)
 		disable_irq(pmic_typec_port->irq_data[i].irq);
-
-	disable_delayed_work_sync(&pmic_typec_port->cc_debounce_dwork);
 }
 
 int qcom_pmic_typec_port_probe(struct platform_device *pdev,
@@ -758,8 +719,6 @@ int qcom_pmic_typec_port_probe(struct platform_device *pdev,
 	pmic_typec_port->nr_irqs = res->nr_irqs;
 	pmic_typec_port->irq_data = irq_data;
 	spin_lock_init(&pmic_typec_port->lock);
-	INIT_DELAYED_WORK(&pmic_typec_port->cc_debounce_dwork,
-			  qcom_pmic_typec_port_cc_debounce);
 
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
-- 
2.50.1
