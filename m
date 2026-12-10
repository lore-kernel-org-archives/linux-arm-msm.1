Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913586;
	b=hB4DQjrtBCQbfMGdzFkHz1yF4AOK+VnJOr+I72y/vza4OhbnzC3zjiD4zN42Rh1SjL7P
	 NRHg/2eElsJeeJ39V7bqEkcx3BUg/V44IcyEXn/5FXDlxuLd9+3OueES4CTNT1RSB/ko/
	 eeezDFBOZZdzFMmTUbSfFDTmYvh+8dwWiEDwMtqEuKLqBtVWzq8W9Jfllu7+b6H9+qzMv
	 L0YOklcTvNbYL1HV3ZHfVxxw/NvVz0BXk7I8ZHQICzFmz9ZPEWv77OiaJpP5VGGs0ZZJK
	 O+OmMTWLBI/22+x/uc9QaukusSexETDa4BEesAuZ+pkyQ4yXkfU2sUKIFg1Kvs0fA2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
	b=jy0B/0o93oOXxL9/l5MupWXCaZnKSGwPMDO/mHZQ9NEaywOI9SY+fbZaPrIN+PvY1lEF
	 mKBHxZgNEug3/i6z52QXu/NC/8jVTRfdSGapru5tKzSuzRBoi6jNZm/fejCZ6xwOBhJ4S
	 rv5/Eo4yMsm4l8ez7bj62EPYqsT8636/dmpUtYsfuI6lFD0NEmydiMegN362Q6WzCDvZY
	 La7/Y5NIuBFHtizB8It1Xmr2/Q2POoXfGbb+sC6tmSbbFLKt0naZfJgutQEKpBXt6zHjl
	 51t0/2AYwBZPlayhtER6rOnwK8ElaA5kB4i9JGbP1cKF8aZhFUWr6TGsALJBaokLUsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GPyPpUU6;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E21606A686
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E21606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GPyPpUU6
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a42b34e930so1906934f8f.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796913585; x=1797518385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
        b=GPyPpUU6yDazZmKcAmsWHLmV1oDZAgfnFNzbQG5Eaiw8haONwihR1TATizK8ZMG29a
         B+floVpo4jLs93PfzhMMSTDh0oPiVbfYYcdmzMSHOEq8LI9OfRfmvTEaG5gw45OnltCW
         AF8Vig/Um04B5hLKa9KvUNdMKBL+FmNwoVhnM7tcl5cXDIsJ9KF4RyQ+0RUjO+DdsgKQ
         wrgGBqjrkdYlSjHDTTImXpp8JUxO7BkD/VS0apAwnkmXqhXC1xeOeuglgEIBwsWBtpxN
         LXbNauE83djqEY+IMy48VJHqaddl6x+4xpJ977qR1hrm0PWlObZJtsaQNWQmCwR8c5gK
         gn3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913585; x=1797518385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
        b=Zo6sGaqm0GIiMzGRl+C18MxDkkgzHCyyXRr78jcMBCwucd95+iw1hq+CAspFAKlQBI
         M1YCM5CulcpDsNgyWd5wfeY6ze2Xd6MJeHCGXkz8SBM27AnqhpblW7DVzdFMirOiPRPj
         jjBtKgyp9nSu85sVd4eDTPuN5eWP0vp2D7hAltH7ekLOp+EA32GhWq5YaagBNHVFaf6s
         /LgqCzRj70KffnP7W9qYuDD9DBx0j1QNYJVBkazMaH4kCHsWAe9lgTxllksL9pYK0IoA
         h6KyIilLI0sIHT9bEiNLhaImFvfIkNexJveCKEJwmcVm42SYoFFAp0Uq54Av37znk6XW
         D2Jw==
X-Forwarded-Encrypted: i=1; AL+hErFLElffezqXzKtvB7xQXtTIrjWNbboC7JWcpsDN1U2ZGlLNZmyYgl6zoeHoMDx2/LMlumk+qxaDxaBHdQTN@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ElX1QtwTCOT2ZIUkNK2yudaXYJElESzdA1/1YbLCDY6qyUS1
	dED6z3foYRopn9PcwSmAXJ26SW1VnYsegPSiwyWoFy77bgiJOOHgkqgvmCJS/wtuZys=
X-Gm-Gg: AZFdTZdgnHOEKyvr4jn6N2C3pWU9vpq2wV4mfKVsGzn46BXfAKlGRO/fJkusPbiLGke
	umS8tV1insURiHAP5yHV5PMWp+m6omnlu0PjgGB75x1ZhEmYtZvQSiB1dXNsGf/kA5qyJM1DVH1
	z6bg8ZiCmYcRrE08TuEZ/Nigk8GoGIPiukbfsbr+4M1Ci89G6LjhrPOlRPK1RKLdf6+iOMJrCDv
	GAHnaCkWPIlEZFadZ0jJ+CJ7TRXnG39CwgumOeMOgud6X5h5hh3zlwa9XDXPJ0O/E3IUvdrmqHK
	zQDqyRVBHsOwd0OmrzFvvPSmI8+gqLg8UAmVWoS1eGS9ObN2uEHSma3ewhsz8Ji9T3yx2K5NLUq
	OAuT2JQu9KybvPQ6Dl/8AHlxJS12nqGxI3ujvfCSx1O28H1jHvEwGaOUFQ2zdGCSXb8FDpXLYc5
	7+z32mB1khkeHCZpTX4EbFxz7vlHmqdJNP9OS5iM7NWksxuVXnaOJFLsOblxkah4yU3pJ+6Qtgh
	o3R47v4SF8YDb7x+9p6S1Hd4ePc2OGknVpQvDaHCxi69vJnJbE6c1TGYbf/hXF1/q6vhEa2ibqL
	XP2I41i+4ycb0tYtqLANqEhVXqW4b6zRY8F5bfkn2QjiXlCSOA==
X-Received: by 2002:a05:6000:2083:b0:4ce:a6cc:18d2 with SMTP id ffacd0b85a97d-4e04adeb561mr11463697f8f.10.1796913584438;
        Thu, 10 Dec 2026 06:39:44 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e28834fda2sm2552282f8f.38.2026.12.10.06.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:39:44 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:39:33 +0100
Subject: [PATCH 10/14] ASoC: qcom: lpass-cpu: name the codec DMA regmaps
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-topic-sm8650-lpass-cpu-fixes-v1-10-b90ed214e5f3@linaro.org>
References: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
In-Reply-To: <20261210-topic-sm8650-lpass-cpu-fixes-v1-0-b90ed214e5f3@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1526;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=OTdvqvefyxqRGi/psIKd23sFtNT++aqCnz+We4htVrU=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGrmki3eH+e1XeweAd3m2h29gBKqEf4h/nouTHWFE
 SqobUDeJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq5pAAKCRB33NvayMhJ0TRuD/
 44vdC5QsYFvZBzn5sezeh9JtsWcDgQ2FhlGJr81V5wXKjmPlR6Xj5QhyEvMbPwKEckkrLYiW3mobDy
 3EabF4aPoSKKN1HHxd53EvqFrit0SslDMsE4E6tl5U17W62wqwyOuNXg+xv22eGJe0J03cH3bHWiPb
 3eODITHcSYLSuOX1F8+sMml2BxkRjYe9zfIssTfcgM9Mpqkll55m86TVGdsWDHeD8n9U2xk6nfHC2q
 WyquntZz1dbK99FuukvfXKEJ/vqtd4dbiLpjEEM3gdHRjAunkQzlefQv2gbBYRPsk8f3pUZegCc7Ig
 rz+bBGf40Umaq/vGrTu6UYIfaAAz5VZWKVFkLNk1bl9bLvHAcML8FH8z8EEIC5DK0QhznaDpX6Jpy6
 iZVFZUcn/g8PoqHWclqzgl67zyDdAZEABI8nmhZa+5+ikGw3UQVxvE0+4jhu9e5XkJy7mpnBCYlriy
 mdASvvvZlfrPYU2qKcVdgzyMJiBH6dSBXroedwqCOJtc3dSH8iIxcov4RStlw+Vi2fn04/UhlTSGdR
 OrULQb+ksxU48OIu9VH8IOe0UGnfiazOvonJExNe1Eo/9qQEmu9ervD4zprRAyOKZitKmimaAvpytP
 YTxmuTHDnp/+IURLvJALeudkz/eCnF/37HBBP0HlHBNSovUhxyElLFdwls2w==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The RXTX, VA and WSA codec DMA regmaps are registered on the same
device without a name, so their debugfs directories collide and only
the first one is exposed.

Name them like the other lpass-cpu regmaps.

Fixes: b138706225c9 ("ASoC: qcom: Add regmap config support for codec dma driver")
Fixes: e3d64d34720b ("ASoC: qcom: lpass: add support for optional WSA interface")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250234@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/lpass-cpu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/soc/qcom/lpass-cpu.c b/sound/soc/qcom/lpass-cpu.c
index a49ffdbca0b9..357756282dc8 100644
--- a/sound/soc/qcom/lpass-cpu.c
+++ b/sound/soc/qcom/lpass-cpu.c
@@ -1107,6 +1107,7 @@ static bool lpass_wsa_regmap_volatile(struct device *dev, unsigned int reg)
 }
 
 static struct regmap_config lpass_rxtx_regmap_config = {
+	.name = "lpass_rxtx",
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
@@ -1117,6 +1118,7 @@ static struct regmap_config lpass_rxtx_regmap_config = {
 };
 
 static struct regmap_config lpass_va_regmap_config = {
+	.name = "lpass_va",
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
@@ -1127,6 +1129,7 @@ static struct regmap_config lpass_va_regmap_config = {
 };
 
 static struct regmap_config lpass_wsa_regmap_config = {
+	.name = "lpass_wsa",
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,

-- 
2.34.1

