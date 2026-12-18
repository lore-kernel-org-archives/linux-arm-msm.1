Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601215;
	b=dVYVEJmXnr7mUpHXAsFBvDkiMee9Hz3xHZ/383vY8Gt+2492SUEq+NRnHtnfLsHO7NWz
	 HgEjx7Wow5uiLIdfNL30BmjlVj3Lvbz50XPCxYCZrz72aKzX++P+Vp/HEZKkxr/ROqanz
	 rerZJsigOVknqZLq9tPMS7EWV2rUiPAdvftXaAxiDgaGR/uQQ/R0ctkEC2wKHlVzBExsg
	 Hl7cO4FVLd/5mc5V16JOMSsz3kPbH8e+A2q2YrWTn6AXBnstWgI/5VcxFta5YAvyhedor
	 Tiyh+IJz2SQF6Trk+ZaYeNhq7oIUyu0kTwNQaKa87VnUyfykw1S4SfK28cLRMsn0SIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
	b=09y8DwxpMIT0yZYeZoEC7f6jKzXNBSbYc65kfRfDyUG0rTn5y2NJHxkMSc9bchSps3IL
	 OK0rkJZpuCZjV9JVxZs/EZwcwiRHEQ22ndQnsfjofwKOF7gKSBLayOPRkArTvqPUSl+IO
	 Q3bzdPc4DXwrEY6WdVn7Xyc10WZk+DFLCNl7WLoKchuSuuzlqlOHU4e7V8MeqZqvWexa9
	 6lISsJltGiFyNrqZeb8euboebw571+oHiEF4rKjZHybiuYuoN8Xv9QR3SFJjQB8OF4ZqZ
	 EYVVPes1DA3gnW5/1NmhrsgOdm6xK7FYLs8MtjzJjKHrbUeahRBT3cMAc/TPxzW2y6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKeLsNxK;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45092606A680
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45092606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKeLsNxK
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598d65ffddso24109466b.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601213; x=1798206013; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
        b=PKeLsNxK609lOkc+K1rRqHtwxbgTuVhxLAPPPj8FgPCp/Xo4Y+mMNSGIZFb9P3xw9s
         8HX3MUHFcKkQlXDiZXWz0XukkX5tyZA9bkzqn/6IUUHuQl9q/do3OkofkNu6lrxsc+3i
         JU1YbvrQZGkg4/v6xCMHWRwGfthjjjuHux8G6mGshy8hGyi0lyApeFkIZa1qzw7ZfSWc
         rsrVHMk9/+/Pm9ynJhmTVOnK49DBR5uu/nu2nBotlf4EcTUQx0VGQt9GGtGxg9Hh2Zzp
         YaoQVU3Qi4vCw584OlbEW9qBvSBwtXdYTB1tYRCu8/MZ0wRX+veHdBeljwtK0z6CeQZ/
         A76g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601213; x=1798206013;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=smHVh7/md0rJAttbgPwzrdttOBwY9x7keP9JFvpIPsE=;
        b=XjLhmG0BjneXjjTPMAxkNvBuBV8+EXtuSONKWlFcoOAqR3nkh5LkStfjpEe68mSLRh
         U5WTsaGs4OX2Z/eVMWlRY5J1X8ZQGOUoEPhjCkBW3hCWqgmGDNo3TCyoCxThRu92j4kH
         gBRFsucy6UVNF23fJ/qyKTRB7BV3c0Dl1PohCriWaJATlg95ivI1mI/gQs1DzAo5tKTg
         VFCHYalSeM9nVzAnU6BbG9fZaKo38s5gdv5Wqa4g5MT01imNc16k70dLlebvIhOH5m4w
         zSJfmE0q4OQettXrm5ltsEHtqDv9W2W1FEf2nQCAQ+X8regce8t2iIL8GdKhffyAyPbl
         afIg==
X-Gm-Message-State: AB4q+uGylkwG/XUd1gdhtE02Nimwhtf+xz1zjo3+1sNwrh90zbieqd4y
	CyQ5DWFXxU72diQ7QGfHl9UMLBV90rduLFlyJ0XYZcJE4jBn+0eLtZYu
X-Gm-Gg: AZFdTZfPghEcDBOX+1qinqLgQS4NfMKYxYpBRuDMcxto//NiZ6yIqJkfg1RPZftE7Xr
	at+VlMHkYXu9FJ5pwnqNd3fadZ9yhzEXYraYbC5GV4w++/Y1Xn5e2paA4QhEDl5cX1fR+vxtZSR
	D52KjWmTd9JUDaTY8NRaDfbMZJRr0pHOMjHxL2iA3MyHf6JJ1jGVqn9L4l1Ce4JrLO7pXzMewPz
	aS/ffTaKeENr1MhxBkw4j32NDfL9R3DJu2L0CkhFthj3FOArjzzzAP2uV8NTnWe2pYSPCqab6Df
	wcEI5jx1ERLwMSNHTwCLceN+x0YtFXWY0r0UaFWqBFXvJr67HLsJj+Pc2bTEYBEOWay4SGq/GJN
	BRb/xHX0eH2MAQRCadcTKqPhy9VJj1gWVyqpRXU+OFJxCoZVip6W9Gsd+wVOZvkNRkgRxd6saIG
	0fB2CnCfD3LStS9I1YfWzyRbCt3Qvwqaf3Sk00xZxr8ds9Qr5SZ0WdlXIJX87AZ033QVyAKM/0C
	eUAT4qxYOFZMwigzMSiG25N+GoTo9p5KbfjNDZwpNh96Zo2QRgrQn1FZ8lFY9s+xT1KpbSGj4KN
	pUHlM3y4OnAnWjKJyYkKk3yi9EzTLnfLz9p+hBHi5G88YNxWfMHMpl+lEVSXClBM
X-Received: by 2002:a17:907:d9f:b0:c55:47e4:6869 with SMTP id a640c23a62f3a-c56bfbc519bmr176968566b.16.1797601212621;
        Fri, 18 Dec 2026 05:40:12 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf0absm262451866b.57.2026.12.18.05.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:40:12 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: sc7180: enable GPI DMA
Date: Fri, 18 Dec 2026 15:40:05 +0200
Message-Id: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NzQ6CMBCEX4Xs2TW0KH8n38NwKMsKa4SSFomG8
 O4WjBfn9iUz3yzg2Ql7KKMFHM/ixQ4B9CEC6szQMkoTGHSsUxWCnjKVx9iOgk1v0GRZkSZNwYo
 Iwmh0fJPXLrxWX/bP+s40bZat0YmfrHvvj7Paej+5/pfPCmPUJmfi+lSc0+TS9kYeR7I9VOu6f
 gBklUn3vgAAAA==
X-Change-ID: 20261111-sc7180-gpi-dma-a77963d9e1cc
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Erikas Bitovtas <xerikasxx@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

Enable GPI DMA controller for SC7180 SoC. This can be used to
make access to I2C, SPI and UART peripherals faster.

Tested on Samsung Galaxy A72 on an I2C peripheral, in particular the
Samsung S3NRN4V NFC module located in i2c0 0x27. The peripheral driver
is not upstream yet, submission can be found here:
https://lore.kernel.org/all/20260811220135.472380-1-jorijnvdgraaf@catcrafts.net/

Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
---
Changes in v2:
- Aligned interrupts by the property.
- Left GPI DMA enabled on SC7180 by default.
- Updated the author's email.
- Link to v1: https://patch.msgid.link/20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com

To: Vinod Koul <vkoul@kernel.org>
To: Frank Li <Frank.Li@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: cros-qcom-dts-watchers@chromium.org
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: dmaengine@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Erikas Bitovtas (1):
      dt-bindings: dma: qcom-gpi: add SC7180 GPI DMA

Vitalii Skorkin (1):
      arm64: dts: qcom: sc7180: Add GPI DMA

 .../devicetree/bindings/dma/qcom,gpi.yaml          |  1 +
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 99 ++++++++++++++++++++++
 2 files changed, 100 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261111-sc7180-gpi-dma-a77963d9e1cc

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

