Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755399;
	b=wYtR9nSWfndTGYXqLnTt6X+YT59O1ADecRsqxwWjEvAoP8TwBKbPeZO0PQ2Ehm9YKN8j
	 GSMf3dR3FPPV0GhSCFzPZLVQcHB3bQM/HV95YcAASLrWYNpodSYfkYcyGpKZ0SbS6/w64
	 DuwLxj8OIpgr+30E4cgS73ka+3YbusJy1nGtWuctMQfrVRZwx6xjxNDXF4WGEpJnc592j
	 5kv2eCDZCx2eby/oYM7lNefyuW2KNJWn+EqL78GdOV5jCemjAhL4f43n0IreQZkh7EqDm
	 mq+GuIzEs0o924xnEDDxcRlK4138V9c99WrHlvgDgpwsXjPrJqX0vcwLYr5xgQ8/XSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
	b=TLlYuICaeSefgIJJsESFZGvuFBYEzIQ431B2WeKLPhRpCdPpqbMOKPbEjxuLsg0wKE7g
	 a7mJ8rtD0Im1Ltpj/BYOYd/qm0+InJ/7ThAICvz9HnGHPsp+4pJJadHOEPbfkzKmUzeiS
	 1lS1VN41P0LXZp5PXBdKJrhix3ZunQzQQnrCUTjKDDoMTyDSP7v1v/k8gqjkY60u+IzF6
	 WFYsjINkdjDav3L6TAr25IWpyaPAw8ewtXUT4oKgQR1AbLEs85WUDkbbPWJ9QnNm8/Tjg
	 B9wKg+UmVHpk3Q+yzIsnbjfdHHk/+1TK6auYUnIpUnzq+sLy/v8ulfAYPJdpnEpnNKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMXrNVKs;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEFC606A6BE
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 18:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEFC606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vMXrNVKs
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-492690dd5daso123498f8f.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755396; x=1797360196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
        b=vMXrNVKsg4uARo57FxOJa5t0h29VzZaYh+FN+zFMSPljxkNFA5fskjzsgxAnI+Kn/b
         UxqrBKxsIqDLOjnxXV/Hcnqi7Qknw4c2UDqwp7xrwZgqqRmvxwJ6YcotMOwoFrw/pglQ
         wNhAnqu0ODz8Jta2zPgU8/tRTPVb6nkJ4YHA8ivwGB0fXfhMeehUgzoxtb6FQkBd1QdX
         I3kSXG+J39k1BBbsVSb21fvDkLIUYcKOqJcslo269Nslrv04UelbFOJiObTIeEUfnVS1
         8F+YdwqdLuSyPQDDZCLUclMS6uYw0HydipZDw/SIINIpiPc9R3CF5yzjkQz9yfTCarzt
         NlYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755396; x=1797360196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tHNchVCi9t7P8+Vn8Vy08HbYBHHEhlNcQiyATekGCKI=;
        b=LCwAB1c7kuRYkNMAPNDLU/wnqXuXEZW+kCcEneeTTCy2TexbDbj2RP8A3fR18pJ0Ss
         bASRhRcx+Q0/315KkLHlue9/8BzyrmPGN3Y+citURLRS/bplUWm+oqHIpBlR0TKNsnmL
         EAwSgkjb9GxleLwNemksm9DtpwoM7p8PSe/mN7qT5xlBJ7foL9BjFTblpRNvXfDNYafr
         G2X8xvgNYASfPhX8p1owFZM1OCHRs78E3lnbqYp8CHrby5tvrvgj/Oay33fKIhrOBsjP
         s13732bDAgJ3TDUEgPehL8xvgZw9E+sEzppkhiQ2SDuf0iYGfKT7J8AGKrwR9AhMI93s
         bakA==
X-Forwarded-Encrypted: i=1; AL+hErGy9gwvFAmDAe1BrSjAsWCVCm8PSZ/LcX7Dfb0xhAakLOAZZcJ8wR1RxauWNCB1U4k37hENvpUz2GOimnfY@vger.kernel.org
X-Gm-Message-State: AB4q+uFW4OxDHJCfQmptkqWKOvaShDiSOiQzsnfm7VcEGRJjZRqRpi1r
	8ATjtYCpEVdd4cwSNXyTFzMw/JHlEZCzqxqIydcmKgoHrEguXvHn9FRN
X-Gm-Gg: AZFdTZf8gTE6OCs0MF8P43DIOYl7pr3LZQbndRWz1G1lrKYmjBAf5rx4hN/iqkYZ64w
	TKMHWBIrFkxOJUcDxiWgIZBzxd3OcJ/SYumRTHP6f2sFM8ZTTAyGp3eUPI4L6EAPSxW6gW0ytJC
	rBd1M6ylKahoWslukus2JWErwndcg/322YPFa8jqvcDJvNEb4v4xoch5OqMyoAnC6zvJqZDJrmC
	t3UVBWu8nHODR80dm60E6qdTc177gmepYObF8m+ErrlnNl/fRkaOk0tyuxTkvZKkVWxoYFMlPte
	i36w1TNMLB9Dr4kdKAu4rbY0+jjbJ3TPBOt6k91Vvj9I23ZS+qT1u4yac9ZO91Qk9e+hzhEfyzO
	o5zeqZ1A48s1G3szw4ssBXmGj89ezk3fuW1yMBqBXvtLVMIzKWTFG57xbetmIBcwdSBzPu3NTcy
	rs2UjU9o//lm9ReKdD+/OeRIqVdMkyvBL0SHJ1cqxWay9b8X1uoUSBjlBhn4iQaqNkONZszakic
	aFNnfm2qDZmt9bY01WS0yFRTseCkwyaUZagFavTpu8QC8gTfjaB5XmIxNW/Ts2Ln2OuSV5iaH7z
	5tO5Xx64Y0OvIKLQm4Q07l1Nr4yaTQXkseqiHPzkS+GLhxARWWj2Z0f6yae+ep0lp3z93gowE7b
	sHyicupxNVdoqRZ8/jbeaSrp+iEhqPGjptLXUPTFIox8=
X-Received: by 2002:a05:6000:2997:10b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4e04940bdbamr396176f8f.33.1796755396524;
        Tue, 08 Dec 2026 10:43:16 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:16 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 4/7] media: iris: do not wait for the interrupt thread with core->lock held in runtime suspend
Date: Tue,  8 Dec 2026 18:42:50 +0000
Message-ID: <20261208184253.3579777-5-ramonjesusmiranda@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-1-ramonjesusmiranda@gmail.com>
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

iris_pm_suspend() takes core->lock and calls iris_hfi_pm_suspend(), which
powers the VPU off through iris_vpu_power_off() and its disable_irq(). The
threaded handler, iris_hfi_isr_handler(), takes core->lock too, so an
interrupt handled while the device autosuspends deadlocks the same way as
iris_core_deinit() did on module removal.

Wait for the handler before taking the lock, as in iris_core_deinit().
The irq disable depth is unchanged: iris_vpu_power_off() still leaves the
interrupt disabled until iris_vpu_power_on() enables it again.

Not reproduced: found by reading the code after the same deadlock was hit
in iris_core_deinit(). Tested only that runtime suspend and resume still
work (see the cover letter).

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_probe.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 41dec90f3e2b..4176adbe22ae 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -398,6 +398,13 @@ static int __maybe_unused iris_pm_resume(struct device *dev)
 
 	core = dev_get_drvdata(dev);
 
+	/*
+	 * As in iris_core_deinit(): iris_hfi_pm_suspend() powers the VPU off
+	 * and waits for the threaded interrupt handler in disable_irq(). The
+	 * handler takes core->lock, so let it finish before taking the lock.
+	 */
+	disable_irq(core->irq);
+
 	mutex_lock(&core->lock);
 	if (core->state != IRIS_CORE_INIT)
 		goto exit;
@@ -408,6 +415,8 @@ static int __maybe_unused iris_pm_resume(struct device *dev)
 exit:
 	mutex_unlock(&core->lock);
 
+	enable_irq(core->irq);
+
 	return ret;
 }
 
-- 
2.43.0

