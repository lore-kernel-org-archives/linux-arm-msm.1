Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960056;
	b=xixVSQ9nAEtHkV9FKFV9GDlgTAa0KnMs3FZIe60vQ0KnXEqvys35WTTifQFtgMp+sUGE
	 h5/MVxUNMaBEOGZb3NpcC7KM83yKSgttXFvr/QO8pMjoq70bM0QXFJ+p3hcZeR6USFE02
	 rNTAEDJJbv/elN/yHQWmItoIC5Ueg9uQk+5ck0Lt9ZtYUZU0grS3mTYDinDc1WmkBKHgN
	 ZaEwUwMzXx8WMfT9YXmNhabh5Tx+YsK3psT32Q+sLPWHVZ12chcU/m10/IMYpHbBEifw0
	 wGh0YKbBYz23ieJGpy6XmboUQhhNRADbfQuT4Z55MVWunlOgcWPUBFfYGT7l0g/9Tmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
	b=V8JQRU3pUN4/shb5hWWAPnroMGucI3/xKdKALYD02bFgWRxPli4miyflTK37XIc8F2kZ
	 0Hu3M+XT08IBv+9yIF8lYL49UyX7VTY5MO2EO2c4AEcwUQLFPt+evBhM1xcVHuAOsq4p0
	 1h0ita6kw8jswtZo9VPCM/CjdADItBoDzI55Im5K5LCwcGfLPvbdPKt5JTGYBfyJ+hSRR
	 jElY17q6/suIgIgbM4LK4xmujRDXtecTZhQAU9li8YyvVLavuGwJ2oUhM9mY90+w558DL
	 /P9ApGUJ4RV7UtbM97bvcPkzzawKNwtvr/JbWeshDGHIgRGJ05fq0bqlwcH5Tof2E6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ultMkePF;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA20606A31C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 13:47:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CA20606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ultMkePF
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso5465231f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 05:47:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960054; x=1796564854; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
        b=ultMkePFvBOmUIO7TIWZZd4LpoWzgaT4Zpx/a7ed7R1em/MmZLAICXSZVeMf/CBaMQ
         hSLSvdAn2OXuMkohQMQBokmNOCzxz6jqxcEHNSFT72NB25k4vd+TkojYVD7bFjuyF9hk
         pM33soUlnXH8mfINK6kTo1AWJ3bDVmPtzhJJPyTQo+Fg1m4zOvxVct7nWYVeY7slUV21
         c4FxIrBHHsMqzBvNVgAorTrswVZoMk9QmDjYvEDvoh8gOKNU/9fRGoeI9lpVvTxcWXF2
         /JCs4xt81khkk10jO+isOIfvqbTSeHCnJoEPeTT/y7vPFefGJUbAvZs6rLcb7KF5t3Sp
         00Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960054; x=1796564854;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c3HxvijRtd/BkrDSFYp9wkHwY0sZTchhhkV3xWdG9Ws=;
        b=GHxZ7N1BQoMn7rPqhYj1jypgD7CBhxUhvh9aozMLNkiLqN6mE117lN/H84n4dOWp8e
         LCve608mLxswxPQ5+FFKctnVnDLrvTRVBlLcRXKwVM9lseVk6UYaSNDDUKCrbNDuHgJ4
         kedQrkrwtiuk7jtb8LNVZ889jtNnJCEMBfXP9pru+cLP8tTnBQo3etUZXOfh2VJWoUqD
         kD7CqnxrxrseG+P/Y0aNf9jIQsbR69XscVlmDukhkEUzaPe3wEzjCrdXpQlWcatL14SM
         LSAGfbHf2ScdT5dkDBxlMdZYPAmqvSPaZFe0Q8+tMehkmzE6vR/gSQdhLAG46+QrCBYJ
         0HVA==
X-Forwarded-Encrypted: i=1; AL+hErEpFrDaTmkORUtoWP7lEhmYlvkCNI/o9Us+2WkEtaQZqtSqLz+hD98EbAEVlJMd/Zfn2iSmN909AZqQehCH@vger.kernel.org
X-Gm-Message-State: APuU4Z/27ZzIyMeTmyeKaoGDJD35t0zKX7uHVBbzDa0/SFqt8K5XUb8J
	D3Jc4/hIx3q3A59dbjxtcfX9cnuXjBF0D9O5sxzYvjV/D99fAgTR3ks7
X-Gm-Gg: AZFdTZcRlHuJv6duFTzH7UXFsxFrOhfoCbZUDDs0+CBRO8IbRplFC3dE0KLuIQ7FcKo
	LQjE1BkEhrn5DE8YQlenrydknEgyxRG4oBpIl5Py0a2G1I8SVsrFaKrWOdQulSbxojqMqzYCOCK
	KNdzpICZvz+Z0ZvA+/p2qisX23mS9I5+bZbkQ1BUXYmcH8wnDdZZZoKnBgZQ2GwBPWFnY3zkiHj
	DvRJRKHTPnfIqw7qdsKD2OpfLeEaBKKWWVC4D6VzS6e1r+24MHambihGiFs2zQGywEXz4nVyyEx
	sd3sAqkGFethADWAjU/HKAVcLFdnwS0ALPh9httIkeJS8bddbfOBAg/iEvL3vdStUZuws4sai5n
	sPtAOAQirG13IWjQNxBXruYBrk5kMzEfiryUlGwrYMk7KrscxOtQC79U6l7k8I9BleFeNjOCFtg
	LPIVfx5PV2ZfiPZQG+tFkESRslskakYVuK4etKTBavF0R5nYJTlqBvir99FdENt/RIsWcI6LQR1
	znh7Yd16M2HDc+v+MphkW+PjPO3PQT7GvMR2gR+MhCRgszLQl3axsomBJcLKVMG8kte5PLmcB6h
	yCDHoVkfXuOxbp/ieDSmNPjwq+vz0m51WDJukqsdgwnT2Q/aj2Kt+oUo
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id 5b1f17b1804b1-4bb88807d87mr621864915e9.7.1795960054072;
        Sun, 29 Nov 2026 05:47:34 -0800 (PST)
Received: from localhost.localdomain ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1337555215e9.14.2026.11.29.05.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:47:33 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/5] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Sun, 29 Nov 2026 15:44:41 +0200
Message-ID: <20261129134442.579-6-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261129134442.579-1-tvlad744@gmail.com>
References: <20261129134442.579-1-tvlad744@gmail.com>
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

Most notifications of the battery manager report battery status, which
is not worth a wakeup. Changes of the USB and wireless charger, like
plugging one in, can be.

Make the device wakeup capable, with a filter for the charger
notifications. Leave wakeup disabled by default, it is up to user space
through power/wakeup.

Do this only for the SM8350 and SM8550 firmware, as the SC8280XP and
X1E80100 firmware sends no notification when a charger changes.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 69473ea753f6..9902192b2921 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -9,6 +9,7 @@
 #include <linux/mutex.h>
 #include <linux/nvmem-consumer.h>
 #include <linux/of_device.h>
+#include <linux/pm_wakeup.h>
 #include <linux/power_supply.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/pdr.h>
@@ -1723,6 +1724,20 @@ static void qcom_battmgr_sm8350_callback(struct qcom_battmgr *battmgr,
 	complete(&battmgr->ack);
 }
 
+static bool qcom_battmgr_is_charger_notification(const void *data, size_t len, void *priv)
+{
+	const struct qcom_battmgr_message *msg = data;
+	unsigned int notification;
+
+	if (le32_to_cpu(msg->hdr.opcode) != BATTMGR_NOTIFICATION ||
+	    len != sizeof(msg->hdr) + sizeof(msg->notification))
+		return false;
+
+	notification = le32_to_cpu(msg->notification) & 0xff;
+
+	return notification == NOTIF_USB_PROPERTY || notification == NOTIF_WLS_PROPERTY;
+}
+
 static void qcom_battmgr_callback(const void *data, size_t len, void *priv)
 {
 	const struct pmic_glink_hdr *hdr = data;
@@ -1896,6 +1911,13 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 	if (ret)
 		return ret;
 
+	if (battmgr->variant == QCOM_BATTMGR_SM8350 ||
+	    battmgr->variant == QCOM_BATTMGR_SM8550) {
+		device_set_wakeup_capable(dev, true);
+		pmic_glink_client_set_wakeup_filter(battmgr->client,
+						    qcom_battmgr_is_charger_notification);
+	}
+
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
