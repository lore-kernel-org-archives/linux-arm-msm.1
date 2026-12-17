Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499308;
	b=vJr8llC3G1r+/0bClRQObv7dXx2RKDQBDjwVdlrQ70DlL8eKF2yaZCVOq3ZWMx+JVZ30
	 HRBF1Jep9A5PWFn4YZVSdK9dANHN8dEaJ2vkwXlUUnvGeVu+nlOxgszuBb5eCyjBJELWj
	 wvKJlburu+mkpEtc1VQegSd+e0RqkkvFGlELrQytpM54DTfbOc5BCfe4t+I0Wpp/qvMVW
	 y97tOc+91+AWs9vkLAnJyg3BVa7Ebvei1hYAVjHX4GX7ygyUSKeKEhl/0zHDEpvpnp3np
	 fWYZPYQZqI4gM25UkZ6kN8J4aFmVgDc7VPzMzL7gxSlVdjZPJLmZ2hJYaxFPPAJhYFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
	b=cZaufBgDJVRvWx6gv3dwRgjtNj/CoxQJ8GRqbFNNyEekr498FXHOaZkFhO8C0uvv9EBf
	 lFqvLOmFIIA3+azkvKPMaf6R+rGU6Gc2KkSwVkz3MPF+vFW2WRReUd8oy1jUM+aaxjFEp
	 OZuIup1soTWQTbzQGUejYfLRZtCf9LE80916Evwu+vEzwMLV+hpMj1mqsplL+5HJEbnNr
	 NSEUcgrlKufHKtpoIg2/BEkTgUsPYeDlW2TayID2XPtWXew1S0ovMLBUu7HCPZw0fBJmH
	 4FuH8/jr8yLt80vMccGUYdFjQ1DqH96YFyd3k/p/NcBIaraSfX7/wSb0l9msUzkbgyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EzKXyDMw;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A704606A33E
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:21:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A704606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EzKXyDMw
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so415430f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499306; x=1798104106; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
        b=EzKXyDMwA6RT5NjXAhYpKOntTYNe1pzQ0cVRuDKwgQRKRPBliv44eueRGgE4aiSLih
         +t2J4/ksiBY8icd1puXnx8sZpJYDnMJjHA83QoEidFzzJMuEqCZGXT7h88+H7iXT5UEv
         3NrFVtDRzVpTvXVnWvSIiB+HrW5JR7hO5i2J7CE1QGknJvET/EZcLsxHfwJk7pOcSME6
         LAVm/IS4JnbBtmYGW9491Lt5QXRbD8G7CtokPje9svCeLeDz0Clg2S9BPuzMFe49FIXJ
         M2P/TcEUdXOrjqKZKmVdmbyg2hm/SB9CQvK8ElUh9yidgfGTz4A/hGHr5+YXAa1EFdzp
         e3Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499306; x=1798104106;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYWAid1d5FD4vb+gz5wdWjI2D9Leeb82UP3Jk9kqmsA=;
        b=l90hoxS9TcqPoYWmzmeRKtXhbRGG/3eyDgPJ43+6f+rWp1D7AleMKgsZrynSu0TuF4
         B+sDVEqBTVYmsZ5NBDiXCpbhCr9p1/nSkvRVaYOivkB40Ecbc4m0uh2QQFnhrMSkhzep
         NQAnyQAsIiUn25n6Wv88yOwlcpuREjorQTD+0S+N/BsKLFqggC4V2Fsbeo6grLLmSs0G
         X/lItDNr2IXYThp77LqmBc8yovS8odhs2dgsgwFI5CkVxVyAL7azYhLV2LwBp2KCOf4d
         CTyboWb6VI4H92k6GCGWnWdWaTZ9heoyGDjcbyFuJ3zIu2yvD1Olq5uddTzxGYt9E9f2
         fA2Q==
X-Forwarded-Encrypted: i=1; AL+hErEMcAojdTszdoOgecvyTprSEpwD4fztH9DygBkztmL1gJXxKvPdynSryldeBYB3Ym3kHrLARkS2pOdSxS4X@vger.kernel.org
X-Gm-Message-State: AB4q+uFWomYJhwpV8C86EPUGO8jjgoABFcGd9jIIEePvUsE1SIC3esgK
	9QJEkUXsAZCMt1CtAber9o2r96fpdZoGj/cvy+ETadjp6o90JQF+46CwGPH8oygdXuo=
X-Gm-Gg: AZFdTZdFSBlSMzgwBM7CWZdiHas7VMRtQaI+KIoj+EhQhilmtEgVGdH5FnEZiUYSNrZ
	IsAbml0qal3ttwsfJYIF42EYetpfcstXNImJnkIzn4cK8LvAJsbr0wFbMNvakzaV+7YqNxcys/P
	63R2wNmTm0hfolr376VG2PCTITSGs7oUS8eNR4LKLbD3is14aBH7DI5PkGemT8yZYUvYSU4hvlb
	oel1eMK+yqmyXJ93SmbPg1mH+elNB66Xh4njGtZcFk4PHHcuxnINEb6Xr6Kc61Tgc2seZQ7Inns
	LfVxpf0Fkh6m+X4cJ3t8ep5G4fiOwrqn1LrxfflHH7JI0Vf0o0yaFkjSw8hjZEHPBIGxIuJvoKt
	IwcujY/LdSQgyP2IkHFwiO+dUvTMaTr0aMfvrjtiFndN9pWGpvhtdLVQrlEqUcCHkicbWyizRaZ
	AJ3D8CbEzwvF+Z7txu1XPqZeYsoSlOPu5o2U/U5tB5z+viYMGCRLjnJ0CjbuXYUOKQcqY7gfmLE
	rSxuvku6NEp5oaUZM8z7ndmtSqHM76YFP+trCZ875ZwKgmzkaAqyySasWjB2A6ICdRbTMu5oKHr
	ahyYsvWQAedjKQf8oDvVPTQkMGQUenFxYR6Lne1C0yztvSw8hXdPIWMY
X-Received: by 2002:a05:6000:2c0a:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4ec1e238423mr1969717f8f.31.1797499305883;
        Thu, 17 Dec 2026 01:21:45 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:45 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:35 +0100
Subject: [PATCH v2 11/15] ASoC: qcom: lpass-cpu: name the codec DMA regmaps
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-11-e7923adc2ccc@linaro.org>
References: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
In-Reply-To: <20261217-topic-sm8650-lpass-cpu-fixes-v2-0-e7923adc2ccc@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Kenneth Westfield <quic_kwestfie@quicinc.com>, 
 Banajit Goswami <quic_bgoswami@quicinc.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Srinivasa Rao <srivasam@codeaurora.org>, 
 V Sujith Kumar Reddy <vsujithk@codeaurora.org>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1526;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=OTdvqvefyxqRGi/psIKd23sFtNT++aqCnz+We4htVrU=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6mc0iwqcW4zw2oILvIrXBom7gqAgHpyQ3O1/3Wa
 bR3HFvaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpnAAKCRB33NvayMhJ0ablD/
 0amhKSjvev4Pke1YxqKI7f/RkYiMutji4d/M2UHpIy5cd1L40dxngDvuCAAVYJNu/b7z1/vXb2quzB
 t6OLJWmZ46M68Uy0dDND0csYw7ZxX4Pi98SLZcWm2T9jPtESr7LFTL8WOSBEjjzUydgN2g5fbiqPfv
 CtqGm4l7GT+2VsVu9htKqz4OxaZOLgyyuENakcLY3Jav7lp9qVR7XcGGDD+gDbDRxxifOLc8tq1UmB
 3q/S9Libbb1QQFJNFkKu57n87i+a9HGSBnx2gf02OuCGe0dv78zXrR9vcOYwEowL99ks+eY6J1ursn
 4BvXKqWa2RzQ53Mu4UMQLntQJNPIfsP4lwuYc+5oFfyliBCqR53mS5Nk6uITxACTC0UxuARUsv65TG
 Vm9SmS7CqdB4m7j3DAjXl+OEJA45h72jLefRLj3RgWpHFVIKkNeZ0qucFJ+7hQEduX1fw99yHXymuQ
 oSHUo2dWbs3lyUfAd8SVarcCwhq1bu3o28UmqDuwJBCTDcz2+LKxLnNeJndNgRzoDKq8efVUCw3cvc
 oFRKdlWgTKgJ4cvxpWv9nyp1l/xoS7vrBSwq+WtHsByBEdNzcuSkyShkf7SUL+2scmjJAoN2Zj3stF
 YKrCJ0nei+e3ZVu1JnBnWBDiV6EoboKx235CPSoIZLnjyajpjmDu75tacV8w==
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

