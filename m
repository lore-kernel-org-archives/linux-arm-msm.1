Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474387;
	b=3rC4Q/G9csCvnvxxeQSpPMEP50K++n0eA/qUV2zwNPcB41igmg6MbKOuTYQsSFwAEIzn
	 vg4tfkxs4yFR96+lO4GrNDZIg9i52YFwZgR0Rr9hOr7QQqdBiVrgqiDWJwQ7esz8kyAzf
	 ZPT7axX94/2DiPbAjjF8nq4apmRSvBWHLSZHXZwoJIFgaBZlbGsWrsIWnLVsfEQ0otDzU
	 op4nFcXofoA6/h4oXCmEawV0css/m3e6cC9GqDftgCNupEU2ewZOnhdpq4LSIWKzn6T+O
	 HJIclBISxebm2C0y6UxiUuM9I64KTLVgbaWd55j3rbaVJyrZnVD4/T3ceYz4lWk7GSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=714RLtUOVUB9/aycsGDZNyeWnObyza1+LnZmUpXZjFM=;
	b=QwoXC5wS0piMwgMpzEHxzm3DunbvE1ocKWo6SUE6qghuMD2hUE1ItjzmePFuXCWGDWlp
	 fnc/4veC4JuRzaT7TI4RAwWf6u4ptskO1pT6zuoyjFt4nT++rzmw9zU/pXPPbjQmQDTUk
	 0RZuCrLOhrOORnc9U+Bs8YH3IKo00vt9g+e6I+lRa1Wi3wdIypVYMlVNmlRfPrypkgTV/
	 Vwhq09XvWEt8GGbvOUCRLNCLwQLBMaFmtV4J4/DdTgjDIBGDktGjM668lz+We9WJvfaLE
	 nWoVHfKz0V8xvGti3zNnmTeGUvpvUxov00AREHA0h2Y+3vai8fTNu92XoR/D+DsJbVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCu8pwgj;
	arc=none smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6463606A32F
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 12:39:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6463606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCu8pwgj
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b0082525edso10548991fa.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 04:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796474385; x=1797079185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=714RLtUOVUB9/aycsGDZNyeWnObyza1+LnZmUpXZjFM=;
        b=GCu8pwgjklYsFsd433fY2AQmKEgCgdF+Jd3orVBa+CNUJ3tHMWQQjxjvC8g7PAw+wx
         QrddxH7j/EzzIsFoTW7Ve7RU2wQXFPv/loDunUxLY3kOAJHaS8FagxeEZE97G/5bNcFV
         h+7/VWm8OL+XgvW8zdBOvP0KoC0AgfpGhkNgK56yituEHONUKykBxVt0nJ7jA9PnwbWS
         88LRgX6dRyefkUwTUenY4Xn8C5+zRyzkBl6CLHKrYDA2ZbiUf2dQFd2fEy8Knzznyhqi
         ioe3uX1MiFNxBM4/L6HN7pXfnt9Vw+JBBdXCl1+MCiq/u+H26qwD+wh5CpGK4ZmfrC0I
         eazQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474385; x=1797079185;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=714RLtUOVUB9/aycsGDZNyeWnObyza1+LnZmUpXZjFM=;
        b=iu8myrblRMkk+2ufXX0Cokt1xIsPNARWxLPLUu9ZKKndD6L4FZ1x24/VtC1LW7wq14
         U4djj3XMN0RNhLin8w0UTYsxLeeJ2vBlwgr00xi5W5yLs9vpaoaoJDvKi4KDAS8FZ3ov
         nKyp8JxBkogvizsAUGBhnvYMfes3GyQ7e5e7iGLiCcKzJBXvbMRxjn09z3e+E9hQBzXg
         hlK4abHi3P/AOl6Aeq9ymMmY9Vw2biON6ifz8PsIpan43hY4QUf2Ka4bf1zkUFbaKJnI
         MctB/j5tC4oE2eUezLh8kqX2hswY6QZNYsZz3lzwce+HuA7XKpeIwK2M8Z43qo8Zqdzq
         4Gtw==
X-Forwarded-Encrypted: i=1; AL+hErEFDsX/7VNMpYphx3Z5aua99XzrOY+pL6WwgW2jlG/G5V4wZp0jKQfzDiUKT54XTq04J7Oebwq/KD7vl5R/@vger.kernel.org
X-Gm-Message-State: AB4q+uFccgEgvTSaEWuccg/QrOpB8yjMPEgoeD3dGZruezfvm4SiqpoK
	8M/1cdPeRAU9sw+4dmgJe0KEgOxjpRGy9MmUbV15TB7efkgBp9DeU0qS
X-Gm-Gg: AZFdTZckEu66TppvXPJHSXOHbqyXIHGhjEbSx1YDf/pvl4JJ90a9i70+5YS+ZoZs7I7
	+QLqZVuNCAy0/6GmwBdsok5OaJ5OmEjy3pGhGuMKwfX2YsRfxyBa/ekkc4QY4fGowvxVd8MlZUN
	dVlP8tyAaN7wUGf1q2I8otp7wp1JQl52gBm/XpFAee0DwKALzDxCbueMVqn/68HoK9NEh/Gtlf/
	4Z9gVGC/9nhs2TndzDSreHDEv3wG/N7FiRj3tfJOqmCj5yQu/N4Vy7a2pbFJx0aeW5YEwRxIhPl
	CxZjSS7kP5QcGYt36OBPzBD6wLqR3BaykZgjvE9melZrrjLC54LhFMuKFBYjrPxkY4yg5ZVEN8d
	9RiPbL6QTJLUA50e5lU4zlQ/XnrvdOEL5D0sKxH6WWeb4IpyWZ2EduxDyAxyu+7bUsNWRwR+AsJ
	8jOFT6lI/gBAVRiBiCQd+E2E/hsczaG/YbCSx0717vlvYigHvp4/dZHRBBAxVfyxEMndihPwx20
	54lvhTXp37FpGCu8LbrLmwKqa2PampSY012YMWshJBhvtIG1B7UDNtb0EmSBhF/wP/2zwfsNF4M
	a3H1c5cGNOZjtHhepy73gHTpzLXttoqrSVkgpEx9tPuJAbCQGP6Xwjt5ki5Gwawcz+jx8yJ89vZ
	awUMoT8u14nlJtgGESPuC4N2NCLG704q66/MAyFqimmHzf+FNpYMh7u497hUuFwBO01N6w3xW+Y
	JW1qvJ4XAB4xG/PVzXc85HpKxlrqVJZnQ=
X-Received: by 2002:a05:6512:3e13:b0:5bf:b7d8:dc0c with SMTP id 2adb3069b0e04-5c3861d5508mr1278596e87.56.1796474384535;
        Sat, 05 Dec 2026 04:39:44 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm18213331fa.12.2026.12.05.04.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:39:43 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH] pinctrl: qcom: lpass-lpi: Don't touch reserved pins
Date: Sat,  5 Dec 2026 14:39:13 +0200
Message-ID: <20261205123913.1063058-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since commit a22d2598a563 ("dt-bindings: qcom: lpass-lpi-common: add
reserved GPIOs property") an LPI pin controller can have
gpio-reserved-ranges. On SDM670 phones such as the Pixel 3a these are
the sensor pins, which the firmware protects: reading their registers
hangs the bus and freezes the SoC. gpiolib leaves reserved lines alone,
but the LPI driver still reads them from the GPIO debugfs dump and from
the pinconf-groups debugfs file, and pinmux does not refuse to mux
them.

Do what pinctrl-msm does since commit 691bf5d5a7bf ("pinctrl: qcom:
Don't allow protected pins to be requested") and
commit 27030ff78772 ("pinctrl: qcom: fail to retrieve configuration
from invalid pin groups"): refuse pinmux requests for reserved pins,
fail pinconf reads of them and leave them out of the GPIO debugfs dump.

Tested on the Xiaomi Mi 9 SE (SDM712), which reserves <0 18>, <26 6>:
without this change reading /sys/kernel/debug/gpio freezes the SoC;
with it the dump lists only GPIOs 18-25, and pinconf-groups shows the
reserved groups without configs.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Writing the pinctrl "pinmux-select" debugfs file calls .set_mux without
.request, so it can still mux a reserved group. pinctrl-msm has the same
gap; this patch leaves it alone.

 drivers/pinctrl/qcom/pinctrl-lpass-lpi.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index f693e5101a7b..de5bab0d28ec 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -171,7 +171,15 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 	return 0;
 }
 
+static int lpi_gpio_request(struct pinctrl_dev *pctldev, unsigned int offset)
+{
+	struct lpi_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
+
+	return gpiochip_line_is_valid(&pctrl->chip, offset) ? 0 : -EINVAL;
+}
+
 static const struct pinmux_ops lpi_gpio_pinmux_ops = {
+	.request		= lpi_gpio_request,
 	.get_functions_count	= lpi_gpio_get_functions_count,
 	.get_function_name	= lpi_gpio_get_function_name,
 	.get_function_groups	= lpi_gpio_get_function_groups,
@@ -189,6 +197,10 @@ static int lpi_config_get(struct pinctrl_dev *pctldev,
 	int pull;
 	int ret;
 
+	/* Reserved pins may be protected, reading them can hang the bus */
+	if (!gpiochip_line_is_valid(&state->chip, pin))
+		return -EINVAL;
+
 	ret = lpi_gpio_read(state, pin, LPI_GPIO_CFG_REG, &ctl_reg);
 	if (ret)
 		return ret;
@@ -466,6 +478,9 @@ static void lpi_gpio_dbg_show(struct seq_file *s, struct gpio_chip *chip)
 	unsigned int i;
 
 	for (i = 0; i < chip->ngpio; i++, gpio++) {
+		if (!gpiochip_line_is_valid(chip, i))
+			continue;
+
 		lpi_gpio_dbg_show_one(s, NULL, chip, i, gpio);
 		seq_puts(s, "\n");
 	}

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.53.0

