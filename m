Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130742;
	b=uyO2gDF3zviBKkn3GFR5oDpFP6deg0lEFk7/zk0cGMSbhq+VyXW5xxrkDz9tSPpDf3ow
	 c3nMhTdVbpNt3dg8ydTszEnrYxhejcbgWfecT8WqTAkhSEHZdI9k0/GjhNPOQ2xYZEjSj
	 4vS53VDYo+LT1LY+wXmvyA+zkzkxpzwveIsX6GhXjPQHZiko3Gv8D1yWNQjq9HaOnDJGl
	 zF7apzikLsFMbnlNEAyL1KdWON+JlqOIGc73fKXQS/WLhGm/gfSM3SS/1wki0Fb8vxGZY
	 3TB7ilIS+ZRwXIYL313l4Xr7p+WdTqqDXOfD8LbiDv7u+t+fR+URSSuSRyoSyjqQR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type;
	bh=JrscRX5CJQ5JYOwhJ4KsIaAKWJ1fJVZUGfB/9CLpevA=;
	b=3LEx102pRQ+mZkqn3YNnFsZzdO7X2H7NfVSgsW3Xjfo1K+X6vAwxVCjh4pWPTlViEkDN
	 CKerjIyPdLnwKmUEySOASumyjtuosgMilfRR0ErBVyHHqhNEze47I5/UsG80CNQ3Ttt5H
	 pYFuxgNvaODgOyJOi7xcs+iJDp/lY+XpaHGhvbSrUaLR1q7SO0SYQHvaalgzz+G6matSQ
	 wgu8t0Z0K7vzQx/uaBLs1vVdiGrQ9iUK8J2sOAIJIlplXIPIQr5EkPocvJl7Gjm0ukof3
	 9LJGqkY4rcdycr8YaX9/KvwRVG+gdB47rnICUUmTcH+B4Hb2Jcg/sJwrdAQMlDu/Pew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=dhd3oXxf;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B850606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B850606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=dhd3oXxf
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1587791966b.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796130740; x=1796735540; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:subject:cc:to:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JrscRX5CJQ5JYOwhJ4KsIaAKWJ1fJVZUGfB/9CLpevA=;
        b=dhd3oXxff3zkjB8RY6cu8rC/z6OHdOvyF49JYFE/6oe8mXewVvVJVbIj3cPoSUL4L8
         LgHQ/sHKAqPMegCK0V6SgC1Gv8F7vxUqNDFXHDCO5Nl2jrr27rHa+imIlRAoEmKnIftV
         JYU7+V3V0EKmaDLpFnL/BahgWC+cou5XJ84X0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796130740; x=1796735540;
        h=content-type:mime-version:message-id:date:subject:cc:to:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JrscRX5CJQ5JYOwhJ4KsIaAKWJ1fJVZUGfB/9CLpevA=;
        b=0RA6tCzIh6cPkKuvyF8YNUkfULi8WxhoaAtwGqAn15DkD+fd5sURU1jGVvl3UrXtLb
         cvJH4FKCq4qVDRNXtuFIIKw6TA52gtp4NjOVDaSVzYwpmNVoMVJUzoOgRG4VJ5Gp9USd
         42ZNekhmwaiEGB4054+y4/AlxFSJpTECO6nVS815LyVfin1SQkPmPoXRL5f90SQxfZLG
         As27b56aH2eKBg5obsqL1jbYoCDnA8103O/3qDW9nbjgYT87n6LLuphMJL7DeXAY10Y3
         ZyD8bcUe0V30HxMROVozh+mFO5i1+Nmpq92FPD4pw2jJEe4KI5Q+CV63B4CJi7hBDkm9
         4CtQ==
X-Forwarded-Encrypted: i=1; AL+hErFlC3O95q4FvWOx24NSmWYJDbKoZ6lhi3sBUqVV0yFo70mfhh7SFNos6MPzcHaqGdL3v1CYKIRS2aRGsISX@vger.kernel.org
X-Gm-Message-State: APuU4Z+j1YID45FuB6Q00Ey17ZIdAjehfVojrdkj0QgCKFDxYfqlbwZZ
	SFaNVXvGlfdwvulEQakuBr1LqNIZGo7MuUp9wdYePRJDzaicjxujL1N8NsBC6PVLTCO0N9r3NFf
	Nw67Mf6VHgqQLqCQ5lNS4IWVSQUAYrcNewX8EgzuVoGsmVjoWG62GZdGOaJe/
X-Gm-Gg: AZFdTZdK7VxTqXcjRPJqlIFuQ26dzSB1mLPPU11jk+vTQ9fgz2VIDQB9a40XJjRVVYp
	kouXj4towEMlg3UiE7C+nMy8pJDQgJLzUUZyKt72KSG5kEDrtPqGkPhfnPDFNoDKNCssad8W0iH
	rc2j0anDoMVVl6TI4gGL5NQ7xc2zSDKA1G9aLBmYKXw+pMibOcBPdT/g53cN6pS9gh+GhvXetCc
	abK+3JzCRNo0Bw002i20D/PFFzNWDNsIdkj7hoWLxAu9upe7uTLiRC+6Xy4Ctgs+HYq98l7By0m
	koObjBFU1XpjXDPuoWRbtKxc0iBRrXIWCuxuVoKyHgNjzzrGqChjvK9pbNNFmuDMVXHvjQ/uGdY
	przCN3iYTtLVSrcrNyIlMHQDp+x2KzdXli2xeiVUw0I4a42LnD3xBejszwC3fha1hQKFaGHv5IZ
	Rozp/shURsCEj8aDwtIKDwHfb3a/BLqiR3jJFRocsxgKtzDc6qCYGU+sWfuc1OvYg44/Ks8wHVD
	olYgV8lHTcC8T73coL1Z18zHNdHJ5PUeejXn2tswKYqZz7GOmcv7yXDeIXjA0QLM3Izo6laKPZD
	k5qK9/lXo6F4RI6Lz4ZO7JZG2HncnrZa3dcHRjqR0zS5XX3FtY1jvUY7whi66g==
X-Received: by 2002:a17:906:785:b0:c43:ae92:9ad with SMTP id a640c23a62f3a-c513a999796mr2378745566b.17.1796130740370;
        Tue, 01 Dec 2026 05:12:20 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm77939587f8f.59.2026.12.01.05.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:12:19 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Xin Ji <xji@analogixsemi.com>,
	Alexey Klimov <alexey.klimov@linaro.org>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Riccardo Mereu <r.mereu.kernel@arduino.cc>
Subject: [PATCH 0/6] arm64: qcom: Arduino UNO Q: DisplayPort audio playback
Date: Tue,  1 Dec 2026 14:12:03 +0100
Message-ID: <20261201131212.161224-1-r.mereu.kernel@arduino.cc>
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
Content-Type: text/plain; charset="US-ASCII"

The Arduino UNO Q (QRB2210) drives DisplayPort over its USB-C port
through an ANX7625 bridge. The bridge takes audio on an I2S input wired
to the LPASS Secondary MI2S interface. This series adds DP audio
playback on top of the sound card support for the board that is already
in linux-next.

The ANX7625 has its I2S channel length fixed to 32 bits, while the MI2S
backends of the sm8250 machine driver always run with 16-bit slots and
a fixed 1.536 MHz bit clock. The board therefore needs a way to ask for
32-bit slots, and the rest of the path has to accept them.

Patches 1-2 are fixes for bugs found while bringing the board up. They
do not depend on the rest of the series and can be picked on their own:

 - 1: register frontend DAI links before backend ones. The board DT
      lists its backend links first, and without this patch the card
      does not register here ("Failed to add route ...", card -19).
 - 2: out of bounds write in pm4125 when a compander switch is set.

Patch 3 lets a board run an MI2S backend with 32-bit slots: the sm8250
machine driver takes the slot width from dai-tdm-slot-width in the cpu
node of the dai-link and derives the bit clock from the stream
parameters. Without the property nothing changes for existing boards.
The MI2S playback DAIs already accept S24_LE and S32_LE since
commit e03e85ff7500 ("ASoC: qcom: q6dsp: add S24_LE and S32_LE to MI2S
playback DAIs").

Patches 4-5 are for the ANX7625: the binding allows #sound-dai-cells
and the driver accepts a 32-bit sample width.

Patch 6 describes the DP audio path in the board DT. An overlay that
takes the DSI output away from the ANX7625 (a DSI panel) must also
disable &dp_audio_link, otherwise the sound card waits for the missing
codec and does not register at all.

There are no build dependencies between the ASoC, drm/bridge and DT
parts. Patch 6 needs patch 4 to pass dtbs_check, and patches 3 and 5
for the link to work at runtime.

Tested on the Arduino UNO Q on next-20261127, which includes the 24-bit
fix for q6asm, commit f29b683543cc ("ASoC: qcom: q6asm: fix 24-bit PCM
level via media format V4/V5"):

 - The I2S bus captured with a logic analyser: S16_LE, S24_3LE and
   S32_LE reach the bridge bit-exact, MSB aligned in the 32-bit slots,
   with a 3.072 MHz bit clock. S32_LE keeps all 32 bits.
 - S16_LE, S24_3LE and S32_LE at the same level on a DP monitor, left
   and right correct, also through PipeWire, which now picks S32_LE.
 - 20 stop/prepare cycles of an open stream, 44.1 kHz resampled by the
   DSP, and DP and headphones playing at the same time.
 - Headphone playback and headset microphone capture still work, at
   16 and 24 bits.
 - With the DP link disabled by an overlay, the card registers without
   it and the analog paths still work.

Only this board was tested. Other users of the sm8250 machine driver
keep S16_LE and a 1.536 MHz bit clock, but the clock is now set in
hw_params instead of startup.

Riccardo Mereu (4):
  ASoC: codecs: pm4125: add compander channels to the RX channel table
  ASoC: qcom: sm8250: support 32-bit MI2S slots
  dt-bindings: display: bridge: analogix,anx7625: add #sound-dai-cells
  arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback

Srinivas Kandagatla (2):
  ASoC: qcom: common: setup fe dais before be dais
  drm/bridge: anx7625: accept 32-bit I2S sample width

 .../display/bridge/analogix,anx7625.yaml      |   4 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   |  43 +++++
 drivers/gpu/drm/bridge/analogix/anx7625.c     |   1 +
 sound/soc/codecs/pm4125-sdw.c                 |   2 +
 sound/soc/qcom/common.c                       | 182 +++++++++++-------
 sound/soc/qcom/sm8250.c                       | 114 ++++++-----
 7 files changed, 216 insertions(+), 131 deletions(-)


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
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
