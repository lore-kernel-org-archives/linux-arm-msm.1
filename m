Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911596;
	b=nk6xN3WAJmNYXEEJv4WLxHUtN0ty08XNaUIbnKPp8lcZpoNbPkHM/p+vdfW8NJ2ven2L
	 rEz5NOVyCFFvmLTTP6gNU1Rph1VotCmwGxl2fweyEnrRCGMUCKWgaw6v+YcsLWCZSccLM
	 6gYp7u+bV7OnCicXAoJS4oNThtSN9R2m9uGlKvJ8WZg/w5GQ+fhrBTbTnwcdYYUim+qDJ
	 0VMpbNG5k8xIQQqQTEwbz7bGAKbAFFeFdVZzkm7HY1EUSnSQrqMXSKqgDFluY4XV9GwjJ
	 5cWyJLZGivXeTB8YetkPyEpA+caT3+MZYW8csEyPC6JfgCqQlxelXwRWgjeePy3Em0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
	b=dwAhkUzUsV3I18ypZ0TEeI1QEi1EOk1wPViCOy9W3kUa5KnS3WLuI8SJcm57ssSTSaeS
	 aNtmWrqCcYMOv25eU01YGdpE4wM7oUZlUzjXHe2woLGrDK3EAxAer2FvPkoz9MsBdOtfm
	 tUVqfI9oNYDWZJJ6LBr4K9lTWI1Z/YSxT0n3NDo89wr2gGaNrbQwdtlJxZaKJi+APmaxi
	 WUIKGlyYA/IR8pDkf4jC2fw1zNDLqTnNmxfoijjyKbyE/s0E250mabRJsGNkexvLyrWNn
	 /gT9ko39RmeDBg4VLRzseQ7MsFrr8TOGRpp39jG/LWlP9qu5dQmyu9kmIa9IzqlPqDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N6RyA/En";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0B9606A32C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE0B9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6RyA/En
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so87513185e9.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911594; x=1796516394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
        b=N6RyA/EnaIjGIKOru2P4iCqv5Bj4SRZKXU5Z7Wo6LgQzSaFF+7NFrm8dXOFTI7DBeb
         PHBZTH+5SMKPD28o4m+nMpb4Sv33AkGgcTZ78HfnwETa/Jwj6YTbY6TUcoP/VyOgt9V6
         vXvJdsABi1Mk4Ae/CHJ8URQL3fgxz5s3iz49wuxImp7Y54hDnq/rpwCJSBlt23UQJ2kS
         fvp1iYZUNCyR4YZkqzEtSrYv6wAM0pcwi9CvODlhSuCimuvCFhvxugboTCoT6YzDqyci
         6PHgRgQ5OpSMEV4fRJcfvawWA1/XeYDi9jPxX6X5CAq5wDhYyxEd1bZXugnZAFVOLAw0
         S45w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911594; x=1796516394;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vIb7PFB3Vvjd6NGUSGKN/0y9UR+WvhRQmjMK15YPacQ=;
        b=u2Js6imvEMqZHnvbOMu1xOlyfgESS/nRrV55zwE91PYswEh8Sg2JO5iKDsB6AwFntl
         rhBK3e8DUjKcfJCJf4Gr+/Bt3g7pHYZnqZ92aGHqGaqkS2Aa82P5b3YckaShEyT7N37D
         l+q3nR6szxhNHLZw9eHhLQ7JieQDrvA+ALolN0qJKzas4Rpbg5zh88nc2MV25GM2VFcy
         23NXe8/KePPIwberqpdE9yrU/ln2ToYQTtvhbo8ksDCnL+nKnltcZds+SMlHpwBpxwXR
         EpHPp2S3VoFNdOQkXK+a5WvLEgqhIoamJUjSM9Qo100qquy5PqVADDrLTad5OomnLwOP
         vIYw==
X-Forwarded-Encrypted: i=1; AL+hErGe/Cqr8zhTSO9lTc74cE+GSiMscav08crEHL3I3OeAWS5Gl0dFXGLF3o89ylOrAtyqFsJlswvkkzJJK0aQ@vger.kernel.org
X-Gm-Message-State: APuU4Z9axYpEU/Uwxzu+JQVotuHrwx0Khen977Rt/lRpMVLdNU3I0E2O
	6/3f9zK589237QYkypWm82jWvpN7LwoDJI5r8kKy5yLmCzESo2NIRkhk
X-Gm-Gg: AZFdTZej9vh7EwW4gaoXFChjorJlSwtitmGoV9A94T4i7OuxlDln+i+mAqxAR24CCkm
	ctLmKwX61fib1KHlwyBuiI6b3eaEe1in4aqCj2fjiYYEya6kH/VU8DRWP0nLaSrd2PNknr/kKvH
	5PqwNbBLNEzdj9z/28zRzakcchCg6xv+nGUW8jydnWolSWvU+Wc2EzyRLFVIAVoaTpyF5b9u7Re
	kESUhc84gr0BoZGovszNL98kLZKdef8uTWN8UEIysUvjmnOxivfCu8TL7lAGH3zMiUIdRvFM7pr
	FflLZRfaFpUkQQO6BORB9nb83jhsbwkodCxzLBbM/2kQVlwzysbPgK0D5xKP3sbzrSoyiM2Szft
	41Q9vW7Craj9PDISQm+DUKUFQ4LylrSzHK3O5LVRgfOrnqlfAL3fvzwBgFqvPPrjTDcjY6s9TIY
	zB1DG3l++tM9TjBTjhl7HhVyeh0mODF21o9WDsVqL1Il5XQ0mJNuNj1UP4/IEVskBojd3WqgYYm
	jFV7qhZjGR8FOZYFGxIpvAE0U6c9LhZ6lH6/TZ295zQwWXXYAWfNoElEXLc+4ZCUCLNT9YKOOb6
	SmQXnnM8wQUrEuiPq+G1AnXac5rawHNB+jtvau4TKr5aOHgcC3C/zM1JO7vYsNjGCGit46vVmB4
	=
X-Received: by 2002:a05:600c:c168:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bb889238f1mr572775485e9.20.1795911594049;
        Sat, 28 Nov 2026 16:19:54 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1090245385e9.0.2026.11.28.16.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:19:53 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
Date: Sun, 29 Nov 2026 03:19:50 +0300
Message-ID: <20261129001951.991080-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001951.991080-1-vlwwwwww@gmail.com>
References: <20261129001951.991080-1-vlwwwwww@gmail.com>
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

Both q6asm_write_async() and q6asm_read() increment port->dsp_buf and
release ac->lock before calling apr_send_pkt(). If apr_send_pkt() fails
(for instance with -EAGAIN when the SMD FIFO is full), port->dsp_buf
has already advanced past the unsent period, leaving subsequent retries
permanently off by one period in the ring buffer.

apr_send_pkt() is already atomic-safe (it only takes the leaf
adev->svc.lock around rpmsg_trysend()). Keep ac->lock held across
apr_send_pkt() and advance port->dsp_buf only when the packet is
successfully queued.

Fixes: 68fd8480bb7b ("ASoC: qdsp6: q6asm: Add support to audio stream apis")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 sound/soc/qcom/qdsp6/q6asm.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm.c b/sound/soc/qcom/qdsp6/q6asm.c
index ee1930e41..d4c1cff3f 100644
--- a/sound/soc/qcom/qdsp6/q6asm.c
+++ b/sound/soc/qcom/qdsp6/q6asm.c
@@ -1552,17 +1552,17 @@ int q6asm_read(struct audio_client *ac, uint32_t stream_id)
 	read->seq_id = port->dsp_buf;
 	pkt->hdr.token = port->dsp_buf;
 
-	port->dsp_buf++;
-
-	if (port->dsp_buf >= port->num_periods)
-		port->dsp_buf = 0;
-
-	spin_unlock_irqrestore(&ac->lock, flags);
 	rc = apr_send_pkt(ac->adev, pkt);
-	if (rc == pkt_size)
+	if (rc == pkt_size) {
 		rc = 0;
-	else
+		port->dsp_buf++;
+		if (port->dsp_buf >= port->num_periods)
+			port->dsp_buf = 0;
+	} else {
 		pr_err("read op[0x%x]rc[%d]\n", pkt->hdr.opcode, rc);
+	}
+
+	spin_unlock_irqrestore(&ac->lock, flags);
 
 	return rc;
 }
@@ -1673,15 +1673,15 @@ int q6asm_write_async(struct audio_client *ac, uint32_t stream_id, uint32_t len,
 
 	write->flags = wflags;
 
-	port->dsp_buf++;
-
-	if (port->dsp_buf >= port->num_periods)
-		port->dsp_buf = 0;
-
-	spin_unlock_irqrestore(&ac->lock, flags);
 	rc = apr_send_pkt(ac->adev, pkt);
-	if (rc == pkt_size)
+	if (rc == pkt_size) {
 		rc = 0;
+		port->dsp_buf++;
+		if (port->dsp_buf >= port->num_periods)
+			port->dsp_buf = 0;
+	}
+
+	spin_unlock_irqrestore(&ac->lock, flags);
 
 	return rc;
 }
-- 
2.43.0

