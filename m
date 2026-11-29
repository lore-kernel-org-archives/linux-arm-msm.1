Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915087;
	b=OtcXhE20Ws+XtDvJA0OHfr/enCr7UoR8tPHWYfo+A3xIiVzQkAoiTWTDYOal8+Q51sWV
	 +HEIGwJqWW5lGnoofUbhGAJrGXTs3dy8CL3LKS8dhfG+9zOskHzOqqXWVelIEtiAJt3+w
	 qcLBHwobSTHSDiXNW0WOjOcCBvs8rYuf1tBz0UKMRTZdVBmoqcaIn34Nbq8S7tKL7wk+Z
	 annzQL+PhVJNUZ6mOSijdozQesA1vQE3ki9CzAFP0jg/oQexMKjMVD0vLhVbFhgTdRPn+
	 lXb+7g+K3KJPqZ0Xs9GZbw5iMK038kCKzC/mLEV1LT4XR5qvUiI/v2MjOYdk5ZyAP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hXe4Se6Z8gOayiLzrVb/EIemyRStvmE1YfS9VZngUiE=;
	b=bwWSIlb/3HfmKWmtyTy9Hlj9b3EU6wapvfyauuRoIbQTTmQKxlnjDkoOIXJlpRVScGJ0
	 cjzeOelo7KB4UDmmj2RYeq/zxEKMvCCMCc6FFRraQUkj4P+K4b1+3slvTmCy3GR/tFTAN
	 Phf+iIrCqlldayq6TX3Ld/ORxL4lTMvZpCEDq5IdRPEEnq+h6aSoI9j47b6UG1A67bH7n
	 BzvZ8cmWk++KPor/C6Okjx+vlF2G9oGMdeF7xRG2S8E483njiU+5QUZNCrM/sB1z2DAzV
	 pK5zL4NJ64kLj3mnmWhJg7LIJS5KwEetCJZhO+AHdAhuSHEduBGosxc8u7FA6cUWwig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaeNyDLG;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFBD606A324
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 01:18:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AFBD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaeNyDLG
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a9be758734so5847359f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 17:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795915086; x=1796519886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hXe4Se6Z8gOayiLzrVb/EIemyRStvmE1YfS9VZngUiE=;
        b=uaeNyDLG/54jFqyh80V5Car3SXYPbwTYVpWHQUmbQZzMmhPIFRhchD1Z5CtPrki5A+
         XGRpSIBXxSrlMkLT1gx02i9jx1onTzvmOQIhJTfHTrgr/6HLGBPQvDlLINXl3mTtoBHu
         wCC8u6yZhXJrDiWYqvzXlYrwyd5AVWNIO74OcUlBdhYBWueE8LWR8FnfZ9gZxqC21Fgh
         1Q+db9WWdAGDgdqqBlUohrwm9+UNBH4WRoW6iRk7KNzFOjCnxltGDzHDaxpg7hf0uRHY
         n3jbuGjuWrW/T09t+r0eM+wBFT9K7GBo/uHHRlFWo6xvRWbXzLbkXeJgFaUATxpP4k2F
         I/JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915086; x=1796519886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hXe4Se6Z8gOayiLzrVb/EIemyRStvmE1YfS9VZngUiE=;
        b=h3TemqoaHUz6CORNTOdlTxJrAtlRtlhb4jgoR4WvT+5gg5kn8yxuRdFnLJmP8JFdC8
         mscE6mb+trEK1GJ2CZG85wca9cqp0RvbLHG5LSZYtwDQGa63VrYpYCOFGOgNpbSXrFt8
         1v4Tr8Clf/SUQQM6CuuFw/dfHp5fPECK//PqLkcLACcVX5+VXZF/vQK1FUqAXINqt9E1
         7MvX4R3EON/QZ+I3ulZTPNyg/u+ht8oqOHcLeup7n+lNnyb95j0q7twE/NMK/HNEIkCf
         ycHCQ20wDCceGLWFR8OB0/F/gnGxdTHSHYtghlYjDHsTLnV298m9t7tAlcovcIdNyrAu
         jQ2A==
X-Forwarded-Encrypted: i=1; AL+hErHwHpkT0leH4FcTouzkAPhSM/e5+h+WA9wgaYDQX3rWoB8wXXpRlncwOBPe3PpjYMlUigU2A85Ev6Up4Ekf@vger.kernel.org
X-Gm-Message-State: APuU4Z8LkJjE+jsVukK6psB4u5U1ofx53LmT0GDQV0Ga4bYggI4RQb76
	AIauz6GP51xYryQVXsCydrGfT6Vg/PQiRmLrQsAf7DFGhbLQ98MxDKtd
X-Gm-Gg: AZFdTZeqVQYSVGoijDDKu+YzcLUrziH3Lu1N3qgsLbn76XCeX/P2AkHup3E6YpOC5VF
	gjyyKKBUS1gssppGTAZnEeJYLTrRoSuvULoARrXW63MzAi8PhbI9vdl1duxL8mJpzeTsScopTlu
	2crz1At1vNWQkZzV3qWFuhSsWTTZ0JM1Nhnv95apIAyKkF2+diyIsUn0iK0FvTupkrf19T4bW9H
	m0IbksUeHRl3PqDgXyNtGaNbU7jJAASh+A5qGcxXQX4oF7jJOA4d6KryUePQ+SZJ4XTcXV09sQE
	E6deJ1MvbVtTm1OFLNZOAhh5X4g+mxrm5JalJCmbr3Nkf/lS25oUNzsuGeR5DBS04oslYTcACo7
	KM/8T/uWga+8dL0zpkItfsTF/DuBXRNUf290ErSdW/cA2GGP1GT5AKVQwDgZ0qwQZESHJnQQjQx
	jB4HGGDUfIIbgtB16HbVFiyzaXVHIEGQWs7CyUZ67B98dhr9pZXgPUoCW0tUIJB8OAB4xfqn07C
	omB8xLBaD7Xfrt0Dx+Yf1nyLaMNRYSyb6JCzoDgLEo9fwE3KiAzRHqNzQoEADbHNDvJ3dEQN9LV
	M46YpdH/gUsKp385MELDMgNQache1fx2Bx8CnI8WQne5zzAtnkQr3oupEhsuZUqsajYhqkPFsXI
	7zZ5iOoQF0q7E1deb2iDV
X-Received: by 2002:a5d:5e02:0:b0:493:1004:96f7 with SMTP id ffacd0b85a97d-4abb4c7aa66mr46720589f8f.54.1795915085612;
        Sat, 28 Nov 2026 17:18:05 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm56066062f8f.42.2026.11.28.17.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:18:04 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH v2 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in q6asm playback
Date: Sun, 29 Nov 2026 04:18:00 +0300
Message-ID: <20261129011802.1025539-1-vlwwwwww@gmail.com>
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

On SoCs with a small SMD FIFO (such as MSM8916), a playback burst in
q6asm_dai_ack() can fill the FIFO so rpmsg_trysend() returns -EAGAIN.
Today q6asm_write_async() still advances port->dsp_buf on that failed
send, and q6asm_dai_ack() fails the write with -EAGAIN.

Patch 1 keeps port->dsp_buf unchanged when apr_send_pkt() fails and
protects port->buf teardown under ac->lock.  Patch 2 stops queuing on
-EAGAIN and retries on ASM_CLIENT_EVENT_DATA_WRITE_DONE under the PCM
stream lock while the stream is running.

Changes in v2 (addressing Sashiko AI review):
- Patch 1: clear port->buf and port->dsp_buf under ac->lock in
  q6asm_audio_client_free_buf() and check !port->buf || !port->num_periods
  in q6asm_write_async() and q6asm_read().
- Patch 2: bound avail <= runtime->buffer_size so a rewind/reset of
  appl_ptr behind queue_ptr cannot wrap avail to ~runtime->boundary;
  serialize event_handler() with ack/stop/XRUN/prepare/close via
  pcm_stream_lock_irqsave and check snd_pcm_running(substream) instead of
  using prtd->lock.

Vladimir Bely (2):
  ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
  ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN

 sound/soc/qcom/qdsp6/q6asm-dai.c | 61 +++++++++++++++++++++++++-------
 sound/soc/qcom/qdsp6/q6asm.c     | 44 ++++++++++++++---------
 2 files changed, 75 insertions(+), 30 deletions(-)

-- 
2.43.0

