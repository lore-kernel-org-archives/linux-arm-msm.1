Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797066864;
	b=bLRTHX0GPWIEbtq9shr7gglVD4Lf/qZXmheO/AdJLxTm3fYiz4/a7KvSBkD5K5kD4ScE
	 QC80aC1MlGCZTQCYyvL/ZDkVwHXonCkTN29Y1cGtjP2m3theSBNqT6UsaovDoDk0Z97Sw
	 Z7ayA3rmTqhF/f+PDUbQn19JlJvgZXAX2ifFBZT4sR3EFiAMNErk9izPQ3BdDl/EBcyyW
	 SjnFkT8xgRBB8A5QWq4Cpzv8mYhKyv06ASGv/vvJD78MjCsU6pVcdfMpLQNCyYqbFZSHC
	 +pHnD9SHCUS8CXC2gUUWIgeghZSCBdUly5UbQJJHQZC8jH2S+h+ma+641/qWEgN6wEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797066864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wUlYs2i9/ZzN8cIdgPgKWXAFqCm7WM8YWyoZDCW4AFE=;
	b=1cVj/PD/FfBZ+Sbb9Vzn0Ct6bdTX2c3ktUOcYuIevAyg9oU339Bg2p0hQ8PCvOm/pNEH
	 UssXILPVgqUTHkNiiHCpOkahD2sIYvBmpu95iPhflwJ/DnK2oKG1fBlrzZ+JRCJ+mEXeX
	 e04wC9PdmeLpoirna/MouKAtbchM7u6j6BCfBhqhnG7PvlYyYYPNDNZlRNlM/dqYae3TJ
	 OL6a9UflLfY1Hw9YciKmHV/iHOjPtpesa4/TAEGR0hAPx6okZsoa7PYlmz+Xg8qY4tJNX
	 GV/kZi1hBxdPfjVRO/dlM4bM+9yUSVKyTcijAdQxY+1syCr47o/oPN9OtVtwcuUSXhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3TW5mU;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3625B606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 09:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3625B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3TW5mU
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1040815f8f.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 01:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797066862; x=1797671662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wUlYs2i9/ZzN8cIdgPgKWXAFqCm7WM8YWyoZDCW4AFE=;
        b=Yk3TW5mUN7CenQNy0CyRd790xZSpGIosdHULTvuLxgUe1V04VRN17rxB3g4xhRFAFL
         9SnGciJepwXI//Fc+AtaMhQG/gtnh8J+p1DtvpsYbS5MtdzQqlyB1F+eRcO6qL/eAvm4
         NiIsN0Lty2OFKOHNo7WYkG46tgv1qexOLjSyog5UT0WUcn0vOPAnKQk6tdoxHrnNPMKZ
         fmuULPg6DjssKLOrTLRJy2oMkRm3SR9spzXE2Wd4/bJJGCHaH1DeTEn9lHuWSYxKR869
         S3cxPf+xORi5ewtL+Avpc/qBg1R8H7G5obQ9HzlWSnxYo2OTWlWGTmnAk39TyaSm6Lff
         x4MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797066862; x=1797671662;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wUlYs2i9/ZzN8cIdgPgKWXAFqCm7WM8YWyoZDCW4AFE=;
        b=EEn3y7BD3NgdKba+DG0e/ik53/+TN9v78tibdxgR82IkFGy+8Q33bcoxi4y2tFykzb
         61zyEW7dHH2NS1nbQXhQUKqJ6FJZzALMYFeDnDdkcIbi3yya9MWOmZYmhFmxnQfJ4isx
         vtPawMrpwPJxCzn2Zd1I9eGTmUNEXwXFX6ddXTx1z7klWnuC8NLfpaYRXG8LEB2u5yPt
         X8sE2qCJvcV8wXT7RvrJS51w38p5IM2FoBUYHJ6RcYMEuw7bnPxeWOFOKewu93lvsYrT
         vglFFOfkL4kb9uWPGA2SPRobGsHOR4WHYravpiD2ZtHOlvle7L02FNnn9uzZQqhT2CI/
         7nwg==
X-Forwarded-Encrypted: i=1; AL+hErG1PdzrWfzxl9Z60y0OXgK+KXUKwSeY9e9XNAkeBcWXFhkSbZYgMBFlqq86qdhu5qARhNOAQXSDM1R7WBf1@vger.kernel.org
X-Gm-Message-State: AB4q+uEqXjc5wrJURSNbtMsJd0kn6TuuqwXuIJufUCES6SmM4pXn6NDn
	EYYSmmMIgfeDd8xX82Fn/l1oJQqhcYq2fXNbdN/wsMlOkt5M9GZOO0+z
X-Gm-Gg: AZFdTZd1Th7McwxzVIxYqSwQdnfL1q37BKBsjbiSjJtgsm3jra3UHUMkmt/IXa36C2M
	IhRJR1fndJiCIUUJq6QOqrFk6msAsZNrbd57EVMwwIpCeL0HiqkODRTjgSl8J/eDYeQ8swAxnl8
	c7BcKiH0cBENIYNd/6LP137EekNxdRnhtGSPnpCMFRQnyu+LY5mq9qupn4ZQOcwZnYfGpzs8syZ
	SFxgPV1oe9eT13cmatHtUqft3ZczEKjTIzquIpnECtc82Ou6fzVDF9AnwLlQ/pFHFCkPHogTuas
	2vdXZjN4faLCkz3cprHzx/KBaW7jQOW/QQgAao5R/ZYXakXhiBHxYNXw1UXOSXRRXGFGxSvkkYQ
	upTz6oRP7FA5qvSNNw4f9H9porcbAO1G15lwyv2l0MootsqoMYKxIJpzIglbWaDhzhvUO90ThWm
	vpF6k5usDdO/DJ4RGVy3/jMCZwXje+3GMm/i+/0oQy8kj3XmWfuFDoqgW9KY79A35ZhPVpK+rJL
	TH82XUAhVFLHM2uQ0ph6ErqHc8dY8ZcR/7O1Hd2kj7gOS22Dv9WusRayE46tB3yR2h/avlZ5Ngo
	1lppSFWw1IpLw/o8M5+qA0NWiS2d/lNvzVQaKe2KHBRnLg4kOtEKsx/YZ1oUWM8I9RRqCfo/FVv
	lF5PdCW8gs+e3W29YZHFLeZ6c+6rxSUvrU8xRifgjmdk=
X-Received: by 2002:a05:6000:2997:20b0:487:27f9:840 with SMTP id ffacd0b85a97d-4e4e7333534mr1500062f8f.53.1797066862367;
        Sat, 12 Dec 2026 01:14:22 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33c7c4198sm10550341f8f.0.2026.12.12.01.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:14:22 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH] usb: typec: mux: ps883x: Clear the connection status after power-up
Date: Sat, 12 Dec 2026 09:14:05 +0000
Message-ID: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Since the retimer is powered off while nothing is connected, it gets its
final configuration right after power-up. On a Surface Pro 11, a USB 3
device plugged in with the reversed orientation is then not detected at
all. The normal orientation works.

Write a disconnected state and wait 10 ms before the real configuration.

sweatshopking reported the problem on the same machine and proposed a
similar fix.

Written with the help of an AI coding assistant (Claude).

Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Tested on a Surface Pro 11 (X1E80100), 7.3.8 based kernel, USB 3 SSD
    at 10 Gbps, with the delay as a module parameter:
    - reversed, port 1: 0/3 without the change; 5/5 with 100 ms, 1/1 with
      10 ms, 1/1 with 1 ms
    - reversed, port 0: 0/1 without, 1/1 with
    - normal orientation: works with and without
    Port 0 in the normal orientation fails with and without it (-71 on
    address), a separate problem. Not tested on a kernel before b38fa168a848.

 drivers/usb/typec/mux/ps883x.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 66072a08d3bd..088d0b5f371c 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -178,6 +178,7 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 			    int cfg1, int cfg2, bool reset)
 {
 	struct device *dev = &retimer->client->dev;
+	unsigned int reg;
 	int ret;
 
 	if (reset) {
@@ -195,6 +196,21 @@ static int ps883x_configure(struct ps883x_retimer *retimer, int cfg0,
 		msleep(60);
 
 		retimer->in_reset = false;
+
+		/*
+		 * Start from a disconnected state. Without it, a USB 3
+		 * device plugged in with the reversed orientation is not
+		 * detected.
+		 */
+		for (reg = REG_USB_PORT_CONN_STATUS_0; reg <= REG_USB_PORT_CONN_STATUS_2; reg++) {
+			ret = regmap_write(retimer->regmap, reg, 0);
+			if (ret) {
+				dev_err(dev, "failed to clear conn_status_%u: %d\n", reg, ret);
+				return ret;
+			}
+		}
+
+		fsleep(10000);
 	}
 
 	ret = regmap_write(retimer->regmap, REG_USB_PORT_CONN_STATUS_0, cfg0);
-- 
2.43.0

