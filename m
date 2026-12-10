Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919303;
	b=KP7zlzj03+vFzCLtyoilB9t3pKniPtmoip5d+uNWjk0PS6Rykek2tdKawiQAyJp+Ao/+
	 /nZm8/F8oxnybaMPDXMSAkBm9z7eayUIwheeGa7ERZHFhYT648qlHCyeChvdL8jiLD1Rr
	 6rf+TDRNtMVEN7xaj6eJMjOI/kIWSQcHnXbCYV9X+m/e/E2Ea9FtR1HPHjcpmcvqBTMkG
	 49yHHJV9W94LLwF9ihuzGJgiSrFuhlOzLCUojCgTG/1ZZuM2a0R4oM8MWrERBilR2VYma
	 jvHH0TqoxmZFrmZDKjH5DlGRX7T1psvFAJigk1F8duIaN1A/kCP9rvkgHDxuxXnkcDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aF1J48m/wBP8hLbdOLbax2U+NQO7KNF/DDKxwyjUZKE=;
	b=UMVm/LKn2pHqQx7nFslsVYEnv4wD8GJo3QzWKN2BwKMjoe9JXnUL9fmNfyK8AOq9XwT9
	 K5PZyv6DXg9B1blJlbw2wNJXekk8t3swZO2cKbSIJfVGWZ+XY9bwHMKEZaFdb/4J1UAlD
	 sltfRZQ7kIiK5uUUdeuzENl2O6lPnF7/rGCgOYHv583OThPVgXoGkLIIkKK9/Zpeg8Imx
	 N12viEGTry+Gq7LI8b4J070mkOMw9dA/1d4Hx/BEeIiD2h9dLlLUwVkVyUmOJWaMkXZyh
	 gk8l/vJvVCoXq+8cZm/xNblWbi7+uCfs+IPzi8fnx/5fVFAa2RHioxKtzH5BNEDV4rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=cBwFLxTX;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B7D606A325
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 16:15:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B7D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=cBwFLxTX
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so5395245e9.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919301; x=1797524101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aF1J48m/wBP8hLbdOLbax2U+NQO7KNF/DDKxwyjUZKE=;
        b=cBwFLxTXE1CjyYLL4SkyNGF1koIASO2sb+GWQN8SSf2V1VYltqZ2YDu4XgB0fdJNik
         bLmE4EtGgnaKQ3XElaVx7N3OJzXnkhMplSU6CSMv0jhXo462ljuLDlH4ybnzUtcICUMP
         XuOmhLWIcJA2pCE3S/KRbgBtPwc5mVQKyq0bU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919301; x=1797524101;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aF1J48m/wBP8hLbdOLbax2U+NQO7KNF/DDKxwyjUZKE=;
        b=hMlSDG1BfFFkga0i9s+fCDCQ/elwyYicq5yWTKpF+nkeRKliV/8p/fvkMTw4mrtt+T
         Fl/JckGQ1vtzwfgFwJgvxet6ZyVd7/Vr/YC4Wo/jakFfisjAdQc/uNgJQZ5NrCj2Pjus
         WjLknWIi7RF+kCF9yN4kqsIqdgtL6DSUuaNFFtweSuiAuUjaU1di3ettKsf7XoSYhYU/
         VHCwLHtkjvW0ilcFI38y+TdOwpz+hFTClD9svQNagx8rzx3Mvv9rJJ6kojoxuVvHJ27s
         SxYSrBa5/QCTRUgmGcFQX0THUmRwka89sRrwk2hyP2YtUkf5f4+O8M4WSHVX60pbd14K
         xP1A==
X-Forwarded-Encrypted: i=1; AL+hErHpz89NBcRgdAJWYr4b7eoZVLMr/x+yAcf5h5gjbcrhys50cw6UikfScwyxLbRXQ8HA4I+854CGQVBdAthO@vger.kernel.org
X-Gm-Message-State: APuU4Z/lSJvcJd9q1WlW4q7lnbbEh7Sde+jJmJiaHNHFGCEBMNpC5Ug5
	92S4n9FX+DFwDfCOWYYffivgasVmvyAZLQ62PVK7ehPRUUmbZKphs2IV5yUBRJeIcWwub+36/cR
	lXCk4Osc=
X-Gm-Gg: AZFdTZf21n3xJ967vxyi3EDonLWmr8lG+VGQdK+ljbarVTrFNOSW1k5UGvFCmaHwPft
	O1Tzv4oil3putVyRAlqxrydmXDAHP9HOgvOnlX7NR5PdqIkL0Lke6jg0OVTAUOMB63fPZ/w1Lbg
	N9ezcQ/uqtEiccxZnVPaz1778SN/9lJ2A8c7xrIlH8bA2RWGx1CdtHPGbmhpQnhmgM0YbY6RDMS
	nIINu/IrH1tk0opzE3Wl4EZRqSNnOYPQFs/yRy1CZKcKeGt238vmyldAUwgWMEKjzHh6caBXXQl
	i2HsVUZ2YJauzIoSukcUIirjKZ5+khc2dTXyy1m+3rlF60Lq2arHrkPu+9A2VA15/CjDZgkFPqA
	pMXaahFM0eoJEUT4dO+V7lz1Qz0A+CWlmAQ0sxgshhPut+IVU5ValKL8CJrLYjF95g9sI/pjXOP
	WvdjVSsfCaw1jxBs+jSN2AGBcRrr6picpH2w07SlJXKIRedKhjMeGkWzpCG5JO5gse9MIaS3xrb
	yhUAstwywXV74pii9nAODGPC/rPGad/NnU+MLPIyV+b5ZwROx8M5Le1H8XMTuhsRX/qejo7vQqr
	ibkDXrj/gHvO61meVyFjW29BQWsf2HWn2CJDiqUI+HAKmTyi1ATQZCzDNbYGLA==
X-Received: by 2002:a05:600c:848c:b0:4bc:1347:f92d with SMTP id 5b1f17b1804b1-4bc1347fafemr91117085e9.8.1796919301129;
        Thu, 10 Dec 2026 08:15:01 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:00 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu.kernel@arduino.cc>,
	Srinivas Kandagatla <srini@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] arm64: qcom: Arduino UNO Q: DisplayPort audio playback
Date: Thu, 10 Dec 2026 17:14:54 +0100
Message-ID: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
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

The Arduino UNO Q (QRB2210) drives DisplayPort over its USB-C port
through an ANX7625 bridge. The bridge takes audio on an I2S input wired
to the LPASS Secondary MI2S interface. This series adds DP audio
playback on top of the sound card support for the board that is already
in linux-next.

The ANX7625 has its I2S channel length fixed to 32 bits. The ASoC side
of this (32-bit MI2S slots in the sm8250 machine driver, plus two
fixes) was patches 1-3 of v1 and is now in linux-next. What is left:

 - 1: the ANX7625 binding allows #sound-dai-cells.
 - 2: the ANX7625 driver accepts a 32-bit sample width.
 - 3: the board DT describes the DP audio path. An overlay that takes
      the DSI output away from the ANX7625 (a DSI panel) must also
      disable &dp_audio_link, otherwise the sound card waits for the
      missing codec and does not register at all.

Patch 3 needs patch 1 to pass dtbs_check, and patch 2 for the link to
work at runtime. Patches 1-2 can go through drm-misc and patch 3
through the qcom tree.

Tested on the Arduino UNO Q on next-20261127 (v1, same code):

 - The I2S bus captured with a logic analyser: S16_LE, S24_3LE and
   S32_LE reach the bridge bit-exact, MSB aligned in the 32-bit slots,
   with a 3.072 MHz bit clock. S32_LE keeps all 32 bits.
 - S16_LE, S24_3LE and S32_LE at the same level on a DP monitor, left
   and right correct, also through PipeWire, which now picks S32_LE.
 - 20 stop/prepare cycles of an open stream, 44.1 kHz resampled by the
   DSP, and DP and headphones playing at the same time.
 - With the DP link disabled by an overlay, the card registers without
   it and the analog paths still work.

Changes in v2:
- Dropped v1 patches 1-3, applied to the ASoC tree (for-7.5):
  ead74c6ae651 ("ASoC: qcom: common: setup fe dais before be dais"),
  48c6e14ddc33 ("ASoC: codecs: pm4125: add compander channels to the RX
  channel table"), a31ce44872ab ("ASoC: qcom: sm8250: support 32-bit
  MI2S slots").
- Rebased on next-20261209; no code changes.
- Added Konrad's Reviewed-by to the DT patch.
- v1 went out with a confidentiality footer added by my mail server,
  which made it unusable for some of you. Sorry about that; it is gone.
- Link to v1: https://lore.kernel.org/r/20261201131212.161224-1-r.mereu.kernel@arduino.cc

Riccardo Mereu (2):
  dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
  arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback

Srinivas Kandagatla (1):
  drm/bridge: anx7625: accept 32-bit I2S sample width

 .../display/bridge/analogix,anx7625.yaml      |  4 ++
 arch/arm64/boot/dts/qcom/Makefile             |  1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   | 43 +++++++++++++++++++
 drivers/gpu/drm/bridge/analogix/anx7625.c     |  1 +
 4 files changed, 49 insertions(+)


base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
prerequisite-patch-id: 0000000000000000000000000000000000000000
-- 
2.56.1

