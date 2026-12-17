Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499302;
	b=4DC96+jUTuoW/qGoGDwDleLAnkN0nEz1mymTAl68wbqyGif1AfKSIGCU2in8CikeCdCd
	 bKogO3TtFABCSaRO8OA3Zgx98m3bBRRVeAzO9GvY+7/n7sR71LEOCx0x5jURLISCIG0ys
	 1qBaBDKBzSG4Bkf9bdJxhlbgnp6ifZmqHPux/31V9PJ1BaAHFaD3HZ0Vk8KSRIPTHY+kC
	 QTYGwUhCF9yeLqWtD8W2VOrjMIVzHPasn2eypuNUdAJ+XFCLZpx7kXDoz56s5SHTG9viP
	 uhiZgiZ0/qSeEJj5MBDpGTVOOrrLZ6wfQtXCbexESFT/okHz4UIyvo7N9/09YPsayGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=gL1IzIwlp3lxuIW3vWBqs5i1RSwnSXPi9L1H5jPzxY8=;
	b=onAKKLEzxinPBHzkZg00ShRvIHPSUeo0FCYKsdvp6sk6z7YUpeHccZiZl2On23YmLSoh
	 wki7sFXGxDORP+vsWVArRTJk12MyByD0ETtqs3s5Da6YbtdJbUCA7DEzgTfmAHm0NLyM1
	 0qHOFJEH5X9jlz8S5Vo/iPtZm9/U7GP/WWLeIgkTv8joWWy6LMjne0WnLvJ80vGe21SxZ
	 kXh390YuHq7pGMZZBnqkX3uS33rRwK+TW3tf1j8SEy0yEq085RUUZsX2CtGkM2tibtuJr
	 pUXUp1ROO02qKbkbzmyb2DjBZTztA2N/vmf6zQVpk3ypeJWcAIQygER2F8LRtop3RIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ygCNGHUe;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30055606A33D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30055606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ygCNGHUe
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so4027775e9.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499300; x=1798104100; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gL1IzIwlp3lxuIW3vWBqs5i1RSwnSXPi9L1H5jPzxY8=;
        b=ygCNGHUe2IhW0Y37C6K5r+BSRgmJmZm6znQwOviv8rIZhe2U22z0ZjEIExDvkoAiRX
         d7Eo6FvcOmW+Tf2bFHiclCGXqdYlXectFcpbAQUUzbWo5pqOOCgVLbtrUzFcswwLWUsY
         yhM9+XUbX+zEkS9llLYRqsYgmO13M/yIQBtyTVyVVC485zmyCiPnc9h28U4PhPDi0/Ds
         /mU7vMptWthjxZl55fRskbaOyMV9YKVXM4ZgR60LP1hRor7jRUXTzqQbJ/koB0bI4Uj6
         XBWqic6PXV6OdgJzfP0Thh3ctSk/TApNCpxOvFKU/b597dQYrH1A1Gpk4deXXwnRHTX7
         zKiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499300; x=1798104100;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gL1IzIwlp3lxuIW3vWBqs5i1RSwnSXPi9L1H5jPzxY8=;
        b=G3c38nEPf3Ul5RPs/Sic2/tDloRPzu9ILb3bLFb+hI6t6Z3jIoMf6ZcbBwNurbuJLG
         LKieaDDPJMGpj5/4iH+AIHK4RVXv2H7AMZqxSho0ie8pH8d+Hphwqxu26FDVZ3yL215U
         RJFE9Tre6PE1jj/rjUUkkyTVFppQFZSgPenziQ2Emf58snSTT3lt5W8CwTWqPkcEZBBc
         Dmt6IlWXM3wWRd0TES+uPCb6v+elGr4yBSCftWj4R+OC4Nk7R21OByQC47jfH6So8LZZ
         TaS9eTkeCfp1mHdUYA//XDUCyWfzeSLxW08484vd04VTbZV0iiK9H3mWUXZkgLKSoeLP
         Fw3w==
X-Forwarded-Encrypted: i=1; AL+hErHWzNUvx/qZOIwJy5pusUn8QjkelZK+SHjr4RKSd1Vp/qOc2c3CPwUXIdGIMhQwIWmFJYQ5Khs+uHArzbYw@vger.kernel.org
X-Gm-Message-State: AB4q+uFwNy/sExPw9YrIhGqPsILSCUVTSHwpyEVB1Zbu4Zyiw/JTUgj1
	zKcXd3bl6JDCnrKTBjWphcuLsEp9LLVs19pi5M4g5NJ+4eGbeKga6JzZWG25uK0PFok=
X-Gm-Gg: AZFdTZfe7tPzBgzCqWNVWp64IR3qrP/1Jz1DaE+mF0zUOa++qvEjKXYrz7Go83B+fbD
	tfokIEwcegElr7r1WLgr2BpESb5aZnqNe3x1mCRUNt2tb6VLGaCnLAH0P2ohwgkQFf+kA9EQ0KE
	hdX5pdylGAtF0z/dhK7tt4Pt9HgNxy9qxveRJaahUwMCcPcoIB43aqxX7adr3j/gk/t0QZ9qj/A
	AZdAHwZ1rgfQU+vI/TNZOVYnw4Kl1+Gt1qHslwsJJinmX8BvXRxIsls8lEUmzbuOju9L7KLDx+A
	AcK4l5wq54gkrAkJr0+UgCdcmhdxmGXX09BJCy8pWxtmT8LLtPKN4rzMqWi5HN3iu43vp7cmqtY
	qzrTuL/2i01PW+haF4YJvPu9sXHKoLK8SsLHr6T+9rCWgbFzthySAqcdfEMHcc/N9ojLBBpFkCn
	BaTMy+pqUXuZT+6izUWFUwBqkM/+u1NoP3W4nIadUysJZjAnhHQGpSKFyinr1eWd1+fPa4DHKFO
	fnlYlZsYkITKuPsEj9FRVOIUyJA8q20yC06/A8YHy2zT3QZThAItGmeA9vNvJHqd8Ek0xURaICT
	x+XfwqFq7UqiFsDEaQWA2Se1nz7BP1qXaNPmfWSTqvkkft82vkRoOUHPUHj9n/kdGu9zfeI=
X-Received: by 2002:a05:600c:37c8:b0:4a2:133:45e1 with SMTP id 5b1f17b1804b1-4bd9e0cee8dmr21846625e9.24.1797499300375;
        Thu, 17 Dec 2026 01:21:40 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c573sm11576152f8f.22.2026.12.17.01.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:21:40 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:21:29 +0100
Subject: [PATCH v2 05/15] ASoC: qcom: sc8280xp: fix the lpass-cpu links
 handling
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
Message-Id: <20261217-topic-sm8650-lpass-cpu-fixes-v2-5-e7923adc2ccc@linaro.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4427;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=+2lgGqH6f61wV4LUBUui5sxs1XTc3vFVM5fqGIb5cW0=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI6maC/ybYxIF1BpZPlqvNDftVzUEu2makV5lCM/c
 oaBlOBeJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOpmgAKCRB33NvayMhJ0eYHD/
 wKZmJ2DU532kYX6VOTWnbq6plJLGfmL16fHBdqFGTXg4PXc1wABDO9ukAoFXTKVV0FDFIVK0CjuOUY
 njN+wuYPgG6Mt8S6Y39MzJ9eGjyihNp13WzoqtvZgO6nWW1fTfImIcFh/hbYuZc63Eiy8Kzo6Udmi6
 80tYOO6uT14fKaGte1DhlmX6eQXIE9JxMTbFpw5kMFOpmo+gDSk2oN+xbEnRwuCr0GdlPhFSOIWrX5
 CCAaNxzFsmyc8XlrWk9WYVImIW+ctUxfXIKIxZN6xVUGcDT9JFsw0ilB8rFijhOjcdxQatxmsvlRoX
 H9t4Lm84Ewku8XUq4OzagRKhu4M9xuyGljSywJ+1yqcCK81Z8GUulTIbnTQp2ofA5+MonP0TJJMgK6
 90AuRT6OM3F8tJY2xS0Qw1asWg38OlVCc51mqcSxMuRdYqFl7LjTpk2k3fKTdAXBLTfirzgbGFv3j7
 DTITE2NDfAd7aoX4/yaEoJG44gBWB3WXInjKARWOaL+r0s0gQ4C9PPRDDaJPKUZxhuFlQyP/ZKmLmE
 brVcsaNLXFZXpL5Ot9tqFk2s7TQB2ya2w0BPhooLbglxEhRN205IITrLx9qJlVXekplFwhYCsN7ILc
 oItSxorVYrS0y1CKHeD/I6ndlu7D9WrOZe8I1W1PZHriIHZqyHytqSH8YaiQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The lpass-cpu init, exit and ops are never attached since the preceding
condition in sc8280xp_add_be_ops() already matches all the non dynamic
links, so lpass-cpu links use the DSP init and hw_params callbacks
which match the overlapping DSP dai ids.

The lpass-cpu links can't be told apart from the other plain CPU <->
codec links like the Shikra QAIF ones from the dai link flags, so add
qcom_snd_is_lpass_cpu_dai_link() which matches the compatible of the
link cpu dai node against the lpass-cpu ones, and use it to attach the
lpass-cpu callbacks before the DSP ones.

Matching the node rather than looking up the lpass-cpu component keeps
the result valid if lpass-cpu is unbound while the card probes, since
the callbacks are only set once before the card registration.

Fixes: ae58d1de6244 ("ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-250356@kernel.org
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 sound/soc/qcom/common.c   | 21 +++++++++++++++++++++
 sound/soc/qcom/common.h   |  1 +
 sound/soc/qcom/sc8280xp.c | 17 ++++++++++++-----
 3 files changed, 34 insertions(+), 5 deletions(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index aafe12981cce..5d1cfb195dd0 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -5,6 +5,7 @@
 #include <dt-bindings/sound/qcom,lpass.h>
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <linux/module.h>
+#include <linux/of.h>
 #include <sound/jack.h>
 #include <linux/input-event-codes.h>
 #include <sound/pcm.h>
@@ -366,6 +367,26 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 }
 EXPORT_SYMBOL_GPL(qcom_snd_parse_of);
 
+/*
+ * Match the lpass-cpu cpu dai node compatible instead of looking up the
+ * lpass-cpu component, which can be unregistered at any time, to keep
+ * the result stable for the card lifetime.
+ */
+static const struct of_device_id qcom_snd_lpass_cpu_of_match[] __maybe_unused = {
+	{ .compatible = "qcom,lpass-cpu" },
+	{ .compatible = "qcom,apq8016-lpass-cpu" },
+	{ .compatible = "qcom,sc7180-lpass-cpu" },
+	{ .compatible = "qcom,sc7280-lpass-cpu" },
+	{ .compatible = "qcom,sm8650-lpass-cpu" },
+	{}
+};
+
+bool qcom_snd_is_lpass_cpu_dai_link(struct snd_soc_dai_link *link)
+{
+	return of_match_node(qcom_snd_lpass_cpu_of_match, link->cpus->of_node);
+}
+EXPORT_SYMBOL_GPL(qcom_snd_is_lpass_cpu_dai_link);
+
 int qcom_snd_chmap_to_q6(unsigned int pos)
 {
 	switch (pos) {
diff --git a/sound/soc/qcom/common.h b/sound/soc/qcom/common.h
index 927aa7c5b5e8..48a7df6f39b9 100644
--- a/sound/soc/qcom/common.h
+++ b/sound/soc/qcom/common.h
@@ -34,6 +34,7 @@ int qcom_snd_dp_jack_setup(struct snd_soc_pcm_runtime *rtd,
 			   struct snd_soc_jack *dp_jack, int id);
 void qcom_snd_dp_jack_cleanup(struct snd_soc_pcm_runtime *rtd);
 int qcom_snd_chmap_to_q6(unsigned int pos);
+bool qcom_snd_is_lpass_cpu_dai_link(struct snd_soc_dai_link *link);
 
 /*
  * lpass-cpu links drive the LPASS interfaces without the DSP, their cpu dai
diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 2fdde4d2da37..5287c0d57c2d 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -676,6 +676,18 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 	int i;
 
 	for_each_card_prelinks(card, i, link) {
+		/*
+		 * lpass-cpu links are plain CPU <-> codec links like the
+		 * Shikra QAIF ones, but their cpu dai ids overlap with the
+		 * DSP ones.
+		 */
+		if (qcom_snd_is_lpass_cpu_dai_link(link)) {
+			link->init = sc8280xp_lpass_snd_init;
+			link->exit = sc8280xp_lpass_snd_exit;
+			link->ops = &sc8280xp_lpass_ops;
+			continue;
+		}
+
 		/*
 		 * Attach the ops to DPCM backends and to plain CPU <-> codec
 		 * links, which boards that do not route audio through the DSP
@@ -691,11 +703,6 @@ static void sc8280xp_add_be_ops(struct snd_soc_card *card)
 			link->exit = sc8280xp_snd_exit;
 			link->be_hw_params_fixup = sc8280xp_be_hw_params_fixup;
 			link->ops = &sc8280xp_be_ops;
-		} else if (!link->dynamic) {
-			/* DSP Bypass link, neither a DPCM frontend nor a backend */
-			link->init = sc8280xp_lpass_snd_init;
-			link->exit = sc8280xp_lpass_snd_exit;
-			link->ops = &sc8280xp_lpass_ops;
 		}
 	}
 }

-- 
2.34.1

