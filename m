Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755396;
	b=cNp39tBXSdX69ZZWlEW0dAxpCzGiB05gIO+EkbUHE0JY/oV8/QI+nwWvOZT1jsFA1Bal
	 sc78Auy0b1MtEVsQds/OPBi0s2sy1J0Lcu9s3YAgmQuDOSOW7m56JLQCkTfHRYgmVae+7
	 0Aa1v1SQ7Abn7tHr/kNtZcpA9rkdbHlhya/mGT0xHoD/fskl/Kg7Otgiv0tt/LJnMRi4L
	 Z4TsFlAAe7rRv5YTvEgkQZbaz1dqL6sHGvL/htuf75CG6tBmkIL9PBLcIOWtyDyAy5vdx
	 wYPRILeUWxzIrL/q3AOpmzfXds3pZaU60tyH23xgcpJTzbXgixv+Ph/Dt6bWwDOjvyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
	b=yfLJco6IUf/YeulAXC9kGdBFQVRguVpBjLI0hytO727u3jMNVmNg0Bkr8FrAXj1XSdeV
	 LMTXvMh4ZzlkhR+JvVIPM/gYcwTuO+ww4vMjIbLcc1OMoe3MjXrPFKW5eMQ+O/L691oyx
	 UUUadvVbCbp7ogLeejZ9sYOas4sD5fW/UDsJ02a+RDJ0hr3ViV4OJX3+p3Wt0w7PIKZul
	 jOLZwyNefOhI/z8NwcSJof3nxavxqsA00BLM2Ru7wIuKcIENerK9mCbzyDhsjURcvqDPC
	 OdSJ9kDJAT6g3zaVcVLbO/5PnjRRYaMZsvJWf1XzY9X3YJJw0AyNPrHD+Q5+Q/3g7IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9NXOXDW;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF72606A692
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 18:43:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF72606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S9NXOXDW
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso123473f8f.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:43:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755395; x=1797360195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
        b=S9NXOXDWjBUR5mwSvpAS5IYWmsk4gWzwRQI7DJjw3oUFSRL5HWpDfPQaRGM+FHDK0x
         9e4bFhzqZeaZv8Er2WAGUEN0rlHekiQnP9Z8XJLnSHo+HKO6kf8lpV7TG4wqfM825n6K
         SzZeZrUS8DeXalC5LsCC4FYkEDtFw3irDlKl2Lxq8clEUiwz1Ny1/BznIpUGLTKlsQh5
         MgVf6+gPZq9xsH9BH8qgjW/fhXFisLliuoTDItV29Ul7HYFMbDBB8ZwnDOooAIv/jTK1
         LC85g368pK8MtJj3Ak0uNhgD1e54kqKkWQRzpXFXx5a7srrHYItukT8xW2XwuKa84nX3
         Y+lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755395; x=1797360195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CU3w478UETnUzzFzo7n0FI0ZIiWicEXZIw0w2aCDIO4=;
        b=N6aexLyRthLuK0c561SbzS5YkAFN+TELVXRA3IAedhSQU0z1CH7xfep6pkdMQxzVR6
         JyGm1CLhfWEsUaDckaqErZricb2yC4lMjNe4GCAjHAFV+TDIGv5FGt+/Q47elfMLBawD
         oCSnRWR2iwvCbo24bWCuh2kmXXVOu3TCtspqNaDrkc5/9WgQ8Oxbx55L3tq28dwqvZ0S
         RzA+P3HDRJByxKs1DzazgX9bDyWw5YLBXbjB8K+d3nEx8Swlm9Lia7JrAixgVqM2EI7g
         qArwnkMinIK2EEUMYf8aJq8I4fXz3X0Dq0kvjkqvkmONLnbH0+VbIKaozzgFLDK9aa0/
         2DsA==
X-Forwarded-Encrypted: i=1; AL+hErEYWMayZk2PXGLMYPaNz4/Le6dJK1dJW32I5m4QDTFlBYo9GoTMks1USV2Z1FhsJaG7zzfCjkm5T7PsUtbK@vger.kernel.org
X-Gm-Message-State: AB4q+uHcxIrFGGXyp8mIEGFcXiDF+vwHt5MU8uAN3fvALA8HbPdtFAMr
	IzycK623g2U9VoiMnVjJ9zbsKBbophR+27DYIKXTvjviyGSlKm7fzkm/
X-Gm-Gg: AZFdTZdrpFPEXejtz1kkY/q21QS+MHPiXkVYfX7lG7sL7H7IG5lJlzaZ8MU2RECzldY
	dyutvnEMNLCoE/WAvwngrKhX9cC8khlQrk7JNaHI3VMvV3pYk2R88RBkY7NNTEw19NsI4HhX6RN
	VC0FMFJxiY4ckhua4gFoc5Pk5iMap3uEbiaxh3QgD9GCX6FDvXle4Sm904Sd/wF8o4e6qethGgl
	IB7C6Tky/1PfD3RxHDcyN8roJWmAb+qUDIQA3unu+5Gq5Inx17L6cREhogvwA2rC4tqZp5q9Pk5
	Q29lYhueEKQvduAU91+XnSb4ni3xveb72UAPs2rdquYZaxx6M3huObD+u6JIJDNPjmYLoo55tJD
	Fo8DaeiUPGdtq+QELIt+4YEnmL6+TgmGtr1t7KByQBcR4llmt7MaIKzRciwf2ULOI7dwU8rqdbp
	GWiG2TLsgk6yQTpx1EfTgCO6uJl8Ecgkg4w5iwSgNPfqNYr+7JhBVEcVy+Yn4E5UXoTSV3SrB4C
	JVoTXNuAVmHLFjHk34TnVw2KYZFPD3Fl0DVaFUJzgSpNwXfIriHrsaJYazAWfedyi146P7dVxlG
	HNGe+G9SMfq78yKPJkSJ6jGtThZ3gW2D3wsGlgHY7bYvlWIZXErru7HOCrXwCT+JuhnG2FUZXfs
	pOD1DSgY3WqTCySmeo8NKY8v03h0/s9l02fDQCGDytEg=
X-Received: by 2002:a05:6000:1a86:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4e04940bbd1mr406369f8f.31.1796755394655;
        Tue, 08 Dec 2026 10:43:14 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm669269f8f.28.2026.12.08.10.43.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:43:14 -0800 (PST)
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
Subject: [PATCH 3/7] media: iris: do not wait for the interrupt thread with core->lock held
Date: Tue,  8 Dec 2026 18:42:49 +0000
Message-ID: <20261208184253.3579777-4-ramonjesusmiranda@gmail.com>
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

iris_core_deinit() takes core->lock and calls iris_vpu_power_off(), which
ends in disable_irq(). The threaded handler, iris_hfi_isr_handler(), takes
core->lock as well, so if an interrupt is being handled at that moment
disable_irq() waits for the thread and the thread waits for the lock.

Seen on a Surface Pro 11 (X1E80100) unloading the module after a session
had been left in the error state, with the firmware still raising session
errors:

  rmmod:        __synchronize_irq <- disable_irq <- iris_vpu_power_off <-
                iris_core_deinit <- iris_remove
  irq/236-iris: iris_hfi_isr_handler (mutex_lock)

rmmod never returns and, as core->lock stays held, every later open of the
video devices blocks in an uninterruptible sleep.

Wait for the handler before taking the lock.

With this change the same sequence (session left in error, then rmmod)
unloads the module three times out of three.

The problem was found, and this change written, with the help of an AI
coding assistant (Claude); the submitter reviewed and tested it.

Fixes: b9c2215bdedc ("media: qcom: iris: use disable_irq() during power-off")
Cc: stable@vger.kernel.org # 7.3
Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475986ff..f026ad4e71c1 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -17,6 +17,13 @@ void iris_core_deinit(struct iris_core *core)
 
 	ret = pm_runtime_resume_and_get(core->dev);
 
+	/*
+	 * The threaded interrupt handler takes core->lock. Let it finish before
+	 * the lock is taken: iris_vpu_power_off() waits for it in disable_irq()
+	 * and would wait forever with the lock held.
+	 */
+	disable_irq(core->irq);
+
 	mutex_lock(&core->lock);
 	if (core->state != IRIS_CORE_DEINIT) {
 		iris_fw_unload(core);
@@ -29,6 +36,8 @@ void iris_core_deinit(struct iris_core *core)
 	}
 	mutex_unlock(&core->lock);
 
+	enable_irq(core->irq);
+
 	if (!ret)
 		pm_runtime_put_sync(core->dev);
 }
-- 
2.43.0

