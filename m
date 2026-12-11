Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006006;
	b=xAEf6kWE9+UIwRwxfwkYAR7dBWpaoNh6L1WhNJM3B1nLZwlFUk90aTgbLbQBWFilo/rk
	 h6TFLmThyRKpmYVNbp4vs4gRfhmdYW7tBH3l5ECifukshyfvR7oXwV0kmzIVDj7CXMNrR
	 0xeOg0f7/iEsr8GNi7o/KEu/bm8eSwk+YdgCNQfJHA/qkrCAiuXsIGW+bZ0WMNN59dg/n
	 MzhALj8J8xZwioixYyUe72vQp8Qy1xXyo1n2PnIT3aIr86W4kpiE6O0E/ax+wlzp6RvhT
	 wVnzB48PXYs308+jigP3gNFjjtfwfjkzqRTmSDOlD1UWbvre3tYO7BC5+sdraLZpD+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
	b=EtJHOHNaC4qYQacicALd4YUA2xWNjSm5Z3igtCM1o9DdO7LN7MtrpTHG4BGt1N2o1Jtc
	 sFbFGTW5ITBIFhGdNGdD5YUFovWItuLg9QjTFE+p+ZfVFG0H1bjJsY3dVuSLW3SLgrtzT
	 0OS0Vw2PcC/57xYQUVw+oOKOtEqhaLpNJ/wl9yL+sTY9/ZK3wAM91YcUOSYpN8Zmos+5k
	 KBqItiY5kxXv5yUY+35jMlS+Z4DjvBEG1wkBsa+eMdkAGzSLzkeSUP80ZN+UUIh4etOGT
	 1o0IhCp8n4yDDrFQvGeWfY5F06eZukvaGwzejFlw4X/6+8MbL61IfNF+6h/7LZLzR8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mlrp/R1O";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18746606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18746606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mlrp/R1O
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa5103so659066f8f.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006004; x=1797610804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
        b=Mlrp/R1OfT22+FjabU5pldVMq1HAxQCXk3lEtp79qgaZ8vO9SViHJEG3cXQ4nNLGDl
         I4aoueeaswUG9OeUbKtnhP4JCKt6oxzXmqaMBY6G+8zWAymkWuIAS72wYPqY5FCrJcx8
         2OgYWlYXzvUOCwQ4UQ8gLzSayoD1gMh3PRfnbjMkPJI9LAhKWKbBG+ju8svVvwc0jC3u
         hDlUBIbqDCmLoxkSCf8ilxFvbnbmX8Fr0njkbVpDg7bFW3f+eIzBqKfhcoTETMucT1mO
         zD6Td41Otz9iogkEF+0tucpbdQFP86iWY4sPGekD6+wZy6o6Mba4Q97hh876do3HHWLq
         tqKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006004; x=1797610804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A2c8fQQkvEp9k4f5lN31Zqn73FN1S04czgB2K1RTAhE=;
        b=o3MLe6/Dqg+HdMZyEE9JPvGtgaUaqZo0xzmZQkX0Jo3TMisL5Xc+izqwjIKGlcpwtl
         DZcoPyixTfxllQqAJJDKx5eYD/wbvrrW4+mTb5iZBqWKjx82eeBwgoEMScgb8E3UiGeE
         bPrFBcihl2Zft/uxoQJuY4UJ//hK6LySN2YfPbOoUsoZyUyEwpHHfPlZqQvONZYyWLDn
         3DU0wYmEDj59aqLuqvXWQMgNua7pBwhrQ/rNIUNQqpt33LqXDjuKnjRy3vkgUwn0dO90
         visoF6l5NFCOVY070b5+L5lLKIKqzX1m3ddUtYH48+WrFbTuIaHZ90DnflWEeqwgPYnX
         TmXg==
X-Forwarded-Encrypted: i=1; AL+hErFbyLy9uY3CV1jOgrf6AibGCRNpor2CHa2Auf1bY0ZUsL89tWFOaJkoftS3qnJrO/Ur/HghY8+TrSfg7rio@vger.kernel.org
X-Gm-Message-State: AB4q+uHaElHM5SrC4jTv4gt7rLkv1UIg1SjhG/4aAlWNPnuxRCAdPEXT
	LhGK4Vp7hkmrKPR2D5/GuMDwgdUum1RRUF3rIU6ZtcE+nSy9HG2YiZib
X-Gm-Gg: AZFdTZd+VkF8MISUKLr1tUSOo2O9vwteMdv7knjtLn7yVd49tiOwOilx2zqk1RSk/oC
	vLex5abJYtewPBaG/7yLjDvn3MUiN1dMtRPGxPwhfIc19Yyvq8CKfsVyoCFFCdGK/dddKRCBRoy
	1k3l4Smh+wbxeYGjSxllyxLOfjonOm6KYqkxpZpwOWtHZpHcERDjCNUHdeEq5eVyRIRdJUZDP0i
	iiuxfd2nMoRVLEH5WETo6KDK/g8zBoJi+958EocvJQ4R/1LJm8Tk2WFiCVgpD3jlm/ncKDdfjTJ
	12nsT0gQ394w0LvZhfQ3HBhUgz+Ooaw8rShXRsUTp5t1DQVwOo1fgpz5qeaP/ICvRgXGDHy/WCe
	NxWL88JkQh4eQAvNVaWdXMAK1WlriVa4+hcKCOEpLBxpizgT1xekNnxGvwJIupzVc4MDUfQ6Ud+
	syHYKTa95QeR7zqNv/3Ge4LcegDXOnjZnZMTgs8fGIg6GBvW7fB3BFOIRDEN0QesKag9eoq3wgm
	Z54ECXnImSFMzgUah+ZoUfN6kHdUA7gOpgo9iVBDMG0tAm4Cw0gfGID9PM/+1j0BGVreVekj/Ny
	u26ZICULzIcGmMSZtDZfTQpK6sRjFqsv5SFiELaji6Au0r3YJlVaJ0sYEOn7PnsexizyAvcoMA=
	=
X-Received: by 2002:a5d:5955:0:b0:4b8:6c3e:95e9 with SMTP id ffacd0b85a97d-4e33f502058mr4044701f8f.28.1797006004323;
        Fri, 11 Dec 2026 08:20:04 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b90sm6388213f8f.1.2026.12.11.08.20.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:20:04 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 7/7] power: supply: qcom_battmgr: Allow charger changes to wake up the system
Date: Fri, 11 Dec 2026 18:16:08 +0200
Message-ID: <20261211161608.1773-8-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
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

Do not do this for the SC8280XP and X1E80100 variants, as their
firmware sends no notification when a charger changes.

Tested-by: Joonhoe Kim <26rote@gmail.com> # Lenovo Y700 Gen 5 (TB323FU)
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/power/supply/qcom_battmgr.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
index 69473ea753f6..146cbdd88280 100644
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
 
+	if (battmgr->variant != QCOM_BATTMGR_SC8280XP &&
+	    battmgr->variant != QCOM_BATTMGR_X1E80100) {
+		device_set_wakeup_capable(dev, true);
+		pmic_glink_client_set_wakeup_filter(battmgr->client,
+						    qcom_battmgr_is_charger_notification);
+	}
+
 	pmic_glink_client_register(battmgr->client);
 
 	return 0;
-- 
2.43.0

