Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816232;
	b=AD6Po8SPCzfn4ZiG6qD3Hu0tkO/4Vh/CrlZ4ZK2Ksnu5fE4v1O07nx0NHGI/oQEFf59I
	 Tghxai2RsAE3bKqXvoRv6UGLAgDnw1mYTbWjEKMaM4Qy7dXgzI/wCWkQoRD9FxSfchG7j
	 diZj1S8l4ZO57ZaHUNX/yDfRxM+deS4H23HIqALSkgLFKQsx/X60S0Oi89YqCgdpiyy8q
	 N65RLRYLgsUv0GLlVJ/g2JbNiNmmRKFZEnteJlooepFb3LbFdpj70+qlf3dn20n+ATh66
	 PDzS1PURvsMTjW3M4eMwksR4ryMhyjcHt5xQdUcyJuOq4dSKHhGr4IHvGijBj2bnH3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eUpDLVkXoLLwPdZOzdL0tXwNX44czrL63TtIkpbPtKo=;
	b=js74YCY7L6Iq3Y26Q6+omQoWURRPPH+sDf3Sr3HQFTvws+HMGDTZG1BzxRIkERl6MeOF
	 O3okpgm7dmXX7eTQO4vIzMY5JDkK4h9p+HvkZ3dVJ1xmrroUPpNTK6MyhI0hRXO3wZzT4
	 AnHQVAtkzAn07j9z/g3yHkTsTbAXw3dfPDvQeXhCIJjvzvc5Qw2nZWZ09qOFlP3q4iqo2
	 T1CbEeE6KcXSZNrLFRn95hJE52dkpHobYBDMCNJ5rvIJAprtmNrLQc/fJnt12Nv9HJhxp
	 AwiD43jlbxNINhm++FvdzWUuiE9ShCV+aSgjlnZt//Ryv7Tp7PBjld5hpSil438JOgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY4raAsE;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC37F606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC37F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY4raAsE
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921d253bb28so36168666d6.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 17:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816231; x=1798421031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eUpDLVkXoLLwPdZOzdL0tXwNX44czrL63TtIkpbPtKo=;
        b=lY4raAsE4NSLJdGAU6c79MmEBpQplnx1f/yOkl/rcPZVlCzhNKebcWGykydyuJwlXD
         2C8kJg5SIvlyJNvm5V0P0IJ3PEBQu1JdrXXCWQ14X8BU9puxKGS6KJq1tFSU7nd9pFyr
         lg1CIYF3eDc9Gm9hbSEDhVLgYA8WBIp4DtaMqPx5yOn0YweP6NQX4KN9Stp1d0zNGAcu
         zMixeyNFwS/tSYxw5+b1EZbZh9W38fLCYWn22OnRTMGSQozr72ypvcPWvX8zE7+FWAmN
         KUZk+ni8vjQUTC0Def3obL5+9252fM8N2x0xQcmbofNU6blTBRAodL3u1y//R7I2B5gk
         MVTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816231; x=1798421031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eUpDLVkXoLLwPdZOzdL0tXwNX44czrL63TtIkpbPtKo=;
        b=NMQdogC2IZULIt5vIRQoXAy/GijMIA6epwFQ98KwJGdc3eNIETbbONrk2yluYcr3xG
         0sK/8Ytouyti073ESTVzr6R6lV0h7BfB6ajN8J6JsutYDOEkK6brc8SCHkMirwdhd1tE
         svXYVDDg19dXcZ1y6CWsz5LYCQ0VRfsa4D0ijUY24YFfVXJRuKMgj7KZHj2eLP/Ssaya
         kPVdDe6UCWbW+VSZkcPld4tGUTAJ7aq6nd6YFhtoHI/pAN8c1cJeAWf4tTCJZSFNKnA9
         WOP16IzvXaUx0iYSSXkPQ8sLP+Zen11lp7GlUvMCQiWppedj7KkK2bseV/GTf2yDiNwC
         ogrw==
X-Gm-Message-State: AB4q+uELpc7d8FhG3+XP/hKl2PfpFSUq0ISExywrkDXM+QxRh+G/bl7U
	nm2dRFTfrpab1nB5SQDWZNtoF66C5WYAJIvgyzpN5zTZbrYtxvRJWvNLdQoZcA==
X-Gm-Gg: AZFdTZd37brYMIRpNqsuOi1oyBE9drOoLNLHH5+HxRDS2WG90gWXah+NBRIwYGA9OvI
	Hmv5udZ1ll+rcH2j0t6K7eSD5lxIlsIa3HxqIjG7nzrsRzpdvfKxGO0/x9hrFGqAC73HkIpBEAd
	dF6s7q8DnVJ/c02SFVM5g+Akf5kyf3aHSlI2VZ4y/77We3eZgvVE03XeuiRP5TRkgDb1vmqMyRP
	RfZNIYXHGmtwac1CdOCJEeulpBTHfdWn6T7E0U7z93a2kA4H9ewYPWQ+ynM6VQGcCYvbJ1kR4uy
	47T5gugPEZS9i/qf17MeUEj7GnMscMlePx8RBk+CuVLOr0bpvgB7HwZuaaKhzNYn0msfIa5Ep5r
	ODdsRMhbCN2py1YPyHiCBRIIpY/CScPi/7BQ5l7FlsgCiAlUDugd/7T3V0qpoy7k+t3G7Y5EgIu
	6OABt3ZC0uIBBt89ajbM2EtCFyc5RNc3t3l4UfIEmbm3Msf9y7cLC6FfAVHgRbbBCPtviG/uaM1
	wnV+N9x0Dx1Tih39MPf1I9PDaxU4zf8tfYJ1YElunCQceiHSueH6ozOeyOYF+0+8rZp8IAOIyd0
	J9jNXtGulkxUD6A34Yk4uClZbGCDzj6TP3LMYv7KHEAvxTU3dYAwJHyFr2oZJdHpyQ3Vg7vUKE+
	afhNdoIudwCGF2CPDnrIyjR/5xS5sNQ==
X-Received: by 2002:a05:6214:8627:b0:921:7f60:d54f with SMTP id 6a1803df08f44-9246eb9f4a6mr105459756d6.25.1797816230980;
        Sun, 20 Dec 2026 17:23:50 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:50 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 3/5] slimbus: qcom-ngd-ctrl: Disable the interrupt before removing the NGD
Date: Mon, 21 Dec 2026 01:23:35 +0000
Message-ID: <20261221012340.24138-4-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221012340.24138-1-gyf161023@gmail.com>
References: <20261221012340.24138-1-gyf161023@gmail.com>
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

The controller interrupt is a devm resource of the controller device,
so it is only freed after qcom_slim_ngd_ctrl_remove() has removed the
NGD device and thereby freed ctrl->ngd. qcom_slim_ngd_interrupt()
dereferences ctrl->ngd first thing, so an interrupt in this window
causes a NULL pointer dereference.

Disable the interrupt before removing the NGD device.

Found by static analysis.

Fixes: 917809e2280b ("slimbus: ngd: Add qcom SLIMBus NGD driver")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Based on linux-next.
Compile-tested only.

 drivers/slimbus/qcom-ngd-ctrl.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index 1f07d49bd..e34db60d4 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -157,6 +157,7 @@ struct qcom_slim_ngd_ctrl {
 	struct qcom_slim_ngd *ngd;
 	struct device *dev;
 	void __iomem *base;
+	int irq;
 	struct dma_chan *dma_rx_channel;
 	struct dma_chan	*dma_tx_channel;
 	struct qcom_slim_ngd_dma_desc rx_desc[QCOM_SLIM_NGD_DESC_NUM];
@@ -1695,6 +1696,7 @@ static int qcom_slim_ngd_ctrl_probe(struct platform_device *pdev)
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
 		return irq;
+	ctrl->irq = irq;
 
 	ret = devm_request_irq(dev, irq, qcom_slim_ngd_interrupt,
 			       IRQF_TRIGGER_HIGH | IRQF_NO_AUTOEN,
@@ -1779,6 +1781,8 @@ static void qcom_slim_ngd_ctrl_remove(struct platform_device *pdev)
 	qcom_unregister_ssr_notifier(ctrl->notifier, &ctrl->nb);
 	cancel_work_sync(&ctrl->ngd_up_work);
 
+	/* The interrupt handler dereferences ctrl->ngd */
+	disable_irq(ctrl->irq);
 	qcom_slim_ngd_unregister(ctrl);
 
 	destroy_workqueue(ctrl->mwq);
-- 
2.34.1

