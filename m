Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075894;
	b=DASEtAzf/2cv27bUMYhah5xSVt42u8w0nsZi7TbE0D4J23mechJrk56ab8UgKFjAhsg1
	 OdlMvbCGfpW1weFRLB/9JAZ7hwuIrQDkpWwZYIxWMFka4ZpJu/f/FvwH0jfgQUij2gCFn
	 8dShae+lXmJYySmpk6ZxD7LPPMwf/b1/suG5rJppnIIt4s82lQw5Vb+rNhX3moTFWxpgB
	 5iIoC4WuwS+WQs+20loXdyEyJpG+X83shOUIINqpZUfJ6ClVtZmeDFk5ldsTfk70t/cBs
	 PgAX9pxOqu5xHt8y58nIsSxntF5xnT542F0/H7oh9u8dbcEAfkaQYBmiQlaITjf/36w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
	b=rZcS3J5M2I5lushz3XC2EQhT3MuLu51Tr+TUrF0f57yuk/j+tgwE3a9rF+BD+TxoD8qJ
	 8wgQ6TQQt7mDSSILzVEP6vP5oKltHCZt0h75DE+cpUX69PYVnBi1DE+8WI2gi/2LXUeno
	 kSPDNZ7bbShWM9esYSDsRmbYEwFlDRTe6Wjk8Nk/j5JjbGFWUDaodReYu+xsX4/nk+4nQ
	 IVNk4Qr8FHlYMQ8D3urFFYQOL3UjZMmOu+ef+U4GbTi/7vPFLwBNv+2g0jQN7TLC+psOi
	 9ZnD/VJjsee8GFfSt14i1R2rUipjKe13DedcTYufvs2O+7R9HkhBBIhSw4OAcNcbVgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chUEx1nc;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7CF606A33C
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7CF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=chUEx1nc
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so1391788eaf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075893; x=1798680693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=chUEx1ncZYdhJ1vVhgu1fUe/SDmKpIje3dU6Zcp71C5HNeRyaVhJl7YJWpIfXfqzlx
         AU8lc32NgfTkevBqIRdqkU2og44GgGiGKOOkubCSIBdAFS2QMEmz1J94ma1/uD6CFUad
         4KKr67u4oM3hUEyQx35SwLALTFgxXaSoWBj871zyifSzxF5cKlb95XJLXxJWHCP7h4uq
         UqE+ISjtmMD6UYu8jRnVCrhJ7oO76xKFzbGTbWp1AwwolVMA/fxGRDEolK1Wo9YaF3F/
         Kkzpn6PSP1Dd0F3nz3/kQR68PiKi9fcw6COlCE+pQxCYxiPA6YsYRqq2SmXaOG+kadsq
         maCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075893; x=1798680693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=vLEjuBAz10JhfKGqd/a3UrqRY/NHzZrStd02t2FwRsBA/m59JwvM/jTN/dRjpPn46U
         zUBGQCHSfgdu94Humy6bfKQU6oUC0q0+aBs8i0w1BXyrmY5D/bpAp02pWDtPRCoyPCDg
         vzKQ+XPXFO04Zav8FikF8S3jHJtS7hlHi2C+X6d3YP0O+r8P2ZqmwlK+1dpbkJrMT0an
         soXXyG95b2yqBcHXMMs6QW2QFeZnJcTVIdxEHZIVSbu1R3Th75tpq+cjHnAVJNPpD/eI
         MChGw2zBWnEpCBRva8otGwtV5JwW27NFeLDwBWargFBvu7Q9asUcBRjI64UYtkt3U55h
         wDWg==
X-Forwarded-Encrypted: i=1; AL+hErF0CNJ7rKE97eO8gNUMtytbMgGGWXtost3BDFCcylarY8bcWd7TAlHHb1zlwvPb2r17GvbxSWWQp7joY/BB@vger.kernel.org
X-Gm-Message-State: AB4q+uFyue4alylJ00MRUwrl6qeI7AnZDlM5d4Oq082iDchEscli2V0y
	FgYW1LaRY0f2+Uh2BAOCRvre+IKNpeTs2i5to9gMl6vEd/fnefX3C+zH
X-Gm-Gg: AZFdTZecKva4I5QhNu3Qfzfd3MfV+9T9KqHP4RfHKuyMEv7GmNL32/A+D9yBiYLC3+r
	YlFkQWZIfzTU2xcnI6S9qlr4E5gY2CwoHMCN60wIrhkte6x4Kp4Y/dCJgArItFrAiZuY7zFGfRS
	+Ntb3zAOxkKjX1MS5X2emp+/rb9T4UpVE4HJoZtaTaAsIWblatgDSvm+H+u0YldX9DI3tXRuw3N
	Oz0E2SiGeW/XaXIN/EecS2b3GCFtX2glnW9KVvF+mxK/yjcG0FSvOBfTaud7d26li20qJ64cOtc
	sfgN8l/ygi3F2+7N1l8kGZk0LBMHenHyxUmz43U46XeRt/p3QbBtptRA7+LMM2kfyalnXt4jvRe
	jy2wNif1/vdZiGfRPSnIQ4lAlabhKY/33Krz2H6DspHGf9MUsV2pISHv4vKXji8qX4k9rHVA5Xs
	WRbtued1P9crjY4VcvlXHP124kj96KEzeMQ40VGOQ5L48dFVgVAcNCtdsomuRtkCheYBboRs5Nq
	5nVPHBnU8+U2OvQ1q2Is5XvnLOZ/bPCiAkoG4FkC2N2AMs2wAeNzCymJ1EwzDi4rptCcmvcXJGl
	92IFzykq//6qJBC2oQ1+qmczOdeWD/McAdknIJrM0Z9egJ3gRk6bErRGmMxInOOcaOTh8YMeVOb
	G3WrbMsV4YcU2DM+8KL9WXGmHwUHsJt93pd2xKZf215+p97yhgpIn9zAGKvtKFLk06Bv/CFzA+i
	e7q4Cu2rsmHYRy
X-Received: by 2002:a05:6820:1502:b0:71d:a81d:7d63 with SMTP id 006d021491bc7-73ab49890d4mr5792205eaf.0.1798075893501;
        Wed, 23 Dec 2026 17:31:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:32 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 09/12] clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:25 +0000
Message-ID: <20261224013057.3518964-23-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

ti_32k_timer_enable_clock() gets a clock and enables it for good. When
enabling fails, it returns without putting the clock.

Put it on this path.

Fixes: 46b30515f97e ("clocksource/drivers/timer-ti-32k: Add support for initializing directly")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-32k.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-ti-32k.c b/drivers/clocksource/timer-ti-32k.c
index a86529a70737..115e6d27bc45 100644
--- a/drivers/clocksource/timer-ti-32k.c
+++ b/drivers/clocksource/timer-ti-32k.c
@@ -98,6 +98,7 @@ static void __init ti_32k_timer_enable_clock(struct device_node *np,
 	if (error) {
 		pr_warn("%s: could not enable %s: %i\n",
 			__func__, name, error);
+		clk_put(clock);
 		return;
 	}
 }
-- 
2.56.1

