Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915088;
	b=NG2lilub89NIJguYNz0bOATR38qgdXwVj3OLK+yH1qZqgcp5jVWZIQXf12RWGIvyZmpt
	 67Q07nfNe4au9Yi2SfyhRfkRTqbajXnJQODW2QsV/Tnos1bJRZoKdA4/fOkpTaQeax+hk
	 SUeqs5uSqE3thZFQ3G4avMYbMVJzFe6SRbwQFtgjeeCzNQxPpRprQTz0xJRWnhWT4iSZn
	 Wf0EOfYbl2MCMLkHBHyDiO+/ClBoAPQxDX2Aqw4y4AaP0aGNfMQnhCYN/aEP1vWAdmOhr
	 BibvfR+X1gHFxNhvNeVLDsxz4ra+h/AFnyjmV4ucJEOx3nUFhsocWugSLAu2VfH+etQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sKxlh4EckLo26ofxX7h0Dihaa5iIBpMMf0//2MDtIDA=;
	b=c+mCn/K01CFypMmZEwIrbDt35jOph6Y+NY5/hYk2J5OyB7UaVr4mhP0viOBiywOA2Rrm
	 oOAQEEYQHV3KkvdS5R8UDAkTEhL1VMPJhtdtZGyjsgPByH/0tpNj9gzfXcWIlL95jDFDk
	 TxFj20ZwhT3aNsoIWUrwNCG7XtZHqvRNf6Z1tTDyzi0xH3yvWm88d/uhWMcWAIZ9iTk1H
	 iiuBNtqrRwlRqAgXPxuAr1AMC6s6ZI3C+vY7FdXIwGkJmEqjcUNIwIowbs677cteW/LfC
	 gGdQ571WxWBWAacd7mX933nKZwXo+Xtc8xPLcpX6pUGu8qF7ENdwP3EOUxWtsIoZonA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU4PFXuw;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89392606A333
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 01:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89392606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aU4PFXuw
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so8413151f8f.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 17:18:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915087; x=1796519887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sKxlh4EckLo26ofxX7h0Dihaa5iIBpMMf0//2MDtIDA=;
        b=aU4PFXuwal0STOreirJjDRrvLmlBcLxo134sHCQgzC3ZuRT9yIkz6K6IHu3usaqkTo
         IRNofO7twcHSHIwssrg7mzVSxcbrm+FpjPogNqMxP+tHebNy1l3nMm8PpYjuxjoGUi/z
         Y5YaBnRTjqhQRJu+MYtzIwuhCo6KwNFA1+ubbgmhFaxwtldJ6U4FtFC7VPDP8XDM8mwF
         XC9INTurEM8tsCaTuNToZUTxVwZEqCz1dtsRIorlEGMLzObRgr5Op5XjaXBlfi6Qn8Ol
         bH0bUfuZebMom/0kX64tmATI3IjHuq8qiQ3NZsGuVOTHDdr0dUk362Seuj0PcWQDJ8Uy
         BmoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915087; x=1796519887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sKxlh4EckLo26ofxX7h0Dihaa5iIBpMMf0//2MDtIDA=;
        b=pl51I3D3fNxgDsDSX1g3YbguFsfklFX9mpi6DOHY694sM6taqeKEm0kb/c7+q0pD1w
         LDq//rDxEqJqxWSPzUwoKlnCKaEmZNFj26KKHvoFnFJ08L13BbaMyKi1RvnBy2PX7wTQ
         ToIzooem5+hfBYi7BQDn6+f1CW1zAv2dKo+hOWtc83n9VyYqJG34jJZraykHW8bK9jyh
         2XjgOgYS4FnxHroLEr20ER2MGlcbCup2TLsGv2X3Kk/VVNbaAtML9+0aaMPOhjL530Xg
         yLJZnigvbKNac1cEovsk9KJ5yGkmycIpjtnUFp5XkeQRW8YIGHV5tqYNtsvOu6KejONI
         EMLw==
X-Forwarded-Encrypted: i=1; AL+hErHC5VEDwWyorpCrGiaW8OlnFg6JGbi4praT5KEH2+LX3gYsGLDte2U3evPU9IUELy6GCmHDn/s5/hicNgAb@vger.kernel.org
X-Gm-Message-State: APuU4Z/3RJtits6EItXfxDfaR2OiqEvT3R2CNi7V7vnj8ZpRhLk3P+t6
	OXrhPvDT5mOyMpykZfV6eJr3zDNoUhf1NqgBGBNBPaU2zvrPOdiAES0D
X-Gm-Gg: AZFdTZeuEThUfe1ja73BI5+RvLCioUx764a9nSJ1y0rekApNrdDNYUlyRh04jn2hSoO
	ADVahKo9DOyHaC2ng5LVyVfxH3nFKhY9ITzXPPoeU11X1Ag2TD/oaBB9EaHi0zJxdQcAOcqOych
	mvlFizyBF6ZStiUFrfVIMkjSJm0+uZphlesRXAkJfanwT8ZZYZA80CzHvSTjxHQR2JAgpqVl0Zu
	OyHDGYSM3J+YNWCB2/XxYMTbCNkl3yA8Zk8eGZOJEuH8VK1EPyna+sz7bPL7YXuJZ/S68Nk+WM6
	OIDiC/sYS4vfPpdAqC+Te/qfmyBWMixN5olTCGOD/qel7oiyHZTK+GCwHU09VdXQp9GvTnH97K1
	uIIx1483PWzCdcYc8l4pPqgKeMrHKkwv5ncsbzHn2xlmija8cjXe8SUX0P5zTLjKYZb8oppVM9w
	kUsZDSrxq5EHUqnIvSg6mRK7VGle3ExpVnKpizGU7bmjII9d0unjCpKAzWD7Qtc4XHP0GXq0UXU
	mh6a0EH1nqSpyY8wDbCeOQJl8uXkK1uvLNWHmmDMnICB9jVj1jj9eVox+jfGJaSmEkThyX1ziwz
	IXdDg3QagN0zaPWulSKlDM6XY9PXA/ZBXjYEu9IdHyKQsHmhCcfOmAoMGFfDL531PUR84OOINZE
	=
X-Received: by 2002:a5d:5d0c:0:b0:4c4:64b0:9378 with SMTP id ffacd0b85a97d-4c464b094aemr850486f8f.56.1795915086792;
        Sat, 28 Nov 2026 17:18:06 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm56066062f8f.42.2026.11.28.17.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:18:06 -0800 (PST)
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
Subject: [PATCH v2 1/2] ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
Date: Sun, 29 Nov 2026 04:18:01 +0300
Message-ID: <20261129011802.1025539-2-vlwwwwww@gmail.com>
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

q6asm_write_async() and q6asm_read() increment port->dsp_buf under
ac->lock and release the lock before calling apr_send_pkt().  If
apr_send_pkt() fails (for example with -EAGAIN when the SMD FIFO is full
during a playback write burst on MSM8916), dsp_buf has already moved on
even though the DSP never received that buffer.  Subsequent writes then
send out-of-sequence period addresses and tokens, and any retry skips the
failed period.

Hold ac->lock across apr_send_pkt() (which is atomic and non-blocking via
rpmsg_trysend()) and only advance port->dsp_buf when the packet was
actually accepted.  Also clear port->buf and port->dsp_buf under ac->lock
in q6asm_audio_client_free_buf() (freeing the saved pointer after unlock)
and reject q6asm_write_async()/q6asm_read() with -EINVAL when !port->buf
or !port->num_periods, preventing races with concurrent unmap.

Fixes: 68fd8480bb7b ("ASoC: qdsp6: q6asm: Add q6asm driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v2:
- Clear port->buf and port->dsp_buf under ac->lock in
  q6asm_audio_client_free_buf() (freeing the saved pointer after unlock)
  and reject q6asm_write_async()/q6asm_read() when !port->buf or
  !port->num_periods.

 sound/soc/qcom/qdsp6/q6asm.c | 44 ++++++++++++++++++++++--------------
 1 file changed, 27 insertions(+), 17 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6asm.c b/sound/soc/qcom/qdsp6/q6asm.c
index ee1930e41..54408fd64 100644
--- a/sound/soc/qcom/qdsp6/q6asm.c
+++ b/sound/soc/qcom/qdsp6/q6asm.c
@@ -427,13 +427,16 @@ static int __q6asm_memory_unmap(struct audio_client *ac,
 static void q6asm_audio_client_free_buf(struct audio_client *ac,
 					struct audio_port_data *port)
 {
+	struct audio_buffer *buf;
 	unsigned long flags;
 
 	spin_lock_irqsave(&ac->lock, flags);
 	port->num_periods = 0;
-	spin_unlock_irqrestore(&ac->lock, flags);
-	kfree(port->buf);
+	port->dsp_buf = 0;
+	buf = port->buf;
 	port->buf = NULL;
+	spin_unlock_irqrestore(&ac->lock, flags);
+	kfree(buf);
 }
 
 /**
@@ -1541,6 +1544,10 @@ int q6asm_read(struct audio_client *ac, uint32_t stream_id)
 
 	spin_lock_irqsave(&ac->lock, flags);
 	port = &ac->port[SNDRV_PCM_STREAM_CAPTURE];
+	if (!port->buf || !port->num_periods) {
+		spin_unlock_irqrestore(&ac->lock, flags);
+		return -EINVAL;
+	}
 	q6asm_add_hdr(ac, &pkt->hdr, pkt_size, false, stream_id);
 	ab = &port->buf[port->dsp_buf];
 	pkt->hdr.opcode = ASM_DATA_CMD_READ_V2;
@@ -1552,16 +1559,16 @@ int q6asm_read(struct audio_client *ac, uint32_t stream_id)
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
+	}
+	spin_unlock_irqrestore(&ac->lock, flags);
+
+	if (rc)
 		pr_err("read op[0x%x]rc[%d]\n", pkt->hdr.opcode, rc);
 
 	return rc;
@@ -1657,6 +1664,10 @@ int q6asm_write_async(struct audio_client *ac, uint32_t stream_id, uint32_t len,
 
 	spin_lock_irqsave(&ac->lock, flags);
 	port = &ac->port[SNDRV_PCM_STREAM_PLAYBACK];
+	if (!port->buf || !port->num_periods) {
+		spin_unlock_irqrestore(&ac->lock, flags);
+		return -EINVAL;
+	}
 	q6asm_add_hdr(ac, &pkt->hdr, pkt_size, false, stream_id);
 
 	ab = &port->buf[port->dsp_buf];
@@ -1673,15 +1684,14 @@ int q6asm_write_async(struct audio_client *ac, uint32_t stream_id, uint32_t len,
 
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
+	spin_unlock_irqrestore(&ac->lock, flags);
 
 	return rc;
 }
-- 
2.43.0

