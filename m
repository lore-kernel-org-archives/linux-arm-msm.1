Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795910708;
	b=mIIrg1AYcjV1kBKfgEAvQ6JUR6dmdHW7fENVtPQbS0pnPGr0w5hd6DyDejkV7cflUvcE
	 WT49rUKJld+bcVWYPKi7PBzFM7fZvcmcUKu49oJQJOcIUEOq5cs1iK4Ugu1sFJdHTu5lc
	 ar85ySlfttP4MmnCz+7qX9oShI1d1A69TczXQWuFwpN7KLldw2eF5KpL5zPM2MX5cQ2t8
	 9g56iSo7vrx1mDlHR9L0X7qHHgyZVTvyqoM+hh6bzegy2TlFmeTeYTs8xpCp2yguU2wcU
	 5RrQ72jnTBpLIQpR7sQhnCU/gCtDtjhyDha52NPmGYkp/aaKCi3zCNGcndXL1T/dMkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795910708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vQ6W3xYO82jyo5NebOgNoPYj81uNlPppxlMvspwHYL4=;
	b=j+PczyKUDTPzTz4qny3tPlwjw6ia5mPZHesAEYGtm9qu5rqdJtXAHxvYIF9gGA4gbpiZ
	 +Y4/C4LRCISsA2WEdiYdI2LBWxODaQSUUCmty8EftcuyU7dku76+UElYFnAWgRnOkDwm4
	 Q+hiIKRODxMb4N7x6A6xXQX42kSrgSDYbHmkYefx8tGSW68tuOCvCl9XpZsw6CF3rBC3N
	 BfxJfAZnju5RFYMdphdJAhm5+27plfr9iYQEpkX/ArFXIewnNldShExPuwmbCq/R9YG3c
	 233SoHpSempGiwf7RbWT6+MtjyiosxPZIc9nVgLDyHaA7IU2Me1+ek3t8jVxY/baAVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDNpZVaJ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DCC606A31C
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DCC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDNpZVaJ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dee593f18so8783311f8f.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795910706; x=1796515506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vQ6W3xYO82jyo5NebOgNoPYj81uNlPppxlMvspwHYL4=;
        b=BDNpZVaJKtE1GZMQxEPLM5RkYM5LEkLESDxVUS6QAl7cDw3yPdwppg1aTonxHk2v7c
         gqyb6YBWTD9T5yXigpEQ7Hl6OsOqfD+4Z9dn3WSc2iX/0X4cBPEswz/LAmQB4ScWegR2
         i8mipOVNi30S2eUntFwVgf3skEkhZsTnQMFqECdjuTZHdNjsrc3/kk1M4ipuvdXaTUar
         rPXouaxIPpvO+5IZ0ZzjZAGZwS7qykXx1Td/MwwAP8hjoUmYLwCAE30oB+Th9Pk6IIyZ
         I6osZC8Li487AEgNWPb8cMpBa+hDwsEBcgdU2UZ+/HJxZJKqDX/vJOiaMU0J5ZJuaTIg
         b2Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795910706; x=1796515506;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vQ6W3xYO82jyo5NebOgNoPYj81uNlPppxlMvspwHYL4=;
        b=QBFjgCGPf/LZruW3H7xrkbYZO7Qvfb/aQ/qXMV7lTkWBYg7VA5MkhM4sudGNvir7qx
         u9TMYZ+DRDMb20zD3LNCaIoxYfMfk9z+JHQLgiBv3SSQ6FMU9ZnmcL6Tf0gGEboHgXLy
         FzMZZ8yu3ybu9WZXeLdm/DzgnNjlqIVFHx8dWmuLA26ADyEQDZMA4aPuAnpNVlIelNzw
         bIyfJYBU6BIcnJ3QuJYDGRJmEFovkkkw5DZJDafnW2SKMQrSzVfIRoWq8JAP9vT2msXt
         ihPWsh/uns9j+W2rwvhjZ5LsqRI0DN5DfyISqaO5Qu4FOeyI3OEzbwO43Axsh6M4FjgQ
         DmUg==
X-Forwarded-Encrypted: i=1; AL+hErHUlAIYj7R+1uWY4xOOkKxjXIRKZ4sHkXovqUxcBkWT0l/2tQlY9jj6odwZ9oS2PMMPWYea89DB95k+juSH@vger.kernel.org
X-Gm-Message-State: APuU4Z9mY5RFMWgJikBn3PsDygOSMbwLgz8Fyk0c5qFnsM4huJCCP36X
	am1Nb2MoklB/JosEa6FpW2/+dLIHqVn7HpNTJ3IHLSBjGOa4Dbzae0AQ
X-Gm-Gg: AZFdTZf3jlP+i4M6xnq5Q14zshduHuy5g86CbR3VJnU5uJWwItelbZnfKPFGkNUHh5U
	mmdjczVRlhIacIMPyuiNM4xwR7cgDkM3PmMqacQftfKE35yT2KXnUh2sH0q7tilrkarzxnhgx24
	MZEFTfqm8OqycU7eDKWBRRxj660YC0EU4cKz8QfmVWt2swzyUqfod2/Opy4LqAZ3oK3Dxbb5Ttg
	BNVjStXCO07KBSIQkuluB/TYZDocac3nLQz/tfY2ow9DsRUlhPfiuJPobrA4UYQwYPtJuEmPeWF
	Hwci8JRkc4p5AsNZnXvfheEKJRmzMBlN9ReoMrd5+y5Om9ttf61XWJjWN+4mFfRBD93zvfFCWU6
	tAiGndnwgLp7laqCIelhoqWRURk4icu8/jpV7CSVh63R2Q7Vz2I+qqnlw7xXUmbDDYDAWJNjC3A
	85JJ5liAIzo3g47tvVIZQPjiGc4pqJmNjy64vkBxZZTIQpsfydmFaMCIVfQPrisNAB92YdrKdbw
	PL1W7a2TM1xVHLKXqvzkNUFmhw5WwNzHgO8HPJcUHg4I2Uz43HtIWsFxRI8jW8Ay99GrIiz9ecG
	Ups3+hSSy+884fYA5wZawnLPxIiFBr4M1yGbx1qpnA1P7SKnrug/8S9si38pwixSFrrnfqjvMoY
	=
X-Received: by 2002:a05:600c:8184:b0:4a3:5a7b:6002 with SMTP id 5b1f17b1804b1-4bb8881e969mr557106955e9.28.1795910706591;
        Sat, 28 Nov 2026 16:05:06 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm160689085e9.0.2026.11.28.16.05.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:05:05 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH] drm/msm/dsi: skip dsi_wait4video_eng_busy() when BLOCK_DMA_WITHIN_FRAME is set
Date: Sun, 29 Nov 2026 03:05:02 +0300
Message-ID: <20261129000502.983904-1-vlwwwwww@gmail.com>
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

Since DSI 6G v1.2, dsi_ctrl_config() sets
DSI_TRIG_CTRL_BLOCK_DMA_WITHIN_FRAME so the hardware itself defers
SW-triggered command DMA until the blanking period.

Software still runs dsi_wait4video_eng_busy() before every command in
video mode, which waits for VIDEO_DONE and then sleeps 2-4 ms to skip
BLLP. On panels with short vertical blanking (e.g. 24 lines / ~0.41 ms
at 60 Hz on Samsung AMS452EF01), that sleep always misses the blanking
window and pushes the command to the next frame, costing ~2 frames per
DCS transfer (~275 ms for a 7-command backlight update).

Return early from dsi_wait4video_eng_busy() on DSI 6G >= v1.2 where
BLOCK_DMA_WITHIN_FRAME is enabled, matching the existing comment in
msm_dsi_host_xfer_prepare(). Tested on MSM8916 (Samsung Galaxy A3,
SM-A300F), reducing a 7-command backlight update from ~275 ms to ~36 ms.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/msm/dsi/dsi_host.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/msm/dsi/dsi_host.c b/drivers/gpu/drm/msm/dsi/dsi_host.c
index d92659d80..1f13e64a9 100644
--- a/drivers/gpu/drm/msm/dsi/dsi_host.c
+++ b/drivers/gpu/drm/msm/dsi/dsi_host.c
@@ -1222,6 +1222,16 @@ static void dsi_wait4video_eng_busy(struct msm_dsi_host *msm_host)
 	if (!(msm_host->mode_flags & MIPI_DSI_MODE_VIDEO))
 		return;
 
+	/*
+	 * With BLOCK_DMA_WITHIN_FRAME enabled in dsi_ctrl_config(), the
+	 * hardware holds the DMA until the blanking period itself. Sleeping
+	 * past VIDEO_DONE misses short blankings and costs a whole frame per
+	 * command.
+	 */
+	if (msm_dsi_host_version_geq(msm_host, MSM_DSI_VER_MAJOR_6G,
+				     MSM_DSI_6G_VER_MINOR_V1_2))
+		return;
+
 	data = dsi_read(msm_host, REG_DSI_STATUS0);
 
 	/* if video mode engine is not busy, its because

base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
-- 
2.43.0

