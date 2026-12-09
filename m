Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830369;
	b=RPeGDcA+UAxgImUhjOcvMfbR+cGPLEIW0oIgdMVCyMQivFsw39D7wbZbSoSsmKnWLH9Q
	 tpjGu6RMUTilC6ppnCHKNDewVRQnyCRW3pvAA9I8t4MKofIAAtE0tdzqit1r3XhyoJOr0
	 AqYI10jU3hTjqYr6M3zsCIUs/G4Fp3keIsbk61B7KJMDGq43aNsWhzUdtwg5XZsaSPwbs
	 VkoNlMyjd6QqhB3F7vXEi9tXpnPZ70keBCL6Wz1Mv5Kx+7rxyzAMbwCQmTpg/APoMDcZb
	 99kx3W+8Gzm2CiyzRKFsWd8J+pc5VZraxSXDyuZ40OTC7du28VzM1Nz5CVM5AIcGbfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=L13MVKKlwZByvTe8ephP0Zk/RmmH5BXuVvI2SBZInDw=;
	b=LqdH85hh4oMHjFe7ong0TMMjPbq9PUED0g6ZTMNewPBwAuheBBc2Bmb6zyLRtrXDh1Kv
	 m5GUWhnpExdAkL5Wtm7Og3D6HQGp1wBFGtrtiaakynWFDJbniw9S8kwAPAQrMkAh8MMRV
	 3sSYouU0KQiafC7+pTvBJMJ0kUBkIzCWGjBE34/vzFyzkwlpnkeBdyqiAxSOdQ91RCffb
	 rbmEy4vlBOG9Wk/p5OS+bgOGFB2bytLwLX7gOn1+GFZkWh7Hs7uSzZHTveZF1K49OTS50
	 SOlae438BRKK6UoARTq+OJGeVztpm67CQ6mWZf5vUO/7hJfKRyUMq/M0wDPPG2uDDQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JJ+uWxvN;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D11ED606A338
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 15:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D11ED606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JJ+uWxvN
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e3b22e971so618149f8f.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796830367; x=1797435167; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L13MVKKlwZByvTe8ephP0Zk/RmmH5BXuVvI2SBZInDw=;
        b=JJ+uWxvNPydhZR9Gs/2vwBMIB3a/YldVuYJD3DgqqBsPpKcNxvvH4pq0GqyYkWqSrJ
         bTWK1X0Y/fmuZuZN4HpVGjzGZbXaIdLOxJT7m3FmoTIOBG7iPMtbCa5bws5fKdrHSJ2i
         MUyi3/k8GFfS+E6XyoQO+ax+3QWXUGj58R6QJJUhLhX6+XVlt8l2fzL6v6XLTUsEMH3+
         MDTigvKPodf01D/oV04VtJd2bGlnPamrwIwJH3DFREYG9t1z4RfMTFqeYo6yeUCA4PLn
         HgcD+AYOvpZJsVdp2NaHCWl3euYjTNIChUQ/iqqq5OlEBnLJ3IwAr1b/EOuz142nB+PJ
         9L1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830367; x=1797435167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L13MVKKlwZByvTe8ephP0Zk/RmmH5BXuVvI2SBZInDw=;
        b=QkL90SsAWYKmaE8Qgy9jqDgKrYXuWCAcYjtPj12fYb6kKi08pPLcvJpweiy+96w3pr
         NH+R9vha3BRTeR98KSXPCXqOAXFXyrQ4ClpgGGC/glPvn+Mctit0vdIggKS3YLMtnEZ0
         YgI6BiSnBmWlNPjKbCvJrzViKR1+Nxu4kakHSS4kNNat1rmYao7QG37Et9r/foPtNSWY
         eH9c5MTlxL3UAg7EqFgrecGMoFwuxCXRFluAtdMrrrr3VDAu50qlC4YF6qnKGoVAxlCa
         b/wkWR5yagSCk1/ZHESOORCfa0pdWzPvh+XDda3PNO9bUb0BGF8/OGAfwHXwF7NtFxdG
         lomQ==
X-Forwarded-Encrypted: i=1; AL+hErGfYGYXiVsYNC/Hvp+a+wJtuoI+AJxVhFC1cnQbtgbSAMAM7ZR1Rj4Wj45LiFIo2UTru/ypoydnhKW3y97b@vger.kernel.org
X-Gm-Message-State: AB4q+uENdsijsaK6XwnjjFORE1b1KOR1NkIEQj5wZ2az/RTNrN/oOaMf
	w2aVaiDBTIQDw8nAYuJeDq5+EW3pnHQU9fVoq4pdGjrMR3ddH/7LjXfpxCV0toiTOBU=
X-Gm-Gg: AZFdTZcwNCua4NGLokG5Mmk1L19iauVVCHvTyHDpB5cd6hxQFSG6ChKneUUONlRsMcl
	7C7ja7NDqMbLOqm5qxldk73BkH6eTlH5aifQVU6Vt4AzJuUA2KoIT+fZpQhl/vyIsiwU+gVlE3w
	GPXW2QWf6XfUGRDA3lQwELJCXgbqARl8xYMIfKx9ZGJftJpve7YWDkvDacFDqtlHzIhEKtOECjn
	GE1I6KtiHSb1iOktukjlHxwQBiGkZmbSCdMb/t4tJfjtNxBFCGNhK0AMfEkxqjVRGdTaYprGyod
	q+4kMiaPN8Zpn+UENuK8MOb/p+tIH+lt3a/2Vh18s67lzoh097TnrY/NECMQ+OBASFCEqOWmCj+
	hpyWWerJqpFP6uwhrmqlfKYSujHJtvLvgl+lTc5KFHu2yoqoiOVT2u7IlW7pd2UgB5viuaTVuNb
	ZiWCXhCjkqr6EGRiYoG4u3uSlJpXNnj5Hini614IyH6SysbSp8+exhTfrCpqtv+cb0I2fAWvUOd
	TTpzj19qlD4GNK6uZmYCUrnDx4dbxpnVELhurMOnOYS+FkUGNeMx/J88R9WQjoodsgi1kHoMUJO
	BVj5xnAFt6jWnUeIV7FweLXPeDyULDLsLhqDggHnpdPSSYkDuW87+RPBMeoIP7mubqhlWMGe
X-Received: by 2002:a05:6000:1887:b0:4e0:79db:232d with SMTP id ffacd0b85a97d-4e079db2366mr5658005f8f.37.1796830366792;
        Wed, 09 Dec 2026 07:32:46 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm7294179f8f.2.2026.12.09.07.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:32:46 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 09 Dec 2026 16:32:43 +0100
Subject: [PATCH v4 2/2] pinctrl: qcom: lpass-lpi: attach all the power
 domains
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
Message-Id: <20261209-topic-sm8650-el2-pinctrl-v4-2-5b55b500d0ed@linaro.org>
References: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
In-Reply-To: <20261209-topic-sm8650-el2-pinctrl-v4-0-5b55b500d0ed@linaro.org>
To: Bartosz Golaszewski <brgl@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1448;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=VDxNc3Bf6IJGiAW9L/ZRGX/fR5dFMx0JgmGoy005kLA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGXScjAKE951M+wueS2+QBEKrpG1UBsxZjfAQMo5d
 GFnTxvOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxl0nAAKCRB33NvayMhJ0QDZEA
 DB56WNWVWQpdWRvci3iJHpPhNuAmW+tuTtoBefU8Smsj8fW2Z/aCZaew8cYixadOiXMYc6ZA6C0Qnf
 RPARSDhXgeb/5yM0fuLkfK1f7lq+VleCm/WM6dmj7AYgPs8D+XgnxnDJBw0qIL7QzvJxie7xgvuMLB
 aE0pHUJ9FvuqVQJN/rNoCFmjvv465sD+uIGmdsbwnTgJWUh5NfugWoBZSUjV3S6dZGo7ZpJyZb71qH
 vmdupJITTiH7zi4RFD7Tnnbe5PZYuCAl5L0hRuuAAkUI2GOyaIKwMwo3k1EHi0dpHb/qqeTlhaGOZP
 FEIzbS8OUPVxCaBFsRdvrBk17NjiYaivSsEn/05kbIOW6ux+VwEAx6PwYBNdWPSgh8zRFI5KpHKwBt
 uBz3zaTeQ06MiAeNvSNXnIPJ7y3Uo/79Y1OtQr2G/8KiPrG+AmSIUbpJyZFcPQcMKnKpyOA3hMZCa4
 9uQmAJ01+jDd9lehQTlA7BDFTD6d1CPCDhHfg/qVsOJDZZ5mmk4UPRhVeY8aaCLrfNPCiq07OUI2gD
 hvUClawr4VvC6oFFypV0jpwcgnwgUQIdOTNBw8A3mjj0Dk26VA0TQiEPbOTlNTGuPlaem3aGB7tUBO
 NCoy1uHTqr62zrBV4ibYiKmo2robT9VYLDdWy9boOpHQ8r4VBHpVA0OJUMBQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

When the LPASS is not handled by the ADSP firmware, the LPASS TLMM
block lies in the LPASS core and audio power domains, but the
driver core won't attach a device to multiple power domains.

Attach all the power domains with devm_pm_domain_attach_list() so
they get powered on when the TLMM registers are accessed.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index 02f678fa75b1..589f886c14a5 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -17,6 +17,7 @@
 #include <linux/pinctrl/pinconf.h>
 #include <linux/pinctrl/pinmux.h>
 #include <linux/pm_clock.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
 
 #include "../pinctrl-utils.h"
@@ -543,6 +544,15 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 					     "Slew resource not provided\n");
 	}
 
+	/* Attach all the power domains when the LPASS is not handled by the ADSP */
+	if (!dev->pm_domain) {
+		struct dev_pm_domain_list *pd_list;
+
+		ret = devm_pm_domain_attach_list(dev, NULL, &pd_list);
+		if (ret < 0)
+			return dev_err_probe(dev, ret, "failed to attach power domains\n");
+	}
+
 	ret = devm_pm_clk_create(dev);
 	if (ret)
 		return ret;

-- 
2.34.1

