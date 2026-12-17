Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500274;
	b=Q8Vl/GhOK22cp/YfnNHNeNtx7Kw2QIXdi6ODK1EniHTbQbV3347ango3ntpJZ7G+MYPW
	 DAIIgGgueGewjctNcH7YldIEB6eSU9X2ICKoWVmMmpSqro9aHROFKKXlN+13SR5NQoYk7
	 QTPVQwFxDF99O2cxFNe8cUtbTlQiChj2NjT9sI1ju6gMY8W/VlMDoA7lmHgIFJTgESK+I
	 sPV+bx1aq/0SImD3ohXGojkK9+6bG/bz9hlBEsL7kEMSlHcxtliuVeX0QnE29q3P1JcW4
	 l1GqR+YYvbMnO6kuc3DCwOkckI7vFGZzLHTbjaLaebh7uJBdJLmUGkqaAqJtCrq6o8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=7Sju4GGWP+sCKOYsr4jqY0uKi4LqtjQtVceUshXOVh4=;
	b=fXSsU4bPxyk7lkVUQianT1HGcOum5oWIqXzU/3KrZUuLJvC8CD7ZikB0WfHiZwqToj4n
	 q0MyK4XTZ6XdAEbeWrmT09ibX4UmNFTtUEgFgrM0gF3KnKnXVQ7mrm4NybydgH5e7yKzC
	 gt+s65GMoMeYdEioX0JcYs5gbxzRzDeQ7xE6Zwz8oiHZeYrO5zTXKx71va1bPI6v3E7zM
	 0zhq18i4so9sy5FOSAVErIOSzjaSt0Pvu4SwG7pHnSSbS9F7V55Jj/EPgCUJb7TDS1MUK
	 wyIYe6lliFWvLCfr+QoP8g7qQfSqe27SnhRnNZhJADQhOWGbIUi0vebq3F/3ONG674Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jKBna5Xq;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEA3606A685
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEEA3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jKBna5Xq
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so4290915e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797500272; x=1798105072; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7Sju4GGWP+sCKOYsr4jqY0uKi4LqtjQtVceUshXOVh4=;
        b=jKBna5XqGpXbQgtFYJa6g4lGHVSkHyDsVBsh1DNB+YGGp/g2koB3B1yTtKaSWVSBHP
         Pb7ioEFqCXi2hco3AD+BCYFpb+JiYlYyC6pCQdUjiEw6/v2bHDRKC2xSRFSq580pH4AV
         6oTBaPL8nIb+0TGXOm4NL10aoKFhI0IlxL0YnQicMlIRZfQQOSFnlJCWMtW9F0X7B/4b
         wulalyy5pqYbOLlB2alR1X1yM7k24X1LYGB5ntjFxrBeBisf2IYjMjG+hlxFskkNPgUg
         wllK48fkr+oprPKR6q+cW30EvvvA/t10Zd57eCB5VcCe3yW5Su0v2tptP7aa8vqFmhHz
         3G5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500272; x=1798105072;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Sju4GGWP+sCKOYsr4jqY0uKi4LqtjQtVceUshXOVh4=;
        b=Csj7zcYClL1s3dPbuD0oOAR+hQFDGm9UVlJU/4ppLu2XzQ2ASjr95KxLO25NhtIvsp
         wtF2fh2WbAHx03H/WXL6gZF6Eq5mWR5r8piwLnYSUpSfTHvMNRxe4+rOcQTj3hpv0IRK
         8JdNPjp8Mi1oq+xjyV9fGdXoEm9JeiSljvDUdlFd6105HTTP0DpEtnDpvwTEnQF/DvkH
         Mk92FYMy834sSLv47ZkyX2cb8d7X1cPNqqCCkSKuYKaomieN83QdaYZ6PzA8ST/9xwSL
         cyTtSqjnQ+R6KRQCCVru5pF+Dx1/psT0FSDg/3Q1BjYHUx34qy8XwTjLuYonChMOy/V7
         RTgg==
X-Gm-Message-State: AB4q+uFJJwzVQZqo/VtZFFIxJT5yroL+C2AtM3FyZL86j1VDn/HmkN+j
	8Nk0Syqz3nSEMzCJMes6C7YC8PDNw5A34WOZzQ6kqiWBSUJtM77C75UHGlGCK/nhTfo=
X-Gm-Gg: AZFdTZdagQvE+evwCRST1wCTXi/1JS6D9LR2TBuMZzQ1waifXV+LlqjN1+2oY2RNXli
	422tvX94+Mj+BldRRhBQ3ZqxYK6UKxEOaOg14fhVJF/69V9fVeTzxN9RgaNgW0RY510w2KPnXsK
	Fw+NpxKfJoRMvbdiUoFTjektwhbjfdNG2L5Aznld3URM6QpaFcWERAtA9gyUmpUH3mWiup2eT4u
	PKqPjOaEsIs47tbiSWMea3FuJ1cNzPy18q9CVyfco+2jyw60gsgPik+N1HoHZreYxh73+dPb13H
	HlXHIXmQ9bXcfrg9eolwv4/1NffQZXRHfQ/KOi/LJz2eZDocuw8otORp6LpChrLJu1rj6dLEsSL
	77Zc6ADyhu54t+1Cw6d2b+ZKFuJZT/oDqnfHo74Ex1rL0u6OLEH1pLRT9M2SrorSRnbj+oTTxiQ
	a7bsUgihexEXB0Qey91ClVumgqQCt9ns54gj1eglK73mvDA3C0br5D7F2OTFjd2CkX7GGcOrg/R
	B27g7rL5ZhgEw2InQS8o0qaYkNG4ROHZ0SHfCB1VD08DMyHPUgLE64tGYCFKCQcLjzV3K1pIfuP
	MSkO04Spakit8us8M8zfxaBmzkPgY9UPZqgoNjnpwu9IkBUOBXDspq8owc0XE/6TcWN2cSiq
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr21844565e9.9.1797500272115;
        Thu, 17 Dec 2026 01:37:52 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm92862075e9.4.2026.12.17.01.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:37:51 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:37:48 +0100
Subject: [PATCH v2 2/2] arm64: defconfig: enable the MAX34417 Power
 Accumulator driver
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
Message-Id: <20261217-topic-sm8650-deckard-iio-max34417-v2-2-ed354fefd742@linaro.org>
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=735;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=+O9sksb9FhfYJ3H144aevux+xig7gO8ykU2Wol3xg3s=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI61tagTf7cJt62Ln9EOwfKqjH4FBjrSzxQhjlq19
 Yugy8LWJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOtbQAKCRB33NvayMhJ0TZ9D/
 9h0LMeiUo0KEqUBg7jcNtFUKNc1a0sSGkdE8abnKNwzcRBpSY6Y+J8P9+eJ6vz22caQZ+oiQbOJUOH
 n1gGK8WLBh2+cPWiwlfD2ekyjJU7CTyxgwdsgLxfZW6VJORzxndcWhGQlUtjymlLHsU+ZiTgwRbczV
 AxmbEkPKZyDJNYnMtbIzo7lfZkvYxJUzHie1jOGqEPzHmstPuzTvI6NMe/meW/BXwtOMJObD6w9IDM
 CTe9c+KQB+tGYziSC3bPo47jyzJ2Hmbl4RK+TjiBxIE2xQ+ne10/zi+5kd9J/EawrgJKzzpbXSlyRL
 SpalqbSexOcrdP5twyA0r9tGeqSMxQB3pemwAEbQScA1XjQbbDwFy1zVgDbEO336URD/DewzMHFd3q
 FqS46hBdUsg67Mk4Vm66wWr83SN2Mk91NzESlmpTSMcSir7chOKbftm3aHGVI/16peUEutuIr/6udB
 2zd6DdHeDksNbSz3LX258FesY95HI0ej00BiMCFbaLVt5y24iDbIeJ+Ku+rfZxl1d/ukJ1XrfUS+Og
 9kajOkseZzsrrxlhS3s06IAJnLmbMXEicwz4tFajFHPrVm+bHnRfImnW0mKa+fCGSP3r7JNgcTu5QP
 r3pc6Lyi04QlpKOC/DYJEHSxVpVlnFgoupuhc1unFrRf/boH1FCqO+Yjy5lw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Enable the MAX34417 Power Accumulator as module being used on
the Valve Deckard headset to monitor the system power rails.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..e162c945068d 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1593,6 +1593,7 @@ CONFIG_IIO=y
 CONFIG_EXYNOS_ADC=y
 CONFIG_IMX8QXP_ADC=m
 CONFIG_IMX93_ADC=m
+CONFIG_MAX34417=m
 CONFIG_MAX9611=m
 CONFIG_MEDIATEK_MT6359_AUXADC=m
 CONFIG_MEDIATEK_MT6577_AUXADC=m

-- 
2.34.1

