Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609631;
	b=NgOGpXQP9vk/tZcyiN6WybtXWKEq1Y0nVUPuOVgJ0KCxN80uT2A/vdpDMxoACQpdfQzF
	 Br6lKG2rgxu3RAny7OMUNArayDpYvEODuAJBR1UQ4vNQ4OqBPl4n39IYBiIN4VP1z04iV
	 kwAsr9tnTUYhcwsIisKniTuxFJhp96gPyLFcAnkLjxIJc6e53D0DRzYV9GHeHPw+C5u5o
	 cVM7c3CT39G268UUePP38JagN8f8IALdTrA2IaNUq4G8Xk9/feK03EzfJqYkk9jPELGe0
	 Jz6bU31D3ETurdXXB3ZOQRifZd7s6+kp7J8odD0fng5d0G1tfIUGNmKH8ZWm5uE6/2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
	b=s6NWgdJzjLWqpbYIsJA2VrwfQLb4j0wRDPk8ZGrWJo80GU0dr5SrI/F2LQfl1jWNDtsA
	 Be28CojBITnJNNnJFz+a7XuiPDouh8UYLrFToqZSmOfigWQKKbgAvdY/FySdNeWqMao2W
	 qQSVbAZ73pdAEQLIk1PuK4TJhVVtGSgNrbF9LckH1pZ+9IafjfpLGrvHEg2nfqrYw4wlq
	 w7FWMhgoOgz6bUIGSB76Y+IwZ2xPVb4wWNd4xF42GPLfz8/tsbZC1rfeOalG9EFJYrYYx
	 DzMbCovVdOcKJtnAdzYSqKQcBk+1AiX2NvZS3zUVDziSy8NyuqpGAlUMITDDSC13x6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCkUTwis;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4787D606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 16:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4787D606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eCkUTwis
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so623904a12.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609631; x=1798214431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
        b=eCkUTwisjsVvswdNep6uTZsENZ2Zfgpee8T4K5VNO+Phgpv02txK1jz68Qhq2lWkz/
         xDPDaM9tmwbd8tKKbjEX1AtdXtDMYXbTeHy2WG/kujYslkwoc8TSf6hnTNj2xZ/lDdtf
         GNrkpZHnwZGTsGA2ijWI/cY1zB42fJpUxJ4fzIHKxezncFocry5fkowBZF2LTPiGg/r+
         Z3M5BZZSIITv/+JzRV6amvagte/tY2O/J6KY0YgfrRJai8Pc8m1t6mSN87O7jUu/wToB
         pdvRBqYxLDFhWG6NyBXfL3MC5Fk/pvnMwvvmt3zAuwaTmxhCZz7Z6tCwaI9BVvxN3C4t
         yM2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609631; x=1798214431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDp6hPd9oXGyWJmq8YbLiH3aVDyw2LOj6b3sPLLp8I8=;
        b=qYoHjr0IeUk0jwQnRUQUhRJQbeT3rAGGZR1xoumc4ADOVZIxWg0rThDwGxPoqsQkQD
         CBUAAOOwt1BGC93eVbZFaW+f04Q5X1cvCV/oeMCBwmoxWiVpfbVejWIxbQTsFhKNjXwI
         wCsEtU56x6SbIIm4MUxQEapjiZ9mN38Hmcm5ptwTWhoZQ4u/XUFBdU+ZODrj9MLdGAJ7
         /MItOhm0+We6lNYOWqY7IjSvfnsg0sK2gwghkJITJ6uMtNwnFRct8sCiSCEoDoCBBkQY
         QAqKslAEPfZDjG9CxEXFu10ygsDgp0VBZG8QNoJhsAERTmYbJv1QyHQuCaq00m+RXWfT
         HLig==
X-Forwarded-Encrypted: i=1; AL+hErHrRtM4bztlaX7w000nrM3v1uEcDZh72+0p0ohLG2ba3g4BfNmJVnSh5NIL6pisaqcHvumHH5ZUSh+AfBFV@vger.kernel.org
X-Gm-Message-State: AB4q+uFxpXdExoG8Zc3kZoJNrrz2qyuzFzyBh25pcCX9kxr4oofWeWyi
	ULWhJlwhRypWtdaKU3XmFSgAOI1RLEU9BT1cvDTdF3KGR/M1KkRu0bQD
X-Gm-Gg: AZFdTZeBOwOfveNWAB3TRXlFjeGepsfjV//YjAPydBMY3ro+1H55Zk6xttu5w/6Obu/
	bC7hcuIso9E40W/P2L+s/JeDPW6cWoZGmYfeIcO9I9omcolDKgfLs6Y4D924egUBwi6Y51TQsmV
	6rI1uAxwBLxm6a/Uh2vH+UdgNorDYT9DWbyVH7fFnj5L11l0S5f8rYw4kp4ibRy+yeJxBP4MLNw
	Gipzv9/y2iBAfnRKj/4U07tio0r3RM147G4KegZfx7qGPoFk0XNZwh7i/mBRp86YQE/mZgs2ZFW
	6XXnjVQAtUHkiZ4DpMcpc/fgsvCiOEGTEXugNjhg+UOfdclGbT9vBhRnCipiqr9eVsIecdEnF4K
	BThDLd4XMgog/H8aAtcKm3xo9EraUSXE8WXh+iiPTF+/5KZadL+Bg8YvtLKSL//Unv94Pegdevx
	jy6GxTmikk0Y0QAoEVWGymjyTbIyLBkQCHa6YhFxtEOm7EhNO05N6I0mFvX213kAVWeXEfeeD3e
	LRr5gzeSbP3O+dwU1+t6Nd5xAjrpugAlRwnengIt5h9HuvfTVfOSYXKojacUG0EtiszN7QNjflY
	JL/5QPkPreNNkSBTVry/9SZ9yatTPnw4tMgWI5ugZrMXcjMcYRT/lhONh++64TUiRrTYit8PfnU
	2LlQH
X-Received: by 2002:a05:6a20:a105:b0:423:e406:8b1c with SMTP id adf61e73a8af0-429e97aa69dmr6186557637.18.1797609630164;
        Fri, 18 Dec 2026 08:00:30 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f239ef0fd9sm1435654b3a.25.2026.12.18.08.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:00:29 -0800 (PST)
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
Subject: [PATCH v2] ASoC: codecs: wcd-mbhc-v2: cancel mbhc_plug_detect_work outside mbhc->lock
Date: Sat, 19 Dec 2026 00:00:16 +0800
Message-Id: <20261218160016.250254-1-xyangxi5@gmail.com>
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
mbhc->lock (and before wcd_mbhc_cancel_pending_work(), since
mbhc_plug_detect_fn() can schedule correct_plug_swch).

Fixes: 0c105997eefd ("ASoC: codec: wcd-mbhc-v2: add support when connected behind an USB-C audio mux")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
v2:
- Rebase onto ASoC for-next (wcd_mbhc_cancel_pending_work() in
  wcd_mbhc_deinit()).

 sound/soc/codecs/wcd-mbhc-v2.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd-mbhc-v2.c b/sound/soc/codecs/wcd-mbhc-v2.c
index 6bd7cf1..2235c13 100644
--- a/sound/soc/codecs/wcd-mbhc-v2.c
+++ b/sound/soc/codecs/wcd-mbhc-v2.c
@@ -1622,9 +1622,10 @@ void wcd_mbhc_deinit(struct wcd_mbhc *mbhc)
 	free_irq(mbhc->intr_ids->mbhc_btn_press_intr, mbhc);
 	free_irq(mbhc->intr_ids->mbhc_sw_intr, mbhc);
 
+	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
+
 	mutex_lock(&mbhc->lock);
 	wcd_mbhc_cancel_pending_work(mbhc);
-	cancel_work_sync(&mbhc->mbhc_plug_detect_work);
 	mutex_unlock(&mbhc->lock);
 
 	kfree(mbhc);
-- 
2.34.1


