Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911219;
	b=M4dy4ahuDzWbGuifb36a4ow0XZtgMh9z0ficcdUPP9VHtQYEyLhvBCTBHJuuQCpuAK5b
	 oxWGThdUqplq9r/tM2I7befURwa4U3n6efJ8VmBDsEYiVE5XACszppQRBU9H2Rpzga6LP
	 E/kXa8w1uKXhGDyMOyU7AYN1uJq4+Lz6hgKR2IISVdPP55bVrW2Coe6vt0iTcTWKnnQ8N
	 t2Lq+u+tCim/b7GOjzNNTcD508LIg0qAMMdwLHjZjPxoauT9GPxOLAyTLtHpkx89cdiae
	 hskO+vAdc6DlujKykVxkQWL31ADC0n0hRJM9w131KJbbEKD1O0eK4haeHQLs0Dlybww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=seoPJrdmjSMc+CfNF8AsQEV1gbbSb49v1jbvt6ZOiUc=;
	b=Y96qhaTVAyGabfa1pPrlfV/XZJAT5Z6dDUN6z1mKPy3069vznRhKSjgi++8HInsabBUC
	 OxW7tl0mMSwqIBA9ROcGA3IBdsN8IIswdhSwYZRwXeUjCskdAjksYV3xDzXvJYvftoaDP
	 uzFxbfoLCcA/+JSsIvo8CwdniN7N+zlo0pHYGu9U6stmDEs0/zruGZUEAnjk7iKjvPAGx
	 r4+JD/YIS/828dveSU/L2zUCJ/Ct3sxxDat9srSy07ODw+ccSL6T58eXeTvCFPbL3mz47
	 NJP/yUAUSXOtuYzUYWX9PMKBSKlB/Ak7Ee5OPbC4Z7sWSn08KIhSYOTNXLOHjPod7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTJB6XFO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57852606A321
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57852606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTJB6XFO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso3869956f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911218; x=1796516018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=seoPJrdmjSMc+CfNF8AsQEV1gbbSb49v1jbvt6ZOiUc=;
        b=dTJB6XFO9/jNnalfurJWfbtKeJaOZ6/4S1VfrWys9E0vHKCu7sIeYhulff7q8zaGOx
         W9Wmm3MPA/7YtPyLDpBuw5jCT8oYdFEILlP6w2zDfVpOJ4n5gcp641OZ8c4x4lXuONVh
         IIWE+KKxAXr3wMrb2eb1NfhIsRsBxgngVMr6gLLCi8T2uicdpY0KZq1lmZdgVPnoWUFy
         AMjbdvRAvhlpUV88PnFI9yZgQu8REHHppswZNBV5crv4R5+DAVY+855XWhtzXMCM8Mzw
         oGwut4QKo5oMHIgEl5Rm2Uo/+wFwd3ZnsGHaXUZw0VuTCgYGcMsdcfqynddUZICNUeyD
         nMMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911218; x=1796516018;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seoPJrdmjSMc+CfNF8AsQEV1gbbSb49v1jbvt6ZOiUc=;
        b=cvPL1Gh7mDDeBo7QUJkUTcswTd/DLzHNPUm9RzcoP5kWZvMDPelRWOIbXoJogtO1i1
         fArhLaOUmBKGuYAoaFud/kc5/m9GtLn/6HU5RSLrns18SrnSZxK+4VvusYHe7yR+GFH2
         xp6f4SK5Z0G4VdGzh42DPAQxFwiwOSFuzAEQ6iQiswLkHV2fRmgpAEFnzM9g3ld7zeJB
         rvDV5OYDdswRe55XPgbbTvxCrYH+wc0EezzYE5kyY5bpjc/lYuQm6+Wq1j7XGTZaoTro
         wJCyG3ra0WmUxb4hSA/RMN1SUX+ycMZj8chy8o/OEjZtUjq4zexEXQ8Jl2r0okXE80kO
         5DlA==
X-Forwarded-Encrypted: i=1; AL+hErE4CvoF48xEtj6r7SSlTYpWCvO+NJhon1C19k7wdfHV2kDI6oLRoQhY/uEb2JmlSc/CGjKmFnHldvttxH29@vger.kernel.org
X-Gm-Message-State: APuU4Z/iMFWmpASWzcn5kT71klirUHYYqp+vWm7whPO56gY5QCKu01Sh
	5K/6OukY9gizzuvq/7+IDTtZ5w091oSNU1dIhsJ13toFG1YSbotXR5wz
X-Gm-Gg: AZFdTZen9yORhYk48hvss/RM1ai0C1VH4yyJaZ245SCpXuZuX779IHse3hSeK+2bHA2
	zDCxq+2GyQF+Nwzd4RS+WxleWR507UyNi6oOxMW9QDBxL8xclgv9a7SCOD9v+iD6T9YD98HDtB5
	Tqm/+9KTe1zvu1C9Ns+SuU+UV3wpYIcL5C2x+0006SbBDBCvFP0XwVZFSrjWN9lFcgZw0OJMD8w
	usZMttST/1e6zuhcAHIOOhqxAlfY0sPWdW5A+PdfsIAfou2WfhzEwtVhLPAbaJiHKKbALkAU7ts
	WpYzLnGwjAF1X23fHDSjTNqWGboay+uALhBB6KjIgm/bm168386M6UoMqoIb2ww7Hgh4MEdEsZk
	MUj13R1/93yBVj5BqzAxhvzFjDnFZdoWkCdRvhQJJilsyR7MXfsBjgJz3ERZeCY56NlBXtisQT9
	1z9I18QsYMa2cDxColYoCBGJuvzH1ShB17ShEwPvm0qGrl0BrgFbhqgBgxSfShVmWib9gUWc8rK
	kNRJZzN+dtVdeBAnbG4m8MkRBvn5SJmmxyLzg9FCVX0eRDG3PhdtBFniretL+yVRteaMvjblT6u
	kRR0XsZ3wcHMJVz6j6jsepZyE37juOyqBVzxtH3Shy6M5/JoBSUmUfZR98wwo0fteNjt65EdmKc
	=
X-Received: by 2002:a05:6000:40ce:b0:488:8347:a110 with SMTP id ffacd0b85a97d-4abafd02fa0mr61109352f8f.7.1795911217641;
        Sat, 28 Nov 2026 16:13:37 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:37 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 0/3] arm64: dts: qcom: Samsung Galaxy A3 (2015) fixes and SM-A300F support
Date: Sun, 29 Nov 2026 03:13:31 +0300
Message-ID: <20261129001334.988276-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series enables MICBIAS1 external bypass-capacitor mode on the
Samsung Galaxy A3 (2015) devicetree and adds dedicated DT support for
the SM-A300F (a3lte) variant:

- Patch 1 enables qcom,micbias1-ext-cap on &pm8916_codec in
  msm8916-samsung-a3u-eur.dts to eliminate microphone noise on
  AMIC1/AMIC3.
- Patch 2 documents the "samsung,a3lte" compatible (with
  "samsung,a3u-eur" fallback) in Documentation/devicetree/bindings/arm/qcom.yaml.
- Patch 3 adds msm8916-samsung-a3lte.dts for SM-A300F with its smaller
  mpss_mem reservation (0x5100000 vs 0x5400000 on SM-A300FU).

Validated with dt-doc-validate and dt-validate (0 warnings) and tested
on Samsung Galaxy A3 (SM-A300F).

Vladimir Bely (3):
  arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for
    MICBIAS1
  dt-bindings: arm: qcom: Document Samsung Galaxy A3 (SM-A300F)
  arm64: dts: qcom: Add Samsung Galaxy A3 (SM-A300F)

 Documentation/devicetree/bindings/arm/qcom.yaml   |  5 +++++
 arch/arm64/boot/dts/qcom/Makefile                 |  1 +
 .../arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts | 15 +++++++++++++++
 .../boot/dts/qcom/msm8916-samsung-a3u-eur.dts     |  4 ++++
 4 files changed, 25 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts


base-commit: dde0308a2f8867806a444df1fdd7e685b1c56d5b
-- 
2.43.0

