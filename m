Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871421;
	b=RM8iOijqdzolZnMxhpoYVypha78zgfzM49xYE1vh1/gTm4BtARcLiKpb2rndNRtV4aim
	 GPR5t2zge+4M3oVpxrOn2lBcQ7QvnkwRO17OJ4Aplfe5pAREJe2zQsSe1Dp37jsAgRmsH
	 mnBydXWnyHZQz+eX2ua4G1eW/8mk/ztr3IyvjViJ4zmbFJ9Qx72T7Vta177+jSmmjgNXV
	 EUq5kpQjQPD2PduHVrl+CcSIOI5ofakDF/YDQ/DmCDQFfVaDuFwC4lhtM0NlXzzFxJ3BN
	 OsAz0zYZtceJs78ISK4sHYNWKCGPYo/ZKkQPS21oaIFZFdtK/+hpZYuV7rEyk1w6xgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DUQ4+sqeXRpEdehbuQqmiARBl0mgzgMc2hDDtEhsYV4=;
	b=iEHddLvMldxCbxre91T175c2pRNyfvK63d4sO89K22pngW9uhV5bAxJwkFSLeZQOWVTy
	 MA+vU+qbFsIRyWZeURy99olhpDhVJtD+1ka1PXi8n0zPAki/Ff+HrwOjWJBgLXk+Hr25w
	 zLBByuYeotTjY81LOxSPh4sXLBiz1+hLe/Pk/v/LB8hEzX0xOcZCzp2YB7yYjogk5Jgko
	 OFcS6Iqf95H37+qK00mbiGEeCQHdphznom5sZ2YRx33mYoqoGQm/HRrCKhx3/0qhPm0P9
	 nyc2eE4l8JsKwjD0zYI09i1gJpljmosGZ9+y2tLWmYfLtol6T/Z3zPttEKJQYWzqjng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiYrzZqw;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F88606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F88606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiYrzZqw
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b47c8930efso223313a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871421; x=1797476221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DUQ4+sqeXRpEdehbuQqmiARBl0mgzgMc2hDDtEhsYV4=;
        b=XiYrzZqwKt5Y/igo3YuAazI9TcrWhpHbN5lWBDLPE31OLrVXIRDn/IAqLBGmGIXY5f
         4EUb80kcokUeJ/S/nhaLWqHJ9/pM9WtX2eYaV9gPcfd/OK6/MK63fLUgSkDwj8wOCEDb
         eQsc4vG19VoEG26GjWt1QoFFE4PDgPT9Cf3CijThun7Gczet4EXEt9+Hw9kVVou3soRF
         UU194t9sReyuxaFpOCIV9tpv+hKHgu1SfoXyWTUvsfOTzoAHibmY64zOzP4hbSUY2SCW
         2JHIQTW3QS0yEL5vyFayE0ygDExIybW0uj5IwDA5yPKDpA3okgUlDBHMRjhoySKKX3XE
         lKLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871421; x=1797476221;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DUQ4+sqeXRpEdehbuQqmiARBl0mgzgMc2hDDtEhsYV4=;
        b=WJ/b2LePcXe/SG+gIVSVnbrwaCpmXuvHr2WdQ6pPmRkCI4Za6/2QeMXFYY9CNc5Pj1
         c12KyGqEWisVtR9xPac/k2Dhwt2DpXDaPSgrFLeWmC0Gmq7SG416ZkxSZF5kpYu0IOPw
         ScEnW6TFSoiM9YXcr47Y0br7qDAegN0ZK31ywZoQsjtzj5vqagaycjcwz/JMoG0INUmf
         gsjwxVxjFY0cfcCj9PmKDyQarIsCGN08trluYHC1vjRVl59WIaZ4+9m6x9jY8/xQEaF2
         2gxghQ/K717LLLnK2cfyi0/RJog9leYvvOezRK9uXJJTWdg/0jc2Ma0EoC2AYd4e2ZNs
         DIgw==
X-Forwarded-Encrypted: i=1; AL+hErGsc+IZAi4Q+hpG08IcWz9svKZu1S8r4M57wfz1hIFXy4LtrcOtyucpkvHJwMZYm5Aw0hwKNDgZ6eAYa6o7@vger.kernel.org
X-Gm-Message-State: AB4q+uHclOPpS2Rsb7bga26UavQlkzFwWCuqNgfjIoJJ57jO7E2pC6dS
	Uhm/oDeCfAQfgUFTuPthvg9JLdyZGHEjVl7lFNGLpfZsFChTvh7zol6r
X-Gm-Gg: AZFdTZcwCcNF0JT5qMMGF6xKXqIA/wDuhYepeSYMnh+4M61F1XNjjo48OdrT7QUXwZI
	w85N6K7W2Cx+Sp5ZZ4FvSQ+btp1jsvpDd+3uUVcMukp/WbpQ6SOR8U9/lQKD62eRjAHjFlu36KJ
	pnq0FBEux5JSQSSdhqzbEGjD/1YvJZv30q5gf9zCWk2varxTYteABH0oZSboKZMUXIlEdG82Q7K
	X0rHEjLlCP68nJ9A/EBDtONqi7Y7Imht/gdoL4DhE+ZFIX+QQY8T50bIhljq+LdFs2So2glWT8x
	cWujpoqjCIK3dfEEwk59Rirl3xUO7hzzX0iR8wnztLAuAfFV/UQZAMZrmDr/6UdkwKU88ppGlUg
	WlTo0Je272lArjaNjquBlJChlIKLEZ2BksPTR8gh2/YlOCyLP2+NSbhpbYG2XCc/Mx1emW6M6a1
	UJg18AV6yGCmGcZWNq6cbQdr4oiWgyIyJ+yiBvLbMlHTm3izZHK9yXF/tZ0GoPIr4lC3q1GjUMQ
	z9HrWcppJqoPkusnWCDzhwlvc5hy9ZSNkRcWlnir2QvLDqwxxeQwHU9iYkB6CKD8sHS3Dw+DUVB
	a0STI974JyMzEOexOeUbzdhIM55FeFQj
X-Received: by 2002:a17:90b:6cf:b0:3b4:9d6:5be1 with SMTP id 98e67ed59e1d1-3b870ad42f0mr7689434a91.4.1796871420646;
        Wed, 09 Dec 2026 18:57:00 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.56.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:57:00 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Alexey Charkov <alchark@flipper.net>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Fei Shao <fshao@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rudi Heitbaum <rudi@heitbaum.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Subject: [PATCH 2/4] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support
Date: Thu, 10 Dec 2026 10:56:10 +0800
Message-ID: <20261210025628.3190701-3-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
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

The Elish keyboard MCU (3206:3ffc) is hard-wired to the application
processor and needs two supplies before it enumerates: the 3.3 V rail
and the switched 1.8 V rail. It is not a hub.

Register the device with onboard_usb_dev so both supplies are enabled
at probe. The supply names are vddh for the 3.3 V rail and dvddh for
the switched 1.8 V rail. Non-hub devices already remain powered across
system sleep, which is the policy this MCU needs.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

 drivers/usb/misc/onboard_usb_dev.c | 2 ++
 drivers/usb/misc/onboard_usb_dev.h | 6 ++++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index c39b9c7de78d9..f8a993c058b68 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -591,6 +591,7 @@ static struct platform_driver onboard_dev_driver = {
 #define VENDOR_ID_TI		0x0451
 #define VENDOR_ID_USBEST	0x0457
 #define VENDOR_ID_VIA		0x2109
+#define VENDOR_ID_XIAOMI_PAD	0x3206
 #define VENDOR_ID_XMOS		0x20B1
 
 /*
@@ -716,6 +717,7 @@ static const struct usb_device_id onboard_dev_id_table[] = {
 	{ USB_DEVICE(VENDOR_ID_USBEST, 0x0817) }, /* USBest Technology SiS HID Touch Controller */
 	{ USB_DEVICE(VENDOR_ID_VIA, 0x0817) }, /* VIA VL817 3.1 HUB */
 	{ USB_DEVICE(VENDOR_ID_VIA, 0x2817) }, /* VIA VL817 2.0 HUB */
+	{ USB_DEVICE(VENDOR_ID_XIAOMI_PAD, 0x3ffc) }, /* Xiaomi Elish keyboard MCU */
 	{ USB_DEVICE(VENDOR_ID_XMOS, 0x0013) }, /* XMOS XVF3500 Voice Processor */
 	{}
 };
diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index ab99bf28649e0..b832f846cd62a 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -170,6 +170,11 @@ static const struct onboard_dev_pdata rockchip_rk1808_data = {
 	.is_hub = false,
 };
 
+static const struct onboard_dev_pdata xiaomi_elish_keyboard_data = {
+	.num_supplies = 2,
+	.supply_names = { "vddh", "dvddh" },
+};
+
 static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb-a-connector", .data = &usb_a_conn_data, },
 	{ .compatible = "usb424,2412", .data = &microchip_usb424_data, },
@@ -217,6 +222,7 @@ static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb20b1,0013", .data = &xmos_xvf3500_data, },
 	{ .compatible = "usb2207,1808", .data = &rockchip_rk1808_data, },
 	{ .compatible = "usb2207,180a", .data = &rockchip_rk1808_data, },
+	{ .compatible = "usb3206,3ffc", .data = &xiaomi_elish_keyboard_data, },
 	{ .compatible = "usb3431,6241", .data = &corechips_sl6341_data, },
 	{ .compatible = "usb3431,6341", .data = &corechips_sl6341_data, },
 	{ .compatible = "usb5986,1198", .data = &bison_intcamera_data, },
-- 
2.47.3

