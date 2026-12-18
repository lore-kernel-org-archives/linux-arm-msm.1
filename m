Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573158;
	b=CgoqWY2aAsXIi3HQudzqZh5UG2MbnVVZVKFcE5z6zY/w+H4gP7+xdLJKjPOJG2+heFG6
	 gsLICMUe8TrGHcXa3+CZ2vXVq2ncNi/MTdgDtjy9yN1Ht3LagHd9yKlAYnA2PPJ/gXvrZ
	 C3eQfEIqqgZ9g/DC2J6fUJD+BfHzbJ9A+RPLrIIiem7LD6niz0LNRyxaEL82IGqZWyk4Y
	 VlD7/L5n9lHR2zVi75wfonLGpa8F1nHJQYCxfm/i/vKCEwIKMS2sD34CM01u0QRaT0eOP
	 GaxshKCz2YXE+/buRI9Ena/GH/zutR/mcsR21h+9pN2A/eqTyYa79s+sh1OtDPVFIzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
	b=te2u1P3/6jBzjrM/SnDCLs6cm4CSAeIyrbDOYGk45A3LFKqKTH103lRRHShWQVAloioX
	 MymnTLd2EPrZAFeOxOLlh0PPKz6GFtvl14GzV+Ce+7/3jg3ktwi9vQxsvOV8EjnTaw2lT
	 Qa80maamL2QygYfHB5TWIwmNdDecyJfnNMZzrJ+SiiBafP45oM+wDwN3ubc7HgdX4+LWl
	 XZN2hp9YvlzYZFwnVa6zo1+o+xoD06BfgC9W2R7B2AbjhGDOT4WNUqy4RPcMTLgKNy/bj
	 nGuYKWneri8Nr2bxqLdtYEv6strupzgexMQp8WniHFNup8oBn3Ez08yXu382fsDLxEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghvSKstt;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD855606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD855606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ghvSKstt
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so467123a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 21:52:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797573157; x=1798177957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
        b=ghvSKsttU2PZRFp0dK8EyBXUtOvpRBgZIvUJ1BIEp4xffUE8a9wKMETZlIfRoDOlCT
         WTJMZSnicq6lvjFNgWaf9JnQwbMaqaQaV0/+5xR0NyCkp9jxvio6bczgxopYwxoZm+xg
         BeKxdfJq4YYY3EWx4MVF4FvDlrcRSGTjHubt7YnnbBd6Re+dB/iAFsJKXTvOkUlZOQyZ
         YQhObOsUhrOWdgP9ZIFY4dpbtfZFsEJSh6vpc7Rdf4dlQrzH40dwRMwFxEyglZL0x2AN
         dOF96fsty8X0mOYSbnKDvmMaRbGa9jgRquviZRhCCdc5Dt2EQK4jDpICTGr3EWouL3CV
         aL4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573157; x=1798177957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KdixTgQfE469eufLVcjgDMk1MO2RoPzA3BuLu5sG00M=;
        b=UIOKzQFIF2o+u3exqPLUEhX98TDoC3LEGh+kGjt5p4IHXhlbqBZ+o0vfiSrfu1Y7B7
         VJoSL+M3aai/gbxVLLTwTdwWnyY0O6dYlvgpXCKz/Pqh/GCkt0Z2Qu99ISM6HNJ5GjZq
         /dxDG/WMUQ9aWtq0VRHESLynxhseQx86c3nKJnYC0gL5od2sYl7x3BM085q7NqkjHS0t
         HhouwfZfxiJ26+ZUm6asuuMM2C3t6h8AdUoT4MuUKvGPHJM57KaINVAFIJiOfOOKQuVP
         Tx/15CSuN0Sb7NoPlYxF5xWOf/ip7pCEF6ziZ05V7njAunYHBZwtaLOqqSzSqmHq8FAC
         dl1g==
X-Forwarded-Encrypted: i=1; AL+hErGsWtZWyW4HGuR6j5UicIGYWsBakcDW11jj5mTIfvfirTB+hiB7WluD8DCR/05LGD0KQCVMfui+q0l6jmi1@vger.kernel.org
X-Gm-Message-State: AB4q+uEyM4f1BQ6S6ARgpFtvdQR7267pO6ZQ0rWofahMQnk4Nz3El6S/
	tL8a9GRIwaNv0Otrunycq0aid/zgDewnxhn70NY+QX7I3m1LvpEg+7oO
X-Gm-Gg: AZFdTZdxczTucI4nX1U3EZXyFcLNh54YztVeJXbsGbQytOKOaolSXr0IN3sCoITrpAl
	HD+n0higfqOsHoOfuPmVyIW4SPQNh2qVPB/UxKgI/rXOuIvZSvI2jRU35NFr0nnKxE+8eyD8ljt
	/Ap+RhuWASHsYb8ceLkYvUCuiIN+GISlDedsy6pxdya49/29A6pY8TFfqWvSXAYFQqd/s5APO3t
	Mt3Zqid0BFidJF7FenlzHl3OETKB2nKpmEF37GGsQeA8SodoUjCfcXdJhoTz/oBMXyHm/sYuYzz
	vRQ0L/Ww6HJ9GZbJhUVoJoaFyUuj70aGiEH3ywfWAuKQjRV92Hrp5t/G7FJXfsKyfJDErm3SB7S
	2ofIbL7RnREwsn1Fehy7uyCfpX2CVK3FamOALRgZikSt+amrVhWmkvthyvXRN6pRxTG5HWTz0tH
	y3wknQVlTTJO6wPlcHNbnHtiGwFuPgsO2+I1O1fs4dh4haiy/4pgtkTHYrSXNrKqHx7qg3zq4ld
	5/vcMacijFeJ8EPx/j06W/alJqVz8QDdyeieqq8Obgvz2GHwJJWoqU7mdGroymovp0hDDp7aavA
	tpl2yX7dngoeSN0Q0wwXDpK3kT/sAaX+M4pgrz6mjmspKdxVclsvqIyeYN0=
X-Received: by 2002:a17:90b:4490:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b9701cd593mr3187467a91.8.1797573156689;
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm23032889a91.9.2026.12.17.21.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:52:36 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work outside mbhc->lock
Date: Fri, 18 Dec 2026 13:52:28 +0800
Message-Id: <20261218055228.47195-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

wcd_mbhc_deinit() holds mbhc->lock across
cancel_work_sync(&mbhc->mbhc_plug_detect_work), while the work callback
mbhc_plug_detect_fn() unconditionally acquires mbhc->lock, causing a
deadlock whenever plug-detection work is running during teardown.

All MBHC interrupts have already been freed via free_irq() prior to this
point, so the interrupt handler can no longer schedule
mbhc_plug_detect_work. Cancel mbhc_plug_detect_work before acquiring
mbhc->lock (and before cancelling correct_plug_swch, which
mbhc_plug_detect_fn() can schedule).

Fixes: 0c105997eefd ("ASoC: codec: wcd-mbhc-v2: add support when connected behind an USB-C audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 sound/soc/codecs/wcd-mbhc-v2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
index 111111111111..222222222222 100644
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1622,9 +1622,10 @@ void wcd_mbhc_deinit(struct wcd_mbhc *mbhc)
 	free_irq(mbhc->intr_ids->mbhc_btn_press_intr, mbhc);
 	free_irq(mbhc->intr_ids->mbhc_sw_intr, mbhc);
 
+	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
+
 	mutex_lock(&mbhc->lock);
 	wcd_cancel_hs_detect_plug(mbhc,	&mbhc->correct_plug_swch);
-	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_unlock(&mbhc->lock);
 
 	kfree(mbhc);
-- 
2.34.1

