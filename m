Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944033;
	b=PDJwvTGC8p0M53kpBCpyudqEy3u+4zzWbS5qPj+VCQL9F69RCfBYoN4s6P+L1w3RB1kD
	 mhqtvktImVmwCR7WWNdhQEcXo1CoZq8qzDWA58uEcFlezezYTVxodIHtcIba4eqV96bGi
	 QDQe5ODi7be7Y/4R9Ih40gppGHsssYlvwvNr/HEU7EDQ624Eq0UucW63ska6rm5zJstI+
	 O2+KVXCzlzwCAxZ4ohp32LP+3iOPv6OjCqPbQrDNhrgImcchY9qVEUWLBigBvk/9e4bvG
	 dhn1jHf+sEL+CXyPxPCij2vMrdilrufsL9mKAod6dyZVyw9NNKNQeYI88w0RVxpEf7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IpM0tXOrvGfRg8XqaWHjNEG/Hf6deUU8BZFcDuKIy5Q=;
	b=2/HdAO7MQ6TiBqgnidtNKGHdIM94i0Y0RUs+sEJVjDnXrgrpTSgyv7BCaplviPSo4UQ3
	 7TJXd7gttaHDBYbaIVDLrx9eqLDlCJ7JZzvVFWc/UMg8KVQVU9Cj3JnoV5Hv0zVDob4TR
	 Dtoi7QXO4viHp2aRKcf3jUNsE63xRQPRi5XyT9HnNkVYXSYhfUxJB+Xr1vrvd8UOtRqAA
	 GMAg4bmMZu8DLnr3INmoJxugf++wV6tqP7+mErR+NixmH1nWvjw46oI4mgPRCblPDJqaG
	 13FVCyUfyCYdppVP/ZrvRbQlpK8un0q5bS0+70gaf63m1DPDNwm8D5bO2fD8iH2wOBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DVxdAgM;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403B2606A31C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 09:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403B2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0DVxdAgM
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4aa5833c263so9160209f8f.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 01:20:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944032; x=1796548832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IpM0tXOrvGfRg8XqaWHjNEG/Hf6deUU8BZFcDuKIy5Q=;
        b=0DVxdAgM+x1Rns4sKaK2nZSN8C7PtoasZJeiKQLSOSU9yQCH0dVGPAs4nAounGtDjE
         t87BK6w1YlDq7BCwt+KtKz/6E6JwNC5IWC1ERMsQZayuWdPMm5PUjdviwpRtBHRqGWih
         oAxxnFOH3V88wVp9J4JiECRpOLnt3dGgi4LomGn4W1TFrPqz/PCyOCXBx4rsWbmdbHL5
         DoFFl4EOkEk9W5PXmeyVajFVFU/4egL2Y43tXRKOpS7WVJOULAYcJNIQyNs5SApRitNG
         B/s5+5L5q4O+P0KPALFEXi7VOZGOqv/eIZEzrGXhehMHGylczcR/AOQL/+ex7+q391Rh
         +29g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944032; x=1796548832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IpM0tXOrvGfRg8XqaWHjNEG/Hf6deUU8BZFcDuKIy5Q=;
        b=M6dIfwPiQtvo8qNT5EGGfwq4L6dETqt74y0Ejq5SeI78317uBVQB34a8cFXyMCtUhm
         83Bhjeq9PEm3LTiVaR4Bjp8UNv5CdM5DyZPYz6zmTw+qr0IAH7BJdYKbGZ5dBlbAFaAc
         Sd7cZSzXnpIUhZiDWwmSr6xpnQJ/nSYeFULxtKsCNHcpp5WmucA6ZOIZNgPzTeIWD7PP
         0HA7JBNuvuxprcGb3rcAtSGtxncR62faQ8WeNqJhbTHmwVqSXiAf5KnwH35YmzIKNOKs
         2kU7i1h5gGLf6kE5pXwUvdcCK9lGNhbopzW15aXIZMP6NNkQykz0pcCTHP3SI8GyKEiP
         tLcQ==
X-Forwarded-Encrypted: i=1; AL+hErFX/1HF0pXpzy10jc4CNObZkfUAG4WMejpmqGcXpKue0JRlJQ1OY7M5az0WSD/4X58o5SyjSLW+EC7kSWMT@vger.kernel.org
X-Gm-Message-State: APuU4Z8rWxq6eEUHKpHkCbvSFn3pmKFDYWAK/riZcO4iRt7LVGO5Q3tP
	Z/LpMpo+op4lXV7Pyn7Lkkwcl0L5fXj8KZtxXc9n7eXC8u5Xe5WXTtOK
X-Gm-Gg: AZFdTZfSd5LwSn8VU4BEu54HUtYcdZZTeFMGTj0ZeTEYGq6YRBxFoOT++Ow12xJ0Eko
	siHrxSI+l68oNFOB+gklFm6zMhKfm9UWegFL+BHBnbDf8Q4cJljO1PPBMMdPUdC/XdnYnsWB8oZ
	Ghkqwm8VdgbkCzP+bCjWQRnt34k9vUZr9eGsxbdIEz57il9sh8pGBszwt7UlElL7FmNaMZPRD6V
	KJodcf/SWZFhB0QfhZl8f2vsR/+sCppyTe+vOOGjK7ckeZ2NoPj0hRdGG3OnG4itWf+npGuQWz3
	Nv8Huki6K+5JH2Xq6wYStAA5r4NVwaMXmK4pL1rOTVfylyVzD1GHjdf/h37O0HqxUBosyUsJyF6
	qk52VDIQ+HgGS8Z8vBUDq2T7cKGvfFUU14lt5uqEVjfXvvv6lUJoLL7KiVaA5LEKQne40c/S72J
	0A4apYGLc+BOUXNmEMgooQNAwGp/6DHA8Db2co6yoEVXnvF1JhYG3v3qQg6G8kYGbQMJIbjfmZE
	+PNtbaxT2dJ0YKWDwwrvDU9qjW4RIm9nu/34xVdbnQnL9OUx2ZOxa3O/FvydPfWblqC7PCFKFLM
	VJh3S4VzR+0VxsHLoRTk4EGBlovxhTi8tjGbk0nCxKmA8Jo+stHfs02JOC8U+giP+lGSzhKvdR2
	qkpWxtKBz0zV6GsFX3fZLwQ==
X-Received: by 2002:adf:e744:0:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4abb400a6bbmr47328847f8f.38.1795944031531;
        Sun, 29 Nov 2026 01:20:31 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm60800423f8f.39.2026.11.29.01.20.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:20:30 -0800 (PST)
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
Subject: [PATCH v3 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in q6asm playback
Date: Sun, 29 Nov 2026 12:20:26 +0300
Message-ID: <20261129092028.239529-1-vlwwwwww@gmail.com>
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

On SoCs with a small SMD FIFO (such as MSM8916), a playback burst in
q6asm_dai_ack() can fill the FIFO so rpmsg_trysend() returns -EAGAIN.
Today q6asm_write_async() still advances port->dsp_buf on that failed
send, and q6asm_dai_ack() fails the write with -EAGAIN.

Patch 1 keeps port->dsp_buf unchanged when apr_send_pkt() fails and
protects port->buf teardown under ac->lock.  Patch 2 defers queuing
until trigger start, stops cleanly on -EAGAIN, and retries on
CMD_RUN_DONE and DATA_WRITE_DONE under the PCM stream lock while the
stream is running.

Changes in v3 (addressing Sashiko AI review):
- Patch 1: fix Fixes: trailer subjects and add Fixes: fdbb53d318aa.
- Patch 2:
  - Defer playback queuing in q6asm_dai_ack() until
    snd_pcm_running(substream) and queue after q6asm_run_nowait() in
    q6asm_dai_trigger() (with CMD_RUN_DONE retry) so a full SMD FIFO
    before start cannot fail SNDRV_PCM_TRIGGER_START with -EAGAIN.
  - Combine snd_pcm_period_elapsed_under_stream_lock() and
    q6asm_dai_queue_playback() under a single pcm_stream_lock_irqsave.
  - Fix the Fixes: trailer subject.

Changes in v2:
- Patch 1: clear port->buf and port->dsp_buf under ac->lock in
  q6asm_audio_client_free_buf() and check !port->buf || !port->num_periods
  in q6asm_write_async() and q6asm_read().
- Patch 2: bound avail <= runtime->buffer_size; serialize event_handler()
  with ack/stop/XRUN/prepare/close via pcm_stream_lock_irqsave and
  snd_pcm_running(substream).

Vladimir Bely (2):
  ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
  ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN

 sound/soc/qcom/qdsp6/q6asm-dai.c | 75 ++++++++++++++++++++++++++------
 sound/soc/qcom/qdsp6/q6asm.c     | 44 +++++++++++--------
 2 files changed, 88 insertions(+), 31 deletions(-)


base-commit: 626d2233d48884f22c16011a6e44f905824bd8e0
-- 
2.43.0

