Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656705;
	b=Ol44Teacz8trTw9Oe45erG/umsnCE9NEV+rJcn9P84R3Oyc16V7Kp7QkQaQ+vWMo0Ykt
	 ZeDfVmg+0Kls9MqJ9geHy/fhLv6m9/MXpfO2Z33ylEwUDbbAEYpiCGSnEPDBLfdLY6MN8
	 zLqu2WES8xksuW5RmHOXUf4UVf7cXqMtlPgmtqJ5L0oirtG/ciKD0XAYuOk6JdF053n9/
	 Ap+Z21CDhyLpKhTfpU2COoIL/Jo+DfzSvduMtq8U4N0NxvqIfpv1/ovHIBuNnx5aVchcY
	 mrGf8Xhv+2ES6ulmkI8hNqBs/AVkevE/FGQlhPOOYK3q5+K2g7LDGClbezTcdTBprRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mXLmn07nY3sWOEPMPaeKHQJ4kuxYL5z5soLHFNSoVR4=;
	b=3Su5lblislQeAFPea1PX/+VsviyVVCkjNwuIpvSlDRaYVPi2iNc9ApYYv5PxkbwnxNU4
	 NSqLtUyp217/HOVxNlXaeAGVTYj7MbJvLyXr9u3CbPg/ke763ByrdU7CIkNTXrNRFde0N
	 6e2RdUNdPUrY2q/UZ/XepPqaj+6X0Qa+OzZE0yR/KN6tLgMWgkfKPe0EWuNnHiqggJXfM
	 vQJt4BGJNzHvYbv4GO39nbFPbB71eCG27Dk+Z2D0g2GcCR5d4vmuDW7MW0zOMo5y5l/yU
	 kDSsLZajWqwmmzgTXcJSoOxEVMNW1pPTWPYycNnCCno8W5qdzxvfGRAdpUjChXv93og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=fireburn.co.uk;
	spf=none smtp.mailfrom=fireburn.co.uk;
	dkim=pass header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fWE2C1o+;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D891606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D891606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=fireburn.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=fireburn.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fWE2C1o+
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so46701675e9.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fireburn-co-uk.20260707.gappssmtp.com; s=20260707; t=1798656704; x=1799261504; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mXLmn07nY3sWOEPMPaeKHQJ4kuxYL5z5soLHFNSoVR4=;
        b=fWE2C1o+6fHHUak5dVN6zUYmKKgX7xqESJEaXKOT0ypINRlRiAXmiZhs6n0XiTBLaS
         kMQEqQ+slBfPsEatlvq6hhdS5e8xsj9/zbQn8J1WIYSaozX45D7HkoUDBzPkSxdfDWHd
         yAX1JlTITacuEeI3fMVzsamVe/CAtCY4EQXMsjR8RhQr807oTDNaOokLci0B2s12k4KT
         AyLp5KupAZZeAnTfU4hahuyq7hY3aikmekJ2HpT7CYSUuzUARh69YMt0CPT7wSE3/7Mv
         mqsBRXhQAkUDVo9iSI01xBqK3QrmeuDLjWwTCZijxDPziJGekXHMs85i9zOiC6H/t60t
         gu+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798656704; x=1799261504;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mXLmn07nY3sWOEPMPaeKHQJ4kuxYL5z5soLHFNSoVR4=;
        b=IcRarQo9a+3bGoYGv2+0OP+tI+HhyCgidY94kVHmwytDISOzIOPzfv07FHWyaWUG8r
         GIBJR2V8QSodKvAjupa161XA1QjtYwciGAapf0FivD50+Sb/DH0jOzhmKv6LpFRqUVMM
         oaMyPexZQ7PlPrzjySYXWZTyra0cEpfJJy3FImQLm8bD1GuVBcdrVQ0OybprGbGBbu7K
         qI3AU/CZsYlCk6XYgJAr/zMsrYW2632lc3u10EEQyQtQkDXgGwqzYFX7zKCaNUA4aciu
         Zc9ifhmNWpK/8ROe3RJ/PQrQQPdVhUViNn2+VJCsSKF6VSieaefZYkr8wBmGSaqnWpsb
         9wbg==
X-Forwarded-Encrypted: i=1; AL+hErHcrc7HmuJDRi7m8lJhvvhLxCFv54Z62tfLCp33t2ZfjDVWFYsJSpYMEe8Ab523PcUEkRsgNpLbWuJc/qEl@vger.kernel.org
X-Gm-Message-State: AB4q+uGrsg2g8RZWNWkqGbW3Yq3UgmI0P3uacbqruBXyn5xyrb93qK9x
	zpxRr3EvoW5g41F5+uEMYpPv0wUaRah0aKtqV4BJ83cXpH3bizgJ07gCDmLqaIoaUw==
X-Gm-Gg: AZFdTZeSqcOgN5I+VRsGVnL1VzKL7nr2zxfRcSYL+izv5KW1gh6VlsyyUmvr6EhxtoC
	j2wAid3Pv51xcen4LEX6v4JJ6OdzsHwVvHumyhaaMPOjYoYrt61Sx60Rq6sjEFyGjGiUKFSTedE
	DoEe5mzGGLCvEfhbdM4FebZliT0r4WTxim72dUYmQbTINWliAVTR0uKhWB5ycAx1qtskE+sj4Oz
	AAXnQ9dc6/Ld0TIwYy7RmnnRfus0oXP3KLk8pqtRLa61bo4Oldi8F0luCBhTXHpXf4SrhIB8xNH
	m6QvOhFPdbthgV1H5zOflPpkKbXZFC/9mAkBB6A8EYNiQZnPODXTSHk9Ta9nNxY8Uq5ErdKDGAQ
	CBphhd9F21AxkZ16ik6hvsaKndj8GJIdtcN+oxbkNz2GJm2Bj2j2MPikelgcvo+JaGq55b5eZ6X
	TGECP/QdvQJQSGUOToK7jthZulfWK/DB0GkWXSs6caUV0HbFW7qsz4BKfFipUHEiaFDwEDLTSte
	kKvkHvGjfqtleGXBRTli/r6n/ORoRRcRl4yVAbO60Nuqg8taTP06seh9sJuUj+movRdGnvCjAb4
	n5BxPUYohOCKDdhpEPI20Jjz/As9pRKGcgVu0ykTwVNhN2E1YcE2n8pJzWqUaeVzWElxLw5441f
	1Onl2Bm7utH3q+CT6a5RQ5g==
X-Received: by 2002:a05:600c:37ce:b0:4bd:81b8:d7ea with SMTP id 5b1f17b1804b1-4bdcf8da812mr507794435e9.27.1798656703592;
        Wed, 30 Dec 2026 10:51:43 -0800 (PST)
Received: from axion.fireburn.co.uk ([2a01:4b00:d309:1c00:caf1:6b20:8531:818c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm750079985e9.6.2026.12.30.10.51.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:51:43 -0800 (PST)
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
Subject: [PATCH 1/2] drm/msm: Restart hangcheck after capturing a GPU fault
Date: Wed, 30 Dec 2026 18:51:22 +0000
Message-ID: <20261230185123.155823-2-mike@fireburn.co.uk>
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

adreno_fault_handler() stops the hangcheck timers before it captures the
crash state, and only a new submit starts them again. When the fault leaves
the GPU stuck and everything that could submit is waiting for the stuck
job, no submit comes and the GPU is never recovered. On a OnePlus 11 this
froze Android until a hard reset.

Start the timers again once the state is captured.

On an Adreno 740, a job which writes to an unmapped address and then waits
for a value that never comes was still pending after 30 seconds with
nothing else drawing, and the phone then hung while shutting down. With
this change it is recovered in about a second. Tested on 7.4 with commit
ee76c7bb34db ("drm/msm: preemption aware hangcheck") applied.

The cause was found, and the fix and this commit message written, with
Claude Code.

Fixes: e25e92e08e32 ("drm/msm: devcoredump iommu fault support")
Signed-off-by: Mike Lothian <mike@fireburn.co.uk>
---
 drivers/gpu/drm/msm/msm_gpu.c | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gpu.c b/drivers/gpu/drm/msm/msm_gpu.c
index 1fa22d3d185a..2b4c760e138e 100644
--- a/drivers/gpu/drm/msm/msm_gpu.c
+++ b/drivers/gpu/drm/msm/msm_gpu.c
@@ -462,6 +462,13 @@ static void get_comm_cmdline(struct msm_gem_submit *submit, char **comm, char **
 	put_task_struct(task);
 }
 
+static void hangcheck_ring_timer_reset(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
+{
+	struct msm_drm_private *priv = gpu->dev->dev_private;
+	mod_timer(&ring->hangcheck_timer,
+			  round_jiffies_up(jiffies + msecs_to_jiffies(priv->hangcheck_period)));
+}
+
 static void recover_worker(struct kthread_work *work)
 {
 	struct msm_gpu *gpu = container_of(work, struct msm_gpu, recover_work);
@@ -642,14 +649,15 @@ void msm_gpu_fault_crashstate_capture(struct msm_gpu *gpu, struct msm_gpu_fault_
 	kfree(comm);
 
 resume_smmu:
-	mutex_unlock(&gpu->lock);
-}
+	/*
+	 * The fault handler stopped the timers.  The fault may have left the GPU
+	 * stuck, and no other submit need come to start them again, as every
+	 * submitter can be waiting for this one.
+	 */
+	for (int i = 0; i < gpu->nr_rings; i++)
+		hangcheck_ring_timer_reset(gpu, gpu->rb[i]);
 
-static void hangcheck_ring_timer_reset(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
-{
-	struct msm_drm_private *priv = gpu->dev->dev_private;
-	mod_timer(&ring->hangcheck_timer,
-			  round_jiffies_up(jiffies + msecs_to_jiffies(priv->hangcheck_period)));
+	mutex_unlock(&gpu->lock);
 }
 
 static bool made_progress(struct msm_gpu *gpu, struct msm_ringbuffer *ring)
-- 
2.98.0

