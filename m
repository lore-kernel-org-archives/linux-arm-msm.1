Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445423;
	b=WMfiGPL6DN+cY4dpsQnD6S3crSEfZQXBtOL2/QjBymXGHdGihntz3BO9Q0kp5TEBktFJ
	 kpJ1mvRedmHykPcRasSvWtmy5xWUON8vUhW0gzTPJgT+9nVIQNopP1LkqtR8wzNo5r8f3
	 XfgPD1OgyLJsb8uAWN5sM56sSAWS2vcFlJdXR9GStXUgmrLmsrw1UPbncGkAk4usRZqgo
	 jhlo42A5F2Nfjto7aJOWdL/vbP7FimxtE5PKVNr3y50YVgSJ8pprDtc/aEEel1o92ng7y
	 2wH0sd1+UqeyseQ12dptYRB8vSywWBTwtHJz4+7z1j6zrvgt7ey7HC+lHROBCb7LjIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=;
	b=OR10nV4ElbuLKUsE45Jtj7yNrEctwvYWjlHCC0srbxDXqOSYMgzu/4aqqfeisdcZRIcu
	 5o0cwVtDMPeJCGH01paOizHr5x9WuUMDRbr7210HYw2SfCBgnOJodQ/cWAMG48o7sz0Dh
	 mbYrKAXlCR1sWaDRWsyDBMxSZwj61D8bF92NirCqUkBYNj4o8HhOdHJqXht9IRzOQvbP5
	 v0ks2tA6v0gtsZp1/CW6CArKFLogusbpAvSitmPCNpLmXobCUaqHTsqo4EYhRm8hzWDaZ
	 zRbQNd+tmSRoxNBhR/QNoL4u7fnq+VW1tiEaWddmt/exx0921cRBMI4PtZKuYSb6byg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="UnM4sL/5";
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CB1606A68C
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 18:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3CB1606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UnM4sL/5
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a4824d836so4485860eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445422; x=1798050222; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=;
        b=UnM4sL/5zB0BJtZ1opz0rE0PoCPO3CafOWLxx3akE1y9thVBWXlG7Xepr7GI/s72Iz
         yvSOBtTm76ruGBojwR7niI6CQQ2zjuABzBvhN7XbN/2z5oZezpqka2UZ41tMZHDpjuj2
         Rd6w7j/fCXoukupKSbxrU0OHfFNQUKwlc8D7u8bT9biNaJS7UIi3MfVuEL2VV7BBO2iA
         Sep7la505e3tkLpvV2Xz58XY1bHWHPdiGu6Id4WK4jdGOFqWhCBvX+n2rMKC5COalfQb
         3ZXx3dH92rh3A4HjTToY54ASMGKG5yiFkEPdgmErgK+uWPXWfbFrbbTrC+YRf5dmDrJL
         cYXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445422; x=1798050222;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fAwYowmp5rKIlhov534J0DILWsCxgpEFyuZ1q4WMVYo=;
        b=lHSf9EFVytya/ZQu5EemIzvowxr3Ow4GTIBnRihaCjmognaUEehf1wlx2rcsgObRkA
         fdKVuQSLeQECqvALFu36SFmZDF9uT94QQfYPXo425RAQlTgPt4guOOjhQbrKMSN7+Rcp
         FmN0g8VzcpNZGjBZ3OKY46sgeBWDbgkSXdMV/QNn4q6QmHKVS6jvz/ggVvhbzWK4fUMQ
         /wg+S7j+mhllHHBQrrjNFUBfh+dRux61cXwYV1WocuElbHryw7nJLi2decWM7nIUBOEx
         fghlT0YYc2fOIojSULF/gX2A792swMOwlzIiT0NdLjpmxz2BxfJKrfRxX0vSGMtQcULy
         Sogg==
X-Forwarded-Encrypted: i=1; AL+hErEsLODGrsR7L/vH3XLNMgbH22AYVEk58nbCjlnp4QYM7ni8LGxKjP3B0NMGNJ08yfYNcYsdNgOQqu09odqr@vger.kernel.org
X-Gm-Message-State: AB4q+uHwMNJbJtajegmyBbZnGYtwDYjTm23nlx5qd+2c/GlBQisTqgpl
	3LT/8EbCCEn4GEb6lobprxU7pQU/5NX8oYt2ALjlX2eYA0Ds7rKmiLYgvuNGmUF0XbD8F8eJmlh
	eoZM9rgjMnQ==
X-Received: from dycaq7.prod.google.com ([2002:a05:7301:7e07:b0:389:c27a:e557])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6c20:b0:376:6530:248f
 with SMTP id 5a478bee46e88-38a60d2c14bmr2027781eec.24.1797445421453; Wed, 16
 Dec 2026 10:23:41 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:35 +0000
In-Reply-To: <20261216182337.2106581-1-mrungta@google.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216182337.2106581-1-mrungta@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182337.2106581-4-mrungta@google.com>
Subject: [PATCH v5 3/5] genirq: Export NMI APIs for qcom-wdt
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"

Currently, request_nmi() and enable_nmi() are restricted to built-in
kernel code because they are not exported.

Export request_nmi() with EXPORT_SYMBOL_FOR_MODULES() restricted to the
qcom-wdt module so only explicitly allowlisted modules can promote an
interrupt to an NMI. Export enable_nmi() with EXPORT_SYMBOL_GPL(), as it
is a thin wrapper around the already-exported enable_irq() and cannot be
used to enable an NMI without request_nmi().

Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 kernel/irq/manage.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/irq/manage.c b/kernel/irq/manage.c
index 365cf3bd257..9e7a6b40802 100644
--- a/kernel/irq/manage.c
+++ b/kernel/irq/manage.c
@@ -834,6 +834,7 @@ void enable_nmi(unsigned int irq)
 {
 	enable_irq(irq);
 }
+EXPORT_SYMBOL_GPL(enable_nmi);
 
 static int set_irq_wake_real(unsigned int irq, unsigned int on)
 {
@@ -2352,6 +2353,7 @@ int request_nmi(unsigned int irq, irq_handler_t handler,
 
 	return retval;
 }
+EXPORT_SYMBOL_FOR_MODULES(request_nmi, "qcom-wdt");
 
 void enable_percpu_irq(unsigned int irq, unsigned int type)
 {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

