Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269249;
	b=nDt5ggizywwXApQEa80BOOy981E5P6uxgSveGKW77V7ltV6Q1Svz3eB7i3p0SsLlu8cz
	 t7MfEDb/ArG9Y389iUJphtHyCUrZhc4S0yLsCAzZ0sjD31QoILRf1bOZ05r30DffzkZuj
	 DXVyB/aYSAr/z66kj5/OKs6wFcjbj+JUfDSA9jICAngtRoee3Z9iME2/p6mSvYqMv9G2L
	 P+GL1lMS4VHUQABugB89MyKYQGVR/ZVMQfj8VJ3ru8GdawaEm/+/r1zF9AtEtI0H5T0yV
	 VjV+Pa0rHgBQnsTmVNZbobVrkk+EMwUeQrc89LeeKbSVRNwLq26IcCbe7mfk8y8nQFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/dSYmr1h1nd2tghrvs6o+Xb8xnAKp3UHsUJKacEQTP8=;
	b=n/LlhIZ/ybTmBRE+o6Eo9GOZRCksGFRJ5ZVeTub8EtOBcqbW4Sbfl1XkUNcpxh9YEPJQ
	 txAvu6kcemT+fgAOdBe10yFzMl0p+eZjkP8BZq3GkgPHTpVZ8aUFx4jSx03gv7kLAOkhq
	 EfazJ3qGTXQZ9UfSuYFyK1TQXNjMRbTAe6jIfrW76IxeLFmiHCOPhMepm0B8lSVJjfuHQ
	 2sMICdAlH5OUx04hgM/TjA+H8AQ6niraMsHqU7y4YI1k/cSQ19vz2PA4YvlQJCI7HOScB
	 RSxjJMIKx4N+4oBgdXpFyerGbIxeqK2a48nWzKZUZ5/IvAWkz00LkircBePLSe5kkmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Pi78Vl;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5717B606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 17:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5717B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Pi78Vl
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4d28f75d62so542637666b.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269248; x=1797874048; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/dSYmr1h1nd2tghrvs6o+Xb8xnAKp3UHsUJKacEQTP8=;
        b=O9Pi78VlZAH+ZsxGWbwZve1zgeOp2NlNU2W6NIIOsscFH9T3edi5dQMdCXA6k7HkCG
         Xw68HywxJ7fGWQyHR55Tgu0Sp6nd6oq78DNIaT2otT8EedEAUa+c6wTWIKX5IX0a4L4y
         ztkLMWV4EuSkjV2q4WQkI/OqCagKDwTYC0IfKLCESBg6kpb6Z4/XZv15mPygaxYrBBUy
         pxkZ7mr74U8b+/jZ6UOj/4te7qhusFKcF/g9LTNd9S8/Y9+HCTM62IIjc4NIWgiKzpNb
         SMy1b7I5aBFtM8qu0jAIzjv7YjivXqYg1IaMpsQhZzCfE5RLmrSL0sLtv0HoVZ4O5/Hy
         XBnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269248; x=1797874048;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/dSYmr1h1nd2tghrvs6o+Xb8xnAKp3UHsUJKacEQTP8=;
        b=daxEzJ9ciGyXZyIzaOnDKcKTULK5F4v9okb1MK1XqTSKFR4rIdetNW8pzRkeKZ0cwz
         QsHrgaDdZno93qJSGWHUCjaYGfmgbkq/bDywKz5EL5ekovyjS/Evd/LqnsBRNG5/0ELq
         gQi9DX/0Yinhj/1WZJ1bOu/rWg7t+sSf1AkmoDA0ISEYgfvX28U7hYlKebQo+NjQmP6o
         XJzBAJfx8DOTlaLEQodcx1TOVxJPm4UhtMR5P3j0RzK1iDN+lSU3P2HKxfg3gldNo83E
         f84cppWy2yVHb6zCirHj5S+/2LJbgWxW9UnKxDkHubsYW3unpFU4Ved6Ru/+U9qIUq0U
         jZ+Q==
X-Gm-Message-State: APuU4Z+gR0smdIVEl8fgV0/hzfFdGB5f7KleAavhqpFT9182ewCaF8ux
	aeapzXwoHNLAHG/jb4N3g66Vr+aPOTqcDJ8wpPjtnQbgEc8iOWG7vB3e
X-Gm-Gg: AZFdTZdR2bdSeXVfaWoavOnBnuHbPMIzXYqlgx4sd+jZtku/b57tamQBtu0I466rTGq
	bwEvqQbpqS2x/UCr4I+vSuXHSSsOSxWF3Xw/wgu6mi4Ee1YZXbx5zvZr4BjU+oXTojGueNxs56z
	ZKg2qiSQPu8/+gZiuSaaeJYCYPZ35XE08zv2f7YsSKdPFWKMsfogazKC+zGYiVqNuZA0Op0tEV0
	a7FGFumTRA8W3aD89gYm4YEc+ZwRWZ0CiQiB4OfF3ddwStHzDFTbwy7q20WlEVDAAuANd8m45v5
	rr8N88ob/hleeklcmH+elPBlo14acmEjUp4NKdYbKzilHyKspU9tMkHv4eUaNgHZOz6g3Vhjr2H
	+QU3eVmfUM0N1ag0BWHNRKBhTnpDx+BU5qhzQ1m+W40ON/Z55TwzuPtVcT3Hfzcoe+7pkIwHvaJ
	chWa4cJKFQKO/YMqHPL4mBTMGfyhwPnaOOeFIfe7nLJs5skP/nkoNbJdUTUfT7vbFshO16k1CR/
	3sbUQnA/lDuBZVjjdHMs+J8QrPV1etj7bnapzuGB8u13pePibYRHep3NAblXp5//zemDNHmPLTV
	lgBcVyUESV4i8wBLNPM6y/G03ZP/jvG9Wzqgcb7kKDxkRCeR0OQ0Qz2knHfCErogaKNrB2DtHMj
	ix+wXx4KhCOx4Y7fDAo902k3g+sxLGM8xe7d8hFaFLgGKEtQjOg==
X-Received: by 2002:a17:907:1610:b0:c55:4874:e8ea with SMTP id a640c23a62f3a-c55f39ce9f6mr477480866b.46.1797269247469;
        Mon, 14 Dec 2026 09:27:27 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:26 -0800 (PST)
From: Stanislav Zaikin <zstaseg@gmail.com>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	phone-devel@vger.kernel.org,
	Stanislav Zaikin <zstaseg@gmail.com>
Subject: [PATCH 0/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add peripherals and panel variants
Date: Mon, 14 Dec 2026 18:27:19 +0100
Message-ID: <20261214172723.674944-1-zstaseg@gmail.com>
X-Mailer: git-send-email 2.55.0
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

The Xiaomi 12 Lite 5G (taoyao) has two display panel variants:
CSOT + Goodix gt9916 touchscreen or Tianma FocalTech ft3680 touchscreen.

Patches 1-3 describe more peripherals:
* SPMI ADC channels and thermal zones
* PM8350C front and rear flash LEDs
* IR transmitter on SPI15

Patch 4 splits the board DTS into a common dtsi and per-panel DTS files,
as was done for the Motorola Edge 30 (dubai). This replaces
sm7325-xiaomi-taoyao.dtb, which shipped in v7.3, with
sm7325-xiaomi-taoyao-csot.dtb and sm7325-xiaomi-taoyao-tianma.dtb.
Patches 1-3 do not depend on it.

Stanislav Zaikin (4):
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add SPMI ADC channels and
    thermal nodes
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add PM8350C flash LEDs
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add IR transmitter
  arm64: dts: qcom: sm7325-xiaomi-taoyao: Add CSOT and Tianma DT
    variants

 arch/arm64/boot/dts/qcom/Makefile             |   3 +-
 ...o.dts => sm7325-xiaomi-taoyao-common.dtsi} | 262 ++++++++++++++++--
 .../dts/qcom/sm7325-xiaomi-taoyao-csot.dts    |  37 +++
 .../dts/qcom/sm7325-xiaomi-taoyao-tianma.dts  |  13 +
 4 files changed, 293 insertions(+), 22 deletions(-)
 rename arch/arm64/boot/dts/qcom/{sm7325-xiaomi-taoyao.dts => sm7325-xiaomi-taoyao-common.dtsi} (81%)
 create mode 100644 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts


base-commit: 457855803966543b2fa0d6407e87df50820ec572
-- 
2.55.0

