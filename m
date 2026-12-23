Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026525;
	b=PPpw6wnHMJSemsJH4+xy93BKsx2qvlO+9Nr89Ps169OwCsr1pHxwLJiYnBGUoZ85nqQm
	 7vn5uHmp23cz/boKBByfu0x7ULXqGB1SqgrXUylS4CIfHJzeDfS58Kd+JZUpqLlE/xKz3
	 f/UI1R6S+oTiq9PiZgmlPvHbEx5TqkhKCpivAorL6LuvC1wJaLRymS8FzKW8tduQni7qe
	 kZ6lT6uUjeVIYAt5cNx7NUPLqFLLYPaGzuKjbGLaaBdutwE14+HpOQU7WuDKFA0OQpjnt
	 4J9dsiqaaMmwZxWDtBzNnaoOfk02y/Ia0/nwxZ0Fyi24HdUqWaboKvNbPDYbXnB+sag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IawfKhbVEc2Sp26AUDYV6MQYT2nFnOIVc1m+2vC/cic=;
	b=GjI+bUlAJ8qtfK3MxgCh97bHl/9R/cKLl2zuta/4VW3TZo+A/a6VPdIjk+dHBXidcBWO
	 QjhJoAqiQE2ooLlJ7cWLiD9LvkQ6fBNMWQYtgvon/Y4D7/FbrV9y5Bu4qoQFqvP/m7AE+
	 oimr/cSI/9jzcthBOiV2BYeRJ0ZqhLZ4jmzsSD4t8lYZHiWSIUoPGDnIKnI3yz3aT0F33
	 QDvOt6piYlMaynZC/LwOGvKl67U6KFQOO+1axSMkfHVYyrXsb2PhKjmsGeSDJxmjFKys5
	 TZ7MnMmoZv0Jc8nDBb+cfvBVKPgPCSGZoZikR2fUSM+Lu6CHzzGWPtPBeJ+Q4sRDmtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqCR8Cpp;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37506606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37506606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqCR8Cpp
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso647996f8f.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026524; x=1798631324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IawfKhbVEc2Sp26AUDYV6MQYT2nFnOIVc1m+2vC/cic=;
        b=uqCR8CppesNS7n2/8UFPd/7RXxae+dEBgi0xtrz2g0k3mWHHUYX7SNp/DCLotoc2Zp
         UBAalkrp8V6vdfvzoyIGgsr6usUhEYVUkPl9w87He9xljRn9HvXen7nsr9nWUyW1QIuF
         KybcOgWOdJdfqKBSXZ3BAc+tsM3g1e/nxJbR1AUNow/lZ8HdpwmS4SMlzH3zxr5TTlHY
         8eWipdaWxxDTVLF4RDJpX5+q+6GSbZXeMzxDU3UCnJMHc5HTckhzQ/C3UIBWnxdJr3NP
         XE+h/8TwZEgf990UF5FOQr4ywccK2zMXxWlByKyDXcoGJCabM10ltMi97pmofXiAtmi0
         TyfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026524; x=1798631324;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IawfKhbVEc2Sp26AUDYV6MQYT2nFnOIVc1m+2vC/cic=;
        b=BtyQh85GO9vgKvM7pEQKnL9v7Wba8F2tOm9DzNH5uzewq4jmdBLqKwAC0KLFaNnb8G
         BWgTFfkzzJwA/b64c0mOUz9Qzl0D7wSjGwQLzZfJK7g4MmkwXpEhhmdWpSu1g8asG6j/
         g2+NyOaUsGyBzbuOI9d8vRRQcv/i3pDP2zmHyzb/Bg/wQ0NJKcZAceSSI2ZS4KuTczF5
         c/H/iGILMMFq2cKO/y8w5kMNpiSGGLRq892v3nUNwAnX3PDpYZahGN6O9JeoihP3CPpt
         biYhcUb1drHVKrx/6xxVdhFPad3rE2db1vGXWwcgUhhCnVc0kZAhy63k7RlqKZIZy6Cg
         KBqw==
X-Forwarded-Encrypted: i=1; AL+hErEltAsTIhtkCY0j/A+MdS7Bq16AkHYF+Q+mfX/ElFsAidMzCHjVR73Q9uVhx4WCFa5+ykxsI3E0lO8qLn+f@vger.kernel.org
X-Gm-Message-State: AB4q+uFWTnrMmn/HXPeF27wHYNe7ldNDOMDeoNEmHcwYBSDwvyxRjjSF
	WIu+F1k0kppjMuftT74yB6l3J4Af7Pka+UlWBhHm24uhx9BiqH1k5P3D
X-Gm-Gg: AZFdTZcyFE/pSTjl6uJtGQaQzUHh8GjeWNc9e8fSXahcYJ2J3oNkA+tnLFmKIX/KESr
	3MGe0TX2ds/KrA0nKq6QpyOfqa0P0VLuDHTqE+WnHt/J4yCKMCH/M7isDwic/McrmzE94ErUV5G
	liLor2ZVTcKPFg8h+690R0VXUSzbeSfh/sgVg5xpOq1EJ8iAzwhoFuyffYsjBeVfogixS8lRWfj
	ylS+enS9J1v1+YDdpopvr+dXeYkOKdKUa8QsBjYUV0qY8vT7HEsqcV2++CinXAk5N9hdEdLvd3+
	cEdYVNRWxt0jYz5y7PjfA2emDN5ezjfO+aiAirrK9qG1RnEeX4LVV6WXE6Y0LpOnZINX/7LXAnt
	p81gKMLkDUxjRLWLrRM4XY4DI0RjEnS2YEu6bAK0Y9WfI8ziPUpD9eARhz9zTv86gMP5Hur0h3m
	YlRrqFuxz7oK2t+4iDQfJB+mbX+zr5tkBuA6K3SajRsGgd6zpEIH1YrdHKTzpkKGCUdsWptnaJz
	dzS8D92IKitV46AAa47S3pk50kT0SiyNa591/TqWUJja7DmYkD9u9KF5zeQv3JQD2J2BUuDNoPy
	8eBgrrgqo6C82n/ijfU7TFJ7tR788LWqlACKkHgofxGdZw6uHiThDPEZlBPnbslghDdBKMdiFAq
	pIM4aKy9QkJj9G7GlnIM=
X-Received: by 2002:a05:6000:451a:20b0:4ec:455b:9f6e with SMTP id ffacd0b85a97d-4effbcc8e05mr7565089f8f.13.1798026523525;
        Wed, 23 Dec 2026 03:48:43 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe6eb15bbsm20549701f8f.42.2026.12.23.03.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:48:43 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Johan Hovold <johan+linaro@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Mingxuan Guo <gmx472@qq.com>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>,
	linux-hardening@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 7/7] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Wed, 23 Dec 2026 13:44:37 +0200
Message-ID: <1c7ad1897fab65e1384f69add1b520d835a3c8f5.1798025834.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025833.git.tvlad744@gmail.com>
References: <cover.1798025833.git.tvlad744@gmail.com>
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

Make the device wakeup capable before allocating the pmic_glink client
(with a devm action calling device_init_wakeup(dev, false) so unbind
tears down wakeup state after the client is released), and register a
filter for charger notifications. Leave wakeup disabled by default, it
is up to user space through power/wakeup.

According to the comment in the driver, the firmware for the SC8280XP and
X1E80100 variants sends no notification when the charger state changes,
so enabling wakeup should have no effect there.

Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 539065978c1e..946acfcd8867 100644
--- a/drivers/power/supply/qcom_battmgr.c
+++ b/drivers/power/supply/qcom_battmgr.c
@@ -5,6 +5,7 @@
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
 #include <linux/auxiliary_bus.h>
+#include <linux/device.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/nvmem-consumer.h>
@@ -1724,6 +1725,20 @@ static void qcom_battmgr_sm8350_callback(struct qcom_battmgr *battmgr,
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
 static bool qcom_battmgr_is_response(const void *data, size_t len, void *priv)
 {
 	const struct pmic_glink_hdr *hdr = data;
@@ -1800,6 +1815,11 @@ static const struct of_device_id qcom_battmgr_of_variants[] = {
 
 static char *qcom_battmgr_battery[] = { "battery" };
 
+static void qcom_battmgr_wakeup_cleanup(void *data)
+{
+	device_init_wakeup(data, false);
+}
+
 static int qcom_battmgr_probe(struct auxiliary_device *adev,
 			      const struct auxiliary_device_id *id)
 {
@@ -1888,6 +1908,11 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 					     "failed to register wireless charing power supply\n");
 	}
 
+	device_set_wakeup_capable(dev, true);
+	ret = devm_add_action_or_reset(dev, qcom_battmgr_wakeup_cleanup, dev);
+	if (ret)
+		return ret;
+
 	battmgr->client = devm_pmic_glink_client_alloc(dev, PMIC_GLINK_OWNER_BATTMGR,
 						       qcom_battmgr_callback,
 						       qcom_battmgr_pdr_notify,
@@ -1907,6 +1932,9 @@ static int qcom_battmgr_probe(struct auxiliary_device *adev,
 		return ret;
 
 	pmic_glink_client_set_response_filter(battmgr->client, qcom_battmgr_is_response);
+	pmic_glink_client_set_wakeup_filter(battmgr->client,
+					    qcom_battmgr_is_charger_notification);
+
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
-- 
2.43.0

