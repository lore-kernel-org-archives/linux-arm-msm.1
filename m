Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598314;
	b=n/n0vRojou/U1WVSfScZ4Z0eNaMsf6HCv6zSeSQuk1zj9pH9e1Tqf1xvzQSDjOvN65EJ
	 nKttxlKVbAPu3+uNkAS0kiys72TcOeoCImqCbVNPNxcfwJtLrdvarAaMQrvTmIn+/uAVJ
	 7JMdMKBJqrWQqFFd1MSS2qG+GoEQGxRRqSjWVhbq3dcHrEZzOXPEU9yoi1h41HzCNgdDr
	 XGbo9ExZmeO2ykeTKftww9kfP+7ELxQBJZt8IcbbM6dX6+nTVo9CV6W8lBzFDtJJ3Urc5
	 lFXqUgoZT9T/ngCVtSKJTzCGP1k2VOC3gBc4S1OHsrl18xz3wfnZVpGQyCrULBc9w0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Nwvbt2pwP5znGR2sETRD7dwTID+/d6ChtZ7624wUO8I=;
	b=NMKCK8I8DbGQbeBV65pfME7F07NDmvIdYfwVappXnizyQN9/IuLnWVNjkghOFq+5Ez7p
	 g3CSiyuhFKaVWHnFvgcCrMRi1G6jDsHKdFbOTK290BZoPOD4vYfPMszQgAIYU3AmJNEfn
	 I/OTJo7G4johG3JAiA5krgIQpXHjtdaI/e1TpJCm/Fz6Lt6KyXQ6iBAxFKqNc5iXmMnlI
	 BiZONxxfS7RYelsI1lIEEYbX3ZvjgoxG1i64O4doSEGExRTlu+Z+9oYTeWJSEsFl8JTgV
	 NwOD3fZTIixGVK5nXl0aZQ8/oBeYXn0q3YQyplo1ubJUYs0OL9j9dYl25XMc9i1ek4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L84fVfZB;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDC760A6F5F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 23:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDC760A6F5F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=L84fVfZB
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so382906066b.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 15:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598312; x=1797203112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nwvbt2pwP5znGR2sETRD7dwTID+/d6ChtZ7624wUO8I=;
        b=L84fVfZBEtlddPV4k/4ee/UOLMMWXb00aoxc530RHkN/BCviYaKnFixC28cCB41GR7
         fo2d9kF5G/fndTnohUs4LGa+OqZSLIXrHGK6POqLD2BNxVl/6fGCxgiNu+mz3HKQ4yB6
         Z4rcSu5CeRit72fGQ3yXSBNQPgWzHsF+DnedHkpxzCZlJ2x3+F0xyafMDZtiBgdeaRM6
         BFvwEvVYtxl7IfsqH0FOCb1UadN4Cml0+CIZjuKENunB9qFH3PGLhWFBHV+gLmKvgEie
         BApOCMzh/UvrOXyAkB8ZYgYWoEU6QWgVs1dGW7ucIw18QMJGe09CmQENcYZ5PgaG29f+
         0a2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598312; x=1797203112;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nwvbt2pwP5znGR2sETRD7dwTID+/d6ChtZ7624wUO8I=;
        b=AtRQFytpPQsrENIWQ9bnPWDr7kiH6N3BUJdhpLeIQi4MuHuHgIO92dIEIUjXVrchoT
         tGkrnaLRZkfoSla9+vCNhIPWpcdbH0MrmOt8KfyIjWvzFqTR0kgLInEMQQUpNNiNxcUV
         WITC82AmY1RXKZV9RlPe9TIpiFtbOspYARjC4yHAdzD7Yi5VhJSk4p1oP2jSuN4gIReK
         CHw3hC9CbqeIKrQnYhL8hIYmzvHBzwwAtgPLm2DoHwYAtX7OuZmPILc/QnqSZ7TQfFX+
         NqHBogGrLSVXWRX2b0dVPnB5Fo5PXEucTY/A/y0eES56xsYJ+MtCW9kOy89TG0tl4gcJ
         apXw==
X-Gm-Message-State: AB4q+uEi2HYd+IFSpZDZkyDV3nCRp6Jchqo8DiIdB0rPHptiEjoa5D5B
	E/3GBGpWNAHfRnhhc4C5quvi192dO2liRkio0HjscvYU/08BL0F8KOB76xPpBVFhJA==
X-Gm-Gg: AZFdTZfkNTdD452L4VnuQk3ef97qGTr+EcObzfE7+AZcnqAoYp5HJVX9TBg/o7nDljP
	ENocKgeTomyFar6jhYrdUZp2igNZfL0CHtbIvM3uUrtzpxj52+4+R+0RVr/PLYn5h0S89qJkEBy
	x+0D/7kn0NoMVSFIwGFYSdOOgfagGdxmSU1SrpYHnkDUGg+Ipped84eY3MXnsSSOio7dqSehkb0
	d5Curpwa+0yEGLQ6MtLsZlds83hm5TePhd7SMqq+/JMzht6Ht8y34I8V4g81fC0wSBR+LEgn/yE
	G8O+kXQy0d8dW77U3Y++wSpDul4hw63B+r1Dai6qqWA0Ko4euc63P8RIk+osvPS3+K0ErU1a6n8
	0YhAQi+8JcF/INWgCRB29ccNheh/gfITKfHZacZRNHb4b+uy8DABEDlMiUmrGC7jMuC/a4T9SSF
	+YMZ9GtmaI8/gCrD/wACWI0EMWddEQdxiNs/MfH+Df6PDbzZhpWXPeEeoW+akmxjosSaeH4J4FI
	+ahuHSGde4M74JoxY6JJqS11d4SZ012+vs38Z+7RXxpCAd/g+ThMkPHlSHNszwEmI4FN7iQweoE
	pJetKE7tUivcPSnJON6rYk3p7Hi71LNlWRanb5Vp7OUn53iMXq7GT6Wv7/U+9fq56f2tiAJ/V/n
	9gfWe4q6Z1AL+5rjk0WhTpQDwyaGmcV9RgZl7tL4j8lEswhFMcwzZiZ3MlQMFMmbP5aHgdSu5qd
	tMQxSABoOw9Mz8JgXPhKQMsllwMjRX+p9GOrOzL9VamibN1XNG8O6UO+jgKnHolEODyqHv+Rbx+
	91NH/ISqqc5EFJ4QdwnLcGOeW0bESRw9Jm0ApPJsorIkoJUlzrXa8CC/mIbJqfe9BKeu79ZmHjq
	8fwk+4CrKPkNxnT1rwfBJhWCOmAzC2XTC64wlWVgCoae
X-Received: by 2002:a05:6402:c746:b0:6bc:2470:e2f3 with SMTP id 4fb4d7f45d1cf-6bcc1c0cdebmr4766154a12.31.1796598312364;
        Sun, 06 Dec 2026 15:05:12 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3eb9ebsm368108866b.47.2026.12.06.15.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:11 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jassi Brar <jassisinghbrar@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mailbox: qcom-apcs-ipc: do not unbind the APCS device
Date: Mon,  7 Dec 2026 00:05:10 +0100
Message-ID: <20261206230510.629957-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The APCS IPC device carries the doorbell the RPM, GLINK, SMD and SMP2P
edges ring to signal the remote processors, and on several SoCs it
registers the CPU clock controller as its child. Unbinding it through
sysfs cannot be undone safely: a mailbox client that is not unbound
first (no device link to it, as with fw_devlink=permissive) keeps a
pointer into mbox_chans of the devm-allocated driver data and passes it
to mbox_send_message() after it has been freed. Removing the module,
possible while no client holds a channel, unregisters the clock
controller the CPUs run from.

Do as qcom-ipcc does: suppress the bind attributes and drop the module
exit. remove() stays, as the device is still unbound when a supplier
it has a device link to (its PLL) is unbound, and the clock controller
has to go before the regmap it uses.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found while reading the unbind paths of a CPR power domain driver that
takes its APM regmap from this device. Built with W=1 for arm64 with
QCOM_APCS_IPC=y and =m; the module has no cleanup_module.

I used Claude (Anthropic) to help write these patches.

 drivers/mailbox/qcom-apcs-ipc-mailbox.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/mailbox/qcom-apcs-ipc-mailbox.c b/drivers/mailbox/qcom-apcs-ipc-mailbox.c
index 1a42b4712ba5c..b7d5f224b8262 100644
--- a/drivers/mailbox/qcom-apcs-ipc-mailbox.c
+++ b/drivers/mailbox/qcom-apcs-ipc-mailbox.c
@@ -179,6 +179,7 @@ static struct platform_driver qcom_apcs_ipc_driver = {
 	.driver = {
 		.name = "qcom_apcs_ipc",
 		.of_match_table = qcom_apcs_ipc_of_match,
+		.suppress_bind_attrs = true,
 	},
 };
 
@@ -188,11 +189,5 @@ static int __init qcom_apcs_ipc_init(void)
 }
 postcore_initcall(qcom_apcs_ipc_init);
 
-static void __exit qcom_apcs_ipc_exit(void)
-{
-	platform_driver_unregister(&qcom_apcs_ipc_driver);
-}
-module_exit(qcom_apcs_ipc_exit);
-
 MODULE_LICENSE("GPL v2");
 MODULE_DESCRIPTION("Qualcomm APCS IPC driver");

base-commit: d14d00a5fea1ee2540be6a2238314b7ba1e41f86
-- 
2.53.0
