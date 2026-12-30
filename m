Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656707;
	b=eOWlhVNVL0a5ehc6JIuw8U3hqBuob3deRVsi378nGaOkNmih3iAaoTXJYHNsOgu37ogt
	 HYENa8B0YYwDMMbTsd4UimFHDynwzpLVKVyal88fo1lxDlQJu58YZzZ2BQ4wshvgb/sXz
	 qYp5EDNFNRuo+v8oGTCqt2QGBYpljax5TF5HS0qMwfC8/2WEQ9Yo9FtTCXJLOBgCB0jc3
	 HnEQqd6LKoAul8P+zAJ7y/TXPYhpyXnivJms+MwL6HHEYFL0PeY8+8Pdr5WvH2/509ReD
	 NWu/YynZAXEY3TmD35oDgo1GHyYpAzw0k3z8Au0xSxGufH+M1WDOyCjvDMfRGzJYA/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZoBFHsSKHppgjUifxdJx0kOn1pFJWtn6NM3wUN8WVDI=;
	b=b8ALnnkvpIS9icm7OWhDDdKzhXvqKnlJYSie0skn7s0AiL8S/ojh36FVereJAuU3PfuU
	 rUmiviDM8D7Sx063SIAbXP6wIXrA1AhkBQp1JB6UNpigTaj6VXim9mJQxphLNv7JkIuj9
	 TvwqEYHaxJ6Z9yauM1r+Z4/YRrR1ty5B0UGWf0WKxrJ/YZgAKCi1fgRGtTe+PAN4xs4SQ
	 6liGMFCZxPbov026D+eXEef3DsO8oNgMU2ApJIdC9uthXF944j5D8bC4ZQ5wiT6lZeExc
	 jw/k7c4iOrtgoa755pcwppXO5Mk5GFiEXx2NdA5KSmKhLFZY3AgkFf/xGSW5jWx0Lng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=fireburn.co.uk;
	spf=none smtp.mailfrom=fireburn.co.uk;
	dkim=pass header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bYSmbZto;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 783F4606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 783F4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fireburn.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=fireburn.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=bYSmbZto
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd84544573so49750735e9.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fireburn-co-uk.20260707.gappssmtp.com; s=20260707; t=1798656706; x=1799261506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoBFHsSKHppgjUifxdJx0kOn1pFJWtn6NM3wUN8WVDI=;
        b=bYSmbZtokHLykT4XDGhrMlTKuj2S4iKswHoiLqoOt+f2+vukyC4djI0SsTqcZ8esnf
         Go444fMQ7/lwFqUYm1BxqM6PDZsJqj4gNVGqik4O0QovdyVXxLYKtZMDCivTWOmHBqf5
         ynu1Ni0NOOtbwEIM0qiUS2amixkP6hvX0lzneFimR3990GwR1QMVNlxrvPvfG5/5X6Kz
         1VQm/a3BqkOBYnS+ul8YOYrnvZzg308eQp6N0TMuXjyvLMxCcSQ0cakYFuF62WjHWigE
         wzyitjnlDFmvn/8zZowUqH6jaN8d7Aa2thkSnrOkQSIdNe7L2x3KRWwcauFeC0wx1xv0
         1fYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656706; x=1799261506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZoBFHsSKHppgjUifxdJx0kOn1pFJWtn6NM3wUN8WVDI=;
        b=ViQ23llymrxz5Xq4UmcLJ7sogPl8do3Cg1IkTaH84pqVKVN1vpnmP7hmVy5/jZbMAd
         Ekm6VrAXMhYvotIQEmLBOL4yKCZ+3/+slkw/pdYETprXGnrymfwVnh7EOUR9hZyREvMy
         LQm8VwZQRNcmuah//EDOgTOZxlWkSaQpC5Hsys0qLLdFHE0ZpVZZC8/xqp1UboaaWY26
         iKUOsbAV/4LuwDpjqJdFmumdyf1D5pZP3G98v96f+JQLxVETu+FyBGU1PE4qO9iReaOj
         pTevfWp1+3QzWKX9ppAOkLcxAYaChwKwtGjAS4q+X/PBt9A0dZ2654pH7M2Q6t4ZTVm7
         J0tw==
X-Forwarded-Encrypted: i=1; AL+hErHanlCAVJYVQF7TO5fVQwBjDcg5q2blXHt3zfQxBhb7X2Wzmr53yXK4MXJ+EysziJJeKF8O/GFsE1sEIf3t@vger.kernel.org
X-Gm-Message-State: AB4q+uF/6mRE4GyEnTA8i2Kpu5UnzekkxGyIVZMmXCi/pGYwylepa9Ag
	9zDBrPdzIvtAuMRuPvoOXtvri7P8kTmA1X29kkBy544OcDPOuZ1c/7QhG4MgOlmEjQ==
X-Gm-Gg: AZFdTZc2OyBb5CTOuke0Ro/0mIpiDJj79W3xf108AMNUXiPlofl58aSEYAwj8IeUwsA
	WmpbvvaSUCInPaIQ5Kj2HOPFfwJaMIw3a3eCuxl412LKi0FKzGlNdFtb4ZM4mF+Py3/uN1lEiX9
	pCKG/8noBwXejLrLRgcoP90QO7Qjcy6pNo8TROcm56SV4+Qh9whAP7cWO8EoqKTpVS8brGwl9sy
	UMCKM2u0+bVjtbCjExOlMo8ns9Hm8UJUatQeYXAd6b+iJHbJqin/k1qsXULZSkL7FiOgtgr1OPq
	DincbwY9DOBZ5QhRzTZ+YLMnodpa4fopzMkETe2Asg8Sca//wQGoJedDFj8S20DO21GL2N/90cC
	h9G+MNkcdq+HXfLBA7NavS27WNqSBtanUjZHtAozwjyFNS1PTsNOpOPqmNoek02prQ7skm7Z/Yk
	6fHNeagjaXBamb5Ez1PRrUGwsRUKs/yY6+7KiRJm5sbKIJ791MxHyIAj/4yCa/4IHWfKfAUigSm
	bFIDMuQ2G2n4zNDQprQuFh/92LZDa9eiErwqPb7LOAWVxszGZzuUd0395c0oUEPTwd8A8BcsTqx
	mNu/TeypAO4EsVoMOVJ53Zvm0WCZY9oPYGtt/28rzTOMp/q48JS3LW222aHxDolRoTs3bXrX33G
	CcuqLJmg6Wno8tldd7jC6NQ==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr448537945e9.29.1798656705844;
        Wed, 30 Dec 2026 10:51:45 -0800 (PST)
Received: from axion.fireburn.co.uk ([2a01:4b00:d309:1c00:caf1:6b20:8531:818c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm750079985e9.6.2026.12.30.10.51.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:51:45 -0800 (PST)
From: Mike Lothian <mike@fireburn.co.uk>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jordan Crouse <jordan@cosmicpenguin.net>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>
Subject: [PATCH 2/2] drm/msm: Restart hangcheck after a recovery
Date: Wed, 30 Dec 2026 18:51:23 +0000
Message-ID: <20261230185123.155823-3-mike@fireburn.co.uk>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230185123.155823-1-mike@fireburn.co.uk>
References: <20261230185123.155823-1-mike@fireburn.co.uk>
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

msm_trigger_recovery() stops the hangcheck timers before it queues the
recovery, and only a new submit starts them again. recover_worker() runs
the remaining submits again, but does not start the timers. When one of
those submits is stuck too and everything that could submit is waiting for
it, the GPU is never recovered.

Recoveries started by hangcheck are not affected, as hangcheck_worker()
starts its timer again itself.

Start the timers again at the end of the recovery, also when it found no
submit to remove, as other rings can still have work.

This was noticed while fixing the same problem after a GPU fault. It was
reproduced on an Adreno 740 with two processes which each queue a job that
waits for a value that never comes, and a test only hook which calls
a6xx_fault_detect_irq() in place of the interrupt. The second job was still
pending after 30 seconds. With this change it is recovered in two seconds.
Tested on 7.4 with commit ee76c7bb34db ("drm/msm: preemption aware
hangcheck") applied.

The problem was found, and the fix and this commit message written, with
Claude Code.

Fixes: ac1b5ab41131 ("drm/msm: Add A5XX hardware fault detection")
Signed-off-by: Mike Lothian <mike@fireburn.co.uk>
---
 drivers/gpu/drm/msm/msm_gpu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 2b4c760e138e..7981ea909df6 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -606,6 +606,13 @@ static void recover_worker(struct kthread_work *work)
 	pm_runtime_put(&gpu->pdev->dev);
 
 out_unlock:
+	/*
+	 * msm_trigger_recovery() may have stopped the timers, and nothing else
+	 * starts them again for the submits which are still pending.
+	 */
+	for (i = 0; i < gpu->nr_rings; i++)
+		hangcheck_ring_timer_reset(gpu, gpu->rb[i]);
+
 	mutex_unlock(&gpu->lock);
 
 	msm_gpu_retire(gpu);
-- 
2.98.0

