Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884046;
	b=lNOC1kSL9Zk4LzTvrEfwjihX7K7ltdD9OzZuRwd7foCPoYwTc2crwwvQ0BAbgdmAICqH
	 ++9ZDxJajoLZi3LskDBZ9Jmr4r2NnKRlVevgaYXIT4kdf9xkJnpFOVC83wkE2tsf/yabm
	 FjRlmGqY9swUt3mQKArCVy6RyJiZRu53wIr+zW+Yq5LrBdZMGl8rVZUMf1uxiZmHk3/gO
	 2imaCB7YmHi00mzgZyS4FDu0tLK67q+RuzU8ZsZ7HunsxUqGdAoaW0YeFEcsxzzWaTWQc
	 buIHsIw3IBT8VjZ2Z5VxHuQ0wi2BbZ5/qE5wC8s2BRU5UGt4bIulhAOwsgGkXJEW/8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z9oFq5m4Sf+jgbyEuQxS12qQ16CYzT1vsxpvB6tN9r8=;
	b=CQDaPPu4vTMcADzMV0ZvjcmSI/pG5usFkKw9DFSLGYifXXWHn7ObklP4I0Mon91IGdVj
	 /JzjeCnzSsbIW65IsxmVn/qPCiexTcr6go81nr5LuFtP7JsS1twYXaf6+5tDCLaPI4U5+
	 s6U4iIbkFYKQNFt+qYtccvKQpbQskwY4wIVROh1PW9oLIT8zVxWbIl7+F8MlCp7t80fHD
	 U48Ixue8VFHZpEwCT1dmqhJ0Mflac22bPhrGFLHUUPDscMSJAjQX/gMlemCUGEVXBGHtR
	 rt5UGXQMhYpR1g9R0HryU+79qlwvaf+Gf0hIfxMZMLmwpSaBXSGGN8L99eDFJiPEajg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nstONax;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C55F5606A323
	for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C55F5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nstONax
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so316111eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 08:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795884045; x=1796488845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z9oFq5m4Sf+jgbyEuQxS12qQ16CYzT1vsxpvB6tN9r8=;
        b=0nstONaxJkdkuo2QMwX+1ogS3SYBuIyxpk6/EberBKChQFeyn/sYZqvkQplVM3AA83
         cxsB6Im3HRrKE8tASvNTo0Mtbaf4XLSkVzYRnFAVFdzzCm83For4MH1kYs0fPBoYT+Jd
         8J9AXggx3jl8oHa/HrgPaE7YoNcSysUl52ds3mpkEZNJ8dolnoNnoGF9OPgScB1gIKaT
         a+dzXfygxUidVqDoV42QOhVKbNLN1RKiGiONrdHkPnMwTV+/nFq7YprcDU7FAI42pXbZ
         Lj/N45UZFiYDHq+VLC0YXnFmhhqP2jgX7JtMyvuclOq56CGu7+wB1+ft3vb5NpF7Q+MD
         5OvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884045; x=1796488845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z9oFq5m4Sf+jgbyEuQxS12qQ16CYzT1vsxpvB6tN9r8=;
        b=gqG/hNHiFKPgxUvkC+r9FrAVCq/a7tX3KDIxzmKk+VhRAHxiQsuVNf98Y1x0ktcO0c
         18LIauRmzxS+S8kfFqNWKhl9v+5yAc32445uuG2RpiloCRYYWeXl7JM/YoBhvTiG42Z1
         2HKs95uiI5wPikW2edXfxi2rT3Am3Enf3ULq5L6P6eJsk60e/1f22/7M103tLAs6w8K8
         2m/SseL8F7vnhGct3EbndkLauQIuatvRbd+oi+VH2K7XOfOybwOqIcCPlWVvEvYwjGRO
         5M5LuenVW7RvhHeZW2N9uGv2x3TMwgJd/RpMhTzi3pU/ERoO6nOOTJyCHtdPTM4KOs1G
         PiTw==
X-Gm-Message-State: APuU4Z9kpNEHH0KoYyqbwD5EhXKUWCF0JmRHlR2LxNaQFQZEmFmG7xci
	qieZHV/wKxn1yGvxJd4ya90KGguV9FildBBUtPMs+nKF29jsH/1Iz29P
X-Gm-Gg: AZFdTZfo360sL4IsrRq7wWfjJyBuPMAnp8OoMqEjhpP3ocUgITkI0FlOvRXrx9fxjwq
	O6f5AylfgcAwD+NHBIeqaTjNxfKsn2LfPsU47zD9OQilP6Bh0P7Ah1BEctkzhE4ZNE+WYVT0/2D
	91j+CtjbTWYEygzRSsFcHzOWJQ0dWJKa/XW4tFIIaswsSuDPAFxayDs3FVM/VVW8Up/c/i3bJhX
	taGD14TliXkNyjJjJ4buUkrOxpTLeDXXC2GpnFIBUeMsoM5SDmanZ60+USQdYQzF0d9HNPVJKC5
	GBVFfDW8dGjcJTkQYUVApaCP1pQvyEzM44w+3X+fategsoYn7OTPgSEMNrqZXO36aW1XtIgRjGw
	nTiWRtZMpMcjmFLWw07KEmWGSycBAqIcUJ8Uc9koVE2i7CFa5nqnmb1C0zIwarU+yne3N3NH0C3
	6IBNqC7DGec4znvzFHKJjtVlfci4rQp/Ub4y1YBccRBF03YXd+rF/9+fbS3VUZCovhJ63WjxfQC
	yVU/WTYgQ8WFtfzGsqyvhFoRCGab6H0inPClVP9kr4JDYRGbhOVxiLxltZ1NqKHXjxneaTXRRi8
	1vcFi4cj4xu8cZ0Zh6omOb1AEcG0VJ9+cIBTQm4sxYQJtRU=
X-Received: by 2002:a05:7300:f483:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-385714160f6mr27004687eec.33.1795884044764;
        Sat, 28 Nov 2026 08:40:44 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm50903467eec.9.2026.11.28.08.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:40:44 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] regulator: qcom-labibb: use the platform device in dev_err_probe()
Date: Sat, 28 Nov 2026 23:40:39 +0700
Message-Id: <20261128164039.1831620-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

When the short-circuit interrupt cannot be found, the probe loop calls
dev_err_probe() with vreg->dev. vreg->dev is only set a few lines further
down, so at this point it is still NULL.

If of_irq_get_byname() returned -EPROBE_DEFER, dev_err_probe() passes the
device to device_set_deferred_probe_reason(), which calls
dev_driver_string() on it.

Pass the platform device, which probe already has in dev.

Fixes: 390af53e0411 ("regulator: qcom-labibb: Implement short-circuit and over-current IRQs")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/regulator/qcom-labibb-regulator.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/regulator/qcom-labibb-regulator.c b/drivers/regulator/qcom-labibb-regulator.c
index 8641e69b55c3..83fb6f70e3ed 100644
--- a/drivers/regulator/qcom-labibb-regulator.c
+++ b/drivers/regulator/qcom-labibb-regulator.c
@@ -821,7 +821,7 @@ static int qcom_labibb_regulator_probe(struct platform_device *pdev)
 				irq = -EINVAL;
 
 			of_node_put(reg_node);
-			return dev_err_probe(vreg->dev, irq,
+			return dev_err_probe(dev, irq,
 					     "Short-circuit irq not found.\n");
 		}
 		vreg->sc_irq = irq;
-- 
2.25.1

