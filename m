Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364823;
	b=GndtDHzuETYJOBMDznL7J4AJ8oatZ3Ty68HJJzPIzeje4EF19pt2J+8a0U/LRH8FPZ9K
	 nCNNIAP5uff+XTq4IjohTsokIiDls6xE/DzfjDXr+YgNQOm6U25B2/ubBpEAqg+0JSQxE
	 I5C5Vsu3/MieUA/i30mvBXlEkfW0H7agDQWPQBMJFeEWs0NW6ECOS0iw/VwbIJUJwQ09I
	 Kmk82UeKqKmgt/bs35ZZ//mKqZcDEg0//8MsHPN03N5CxirPz6g2SA7EYZDYCTPbxrvzX
	 ePA4hVI2e63b4wTlSIcXna1AM/w26/NL99YRMxCx/Qm/oZdCXAFFdLYrwgDaO3IRFUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:Content-Language:Content-Type:
	 Content-Transfer-Encoding;
	bh=EHTp9CYboi0g7bMjuKOm9AzU7EjwayuXuJXQ2hQktUQ=;
	b=4vJD7aG9A1J9VBezc6n1XVSKIy8K8S+iREA3oCgZ8AG5nl2p9NLR4X1OuD7iz18TxD9Q
	 oC0UP5GSM7Owe16Ii48LYHstPrzJ5f+56Ni5Gy3uufmdYD1lZzWdWm70hEEu0WRIZIrY4
	 YbFUU4xGLyRCcF0bpOYxwHAw9V+JFRFwjgBBbibZmRhWLFlMeNB1chXDJBZX5MkuxVLsn
	 Mv8sy1j5ErGLTYEmqC2EGN1vxcCJTfstfuHHuGyCg1inP+u/Z6r10JnGXaUoh9T/Ne2m4
	 XNnoc+OkVOay2t/W1ieT+x+XTDqD41kGMdLCu8vQJpC2r/E3QAPOGBpDqNbinrb7wtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4eyl8n+;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5EB606A320
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 09:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5EB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4eyl8n+
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55eba406428so53623451cf.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 01:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364822; x=1798969622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:user-agent:mime-version:date:message-id:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EHTp9CYboi0g7bMjuKOm9AzU7EjwayuXuJXQ2hQktUQ=;
        b=v4eyl8n+r7LbjwHkfMliY9E/5I+tsjSDxR8FAdlAy+9ypxtArG8s9iuwnvhOyoQsPJ
         /G3FmM8qVdPk1zPvPfO/wUvI6FJ8BxKwCQ9Hm8ng6Y7g7/Vz4MhN8A2LINbfRjs+m1yd
         vqHB6sK8Tgb6kLoG02CjGi5HXSfMG/Evj71kvw4xAOJOceNAYL0/ZuaWIFJ/EwgWoRy7
         OF1i0ktZwgCnrQOeXqOamQ85LBsT6BBo1yoAGYkMpwNdNY0j5o5QHS/D8HS73nXxDWnB
         pSwAa28id/huMAkSxzuNnion4cVzPM/BZ16Z0jZBgOlKQhik42ZxpEU+mvNxOIq41Xj3
         w/sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364822; x=1798969622;
        h=content-transfer-encoding:content-type:content-language:cc:to
         :subject:user-agent:mime-version:date:message-id:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EHTp9CYboi0g7bMjuKOm9AzU7EjwayuXuJXQ2hQktUQ=;
        b=njsZ15YbpEIrKWC5iMTIISVtsoJQxfyOFwxLO10uaEifx3jvwRYMToICcIvcd4Axsu
         vmuytzkFbsyeaw50QKV1CneGRsgDAHBg7lXOdbqEKt8S6BxRWV5TIjCTSmJi/QiN1yK1
         kciSwWlidjxhGgYk2llbfjBmPrLclZfluIbaF1KN1o+qGwEX2Ae6F3weeRdokCRI6adx
         xKwyIAcV+AtYJURnq4rHVOvjRxn0SH7+wgOf1/Jz+T9HKlr5TuV7xt71Ai0YlLgO7D7T
         2pGwzkosv8I5JJPwPaWKNV+1DCf0v29FkDgq5p7aSkmTKpWxbMY5iOE5ySmg17vDJDqT
         1aeg==
X-Forwarded-Encrypted: i=1; AL+hErG8vZsSVROd1bqDDgLrhGPCv9QbZbavmOAaTXDrWWgVfYW7NY+QghCeErYbsM2VT8W7DgZLCDwKtCNWg+Fl@vger.kernel.org
X-Gm-Message-State: AB4q+uF0n8ylOyS5QNltX1uuoEqaYRRrveb/PEdwLcNIhEIVE2liIxuk
	FrivLafdgB2F69pP2yCbQsAiKAGNYDRgbE9K8ws8hW2eXtuB7k25qCZv
X-Gm-Gg: AZFdTZfbfG8jTgaPf77eQqbVwxA9xLDkDUnBk0aDRwVryUdc+hoMzV+SVHOJzuyMqdy
	xsd4q34bKbIq6eZweXuTTiE3ojOmWGff8H9/CTPIGeUZPuIGrubcnk0SlJgXKUGVZ2vxNWfnNbJ
	HjE3h54w3/g7eD6T5F9D7sMJ/jaHvOheEu0cpmwX1N5s+F6Ar6snETdUuFOMbPFGvIhYOFSduaI
	X072UNTkCk6iKl6g33knVCb9VHq0MI9lXpaqjcg8P7MjG+D6WU2ENj/1mlhTgadogIDMqSB6nN8
	SIU2Ho7bkfN5l6hYqn/a1hkG9wmP6fUfi3cjVmluJHylqICegbgqNUxtj7/9qEQruzljLk2biHk
	0mZt1b462n09RhZIfxIXTQuC5y9xjFOntti9R3scG2muG9NvFGTdiQ9q62/aMP15A1WixRHzuhS
	G8eUCHXOS0XWQLBP8ROCO3yD8FO2pv0SrL1aO3EWhP8zGZQxT+qmufFbuKbvw4I1RHC+3AYxesM
	OnZh0azSrCYB1M0obO2XkITrGEX6Elbd1/ktudkO3XnnQZ6t4AlQLKjhC+GyIjrgsnsBJC2tXwN
	PzjHMz/mPCwZpcBNIzCtcnGm/WkkVIr2ZHNUxnnDVircuvVz4UwPl3WSjGm0VVUYl3tnAasBBJ8
	heMzHn0eK91+G8sGY7+meHv+0dic8Iv5WBgZkA/KlMmQ1wBCoUcC2cHw+zwaY87vXkAUlB27Uu0
	z4yMpTLMBbTqDJ86fGuoLLh5yWxAx2GN+QQ4avEc9MK5kaWoVarO7F
X-Received: by 2002:ac8:5992:0:b0:560:8147:230c with SMTP id d75a77b69052e-5608f42ee03mr260629351cf.4.1798364822121;
        Sun, 27 Dec 2026 01:47:02 -0800 (PST)
Received: from [192.168.0.30] (modemcable047.139-175-137.mc.videotron.ca. [137.175.139.47])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-56088dd424fsm144018441cf.3.2026.12.27.01.47.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 01:47:01 -0800 (PST)
From: Olivier Pinard <olivierpinard92@gmail.com>
X-Google-Original-From: Olivier Pinard <OlivierPinard92@gmail.com>
Message-ID: <43388c5c-6c23-428d-b14d-012fd629c5c6@gmail.com>
Date: Sun, 27 Dec 2026 04:46:29 -0500
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH] rpmsg: qcom_smd: Make the bounce buffer as large as the FIFO
To: Bjorn Andersson <andersson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

A packet that wraps around the end of the rx FIFO is copied into the
bounce buffer as a whole, but that buffer is never larger than 4 KiB. A
wrapped packet of more than 4 KiB is written past its end.

Such packets exist: the modem of the Moto G6 Play (MSM8920) sends them on
its DIAG channel, which has an 8 KiB FIFO.

A packet is only copied once all of it is in the FIFO, so it is always
smaller than the FIFO. Allocate that much.

The bug was found and fixed with the help of Claude, an AI assistant.

Fixes: 53e2822e56c7 ("rpmsg: Introduce Qualcomm SMD backend")
Cc: stable@vger.kernel.org
Signed-off-by: Olivier Pinard <OlivierPinard92@gmail.com>
---
Tested on a Moto G6 Play (MSM8920), on 7.3-rc6 with this change and two
temporary prints. With DIAG streaming, the modem sent a 5106 byte packet
that wrapped in an 8192 byte FIFO, 1010 bytes more than the old buffer
could hold. It was received, and DIAG kept streaming. Wi-Fi, Bluetooth and
the audio and modem channels came up as before. I haven't captured a crash
or a KASAN report from the old code.

qcom_smd.c is the same in 7.3-rc6, mainline and rpmsg-next. On mainline
this is build-tested only (arm64, W=1).

I found two equivalent changes after writing this one. Neither seems to
have been posted here:
- Qualcomm's downstream kernels have "rpmsg: qcom_smd: increase bounce
  buffer size" by Arun Kumar Neelakantam.
- akbar_npj fixed it for OpenWrt on msm8916, after slub_debug showed about
  2 KiB of DIAG data written past the buffer:
  https://github.com/akbar-npj/msm8916-openwrt/commit/cc334b193766

Claude (claude-opus-5-6) found the bug while debugging the modem of this
phone for me. It wrote the change and the message, and ran the build and
the phone test. An earlier version grew the buffer in the interrupt
handler. A review with the Sashiko prompts suggested this simpler one.

 drivers/rpmsg/qcom_smd.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index 7dbe1c6ef..78673fa26 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -816,14 +816,10 @@ static int qcom_smd_channel_open(struct qcom_smd_channel *channel,
 				 rpmsg_rx_cb_t cb)
 {
 	struct qcom_smd_edge *edge = channel->edge;
-	size_t bb_size;
 	int ret;
 
-	/*
-	 * Packets are maximum 4k, but reduce if the fifo is smaller
-	 */
-	bb_size = min(channel->fifo_size, SZ_4K);
-	channel->bounce_buffer = kmalloc(bb_size, GFP_KERNEL);
+	/* A packet is only copied out once all of it is in the fifo */
+	channel->bounce_buffer = kmalloc(channel->fifo_size, GFP_KERNEL);
 	if (!channel->bounce_buffer)
 		return -ENOMEM;
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

