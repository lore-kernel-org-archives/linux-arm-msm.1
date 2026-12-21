Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834144;
	b=kJ/eI1E1ayEstdFUjQCMaIRUPComsVr7bCQ7zQnoZjt2RXkhcA3iJcyOOrnafSE/WqBY
	 LTgdPwclvDy8ZwZ+ZqfFA43bI3e8rIDMjQCPgk4TOKe+3NIEMiURDnOGrWIDijNsJfG2M
	 lSi+LIFjdZPrDd0EIE3KZjbOmtyxsXT3Kuyaw69oIubvaRHvs75LKSQOdhaBSHuRnBPHE
	 9Qk4pAU77sX1qn+y+6EGAs9UKkyAUgMz6GFPfHxFNzyQ7ngSDwTJZn1en+iKnFgkHhw1N
	 7yaQewsx1rlNAPr5BajVemBIUXLsd3h8bGv0kzqO/DW3w4I2dAgaRaya/NjA7abzwZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=;
	b=Wdjg47IoU0Sa+tIEAIUO1MqGyjzmYzHkor9iB0ilq+ghoY4LELoaA2+FqQjS/YWKT2Q/
	 XQ7Zl5sRRcnN/oiPUa1cVt/fdYH4syVtMNIEyDsDEJk7YsZTsvwp27HDDFpS0bOZ3P/9r
	 ZO4j+glVyiYLTbki4u1dzsSZyplAlYskYlh9HgOsPwohfVOaQfb6Nfg1CgPTT6Mw8RI/z
	 skKp7QhxtYgyN+cyeoaM4NY7dcEI4pST8dJfvyV3RxI3UrLhr06hzqVsrlOCUn3FCm82A
	 1R9RvD2RBXFrT1z97o4tRhlBk7PNYwnLpxW1SPsmXkQcc1g0KpJ6Rjgh8fTLtrA7/tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eY5o/w14";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B36D606A335
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B36D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY5o/w14
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so17354825e9.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834142; x=1798438942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=;
        b=eY5o/w14sP0v+BYp9WxnblK/xq8stjo+iucN3rGsMHrFYkJV/fYXnsiufQO90BJMHq
         2uuOpNXjLAZ1kYzK7JlzS7ujkAMY/eWGT08nWjl1THEcGl8z810nUyoGqgFlpNa5aE2h
         9v7SRScdkN5gLSxvB5ooWYBD2GKfZJYKSHW47Vs9hjMHST6UAhTz1xQkwUHcmbme55/x
         tios4VbmM6xpJLOb/7eT98LorBn7BOTd1dcusuu5mPIbuG2BsXrCVNYjX/TGeFwrIFWt
         zfJ7oyk3/VBx5Of8a/sLv0hytAHq7d9iFZGDrfehUkx2GpZUvbvVwltLNThjq8W+GzDi
         /EaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834142; x=1798438942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6dnhYjfx0uAVg2nTtRgqPEZ0iSp6pROSUGdGQmW9DmY=;
        b=vatjJV7btasqDH6DWJD5iz6AxiWxlJaEFqGeK5y4p+cBYCFEN0qh17fRXmpbyzX0E+
         We0DQ+05IeAIY7afLqx9O1ArGB7DT6tjmBOnEyxt5DbiDoVIBZR1H9h0ZRQFqfkp7tdj
         HV+AWOYsNE2doZb0XD4fGaoQOe0IUBuBV+eQpxNwmcwRTRDe0dfmVxj1EGIaU90aQtbv
         lwzng3tcOWCHHpwfyOviJAfTcdp3YMx0aiH11IdC1BuGgTJi/XW1ZiPq+MKTGH0bY6os
         qfenHKZE8oG1RvKh9eVKr3bptSZ7WAeWQ6QEqow5RigQP9ZvYQzQcfgcT6Az0Bto4K59
         WJ4g==
X-Forwarded-Encrypted: i=1; AL+hErFQkGDkKht5YGs/hfUC1EV6ASgHvRHpG2IJb1T0k/dcC3wwcnj3ZQrwXX0MTssomlHPia2qtWNaxa33ZHwL@vger.kernel.org
X-Gm-Message-State: AB4q+uGIshLBlneXgKgcIRSIDwu7ZnXmJtx0UphHXdY1vjNZBUGgACLt
	66nZkIIT5fC3GB5Ul0RaR5k0CvEnORPL1BLWSQGnVXGjbm2SiYB9l/NR
X-Gm-Gg: AZFdTZe92RipAdmVPYf9QRIVuiQ0JQuFu+jEvuipRDM4y7dpAe+xF3ZzKSEejVuQOfj
	/UhxvOwf142ouDFLRzhgeVMEIoACsoB9A3OewUa842x173j7lQjpRL0KpH0cLnDqd0bEWLHr4Xb
	dKo1/xTU2Y1HLenCf2NDWjEsv8U3sipC4Y3usUfZU9Ci6a1PcavATI9s4A0cPuLkdL6OuwEurd2
	wAfUSIPLCPHfe1x9/19TepWzT3nod8leaSYC8QGn4udRJKtYZ8qYVM+paIrUtfcFtBRb/cDmqQC
	5x8RFAGt0cgeh2wy47ZRplX0i2YKAcuopWNKuvGxaWwSc0e9EbqOenUz3x+qJ37jmN9jHSv0LL5
	/GDayXOAUYRR/H6/GDU5M+eN0T6xjP6gBXmQFfAmnoq+64GZfykhIS0kUp+C8+NA3gJly5S338C
	7vPJWp6S1FSBea9SiSv3ZgoaotcBv980fx/b3IxZTNC+xKkygSEuWsdE1O6/NN1+4f3IUS9/HYC
	yg7W+XxvlJNmSKj1Lp5ENYrycZOak6IR5TDf8kgZmB/KlVrFElsyaH6AkDyLOR6WYouA2FnE3Mw
	K0NWuWEAcFafDAx6NfhNgGwZ1xXogtl9TPRtuC9Rof6k0/EpWWQnIhj0vuzqEvChAIzmlZoCXFD
	MLeJqJRzMLjgiuNh2E1D762OD2n3Omu/dTCErFv3lMzutFDemL4sosn314c00qg==
X-Received: by 2002:a05:600c:3e15:b0:4bd:c0f3:c07d with SMTP id 5b1f17b1804b1-4bdc0f3c2eemr34759115e9.6.1797834142414;
        Sun, 20 Dec 2026 22:22:22 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:22 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2 1/3] nvme-pci: allocate the host memory buffer with NOIO in the reset work
Date: Mon, 21 Dec 2026 06:22:01 +0000
Message-ID: <20261221062203.33513-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
References: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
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

nvme_reset_work() runs with the namespace queues frozen. If
nvme_setup_host_mem() has to allocate the buffer there, it does so with
GFP_KERNEL, and reclaim may start I/O to the controller being reset,
which then waits for the reset work.

Today the buffer is kept over a reset, so this needs the allocation to
have failed earlier. The next patch frees the buffer on hibernation,
which makes the allocation happen on every thaw and restore.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    New in v2. Found by the Sashiko review of v1 2/2.
    Compile tested on linux-next; the 7.3.9 backport ran with patch 2 for
    29 hibernate + restore cycles, a new 64 MiB buffer each time.

 drivers/nvme/host/pci.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 72c95342afeb..353e1acd95d2 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -22,6 +22,7 @@
 #include <linux/nodemask.h>
 #include <linux/once.h>
 #include <linux/pci.h>
+#include <linux/sched/mm.h>
 #include <linux/suspend.h>
 #include <linux/t10-pi.h>
 #include <linux/types.h>
@@ -3646,6 +3647,7 @@ static void nvme_reset_work(struct work_struct *work)
 	struct nvme_dev *dev =
 		container_of(work, struct nvme_dev, ctrl.reset_work);
 	bool was_suspend = !!(dev->ctrl.ctrl_config & NVME_CC_SHN_NORMAL);
+	unsigned int noio_flag;
 	int result;
 
 	if (nvme_ctrl_state(&dev->ctrl) != NVME_CTRL_RESETTING) {
@@ -3692,7 +3694,13 @@ static void nvme_reset_work(struct work_struct *work)
 
 	nvme_dbbuf_dma_alloc(dev);
 
+	/*
+	 * The namespace queues are still frozen: reclaim must not start I/O
+	 * to this controller if the host memory buffer has to be allocated.
+	 */
+	noio_flag = memalloc_noio_save();
 	result = nvme_setup_host_mem(dev);
+	memalloc_noio_restore(noio_flag);
 	if (result < 0)
 		goto out;
 
-- 
2.43.0

