Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944034;
	b=zEDD9I3t05BQtTBkRh1WsIptR36sMSUfAGKke3lxZxr9gsc9kfekIetP2fAe2kPRDld+
	 nxKjNEY7YBcdCD/ZnboAtUV9fwEDpQoFPtIlUPRyEmVJdIA4BvGxnbpiHEExQ3wkkY6nu
	 527Ju3geojR12C2C65y+2Ww7epzXiI0MEi3IS1HKPncs6mL4eRQa2ooipEaLQvEQEBKw8
	 mcZT3QxxeF//teyH3RgInO/ZiLzF5Q5yMH+gVMzUydzy6jHxGK+AGU1QtxvY6mY+629Y1
	 PzDTkS37MkVDnNPoIH7YVdlO2DmD7dnH+X6QzXHkp1de+LhVg2iTVEkxdcL3tISteGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/JXmKae9l6LsAh5gG/d1SQhhp/tgnKrE+sYHjvEo3g=;
	b=4DPD4ZNXX6ThZgaqqAPtkH+dUslq9pEMFL5ENWdrawnWxUq+MHHJ+57SJKwBNRMmkks3
	 vyz+ylsK//+2ug03/cDa9b3e7KwY9UpPcdITc4jor5jbwAQdjERYyZ5K/taAaSqbBvoAH
	 pCcWbgtZ/FXBQNZ3lnWuhtGyUXD0jPS9jVFNEnFjQ+76vVxIDPOQxUe+y2CVMLoz6VNNF
	 rI1JHHdA2Ar9z2N3j4xoN/KuCgYu2NOEhFHj5XvapXrJopkLofM+Gv7PSPgvVXt/5lVfp
	 2iIB6rYo+7tlAyiLCfddKoLASa/RtVM9VXJSY1afPI94lU3lJdvBL3qVGBk7854tftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxz2av0E;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D89606A336
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 09:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D89606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kxz2av0E
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3edaso6387494f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 01:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944033; x=1796548833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/JXmKae9l6LsAh5gG/d1SQhhp/tgnKrE+sYHjvEo3g=;
        b=kxz2av0Ei3fDPxtYupTdGk4vGQiwa+TJ8l5OgqgB9UNLo7ZuDKZu4C85oRP3ykY7br
         S1Bs92l1PG36yIloIvDoNFtKuo5t8ZQDggQ3DE1EjtDwdba8Qs7ttERHWBjEteeCnsSi
         Ht7xpOdWfpCUXSc54Xgj6JlLVLKtCPmWaAq25kbWCrfR4NSDeAgEkLxo5oLzhgSyCSsp
         Yp6gadrkOldeqqLfYiRnJpjOut45dAqWZuL4awVSQ2OQjJCpjdl/yqP5Dq08JujrqgC5
         GEPvIZ8BCl80Dz0b0pSF932W5vt0ydfwM3qpALoelrimkPWajSnUYekwlKROB2HND/Q9
         4Aug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944033; x=1796548833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d/JXmKae9l6LsAh5gG/d1SQhhp/tgnKrE+sYHjvEo3g=;
        b=ur0ERn0Os8EVGp7seolKMxVKwIdgZoB2obUMbrytcTn0wanZSjuFfHTPRg+MjCJTzd
         +RclPSlwlg+YZcW7AveTYQv0UpgbXlDKtqe7MrsahFMWNginTJpMGPLz4FULOrHMoqdW
         4lYQHPg/xrNKjACi7DdHipOAFtM69nJ26ACjXYQo0ZNHmwlbC7mIaVrDkoaJGU3MZMoi
         aX8lBsbO9lj8BxdvU/YjE+iFXkMY+StAbxwSWwgGXG5PnoKzZVjtdBX8ygbIZRO0EZlm
         dIG9ITbQmUxkG8Be2qVsPRSMISXEgLjFJdVDRT8XvLfT1lBUiwGb/l6I0lXp/0k/9E5n
         odDg==
X-Forwarded-Encrypted: i=1; AL+hErHb900qJhQaL8KD73ZsV19jdoumjYZL37VYse55fqB1lZMdnCGXGLxb5cunSVNHUlL7tf/JSGLtgf88GsmT@vger.kernel.org
X-Gm-Message-State: APuU4Z+yXGn4SNl1DMCNHe169VRcDG+kU+yu1VeVqKruLBTeiy4FyGOi
	YH+x2FqBn72+90Npnzo0awVKbmLRep6FShv0J1iB39YZ2F1FsapzQ8bL/08Xd/bhAoIuPw==
X-Gm-Gg: AZFdTZciQFtY/Vc8RsQKECfZ4T4Yx+71d4iD9Lc5YL0/26llSFKu3v//DCuCJ2cf4Cl
	6xTfAi1eI+U3BHmq5B40E6Vp/aNXVZ1m/+0Hy1hxb5+ngiyoVtAgU5dW+WVMzky2Z4JqmNoKupc
	lQcveUAuIJhjYqIFJrbrwOstUIxaBLF+B4F55sWBsd+3599Gf91ZTYX4lGOMUTgncFC2Z8aJH2B
	e7e/h2y7jb86vh5HdBx+V6fX8bnh+wChtHA0hp7ZSapX7eTvSLNC3U9Sj0Y6o7zRv9dRdr5LcB8
	KK/vAmb2fynsm4RDnR+xHHfGobbFZHt0Prr20XpoD6bZ+5RrgSd6SsqcBEfUFu3Uacf60GIP2FX
	vOjy/wZA9IULCWXnGjcM/DnJuzzp0Qtt4NMnzTIKC/nTLyJQ9Oci4aMwPhgnwcSn7SOj7xtJkiJ
	P3OcbYQQy+NXw6LRHnwAlZU9RFhRc7WVoJp1d700X6dxMUNsW1FQlbs8FnkcLTpsdUpHwVR/bJU
	rwtS5GQ4TEMnUZqFXsdzMejVN+Tti+HjtOoierqTIhJOUL8j9e0+vCw3uMKTcQjJ/r8l/WDae1B
	920y5CGWGQa8rOE5sRf/ImwxYWbwZ4g2fG3AZ3EsJV7hhMMJ61JmOjnNI/2DwoCiqzXgqIdxeJ4
	=
X-Received: by 2002:a05:6000:26ca:b0:4a9:faef:7aae with SMTP id ffacd0b85a97d-4abafd02fdcmr64172712f8f.5.1795944032682;
        Sun, 29 Nov 2026 01:20:32 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm60800423f8f.39.2026.11.29.01.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:20:32 -0800 (PST)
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
Subject: [PATCH v3 1/2] ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
Date: Sun, 29 Nov 2026 12:20:27 +0300
Message-ID: <20261129092028.239529-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129011802.1025539-1-vlwwwwww@gmail.com>
References: <20261129011802.1025539-1-vlwwwwww@gmail.com>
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

Fixes: 68fd8480bb7b ("ASoC: qdsp6: q6asm: Add support to audio stream apis")
Fixes: fdbb53d318aa ("ASoC: qdsp6: q6asm: do not sleep while atomic")
Cc: stable@vger.kernel.org
Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
Changes in v3:
- Fix Fixes: trailer subject for 68fd8480bb7b and add Fixes: fdbb53d318aa
  (reported by Sashiko AI review).

Changes in v2:
- Clear port->buf and port->dsp_buf under ac->lock in
  q6asm_audio_client_free_buf() and reject q6asm_write_async()/q6asm_read()
  when !port->buf or !port->num_periods.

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

