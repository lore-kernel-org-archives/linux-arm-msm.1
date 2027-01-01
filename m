Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828977;
	b=GqZnVQOBTp0H9o4HzuCi0c2iY+WpA63FMzX6d23pFnTuiWVnOAvFn+NV//TK0Aft1Xs5
	 2XpKXuIi5aP0B4Pm9Szsu0G1JVKpC3SEns5U6vnSjk+n/jbghwV7oNxmhYp/JU5LQDxLV
	 6PdkK/nRfZaDOxUe8xjBt481s2T0yeDMn5jqmwCZ4MqmeixKAKpUlm8XqWVB/zKr7c/DL
	 CBDRWoGUwz6h2/XR/bVEzOZGLQ6whjZcGe9tm5b4eNWNqs02xpNf4tRNqb+r9B7y31QuB
	 8Fv12p/jsR0Q9ezeWsu5s96QA0df5Xjje7YJwKv94899EMhy6GcKviSHFkXme2gN1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5GORlJxiAwV6oj0yNl9hSfzsKXN1+QBuH6FdLaDAFN0=;
	b=Z5tosc9SvnirYS7zwWos5KULgvfwDvOEKnBDvXMvlaKs59D0gk0REvaR79YIkw61NIAq
	 DIBOZ2o1JxTI4+GHdOOzLWIX9FfA07NhcrPU5jbkB2Jv0fBlna+X7KaBKnHYtUzNH3Miq
	 jGfsVZZTFOxoKXLLh5EOq5TjZUV7czlRBEh32t40tXQ0is9W+c/jD4/ykqb3PjhpeIwn3
	 cvdK+z8aT8rAUpJeIfzj/RHpRORY0D6356HP4UNawBvJcpjwSZFyj9xVA6dBr3pj3xGuK
	 +Gs3/M0IhtG7GtYDnCQxPG9ynbEVVw0rVgT3j+QBkDuiLXBKPhUyfql+YGARBHR8seg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCVOTG0X;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E95B606A684
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 18:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E95B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCVOTG0X
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so61566135e9.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 10:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828976; x=1799433776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5GORlJxiAwV6oj0yNl9hSfzsKXN1+QBuH6FdLaDAFN0=;
        b=BCVOTG0XPGsxDkOJmkodV4IxuYndxHwv78ICUUwJ1bzsZPKHgUUkSFQ0xReUDm8OII
         d2Q1765+hau/XNgIFVVrk1EyjD0tLeKSKlc5b33ShxKYXTcCFnzIHzZ4Z8EXF19IuVM0
         ugPpyL8EX5v8DiZvx7BWoDrqpAHHMBSvlHZ7UAWWhbOotTY0NJWeUonR19TJsEWkyaVG
         QYCWlQPCwnAKNtad3SxvBaueabs0FjFsRLO1IDAgwJgG+2iJzhVnkNulNrAxzn0kl/F7
         xD9fRM/XNlgvTtLZCNa2vNiOGMUAf9h5HZnXtY6I1N4WBd8WiU5JD3N70p6bx9mKcuZj
         +fVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828976; x=1799433776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5GORlJxiAwV6oj0yNl9hSfzsKXN1+QBuH6FdLaDAFN0=;
        b=g7pptf7OdT9nNoWnG6DyiYtRvfJ7oWyChptACYPiPYCZiUDq0N8rGMKJQFabqFFLxJ
         +FY73Zorr7r5spc2Xfojoeoh7F6BMLL87Jv96kLNcWFWFW33InaCT0bCYt0OaG6u5F+w
         a9f+6zYafkroaPeO/WJ7VfdoVTD0gv8Esul75Q/p/XiJQfNC8QaQ7rKMC0pEy7tIzCtI
         CNJ5IGioWJRudaKFk9hmG7uglMEnlmkUA4N4WHezv7EK3coa3MM6B0dsA/b9CWfmeelX
         BNgmxV8LiyUoanvhLDCntAhEjx9nujYFm1z0NmBYT7RmQb/GkO7oC+Hi2kM7swsHvAnj
         5Vrw==
X-Forwarded-Encrypted: i=1; AL+hErFr/aoNXrvbf0gsfmG9BF6snTyuc1jjtCRnOR/Hy4Qpfj670TNTqbNBNyghqhytPPX5c7jZgLC89mK8GG0N@vger.kernel.org
X-Gm-Message-State: AB4q+uGfGgGlynxHp0p2sQ/kg+Tn7FzBlGRQKxYsuAf90FQPPLqVMIPN
	A7snkvtccmDGdDffaGkjOTOtM4SeE6DZXRhZb+rKWXrQMZLZGmQ1ZMs=
X-Gm-Gg: AZFdTZcWJbtLwI1qzY3P8EKBStyZD7oZ4GBEpLqblzzDmZgI7mOS6yP0fR2NbDVDNFE
	8D+1lePV2r6TgzbKoNlpNI9nfg/yMW6vUko/MwJWYPZX1/ZJUJt2Nvp7RbvfIKjGhZdNV9DnJSH
	mO368ymV4akIB/LioES0wf8mkjV755G0HPYnj/GY3yf0FvtIENqkwEQvoLUEIizyONThco++Ouv
	+NeimB47S7UpqEnsah4cEh6Cdeztm0qVb0k7+RUTgUbppMUctXXAfIKNNzSq3p6Y4DPtSD9DXRK
	GsX0kYqggYpC338YQ3JTWl+6EHC3AfIyKyZriiI17Dm26AhsHvsC8o1nHErjsBJYBlvppRwT3He
	f2IgUWeYTldj17d1dvbXNIf6VbluCGHVacY1zVnjS+V3UVaiYNCll5LoQlCJEEYvHE+zZ49n/Nd
	jTHPHybkIYY30mcGROJmZyhqaGrAgwOZxko4+iclGdcjQnDr/48G81pYjBnJVa7YGboBt9l4Usz
	09pp2xSscKkjHW52YH0ul2/DKLyXpKsqLJDyW5/xUgU1ssOKH8EBspNlV6eJitGEXl9SiQXVT5d
	CJJnXNnada3OyJkPpFGQ2G3cmmAo9N0oStS+kXkJm4t6TWWIoZCDA6HXfn4jB3zSRDiVabkOKlM
	wBFfJQ5z+lU2V2sCr3A==
X-Received: by 2002:a05:600c:4f47:b0:4bd:bed9:22b5 with SMTP id 5b1f17b1804b1-4bdcf8d0815mr568186365e9.23.1798828975527;
        Fri, 01 Jan 2027 10:42:55 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1331873765e9.8.2027.01.01.10.42.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:42:55 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 1/2] soundwire: qcom: quiesce controller IRQs before bus deletion
Date: Fri,  1 Jan 2027 19:42:38 +0100
Message-ID: <20270101184239.41819-2-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101184239.41819-1-nicola084@gmail.com>
References: <20270101184239.41819-1-nicola084@gmail.com>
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

qcom_swrm_remove() and the err_master_add error path in
qcom_swrm_probe() call sdw_bus_master_delete() without first disabling
the controller IRQ.  While the bus is being torn down,
qcom_swrm_irq_handler() can continue enumerating peripherals and call
sdw_slave_add(), producing duplicate sysfs entries (-EEXIST) on a
Samsung Galaxy Book4 Edge 14" (X1E80100).

Disable ctrl->irq (and ctrl->wake_irq if enabled) before calling
sdw_bus_master_delete() in both paths.

Fixes: 02efb49aa805 ("soundwire: qcom: add support for SoundWire controller")
Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
---

Note: root-cause analysis and patch drafting were assisted by an AI
coding agent under my direction; I reviewed the changes and tested them
on Samsung Galaxy Book4 Edge 14" (X1E80100) hardware and compile-tested
against mainline 4282ca8931bb (W=1).
 drivers/soundwire/qcom.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index e48baf0..4ff7004 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -2130,6 +2130,11 @@ static int qcom_swrm_probe(struct platform_device *pdev)
 	return 0;
 
 err_master_add:
+	if (!irqd_irq_disabled(irq_get_irq_data(ctrl->irq)))
+		disable_irq(ctrl->irq);
+	if (ctrl->wake_irq > 0 &&
+	    !irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
+		disable_irq(ctrl->wake_irq);
 	sdw_bus_master_delete(&ctrl->bus);
 err_clk:
 	/* tear down cross-link + mask peer IRQs before devres frees us */
@@ -2160,6 +2165,11 @@ static void qcom_swrm_remove(struct platform_device *pdev)
 	}
 
 	pm_runtime_get_sync(&pdev->dev);
+	if (!irqd_irq_disabled(irq_get_irq_data(ctrl->irq)))
+		disable_irq(ctrl->irq);
+	if (ctrl->wake_irq > 0 &&
+	    !irqd_irq_disabled(irq_get_irq_data(ctrl->wake_irq)))
+		disable_irq(ctrl->wake_irq);
 	/* delete bus before dropping peer_ctrl; in-flight ops deref it */
 	sdw_bus_master_delete(&ctrl->bus);
 
-- 
2.56.1

