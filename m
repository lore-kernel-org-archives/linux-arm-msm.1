Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354069;
	b=0A6wUs1acL/w50eaK7N56UdN8SI2Fay3zLmhk7xjqZ3VYQKW88AU02C7HI3o6eKhet6z
	 cHg9FqLvjj5vjt3n2Vmbne6QmxC7Qlu+OnQ8o+8OMNvTnN1IVn2zTMK+yA5CUj/EGNII0
	 wKSjwtpWO7iQCs/it5PG5CUPIbaHQd86V0YOVp6dz3/dkzkGqIv2pXQSH0kzowHciEXU0
	 u9560s87TUht9Ha4F7aRofVDwGr/4ytwRp99Fc02VF/NSZfJw8aNtDIkYGNtffr/Zj0S7
	 KblogedcmPuFMyyWxRo87i8jnBarFv4EdIiniW83SEdKxfpnobNc25uiHzOCYfqRutw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354069;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DxMZE9D6cGlr6sr9Ok6RUvShyx8B47X0dvfO4WJH2UA=;
	b=SlFN6/uPKlrcIO213cG4VH/0JwVQSfTMlSrRRqqFNymzqBxKxMm/v2//jpp15s4P8L4R
	 0Z5ur3Hs/vAzvuSLKD9pq/Z+gXkHueFOdxsJDkmMCsjlhMrLEBdcV417kBHx47mHmK85o
	 8z19qyZEJLMbBNrGqrPTdTqLf8QjMsiyQl1X7vCKIjWkX3QByLjxLZikzsKPSmpnYiyC1
	 swpqDHj6lF+wIPl6iuAxKA3TQXlMMzjwT5xAr5KSn7kcsDwaSHRQNOG5q6fNpzkn62eXz
	 X76Q7NALk0Q2/dn5+RWJzUWfb+WMkQu54wXnYEaPTf5i+ba2skwQhdbZT18lP9i4cAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Emxnz3/r";
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29765606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29765606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Emxnz3/r
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so851088a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354068; x=1797958868; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DxMZE9D6cGlr6sr9Ok6RUvShyx8B47X0dvfO4WJH2UA=;
        b=Emxnz3/r4iAlH5THfeynP9Ud5hMmVI0guF1W34pCDG3A2o6d9kiABkP39L8q3m9Uk2
         qMIXNtERZuZSS99BsN9YuvvvNFuoRoyDtiTRWBMOl/5g+ft1zzOez6UiR96AKwH9nkYj
         +Kd5M9MeD6QrkGhGtqN/Zt2eOqdHP1AUJMN9I5sGhfOAnB4xCXAZBtzjjWjgUTazjFEb
         KdoQKtVoMZ4V6yfgB2aye7tzm/TxD+jXRTcMXiGbQiMXrufeQoU2aUtEWRbOS43bD3QM
         ENqlURZEj2MsOHxGLFfR8ZNBk77vbYvoraspH39kcyS7o5NEBYQI14cxwtFtVMCu23xV
         ZvCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354068; x=1797958868;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DxMZE9D6cGlr6sr9Ok6RUvShyx8B47X0dvfO4WJH2UA=;
        b=KSMLI4jNPtpK4OtZ+hxpTXLdjNuQD2nTAYPIOzCpj78ZVS9yWYQEbHeFOsX9agnpQj
         a67KaizuRZvMk8g/u8OgpgYTXOjqJUb1cLcMwy/ZorIwIx1LfIjHfsZGSurEfQeQXhI3
         luZH7KFZbPpvaYQdtN4TYc80+vLcAOvsTaqWM9A7Ebr4kjm6BnUxd+8iiuKesR5CfFgJ
         9WAefqUSbi+mMVlZgBHWdSO26VhG1pyY4u85ViWtp7fK1Nr/vjvFuYyz/q3NEdRH7T5d
         1bzmajsHBVvW4fSb7HosArtkBNTvXZNexOJ688UVTc3uvPIvjWvCgHte45jmQoBqDXnU
         a3jQ==
X-Forwarded-Encrypted: i=1; AL+hErG7x6p9zbAUzB++58vm9orteZWkzT41Th5a9tCk8gRnrh7ujl3H+axF38yw9rLROth9rkB/zRtPL3dYkiWC@vger.kernel.org
X-Gm-Message-State: AB4q+uFgYxXHDl0dewPIHVtski1l/XV+qPgInXApsgQzoFw8LqgX7eym
	ZC3AFk97/aGS6mlHPKUOw2td5aKkTUWxYcZ9ytIAW2qqkU5Ad6Tb8N/5
X-Gm-Gg: AZFdTZeHKpCU1AtOvP6oyUfw2gw1T0u9Rj7c0/eDSD86MBPv/Hm7bqzHHux3vWoM3NQ
	+PWcc2ceDWlHsdX3kp/A6iUgj6VQNzccx0wurcKrvpnKvx8UXefXGZPUizvYnMat0Vp1Pd4Sf3f
	8UQeb+6ZmvpVD1Vn/xezm0lXzJWXkBi7FWM2BkhiEIa3lHBGU9wiIrPDhlnCphr05IL7henuQ1k
	XuVRYBBaOiB4ZXDeItoVC532HC9/e837/IFlTcO9yolsE7W/fx0IzCMrcPa6OtckRbm9r2jarha
	T9NolZ7qz+UQHQYCCbSH3w6pjrTEqR6rc8xKH+q0htLGe/WRpofsdb7MlbBN8rMkKTzFdQTIoLM
	hacGAjy+2dJTrAr4iGtm2nHz8JGDzpzMEYkb13DnQZMR5IIIkqKJRpRZv8bKuRpL+huIc9K8Xln
	T6n+jQywmBfPn00WN2/hmGRdPJFxtb3xcTl5VEby63/LdV9xP5GQsGYcA2eC7JmG79rdhGaGge1
	SFy9WoqV05ChwINcOkllJSXXTIgDYspKjNA8ITe16UVIgdhn1XhvrE4ZGncW6vTbVHBI6b267Ik
	nKmcDQ25D2+TPo8mLCiFvCNJK2fNwelvi7Vt3xYgrXe9UNnqnUFcAP6YfKeebvRJXwcM+mcTOJw
	=
X-Received: by 2002:a17:90b:3b82:b0:3b0:9781:ee8b with SMTP id 98e67ed59e1d1-3b946175751mr110995a91.26.1797354068313;
        Tue, 15 Dec 2026 09:01:08 -0800 (PST)
Received: from localhost.localdomain ([2406:b400:f14:146e:b779:4831:3712:872e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm5128758a91.8.2026.12.15.09.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:01:07 -0800 (PST)
From: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
To: Thinh.Nguyen@synopsys.com
Cc: linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
Subject: [PATCH] usb: dwc3: gadget: clarify event buffer handling
Date: Tue, 15 Dec 2026 22:30:53 +0530
Message-ID: <20261215170053.276787-1-mahendrareddy0435@gmail.com>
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

Document that 4-byte event processing and ring-wrap behaviour.
The current gadget driver does not use Event Data TRBs.

Signed-off-by: Mahendra Reddy Cheemalamarri <mahendrareddy0435@gmail.com>
---
 drivers/usb/dwc3/gadget.c | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index c7d82a2550f5..18c959a20646 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -4671,16 +4671,13 @@ static irqreturn_t dwc3_process_event_buf(struct dwc3_event_buffer *evt)
 		dwc3_process_event_entry(dwc, &event);
 
 		/*
-		 * FIXME we wrap around correctly to the next entry as
-		 * almost all entries are 4 bytes in size. There is one
-		 * entry which has 12 bytes which is a regular entry
-		 * followed by 8 bytes data. ATM I don't know how
-		 * things are organized if we get next to the a
-		 * boundary so I worry about that once we try to handle
-		 * that.
+		 * Gadget events are 4-byte words. This driver does not use
+		 * Event Data TRBs, which produce 12-byte event records.
+		 * dwc3_check_event_buf() handles copying data across the ring
+		 * boundary before this loop processes it.
 		 */
-		evt->lpos = (evt->lpos + 4) % evt->length;
-		left -= 4;
+		evt->lpos = (evt->lpos + sizeof(event.raw)) % evt->length;
+		left -= sizeof(event.raw);
 	}
 
 	evt->count = 0;
-- 
2.47.3

