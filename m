Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075888;
	b=VajPAXy+0rdls9Mw5UJ5MfbbVzccyqdIZJHZK/I7pjNERlOaCN0J0w6bPnwSWB3d0b9j
	 tOhFLYJNSot7rWPFjqg8mqIpgId37ozOSa+PjZtFbZfD85dXxO38v7YDp1yU/jt1t0uT5
	 LvekQToZ9AXKoRmeIcgSg3TqJIf0bS97Yie9PsUmpDFqfL7RbTD1rdZxjpAj+wtzMvNvH
	 Iuz8WQ+uFqdyp2radtTuPoYPxLQjoGMuxIJJ6Ur1QFvJTctFDUIQAXMMlSQP8J6+H7peS
	 f8DDTZdxamgU8N0nKQi3D0zBWOjgURQoAfXsKhOT6jeILn0kOkk2guSzTSwnkepNG1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
	b=c7HPw6vhry3uKBDGgQ7uvb6Ib+J7diYbRUhXIQlDkygd6RQ7TRC06XnFUrG4ziLSQ9nN
	 T3t6lQiqQFTLqzJhxWTm/b5qrxdMCrnL0/9T4rn+hPTlrHqhGR3V7MIDbYNzI2WrzLyeP
	 N5vvFu/HSP5z5zDGJsrY1i3ei5QfMQj4QZ9FKUYExwc4pXpgh0MkbIGV50iPLx6zJp1S8
	 G5fZ1j+K2lpGOnnh/9TUOSTObs/HqA5YZDGtNuNkeFDKEYl5TDlC8MCaThIivtsHQZy7l
	 dMPSXKyuOSiFTWyeOe21aVP+bHEnYrwVU6Z6G2PXf9J4GrebYtq8ZmIh5im9eces9Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z/mnduCj";
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABF4606A680
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CABF4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/mnduCj
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-7255d0d41ccso1283899eaf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075887; x=1798680687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=z/mnduCjpvByfzqW16yiR0y1qOXesrbxH2hPCJFnVJst4KwlDFwwwOJogsQEDggI54
         s/jGgfvR9g0+F76ugmjyPAfnwq/Bxx8358O8jujM5O7tLeyq7PqlsNxP8jnKLV9YEM1S
         Dek0oinyiV6KNw4SIGMDZAxqc/7lZw7icpg1FTEApL+0WB+h/JmhFDA/wFe4hmb/g2Yl
         iikxbHP5+aRw5TCBqF24zIXdiMc63M1XKPF+iQ7Iq05l1JtbCiX6VfCNOYHFn40Bai/d
         ZOt4EsA6Hws5iKYgu1Ri7CgYMH2nZ4JPNmy8ETx1UshbS7rLFzxpzz9M+tliIU77MJGW
         Z/cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075887; x=1798680687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aH8wV93llQqG2tmQ7JpWi5N4QA6f4yJ2GyxmcIvu5D4=;
        b=rXW4F4Y8kLYf1zdkRN9RNyyBCkjDIndWT+E2Q31Ufb/DGgNhW9ByH6rO6ZKwk5RReP
         fAdnl/ECxhT9BmKABgUnd1agJ76bscRGikB1H/spyGr9afmqjH4Q6A7PmJb91Q1jnOX5
         r7qyfecb0NN8KOH3jn+kMBABZsQ7uQJHyD/TrXgNeB4MwlsBy8GVdjFRnY+ZTZua9r3H
         RQEMlfTXnGET3VYCL+KXlBSVuj0BRIsC1JbtvxT3YVCY7N0UdUZgoXJU6LZSOi4TrM0/
         c7WVbU5HyNooVkBN3xMTDRrBCZ5cHfALoO5/sRENPrc4jDSm3xcUiDXvcX7Q79wJxY0U
         2i+Q==
X-Forwarded-Encrypted: i=1; AL+hErHEfNdYbw9BVRvBFGnPcH+4IkwOLb85UkNaBzONgE/cSSjm3qu/cKAaU+hi6pFYL8P5nBhh4YTLgeMp9kh2@vger.kernel.org
X-Gm-Message-State: AB4q+uHFaQBfHMKC71PXjIohoqkObyw4hynLuZTeOnfzii1a6fnHHr3+
	l7t2bpCNOo0luKcvmCSIv1O5ZzSGzU3a5Zkb0L185DoFnifJO9JBsrUM
X-Gm-Gg: AZFdTZeUaOBRIEKdb1i14lV3vBNeUmIMetVQbSB2k4MawoCVEI3wUT34nkYsDgMxL9+
	Oe2DHO8KBaOuvqoUYkzYo6BPelV/Hk2nNFv32JqGXCrSBBiCftCL085Yzgp2mV5XGxg0jUZWm2Z
	8iimB6qeuz58AHniTLcIMrMkG5N/oGyoMLCzr6fFzdYgS2OtylVqJvBiedXBVj0Y6yBb7QPEmEE
	l/MTOiLinFgjbX+mlUxmyw2XvZth0Os/x4yiXnLf0BhCg0WuUw6TKnlbj34BHAUAMKLFYHxPZCE
	cTHktlhBib4viz3Q5Wxv19eT/p6jMojCxA1isLLJIRSMSmOtoiK5/yzodjwRtFoa08A76dJW/Hj
	CC5mGOnRTuL9LC4US6i8kDnQZgqcbDtsMf2z54i1LDRcxdlsXZkoMWQedDbSCxj4OJ059Crion7
	sU4uXTgVYBddgbnGDsw2S/IjMdI68JM3uO1LOWnBM8HRUmLu/kjI/lShTueb6CWOqecWZNNXJtH
	Vg1+1AIvu22yw/JPpFX0RzC8OHU4gpaRg0WM1YKoX7W+IdT8IMDnNKEme+I6/8FkVYu+KYteiDD
	F7CeAQpn0IbE9fsue/9pzrbTp/Rb/AtkmyMYWqiScJKPjADYe5CjWoTSwpvYuN5/zfoHSmgmTUX
	AajmLHpNpQmDKh2q3x0ZkEL3hAsM6aqmfgMytmLu19oo0PhGT5VzycBg331eqU9GHKveBOnCJN4
	Wul6vC+vVHWfH5
X-Received: by 2002:a05:6820:6ae4:b0:731:3ae8:93a3 with SMTP id 006d021491bc7-73ac3c21c57mr5498113eaf.18.1798075886772;
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:26 -0800 (PST)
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
Subject: [PATCH 06/12] clocksource/drivers/pistachio: Put the clocks on init errors
Date: Thu, 24 Dec 2026 01:30:22 +0000
Message-ID: <20261224013057.3518964-20-oss.patchbox@gmail.com>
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

pistachio_clksrc_of_init() gets the "sys" and the "fast" clock. When a
later step fails, it returns without putting them.

Add the missing error path.

Fixes: 84583983c319 ("CLOCKSOURCE: Add Pistachio clocksource-only driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-pistachio.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-pistachio.c b/drivers/clocksource/timer-pistachio.c
index 57b2197a0b67..8203a1618d81 100644
--- a/drivers/clocksource/timer-pistachio.c
+++ b/drivers/clocksource/timer-pistachio.c
@@ -181,20 +181,20 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	fast_clk = of_clk_get_by_name(node, "fast");
 	if (IS_ERR(fast_clk)) {
 		pr_err("clock get failed (%lu)\n", PTR_ERR(fast_clk));
-		return PTR_ERR(fast_clk);
+		ret = PTR_ERR(fast_clk);
+		goto err_put_sys;
 	}
 
 	ret = clk_prepare_enable(sys_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		return ret;
+		goto err_put_fast;
 	}
 
 	ret = clk_prepare_enable(fast_clk);
 	if (ret < 0) {
 		pr_err("failed to enable clock (%d)\n", ret);
-		clk_disable_unprepare(sys_clk);
-		return ret;
+		goto err_disable_sys;
 	}
 
 	rate = clk_get_rate(fast_clk);
@@ -211,6 +211,14 @@ static int __init pistachio_clksrc_of_init(struct device_node *node)
 	raw_spin_lock_init(&pcs_gpt.lock);
 	sched_clock_register(pistachio_read_sched_clock, 32, rate);
 	return clocksource_register_hz(&pcs_gpt.cs, rate);
+
+err_disable_sys:
+	clk_disable_unprepare(sys_clk);
+err_put_fast:
+	clk_put(fast_clk);
+err_put_sys:
+	clk_put(sys_clk);
+	return ret;
 }
 TIMER_OF_DECLARE(pistachio_gptimer, "img,pistachio-gptimer",
 		       pistachio_clksrc_of_init);
-- 
2.56.1

