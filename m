Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798448994;
	b=kTcBoJKV5KYPiPGeMEWHdxkFV3Bzun1SHvbReA46b+pPaAHUETzGMgKZFcbzvNdJroO2
	 71Nu0ekYR61Gyt4HGkmcFEAdn6Uiu9W5J3wrQoeWyzrE/bjISc8+YWP7pev491p5krTmL
	 0CVAIiZhFWeNfbKWa4SvUcCagm76ZMqKbkfPYnng7r1ITfxKtjRVJD0PG4o87temvjYx6
	 FdSQktiYmFtUwuV2KLI+Wcb9r+Lg7xDMHhPdFVkezBcH13g/zcm//8E3Rr/KPdIAbLFSq
	 p9cOWdTcNoIS1PmHdAbzikGnYAJCntEeI/gyC4BdEYOmSPhyx1ZijasVzkYoA0LwB4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798448994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=5kXp5cRuQkGJWORCkGLWCwTWjfjR+rHk0OIP75lZsws=;
	b=AoOHzriqs32Dia4ksZRWX0bfNlBT6Df/ToeBvN67B6XLDj7TMX6r5XQ0TXLLUaYD7B4L
	 RQloihQURKKzKp/VCjDlrGqcTQPEL6l+t4IQZ7XCPfEInUDSxmzBp56xYpFAEmkEG0Vr3
	 jRBDDU8eS94/17FaFQwF9Cb4kaXzlnLTbRQwGbKPJ59TwljaFhG+QnVWONEzuNBD9gI8Y
	 5x2gDMdj8M3ucQ0baekP0oIyCygdOjUZS9/tO/ukL3B/LHKyYqafEUaZsuMpypz4wO9xV
	 YTxvx1cYjnyEhseALcdM8SgCHewHT+sl874YJmPOSr1BYQ01EAJqjFi1XyYJ1Z8iFDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EBgQJPDJ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4B6606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 09:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C4B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EBgQJPDJ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so35465265e9.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 01:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798448992; x=1799053792; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5kXp5cRuQkGJWORCkGLWCwTWjfjR+rHk0OIP75lZsws=;
        b=EBgQJPDJ0bhWxE9qF7MNoD7frZrFc/SkSSdm/Ozdw/p+5dBjRSSRUXC5uZgOEaWDFD
         gp/cXHcvQcOKSB7Lw+OmuPxSY7sHbkqSCYMrTGRfVBgRk2+5w5YXXIsSCQpPfz4EOF8I
         Khqt8VurOHZtIiN1/PvmG45L0ktka3gsTRrPT5pV9glNHQcyEX6nOUyTMsAJpgWOzuWW
         Kbo7kp4d4oT5J0tY/karsfyrjZ5tHFCDFgqwkw1k2W+zkOaPuVfBaiVFITykceC74UbU
         gLFY0Sfi8h5C9sTVtxNTyXRknUYWvLH35AaJDxo/0XBMqWO/yssu7lvzbJpp75HR1CcP
         CCDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798448992; x=1799053792;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5kXp5cRuQkGJWORCkGLWCwTWjfjR+rHk0OIP75lZsws=;
        b=HBXbqIGMqCx3jMdipeegHjmA2RlnO4YfJYbQGwXS+2m/LUnqm+Yla4xcGK7uxObPJ2
         1gD4o0sgaKXeZVaZOfq9/21+qtCOaVC9jQKJOTUt5UmtqZoKGk2HCHQwfIXPn+cs+2MV
         m8fRsQ/vyUN1PDd/k/ey0nrydSgFOaJbkSuRo7Ni3itTEgs1O5ggBx+KTrI7rHpUXGCB
         qx6zIoU7vd+YFR23KUJmXIoGzoTtB2Dk5EgbHC4shf/Bo1jzuY7JjZhstU/Wa3PSIhss
         d6NsBG10nEhoHle1DuWCvTTJmi4jgg5L/GogB1/2+ARX6205eqxB9oUeH2Rc+T5kK3Kv
         Gu2Q==
X-Forwarded-Encrypted: i=1; AL+hErEzDAhXLOFBQWK5m2Q82boJ/rklWlTfvHw0F8AHnTdLW+TjdRKy5NuOXMIrsUQv3J3teuczFKeaJOBQknk+@vger.kernel.org
X-Gm-Message-State: AB4q+uFrOxZH/l8+qvEsTK+HszGBBTBqnWNn+6DndCdrPSqBD8pylhiP
	Ih4JXOARpeDKtSjHJT2qW8z/upMBVVn8VqLn3I10JgjOEmphXCmXDEIQcpob9+s3a8E=
X-Gm-Gg: AZFdTZfUHzgr3Ql6FDgtdZcXeh/FObnGugK04ctVm1dAE/TJ2dxcSWpBWVnnskfhlRd
	z3W7XwmHwWYqawp7U5mHO4bSP0WgBx4bwpqqA17h+BTcchMtWBwoGUBa8ukdF+f946lrkgBayp1
	D6ZcA+1YMPMxlWMvtAaxHeD8FVFllmLlpR4uqsK07ofPn2FffdAitNQy8oMPLbMvU6XUnUsO/oA
	4xcUgK8Epgbje31dyko7bvudm6/tqjQAyb9JCnFex+3U4tD3GXuHFrcKpdtCx88bkZaDor2E3L9
	pQioa3prc4/C5HsGFGEufa8PtZ1M+9GndTNAUENlfsNlbmBid+to55qLVlZgf+M5DJEbmcgND30
	YvWaGNaLcKtKCG18iG8xoUymAZwm3XfivP95yEpsvlBqg4C+LNcqmak6nCDTVQ5RRbaeeFq8A2m
	z4wxFubRl/rLaRvFnk6/NNnj4Q4R1oEAkhh3QS+QPwj6jNkrfFrUCNO2JyrdY1+kbwB99ScYX5d
	lCLc2nV4w6jY8r+8shEvWLQtj+kXm/nExJ73Y090Mnk5UhTOwZwWTKbxhokUZKwFuxBuPw6Gf/H
	ZpuwqltMTQ0SJ3tT8jL0KquTZmL2dohDtwik9blzo4b1w1ryZ0AMZH38ajMA
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id 5b1f17b1804b1-4bdcf891323mr287361515e9.9.1798448991599;
        Mon, 28 Dec 2026 01:09:51 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm488916295e9.4.2026.12.28.01.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:09:50 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 10:09:26 +0100
Subject: [PATCH] ASoC: qcom: q6afe: Use a union for the port configuration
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
Message-Id: <20261228-b4-q6afe-port-config-union-v1-1-08e126e4103b@linaro.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6DIBBA0auYWTuJoKXWqxgXSAc7LsACGhPj3
 cV2+Rb/HxApMEXoigMCbRzZuwxRFmA+2k2E/M4GWUklpHzi2OBXaUu4+JDQeGd5wtXlDBthHjW
 1SrevCvJgCWR5/8374e+4jjOZdB/hPC815ORtfgAAAA==
X-Change-ID: 20261227-b4-q6afe-port-config-union-41c53e86a890
To: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.15.2

q6afe_dai_dev_probe() allocates space for all six interface
configurations for each of the 205 ports. This leaves little room for
struct q6afe_dai_data to grow before the allocation exceeds 32 KiB on
64-bit systems.

Each DAI ID selects a single set of interface operations and
q6afe_dai_prepare() uses the same ID to select the configuration to
pass to the DSP. Use a union to share storage between the mutually
exclusive configurations, like q6afe.c already does for the DSP payload.

This reduces the size of each port configuration from 120 to 44 bytes.
On 32-bit ARM, struct q6afe_dai_data shrinks from 31368 to 15788 bytes.

No functional change.

Suggested-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-284176@kernel.org
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
Sashiko spotted the allocation threshold while reviewing a TDM change
and suggested changing the struct to a union.
---
 sound/soc/qcom/qdsp6/q6afe-dai.c | 4 ++--
 sound/soc/qcom/qdsp6/q6afe.h     | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6afe-dai.c b/sound/soc/qcom/qdsp6/q6afe-dai.c
index ddcae0c382fe..3786c5fa3403 100644
--- a/sound/soc/qcom/qdsp6/q6afe-dai.c
+++ b/sound/soc/qcom/qdsp6/q6afe-dai.c
@@ -29,7 +29,7 @@ struct q6afe_dai_priv_data {
 
 struct q6afe_dai_data {
 	struct q6afe_port *port[AFE_PORT_MAX];
-	struct q6afe_port_config port_config[AFE_PORT_MAX];
+	union q6afe_port_config port_config[AFE_PORT_MAX];
 	bool is_port_started[AFE_PORT_MAX];
 	struct q6afe_dai_priv_data priv[AFE_PORT_MAX];
 };
@@ -455,7 +455,7 @@ static int q6slim_set_channel_map(struct snd_soc_dai *dai,
 				  const unsigned int *rx_slot)
 {
 	struct q6afe_dai_data *dai_data = dev_get_drvdata(dai->dev);
-	struct q6afe_port_config *pcfg = &dai_data->port_config[dai->id];
+	union q6afe_port_config *pcfg = &dai_data->port_config[dai->id];
 	int i;
 
 	if (dai->id & 0x1) {
diff --git a/sound/soc/qcom/qdsp6/q6afe.h b/sound/soc/qcom/qdsp6/q6afe.h
index 1ac70eb62857..6efe6ed5761c 100644
--- a/sound/soc/qcom/qdsp6/q6afe.h
+++ b/sound/soc/qcom/qdsp6/q6afe.h
@@ -235,7 +235,7 @@ struct q6afe_usb_cfg {
 	u16	num_channels;
 };
 
-struct q6afe_port_config {
+union q6afe_port_config {
 	struct q6afe_hdmi_cfg hdmi;
 	struct q6afe_slim_cfg slim;
 	struct q6afe_i2s_cfg i2s_cfg;

---
base-commit: 15f4f7a83fc9080678d04991e00865fcc5fc3535
change-id: 20261227-b4-q6afe-port-config-union-41c53e86a890

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>

