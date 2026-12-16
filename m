Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431296;
	b=x4ToQfQr/mtl+XFnX8xoMTEDjzXMu6O7cJqSavEGeSD61VrQSsHh/wxzx+djDjqz+7eV
	 nb/KOwJKtGFa3pmuHbtqllIzxFONvttviGIw1h7LN0h6eOSXVxiXT1S9Je/RI9E7GmQMN
	 PuDZQihVgqdO5yjaVkkIQNMHaXH9fqFLrOE0MwzOL41zEOrDTrNRhwpgwBDB7siqZOmL9
	 BYw4gTeUO4YtvScIZGoHr3ullG21shzKGALR55vBMVZ1D4ds9aVbcAApM5C5zdhfc16wJ
	 UAj5pEplBeYx/a9CCIjsC6kDrGubHqrixcHvWm2Uy/F1pdVIp40BY9VT5N4aAkmZy/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
	b=S7BMcd4YHVindC62sFdxmEfuWOy1D7bxEFC3Op0VrNDzKZdyuBjAg95ramIQ+o7QeRD6
	 TD8mMtSo6jNf4GbA0P/uOmDbpmImYMl4wm7uoEjKcMDwVlxzd4C95S3KJnFVfaFa/2Evw
	 9H7nMBgprydjHK6ZCITGbBOE1OVwT3/Bcq94aR9JwfsI+xDohGf6Ua+EJNdi4TIVPmQgy
	 OcqJ/OdTeNlWQigJKyjn+DkcNMsDwJzVsFAYXF7qk32860O9Ha+Mg9GkPzVQcnVdbmOnz
	 p8hUdHdILLF4KXEOAKt4vr0SuTOEcYBRuemJwSezfoaiXQmkhyxjrRpmJUFaXdxDV9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ky0780+a;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE74606A324
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE74606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ky0780+a
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f52b18e6d0so3451525ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 06:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431295; x=1798036095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
        b=ky0780+aZiOiWQLYKiQdo4XcAZsZeXLjcULVbdaN21u6mruhANj0eoCjlC8bXtIr5O
         H8DnLjiaUvM1Rnh61dLAbxgytHsvHaYvCXMVI8xrrbPLCz4JhjyNJFgdnzdySbF5SDh9
         /BqZcs+aqjOWEAM10/GPHPiBFdAqxFp2LCkOzZgdGFLwVlyAmQlUfGJOMPQniRsXJM5e
         hZHpbr4OoJR3+K8FyACjPnFxZy5hPezboS/kTglej7FAHd3D0t6WKhty043Ccdn/zFcM
         Hg9HcfDcWeZlByp42gW9qlGsl9X9f0RbjJhvf7rjnApcsuPPWCbtdrirZhCXPWIfZX8X
         WbRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431295; x=1798036095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
        b=IIbVH3S+V/xNBerfiAOmGGtxHGkQJd22uzGURaEQFBKzm8kyTyc3QOL91bOE0FxGyn
         AsB87Loj6mC3FRvimIETB1VBeYMCC13qiwnj05Nj8s1CVgXoJGaDgNG+lRCH3vBhiSnl
         XOWvEjTf7Eov4TByhgKsfJC+VZO6jOo6DkL2OTrRlL6P78uQNlt2W9Ui5nQjSMsiF6MU
         Cj/kjfRH3O0Jbua6YvTIGqUHjfR8KuRslmizI1KTpj0IWbsU9s5TMnLvltkjjj1iqKpc
         6lRBuBbsDKgEBPhXsA7yLQ3eJpzgK47yb2IHJvbNKl5OCSxGG4FbkmsjaHa88CpMzPsC
         KELQ==
X-Forwarded-Encrypted: i=1; AL+hErG1MWzC2+KCMHuaj4CFCPifBvNdd4rF07Hwl4wiIgcaPWWyxpRNbUL8CXnqJmpLyXtpWKQ//OwpF1/ZH90h@vger.kernel.org
X-Gm-Message-State: AB4q+uHkADkyEEazvBCGo/UnaVapFi6fJwKOO+6BAgjofnDQVW1MJcmi
	E+oKospYOzH3V538nHs6iU/qMgto35MB+GeUrOsyIV/fsTZq+ulr/b0E
X-Gm-Gg: AZFdTZeGrdCYTwlJiw6vfIoErdoIhq3EK7VJSnEbcj6x7vHk/kXSAndQXCh8td666tz
	iPd/cV58rEJH/amVw0GwegvA3ZJWn5YjplAhpsbVdE608mXh+brL1HqhnWTW8g1M3y9JxqoxPEi
	QdlxwZP27Pn3vGz1IGbYDY0MkOUxkBkQtU/4Z3iAo+SD1EUsQYgvJW0ZXALtNZpxF+0z+hY6FVU
	E3EmABO/rdVTkZSRBI9dx1YEiNx+FSyU+aK8fWETEczvWJNWbSYW+bqLCo7y4/afnDLAXb8Myqu
	zX/grMf4JK+GVpU15Iauzfn4W4dScwoy8Ab620CRC9zsr5vAEg508GWgSyzLV+1RGFgf8DQWJqt
	CQLQ0xYvK9JF3cOJ35V/o5ZKTJ4HREsgpZs/aFD/3+KJfcg0PftD3+Az7YmwKhLSDvkczb514m+
	P7+WRF4x0CkrT41hi4XGl28gA0G84rPmubYPdEzusNXOSuUaSiSs+FxDAwlIttqjd0Z7v77ZuHc
	pp2cabnntocDxce3DOHnCu7P930bVAKVekBO2aTKqdhElsO3EYonXo/zkCr4WXKWiAI3thhgNGa
	gHTqa4eF0GY5N3mApksnjlo3fp1Zk4x31Op52AvJeumCyWW+DDY6axfuAQ6B+ydzSHj7NqcX9iF
	BDQ3pUQ==
X-Received: by 2002:a17:902:ef01:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f5211daba8mr24280975ad.5.1797431294345;
        Wed, 16 Dec 2026 06:28:14 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:8842:f437:1e12:8a3c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm50071985ad.13.2026.12.16.06.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:28:13 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: ramonjesusmiranda@gmail.com
Cc: abhinav.kumar@linux.dev,
	bod@kernel.org,
	dikshita.agarwal@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	hverkuil@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	mchehab@kernel.org,
	stable@vger.kernel.org,
	vikash.garodia@oss.qualcomm.com,
	Shigeaki Asai <asai.6265@gmail.com>
Subject: Re: [PATCH 1/7] media: iris: return pre-queued buffers as QUEUED when the instance is in error
Date: Wed, 16 Dec 2026 23:27:53 +0900
Message-ID: <20261216142753.59936-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-2-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-2-ramonjesusmiranda@gmail.com>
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

On 12/8/26 18:42, Ramon Jesus Miranda wrote:
> Give the buffer back as QUEUED when streaming has not been started.

Tested on a Radxa Dragon Q6A (QCS6490), kernel 7.4-rc6 + the Radxa Dragon
Q6A DTS series v3, BOOT.MXF.1.0.1-00549-KODIAKWP-1 version boot firmware.
Video firmware: qcom/vpu/vpu20_p1_gen2_s6.mbn (Gen2),
                QC_IMAGE_VERSION_STRING=vfw-3.4:rel0059-6b205d3781e0dbd192a3ba6fb1ef00733bac58a8
Also applied: Vishnu Reddy's "media: iris: Fix issues exposed during
decoder seek" v3.

- Without this patch:
  When interlaced H.264 (MBAFF) content was passed to iris, iris
  reported "unsupported content" and the session went into the error
  state; meanwhile, each time Kodi (via FFmpeg) attempted to re-issue
  the STREAMON command, a large number of "WARNING" messages from
  vb2_start_streaming were triggered.
- With this patch:
  - Following the same procedure, no WARNINGs related to
    vb2_start_streaming appeared.
  - Since iris remains in an error state, Kodi does not switch to
    the playback screen and instead remains waiting. However, it was
    possible to return to the menu by selecting "Back."
- Note:
  - For this test, I removed a patch from the Kodi build in LibreELEC
    that forces interlaced H.264 content to be processed via software
    (normally, such content is not passed to the iris component).
  - With this patch applied and the Kodi patch restored, there are no
    issues with the playback, seeking, or full-length playback of
    standard H.264, VP9, or 10-bit HEVC content.

I used Claude (AI) to help check my English.

Tested-by: Shigeaki Asai <asai.6265@gmail.com>

Thanks,
Shigeaki
