Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130756;
	b=f09zA3fNUL1jN+A+jdF2DyKYOxOgNn4blm3mcjljWv9Ve3vs2qdABqLhl4wWb8g+oDC6
	 Ji4tTU//VaEvHd6yc7Om5Ip1piB4j1QgNNrVV8u4UX2wU99O2qwxoAzCUODu9YbaG1LUO
	 1oOpvI8SI4/6iRlyCkoyZtDb1QOaFJn0s4EwdMoJgo7r8ofjZ7ZPC79cX//LF1TxDlwyt
	 jy8E8Bh/4BvYHfVPrlqAUAPGdLCL+niV5o72n/6q0c9vxnWT6JJ9aOhKb03IhV7GiopjP
	 NW3Zsj1lJ8isjO9Kp6cjhoCFf2rsqhFID/5m38c3/EzUx/FVWMVOiab4fWvqzuj0iog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130756;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type;
	bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
	b=gJ7vqPJz/FYbRAz5cK7lEpMklg/jpkUNMh6LutXKcdbXNKvmUANiPzPMJy3RIR2ADhc3
	 wm9Br5j40RLHqF/RPs0wa75xpJPYRaoN8hN99pipA4CweAmNhvVh6OXNJYVxIUZDjqv8e
	 Ulyj5S5mHu1f+Vb6nw6WSQUPTNQWyVuKIdcNO57Ombb8tjIF38gLYQE3K4RZNstB22hnT
	 Lv0u/dzF0amAEvT2JaIGKTWRLHSs/PJNOPy19aGXU2V5zAtVUzCGec6vM/TjRfoX1mkuc
	 V8pH/P284btCN+Srxr/hdiS4lF8gcBVy1GQfdpKWEWdmHjPyiJMABlJZmNC3sm3wq5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VuqJah1x;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A294D606A334
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A294D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VuqJah1x
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so8267606f8f.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130754; x=1796735554; darn=vger.kernel.org;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
        b=VuqJah1xvoH2hty0yFsVds9DCdsouxICTF12rc6puc/nYyn3xZh3ZsJTsZQx8nySeT
         emOVS8+RWbAG//Kgo4OIsUeDJVFJ6jZS0VrG1BC7gImbsx6x8xZx353jtUcS0150mvPd
         3+avCWpO+v7jvG+ry2R1iVIbMUp9RYP9f3WrY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130754; x=1796735554;
        h=content-type:mime-version:references:in-reply-to:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWT+ZHlasuYhztbgdYPM1hUpk6365dvz+Uj+N27wPlY=;
        b=qC2vxN8WNIjL1upek1YpMJqH8Na/uKl5eQQKQgqdMI/DQGgCkNuDwZsXo9sOqatvUw
         +2zjWsTZHKskrdlvmO2qv+Nd+iLwNZKgGpfrV9MQbN0vRLcMZg9c+ceQMK4/DOvWQwCZ
         I9+/pwbef9nMDmtCXo7SKXVwHpBBmr3+HrKXudMdvoeazU865c6mnxyoKm0eAV5ymH3k
         2GKc1vQthySYn0uqwjk7ff2nEts6yXf4D+qSrC50+ArPpR55wD/NT5OVxMOqFh7h/nXl
         EPGLhZb6Wlo6j254xq+6ZNBVf/Xzze488JZUV3gt3NSs8eAGjMU4AhTL5Ba+WE9yGRHn
         CE0w==
X-Forwarded-Encrypted: i=1; AL+hErG0U077uUR7F7Whe/DlblALJtGbXFuZ6zGiwqwRNNo2kClYURCzQuusxt67FkXAt56pxyAEV6EORheddnZN@vger.kernel.org
X-Gm-Message-State: APuU4Z8S5WyESL82EycVh6YpNa92mVmopnjyWbtyJHOzHevYYsJYbMqA
	tJfIJZFnIq0/8eLR8bXUKoMNqm9uFUS3QyaBlHpmvSKxE2wka0T9ADI3h1orErqK82YNArZ89Fd
	hpTUO1fIC0/19oFJ79BpNgGRMihU1heOSKI6EnvZZAUL+O8VGD/N4n9McbVSH
X-Gm-Gg: AZFdTZdH03VPa3X0ZyELMu2u9JVlOOZ1uQmcDrOXDZtMQQc5Yan9P0T38AZt2dpPOCx
	QgW65J8pMN/+p8lH4bS9Lz1ePDseXZ5Fxes6vfSKhvZq1Phgp5I1NI3daQQbJfVu6QlmFnM1dxF
	+LYRoxQn7S5Nf+fsGSt2z41GDllLI9Jocmf8jr+KHBRt6YQpdkOT9es176OlxkdUIXTi/xakwHF
	wSQDOLS85rk+QEFnY75ebBq/cIHTS/H2Ac+fghal1DL6ucSO1As8H7iq62CEOuU6nsRrgkG6tAR
	pvLn/OwVzPMHJ8XxIWsIA+IIpvrYv9AzWh0uDGu75wHeVCDEwA/bNAmTR6V5SPU+3v9Eu8xyBnR
	EhIlxz2QvjX0IUSAa9e2MDujozbjedjujUj45Tf0auJG/TceWcn9oJ/BAy326ZqHS5k73u6VxKp
	tygJUUC2NpoIL78ahP6bdFqszMIxlvSIVnAiS89VYQMpHjzLMpqUzE04OZIw0X7vnRdEi0nYU4/
	cjfWkOfKbS2Z/gibfp7bnJzFGyGUrXYvOFk5AENvcMU45hIockfHN+Pt9ipYK3N/LEJ1E7Hyum7
	rUiBWNxixfnWChxDjWNacC+VIgeWQWVg1NzlfuZXL/wWgGnZKlpcf5NJdykO5Q==
X-Received: by 2002:a5d:64cc:0:b0:4b6:28a0:2b2c with SMTP id ffacd0b85a97d-4b628a02b39mr48960651f8f.21.1796130753945;
        Tue, 01 Dec 2026 05:12:33 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:33 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Riccardo Mereu <r.mereu@arduino.cc>
Subject: [PATCH 5/6] drm/bridge: anx7625: accept 32-bit I2S sample width
Date: Tue,  1 Dec 2026 14:12:08 +0100
Message-ID: <20261201131212.161224-6-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
References: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"

From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>

Some I2S hosts, like the Qualcomm Q6 DSP on QRB2210, run the link with
32-bit slots. The ANX7625 handles this: it takes up to 24 valid bits
from each slot. Right now hw_params turns down a 32-bit width with
-EINVAL, so these hosts get no audio at all.

Treat a 32-bit width like 24 bits and program AUDIO_W_LEN_24_24MAX, the
widest word length the chip has.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
---
 drivers/gpu/drm/bridge/analogix/anx7625.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/analogix/anx7625.c b/drivers/gpu/drm/bridge/analogix/anx7625.c
index c3af88e14f8b..cc76000c0888 100644
--- a/drivers/gpu/drm/bridge/analogix/anx7625.c
+++ b/drivers/gpu/drm/bridge/analogix/anx7625.c
@@ -2044,6 +2044,7 @@ static int anx7625_audio_hw_params(struct device *dev, void *data,
 		wl = AUDIO_W_LEN_20_20MAX;
 		break;
 	case 24:
+	case 32:
 		wl = AUDIO_W_LEN_24_24MAX;
 		break;
 	default:
-- 
2.56.1


-- 





Privacy and Confidentiality Notice: This email and all attachments are 
confidential and for the designated recipient(s) only. They may also be 
privileged. If you are not the intended recipient or among the intended 
recipients, you may not use, read, retransmit, disseminate, store/copy the 
information in any medium or take any action in reliance upon it. Please 
notify the sender that you have received it in error and immediately delete 
the entire communication, including any attachments.
