Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453229;
	b=g8+PVEbRmdnsm2Bdl31cQadJY/7mwd2OupJ+MSNSRSAlTDF4OKIb32HywqelT1XxFMy2
	 2ZLpgFF4w+3sRpfcXkNAkGge/aIGzP0+rnO2qZlbcRJgYr9ahBmovw/Lg26lZY+Mv2Vud
	 QEM6Oio9r6nEhULx1KB4lASWCUb8+BdHKOmA9ZU+Y6svsfoCDGJF2pBR9JYvYclTbpJs8
	 6u8tiLebvHBEjcN5enm/3nWTbISvZ3SDcVKsJdeQdRpg5VuovnCrEmGUBPGQmDkVWeOIs
	 Jm2he8q+4zosyUnk6uaXmTw8RdGap0kCN/RHezDO5Xo+boGezFZP/xN87e33u7DXTDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=UUnmCasigp6H5jQV0WbNANtainx9GBqfwmyxOzdgcDU=;
	b=TJA3j15mae1bSo/8GV29pTWXZae8z72DsBHhuJBpj6u68DvI1G9MlNZ8ofAs4aszl4fX
	 0JiGT+ApodeNrbfMtVmBFJvwpZlXKJEhjdGkt7mjj0Gea/aExBDRzI3aEPhrGsM6cHVDd
	 tgtEGp7TbXUxC8kHhjF2c9TXu1R42IyDnSMKIV+IElvFAPyc3XKSZxjTBdkHg1w6u4vDs
	 wrlnNxRL0Wvmatk3bydkeoY3k3QJDvJkS3yXSjAUtCP48MVm8YZsC4tqETT+BiipCrOPC
	 rB6nG/3n0aiaP0YHMZg+2eLLTlBaTtXVbXy9ScAdKHxAYlgGS/wxQqvL/qszeOQ3zVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EbmCUfED;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494DE606A687
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 10:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 494DE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EbmCUfED
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so26920025e9.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 02:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798453227; x=1799058027; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UUnmCasigp6H5jQV0WbNANtainx9GBqfwmyxOzdgcDU=;
        b=EbmCUfEDTN2NkperfM4ORfzjHxV82YhfvXfBz794fC2+2MvYp/mubk7sUzSLkZvZpQ
         NX9deXUdBYoEIUYCsVKWyt7yDcF316/t9jcVb1KGqwU6r8uHjZYcHWu9a0gfQf/kMOr3
         qG5noptWZXDG700AB+SkgVFTNY9gOXna0kD6TF42kD7RYf1pYv1+VqeN3dp+6vjewbLG
         +FZ6djbYvP4KAxhM0XaJW9FRfnowFY1mnrUg7g+lp0o++GcaLr269rm8TSYRMav14pOF
         NwQXWwMkSHxjn00aytXM7dwk1vAbI6NQhtbiNI3xmHK5c0IGVP7yT28ezrFSSjlZN4Vi
         01yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453227; x=1799058027;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UUnmCasigp6H5jQV0WbNANtainx9GBqfwmyxOzdgcDU=;
        b=oQpLpl96FgI1MBRLUvKrUPr+OsdqY+p0qFOPffBsz60ZCXPmAlv19qMLeptih/F0yg
         5Ov0dtH7sCHot+yoK1a6aQxYjsD+Xx/tnf3lieyuzRykF3I/njWYH6CxCIWZCBc2LsXu
         /NIruCJguTgmwtyYB3DgXm9dWI7SyImc5XnBeacdm4oD2AUjWD6PjXnUq5EsbOpLzwom
         /N/vubOEi1IufBISwysCDC3cEW4qV9v5ONy6QGMn7thNO5x+PxXdFh65vPhFfSJH20xI
         tqQUZgyMBTJyFFtn8E89M6/M/bmOCiNIpr1n9rIs9zFC0Owynt+iSYDeFPlqCGtwK2zd
         SsPg==
X-Forwarded-Encrypted: i=1; AL+hErGHGkfBcdbLkFJBvqQh2FA7+eMPJltb0Cj8PjLUJJzCV51G0NSg1VFGdkSJSK1XGgEM054BApMmPoot4fNt@vger.kernel.org
X-Gm-Message-State: AB4q+uFq230G5EAXH9cPAMeyuBHuoPe50qLC8orA/PZnZowv3kL2s0rn
	t2qXoSEbldhggBYVGt5SbtS72l5MCmIytA0ix8FGil3LrY4+yAog+Gb7roaDsrn6O44=
X-Gm-Gg: AZFdTZdY9FtA6yCqOZQzvePhhWolCqbyXNG2DkcRCWTiYnDx/WnI2fSBbuFWoihmwiG
	FZiOIh+dtRlWKcs1K04SAKfH/GiVscDdw1yucwl+GvxANh8sYf3BqkcbykR+7e3Two2GtcqiwzK
	Q2+ayyVoe1Y2jYI31IFkSyDyLC+jdMiAr8m6PYmM1ADq1FLDJpqErXDEjxfpcqxkGUDkwVfPz5y
	Nkgh31UfP5sOSX9vM1WIaD6XeCzyv9mzj9PrHM1tzMujjcpgpcwjnX2UV6MnEs3dWE4Cbjl+VWW
	kLPybrKfJBkCABZAyZRSkGMxZCm2UzbkEvjNyz6xO3btHpY2ajrb0mbl3Jcw+WZQL4IiBmqJvJD
	LLZG5eJLfa4cVPEWSbc2q/TY5JikZAnvGcktXZz1Ks4bBPHVnZG3ABEkfV63MQRXoxKe4Djx/f6
	8S/wmuONUPUFbv81vaMBr0ItCdMOmWNUygYMkiU9eGmhpdqyUWlxI6azGUTd/Y+c1Yy7t6z93sz
	uMm61DUF/IOodak8twta20c/dx2qhuNLeZ7dFwgdO1JzD2MgJ89XHXfp8cT1FTXUeq0OZ1nG2Cs
	4pC6r46MqUZO18sEa6937fB0JhLBQ7n10nx9LgR5tJpUDNDBu4b2JIyvRHix
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr344304055e9.8.1798453226604;
        Mon, 28 Dec 2026 02:20:26 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm62533836f8f.53.2026.12.28.02.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:20:26 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Subject: [PATCH 0/9] pinctrl: qcom: spmi-mpp: Fix IRQ mapping, GPIO
 direction and register values
Date: Mon, 28 Dec 2026 11:19:37 +0100
Message-Id: <20261228-spmi-mpp-fixes-v1-0-6892b3a73c69@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM3QpAQBCG4VvRHJti5Ce3IgeLwShsO0jJvVscP
 n293wXKTlihDC5wfIjKunjEYQDtaJaBUTpvoIiymChFtbPgbC32crJikxS56UzGRAn4yDr+Bt9
 U9W/dm4nb7X2B+34ArJYUUXIAAAA=
X-Change-ID: 20261225-spmi-mpp-fixes-b387ada6e223
To: Bjorn Andersson <andersson@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: "Ivan T. Ivanov" <iivanov@mm-sol.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

This series fixes a number of problems in the SPMI PMIC MPP driver. The
most visible ones are:

 - MPP interrupts are mapped to the GPIO peripherals of the PMIC.
 - A digital MPP left as output by the bootloader keeps driving the line
   when it is requested as GPIO input.
 - The pull-up register values are wrong, so "bias-disable" actually
   selects the 30 kOhm pull-up in bidirectional mode.

Several of these problems were fixed in the SPMI GPIO driver before and
apply to the MPP driver as well. The remaining fixes correct register
encodings and range checks. The binding patch documents the sink current
property (drive-strength) that both MPP drivers already accept today.

Tested on a Waveshare SIM7600 4G HAT (MDM9607 + PM8019). MPP interrupts now
arrive, digital GPIO inputs no longer drive the line and the ADC input on
MPP6 still works.

I verified the pull-up register values separately on a DragonBoard 820c
(PM8996) using a multimeter.

Not tested: failing register writes, DTEST2-4, the actual sink current,
ABUS4 routing or PMICs with a slave ID other than 0.

An LLM assisted with the driver review and the preparation of this series.
I reviewed and reworked all the patches separately.

---
Stephan Gerhold (9):
      pinctrl: qcom: spmi-mpp: Correct parent irqspec translation
      pinctrl: qcom: spmi-mpp: Make direction changes exclusive
      pinctrl: qcom: spmi-mpp: Fix pull-up register values
      pinctrl: qcom: spmi-mpp: Don't cache new config until it is applied
      pinctrl: qcom: spmi-mpp: Fix current sink drive strength encoding
      pinctrl: qcom: spmi-mpp: Fix DTEST selector decoding and validation
      pinctrl: qcom: spmi-mpp: Allow ABUS4 as AMUX route
      dt-bindings: pinctrl: qcom,pmic-mpp: Add drive-strength
      pinctrl: qcom: spmi-mpp: Don't add the GPIO pin range twice

 .../devicetree/bindings/pinctrl/qcom,pmic-mpp.yaml |   3 +
 drivers/pinctrl/qcom/pinctrl-spmi-mpp.c            | 110 ++++++++++++++++-----
 2 files changed, 89 insertions(+), 24 deletions(-)
---
base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
change-id: 20261225-spmi-mpp-fixes-b387ada6e223

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>

