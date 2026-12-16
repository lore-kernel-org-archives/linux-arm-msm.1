Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430120;
	b=4BENfa2JRlX+teGvTIaUUa53XIH6/K4R39YAut/uYbNQpqednD8ahbp5rtpbwJ3CDEuj
	 H5zisJU6s5EeeHbSK/ttxlduE2JZfBpBBk7khImRZ65XdhfSZQBFerSSA6fna5S76q5ns
	 weiCV28ZBYnSacqP/PJ4ja4wZnxkRxgREmbw3/wevGAaLTqQR1T4zztdVokgQGesHUXqD
	 GnUY00/mlXfWmntOW4SWdTCGcj4oVeQxNe63EYBoG4SdLMeuyNgNIzxhu46p4ZlzKDmdP
	 3RQiFrOga6uFcdLHeGxKRQLsPyiTAtwRQTA81lkSApoJEUP2NLtfh8GpEAag+Fghtsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
	b=t+kvkFmBfczautNQbjJYG3gNzMm1wZKoyXWy/4kpCF+E+sqAwL/L/QicF7/QfFaKzOc/
	 nejd3Xd8xVuSusZ7NTS0qk2NzSXn4fNKTtmNKhdweJiO2c+ArfMmlj7JPjht/DVNT9LVU
	 ZfhLmRpGIQRKQS6Qhd+NdBF0X+I4ciwBwCjBq5ROVm1KGQnpFNLkHvYwhYdbUfZaCU9AT
	 egrEbZuXLdqGj3RYdSTfnu2TGGr/XinGdzxCLW0InKn14t29j6mcU1kEgMrL50dR3rBpD
	 lAoyUM4i51qWg94ozbUQxZD+ufwAXMz/14ZoNFe9pNaZZB74Qc2A4yFc0UKa1uoYjlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqQ6FzZu;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D745606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:08:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D745606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqQ6FzZu
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9538fd000so76519a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:08:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430119; x=1798034919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
        b=fqQ6FzZuw4K3cOTYQaKw+2wteOrqie0Rr6Lodfvk3MbELPkNzQKrxRjUbUz2XQ3258
         GksLE1cEGl/Mj5DvO4en67pA6Ust61TchBZp40uZKnspwHCiHhg3PlMQ5xHEiVtSNnch
         bXAgnPIqDboAvFZkeKAjxp9vn47PN9OrCLDJ/hXWJunWlEPmP+LJKRsUG78XinbJ34cx
         tAyxqKerdE7jXN7BpD+MhWZVsLe/Skw7ga5srKfDuZFINiqeUrcFx4XaDh7K7Zo16LCT
         lwHcjk0DNB4puAYv7ZQUAamwd2AFGxykcegpBDNHB4XbmJyj8FT6aHkRN/yU9pk6cPao
         USlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430119; x=1798034919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCdanTa8mJTp74BGHh3U42vPyc5iNX3ziA10aEK987M=;
        b=E03L9yeRX3sV85cTUW9xkkQQy5M+dunQvDLqUHhi2lsFbRm4NrqOUl1twX2MBOrQKQ
         exIOxoU/J+mC8F9B8+M3fgevv1/O/AN7t5nWkC2uOwLoM2CGFN43LbTVbui4gUKeNeE7
         Vm/iRuK0mFC8dTrv7gFcCZESUJD9Xt0XQOYUx6FOyCBpwe2fd/HCoYrxS5QjGWQ49UT7
         mZ67m2RTko1sI9oDkQgLN0gd8N0pfGgLQ6fAKn+RvDtp39qtqp8E6TldGSoY+f7aC8YR
         Kt9xYyIOSCkzey58qL1Is3apr/FaT/lNYCXWnP6JHrPics4VPFLHKAzhcEzWH39NB71r
         mK8Q==
X-Forwarded-Encrypted: i=1; AL+hErGLyEKCaTUq6RGFTfP9FQktPd4xHu9DqDJGcNTzPOZM7cPuK2lys7cmoj1xjqGg8DeIBAkJ+2CvQD0pV2tK@vger.kernel.org
X-Gm-Message-State: AB4q+uHTQTWqW2cfvIzsyy2KGY/lLQG5BnidG2KaghYzomIZ8UfP6WUM
	hH5xt5hNOYKAC0uNv8e6Z+55g6iX2I3rNtBBxyEcWV2DrUiPJm6GqGAVJzTucsP4
X-Gm-Gg: AZFdTZdsIfmr7ypaX95IO97qSRvojDNifpzwNmirUZFC9n21aZI6NLLwDlJfrR3GyxN
	lg6XySncDrdc4q4Rd6vhrt6XhKVxL1m92esLzTMpkf+PuCjV34gs0/sFMdDO1GuB5cP1OoAC/z1
	+4qaJQl7DvpdU42wIyCiCASRuWEiwU+3FOIqc0vTjTLOwr2EDIC4zzWJnDKB4lTfBPs0vs5FF6v
	P2Mqu2XhXhM25YVLrIXhTbgywxTisCa8AGKnyRj+bedh5+/UMLD91cINtBNY2vlgkpI8qJN5NTn
	O93gCjQFuGg/mQGSRDoiT690mShuGMnpF622lU1ERFg95EnFFRrpKC3p3cfZGNU0yiRU8P5mttP
	Nfbn/EH97U8F+cQvR9vRP1Ay9vjyGkMjNxbJTic+/riwilTzNg4eOH4qV6qqB9YEYm7qcAH1CXy
	KB+/yE+uY49uuV1wiJP0F8H6KbrJPmnVxo2iD26LuVq/rL2BJLx6aog3q4sS0J+g3P1ImPZ63C1
	EaAi22zsHIOi9TdVwgu293kCw4sYXoROE2R4YQO0LFjrlmlWhn3I3TQ5DUI8DYzE1mMR1f1Ygsu
	i8CHF0PH9PsxXW5vNZ03LebGyzRpnBrkdmKMPBm6pqlTsrhUCHyHaA==
X-Received: by 2002:a17:90b:35cb:b0:3b4:9d6:5be1 with SMTP id 98e67ed59e1d1-3b9461c6e2amr4669072a91.4.1797430118773;
        Wed, 16 Dec 2026 06:08:38 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef797055f3sm5324638b3a.16.2026.12.16.06.08.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:08:38 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: git@fhannenheim.net
Cc: andersson@kernel.org,
	casey.connolly@linaro.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	drgitx@gmail.com,
	jf.bobier@gmail.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	robh@kernel.org
Subject: Re: [PATCH RESEND v6 2/3] arm64: dts: qcom: Add sm8250-oneplus-common.dtsi
Date: Wed, 16 Dec 2026 22:08:29 +0800
Message-ID: <20261216140829.3579858-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
References: <20261207-kebab_dts-v6-2-94aecc0b5bc5@fhannenheim.net>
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

Hi Frieder,

> +			clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,

I hit an intermittent boot hang on a OnePlus 8T (kebab) running
Armbian's 7.3.8 kernel. The image combines this framebuffer node
with native MSM DSI support. Armbian carries a port of Caleb
Connolly's out-of-tree Samsung AMB655X panel driver from the
June 2024 OnePlus 8T series on dri-devel [1].

The hung-task stacks suggest a deadlock. While preparing a display
clock, simpledrm held the clock prepare mutex and waited in runtime
resume via clk_pm_runtime_get(). At the same time, the MDSS runtime
suspend worker was waiting for that mutex in clk_unprepare(). On
some successful boots, msm registered first and simpledrm registered
later, leaving both DRM cards present after boot.

I rebuilt and flashed an image with the clocks and MDSS_GDSC
power-domains properties removed from /chosen/framebuffer-0. The
image booted with the native display driver enabled and exposed one
DRM card.

The framebuffer's clock list includes the DSI pixel and byte
clocks. Those references let simpledrm prepare clocks in the same
display pipeline that msm is trying to runtime-suspend. Could we
omit the framebuffer's clocks property in this series if scanout
survives unused-clock cleanup with only the firmware framebuffer?
If that setup needs the clocks, could the follow-up that enables
the native DSI panel also drop the framebuffer clock references?

The upstream Elish and Samsung SM8250 device trees omit clocks and
power-domains from their simple-framebuffer nodes [2][3]. The Sony
Xperia Edo device tree carries the same clock list and documents why
it needs it to survive unused-clock cleanup without a panel driver
[4].

The cover letter mentions follow-up series for additional hardware.
Are there plans to pick up Caleb's AMB655X panel series again and
enable the Adreno 650 GPU on kebab? Armbian also carries the board
DT changes to enable the GPU.

Thanks,
Jianfeng

[1] https://marc.info/?l=dri-devel&m=171977260119406&w=2
[2] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi#L43-L50
[3] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-samsung-common.dtsi#L15-L22
[4] https://github.com/torvalds/linux/blob/v7.3/arch/arm64/boot/dts/qcom/sm8250-sony-xperia-edo.dtsi#L39-L52
