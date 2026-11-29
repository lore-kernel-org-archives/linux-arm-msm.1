Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911920;
	b=lNYp5s1/l3odq48xl9+0S+uTVQ6Rc3GGzfc1GLpehc+mmU31Fz8kjoutneqO+F5Z0aQJ
	 bP/a1WzMy3aIwo2qyRjoehy3HZ3hTXyDbYsChtcY3rOlmgm2GzLjvFGIORuZh7Dvy2liU
	 1tVaCV4SGzJoGnIa/PamzG16O28Az1HzyONGP+HBtIYUmmQCqPwjYH1yMqNpD4WzQyzEq
	 Z/om9NKBaKSEOkUUmRQ59U8fUYbRVaNCYVmVysPrBQTctYw1MEvcrPZyMZR4eu2qb3txC
	 dbvIMW6hBqY9QGUvFaKk+2lkTf0XxUdNtZ0obkg3vruV6EWiQIQ2rjbn9DUGqkgnzfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cZTO+dIEwPfc+z8dNiYbql6zL5JyfU61IRSRTyJYGS8=;
	b=hEUohFrgQSffG3Nmup6ylEAcgdeIrDP+Mbs/KhHBN7HOnEye9wyfh4uMQZ9Uud4zLSqt
	 28FRh3ESOTqa5eq2qAKxTm+qzpAD85IZlYY+YmFFe+D8YW3vKLI9Wzv6Qw14Uftl7OgCM
	 sSvYyVDHhfBObtPzz7CWiM+/t4/T74Gj8iUrLQWNb3AjVQC3yo8GB+3Biz+UF87NC3jTd
	 B02+EnCezduo19Zhj2AYHtrISHipTqZQQ1czEhINFWgAiJAUY2sU3rmvU9X/N2ztq6iiv
	 /tGZEPaUolJx5CFbdeRLT6Wb8KR84MxpyzFKcGQuHlELQYD5+TWbozvZ/66tYLo2C/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ViIQA/PX";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BBDC606A335
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BBDC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ViIQA/PX
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so8167214f8f.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911919; x=1796516719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cZTO+dIEwPfc+z8dNiYbql6zL5JyfU61IRSRTyJYGS8=;
        b=ViIQA/PXLDg/WqSmCD9fje7nLL6T5BSRH2w3C9Q3xmpoCycyM0dP3la81gpi7ufNSe
         6Gbocppcrg5d3cD/ETi/XUkwVhzIQ9GQZXzvffkfzjol3f+b8b9wzZoLRZIYuwpuV58g
         jEN8OMdDfhRDlyyYiGUFjMgkJpo5q8cB0FLb5AYLCf6rZNkpZh3iqZD+FfECR28/j62F
         Tz3rVnWWvd5fi2TjjH5JRW4PYSHPQBTbGzcuz4IAi9i3QUjD8f40JlL6zcLIDpIJ3l+m
         Qbi8iPIgZTHhlX+emoA9nD8cGYWf50ThkM7U6ziLDh9vMiwffw1WNAitIF7Ki9SN65E8
         eTWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911919; x=1796516719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cZTO+dIEwPfc+z8dNiYbql6zL5JyfU61IRSRTyJYGS8=;
        b=UTeOWIqaEe1pl0a8OHO6Po00xqke5R1yrVO0X7eLp1TwJGPfEZOIUnzn1cT6imr/m4
         qtjwTnzNQV5CI2Eq1FLH77iLb/gryuyXT4WhBpkAIozHs7l/Hnp+wKyhi2/VuW1rVPnM
         DqACyfBqZm/46PJRTiM8Dw52E1p4Xq2q5iB67wCv96P/MkFHS/2r/CA768iHnQSHV1Of
         1zXLFvUPFJxk7Mssp/4ZwQZCdeiMDk/KTd6X4xX+/XRJqdjn1odS2hjZ3NE+6BjqSpWl
         OKXGYbDUrdlpSUJmMfSaZqNERF73Y5PKgzwPHHjsnbA0uLneZ8M6qUFdDH7aHT4cSDcF
         dbyQ==
X-Forwarded-Encrypted: i=1; AL+hErHM1mU+s0lgZSFTs8UeWGuS8okkTwwV94EVTMd+nwPge72+49dZb4rjiXeM7KwsCmbNG+n5xg1xX5ePRu0m@vger.kernel.org
X-Gm-Message-State: APuU4Z/hpCcxX3aBmaqgRCAAKJfKf9ekWLe39bStsSmUysvMl5wBU0v4
	dCMYyyLGv313D7QHlg0sZwSzxUj5iIHeILMpNIxXhe5BBOAMBsTbF3Fj
X-Gm-Gg: AZFdTZe3Jhj2gsgHqi59hEPCWi+zzGVmtlpWMHbWNpOch/9YYbOCX1aySU9S2qX4Y3p
	grCZzeXm9ZMCePVOggfYS8eT49B41Z8tbN1dIUoOqagImORa0yofDXSBVG/rmKzw1kbKAtc/aER
	XwRsRYd9BTGsRqS9MWH5E1MnQhnqsS8w+ipJy1dxIB1Xngw1u8idljScodwYxA7lGt3YT0K3K2y
	l+Y1sEV9xOQmXhnFQaoa9DpVcb61rakmwVOAx5e68ygAZo/NZW+yQwa/F6H0JSwaWGNViQdc0Og
	jPmj1zyGG/7ymdC7aTs9CSA8XMd24/sGGzjyy3wJoxWGNZnCRXWZyeU4dFYCSJqYL0nnmuJdpAv
	qbmRH6UsGHx09XJa/527sfF+qaZISMK4jjjncaN4c8wWzlexJzllgouyhgkG0J2gVNs3S8sAQZA
	10Ea01Yi6wVJX/SLXQ754tPdXbJUx/atz4nKp4n68xX/IfFW+04fj+Yx6CcEEgklgGjY5GyL6qI
	UnocbB/J0QUxsQOt3zC+R4WbPy3byIVzxLIuayBx+Kh2vRl5kbsh4gpJr/v2qVM8WEE1ErDs8s4
	iulFpTPN6Xm65QjKbe2VNeo6xeeJ4XI7kIwQyF9ueG2/ooep/jipEpsYrE6FPIbIukJcSd3HYB4
	=
X-Received: by 2002:a05:6000:2b85:b0:498:be72:6371 with SMTP id ffacd0b85a97d-4abb27268f2mr36540119f8f.21.1795911918726;
        Sat, 28 Nov 2026 16:25:18 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm31325618f8f.54.2026.11.28.16.25.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:25:17 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Michael Srba <Michael.Srba@seznam.cz>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 1/3] drm/panel: s6e88a0-ams452ef01: set prepare_prev_first
Date: Sun, 29 Nov 2026 03:25:10 +0300
Message-ID: <20261129002512.993570-2-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129002512.993570-1-vlwwwwww@gmail.com>
References: <20261129002512.993570-1-vlwwwwww@gmail.com>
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

The panel sends DCS initialization commands in prepare(), which
requires the DSI host to be powered on and in LP-11 state beforehand.

Set ctx->panel.prepare_prev_first = true, matching the other Samsung
MIPI-DSI panel drivers (including the sibling s6e88a0-ams427ap24).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
index 2178e03e4..a4063a5af 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
@@ -195,6 +195,7 @@ static int s6e88a0_ams452ef01_probe(struct mipi_dsi_device *dsi)
 	dsi->lanes = 2;
 	dsi->format = MIPI_DSI_FMT_RGB888;
 	dsi->mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST;
+	ctx->panel.prepare_prev_first = true;
 
 	ret = devm_drm_panel_add(dev, &ctx->panel);
 	if (ret)
-- 
2.43.0

