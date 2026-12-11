Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007698;
	b=na+L6SALPVZq3QxbFXV5WS4Iua/DZgnwbOFrIG88/bN0Vyt6tR+kPsM1CJXI53BlTNBc
	 Yw+W9Yj6Vp+L6C6VdsVb5FY8PuDmIhTBlByFs26LrMAm2g90V7j0LVyjKLHprUWPacBIH
	 Ilff6CWOxLouhXeyhFzyV2Xck5I3cG3kvJWIsr8Vw2uOjmG9BCQxxsd8UIRdYz7gUhqMq
	 LRNGfESvtXD6bPwuQAhAnvTpeqF92jsKGZmAmoPPVpjWvC4lDBAjA6gOuAqgMWRIp+6w6
	 fOfbZuicCHXpDAS9bYY3Wi4l2b9lnWigA24WsxHaSbOJXKhOA3rKiKT6NinCFmGgtVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
	b=om6nTJO6vJAKXaSjEPyMc5t115UVOAoVgtA+fxH6omLqBDvRP3XaOVGhuWBQZThLb8P0
	 gU3APp4EYDWNZzWhXocYuZWisQp6e1dmw8hrAlLMOFTUiGQxBv6gYgn0chsOYqAXF5UDg
	 tN+d39vVaOtskFDx7q9VcG+XysxJ8Cks1Fp3cqDr3pGGHI/VjcVyTC4J7vXyNcczz/gK5
	 C9r782IcVGdVFvby4mkRCbSsz4ePeNnheUholBW/EH7z0vBIqpVXgXoNKpGDjsQM+Vkvz
	 jKahv9Y4EOd2KoegkI9hsuCAfjrG/I1fVDoqtTtre1Kz8kk2Qq0qBap/eoWA26aHuXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHk7qNpP;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF269606A33B
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF269606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHk7qNpP
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso528698a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007696; x=1797612496; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
        b=AHk7qNpPlpHKAUFDjPUV5tX+DtKY1z5pFgp2QlfGhD76TIrCmpBrlu6sU9K1oCHeMy
         s3OYFohGf+AHgJU4yBXf4/nISIV7Ixqppwtk3RR68apkhf4jE4T5MKsVd8WGcMmXKN3U
         LYfG+5c6wG0c0WdKjJqB8cvvkv8ZFQ9/kD4VsejKg0CjHz17dQiY9QZSIiNvoprJ9MVD
         Ce+Z5Bdy8hPEFSTDaAT8Ru0JlzvtjR7DG0kZyAzyVQki0bTJY8ePk4mLLOVedGAiegl4
         i2tQt4h6M2tdPMBC4sYhIetp/Z69VancGC95zdgQkRj7oO28xMNbu/Azt89EpLCmeHhw
         oeMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007696; x=1797612496;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
        b=dfXRKvHp1BwpdV3OP4p3GBgAfAnpapSVtKAELy+Tb6G+m7jRVmQTiBN7dSwjCx6upi
         DuZF925IBvF0vt00F9OTeUdLNbiXT1OtxEAumRGx2wZfBgxp3U2UQrOXw9M5bQlFlugT
         LUQEz32MS8zymf0dAPUzh2e8YJNXVRXmqXHbXRsWqVcIGIzWbTjrEk9mxlXmjFBPazJl
         9xhf2pN6OHNR9uRw/mY58fgFwWyua8+ZGeH6y8AJPunoF+fD9c9tzKj23S3Q/m3B7C/U
         m1hTYp4UKr5xbje5uWNFh1E2aKom4LQ6Em1Z976K1JZywU7sg21TSBjepyRJiiQubsdN
         fxow==
X-Gm-Message-State: AB4q+uF1aqzeZ/WUUtJl3qZtwPNoSBL2dcvzHB4ohkAiDFW+bzA3ZyRl
	3i/sOYjnssmKk41uEK2nqNn4LwolwAZijpv2/obHxK5o4ukhVnOTGx4A
X-Gm-Gg: AZFdTZf7fYwtQWAye3OLducERmyTUfAKSOL8jCjq0NGozWuELm1LBvVOGw3ndh2aXX7
	HUgr1jeDpAVGcdjAi9haGVd4oPYFBZdJBxBekP8kB8iKZodIUzrGZYLLCDANs3MzHbj1se+0TaX
	hiQUZaIyx3X6mj1mm7NE4G4kNTZvw7tLK0wYWF7VJbqmMfkopISZbRsWdIrT3LPQQ7tA0my2mxJ
	DNWjvQxd8m9/xQYCowblKvU3cus3ulh+7hMzk/BWfSAYDKDo0fhT2fhagbqTIbuZH2etkd0r90L
	yz8ofIOY0hYb1UG44YZ6okGvwmvNdTiocsD4aLE/2rBM8GNqWTzp8TL6ISi9wXBFKSGgs2KbFMd
	D+r8BINakjy3M7TpZJEGiQrQdTxzZZhCErhnNC08CZ878jouBUCKBZ7jL4h5v8R4MYSH7PtGL5U
	AolRv84YPBDr0kUi0mZQTL4EvWSO32pAIsQFoysG0biwi4Zq3hK80qoDYj/E57YD3afRKSQv7BH
	yXDsHB7ZFZPzfcRtIMwgWLWZcFxGhoZ1y9gyNudtePEmDZ9YW8Dz4+G4vAESXmX23nAwyJrImZ9
	Qp4skcKtXrCJcYZlXeXmvSppJe+Th5ZGUicMdW3fAj2n
X-Received: by 2002:a05:6402:1e89:b0:6bb:1300:89fe with SMTP id 4fb4d7f45d1cf-6c2001c0f51mr1436651a12.11.1797007696132;
        Fri, 11 Dec 2026 08:48:16 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:15 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:01 +0200
Subject: [PATCH v4 4/7] soc: qcom: pd-mapper: Add SM7125 support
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-4-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

SM7125 uses the same protection domains as SC7180. Add it to the list of
supported platforms.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index bd050b02afa9..e76ef3b27b08 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -687,6 +687,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,sm6115", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6125", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6350", .data = sm6350_domains, },
+	{ .compatible = "qcom,sm7125", .data = sc7180_domains, },
 	{ .compatible = "qcom,sm7150", .data = sm7150_domains, },
 	{ .compatible = "qcom,sm7225", .data = sm6350_domains, },
 	{ .compatible = "qcom,sm7325", .data = sc7280_domains, },

-- 
2.56.1

