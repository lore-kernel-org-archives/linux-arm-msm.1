Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001621;
	b=g2IHW9p7n77kJlHygBDIhXeGO3Au1Ysp7pj3pPmzN+gsXpsF3T5Y0EWBHYAt24MrKQ4M
	 KJJomoyrcS4WtbLyuMaXGvjkAnzlpYfzR4tO/gl3DP8pJaUgiHsuoWNRJjmcLu9FQso/w
	 z5+7Ikb0fyWKFRvYNTaNZk1kz1dHdFcvbSLBYDAofACxx47aQkcCf8GncWey89C4AiFTy
	 xtKJnZo4eaWkR5hJ7rNjhKTiLxWEwdV1EUEWAtiMFkgkSprGO6bPGs2HXxys2G8L47tsZ
	 Sg+jJCLkMwTasYXf3aiJq2NaKRkgEJp4P1Hay8ttXxexFNoCzTr/4KUPKTekrwqk/mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
	b=VLm2bgEWctplwyi8OqI2w3AlofUruKL5qdY+3ssKmodAooB+tJebjWt0cSp8FHrDim3Z
	 LTHlQLZHU83xt14h8r0cTEb0sKA6em/UMOU4IQupBlHfZEBzI01YGerVXyIKfW7qyg2X1
	 kI+9iOPgh4YdahI5PxhxXOAtZtNVk4Vya/Yr5snxfQnFO8+p/mexkYWncMNzDIEOqB4Zw
	 KnHM7aLqElj71bLuXcjEWsQwjrIkkBvCFkHjdThlIb0w5eP4tH2NAdKkG+YsZGcZBtjUu
	 OSx4raeSTSlBso5qMzwNJqryWL/sLAvWEDDo3zdDxYZL+fGXzeXn3I10SdP5StQT1fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwhdiAYs;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6DD606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F6DD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CwhdiAYs
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so95858925e9.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 17:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001620; x=1796606420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
        b=CwhdiAYs1eTIMat5X/FjL44/du7HxuxMrnNnX6kiaQ2SH0l3HqBBMR9fy8QFcKM/VX
         wC2fGlK09HCnTGHrQbUTvaO2WGb33FWEJT/IgHO81rzGpIFkBQJQM2tqSJSxDNOLwK0j
         Et8FI0gmvhC83WPkizTinO/5by+Bj1kb6cn4mD9WHX03qDsqa/ZwP92r+6UeQx1kCdca
         451qJf2GAlQeIF1hUm1d33MgmR6OlHz3H59qtndRQyt9lqFaDM4cyGgjsjmhNvJriA5K
         rQZgnJQBYKYiJmbLCTNx1hg/gL4JIjt5FvLjowIbjBqTb+Efr3SMTdSAGy319YbQlMyy
         b3GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001620; x=1796606420;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fMb5zfzpIPEq80+rrMS7/XxW9roEHLTUy6YZUPQzZNk=;
        b=U9QjFGC7rdbuCh0gi3jjfukwWjT32kJwpcGCXXMo8EXG4b+uHZV3/SUU4zkgKXJ/0Q
         cz/bW3krcIfVFOi0t6EF8rCoFWRGWKMnrd+np8CEtTT7QmrvIN2k+weWKutthhgaT7x/
         ZNccoJYEkgqfovR3mq0kXQZFvKbJotJhrgTpWPZIobeS73PEKdNtkfTOuNUUMQfxcgoZ
         3iER0LhGkTrsNGGqRli6KMz7t5x7O+iw1HwM0EIkkkfbOgvnckYaz3xzW4x+9Eik4oZu
         onuyoQ5BLjCllh/U98RRDp+v2yYpdNJ87cgy/As/ut58U9mbE55lqlg2EH49PCs2RtGS
         hdZw==
X-Forwarded-Encrypted: i=1; AL+hErFmCxC7tdjlvMXqiYeFCaVWNotcuU2qv+bsHI2f074KOQf9FXiGBfWyfa3DhpRPHe4tyuUeCnHlSMgDnZzd@vger.kernel.org
X-Gm-Message-State: APuU4Z+GOELdzO3OiZiZDlpFNFuO4OvK2CL3Lut6yvJN//NYPUCfCsZC
	E3TdpwldDU3h43kKCEaaGjBP/qVzsQFqPcODOF7Hafhnnzcg1YrO250=
X-Gm-Gg: AZFdTZdzKOCptNZ5ZquYnyAUroj/UF5XTp7ZLdFn4SfDuNtEsA32NniLPDPON96KcaF
	yd4+ai37eGmGphUO2hjBoUscbrEtj68zCae7I4wedPsfZbeBG9jZttGCKNxNo9iDcRtGxGcYQ33
	xsKxdtDo6bNlm+hYwneOQI0zgvFg6O72WLW2GGujjbEppnubgFsi1AZw/nYSXHvX7pE/knCN3Jl
	lf/PhycZBP+jpPyLFppfgKmN+hXyEjsWZ68chWrfKMweHCg9C7MU4bM5arAJMm3EXz3o9n4E0vZ
	H7HMfOsqyhy5CKj5iEQp8ijU9LF3KEr4dMUIKmDLiVY6LgrP1kOJk7vulbrGwtP4pIb5sMYakbl
	7fEgAsMpLDPcPKdxOZpqDN4YWRGTarUyRIaBmKu/Kmf2HOkSu8iStfOJWw/W1aZubMnsrYjYs8o
	F4i7mBcbium3MEHCTYYYDvX0k/8dijWh6U9GBhe5hmT0Y4Ox8OsnuazwjV8S3a/24T5BoJWqNN+
	emFLKp/hxbGjUCyno9sUnb5vprPNpcbW5fl6gNKLFnnqm5R6NTklAkK66kpeFvxrOuCV8m1n8vj
	LkGattYePRRuYilf+mG/T0mVC+S0JnAS1qaBm0i7f+0ZSQsu2hWCf0taH1LJOuwrpwKhj/Uq9o4
	=
X-Received: by 2002:a05:600c:5493:b0:4a2:8c5:5e5 with SMTP id 5b1f17b1804b1-4bb8881c734mr690728235e9.7.1796001619675;
        Sun, 29 Nov 2026 17:20:19 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:19 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 0/3] ASoC: qcom: sc8280xp: decouple Arduino Monza config from qcom,qcs8275-sndcard
Date: Mon, 30 Nov 2026 02:20:11 +0100
Message-Id: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for
qcs8275") attached Arduino VENTUNO Q (Monza) MAX98090 widgets, pin
switches, DAI format, and 256*fs codec sysclk setup directly to
qcs8275_priv_data, which backs the generic "qcom,qcs8275-sndcard"
compatible already shared by Monaco EVK, Monaco AC EVK, and other QCS8275
carrier boards.

On non-Monza QCS8275 boards this causes multiple regressions:
- Replaces sc8280xp_dapm_widgets with max98090_dapm_widgets and adds
  max98090_controls, exposing six nonexistent MAX98090 pin switches on
  Monaco EVK / Monaco AC EVK, colliding with max98357a's "Speaker" DAPM
  widget, and dropping the "DP0 Jack".."DP7 Jack" widgets.
- Forces codec_sysclk_set (256 * rate on MI2S, bitclock rate on TDM) and
  codec_dai_fmt (I2S | NB_NF | BC_FC) onto every QCS8275 board's codecs,
  breaking codecs clocked from a different MCLK rate or DAI format.

Fix this by introducing a dedicated "arduino,monza-sndcard" compatible:
- Patch 1 documents "arduino,monza-sndcard" with "qcom,qcs8275-sndcard" as
  fallback in qcom,sm8250.yaml.
- Patch 2 moves the MAX98090 configuration to monza_priv_data, restores
  qcs8275_priv_data to clean generic QCS8275 defaults, and falls back to
  monza_priv_data when matching "qcom,qcs8275-sndcard" on an
  "arduino,monza" machine so existing DTBs continue working.
- Patch 3 updates monaco-arduino-monza.dts to use "arduino,monza-sndcard"
  with "qcom,qcs8275-sndcard" as fallback (merge-order-independent across
  the ASoC and Qualcomm DT trees).

Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

Gianfranco Mariotti (3):
  ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
  ASoC: qcom: sc8280xp: move Arduino Monza config out of
    qcs8275_priv_data
  arm64: dts: qcom: monaco-arduino-monza: use arduino,monza-sndcard
    compatible

 .../bindings/sound/qcom,sm8250.yaml           |  3 ++
 .../boot/dts/qcom/monaco-arduino-monza.dts    |  2 +-
 sound/soc/qcom/sc8280xp.c                     | 34 +++++++++++++++----
 3 files changed, 32 insertions(+), 7 deletions(-)

-- 
2.34.1

