Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445419;
	b=2c3tNbt0I0+6KJQyNra9I7EvPWJ1UKfWWpBiFJegfNEHhadBPRiUSt7ArfjMm/5Wje7C
	 p6ndlpRT5HsHonFSf33ZcMnt18ItPPiCpJCfHJJzHisMGZIih6esDvbWETl4vx7tNrvRL
	 fIghyd2RAh8tbdF7slQL4eSa8/VjIXhnQXxVmV2ts08u32RHD9G52FI7JmSIR5kW//q0I
	 4JIorHDknpIfdlMHWCaj2jN+3P763TpfvUcGsq3eGoiYcczY2O4rhO5e/1aSM3NtYgthS
	 p2dU05kk/Qq5v1uTHS6J5eDI4+WxqDd6bgQLjUmOxOvbdDepC/ldRrk5ol1iubkDzzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=u0lOkkqIhy/dbIi85EA9KMmxhg1+ld5ljfBTYl7BwrQ=;
	b=HtTBtieHUJ8u1OUhQ/yhvRH9PRWm79GmYIoK6Uv/QaTvqMiJrBQCLFHPvLdpnG4jtF5r
	 TahmZ4TH9eOFs4SPAFLitmfV9jxOPQ38sSwm8g8iuj4Qrjh7H+is79pcvOaDxmBro+hyv
	 bFmEY8gRX6cUFD1G0Vhq2Qz9p2XBWDcz0MrXYS2jeaigD0txKho7Sl2v7qn1SEkQcnnX7
	 xsv0BFTV24Yvg/rOJJmkafP+0GsTFlWus0mPijtmoGOHN2rQfWSH7mxr9le5ZLi9JP8A9
	 5YsYw0KcFtIl+hFj5csVQOSIA3m3itZ69PhIdKdKy5lseJLz/GCfEOvoFJXK0SDU1MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ptDFL2Og;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD0E606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 18:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD0E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ptDFL2Og
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3425098ae4bso290538eec.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445418; x=1798050218; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u0lOkkqIhy/dbIi85EA9KMmxhg1+ld5ljfBTYl7BwrQ=;
        b=ptDFL2OgNEfhmoWpz4u0KKtBTNh5d+pWFe+vOSF6LlOzhtCCYTdgnB/LU2hqJYZsbc
         NnDZQUF/aMPBMODMPqq/Rk3aPbpMwwqwb9bRHXtQiKwDqB4krYLjv9gk5IcxqKGCgvan
         crphWYT8H97gZOIQz8cKYxMcRxhwonPXtr46ggtk/F7le+6l4/jBSQdqGhL7SMUg2zsc
         Ahs0uFVBSM619NUiG/CHL4MUiAHkwB/O7We8emGf/5NIoDPaUqTmq9cApNkzJQZKqrI+
         mm2osKE3BRLYCa68fzqEaImDGRY0p5enKAb7JJQOnWwFq/q8Y89+3H5/zCCJR46lC7yL
         IjFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445418; x=1798050218;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u0lOkkqIhy/dbIi85EA9KMmxhg1+ld5ljfBTYl7BwrQ=;
        b=0zIu2GmQNq/P3I8BYqOSLeLh9XObuhVqKGUe7ABJQFkM8dKpDhWZgmh2iS0SguJfpX
         u4lkUxEOiGn4nbY4pK9EBWpeabIKnFeQJOsKfANKK0kDlWHF0dFqpf0bKGNzxoJBpxrb
         u3SUX9fDZsgYP9Cirk82DnhXjqCxmcyml0fJFH/uFJRgjUiT+VOwDih4DoGjMaKOi/Ej
         AllJG+KG9utD9iKXFJ1A4aQ1Kkw18JGZQTQmBBD5m5kIp97fcWRKGrRpThWf7Ze44eCW
         n0y8GxbntVdAeT8LT2eh7st5iR7FtsWYAoK5T8L65ElHvzSTunt2NCKQFXoWDv7/ZM7h
         395g==
X-Forwarded-Encrypted: i=1; AL+hErG4ErR/SSrU9KLfJI0p9dH2sN/7pZ36XJhzIDEOumuaRM6eQtKjaa0O3XVhmnyjg7xiOn59wD/URmoOx7Vm@vger.kernel.org
X-Gm-Message-State: AB4q+uFBxRhmlNM7JVu9nRnoMKGlrMpygDjKaGmC+8U5bAxeDdCp5XPb
	u1uDBp2DSmC2u/RiW7T0hPgXUV5K9D8Wd/h+zni2fnwM5CYAbAuGB8CxF8PF8RQ6D9JIk0P+DgT
	zNTNLlisYyg==
X-Received: from dybmb43.prod.google.com ([2002:a05:7301:192b:b0:387:429e:8e56])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:da12:b0:389:f4b7:eb47
 with SMTP id 5a478bee46e88-38a65a470e4mr794516eec.16.1797445417869; Wed, 16
 Dec 2026 10:23:37 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:32 +0000
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-1-mrungta@google.com>
Subject: [PATCH v5 0/5] watchdog: qcom: Support NMI pretimeout warnings
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"

When a system hangs due to an interrupt storm or a CPU deadlocking with
interrupts masked, a standard watchdog pretimeout bark interrupt cannot
run, preventing the pretimeout governor from capturing backtraces before
the hardware bite resets the system.

This series enables the Qualcomm watchdog driver (qcom-wdt) to register
its pretimeout bark interrupt as an NMI (or pseudo-NMI on arm64 GICv3),
while keeping the driver buildable as a loadable module and making it
non-removable so no NMI hotpath teardown synchronization is needed:

1. Make GICv3 lockless NMI EOI safe against concurrent affinity updates
   (theoretical races flagged by Sashiko AI-assisted code inspection).
2. Drop the mandatory IRQF_PERCPU requirement and forced
   IRQF_NOBALANCING in request_nmi() so global interrupts (such as SPIs)
   can be requested as NMIs, and ensure /proc/interrupts emits per-CPU
   counts for them.
3. Export request_nmi() specifically to the qcom-wdt module via
   EXPORT_SYMBOL_FOR_MODULES() and export enable_nmi() via
   EXPORT_SYMBOL_GPL().
4. Set WDT_BARK_TIME to the maximum supported timeout in
   qcom_wdt_restart() so a bark interrupt does not race with the reset
   bite.
5. Register the qcom-wdt pretimeout bark interrupt as an NMI (falling
   back to a standard IRQ if unsupported), and make the driver
   non-removable while keeping it buildable as a loadable module.

Note: The watchdog pretimeout core patches from v4 (patches 5 and 6)
have already been applied to watchdog-next and are dropped here.

Changes in v5:
- Added prerequisite GICv3 NMI EOI patch for theoretical races under
  concurrent affinity updates flagged by Sashiko (AI-assisted review).
- Dropped NMI teardown synchronization (v4 patches 1 and 3) and instead
  made qcom-wdt non-removable (Thomas Gleixner).
- Stopped forcing IRQF_NOBALANCING in request_nmi() and used
  data_race(irq_is_nmi(desc)) in irq_seq_show().
- Exported only request_nmi() (restricted to qcom-wdt) and enable_nmi()
  (EXPORT_SYMBOL_GPL) instead of disable_nmi()/free_nmi() (Doug
  Anderson).
- Added patch setting WDT_BARK_TIME to the maximum supported timeout in
  qcom_wdt_restart() so a bark NMI does not race with the reset bite.
- Switched qcom-wdt fallback IRQ registration to plain request_irq()
  for symmetry and ensured probe failure cleanup stops the counter.
- Dropped v4 patches 5 and 6, already applied to watchdog-next.
- Rebased on v7.4-rc7.

Links to previous versions:
- v4: https://lore.kernel.org/r/20261112031629.396819-1-mrungta@google.com
- v3: https://lore.kernel.org/r/20260902-qcom-wdt-nmi-series-v3-0-f3999362a9ea@google.com
- v2: https://lore.kernel.org/r/20260828-qcom-wdt-nmi-series-v2-0-363979fe6b6b@google.com
- v1: https://lore.kernel.org/r/20260730-qcom-wdt-nmi-series-v1-0-3aa86d162914@google.com

Mayank Rungta (5):
  irqchip/gic-v3: Make NMI EOI safe against concurrent affinity updates
  genirq: Allow global interrupts in request_nmi()
  genirq: Export NMI APIs for qcom-wdt
  watchdog: qcom: Avoid bark interrupt during watchdog restart
  watchdog: qcom: Register pretimeout interrupt as NMI

 drivers/irqchip/irq-gic-v3.c | 22 +++++++++++-------
 drivers/watchdog/qcom-wdt.c  | 43 +++++++++++++++++++++++++++++-------
 kernel/irq/manage.c          | 11 +++++----
 kernel/irq/proc.c            |  6 +++--
 4 files changed, 58 insertions(+), 24 deletions(-)


base-commit: c7e6e95444f8ce006354c276220cbcf1948d086a
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

