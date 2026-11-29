Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911597;
	b=QocHEsTicM9UkEc4C+7p/3SaAutvs+CcFEHDCmjHBRJDzMuNtvhawVd0b3pAlu64oL1P
	 BpRSTFjeGfmcLg78srR/syo6D+ls1Y7yAUVhm5o2khqha2/M1iU93DvPi1SgPci4uLeeY
	 xUHDBJ/zvyTZwexc1ygGDN0Dk5zTWdhJ+N2QmeUxWb2SMOgfsJoaOVGSx/xqAgrP2+oH+
	 x8K0CN6amdxK54N/8/C1j1oKGy8p8zki59x5fpcsU2b7ILcbU3+MiyJjCEAdk5tJPhxFx
	 Cf+Pc4AHLXnT2DW256+aov05XPKGwJ243nWhfVyaG/w7TuMwokZmKzqXfipgwtd7qtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k2wxmhv6iKeBUcjM0Ad8mVlQNmPadE9RdMepI0RA4dM=;
	b=iPXe7MqAxCwyaxADEzLNk5b2MrbNo2GhagmG+FaWyM34NQEL4fy/QmhxO9XW3fO0VADE
	 Gat7DSQdaQzHlWoxOCB/PiXEMfRxFCaOcBfXAtHjR6OReFmwVNGH+JX31TkKoqqabBpLk
	 xfPTZ60lG3bDI414txodok3vtuROPtftepgrHroeKGz7Lsr0a0nWYWskaZO4f2ORD5EvQ
	 tgsAsJfqtsMNkuHo44cDc0wCf0r763R6HGgmR0c/EXC3S2iZDFpdirR/q1VoYbGew57tq
	 7xkCGfVNerphs3vYjJXd9gyNf/ooClHvQYHDoY+YqVTuBzhtCBB0vDN//+rvX7itY6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQznylAj;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFB5606A33A
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAFB5606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQznylAj
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so5044712f8f.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911595; x=1796516395; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k2wxmhv6iKeBUcjM0Ad8mVlQNmPadE9RdMepI0RA4dM=;
        b=cQznylAjI9VDcE30aH8aUIKlVtLVKRZC5J1/Lb/QkyT+bSUY4qTBAxkBcDC/lwLmdX
         2Y4gXQyl0iXSRPt5TBrcaFWNLjGKLHwkmyBmcUuvDsEuIHVygRyWxebXJ+XDrScjecNj
         leocvHP+OVG+DKIU+rG5mzrSaMS+dSUYA4t9BrO53ZHm7dXmG5aqGHolNIYBOxSEEKWu
         /lPRqTTjtz1Mp3Z50Np0lclyQFjG5awgNKYjIrtXVeNVfDrq9VSwd2jEBbJDSK71nERT
         dV7DoZSqiJKgR+lt8eN2+X+yhPFLNFODKC9Zln5B4TBCe7phqBQ2hPSPtp4YqTttEnri
         /cYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911595; x=1796516395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k2wxmhv6iKeBUcjM0Ad8mVlQNmPadE9RdMepI0RA4dM=;
        b=eK0uM7C8naa8KQq4v78eoOhRNFC1ek8ZXiIRFetMWLTsWQf5vZC0+BZoslC/LTMtnr
         Fboqnm022+Ryhzxc91NCRa9qHk/xncOMvbFX2RI+a33zG2f2qKo5vHJwW02DC3GEckXn
         tSoxB53HT6Xl5AfxN1WfcEA4Ic1hXXczDvAxCLy18Y3mz5Dlwfa4W+dJydb/jqvdDy++
         k98cyqHFHpgBuJhOq/rdRhvHvOf20sxUM5aKlybttp5RurQ6Ga2xmSEu7U8j7o852J3J
         IqBNoK9aI+pHV9sG+vHfgH1fxlHxgcaDJefvLyz7lH7wa76ysWQnvjFex3ahxYbgYLxy
         jn0Q==
X-Forwarded-Encrypted: i=1; AL+hErGuwOi3TL4665cYLfkGfXpwKLwmgdgpNtNZWwDaazy/Gekkuo26vGO5R9sKhR93p+l+XNfX7C6rlWiHdgfP@vger.kernel.org
X-Gm-Message-State: APuU4Z/1/qJHCw8SK9+h19KMINSzeSinONgjder4jf4r+45bREcCQY2N
	dF36VgCt1daFhI6ETXojprT15DurQg1Uv3bGSlSUTXpVNx8w9JI8N899
X-Gm-Gg: AZFdTZdAYdT6UjwuYa4JIaXQoMgETbdnzQTDnV2R78GCJVv0glwIlBj1rG6G5NSMK6K
	Mj5+e/skEWN/BNdBqCSaqz3GFKxL/PazEQP6jf4vZIP+PSOLTCRgoG2yJ6uwxH8+BLARsMz3c1V
	6qFEa+bMKbU4FcAUMheDjz4qa1Bgp3J50XNTwJrnm+igIm1VnbrBW+hVmH4QttcpYj0HbhTsLtQ
	tkjMpCciGKTrA9epxQylIVqIyloXkszc6ieWXjxclwjoIsgVAcaj/VSWFqTU6clZDOGt11N1BSK
	r6/oajv9eF3fivmv1lytoeGHBekjcL2Zv4Iu8XM42mfHHFkNxIXpBQWjWyvpxaBv803PKaBM/6t
	TvWLsy6DZnjvxfmigPfuwNB6kHcEwQQiktnZXvCeKHr4tdfuldVduqqFVywZNHvJT7ft2mIx4zE
	Tl50TOPksmRRD9cwgm/cba+CO96V4worIQK1UyvkzrhqTZDhE+RC3Pgt5GfXXIKRwTvzMRiEXAT
	Vf5gWbG/p++/t5Fpyt9mgntDP7CBhHdTDBxF9cJUjXx1tAAcjeJqjfkDlVm2x0+bRCwZL1kL+WQ
	5rBt+MUanpzV67uPmOM5ZDdeJt9DExZH5rlSOIXMKUHye47ofOLTb+BRkA2/xsiRjXtzGrrw/Q2
	W5u1Ab9K9kUTnxJqziC0B
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr703514815e9.12.1795911595135;
        Sat, 28 Nov 2026 16:19:55 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1090245385e9.0.2026.11.28.16.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:19:54 -0800 (PST)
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
Subject: [PATCH 2/2] ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN
Date: Sun, 29 Nov 2026 03:19:51 +0300
Message-ID: <20261129001951.991080-3-vlwwwwww@gmail.com>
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

q6asm_dai_ack() tries to queue every available playback period to the
DSP in a single burst via q6asm_write_async(). Each period sends an APR
packet using rpmsg_trysend(), which can fill the small SMD FIFO on older
SoCs such as MSM8916 and return -EAGAIN. Currently q6asm_dai_ack()
treats -EAGAIN as a fatal error and aborts playback right at start.

Extract a locked helper q6asm_dai_queue_playback() (initializing
prtd->lock in q6asm_dai_open(), which was previously only initialized in
q6asm_dai_compr_open()) that stops cleanly on -EAGAIN without advancing
queue_ptr, and call it again from ASM_CLIENT_EVENT_DATA_WRITE_DONE once
the DSP hands a buffer back. Also wrap queue_ptr against
runtime->boundary so long-running playback does not underflow.

Tested on MSM8916 (Samsung Galaxy A3, SM-A300F).

Fixes: e386c2cf3df2 ("ASoC: qcom: q6asm-dai: schedule all available frames to avoid dsp under-runs")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 sound/soc/qcom/qdsp6/q6asm-dai.c | 58 +++++++++++++++++++++++++-------
 1 file changed, 46 insertions(+), 12 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm-dai.c b/sound/soc/qcom/qdsp6/q6asm-dai.c
index 57cbce2bb..a21b93c3e 100644
--- a/sound/soc/qcom/qdsp6/q6asm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6asm-dai.c
@@ -179,6 +179,42 @@ static const struct snd_compr_codec_caps q6asm_compr_caps = {
 	.descriptor[0].formats = 0,
 };
 
+/*
+ * Queue the periods the application has written so far. Each period is one
+ * APR packet sent with rpmsg_trysend(), and a burst can fill the small SMD
+ * FIFO (-EAGAIN). That is not an error: stop and retry when the DSP hands a
+ * buffer back (DATA_WRITE_DONE).
+ */
+static int q6asm_dai_queue_playback(struct q6asm_dai_rtd *prtd)
+{
+	struct snd_pcm_runtime *runtime = prtd->substream->runtime;
+	int ret;
+
+	guard(spinlock_irqsave)(&prtd->lock);
+
+	while (prtd->state == Q6ASM_STREAM_RUNNING) {
+		snd_pcm_sframes_t avail = runtime->control->appl_ptr - prtd->queue_ptr;
+
+		if (avail < 0)
+			avail += runtime->boundary;
+		if (avail < runtime->period_size)
+			break;
+
+		ret = q6asm_write_async(prtd->audio_client, prtd->stream_id,
+					prtd->pcm_count, 0, 0, 0);
+		if (ret == -EAGAIN)
+			break;
+		if (ret < 0)
+			return ret;
+
+		prtd->queue_ptr += runtime->period_size;
+		if (prtd->queue_ptr >= runtime->boundary)
+			prtd->queue_ptr -= runtime->boundary;
+	}
+
+	return 0;
+}
+
 static void event_handler(uint32_t opcode, uint32_t token,
 			  void *payload, void *priv)
 {
@@ -192,6 +228,9 @@ static void event_handler(uint32_t opcode, uint32_t token,
 		break;
 	case ASM_CLIENT_EVENT_DATA_WRITE_DONE:
 		snd_pcm_period_elapsed(substream);
+		/* Push the periods left behind by a full SMD FIFO */
+		if (q6asm_dai_queue_playback(prtd) < 0)
+			pr_err_ratelimited("q6asm-dai: Error queuing playback buffer\n");
 		break;
 	case ASM_CLIENT_EVENT_DATA_READ_DONE:
 		snd_pcm_period_elapsed(substream);
@@ -321,19 +360,13 @@ static int q6asm_dai_ack(struct snd_soc_component *component, struct snd_pcm_sub
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	struct q6asm_dai_rtd *prtd = runtime->private_data;
-	int i, ret = 0, avail_periods;
-
-	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK && prtd->state == Q6ASM_STREAM_RUNNING) {
-		avail_periods = (runtime->control->appl_ptr - prtd->queue_ptr)/runtime->period_size;
-		for (i = 0; i < avail_periods; i++) {
-			ret = q6asm_write_async(prtd->audio_client, prtd->stream_id,
-					   prtd->pcm_count, 0, 0, 0);
+	int ret = 0;
 
-			if (ret < 0) {
-				dev_err(component->dev, "Error queuing playback buffer %d\n", ret);
-				return ret;
-			}
-			prtd->queue_ptr += runtime->period_size;
+	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
+		ret = q6asm_dai_queue_playback(prtd);
+		if (ret < 0) {
+			dev_err(component->dev, "Error queuing playback buffer %d\n", ret);
+			return ret;
 		}
 	}
 
@@ -395,6 +428,7 @@ static int q6asm_dai_open(struct snd_soc_component *component,
 	if (prtd == NULL)
 		return -ENOMEM;
 
+	spin_lock_init(&prtd->lock);
 	prtd->substream = substream;
 	prtd->audio_client = q6asm_audio_client_alloc(dev,
 				(q6asm_cb)event_handler, prtd, stream_id,
-- 
2.43.0

