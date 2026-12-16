Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445424;
	b=JbaO09F+iS09B7+O7L14HnBwqI+4KKsjmHBjzt1W9KPi2OQt6iamSoWEizx5NteIGz8D
	 YCIuKn3fpdOHer0Bvusb4PtfBTpr350CVti4pwn6HwKsSBl8glJZillnY/nvzouL8FWa1
	 iqY0jnT4YGpqpSRRGcY/6TtnaKEntwWtkoCF8jM9PcXDlo30kHCoNygXvlEPTSYXMWCFq
	 9iIuYK2UZhE55rospzVabfnhJP7le6+YhgNzrd7vFOhUz5UzuZLPGx5QZTtpHGb2EhIQl
	 VxlHFCE5SlDsXWs1uQVOBc8XLNTW5kc668dzcIGbgK9KG/+tsmd+sJxPlB8CTr2dCgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dRZJxp6ilxYiS3AANKFjqH8A8aNO80SSu1zU4SRTKH8=;
	b=Sos3vQgKvV3Y0j8Fv3bx9/lojxBzZknsgVot4LbdWSYYKdfUL+9QTMdnQi72/FnMaUdK
	 lHDMykeOQ8EwrLkqyXWU7uQNVwBbC8qnmHl7Ht44J81wrPEFPBFXr0oZhWF8zXqCRkFYW
	 5zpCxsOMy+nz+pnAVy5RLY8d5MiTzLeeNXFrRcoZDUxkA/d64mu7z69VTXhfGnWVFWT2r
	 ShzO5mWwIyp8Hq0WR/MoTjDFD1vzXrl5JslUv5dN9eA4OUfZALPjDO6c7qpc9CQ+XuOZi
	 U3uv0N1rJ1tnVPN6SC8GDSebgSD7ApoJvm9B3M0k6V9cRvWGos15/s37aW+z5h4H0gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCVBQ0ty;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22C5606A68C
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 18:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F22C5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--mrungta.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DCVBQ0ty
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso6500326eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 10:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797445423; x=1798050223; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dRZJxp6ilxYiS3AANKFjqH8A8aNO80SSu1zU4SRTKH8=;
        b=DCVBQ0tyoNooqK0QQochLtREn0ymqG5yA6g5FsWuzIhRCPPzLw8WtZtXCPgY9riMsd
         IBD/1Lxo/2BCxVTGJc0QnQSRZc/r2IkvgV9ob1ii0/g20jhroyt2ilyClFLim56M/Wmn
         2bKyEIu6smxbt0wmYb6YkjjhHgqAYi9dFwarMaYCmvvvRGYiAkYSL+R+GNqHM3JO3Txg
         Ym96m5f51uC6Unsr19Q/V33JVIB6TXA2lweh6J/itdIH9IaigWKhXgcNQp1ZtiiiBsZj
         cdPJNzj0lK532dvE5Ryu1VgiYWKHf12sKr24yZTu+eZ7NF9U+TCHzBFHgLO/aw0hEHwr
         P2qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445423; x=1798050223;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dRZJxp6ilxYiS3AANKFjqH8A8aNO80SSu1zU4SRTKH8=;
        b=YLWpzyKZTVHJwCubcDG1bd1QlGeo3W3NXAXWDli0Pcnw9u9FSSCT8KG6G8mHDCN6RD
         AHVvHSiuZGinsOWMPhWMQuT53Bbl96MpQO4O3QUynoaB4UZ/3fkDvUXEKCtV5v4q/LqQ
         MKgSjWruviQRawU6MPBgq5KHZ6AMz96r1Sr9pmjeS4HE21NBlpQmSR1noT2g19R1/xzU
         aB66pvxYvX/uSmSrZ3QO4/rzfwH8iKqwphHfSRTBNKttLpxNRCezJYlk34tEq0WlzEWL
         2FxRVzov5cHkONq8eJ3uw0xLlkRrXKhIvw3TMJt12hrkf9ApkOPDVZhMjKMBbPP0g6vc
         6zow==
X-Forwarded-Encrypted: i=1; AL+hErHTG+E5bI3yqBbs9Hb5NlalnJg5jfWCqJmAk3CS34FFdC1I3lhKHf1RTUlEi1m91a8ayTxxsJ1XcW7PNPeg@vger.kernel.org
X-Gm-Message-State: AB4q+uGC1nH7PB4UC1LH/+3WlFo5yBo83je3KJ/toKv0lAP+zQhFVDzd
	WmoFr8urcuEOicVanxwOzKoUZdU2uhOLig0MLvB/0l2qU5EL0A6uN5cfn7djkJP+fexH6d3ofRj
	aGrhr9aOzYQ==
X-Received: from dycnr14-n1.prod.google.com ([2002:a05:7300:e9ce:10b0:385:8165:80dc])
 (user=mrungta job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f691:b0:389:cbb7:257f
 with SMTP id 5a478bee46e88-38a577d55a8mr3793630eec.26.1797445422594; Wed, 16
 Dec 2026 10:23:42 -0800 (PST)
Date: Wed, 16 Dec 2026 18:23:36 +0000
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
Message-ID: <20261216182337.2106581-5-mrungta@google.com>
Subject: [PATCH v5 4/5] watchdog: qcom: Avoid bark interrupt during watchdog restart
From: Mayank Rungta <mrungta@google.com>
To: Marc Zyngier <maz@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-watchdog@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Douglas Anderson <dianders@chromium.org>, 
	Mayank Rungta <mrungta@google.com>
Content-Type: text/plain; charset="UTF-8"

qcom_wdt_restart() currently programs WDT_BARK_TIME equal to
WDT_BITE_TIME (128ms). When using the watchdog to restart the system,
only the hardware reset bite is desired, not a bark pretimeout
interrupt. AI-assisted patch review (Sashiko) noted that a bark
interrupt (especially when registered as a pseudo-NMI) could race with
the bite if watchdog restart is invoked.

Set WDT_BARK_TIME to the maximum supported timeout (wdd->max_timeout *
wdt->rate) so the 128ms bite always expires first. This adds no
runtime overhead and preserves normal restart behavior as a simple
defensive safeguard.

Signed-off-by: Mayank Rungta <mrungta@google.com>
---
 drivers/watchdog/qcom-wdt.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/watchdog/qcom-wdt.c b/drivers/watchdog/qcom-wdt.c
index 289e79d8943..41a22046b02 100644
--- a/drivers/watchdog/qcom-wdt.c
+++ b/drivers/watchdog/qcom-wdt.c
@@ -131,7 +131,12 @@ static int qcom_wdt_restart(struct watchdog_device *wdd, unsigned long action,
 
 	writel(0, wdt_addr(wdt, WDT_EN));
 	writel(1, wdt_addr(wdt, WDT_RST));
-	writel(timeout, wdt_addr(wdt, WDT_BARK_TIME));
+	/*
+	 * We only want the watchdog bite to reset the system, not a bark
+	 * pretimeout interrupt. Set bark to the maximum supported timeout so
+	 * the 128ms bite always fires first (even if bark is an NMI).
+	 */
+	writel(wdd->max_timeout * wdt->rate, wdt_addr(wdt, WDT_BARK_TIME));
 	writel(timeout, wdt_addr(wdt, WDT_BITE_TIME));
 	writel(QCOM_WDT_ENABLE, wdt_addr(wdt, WDT_EN));
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

