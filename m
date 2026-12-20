Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753306;
	b=2f+glQH8vC6+K08j2QVD1Dgqm508znWDcpSxlZ96fP3n60MsxQkDUpKgo3LBGcXZDl2G
	 WraWR34KLKrD9DRRizcRN3YouEj7ahx0FVxWffKmc4Zt1mVt6J6QtUkc6whjSNH2GqGfn
	 pw5iYDFnOyl2Pqraq1MS4XXasmrfUgpnsCGC+uuSyeuitFwxp7KDXa2FoUoLIqIKD3wqi
	 jQDD6SG1MlJysjyA2VGWPgGj5PFbqvQZkp3lc6hkMROvrncPYnd1LLHQlCJSILnET1kXr
	 SAI/Y230LHeWJSAngyah+IdJ851Usf82AETuCKwsshklWLU2ib7omSWnAp0/Z7fLQiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=;
	b=UXzptW/NhSDiICEHJeekT55bAiumBCri4PXE0UrKpTx/Cqy286RZPD03l2y62MCqsyG9
	 zkjmo77lvrTkUqo3F7xV4eu8yhXXSHEbTPqsX8iQ+qi3wRM7DD4puJI7LK8L6bvUeXES+
	 7wOyE4XIdwZxptypjqKfyi0WUlYLBCQqtpAC5kQeYKKR8k3qi653sUXaHd/YYbujY7eq4
	 TgVKEtsJBDlImAXRy6wCyikUbPGYRlnxuJiCMDRxNesJapnoSpYJwyXxJPQOi7yXQWYDl
	 UcWLDmG1Esmh21ihp1DfoMHQBgbTEtLrOY5jD63c2ueBT7RWBubIFog6xrWu5e4ENtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6yybnKP;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746AD606A325
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 07:55:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 746AD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H6yybnKP
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1372086f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 23:55:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797753305; x=1798358105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=;
        b=H6yybnKPtBDiUAm2nIg5XH8BKOL4/5TF5CU4fIs2jpxe6AjE6IBLIYxvqsYKeE4TuY
         3QNH3HHVGaAAhQ/XO7pq6aAeF4G5iZN69xOjCzByvPxUP/MzKqJ9hi8mexDbRLQ6WXDO
         fWr6uxW5fP+yNGPEjPjy05M+wn/bw0VO4alaQFqJlKo/vnu5ku4cZ3dltMaiECHR0eQy
         pU/QxxnktXb/XVhAyxNWpMUFqRgKvKuidrcGIR9vgNSci0fSk7omIrZWxPQ5/gaW9aSf
         4FJ4qf/JqLbZ7anxB4ciL14eWyXBxwE5sktXOAy8ynoTpNqyOLPVkWKYLD7MOpEIN/Lc
         YbpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797753305; x=1798358105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OyERUUKmNzO+pytxaAZMwKJqzEbj2tUJinW63mHQRd4=;
        b=DvPQyF+u0R0e6V/HN/G1ZeSumekpNEz5wTq2ZsRChYJpJpKali4UjJUq4tX91JC2NS
         FHPpqrwz/sIeE1a1IzDb9AzL9kHTtu3REUAMvFJ643+sBPRQGzzJSPM4/oDUUH44CsOS
         3wdZS0Z1rnRM5KyGdBKRKcUAur9lQzR1IQMHJqeMfLcVuw3tjGd4WMmo/x1MFMaPggNZ
         Yzx4gKzRK0z5SZ1IzwmxeFBzRrpmvWLknbGckt7PxVabocp0bi5hZ/tCCSBfQywnm2BA
         7pDJ9apTc1fGUCzh9I4atOqjLQrla/EJCc0tMzaohR616SstOUZLjJ9UeCxUZPzo7jJD
         h1Kg==
X-Forwarded-Encrypted: i=1; AL+hErFDj3TT0LeJi4oDkADc1OW48H+vB9rgHaLZ7boowLFXOf4isZjZVX0cQM8qTA0fhzFVQ59CI7en2vlbu9Za@vger.kernel.org
X-Gm-Message-State: AB4q+uEmBpQJc7HNxnmLUY1uSz0Hlw9vrMSDMDygHe/tfFNVubaAES8X
	MPZB1jNdkxnZITwEuBfSCidHYBY8LJya/F4VhqQ4i1gw8FlevxheC0Xm
X-Gm-Gg: AZFdTZeraGCpE7gKW6znkZE/nHKxjirJmOl6e9fk92Tn/8Jm0wY9pJIXEPJJbkHYi4z
	Eyw5hyyAYFk0fkMu6ZaF8VsLBrf1dFK37qpcj9RqCHL20QS7wAbdnlfD2E8pkD7OoYqVcbxVRNu
	tZixKB0exmOcdV5vlZJhFPZp2ZJh8YUk924YYEtW3Rs+114honU1AIGhK+TG1Ze3PrZKrphbfwG
	VsItESV++EHHsndHoV4bP7pLggBMKE2PqdVdGaXV115wY0HAuLTGiX3Bd15l4VJUnFW/q0O0lT2
	AaIKqjX/Nl4TpUvE+z2fZ6+njVL75snFGLfOF1Gif6FTS+4L05LtiF365uI4d7fQJjMkcDm6XN8
	SjOQuSJtL/UswkV/2WUOmongVMzXZPngss9pdVm8nUsTW8aYQfwumz7K6DSyKJNB1qH0Xh6QGoz
	WWlgsG4479zDfk9lcWODkYgHAPCJz856k7KRbrMfk1Fm66wPOjvi+5Q73GmklTvUcmU+Wov5YVO
	ooIz0Flng7lLtbZmwjezs2ZueWiO/PH+J6QqH5xQJPANAAEglspFY7QuhAV3+y7OZ4xQECGF0tw
	n5SBWDeTcOPmYSjJrK1h/VcouXEloBaoltXFfbyNdQba1pNN4PjaJP/jjqCIfbTqySGKOyBPt5G
	mBttAX3sBlNwPBnubub881K5Dn13CpB2dtm1WYRK/DmaNWacYq7t7ft4gX3oVKg==
X-Received: by 2002:a05:6000:40ce:b0:4eb:b9bb:6c48 with SMTP id ffacd0b85a97d-4eee3e77722mr6659719f8f.33.1797753304842;
        Sat, 19 Dec 2026 23:55:04 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce81dsm8774143f8f.46.2026.12.19.23.55.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 23:55:04 -0800 (PST)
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
Subject: [PATCH 1/2] nvme-pci: do not shut the controller down before a hibernation restore
Date: Sun, 20 Dec 2026 07:54:34 +0000
Message-ID: <20261220075435.1269722-2-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
References: <20261220075435.1269722-1-ramonjesusmiranda@gmail.com>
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

The boot kernel freezes devices before it jumps to the hibernation
image, and nvme_simple_suspend() requests a normal controller shutdown
there. On a Surface Pro 11 (X1E80100, WD SN740) the platform then reset
itself a few milliseconds later in about one restore out of four, and
the machine cold booted instead of resuming.

Nothing is mounted in the boot kernel, and the image kernel resets the
controller on restore anyway. Only disable the controller in that case.
Freeze and poweroff while creating the image still shut it down.

Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    Why the shutdown notification ends in a platform reset is not
    understood: the PMIC logs a PS_HOLD hard reset with no fault. The same
    shutdown in .freeze while creating the image has not failed.
    
    The drive counts each restore as an unsafe shutdown (SMART
    unsafe_shutdowns +1 per restore). If that is not acceptable I can limit
    this to a quirk.
    
    Tested on a Surface Pro 11, 7.3.9 based kernel, hibernate + restore
    cycles, failure = spontaneous reset during restore:
    - unpatched: 16 of 69
    - shutdown skipped from a kprobe, same boot kernel: 0 of 44
    - an earlier version of this patch (same logic, without the init error
      path): 0 of 29
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 39 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 37 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 72c95342afeb..8279412cdbd5 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4180,6 +4180,26 @@ static void nvme_remove(struct pci_dev *pdev)
 	nvme_uninit_ctrl(&dev->ctrl);
 }
 
+/*
+ * Set between PM_RESTORE_PREPARE and PM_POST_RESTORE, i.e. while the boot
+ * kernel quiesces devices before jumping to the hibernation image.
+ */
+static bool nvme_pm_restoring;
+
+static int nvme_pm_notify(struct notifier_block *nb, unsigned long event,
+			  void *unused)
+{
+	if (event == PM_RESTORE_PREPARE)
+		nvme_pm_restoring = true;
+	else if (event == PM_POST_RESTORE)
+		nvme_pm_restoring = false;
+	return NOTIFY_OK;
+}
+
+static struct notifier_block nvme_pm_nb = {
+	.notifier_call = nvme_pm_notify,
+};
+
 #ifdef CONFIG_PM_SLEEP
 static int nvme_get_power_state(struct nvme_ctrl *ctrl, u32 *ps)
 {
@@ -4296,7 +4316,12 @@ static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
 
-	return nvme_disable_prepare_reset(ndev, true);
+	/*
+	 * Before a restore the controller is handed over to the image kernel
+	 * within milliseconds and nothing is mounted: disable it, but do not
+	 * request a normal shutdown.
+	 */
+	return nvme_disable_prepare_reset(ndev, !nvme_pm_restoring);
 }
 
 static int nvme_simple_resume(struct device *dev)
@@ -4599,17 +4624,27 @@ static struct pci_driver nvme_driver = {
 
 static int __init nvme_init(void)
 {
+	int ret;
+
 	BUILD_BUG_ON(sizeof(struct nvme_create_cq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_create_sq) != 64);
 	BUILD_BUG_ON(sizeof(struct nvme_delete_queue) != 64);
 	BUILD_BUG_ON(IRQ_AFFINITY_MAX_SETS < 2);
 
-	return pci_register_driver(&nvme_driver);
+	ret = register_pm_notifier(&nvme_pm_nb);
+	if (ret)
+		return ret;
+
+	ret = pci_register_driver(&nvme_driver);
+	if (ret)
+		unregister_pm_notifier(&nvme_pm_nb);
+	return ret;
 }
 
 static void __exit nvme_exit(void)
 {
 	pci_unregister_driver(&nvme_driver);
+	unregister_pm_notifier(&nvme_pm_nb);
 	flush_workqueue(nvme_wq);
 	kfree(nvme_pci_quirk_list);
 }
-- 
2.43.0

