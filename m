Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834146;
	b=KwMUoANt4Lk6zsklob/ydsUA0ZAH3mqUs7a0jD4wQYA7QwUJfTlPGIRMHUYlhAkAHAdm
	 SjV89zkQ0IaHxE6mcDBDwL730AkQEKO8OlHgEwz0wOfzkHlT02tgeraEwFiXrIAiVBgS8
	 PZQnP9pOmsRLvyxfHdbcMKXMWPHryo872Zb0DU/gdSw0XHvq5Nb55tC1kyz9+rm+pvX13
	 iI0k8a/xY+BX/0VfkEk80/bKjDrpWLIHb0NE0U3pgvVr7CfHDcwH5dEE9CTCx11y/GIvj
	 CnGv8rNhO+6rhPTvrQv5GIFwvWIj81tPS65+8r/X6TVaK9c9kNy6KV/aA/nWcoIdQYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=;
	b=HJgYHnyOgD0Rxzd7yt5hk0EOITKK+0OOZOhprCmdHqxOXBpo8xdJSIWb+V2RJFEB55zC
	 9rYD7gKRm8ZmpzV1HIcN+pdQ0xUm0K9F3vyhuVC3ivheLvoWmbDEnzDcP6jN23eAthRym
	 7L1VHmcOQeuRltFhDAskXwvslm/9kKTHBSed8rPkwVvvEQKiAAhiQmamoWkvviTXQ1I1t
	 iAlgbYarsozzKPBU2YlDGcOAcMJEbj67+eXTaY8cgDDbben/PFT08+9BBbb9a6RpVIAtA
	 B/kAsFbRVBSvzOl3PKfyjoiqgw/t1Ab+Nf0PqW20ZYe88UpgcqVG9tHpu4EGZoXvNfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvHq3adm;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11383606A33F
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11383606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvHq3adm
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so33770075e9.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834144; x=1798438944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=;
        b=bvHq3adm1wKcentLctUTmabun3voCLGbWmzbPyGxTaHV/OuUiK8uPentV3xhHJCts5
         XjNlhV8rzroPT0lmqzxf4TBcWecgsG77BYlp2tdwvMgMdOQm55g+Qg1jWaowdJIboFGB
         IzvvDMQYyrO1E01bBYIOhwLtPkwqkgfQuC6KuWXjdi7DtVICSiHpVVTiEUy7nEydWSei
         RCU2P1rziWzGjCLx5TAZ9a4F7maAiKKB6PNz1tEKekM0o4EwWvxVsTx+TiDcw78Kfiwf
         Cp1XjKgrlhwC4xmZcMuhCc2jz+nY0+w4BwPbjhT/2fxFNaJI13qaZvL/wvx0nAv6wIVC
         5IkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834144; x=1798438944;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rx6f1nEJiQi/GCeyp/c3iTuefKOQJPk5y/V9NVINJ4A=;
        b=FZeiAWCg5q5s8sXy64V2j699DS2KY+HqIwh4NbIqN9Imu45eEJ7lk3YYp4Dh0xbJBG
         SEtqtslpiF5ZHTpj7Nr6aLaK2AJOsP/IABIwWDl59Jdz/RQPPqPR3EKMgRXq9QfcZ6D7
         mAJff2pLamQZQ0JlVwuVSBgY9RymR0cLwmcB4GpwPLoMT28Puzj6aNAWZO+fbA5+kuQI
         tTazJIFXwTIUk6esZ/pdGtcanscDsYVl5KSH9gsaTydReIqqwqpfseaHQw7kAMJtW0S1
         cNUJeylh09ED1R5mqd2exiNe6gusVzkgPabwc6Xn06L0BlvnXm+0SJl2kcW62HbRITxf
         7QBQ==
X-Forwarded-Encrypted: i=1; AL+hErG/8FTC2u9r8u0iMkjVsm23348J9FlwOqyGWNXwQC3JOWoc2sCsJ/HLAtM4lij/Yr44lJomblpgLwokI37S@vger.kernel.org
X-Gm-Message-State: AB4q+uHhQIYJ2Lo/bJ73OcBmp4njaU1bU0swJbvv8a1nhfnVwZYB0QJ1
	LMHQ8jpYmu7TCS49fYypbuURiTWLtQIE3NI2SOF/3uMoQq/pns0/izDl
X-Gm-Gg: AZFdTZcpMPkJeVgBeh2di1Sn9XWIdBUa9EPe4LP3DZuS6etwiPmaej8Kx+eHReXb9lV
	URimOzHXOUaRazZXIuQceCnZJUknBF4irPgkc7ww5xckI9tVL3FWPveaH+1BXfLG0ZeM6DCOwXp
	sdUlxrtFnq1XUCqxPMjGDTvmZuxGKdJzfGwpmfzXl8xHW5bbA11Kxz4WJwqOritfmyrU4sXJMMD
	IajXoERDAYTbWhhJlVOssZc+J/GQc8+tB0v3t3FsKZcN3C6rmMfoLPxfPtX5maC4fRRkiHE4WEi
	WoGNCW/fTBSQ2zHbJTboSTt0PWWH3LWlbMJ3Zatgv8SuNJanN+VmoYwZmqpiuhqYNiq8N+zsiKN
	eTchjNysWbvCt6+hyRW32hs1FWa4El4aMuYvCGIFBCysLRNEeOYQa+xmpO7Omj+S99OyAXj2lNZ
	tNY3vp9UgwsaGUNyQq1GqNgUMxNq4hpCXv9RWFBZXkfLvHWtjfXMakaImAXlbbV5RPE7ky3HC0T
	Cum3MCxKayvT/s8PE5X3r3NjCweEGxE9KwekrTRv6JCi1iNCD8n2PI0QPsu6FRrJEBc/aZIu+7q
	YQ2ZLb8W1kGaW2wlUMKAaRKa+nJheRNkiI1a8FHowZ0IeFBGzpHiZekJQUWZQtYQmZ4v4FZ3VmW
	VSk76fJwuu5hKpR1vG1VSe7PB/OnsExH7c7z3U93Qz1xmXugh2YZJibjRzou9AtwAqbEavomfn3
	UqYBTex4M=
X-Received: by 2002:a05:600c:3111:b0:4bd:a39f:2316 with SMTP id 5b1f17b1804b1-4bdb25528famr103543885e9.12.1797834144324;
        Sun, 20 Dec 2026 22:22:24 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:24 -0800 (PST)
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
Subject: [PATCH v2 2/3] nvme-pci: free the host memory buffer on hibernation
Date: Mon, 21 Dec 2026 06:22:02 +0000
Message-ID: <20261221062203.33513-3-ramonjesusmiranda@gmail.com>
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

The host memory buffer stays allocated over freeze and poweroff, so its
descriptors and contents are saved in the hibernation image. After
restore, nvme_setup_host_mem() finds the buffer and enables it with
NVME_HOST_MEM_RETURN, which tells the controller that the contents are
unchanged. They are not: the pages hold what they held at snapshot
time, while the controller kept using the buffer to write the image
and then used the boot kernel's buffer.

Free the buffer in nvme_simple_suspend() once the controller is
disabled, as nvme_remove() does. A new one is allocated on thaw and
restore and enabled without Memory Return.

Fixes: 87ad72a59a38 ("nvme-pci: implement host memory buffer support")
Written with the help of an AI coding assistant (Claude).

Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---

Notes:
    v2, after the Sashiko review:
    - free the buffer after the controller is disabled and without a Set
      Features command: no race with a running reset, no command on a
      quiesced admin queue, no stale buffer left if the command fails
    - Fixes tag
    
    Found by reading the code. I have not reproduced a failure caused by
    the stale buffer, and there is no A/B test.
    
    Tested as a 7.3.9 backport on a Surface Pro 11 (WD SN740, DRAM-less,
    64 MiB HMB, IOMMU, one segment): 29 hibernate + restore cycles, a new
    buffer after every restore, no nvme errors, SMART media_errors 0.
    Not tested without an IOMMU (multi-chunk allocation).
    Compile tested only on linux-next.

 drivers/nvme/host/pci.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 353e1acd95d2..3fb4fe7a59db 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -4303,8 +4303,23 @@ static int nvme_suspend(struct device *dev)
 static int nvme_simple_suspend(struct device *dev)
 {
 	struct nvme_dev *ndev = pci_get_drvdata(to_pci_dev(dev));
+	int ret;
+
+	ret = nvme_disable_prepare_reset(ndev, true);
+	if (ret)
+		return ret;
 
-	return nvme_disable_prepare_reset(ndev, true);
+	/*
+	 * Free the host memory buffer, which the disabled controller no
+	 * longer uses. Otherwise it is saved in the hibernation image and
+	 * nvme_setup_host_mem() re-enables it after restore with
+	 * NVME_HOST_MEM_RETURN, although its contents are those of snapshot
+	 * time and the controller has used it, and the boot kernel's buffer,
+	 * since then.
+	 */
+	nvme_free_host_mem(ndev);
+	ndev->hmb = false;
+	return 0;
 }
 
 static int nvme_simple_resume(struct device *dev)
-- 
2.43.0

