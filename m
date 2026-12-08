Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743376;
	b=o0lDatiqxGruaz4tj1t0XaBzX1e0r7OckXfGctyE8m1Uupcfa+okonRz9041CyC0e2I7
	 xwRK0Li1WMK0eE3X0a/qAaywfm1aIPNTrgW1AfVuM8JUiauz2k8kLxdXSTzeUituHQ28z
	 jrS3sSPFQAoM1deSmcR/jMIkNGFJNaoiG76vkYQyxm59UYQyN7b6/TetK2xBoPBC2polh
	 El8LNe+3hvJow5XYDSedykjnhOl7Coa3EbchzlnxE4bnWneLtT884op7UVmsxQS/6Tkg2
	 oIKBEQzYxTtQNXtrvxd2WiqUkT39ErJ6xn+TD4s7PM9t5sMiQDl/Blit8VXw8f/MNQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mV9kbe7hbe42+tMNS93O+Nyy8sxE6ZJN2AJpFwlm0Iw=;
	b=AAxO1uoYAD+LkWdMMWlrMH13lre35sF5KPkLLGxTIZRi/UF3j7aoAU3PWPfoRyir9tGm
	 4j8FzlOFJxMneZAz6fmeu6DEr6u1je4UaZS9IngkVM7qOF641IjaWuiisKgn/2G00qgbd
	 F5bzQl5tQI7EOHYyIe7VmpJ9RJ6qSxL7f6Kf6yIOD34E3/6BKfbBHRw/ScAkzIFJW+qMD
	 poQw5POiUqKaH62CCc7o5cwyAp6FktWo6r9wJestJbC/A52XFWDXZ+VUS08yhyzhpwCHC
	 6y4Z9xez6oj7yGDDpzFdE6OIOighl8/Mazoj9rfp/Gw3EOzRf5aKxGTu9KfPOlhsbDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ3YCXcl;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 939F4606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 15:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 939F4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ3YCXcl
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so557771b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 07:22:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743376; x=1797348176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mV9kbe7hbe42+tMNS93O+Nyy8sxE6ZJN2AJpFwlm0Iw=;
        b=HQ3YCXcllmKlg3HHKCXHnQIREjqTTriYwLnS4cndQwP9qOus4U6ML0t10rzeVX189e
         6VTYNktaREQ+y9T+eGyqmzBZAH3rQjVJgYVBxeUfv14/yiFLkGWVQ39VSYgIaTNBSzSZ
         9V3QMxkkz3J0ntaHLHURfuv03KY8vN3h9qG3cOn3VczspL18G9Qxz98iy+puqccW2TLl
         Meg241MYjDvme8YPUUh8C60faInJDHfEfxMJ8xpWjvFHeSExkt/XmNR4ECIo0FmBest5
         45je2tLtNEjE0tpG3yZewgsAlyk/5JhuUtasdC5WOPQKnphT9bOOTwc4LubLZ25eIbbA
         GJoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743376; x=1797348176;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mV9kbe7hbe42+tMNS93O+Nyy8sxE6ZJN2AJpFwlm0Iw=;
        b=TLEXEqVPYEvnJV9XgrYiFQAL9ZHHsqJZq8FhqUuM09ZFNGKAhq2fj+Heh9FfIH6qSh
         vUPZ1eHWHFE713K8CI0IkysQpLDCweKO4aXrLqa6EKHARA4Ye7Z/Eziwjn71vBhs9jqP
         rOGda2IAQX+LbWRMNi62aeCYxxOOvDfc5E/VrRAcL9gpF4s+rwJO7riNpEyVGHnrFp2C
         SFfL+9GFC4Qzd1d/jTw3cSfmQXfdjHw7DMU6fyKra3pxVwI24CqUXwWpI3c2MQ1lcjK7
         avwT/kxoXmt7zydn4fE6f8IK8VBq76GvY+KzHFSJE9kEJwpd0HZplqic62KN20I/Hoyr
         PToQ==
X-Forwarded-Encrypted: i=1; AL+hErH268Gmor+pUNkF+OjoSoZyssJRdWIbI8nAUSX7dqwsipvw5BUHuMJbcyb/HNTygpFrKd9Uuv2YbEvP05ip@vger.kernel.org
X-Gm-Message-State: AB4q+uEBCj8EbeTApu0+vEI+EGiJsCCaJLch2/SGo4Ikky0TkSufNnbk
	j6UvG2jXkOgDmDMKrvwd0SXVkEJ654IZgaQ5drjZuO9hVFW2s+/oedDbUAiD0Q==
X-Gm-Gg: AZFdTZeRfJfOVdM+s8Ko5p/SNq8Ye5UAUOCNg15llAH/rETAgqRL625ChNve92q48ea
	zQO16q/CxXfO3PFoc+UcsVjgw+BXlXkdNYJARWPnY8IuXaZTRb99QKRmkvOCwRcAkJF06vG1f0g
	1bovniClSsG0g2qbkd4SlYLw+BDxKUoseXCsAVIXbtSAf/1JThfsFTqatn18gPRwGijmQMhSIYb
	Owr1ljmNkAwHFMd54RpfthL+M62vt7eIHCMaBpxAvRKUR7Y1eNhhxH/QeTqJF9Nc/erMFVM/kEs
	BvvB5fwf3wXnI/FhjRXYLwAfNfUk9k24i3aJLD/ltUE55PbiYMKwnqixps/dad4kQ96ichFtoJc
	WrpHRVUfDs1PoKo2FhYU5zLDyp3XSxV/ZmEImFNVLTm3AWIvSOGESpRTUa3xLAaGfTF3y7L0Vyc
	auqvhdy81D6vpP5akUf6HE6JW0SMOYff6Ds5t+PPKO/zwJd8Xs76zVyJB0MhjI1G1XK4gSbyYjQ
	zqlEzYAyYtSBFQVTETT0AXMEc28Ka5uN0NsAYd3jZS1M9JeKtZka89MWhiRiqFcHVzELcB8UafQ
	djpW/BuaUinJpx6aDRC3QBqN5KmeGhLLeW4GMF0GYfNWagriKDsU8g==
X-Received: by 2002:a17:90b:4ece:b0:3ab:9c73:12e with SMTP id 98e67ed59e1d1-3b5e05678camr13007366a91.6.1796743375795;
        Tue, 08 Dec 2026 07:22:55 -0800 (PST)
Received: from cryptic.lan ([2001:569:7077:be00:9ec1:8c50:6c3c:d1d2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84f821229sm2396735a91.2.2026.12.08.07.22.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:22:55 -0800 (PST)
From: Allen Pais <allen.lkml@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Allen Pais <allen.lkml@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Arnd Bergmann <arnd@arndb.de>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Frank Li <Frank.Li@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Miaoqian Lin <linmq006@gmail.com>,
	Aniket Randive <aniket.randive@oss.qualcomm.com>,
	Icenowy Zheng <zhengxingda@iscas.ac.cn>,
	Vsevolod Nevorotov <sevanevorotov29@gmail.com>,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v5 29/30] dmaengine: qcom-gpi: defer callbacks via vchan
Date: Tue,  8 Dec 2026 07:19:46 -0800
Message-ID: <f3b6a62918a0ceebf29ac0fb33ed2356134407c4.1796741956.git.allen.lkml@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796741955.git.allen.lkml@gmail.com>
References: <cover.1796741955.git.allen.lkml@gmail.com>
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

Complete descriptors through virt-dma instead of invoking callbacks
directly from event processing. This preserves the transfer result for
the shared vchan BH, which invokes the callback and frees the
descriptor.

Because callbacks are now deferred, synchronize the vchan before the
channel ring is freed in gpi_free_chan_resources(), so a late callback
cannot observe a torn-down ring, and provide a device_synchronize()
callback so dmaengine_terminate_sync() waits for pending callbacks.

Signed-off-by: Allen Pais <allen.lkml@gmail.com>
---
 drivers/dma/qcom/gpi.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/drivers/dma/qcom/gpi.c b/drivers/dma/qcom/gpi.c
index 665d8a0bbaf89..196c1971e5634 100644
--- a/drivers/dma/qcom/gpi.c
+++ b/drivers/dma/qcom/gpi.c
@@ -981,8 +981,12 @@ static void gpi_process_imed_data_event(struct gchan *gchan,
 		result.result = DMA_TRANS_NOERROR;
 	result.residue = gpi_desc->len - imed_event->length;
 
-	dma_cookie_complete(&vd->tx);
-	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
+	spin_lock_irqsave(&gchan->vc.lock, flags);
+	list_del(&vd->node);
+	vd->tx_result = result;
+	vchan_cookie_complete(vd);
+	spin_unlock_irqrestore(&gchan->vc.lock, flags);
+	return;
 
 gpi_free_desc:
 	spin_lock_irqsave(&gchan->vc.lock, flags);
@@ -1067,8 +1071,12 @@ static void gpi_process_xfer_compl_event(struct gchan *gchan,
 	result.residue = gpi_desc->len - compl_event->length;
 	dev_dbg(gpii->gpi_dev->dev, "Residue %d\n", result.residue);
 
-	dma_cookie_complete(&vd->tx);
-	dmaengine_desc_get_callback_invoke(&vd->tx, &result);
+	spin_lock_irqsave(&gchan->vc.lock, flags);
+	list_del(&vd->node);
+	vd->tx_result = result;
+	vchan_cookie_complete(vd);
+	spin_unlock_irqrestore(&gchan->vc.lock, flags);
+	return;
 
 gpi_free_desc:
 	spin_lock_irqsave(&gchan->vc.lock, flags);
@@ -1992,6 +2000,13 @@ static int gpi_ch_init(struct gchan *gchan)
 }
 
 /* release all channel resources */
+static void gpi_synchronize(struct dma_chan *chan)
+{
+	struct gchan *gchan = to_gchan(chan);
+
+	vchan_synchronize(&gchan->vc);
+}
+
 static void gpi_free_chan_resources(struct dma_chan *chan)
 {
 	struct gchan *gchan = to_gchan(chan);
@@ -2019,6 +2034,9 @@ static void gpi_free_chan_resources(struct dma_chan *chan)
 		gpi_reset_chan(gchan, GPI_CH_CMD_DE_ALLOC);
 	}
 
+	/* drain deferred completions before the ring goes away */
+	vchan_synchronize(&gchan->vc);
+
 	/* free all allocated memory */
 	gpi_free_ring(&gchan->ch_ring, gpii);
 	vchan_free_chan_resources(&gchan->vc);
@@ -2288,6 +2306,7 @@ static int gpi_probe(struct platform_device *pdev)
 	gpi_dev->dma_device.device_prep_slave_sg = gpi_prep_slave_sg;
 	gpi_dev->dma_device.device_config = gpi_peripheral_config;
 	gpi_dev->dma_device.device_terminate_all = gpi_terminate_all;
+	gpi_dev->dma_device.device_synchronize = gpi_synchronize;
 	gpi_dev->dma_device.dev = gpi_dev->dev;
 	gpi_dev->dma_device.device_pause = gpi_pause;
 	gpi_dev->dma_device.device_resume = gpi_resume;
-- 
2.43.0

