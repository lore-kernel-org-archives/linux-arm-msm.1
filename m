Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572205;
	b=xx7Xre9FPrauZhG5PDdKymDqgTbSMayNxpBZ7O6Pb/SQEBgsYrYfgB3ezBUmTikAroqY
	 P2kO+/X++acRgHSfIlx1oJpXyjOLMDZU4w680SQ5VBvLoA/nwe+R4mv+AqotkXJGXIHNH
	 RuQGfk4F/jtjbTJoxdQcWV9h2jdO/0HRcBudaExCV0h0+EZOBPQzGmQqrVfhMgZgFoLnj
	 l0rVh5t5V97Q928q3mo42FczoGHdJrcluSKJ0/fWEerTy/JDNElGeIFev+hkcQ754ZAhz
	 uFEvRsxA+jaIbDorMSWUxCNMPW1VMwdbAvxECq7kIeopE3v7HxzF3xIEzDPd5skyoiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
	b=pm9EZK8PQ/wGHtRDLtP+JRxK6D4yA1U14F+4yggv98bAl5m8ccu+MvbLKy/ju0xb2yVb
	 eQn65gJslCp7TcwOSOUlaf1KqNOrqnEDOvbqPiIwyNq4PiG28it+9fzH77d7Jvlz+UYhu
	 ugk2QcTrgUCUk2dCNMn2TOBPx+3Fr75Xh6NkTCo7aDbIer3WZGJdzLe5V40lt0MbSrUuS
	 ShV7zoX7Mqfgv8IuLi3BY1mH3vLbtoxpdhUXGFEZtkutkkW/+u/4c0M/sma/ywT6hqGfq
	 yWrbINNXTqK0q8GAYryJXfHRZu2e74Icc9wz2bgDusPUPw0q5+0M/cn7/skgmtnf13g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDKmVOZM;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60923606A69F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 19:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60923606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDKmVOZM
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso3804173eaf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 11:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572204; x=1799177004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
        b=rDKmVOZMdoSAtZ2ZrKKEOzJiMI+RcI26nfi6iM5oYDDdI7Dku0tsb3oS77BdqeC7Tg
         OjHQZVdUxLIIxKyO7EHYQXASFEwChHqdXVVBri92QKK+ZKlFRdwiqQXw2Otn44HwKj3Q
         RTgJ+vpoV+090h9FseePF41P/r+cK74QRlA6SoFhGFimvpWTNLRaz/CMcM4+vCheD7BN
         iC6+rEVE8NIzMUp+nC1Xjv03694PjwtefXFROrrae/wI2NB+7nY845cVKGvCT1Ik53sU
         LYplhGjKZ0evjca9ZPJUbWYn1J4cTp0PlQxyhSvMsW6M/vpfQ+8d9TZU24Mraqt0RUxA
         ZWig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572204; x=1799177004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
        b=XOzYJP3UVtVgs+b+P2xLP8/FU+g5PtjbumIm7LU6013IKRv5SitsXR98vhUk44iAYV
         0ObUpiBGIqS9Up269PaargPV/fp/vssS2/kOiEiYUkn1SQ2LIoCI+xfHr+OhelFl9Vz3
         kxn/iVoKZXhkcHWixZb6yqL1CCXP260X04AvovNBo0oWCDYgGGN/T1Yhiivvpr5/I9Mp
         2pLaARhK/L2ahtYCYsFqFpMRt73kVwuf2pEdMlnl/pi2K80u8Jwv6YqHG4z9V+MxxA6N
         2xE800K7kaIqy6hJM4M35Q8bBeVbE/LX2EILHf2cS2QKkzkB+bS9nmunchaEXhl8NsSv
         XPlA==
X-Gm-Message-State: AB4q+uFo4LbDJe3XSemzl5TZ8yvero3YpmqCojvMbw4gG+sjhHia//xV
	CJbU8acfeN/u0HsFIdQmrXH5A+t/2d45DMC8zRA+dJsJchsv8s2uQBoC
X-Gm-Gg: AZFdTZfx79872Zwcvi55XywDgGxERbFVfSfShdotbd4lfxPFYWOTrOjypKhEdlPfBOW
	ThrPzDau9+dyUzRZrmYLWc4jlVuihayt5UJ2K4bUxTHQJlijX0oP6LrhMP+fQYKKmokGt7nkK06
	DTA5lHqdHJHzmu1GHWYPUSofWjgOvOLHpe8xJU2taPPOJjwLVUSCYeBQ13sIWfw/ipMYXb+JKha
	dJAFrQTdPrPV+uQ9m0qb5kQFKAEQnw46hzxrhpPgtmGkjQnWMAi3lxathNDlzEKScn7xz9Z4t/D
	HJH9X3r5TNBBpZ/qWYB8xSm34h9yIlH4nU14lw1r+qJ6YXfN7+/aTneE2tQHOyrp7dsCGbg5wye
	VyHqe2GBF5f0eneRw2ITzo5FruEsXqmNqD3IOLIknDNNs68jm22FG54Q2PFnaCxKDRKgSuoGh9v
	lVVkYluzrLbv5P0ROA+3SFnt9w4UpEehkYmfdkFhozBsTW074j0OeaauC4lLip10yQ+AmTFnN0A
	PiZremg8ruk7fqBvFU42QDUaHnkC7FQeeRnrZuw8UmZ/cP3X5viq2CaHKCQ56wH3PmzN2ciIEV5
	Y8FK8aTkitZZ3dm3BHXuvei6zrZbB/FqxG6sMDmLJ/EdpHq5hs92JsQSLUk3/1IuB5h/ECFkY5/
	52NIxvBwcouMA6vzGIUlszr/qxd9dKjXg16/vqgWEyw==
X-Received: by 2002:a05:6820:c711:b0:71b:7fa1:c95e with SMTP id 006d021491bc7-73ac79c1a88mr13660395eaf.70.1798572203232;
        Tue, 29 Dec 2026 11:23:23 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:22 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>
Subject: [PATCH 0/2] arm64: qcom: sc8280xp: Fix reset on first camera capture
Date: Tue, 29 Dec 2026 19:23:18 +0000
Message-ID: <20261229192320.30-1-jreilly1821@gmail.com>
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

On a ThinkPad X13s the first camera capture hard resets the machine.
Requiring the nominal level for the CAMSS power domains fixes it. The
binding patch comes first so that the DTS change passes dtbs_check.

Tested on next-20261229: without required-opps the machine resets on the
first capture, with it six captures with a full power off in between all
work. 7.3.11 was also tested, together with the separately posted patch
"clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled".

A fixed level is the simple fix. I do not have the levels needed for each
VFE clock rate (camcc_ife_0_clk ran at 1.2 GHz in these tests), so I have
not added an OPP table that scales with the rate. Please tell me if you
want that instead, or if nominal is too low for any rate.

This series was prepared with an AI assistant (OpenCode with Claude
Sonnet 5.6), which also ran the tests.

James Reilly (2):
  media: dt-bindings: qcom,sc8280xp-camss: Allow required-opps
  arm64: dts: qcom: sc8280xp: Require nominal level for CAMSS

 .../devicetree/bindings/media/qcom,sc8280xp-camss.yaml       | 3 +++
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi                       | 5 +++++
 2 files changed, 8 insertions(+)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.56.0

