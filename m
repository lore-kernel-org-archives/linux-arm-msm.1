Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352236;
	b=eBRKErZWEmmbU0aWXwBi921NCzYUiIu/vqlpqUDxfG9zkPMB8rBu9scpyA/IcK8ELS1w
	 FegiWg5WarXLTVcY7XbE2ryZdvOV6gQVO2XHAu3prRpHcWx6N+wOkw/LuZEV6uu6TjgrN
	 vlOSgsir90wX3zvXa0CHfFyCsx7fUKNUQ6Zi4fFOya+qsjznTHbpkePV+qGvAY0aewO2l
	 HOQyCooxOfRQeYOswmvfVs1DIBunorXCFOd7AaiVHteAVI2tL5yp9V7yA7Ekeyh+aSyQ+
	 mUOibBogmSbrYkR1vZLvRryz2IvvPt9tu6BcZHKN2S37pWkl8Wfy4ck4vTb6iSxjopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dUvmk/KySdE3YS98XtWEmKrS2be7b0IWiCB7lj5uZas=;
	b=A6APDiAmmCuKqhAsnvKee7X/H11P4zKVdDObIzcAll1KRQNqekuQJVRw89nymGOxZPB1
	 DCV2kBsCL1h6WTwFOinksuTa+/JV5tt1+9o3Uc3UtIC5DCNPzlaK7e8JL1ZuyxsgyT7cN
	 CqlvsRmcshkQETfuaRb883EULxk9De8tKTcQXgIGkl7JTpbXmtwep2AWUEPrgm32mhzMo
	 ChPf/BAKMMGGtAkvh844mkj0cOrTT3bxy+HdDqqVuDwqASRGFgvFqkgLp4WL1LeZmG2lc
	 dwy1krBpcXRYDXY7IedtyuSCWgZW5aI/RriK369paREXymHHziZFHezO2DFt/XlEhdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgVd402E;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584A9606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 584A9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZgVd402E
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so460576a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:30:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352235; x=1797957035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dUvmk/KySdE3YS98XtWEmKrS2be7b0IWiCB7lj5uZas=;
        b=ZgVd402E/47ogHweQmy/B5RA4rMZzUHL6hsu0SnbULNz8DeT1vsp+DSf6jO213iO+T
         5UoLe7ue6wyIAa0wp1RJvP63KQmbYkmAHfiFxj8XxN2rbQfvzYCGEJMHHROmvzR6uVdK
         Hy1kVc4JN0cVmorSBmrshr/M5QoehBVoJfPQVh+dCBmSsDUf7wxxBMkE7h1UQ7h5z9ZP
         NkLQRDS9XikhrvMxuGkX1MAKBnlseW5gIPm1yEnna1sBbbM8aZlJnCAvjwdakSgiNUXJ
         aRNzZlPcPRE1bj//bG2a+hqAcqzcR02egje//2VsecuGHfJocFv+7bxL+OVbvOTWCt6I
         ryGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352235; x=1797957035;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dUvmk/KySdE3YS98XtWEmKrS2be7b0IWiCB7lj5uZas=;
        b=P/mQYHSjyj8L7cz3n42BsH65cu+JgMeGKT+pDPgD3dKvJs9dCljHqR2xpoCT3Aqt6o
         gkztgP0aKm383h92o1UvVFEQH6OIlzqF5lo4mYW0KsLUtTgCftwvToQAs9t+CX1hALMF
         QvojN4B2T6/wlXAGyppcvWgIs3rGsUtZOCNCrZUOzr+tu+0UdzIe7KiHHUwNwU7CDkFl
         FhEsGTZpqHBykIrDd5K6+3WHe/CMX4wLtzR5OgnWPWlMn0rMtb3gCZqXjBNeYuswisZV
         nTAHgrCiLLEHLgC/CV8WZVyarZr+ZK+esW0YEUl+IeeO/4UXQcuGZ/gd6L76hY6eVzT+
         7QNA==
X-Forwarded-Encrypted: i=1; AL+hErFfxi1JiIhfhzs7TYdivhMClobR+UMQg+kwkyyMaTN+oDV99YyuY6A7fq+M6c363dmBRgcG9ndun759ygrJ@vger.kernel.org
X-Gm-Message-State: AB4q+uHvQrRc+/WnFtPyCQXNp9ZKS2WCwnzxx67UzcONZy3RqLQgKwCz
	mX6K1inMZVXFtInFEd32NvTQO1pvdMP/nA1/69q5ypLPBFHyYndPK5Fr33Sjt8t8Ogo=
X-Gm-Gg: AZFdTZfdjR+oBywvZ65XrCYDxleVtRFMUQ3Ao4fzFYIjvqPKf7RYG570FoPli2BbJ2Z
	j9MlVGqQ63fjoDHTlNsoyHAtQyE/J6fMlNodUmDDAGu/gQH4BPaPJ5EYJzibgAW96F7AhtWFVxq
	Z2hXRGbRTIr7M8MePkFtL2Rc4q9l4aNbiZn3EsNYnADJ4KissXHeBWfaZXXiKtsjWsvyDn461h3
	WP0no0mLxdDf6lJQi4oDwXnRp0IbuEmhK1iiHzzcgulIshvxDHzbaGjGVafI3vSdUhC3dwRgWJT
	LqQxvcfJhTp5eXdupWTS5z4C1HhOlBy/JvI4WLz5tCyjREIiWOr31Q5GnPv0IgoOvk9avFMR3bq
	xZ9W9dLPv7osrsxmUTNeXnDXWxgJgiIHyGj80zJnycXF4iEVz0ccu/HFkT6YGZKjmGNlcN9f17m
	WlrP31OdsdzYgYhFDF4zDJyVavfnaa63IUafzG+37Iiw1glKC+/hXIcIw0A5DSqUAq6giVRjL1X
	9/SoqcQOfOin8sOH79PVpFOy3qtV0EscXo7il0XZYod2AOZRj0GJuzPE5Ytza5e6T8JNAcRWz0t
	D1w4IBcEsJi7pmG0TKHijmsFyQIYJ5BzZ6HpQ2Xe/x6oppbDi6NV+A==
X-Received: by 2002:a17:90b:3ecd:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b94603328fmr40171a91.40.1797352234919;
        Tue, 15 Dec 2026 08:30:34 -0800 (PST)
Received: from localhost.localdomain ([2406:b400:f14:146e:b779:4831:3712:872e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef9b5sm5011082a91.11.2026.12.15.08.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:34 -0800 (PST)
From: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
To: Thinh.Nguyen@synopsys.com
Cc: linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
Subject: [PATCH] usb: dwc3: Move USB2 speed lookup to host layer
Date: Tue, 15 Dec 2026 22:00:11 +0530
Message-ID: <20261215163011.271141-1-mahendrareddy0435@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Move the USB2 speed lookup out of the Qualcomm glue drivers and into the DWC3 host layer, avoiding direct access to xHCI HCD internals.

Signed-off-by: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
---
 drivers/usb/dwc3/core.h             |  5 +++++
 drivers/usb/dwc3/dwc3-qcom-legacy.c | 17 ++---------------
 drivers/usb/dwc3/dwc3-qcom.c        | 20 +-------------------
 drivers/usb/dwc3/host.c             | 22 ++++++++++++++++++++++
 4 files changed, 30 insertions(+), 34 deletions(-)

diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 267c922ca11b..1ad2d4c5cb19 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1678,11 +1678,16 @@ static inline void dwc3_pre_run_stop(struct dwc3 *dwc, bool is_on)
 #if IS_ENABLED(CONFIG_USB_DWC3_HOST) || IS_ENABLED(CONFIG_USB_DWC3_DUAL_ROLE)
 int dwc3_host_init(struct dwc3 *dwc);
 void dwc3_host_exit(struct dwc3 *dwc);
+enum usb_device_speed dwc3_host_get_usb2_speed(struct dwc3 *dwc,
+					       unsigned int port_index);
 #else
 static inline int dwc3_host_init(struct dwc3 *dwc)
 { return 0; }
 static inline void dwc3_host_exit(struct dwc3 *dwc)
 { }
+static inline enum usb_device_speed
+dwc3_host_get_usb2_speed(struct dwc3 *dwc, unsigned int port_index)
+{ return USB_SPEED_UNKNOWN; }
 #endif
 
 #if IS_ENABLED(CONFIG_USB_DWC3_GADGET) || IS_ENABLED(CONFIG_USB_DWC3_DUAL_ROLE)
diff --git a/drivers/usb/dwc3/dwc3-qcom-legacy.c b/drivers/usb/dwc3/dwc3-qcom-legacy.c
index 189f5447aa78..accb5e394a50 100644
--- a/drivers/usb/dwc3/dwc3-qcom-legacy.c
+++ b/drivers/usb/dwc3/dwc3-qcom-legacy.c
@@ -20,7 +20,6 @@
 #include <linux/usb/of.h>
 #include <linux/reset.h>
 #include <linux/iopoll.h>
-#include <linux/usb/hcd.h>
 #include <linux/usb.h>
 #include "core.h"
 
@@ -320,23 +319,11 @@ static bool dwc3_qcom_is_host(struct dwc3_qcom *qcom)
 static enum usb_device_speed dwc3_qcom_read_usb2_speed(struct dwc3_qcom *qcom, int port_index)
 {
 	struct dwc3 *dwc = platform_get_drvdata(qcom->dwc3);
-	struct usb_device *udev;
-	struct usb_hcd __maybe_unused *hcd;
 
-	/*
-	 * FIXME: Fix this layering violation.
-	 */
-	hcd = platform_get_drvdata(dwc->xhci);
-
-#ifdef CONFIG_USB
-	udev = usb_hub_find_child(hcd->self.root_hub, port_index + 1);
-#else
-	udev = NULL;
-#endif
-	if (!udev)
+	if (!dwc)
 		return USB_SPEED_UNKNOWN;
 
-	return udev->speed;
+	return dwc3_host_get_usb2_speed(dwc, port_index);
 }
 
 static void dwc3_qcom_enable_wakeup_irq(int irq, unsigned int polarity)
diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index a2608416e04e..ff62ac0a1733 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -17,7 +17,6 @@
 #include <linux/usb/of.h>
 #include <linux/reset.h>
 #include <linux/iopoll.h>
-#include <linux/usb/hcd.h>
 #include <linux/usb.h>
 #include "core.h"
 #include "glue.h"
@@ -231,24 +230,7 @@ static bool dwc3_qcom_is_host(struct dwc3_qcom *qcom)
 
 static enum usb_device_speed dwc3_qcom_read_usb2_speed(struct dwc3_qcom *qcom, int port_index)
 {
-	struct usb_device *udev;
-	struct usb_hcd __maybe_unused *hcd;
-	struct dwc3 *dwc = &qcom->dwc;
-
-	/*
-	 * FIXME: Fix this layering violation.
-	 */
-	hcd = platform_get_drvdata(dwc->xhci);
-
-#ifdef CONFIG_USB
-	udev = usb_hub_find_child(hcd->self.root_hub, port_index + 1);
-#else
-	udev = NULL;
-#endif
-	if (!udev)
-		return USB_SPEED_UNKNOWN;
-
-	return udev->speed;
+	return dwc3_host_get_usb2_speed(&qcom->dwc, port_index);
 }
 
 static void dwc3_qcom_enable_wakeup_irq(int irq, unsigned int polarity)
diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index cd1e5204ac3a..dcf326b1125a 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -82,6 +82,28 @@ static const struct xhci_plat_priv dwc3_xhci_plat_quirk = {
 	.plat_start = dwc3_xhci_plat_start,
 };
 
+enum usb_device_speed dwc3_host_get_usb2_speed(struct dwc3 *dwc,
+					       unsigned int port_index)
+{
+#ifdef CONFIG_USB
+	struct usb_device *udev;
+	struct usb_hcd *hcd;
+
+	if (!dwc->xhci)
+		return USB_SPEED_UNKNOWN;
+
+	hcd = platform_get_drvdata(dwc->xhci);
+	if (!hcd || !hcd->self.root_hub)
+		return USB_SPEED_UNKNOWN;
+
+	udev = usb_hub_find_child(hcd->self.root_hub, port_index + 1);
+	return udev ? udev->speed : USB_SPEED_UNKNOWN;
+#else
+	return USB_SPEED_UNKNOWN;
+#endif
+}
+EXPORT_SYMBOL_GPL(dwc3_host_get_usb2_speed);
+
 static void dwc3_host_fill_xhci_irq_res(struct dwc3 *dwc,
 					int irq, char *name)
 {
-- 
2.47.3

