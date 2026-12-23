Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026644;
	b=o+6s7B34U/OO/aFlP2yqrVhy0m7sxYefVFxC0dbe6YLhvPDDPU0tkd7jkMEjsxg4j5as
	 BY0UqL51dlmMgLSoENW9+xbvnIg+SqJQh1u5PYIXP46Sl+HGR/o0KrKn7KmtqTe0bDvcM
	 IZoS4PPlRcAdxVJgPrwAcg3Y6ZfpbDEXkKxaj1cakBjSL9Lfs+0+39aJCC9LMmYY9aoLG
	 dMgVNDkgP+MRuimfYDUmgq/T3kQl7TTBowIOKlrUTgBvsAoRabMTchb1hSCx0JSFJUnhq
	 SMA8B3NeHiWPyowNPAx4NVMTEWGxbaKTJGbNUT2vLmwLH7xPNLu1WcijkFq2in8hWeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9F9njSnDO94fCgX0N0wlJA+yjipk7vDAEXy2El4pzlg=;
	b=JCLKT5C/Hw5AooMmp2J0HFafgszprfj8DTgZZRmP9jOFRHuwkVtjDA7SqlvmPUENkiyS
	 1W/U2gzFtd6rDAiJJQwxPNu2SY8MPAnnPCTjMHy7LKhFmNXLIVEzMUfQ81fQtzXrBk5C6
	 KbZbVZg7/epn6esY6cMv2/kjVDjE1zBZhgBLoG2yEE5MZGzaM4GA5rWZEnDedmJ1kCAiN
	 QLzHRxM5pqlHXABl6P8cNpdc7BnW8ohyalqiKxDtNx8LeTwo611gwjOYIXH6EFfNztznl
	 XBke/2oKL2Ybi2VY4bWiemxrkgXr0wvzIkAshe8YSx3+gyMxOw+gFXsTcuvQcNL1Apg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sbKoDs/7";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6E45606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6E45606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbKoDs/7
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd84544573so13193275e9.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026642; x=1798631442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9F9njSnDO94fCgX0N0wlJA+yjipk7vDAEXy2El4pzlg=;
        b=sbKoDs/7ZT3fURzg6TamWZfQdXcHzdf31A+TnXe//KI8n+e4dpmFGHwVzvbxLmEJgx
         sF928kHalDGb/3neIWVXmQYWTU+com0sCofXGv9UA7vjrI/6ENAcaOqFJsPM+8HFqrYB
         8OrRqbUW3F+Y2o9mDoVBZc3Xa3x5/fK+2AOk7dJS7FDLfRZ5GdViCKut6PbbBVCKOg7m
         4FDJ2ultCP1e3e68zePkSdojS4l0jzftOwsdasc0fbhtJClDAvxim0/ci+PMNaVDg9ed
         Oy+V6vfIPa3SsSaD8iM13FhgZdWod5TY7taW2Ih0Vo0Hl2ApS6br0cIjt8hMJeM57pD9
         C6aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026642; x=1798631442;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9F9njSnDO94fCgX0N0wlJA+yjipk7vDAEXy2El4pzlg=;
        b=wAczsp72N7Tyg5vmOD7vr/qq6cLsg+SUHRhKTO/T2CDf6plI0mhcD8o6WohK6WVMpt
         R7CKZ1EUXWC7X/sMF9tcF1R6Efcv4CddcYc0oLKpAMqYO1FO/f43XzdwsM9gD86TS/3p
         r3jVWYqF70f3rZa7EMVCsVHaXHOkvSU8klbljbeOTwqWByncNcHa5QZpNUojlKEB4VHP
         O68CT1H7ULTmP1sDsL7sMnxr6z7WqAjZCP7r7XVdvjxb9op9FHjRj/zmcVVZ01KodJaM
         CfyewJyANxTHSg2l4P+yUHbvhTX0q4lNK6c/0kVObD+fgmSVsCX9pXE19E312iRtCbuc
         syTQ==
X-Forwarded-Encrypted: i=1; AL+hErH64VYijAFrYRR/Ej2bG6ULkUY58QjflrC4/ob3ohmzg0t1XZlQCP/GHd6TJjRGpNILoXRxMPTn6S/bp7Mb@vger.kernel.org
X-Gm-Message-State: AB4q+uF7o1pdN6JjV/6UOVwC+nyWLC5Ls45KMN3vEv6xXyf4ztbFpsO/
	B4ZEGWGtqxJlyHuWjiYfjNHqdQMlc3s8Q436p1bnhuhmTHjeTVYC0S9w
X-Gm-Gg: AZFdTZcD0HnGDnf6+y7GjUIXa9vSVQbruvn6dZzUO/EgZ8qi52t+Gwx4YN4kuadwiCD
	czLGZgBAIIkZ5lUNQNKgMemUZBvLohZ9Zl6iX6yFZJlSeEgGGa/H+4qHTk+YaWjPc4tKhWapxC1
	OI9RrTNZrDWFvwpjCHVqdBgeZI8gfZmZmFIcMgZZCVK8oZzTS6O23AHYWxvjQNKQlXfASNk9847
	jMUjx9GPUh8vxdL8xDMj+4DZcVzz25U1NmfrRHQPzUg6/cVS+snLo/LmTtIKa2ELlWvmGmPv3N6
	/1LAA1UxzIEyUqyHrUgliQGTeW3OpEBz/o5NNYWw3AZYKHEIOlxKl4wobi3FDMx84Qp3i9cd31G
	PrQ7IxmnbvgvMGJISYSPvRH11f4YU2haEPkGmp6d3kqDu4mBnUriqhPhVXk/F6znkKRt+SVDHom
	/cOTSXW9t1kHaJ/zCFjcDlV5DXtiX0IWttU/uEiXstS58uNK8UZp1Dd/j0sqvKGxs+ckYX+KNCP
	+7h9B8H39/d4IQv0XtOvELzGTQs4kYxhVgyut+zajs3SIJbt/SfVy3VL0jLd7TeRJlbPP+mtINO
	AL1ETHUjga/k5MiSx/q8Ndwy+0WGvjYMdPdhzE+MiaKJGATyQRGy0pMzWdSyTiRP3fB3D47FXex
	/JKvHm6L9MYP9+JWZt9Ib
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr107800545e9.19.1798026641938;
        Wed, 23 Dec 2026 03:50:41 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm31308267f8f.9.2026.12.23.03.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:50:41 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Mingxuan Guo <gmx472@qq.com>,
	Paul Menzel <pmenzel@molgen.mpg.de>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] usb: typec: ucsi: Do not run connector work during system suspend
Date: Wed, 23 Dec 2026 13:49:26 +0200
Message-ID: <5a0e4c2573230ff1a10f40e195d8f957bfc022ee.1798025836.git.tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <cover.1798025836.git.tvlad744@gmail.com>
References: <cover.1798025836.git.tvlad744@gmail.com>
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

The connector work and the delayed partner tasks can program the Type-C
switches, muxes and retimers. When they are queued right before suspend,
they can run after the I2C controller of such a device was suspended.

Use freezable workqueues for both, so that they finish before the
devices are suspended or wait until all of them have resumed.

ucsi_suspend() then does not have to cancel the connector work. That also
left EVENT_PENDING set if the work was still pending, and the connector
changes after resume were ignored.

The freezer waits 20 seconds for running work, and a UCSI command times
out after 10. If the PPM stops responding, several commands in a row can
now abort suspend, instead of running while the devices are suspended.

Only processes are frozen for a kexec jump and for a restore through the
snapshot device, so there pending connector work can still run while the
devices are suspended.

This needs the previous patch, without it ucsi_unregister_port() cannot
finish while the workqueue is frozen.

Fixes: 7c4a234bd31a ("usb: typec: ucsi: cancel pending work on system suspend")
Cc: stable@vger.kernel.org
Suggested-by: Mingxuan Guo <gmx472@qq.com>
Reported-by: Mingxuan Guo <gmx472@qq.com>
Closes: https://lore.kernel.org/all/tencent_B9D55405BBBDAB9DDC1B3D15FDCC20881C07@qq.com/
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi.c | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi.c b/drivers/usb/typec/ucsi/ucsi.c
index 2164bf854c3b..b6c13e0dc4b9 100644
--- a/drivers/usb/typec/ucsi/ucsi.c
+++ b/drivers/usb/typec/ucsi/ucsi.c
@@ -1603,7 +1603,7 @@ void ucsi_connector_change(struct ucsi *ucsi, u8 num)
 	con = &ucsi->connector[num - 1];
 
 	if (!test_and_set_bit(EVENT_PENDING, &ucsi->flags))
-		schedule_work(&con->work);
+		queue_work(system_freezable_wq, &con->work);
 }
 EXPORT_SYMBOL_GPL(ucsi_connector_change);
 
@@ -1865,7 +1865,7 @@ static int ucsi_register_port(struct ucsi *ucsi, struct ucsi_connector *con)
 	if (!name)
 		return -ENOMEM;
 
-	con->wq = create_singlethread_workqueue(name);
+	con->wq = alloc_ordered_workqueue("%s", WQ_FREEZABLE | WQ_MEM_RECLAIM, name);
 	kfree(name);
 	if (!con->wq)
 		return -ENOMEM;
@@ -2278,21 +2278,14 @@ static void ucsi_resume_work(struct work_struct *work)
 
 int ucsi_suspend(struct ucsi *ucsi)
 {
-	int i;
-
 	/*
 	 * Cancel pending work so it cannot access the firmware after the ACPI
-	 * EC is stopped for suspend; state is re-read on resume.
+	 * EC is stopped for suspend; state is re-read on resume. The connector
+	 * work is on a freezable workqueue.
 	 */
 	cancel_delayed_work_sync(&ucsi->work);
 	cancel_delayed_work_sync(&ucsi->resume_work);
 
-	if (!ucsi->connector)
-		return 0;
-
-	for (i = 0; i < ucsi->cap.num_connectors; i++)
-		cancel_work_sync(&ucsi->connector[i].work);
-
 	return 0;
 }
 EXPORT_SYMBOL_GPL(ucsi_suspend);
-- 
2.43.0

