Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376094;
	b=A8lPORxVdbwJB3BjFt5Nuroh1dJQU7ZiqobhRQpUUxki/eT91xjYTWwDCHmse8pz67+3
	 pehfZrFhw4BcJgh2oC4MKLmAh4rQ2/dV32vqryuej4bupT0CMIkzZN54PkYnlZMFoKvMJ
	 OAMEvp/EFk4b10bMF5vsFTY1H/a4P64W9ZTpqcm2Gwn/Mk0OMt6RdzH1dsaxznICviM02
	 6BpnN4CGbp07RAg35RYQKWybAPYnIumSp3+/INsSSPOkI1sgPiLQB5DqdoR2OopkHTB1d
	 vEHFU9+ckzyWbpqex8uSFgAFIqoymH8PjX4FM47yPRAC5hLzARxlNY3eUNHcMTUn6kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TUULe9Unzg5H83+4R+8dI3lIkJO6z6tKmRT2IsopbEw=;
	b=hlSc0RUfL2Qgrtc7ODIK0Z1qN/nulM8t9LahWuF6l5dG9MvWm8VVO+cevA40kRRakQ1F
	 Zn/nbY3EbW5kc6ZHnjipr9rmyyIL9oupgSJV7ImNdKHsuhl0RQnGrQN6YmveyHMUzu23k
	 DyIfhkPA9ym7azng6sur4dMuCaKLIK+Fk4Evqr1IUr8TS7gU9NJYhSdyqvHAFAlwH3OVa
	 x6XkxRDI1z0mzozkpVD6/BzagobqMifDe2gpp4/QMbBFEge+uQHT7X5evDoLGXa7oYadg
	 fMRhaZPS9dmb+8SiGA+oxnLgA2huLw5aSABeJCMpJgWfDS9dzPjko9GaxkSUKpU1THA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMhf5Bwe;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209B5606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 12:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 209B5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMhf5Bwe
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38acbc73b74so4538139eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376093; x=1798980893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TUULe9Unzg5H83+4R+8dI3lIkJO6z6tKmRT2IsopbEw=;
        b=FMhf5BweAg8UAW2U3iOzJaHKV2mn2X02fDY6IeFSauIyL7IYpdGZ4cX+Xb9LuYsqec
         Q2U1N3IybVfZvFv3aa+F/PCBWVZiIEI6EPliC5C62nIM+U6GZScpSW60ZD2LRAEIZuCZ
         bUfALYiEAkXE1zV4Jp0Kq6oaATTYoCXGNF1/gOCumggEhqDLinCxVxQh/dcjIeEM8VsA
         6IbE2k9ZCNpogiEDJL0pHtVl0TrI1tSgWEcsltbfiNmA5MQzRvoC0H5U6VB+OSWgWwkA
         pxpAJGHDGGK7MYiE86v1nvStlLUF2B1IJaGce05yKLs1iPSsuN3QgUsJNsaS4DeeeydG
         kKXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376093; x=1798980893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TUULe9Unzg5H83+4R+8dI3lIkJO6z6tKmRT2IsopbEw=;
        b=G+pxwWxOr9l6gDBd0PzKxwcMD1sMaDXqGNoNpuirfHTuI4/ASabrt3+3wKAt1Y+dtI
         1qS66Z+5QPO3MCz4/dCLKd8068iH3b1Xa8mIi5RULhONgiGG11V1kvfYiq6c7snMTXd3
         H2o1mzf0c/3aOk8LZxPqBNYbvW+S/Os+WvrPi4DwD01CiQpzO0j09UCy0QR9CBIhnCGM
         3OzOdhtWph9sXZ3HrwukiR7+9OmQoeNQbed1bWgPmkDMPlSlTQK7APPZRDkGdBW872GN
         OaRRtP7WhlkqVV7UDmCDPk+eOnPHhuM6valpluZQrAR8k3DpOHGuXWLIy/8FuFSocW4k
         LYJw==
X-Forwarded-Encrypted: i=1; AL+hErHgsu1UkQgwyfm84jfcrtRYDch8hoc9F77EfMQrUEOeWMAHRvQGgXACEsAV/W4redjtkLbmplVay78eHyTK@vger.kernel.org
X-Gm-Message-State: AB4q+uFqVgGs1bM4OwwD8r6/CGQxKcsVyllALdzdUTAT2/D0Vshq3csZ
	hlasQJg4o+UXA2G8s0CsAyhACrHW2+eshdTa/peobzvWzW8KgeYStHAX
X-Gm-Gg: AZFdTZeD4lyW380F+dkqPmClcnN45oV0lHKLjCO/+8X/vnLbTYehHciMt1cXcYSGY/L
	noxsS3xeqM0cOjtKYcrrGvuWzQg8XJeJcQH6M/PXmuWSqOlFzRo5v72ejwe3tB+o2Jq3xLaiwS7
	SPKyIpyL2lPCTiROf4V1lvxDw9WnBQwsTL+pTxo3SUtr1JdFt5gz1lRaAjupVw0gBxLU0fpDYnq
	YaVlpVinH+0sYCvaVV2LavMiTwqfQ44bd+6VXJgfgkabscjw6R/tCObG57MtttRBntoEXFxk+xa
	bKmaO2cEtw6zeAX3Enlnui20mltc3i1aR3M+lvySbOXhS29Bg9izaSSCLFroYnN2aM4tx/2ZPOv
	WUZ/7XtQaefs5/NpLEZZILSe/m6wXBfyN/maoiDFhfowWcZt8NVf1QsP2HPqRtEsuCFmnPj/yOc
	/sGsilckUG+2rRqDIuZgSm8TeTxwvL+yyYlnOHdPk5IPPrcIgGSFhg9FV11KOvqlz16jlEqTnBc
	maPonvsKnsOkAYOH2Bi15sVYF5Mkyg3LG7jrg4ZjazWtWB0BIJRp1rz2j0GpxMz9ufPdcFpO+fB
	kAU4t8D1u1+rO8QNOvyg2h5kJv9e5huN9I1X2Vx+hGLSn8finUJaK+eCnYpNZ9BSz5VZdZXUh5Y
	0rcYiNnSHXgqvy4sowQqjJ3les0m/cCxy2YXDst59HwEEf9Eek4+0bWmCoeIxE4VVbNDD3Akx6L
	1bU12byap3lw==
X-Received: by 2002:a05:7300:5b83:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38b278ae184mr26821092eec.4.1798376093100;
        Sun, 27 Dec 2026 04:54:53 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:54:52 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] firmware: qcom: scm: Allow QSEECOM on HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:30 +0530
Message-ID: <20261227125433.396-3-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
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

The HP OmniBook 5 16 keeps its EFI variables behind the UEFI secure
application, as the other Snapdragon X laptops do. Add it to the
QSEECOM allowlist so that efivarfs works.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b..1be4b6b829f 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2240,6 +2240,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "hp,elitebook-6-g1q" },
 	{ .compatible = "hp,elitebook-ultra-g1q" },
 	{ .compatible = "hp,elitebook-x-g2q" },
+	{ .compatible = "hp,omnibook-5-16-bf1xxx" },
 	{ .compatible = "hp,omnibook-ultra-kg0xxx" },
 	{ .compatible = "hp,omnibook-x14" },
 	{ .compatible = "huawei,gaokun3" },
-- 
2.53.0

