Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598311;
	b=oEkhUyWgvffU5s1zKgGtFKd2TCZRWRCEmHOGZquLTWl/orMxt1BeJQmgwcU+BYoarf/T
	 ubhDMeZAKJMp0Td15fFcm08P6D9avOAG5YaxCrtSl5/7aCsvzyEAqLbo/5PJ+exOyTmzl
	 rMqAzXstF9ne/oUFa56Sy1SXgrcwjO69UPxBZhJ6tRqyPcpp5DM5RX4bsp4no4zN7YL3X
	 st48BxHr78XozhyluXPhYNoCP/4ZEwXNy3fQxzmQzhq8seJ6KlGLc94nYI4aO3Fs3OUKN
	 NkwB8VkQTQ7FZQiWJ1aKdjiyfemYY4H+6mSfYrVuam7b94u1/OHkOfqQAG5xh9Tq3GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HGGmze+5p7e9RUU9u30yu447S04nxLV3XhVMQQUcqy4=;
	b=myhQA6c9mk4yQA9Unb9abjeJPkOXZu3sZPBd3w8vMShPP1Y9m/f0AQS/+g4bDBiCW6t9
	 rZ9M/dpNDJueqSuOUhnk3WJRC9ma9gvbjoEoh1wPzn3yA52wH6e5c8wobEBg6dqk6k+PF
	 7DivOq6RihsGXVv5Ndh7PDGz52zbcB8cfDQ+Ii+WoXrCqNABb70q6R/qcYwAPOxUyq+OH
	 0Bs1AC1OLQ44NZpvGO7Uh8lPci17lccYfRhX2WDOAhB/lPjaqjKGYbjBc8RJ7jD9zl3Eb
	 fQxoRwcFgl9UG7ftMwi9WBWI/QKj+lTd7fc/e3VPFhCQHZXEG/M7JQOmQarXet2aeyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=elCsSDfU;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C466E60A262C
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 23:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C466E60A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=elCsSDfU
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c530a7692bcso188190266b.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 15:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598309; x=1797203109; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HGGmze+5p7e9RUU9u30yu447S04nxLV3XhVMQQUcqy4=;
        b=elCsSDfUJhY6dzEx3dr4+bHAfklId4Gc/IUeh7wb/vkRqWF99CNichhkVsxmc9LVaK
         KqdaDSqfSN4HK9rZL6Ctw8nadeRzEylk9lOyzCKKICpWAicBVIeMaHQWp7RqhmXFA8Hq
         cdBP3+SA5EUJ8dCM1ldJPDMXISksiIyguStOqWBtbId1uqVIGINANrwKioGJVAYH5nYS
         tyBY1sRTZP0fGIiPmpEQjFkFNwQzug6aWfE0BvLIi7f5K0waLVHBjhv4VYXq4M/AJ9R9
         FAq1w2FD3JrEkJO7es5uqT0sXxnl5JGJW+82Gtz7vl3D6H3ZTA0M2MmOORI1dJWAPdt+
         4b5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598309; x=1797203109;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGGmze+5p7e9RUU9u30yu447S04nxLV3XhVMQQUcqy4=;
        b=bjpsTBKtVmcOQJnZ2yf8fWzIpbBoQi0BlotVhdW07/WXnLXhuzZ2OQHhJwHA/fvu6j
         gbUUX7Kakyrp41hqvmz5AaNKUJ7s/966vzo5Wzql13jkMi02bBwUOS6f0PezTjk4Jefw
         HD16hDS8iGdlPI5LBeB47/X12nBYoe2wmcelk5WuGSTrmj255TIOZkD8WTHKblRUaO+7
         T05x6ufxgpVgLJZuyw5/vZLtETeujVfDItzedcO7hmGpr7MVMi9zIAAFnR44Znx5qiBE
         GXzMq/flR/cIrzYiyKrh3VoZ52U4qOq6ebN/Ah3A6GP+yCqbwU8qZVvow4NMxJVi+BSb
         OApg==
X-Forwarded-Encrypted: i=1; AL+hErG2r0eNF3X302BtlVYCKVJB9APt1n4446Z+bZ6J9uDGx6LGOERRevxMJA4+W5Wjbfw/13iYIGxG7jbuSTtN@vger.kernel.org
X-Gm-Message-State: APuU4Z8qwxyLKn9tuwAxfvIFjf90+kucoIMPFTUiFtYUu46dd6rYZsU5
	ziRkAlWMVZ1TIKOhNyg6mytiPZ/Vs3QZlzbrVpbD2ke7ZJ5yLD9bzrsC7NUKEc8Lgw==
X-Gm-Gg: AZFdTZcUsA11iuj3lJwaBF5rpj7Aoirt/NkSw3OjDaEgGL+oq4fEzFoUX76g53ZJly3
	m+F679vX5cLIB+XKCkNhs2vjM403C4azC2GvtiXEdGkZCaZ4bDQPHwFZsL9qXOeMgKuSaKyevV6
	qCbj0pYIO6uwISTtC+exiE8NiZUw3j3cNIX7xtc4YghMysf48c7rQJSNIr/MEX6WrQnC2nvd4df
	ZiJAqg9VO5IKTIjf1M02ygwwo0ZaHfgDCSUn+CcKLQSU+2BlnP7x4P947BE1G+3mAHrgkmChJlY
	E1QDXtqCWCf9uYfLdKgN+zYFju3v98NoDt+wc5mxctmn9tPLnQ90XhcYt3ln38qKtGCzp8PQXSd
	Sda0Ha5jiT8pNG5hTQn1p/7PNJmQpv6615Ml1BnMTwQvb2/g/Krot3AbtjtMTCeX/xg4tSSoTuk
	HcMdi4RZftTk+wwJ6MMMRE53Rcxc2LBc5O7G+KfJg+TkCHNZ+wcaaJFiVHEz8tSZKZ8b689F5si
	P6PvySCJWQxb63FqNg+VXL2pclmnuk3OrCyWQymC3aqN0Q/lvKoil1YHdWibxGG/rgD5EWq2K0g
	ku5eW5TWmb8sX0rXoqfTzFuWbGHiskArE8QkFUetb4MMxH2j0TagMgQ8vYTERqbdHVlxQNMtmV+
	ciHWD/ZOV5Ppb7XNlLmifGzY6dJPrOi5iEo1zDApkGvUrupwKICc35lrs05bzyGdYysj34wQV/q
	NCiPJ2W3RuwJxoO+fNQyJ8gu1W8XpK0ASgzpK0mNott6NAGc9mzyMaTNtd8tN6snQX3VjihzD8M
	C3qKtRmsntyLdHwd+9BESdfhbXjM9hMABZlS9HAOEaebMSIiXDoRtK7yccCnj6boMA6pYnfK9Sa
	IpIm28Q98hpynB5TrUqNNo0PTknKg+R9Ik3ZIg+M22wyfCvi2x7ON80Y2NdlwwAD
X-Received: by 2002:a17:906:c3d2:b0:c52:6fa0:5f1d with SMTP id a640c23a62f3a-c526fa060d1mr338346866b.35.1796598309272;
        Sun, 06 Dec 2026 15:05:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525d80542esm364709566b.25.2026.12.06.15.05.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Amit Kucheria <amitk@kernel.org>
Cc: Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Stephen Boyd <swboyd@chromium.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] thermal/drivers/qcom/tsens: Do not arm a threshold outside the trip range
Date: Mon,  7 Dec 2026 00:05:08 +0100
Message-ID: <20261206230508.629715-1-julius@bairaktaris.de>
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

tsens_set_trips() clamps both bounds of the window to trip_min_temp and
trip_max_temp and always enables the upper and lower interrupts. With
no trip below the temperature the thermal core passes -INT_MAX, which
becomes trip_min_temp: 0 C on IPQ8074 and IPQ5332, -40 C on the IPs
with ADC-coded thresholds (v0, v0.1 and v1). Once the temperature is
below that value, the lower interrupt is asserted. The threaded handler
calls thermal_zone_device_update(), the core computes the same window,
thermal_zone_set_trips() returns early because nothing changed, and the
level interrupt fires again. The same happens on the upper side, from
trip_max_temp up to a trip above it.

On an IPQ8074 with the lower threshold of one sensor written above its
temperature, the uplow interrupt fired 42555 times in 5 seconds, and
the handler neither moved the threshold nor masked the interrupt.

Arm a bound only when it lies inside trip_min_temp..trip_max_temp, and
disable the interrupt of that side otherwise. -INT_MAX and INT_MAX ask
for no event. A trip outside the range is no longer signalled by an
interrupt and is seen only when the zone is polled; until now it was
reached only through the interrupt storm.

Fixes: 634e11d5b450 ("drivers: thermal: tsens: Add interrupt support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
The lower threshold write and the interrupt count above were done with
devmem on an IPQ8074 running a kernel without this patch. With this patch,
a userspace build of tsens_set_trips() and tsens_set_interrupt() taken
from this file, run against a model of one v2 sensor and of the core's
early return in thermal_zone_set_trips(), leaves the interrupt deasserted
at -5, -45 and 206 C where the unpatched code never stops.

I used Claude (Anthropic) to help write these patches.

 drivers/thermal/qcom/tsens.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/thermal/qcom/tsens.c b/drivers/thermal/qcom/tsens.c
index 3e5a501a4910e..61d4d8f8f1fa2 100644
--- a/drivers/thermal/qcom/tsens.c
+++ b/drivers/thermal/qcom/tsens.c
@@ -755,6 +755,7 @@ static int tsens_set_trips(struct thermal_zone_device *tz, int low, int high)
 	struct tsens_irq_data d;
 	unsigned long flags;
 	int high_val, low_val, cl_high, cl_low;
+	bool high_en, low_en;
 	u32 hw_id = s->hw_id;
 
 	if (tsens_version(priv) < VER_0_1) {
@@ -770,6 +771,17 @@ static int tsens_set_trips(struct thermal_zone_device *tz, int low, int high)
 	cl_high = clamp_val(high, priv->feat->trip_min_temp, priv->feat->trip_max_temp);
 	cl_low  = clamp_val(low, priv->feat->trip_min_temp, priv->feat->trip_max_temp);
 
+	/*
+	 * A bound outside trip_min_temp..trip_max_temp, such as -INT_MAX or
+	 * INT_MAX when there is no trip on that side, is not armed. A clamped
+	 * threshold would fire at a temperature the thermal core does not see
+	 * as a crossing: the window stays the same, set_trips() is not called
+	 * again, and the level interrupt stays asserted for as long as the
+	 * temperature is beyond the clamped value.
+	 */
+	high_en = cl_high == high;
+	low_en  = cl_low == low;
+
 	high_val = tsens_mC_to_hw(s, cl_high);
 	low_val  = tsens_mC_to_hw(s, cl_low);
 
@@ -780,13 +792,14 @@ static int tsens_set_trips(struct thermal_zone_device *tz, int low, int high)
 	/* Write the new thresholds and clear the status */
 	regmap_field_write(priv->rf[LOW_THRESH_0 + hw_id], low_val);
 	regmap_field_write(priv->rf[UP_THRESH_0 + hw_id], high_val);
-	tsens_set_interrupt(priv, hw_id, LOWER, true);
-	tsens_set_interrupt(priv, hw_id, UPPER, true);
+	tsens_set_interrupt(priv, hw_id, LOWER, low_en);
+	tsens_set_interrupt(priv, hw_id, UPPER, high_en);
 
 	spin_unlock_irqrestore(&priv->ul_lock, flags);
 
-	dev_dbg(dev, "[%u] %s: (%d:%d)->(%d:%d)\n",
-		hw_id, __func__, d.low_thresh, d.up_thresh, cl_low, cl_high);
+	dev_dbg(dev, "[%u] %s: (%d:%d)->(%d%s:%d%s)\n",
+		hw_id, __func__, d.low_thresh, d.up_thresh,
+		cl_low, low_en ? "" : " off", cl_high, high_en ? "" : " off");
 
 	return 0;
 }

base-commit: f79e51c70ef3209103fbe0200a1a012eaad763d9
-- 
2.53.0

