Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690272;
	b=XKWeX+vZrIaawajDyYGrAfQenLXhrOscBKevDgffZhkVr03nER0P89aK7A8zZmS1ifz1
	 /QR7HoOw/Uh+7fy8vPc6RTOY8VtoMPh5ujtAgPAdnppxgQXuTYQ3fj6U+e/zQFsC2fc4v
	 3clSQ05zpp+6cgB57GKhQZw0SpwuolGj76vZkzEwqetC6i5eTBVuG+1KL+vmMSqR0NkSB
	 Y2pN5dLWYPj6DQtCSAGtQbkz1s+26lLBvdydwM3TbmKTHe7zbmorHoizFiGw3itFOoJxx
	 pU10bFaVSECEX9ofi7Fmrk04IqQFA0Ou9UZYHDhI2P197R5le8abxD2tjU+8qzOBIvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Sfazze4bewQeHa9PHjjLEkpdzx1UGDVZ+BYQqfm9Rw=;
	b=Zpiy9hOlsJIXzRyeFPppntpdphGO3XDAzdsWRlMsF4XAeeH+8s+RSAn4l27QORSNcPm2
	 UCpTyJ1wznnpEFBG3RCvnHbzCZN3vitpf/qqOIbAC+HCTf66wrs663myzlqMc+/UxU4lJ
	 7EhIemTdjwiG6o+evyBV6Suk1muPdypofZlY5a1pa7Mu3N7XJhWrhHKPbkjamHnKwFDsR
	 zYKhUlFV4QbrsJU7OophOq/bM7AjKFrl6Z3c4C71TKuIcBXaOfZmyqoq9q4qdnz6rSBLg
	 HNeZK696NrC2xsNHCVJ91ZE8/5LbylJxs76iahR+VmSWL0TQlKs6J2LYzwRfJfkZMpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSBddSYU;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36154606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 00:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36154606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSBddSYU
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so2413456a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 16:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690271; x=1797295071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Sfazze4bewQeHa9PHjjLEkpdzx1UGDVZ+BYQqfm9Rw=;
        b=QSBddSYU//oQNKWbXVoiI498fc7j9l9u9Mx2y0BjiW8MhQvTeOT2lOo9mzx9raGuyd
         Av0LTzBHXxlelLxBmW3u7cGiFgLKtSJe6r+P9aodA6jxMXsc8fYuU79DAaAVeapu6e5A
         M1WU1nrgV1lHA1H3svhR917olpdEXvqwoJXIYAKgnvUXBGe86hYHayGCtMM5MjZ4q12O
         aqmr2kHmLvhA7FgOnyLrKNu10zLku/8lP43wTHY9s7dD0r+tn/6uC5DDqs58HVlvYi5z
         RoznvrlShsJQGNOtuCTwbXiEor7fkDy6F4DPTL+NQPAUCbv+2IyFY298y3ueiLAxtafI
         OATA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690271; x=1797295071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Sfazze4bewQeHa9PHjjLEkpdzx1UGDVZ+BYQqfm9Rw=;
        b=H12AfhaMdSFRReZaobpTOYS3RnJxsQUP2l7syO2zY8ZtgclFu3XXQjD/cDvGf/4/uU
         4gZc6dwhGmu9mPGqtBSIzrxiq9Xyz1nsO5UY+G9rZoUF/7y59mQVKuq1ouWO2vYlNH1g
         m4p9SL/XMBknBcJb/9lidYQQJxglX6HktBFYvkITSuustUk3Y/MH+g1Eu8V7/4QKFe0L
         SXHxuT5ou9wX9St+V6OpIj0q9szeuj4EpaWXrHIepLieWwat1uPf5rSihMuRmCVFh0JV
         x7D+jffsHEHJg1he6SiXezUmFjPV8hdHz5+GPHKpkYfATXZPFdefM6zN1XuOcr69iidn
         x2Ag==
X-Forwarded-Encrypted: i=1; AL+hErEHJl9CbsbXt/D+l+C5Zyui+BvRJC/x6MqFDWPlOmLTJgIQADxiqyfptz/7WLIle5II921Az95zhZlBa1dn@vger.kernel.org
X-Gm-Message-State: AB4q+uG2MnszUb7KWR+AasSIe1UXfKGvuHCtf+O5s8bfD1yFnkejCPvs
	vou28Yhkq9dUI4KRHw0u/QI8KUKdP9mNVFa9pl0z/W82UHX+dr9j77dr
X-Gm-Gg: AZFdTZd/O0Si5dT5Cm7x1bTLUUkyarO/EyaefRsSkSuJEbp8gtFCSwtk8Zzoxk44w+K
	U3isVMujn30pa4KW8h1hmf0Nk6CkQFgTZrK8sVq635ZfnFW1WxrjtVay/e2OJM6LovRHHcAwnHo
	DUc/wp97vv5Z7naSCgi2pIatwSjI3z28NMepJD3VlSWY2m9EGszIdVwWjI2yeqX9GBHKxbfNP6O
	jk62pNZDpJYaqxuzjc4AbMxTzTLlvObL4HDCTZA2grRkKuu8jdm8Gyf4Mhp2PvzudQ+CWtLq3S5
	XluxW08XLokVXEqDhsJCSnoY1r8rzw4aE5oQNRRn0ukCKzKznDdgx9ELNELI9qTmaUllxVtzjIA
	/CyWbX4p2gYwsfAg+6nstgsLQw0DtLI50cvRZp1bqBJ8kruyTaArmEJDYoyZL8QbyXFm3ceCYVa
	IxVc57itQFcipAijabh9qAMwEQft0aFpIsDHlEn2t+T9luoFoXAOPwNvXZR0XD9gtOvarJgNxmC
	fxxYJJrwQgbaOx7roTe6j06AiWUxW9weOU1vQUApZbiXomKcAaR5H9wQtH6w/roSEpC8aUD4L82
	MwaMRABYlukOYJMZcSiNOO0cVvboXl9BSzQElR62dRfTAsa+2zfujV35UnE2t1S8X4LeRQ==
X-Received: by 2002:a17:90b:2f0d:b0:3ac:3588:b548 with SMTP id 98e67ed59e1d1-3b5e0653882mr10867229a91.13.1796690271521;
        Mon, 07 Dec 2026 16:37:51 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e402ca3679sm66583b3a.30.2026.12.07.16.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:37:51 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] regulator: qcom_spmi: Initialise OCP work before requesting its IRQ
Date: Tue,  8 Dec 2026 08:37:12 +0800
Message-ID: <20261208003712.568282-1-ericyunlinchiang@gmail.com>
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

The OCP interrupt handler queues ocp_work, but the IRQ is requested
before the work is initialised. An interrupt in between queues an
uninitialised work. On detach it is the other way round: devres
releases in reverse order, so the work is cancelled while the IRQ is
still live, and a late interrupt can queue the work again to run after
vreg has been freed.

Initialise the work before requesting the IRQ.

Fixes: e92a4047419c ("regulator: Add QCOM SPMI regulator driver")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
Found while proposing a devm-helpers change; Hans de Goede pointed out
that setting up the source before the work is a driver bug and asked
for the drivers to be fixed [1].

Tested: built with allmodconfig W=1 for x86_64 and ARM, no new
warnings. Not tested on hardware; I do not have a board with this PMIC.

[1] https://lore.kernel.org/r/7c433036-fb74-4428-974d-fe8ae3e7de8e@kernel.org

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/regulator/qcom_spmi-regulator.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/regulator/qcom_spmi-regulator.c b/drivers/regulator/qcom_spmi-regulator.c
index 5624a93f0..1bc40f3f2 100644
--- a/drivers/regulator/qcom_spmi-regulator.c
+++ b/drivers/regulator/qcom_spmi-regulator.c
@@ -2006,6 +2006,11 @@ static int spmi_regulator_of_parse(struct device_node *node,
 		vreg->ocp_irq = 0;
 
 	if (vreg->ocp_irq) {
+		ret = devm_delayed_work_autocancel(dev, &vreg->ocp_work,
+						   spmi_regulator_vs_ocp_work);
+		if (ret)
+			return ret;
+
 		ret = devm_request_irq(dev, vreg->ocp_irq,
 			spmi_regulator_vs_ocp_isr, IRQF_TRIGGER_RISING, "ocp",
 			vreg);
@@ -2014,11 +2019,6 @@ static int spmi_regulator_of_parse(struct device_node *node,
 				vreg->ocp_irq, ret);
 			return ret;
 		}
-
-		ret = devm_delayed_work_autocancel(dev, &vreg->ocp_work,
-						   spmi_regulator_vs_ocp_work);
-		if (ret)
-			return ret;
 	}
 
 	return 0;

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.53.0

