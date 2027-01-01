Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829000;
	b=LqXQQcuC7tqEWutbL9SYHYLNSVFx1rbd9KYQZF1lyj0T46RYXjETl8uXuCnVi1iZ4oza
	 exXhFL/nnuPtoiRrp9G+QT6j5jFvpM5G6CEr2/D3CGzq5IbLrvnRLkkgFhdL9OMDHtkLD
	 avUe6vqJZGm4NTX9L1LOS7MP9YghqldjYvfHCRksISQw2ifOspvQ3Avta0xAIP64cvest
	 cOeCzNWBfr1HpoNFg9mZKyISzuYkpo0UGQ/T3qXlMjeyBx4u97fDdmRj7mEQ+t5rQtPUS
	 h3cFtcxQjFsMU5F7t5R4yyXDER8CFH3ZyA/7Z9UVmY12qxZY9b8DUIfmaOonfJRm6zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zvaHOKsogtDQScm9kh3mEXYmRRjQknZr1inhiOGDWw8=;
	b=0R09ohyX04yhk4RKqW1rj4PQFhjbvIT9jRcoBjNJzy2PaMupRLbK342DjenViWPyUi2O
	 WATThXcdFdiD3BiSsMF16Yj9BocBaklmhltdHzuS+G32cdFfY/9aMWvB/pjkE04mhVayA
	 HNBCEdPcZrf/16FDiFsziycA4jQhE2ZifW7KMqfQvvFf2I8xMy/4ICsx8v4i+enG/7hFI
	 Exzi4IdQHQkT7s76mYff9SJdGkOmnBTZIsdVAwgkE5je2tZIbceVUR6mEnlM/1w/1Onh3
	 CwDp/qvby0m8jE3Ar0++Q4wThxo27ENPA87Fp9UNWGtwG54AUHAZFjyngZVu/bOGm9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJ2Bs76r;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F83606A68A
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 18:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F83606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UJ2Bs76r
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so45554655e9.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 10:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828998; x=1799433798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zvaHOKsogtDQScm9kh3mEXYmRRjQknZr1inhiOGDWw8=;
        b=UJ2Bs76rh6IqdvZOUEvolDQSeLpi5jJlJ7btpU7TeGgQILnltJBE7JmQk0w7gleuII
         9z73Okm5l0lowDPT+yEA2oZ8d5gzCnZydg+Sz782wITdQLkZx8wlNj85F1nLgSylkkRg
         svdR3WmBAZ4aZX+4/f8eaRgBkb/BAi1lSwCvhD+sMLWkKTcbHcbU9nK0Y0jR9H/3G6Mq
         OybMp508Dh2XT6WlcrcOcioTSlPAaH3/2VhxhERwL4/XRXrvQMYPD2OOiygaKHmYNs95
         UQm8w8IOc3E6x7YSSiTUBOWH74y142OEgW0Rnid0Us3Paav6nQtbGi+HxAeMb7eF/K9F
         un2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828998; x=1799433798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zvaHOKsogtDQScm9kh3mEXYmRRjQknZr1inhiOGDWw8=;
        b=r4FiExvAdClEtCT3ItdgGLjCS8RSc3z5oN6i2nLsNzIYfjDn/ALXQekqcB5hV3bK+7
         l2s6PHQLb8rQmiwgXYslvkEUc0IpPM6VxntDsq+5ZSyqTU6yqUXxy/bDwtoPN8hexCbb
         nDslT5p3+/Z3KDEMuUeuAFrgN4oXlGguTjn2wPABH+PCFobxc3cqIhI5AAR2hjRCDwIs
         +JuCLUeyrDdgb2cfFRISbBNbNo/YVRt91csvm3Uo5bMlac8avOpdi7X9BxySNEGeuz2s
         Edi0BS9SAH5xLoDu3/9dyiaBxgPgI9CrgzCLJzhQ35T869lq0v3eDHhxlzOl+5PZ8Cnn
         2WuA==
X-Forwarded-Encrypted: i=1; AL+hErHMMENrxuBPvRkcwM3/KtKadQe9PRHJKuyFfavVyiS9NRd/AAmLCyzxPK1QCOj2h6+d5kaxC0cBRYyNi/JU@vger.kernel.org
X-Gm-Message-State: AB4q+uGa/ikZC86J5Ldy2BZXkHXdK1OtCfNiCxcAibnDDzqZ8dkahdFi
	vtq0gH/lBbTYA0Vv95UamT7n6jshgVXfPHkR4w7+ru6/TN01UPKYeLY=
X-Gm-Gg: AZFdTZdVRkUmnotlJnBTvisaBdy38WCOhOThZpiRu5oZvIOq8aFZMMO0JHT5nUrRvQg
	ZoMw5D+YD5LrVoBhrbsABUioVPWMxcHSYyOapLzfu8QJFSvod7wGpuwpKWXM9mEwTGMDM2SSNV2
	0kqc7NpzjwehudnzZTKn42FD7v7CMrpO1eebhASnq9C71TYjFyIhNbP6xjuU1HRSA+05EP76NvO
	2JmHb/K9Wlbf+k8riMrQ0Rfbgle+q4R8wqrIDs0wGSNKoLOCR7rUctVXQpBqWckvr/kv17bTlnb
	8wLcw5PrpPqwAqsKBOM93M/V+1DDQjvffusbR+khhLkpr9as1ihbl0798Dov+L/kQ9nPL8V4O4N
	5WcU9QwXTCgB4otZYeCj80cEfcUP4KBgP7pmdKck8iIzVSRIk9gMlaq5t3vErE2jrggqZqAcXjJ
	msAbgnLIKH3NtrEIaHuwBtK6Ih40l+L+iSOo4vXJ1dzmxpm3KWFh1a87YBDxRwNR7CHA5hTD8PJ
	L2ig+dm2iNzjABkMx+45EM5yYnveACFNWkXN9JV81ax4kP2dQwfO+2TcWUvrJMkWIdpSbQt9NyH
	EXylZKDSH/8TyVJxBTLilbPAsHd8vQW54K3xw0cP5F4OuMrZUTaoDu6Xcb0/N/y/MCHKkO3SjLV
	tpM74/kuSXfpYWURCQw==
X-Received: by 2002:a05:600c:3b89:b0:4bd:cc48:250c with SMTP id 5b1f17b1804b1-4bdcf8a25f9mr455812265e9.15.1798828997712;
        Fri, 01 Jan 2027 10:43:17 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1062830215e9.6.2027.01.01.10.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:43:17 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 1/2] media: iris: reinit core_init_done and hold runtime PM on sys error recovery
Date: Fri,  1 Jan 2027 19:43:05 +0100
Message-ID: <20270101184306.42173-2-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101184306.42173-1-nicola084@gmail.com>
References: <20270101184306.42173-1-nicola084@gmail.com>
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

When the core is reinitialised after a deinit or system error,
core->core_init_done may still be signalled from the previous init,
causing iris_wait_for_system_response() to return immediately before
the firmware reports ready.

In addition, iris_sys_error_handler() calls iris_core_init() after
iris_core_deinit() has dropped its runtime-PM reference, without
acquiring a runtime-PM reference for the reinitialisation.

Reinitialise core->core_init_done before iris_hfi_core_init() and hold
pm_runtime_resume_and_get() across iris_core_init() in
iris_sys_error_handler().

Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
---

Note: root-cause analysis and patch drafting were assisted by an AI
coding agent under my direction; I reviewed the changes and tested them
on Samsung Galaxy Book4 Edge 14" (X1E80100) hardware and compile-tested
against mainline 4282ca8931bb (W=1).
 drivers/media/platform/qcom/iris/iris_core.c  | 1 +
 drivers/media/platform/qcom/iris/iris_probe.c | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475..39299a5 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -92,6 +92,7 @@ int iris_core_init(struct iris_core *core)
 	core->iris_firmware_data->init_hfi_ops(core);
 	iris_session_init_caps(core);
 
+	reinit_completion(&core->core_init_done);
 	ret = iris_hfi_core_init(core);
 	if (ret)
 		goto error_unload_fw;
diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 343e44c..3c9bee9 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -269,9 +269,15 @@ static void iris_sys_error_handler(struct work_struct *work)
 {
 	struct iris_core *core =
 			container_of(work, struct iris_core, sys_error_handler.work);
+	int ret;
 
 	iris_core_deinit(core);
+	ret = pm_runtime_resume_and_get(core->dev);
+	if (ret < 0)
+		return;
+
 	iris_core_init(core);
+	pm_runtime_put_sync(core->dev);
 }
 
 static int iris_probe(struct platform_device *pdev)
-- 
2.56.1

