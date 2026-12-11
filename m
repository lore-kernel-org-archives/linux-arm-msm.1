Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980040;
	b=gfbQ1d/zg+e3BVUKHAeCJxn/8YaCszYtS8Seg5lioC5EO2ewrBs7moF/B7dHkfMezOM7
	 DeOS0zUwsi3eJR+Q9eQAUVwe+rsAEyk1oTPItd1CUfIP2/QOWWG8cEXQl4h2MnMcFmMR8
	 2wFMvgximMm/R2HUTFLFoy5bAuX+hG0epUC8MOZgAR0MbKIAXWrpLr9fg//4PEA5tYBWn
	 XSvjyWQ9HQ3frAjcMnAslUL7Y6SQ+/o9Ed/k7Bp7BGCIXxpwWRiMghjeE0gmqxkU+kz0q
	 aXvhH8gmCF5DNKxQ0Y9LmeQfAKMb0LYZx6czpkNTLSTg0etYRIOayXrsZ1hXy+ETLAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=CO2DhCvAzSheA6SvpxFXatNnJ0rxyUn3VTUKkYn1VQQ=;
	b=0QfXUcIiz0jE+SxV1RLsgix3+AZvfNlvc4Rd6VIKHgPRh5/PyypuaKSRJkKrutQrsT6H
	 U6GmzT2yeR7psX3OocT9V7VJAOlLBgxqfqEqujbmCFYRg2yBe5ddEvNkl8RHX/AKkcGBF
	 pRfXRgwAqwa1KHeu7J/SfbUkez0yebTL7xpu7FotjPtiJWfJtKBZf4qB0vKGG4czA1a3L
	 DDVE9axaAMLgHcCRL+mRB5dIp6sBJqfjgaRnkx4EW/RU50K5qoMLSRSZYVhoTbm/y66L2
	 d2MYqssCf/jTliqgDbfsURZgpLclGm6qnZ5SGDuvIoncdylV/aWn+UoOltmEFnQTQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1tliL6x;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0FA606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y1tliL6x
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bc48670261so776964a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:07:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980038; x=1797584838; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CO2DhCvAzSheA6SvpxFXatNnJ0rxyUn3VTUKkYn1VQQ=;
        b=Y1tliL6xRiu/CUeB9sGkNrxko5l3RstTSaelTMy2KvlekiyYPBhV/9REbs5p7BkIyK
         kP7tqSEtqbZzmM9RphpbrVrtnsyhnZKvwWGTohEYkgyYvFujlVlGQwGY0uzw8Cuy/Otg
         /hiCvWVvuqbwBCexvQZGM4GatzyOMRGpWpr6s66Hhh/RpPJ9PGeaM6mt2VqchZ1jp0uB
         02BcGKy+wtY7k1WsPT7PoKhW9HL9A6xm+4Oc+mMRyizyrYX16gKfcRyXNTbb5VYpJsPI
         cGByCgnwSW787HVSdJFtUYByUWVh4GfYQxbdem8rc3LJnQh32AljEyiiBy7mr5m7ZmOo
         0BfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980038; x=1797584838;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CO2DhCvAzSheA6SvpxFXatNnJ0rxyUn3VTUKkYn1VQQ=;
        b=RgOkVzbCv/PEgMiZgZDlfLvlGCQNWwJwa4AVZglGq6zloPP646bqF6oh4SZwhZv2HM
         lc8a81QK0gOJ8hgeb86RU4SrmwACrt9ANAZqG/yIM7cJVuWqpp9uYVl2JGpZ5a2R+IpG
         MvKd1SIgYs80w16QsrpSdrkRnBu0slbI3uu4RQ8rWY2U/OL4XmtBlIHtAE7bBV1GXke4
         5eHiZsyiA0I3pst2uP+NndGQuLn+b7l8PSdPNWHYa7rWvvjVw36Xw0dpygAQKYcaHFkb
         5Jgp7Mk4zpqn1YLP/V3m7DMV+xHC3dfNbZGtaUJOgOtZDqadkk+QTurN1Zfmd6RJe0XB
         eMfQ==
X-Forwarded-Encrypted: i=1; AL+hErF3mmTSaFYUpv1eJnkt9wuZnSFmY9PxVtcQbJpGQXansqoI+/67j7e019dmyh/M++mV6dxvJJCdjLDx4Gyk@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZWm12kNsArzpbuDWjgybTbZbz2PDYgoDV+bvsA0cJLm901Tec
	Qy/NF1+w6WyD+AGooPRITPMENREw6RJGU+6vXDfzDK2qJK+nJjNN37Pf
X-Gm-Gg: AZFdTZf44BfIuz2n3NRUCVmnU8LwTw77QsaFEkO9LhbC5Cfo1llt/V5e4DayJIdN5Fg
	CdwpS9wyJvbHi9ys8HvvKYVQBuPqsYzLekQGQ28jYVjUk8eL5xEQKCdLHYTPDNTEUlnoM+KyL1o
	kkIf94WfBJu2dCiB/czSMde0N1LSD0QWSEV13bnUAAcCn9iLWL0TU8BVXRGC0UssK6zTMFu9CrH
	rNJuanPB+LeyUb9vYBzxI13Ew9+8eRNUsPZjQLjdq9GDpslPlJyfMrbUE45TY7aOoviLs9qhC7T
	Ztq+K2TBa2AgfckP8RTAROZtaR1r17PMOszGS2RpYEeL2q2XU0LfgobnZoWqWh/KUTwHD2rspeB
	CqCR2zMdTpp7UI6KT/tvKRBacG6r2JeGPrhBquJX4dVupLcr7XB02LZSIODiTAtEBpNle2h1+8l
	SUT63BnNUo01F0x+mR9Yh0Gq63F2NMAZxsAJmyguuYh90CcELhW8Rdc6quYnz0hgaFR4yjZ+JtS
	6D7ey94Hblxu+twCW9OK3e7/BlWEis0c87+afLxhMjPhS/Jc1UDo5a45WsZj9o54vrHoEYh1xyR
	dwBsL9oasqr1do9HZgI2FbRh1Ek79TqcO7OgCdu72jhDonH7PMyj1ZrD4dCs
X-Received: by 2002:a17:907:7296:b0:c55:7294:38b3 with SMTP id a640c23a62f3a-c55d7b24226mr74342466b.4.1796980038020;
        Fri, 11 Dec 2026 01:07:18 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bc2d73sm59555366b.68.2026.12.11.01.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:07:17 -0800 (PST)
Message-ID: <ccc3b6d43516c50e61cb8bbe8bd2a0f1e860a2ac.1796979655.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Fri, 11 Dec 2026 09:00:45 +0000
Subject: [PATCH 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY when
 enabling RX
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
(pd_phy_open() from usbpd_startup_common()). TCPM enables RX at the start
of every sink and source PD session, so reset the PHY there. With it the
same sequence negotiates 9V after the first Hard Reset (Xiaomi Pad 6,
Apple 30W adapter).

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 35c30b2..ccf0c16 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -405,6 +405,8 @@ static irqreturn_t qcom_pmic_typec_pdphy_isr(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
+static int pmic_typec_pdphy_reset(struct pmic_typec_pdphy *pmic_typec_pdphy);
+
 static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
 {
 	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
@@ -412,6 +414,17 @@ static int qcom_pmic_typec_pdphy_set_pd_rx(struct tcpc_dev *tcpc, bool on)
 	unsigned long flags;
 	int ret;
 
+	/*
+	 * TCPM enables RX at the start of every PD session. Start it from a
+	 * freshly reset PHY, as the downstream driver does on every attach:
+	 * after a Hard Reset the PHY may otherwise receive nothing at all.
+	 */
+	if (on) {
+		ret = pmic_typec_pdphy_reset(pmic_typec_pdphy);
+		if (ret)
+			return ret;
+	}
+
 	spin_lock_irqsave(&pmic_typec_pdphy->lock, flags);
 
 	ret = regmap_write(pmic_typec_pdphy->regmap,
-- 
2.56.1
