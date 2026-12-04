Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399605;
	b=XxR7nB66DSJTyLSwG/g4miyiGiPnPjMd4IVwD7OpKj1/bafI8y0G7mQkT8jd9oVu5xWu
	 CdFdTCWbhOgijTWmxLv/qa3i36s3b+BKHx3Fz2WrmcpJ1CeWtV0mjwfVnPAjOmV1oo09T
	 GwG6nhDLMvm124/f67SRok5BIAqgdjsiEip+6Bpy5uRt8eHLqjzTnzE4y3hUL9VXGuwHU
	 /AOtbEziKGxHcq18+tYP0xX5ssUIsbjaj+QewwFbpAP6I5G13YmsjjQMB1jKZUVEhbd0i
	 S6kqoWydQBf56yfvXIVa83eks1Ykzlf/inaRq45eJ/zPQjahG4IwoIwkYGA1K+4/FoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+7sWJOTqPY9D+y3Gx9VPiekAfSjJLNRHIKCpZ5WdD3k=;
	b=wE5DVcRl6zTuRmdKaaL6q4hKeZPhzCfl5PdvRQw+KKcNoRlgYt+0ZCKZzxtSf9DMfk/p
	 FF3rz7J3SZq0z5g9nsMoDfxodOMDeiffvarbbazI7IqGRDXhLhPEH2K8OUqp2UdPXwpEZ
	 Znm/CbY9PZ7ezVPFhvOKWMS1fcZ9mX5ow2tadM84BmnEExgsW0mk6TOAKX015igK5bNYD
	 q93gpzPrOo+OTK4yK51hTDZNpFa0p3VljUq7Hpxb37QfyIhGltk8MVBNC7XcqZ4iPDab+
	 eAp+1CExDBd52ZieF6b77Plt5Zn4HLTcl/zx8sgZm+EBRSGmv6jgHnpYYh4CL3LOaHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=igTLrYVQ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A989D606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 15:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A989D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=igTLrYVQ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491971ac844so1024345f8f.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399603; x=1797004403; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+7sWJOTqPY9D+y3Gx9VPiekAfSjJLNRHIKCpZ5WdD3k=;
        b=igTLrYVQ04+Wze2brbdlmtgj9tK9BbHAP3RzDn6SmUzpc3l5DMxH7J7gWmq3+amLDM
         k6xCurxRJ0R7TszXrU4d/PMDYDXBZ1trpD+vqWKF0Jfg1RoQ5KwtY4EHF98+3xR68YUW
         dwwH3d1fbbJ+CrzBq51Z4cS7OXwzEVy51YQi9MvTq5XTlTwRMfUyzzH9N9x/F5vpDuYw
         QmkIlkVebQ6cp2m1z0PEa8blduwDBf1ZXO+4nlv+1HtZF4wt6znAglcrNa7I1X5fUcmT
         6dvWFniMfqo5RmHk1CtRRD+dVE/lwz1+9NmDT6aVR2fRElIG//C/oS20kKOYd/mYUwHj
         Rhlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399603; x=1797004403;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+7sWJOTqPY9D+y3Gx9VPiekAfSjJLNRHIKCpZ5WdD3k=;
        b=NXM6xx9aFgmUDrlTv7xP46Pk0Bmvtj7ml23lNzAQpdgTSzj0PEkiIAoO7GXZ1dmu6y
         nD3Fwx2ylfG8EOaZD+S7h7Xs/r6cos6e8ZU3FF6b72GKI7E5Lc+IoFJFAmv+T0fTiuD+
         igkTQoxnLh65r8djXp+vpVnCVvDNoGTtMCAyEG1VwYDpfeTqH11AePof3ohQ3jiQJBH8
         7hPfx6jdBC9WqrysdFCncVUr+X0U3nd3XXtmOt568BRN39CKLdlH/WFPzIFg6Kan/fak
         dq5XGGZGqrZk+VlRzQ/cCNrsMYBCnUs7UwL9aY7PIpZe1E1ZxxzajS6fWSlw+3O/tnST
         +O+A==
X-Forwarded-Encrypted: i=1; AL+hErGHwbJ9NQmJ84Dt/91/E7J3PCydps72sEpGM638fDrUCrhu9ppf4zbdGcWbYRElbNFZAyIOrH3dJpBZ4zAB@vger.kernel.org
X-Gm-Message-State: AB4q+uEb2iUcCxkkx1Nxo+os2q6j+wodKlVubee7sMO0E71OKi2cpEbk
	/l55JvrQZd0P1uDMOZcD+L0W6wCS/Vas5pQjyAJT8xIwB1HmVlOVOEOc8Ana8ophzbc=
X-Gm-Gg: AZFdTZfvZrCITX5+2h+ssPMRtwORIxlwP5j916p87MgvPnju6cZeb2zNWwQwRAtO/HI
	/CFm22i/RaWkvZPBgAkflFG8i4AxsqorlMI8L6sqyNaiHTxYOx7kV6d5vcFC0xdrFWMWinnb745
	TLiqx/1hvoCnyIjc+d0m7dXj0A/sR/Q6nlylge4C/gwJPyVPTYggPpIdzhgX9AySgZ3kuJ73VAQ
	dWaCyXwXvboTTpleqdUNQJPKDY4CbJBQDTyPDgzqxX4JHVa5Q6Zlwn2aU9OKFSohOdA5/XUdA9t
	XCfkL6GgxMgCRgNAEl3AYXlMN3nQZTL+UL60n0R1QSE+46Hid1N8icieWsWO+LPNcwe9ETgzspH
	obu1AI/eyFJt+OhQEdCA9ThjzR/OmvJacwte4N4ZK4xyw/vfeFgZ0YH4e9X/fUw1F0RUo7S53AW
	+P75liPw1/Q+37V7MwMrOpyJVnYOsZddJeIPTc0FriExKxCtJCU+zwaZGrZXah5nQauEoBm/lTN
	TVfgKeleo0gRM9H7vZyuHov+PJuaqlDxFdOjFsyDUbSI+J3Egm/SDNGg96awEKrUyks4ZjG7wfo
	/wSrwM0PNxU8GbPbZOa9ZVsmU0QF0XImqwQldMl3a89lcc5+/J9KSit/2M/xMhauESNxEsE=
X-Received: by 2002:a05:6000:2413:b0:498:a72d:c097 with SMTP id ffacd0b85a97d-4d1e8cc3678mr5226062f8f.19.1796399602925;
        Fri, 04 Dec 2026 07:53:22 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:22 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: [PATCH v3 00/19] arm64: qcom: enable SM8650 audio without ADSP
 firmware
Date: Fri, 04 Dec 2026 16:53:08 +0100
Message-Id: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAOThEmsC/33NQQ6CMBCF4auQrq3pFCjgynsYF6VOoQYpabHRE
 O5uixtNjMs/efPNQjw6g54csoU4DMYbO8bIdxlRvRw7pOYSm3DGBQDkdLaTUdTfalEyigOnSii
 pC55XSlYknk0OtXls5On8bn9vr6jm5KRFb/xs3XP7GSDt/vABKKMl1LkWUraNVsfBjNLZvXUdS
 X7gHwIvfgg8ClAVCGWjmRbNl7Cu6wsNPtGGBQEAAA==
X-Change-ID: 20261113-topic-sm8650-el2-c6caf4237ca7
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Sashiko <sashiko-bot@kernel.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5998;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=/FKT5hhaaC+3XaWzY/25oBU6atD2b8qojSId8teLC6E=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHpClUvYDENY1vQwQ+wtzeB96BsqpHJl3G2JZhf
 nEOXYeqJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6QAKCRB33NvayMhJ0edoD/
 4lSQtW4adf/y0m5ywY9xnvikC/MXy6n0/SlsA//7pkVbRWNhKBjmCuut/w7ZvJRK1sJjoR/XRiXBqa
 U5UPqDhgg1DvAVKzytQ2DP/WQT14RPOAz0byabjwIfLG3fORggBldiq6SpOq0qrrRjW74pDr5lk9XM
 GuPYa8upxBf6bBZCbeSRD2CLspE5zftHJTnwJeHPwhYsoeTc2GvFI4tAzDsVKarm2C9yuHycrPI2O5
 7YCncuO9ZeKqAzlhl0sokoHsyE5krezzISeeV3OYOczpBLe5PtvNLkPJJ1c6s0AC/e3nEz/jeJZnFa
 FnKEUN6HzA56Jwfw2awocOnpmhhGONbDJqrtuzbMcvv3ej6OjAgotj96vT2mWJ0UlFp/74rzFAr7sj
 zQFErryyVjcU52JjTNT/Z4V792wErGWcFM027TZTEpxg8RRdwLCAb4bo1mtVySMPy7tKA3hkRkqna8
 X+xuKjhC9MHW4A80+CtbiEOVQeyz7SSpNklHxjwY5i9gyTJCWpUloq9SLBD7V+SCLP6qavBNJ190yR
 SHIystLHn2p1RhTDnJ4t0pJO46V1sRnH9RTPGcQycK7f+87DDVE6Nb9dH4LTKhs+hPvlveURae3GA6
 21FbjoVy8wokmOpVpOE7YxP9VgbZ2vLNzxULbB4tNAfeuJZ0Vr2FlJUC7DGA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

This patchset is part of a serie adding the necessary plumbing to
drive the SM8650 audio interfaces directly from Linux.
This is required for boards like the Valve Deckard that boot Linux at EL2
without the ADSP audio firmware, meaning the audio interfaces must be driven
directly by the application processor through lpass-cpu.

Without the ADSP firmware, the LPASS clocks, memory zones and audio
controlers must be controlled by Linux

To support this, the series introduces the following changes:
- ASoC LPASS core: Prepares the lpass and lpass-cdc-dma drivers to
  handle multiple LPAIFs for I2S ports, allocates and maps LPM buffer
  memory for DAIs, and adds support for the optional WSA interface
  and Senary/Septenary MI2S ports.
- ASoC SM8650: Introduces the SM8650 lpass-cpu variant and allows the
  sc8280xp machine driver to be used with lpass-cpu to keep sound card
  bindings working.

The patchset starts with 2 fixes reported on the v1 patchset by Sashiko.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
Changes in v3:
- Rebased on next-20261203
- Return error when fetching wsa irq instead of -ENODEV
- Link to v2: https://patch.msgid.link/20261124-topic-sm8650-el2-v2-0-174e159f0f69@linaro.org

Changes in v2:
- Added 2 fixes reported by Sashiko
- Add WSA regmaps callbacks instead of reusing the RXTX ones
- Fix irq disable for WSA like it was fixed for RXTX & VA
- Check IRQSTAT regmap read return
- Add missing LPASS_CDC_DMA_WSA_TX4 case in lpass-cdc-dma
- Only enable mem1 at first for initial WSA support
- Fail initializing lpass-cpu daiops when no I2S dai is registered in DT
- Add va_enable along wsa_enable to check if VA dai is registered in DT
- Move MI2S lpm prealloc in a separate function and handle VA clock
- Use proper offset for LPASS_CDC_DMA_RX0 and LPASS_CDC_DMA_TX0
- Only allocate VA memory if VA is enabled
- Use correct size for remain LPM memory check
- Use VA mem clock if MI2S uses VA LPAIF
- Check mem clock set_rate and enable return values
- Add missing set_bit(chan) for rxtx and wsa channels in sm8650 lpass
- Use LPASS_RXTX_CDC_LPM for lpass-rxtx-lpaif
- Correct rxtx/wsa dma channels count
- Fix reusing the sc8280xp card with lpass-cpu by detecting non-dynamic DAIs
- Link to v1: https://patch.msgid.link/20261113-topic-sm8650-el2-v1-0-5183f6aab9fc@linaro.org

To: Srinivas Kandagatla <srini@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
To: Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>
To: Venkata Prasad Potturu <quic_potturu@quicinc.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Neil Armstrong (19):
      ASoC: qcom: lpass-cpu: fix RXTX WRDMA current address register readability
      ASoC: qcom: lpass-platform: disable the RXTX & VA DMA interrupts on stop
      ASoC: dt-bindings: qcom,lpass: add Senary & Septenary MI2S ids
      ASoC: dt-bindings: qcom,lpass: add WSA RX and TX channels ids
      ASoC: dt-bindings: qcom,lpass-*-macro: document less clock when ADSP is not used
      ASoC: dt-bindings: qcom,lpass-cpu: document the SM8650 LPASS
      ASoC: codecs: lpass-wsa-macro: handle the macro & dcodec power domains
      ASoC: qcom: lpass-cpu: get the optional codec_mem3 clock
      ASoC: qcom: lpass: add support for optional WSA interface
      ASoC: qcom: lpass-cdc-dma: add support for WSA codec DMA
      ASoC: qcom: lpass: prepare to handle multiple lpaifs for i2s
      ASoC: qcom: lpass: add support for MI2S_SENARY & MI2S_SEPTENARY
      ASoC: qcom: lpass: support mapping I2S ports to multiple LPAIFs
      ASoC: qcom: lpass: support LPM memory type for I2S LPAIFs
      ASoC: qcom: lpass: allocate LPM buffer memory to DAIs
      ASoC: qcom: lpass: enable the right codec_mem clock when usin LPM memory
      ASoC: qcom: add SM8650 LPASS CPU driver
      ASoC: qcom: sdw: allow LPASS_CDC_DMA_WSA_RX0 as soundwire dai
      ASoC: qcom: sc8280xp: allow using the sc8280xp card with lpass-cpu

 .../devicetree/bindings/sound/qcom,lpass-cpu.yaml  |  74 ++-
 .../bindings/sound/qcom,lpass-rx-macro.yaml        |  17 +-
 .../bindings/sound/qcom,lpass-tx-macro.yaml        |  20 +-
 .../bindings/sound/qcom,lpass-va-macro.yaml        |  13 +-
 .../bindings/sound/qcom,lpass-wsa-macro.yaml       |  29 +-
 include/dt-bindings/sound/qcom,lpass.h             |  24 +
 sound/soc/codecs/lpass-wsa-macro.c                 |   9 +
 sound/soc/qcom/Kconfig                             |  12 +
 sound/soc/qcom/Makefile                            |   2 +
 sound/soc/qcom/common.c                            |  45 +-
 sound/soc/qcom/common.h                            |   9 +
 sound/soc/qcom/lpass-apq8016.c                     |   9 +-
 sound/soc/qcom/lpass-cdc-dma.c                     |  48 +-
 sound/soc/qcom/lpass-cpu.c                         | 463 ++++++++++++---
 sound/soc/qcom/lpass-lpaif-reg.h                   |  51 +-
 sound/soc/qcom/lpass-platform.c                    | 501 ++++++++++++++--
 sound/soc/qcom/lpass-sc7180.c                      |  10 +-
 sound/soc/qcom/lpass-sc7280.c                      |  10 +-
 sound/soc/qcom/lpass-sm8650.c                      | 653 +++++++++++++++++++++
 sound/soc/qcom/lpass.h                             | 199 ++++++-
 sound/soc/qcom/sc8280xp.c                          |  88 +++
 sound/soc/qcom/sdw.c                               |  42 +-
 22 files changed, 2071 insertions(+), 257 deletions(-)
---
base-commit: 0b5bb03d26a268f2606e3f574b277a1105136328
change-id: 20261113-topic-sm8650-el2-c6caf4237ca7

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

