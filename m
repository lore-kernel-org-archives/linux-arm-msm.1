Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911595;
	b=qxYNZZWf2Obs+X/CORgUVZqzQ7tOse6rq5dVpM0SLXhA4rY1p2tUazotyPWbPPPl5ski
	 c7QSy39qmtCtFyD/67vmEBUgDe1WGXaQjToIjEILF2glEMMJkzyRA5o4UDL/Q60n7GG8o
	 R8ABmkmnv32+tnkkh2oKf97D4Qp9UoGds68hctuIcl7HdyzDGB0oquLtGWGcfZWHm0wM9
	 nDa6mGR5FOKcFX+OxLh8tyTE43uGxSUnqL6WoJ8sFyrE7k1SoTk8qAaIWPBZhySSny98x
	 fM2YhZa8Bv5jXI2PCmd0ZZpVRKGY+1il1gFDT7gMgNwEYGH3eAiS36XgkuQRnzNnvYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VbqRbO5VJff+48kPM8RQiKo0XlYK/sHcwQcPo5FfQz4=;
	b=palVVW4e/befJgn2wb/RkcMAs3IEQ+8FnXL2Ux1P7gZ8hy8U4EDNK26vTTqLkDTADX7h
	 I0vMDiNisIxwkLFfRaHvbLcImimK2LDYn71+Ox9SvB1VJibZd8fpPHCfoTWFbwIQri4y5
	 pxJGLRTc44adsYeJTXgPAX0F3Ahhj+J6OtMiqoP4tiUaEmxeKLezZTXgrml9KsCE4TLAW
	 oyZIR21l4YURJV4DEnlpAIRJV1fN46lJBgvln0nb06jEFJvWE2IY02p+7BEc/SoAfVqxx
	 b1yul/Rv0pTikQdxYiwZnT8iksdyRlSaiGdH2TJSdjrHxwOexAVn0mLFbWK5ygrCPLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coq0Aw4V;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EA6606A321
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8EA6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coq0Aw4V
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so63665835e9.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911593; x=1796516393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VbqRbO5VJff+48kPM8RQiKo0XlYK/sHcwQcPo5FfQz4=;
        b=coq0Aw4VC9P0f5+1gnG2V69p3nbmKOrJpUufyKhCskoo0yDIM8tKTVCCpNC3xbYRgg
         0Xl2lOytQPK87Og3lh5yN/4XGXG1b36MAS24MSux+CEMFsmuI5xwBx6Y+5XHZpGRjckO
         LGUnQj6p5Zh7LdURuF09q2wiDp/3zLq68DCtXepU2NifSJNi44wz34wBqebLzZw/wtSi
         jkzOQmuvY6Q/ThuNA0Ovtzt8kVBg4ZMbG54yyTf6FKp1q+BH+1fghL7ZWEwvO8qsC0aH
         e73e0EnRdwQDiNdqEoaaAv/CZx2cVp3tY1rbH3GCVmQD8bYCHwKKt8m3nZc5fze+1zy7
         edYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911593; x=1796516393;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VbqRbO5VJff+48kPM8RQiKo0XlYK/sHcwQcPo5FfQz4=;
        b=0oTx65VvnZtUkgontuicEKginCxRGl4BvNvwpLg4wMS5GjwQHbhlum1yJ3axjfablW
         IzRHINCQmoaxjN5rRI+kb/xwVlz2EwxZZtNrY3eiuP8b6MJ6KiXDCSLG9fZqvOp+PpV+
         wWJEIIXfHmzO9YcGFLbf0slz9QVKdRHINQ53FfWZ0pjRLee5pF96VH2xtimrX3DD6S9l
         dcukpd+qLVDqGGHzkh2AH/ZnX/Rli0eHd4kAidFmpvuaaxg260ngyTGCSkD77K//Z8H6
         gD7lHtPSE5jaLcbBQtJ/Bld2eaNxI1Xw0UjAfPrtsGGpm1gkR+eESKhUsC5Iu0Owb/Sy
         QEOQ==
X-Forwarded-Encrypted: i=1; AL+hErHuQgdLk6LifYBGDeWBeFJHkHuF/PzTb5LwqoU/RFZO9GZ01+qL+yUXAt1mHZzbzMBCrzNGzV/EjxbOD++z@vger.kernel.org
X-Gm-Message-State: APuU4Z8iAr1umoH3e7yFTBOj9gEzSLIHeGnD6A5RTmbCBAYlIKMqRT5L
	36a3dUcLb9WSyz1tnRKw/mvgyVVNK39Bt21q5ATrjsy/nsdJag4TN8/q
X-Gm-Gg: AZFdTZd+rXBC/a/eSPGGxjIDnSvnxO6tALjnOZmA2SbOIOi4adwuZnaCHEjqOu2/jwC
	1duiodQFrMBEanb9taukAoUgRnXtkL1BEj4evUfOpzucPsdRJag9wj3a4sVPozEDXhgJla4/k1L
	83600ICZn6GV101M4Ju+LkRiuJ/fFjVWvR+it12PkFLwBEOH+UBHN0zO3EMrVrzPZlbfTWUDp6B
	Zz76vD5OZbkTaaLismiF7DxMnsgqJB9cfuYYBsf407ikfaNEA+pzld9WW0ICrmtEamh4EqQpuz9
	hZazi5yjU77GZIi8HtLrhvBDTBJw3nUXudosdxdLKQ/GWnVJINqM7mNy8b+0+jMZ7ImN0HaMB6d
	J4t7RaKst/kM29FGcbFrWfAZom78h93WnG9e//mscxNWxokX2PJQ3cA55/HgPWVAkwBf98xm3Jq
	s5U0Pd1hdyyXVZXBA+J8s52w5pwW1EG5r7FULbXHXCwJDWR+kxWmvx5KNVBF9UvPZfeVf3jnJ0I
	LCTAq6DkPgljugrrXGE1XvjXmRFgbqIIcUmLq9k7cZsp6lO5KS9JKH816joB03edN7SfnD7OnWI
	kHiPc0c5odQF7MKgGZSA8m1NBwwLmzjLk4mCwDmPhH8F/BCMhrv3u6ECVXq8gqtO8BhB0qn94i/
	ulHmRIyoRRKkEty7fU3xG
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr628124175e9.7.1795911592947;
        Sat, 28 Nov 2026 16:19:52 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8526cbd0sm1090245385e9.0.2026.11.28.16.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:19:52 -0800 (PST)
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
Subject: [PATCH 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in q6asm playback
Date: Sun, 29 Nov 2026 03:19:49 +0300
Message-ID: <20261129001951.991080-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On older QDSP6 SoCs with small SMD FIFOs (such as MSM8916), queuing a
burst of playback periods in q6asm_dai_ack() via rpmsg_trysend() can
temporarily fill the FIFO and return -EAGAIN, aborting playback right
at start.

This 2-patch series fixes both sides of -EAGAIN handling:

- Patch 1 keeps ac->lock held across apr_send_pkt() in
  q6asm_write_async() and q6asm_read() and only advances port->dsp_buf
  when the packet is queued, so a failed send does not leave dsp_buf
  out of sync on retry.
- Patch 2 introduces a locked q6asm_dai_queue_playback() helper in
  q6asm-dai that stops cleanly on -EAGAIN (also handling
  runtime->boundary wrap-around and initializing prtd->lock on PCM open)
  and retries when the DSP completes a buffer (DATA_WRITE_DONE).

Tested on MSM8916 (Samsung Galaxy A3, SM-A300F).

Vladimir Bely (2):
  ASoC: qcom: q6asm: don't advance dsp_buf on failed write or read
  ASoC: qcom: q6asm-dai: retry playback queuing on -EAGAIN

 sound/soc/qcom/qdsp6/q6asm-dai.c | 58 +++++++++++++++++++++++++-------
 sound/soc/qcom/qdsp6/q6asm.c     | 30 ++++++++---------
 2 files changed, 61 insertions(+), 27 deletions(-)


base-commit: 626d2233d48884f22c16011a6e44f905824bd8e0
-- 
2.43.0

