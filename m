Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797982085;
	b=5nSXdyWbBcZkRWrgHp2A65oD5G42BrGT2BUVTOQAMW/BAjCpEVgaHxmlLqgRRarQbOnJ
	 SUgF5WVxjI0r6OSnJRmX40Z1hBacY+SXl/8bykqoQb24jbWwlkEuH0Ge0d+HCKh1PuK9T
	 qULIiiyZf+jCepoKbid9X+86yKye3BEBhCDvZj6zVRKhAlrNRICO2n/RUNsowp2zrel8j
	 Cc0btR9WulhihdbVv28YXXYuFezrKglNB58h5oK+ycxKAKSM9uLt2cn9U/X7lBc4zRZWk
	 aHoAM0Jeq6ScRBPaYKubhM6qlc2/jJNeSpffxV23NDLr9ycVwk70WdAd2LAc9yUmsog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797982085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CTp2OAdX34miBgmDQifw1UZu/cVOAlkGPymFHhTUuc8=;
	b=uE04kDKc+E1idyKHdWVntWpqJ4kJQg9kL/6Lt8pAiX5qXkFQu4P9MAZc40QHiUCjdzPL
	 rJnHokxjtwxmoo0SyPtq2uUOfiU1e370E+pZZHcquFLhmJWCyyBsJp963Tw/dE3El7taE
	 +0Zc4573KyFnz/KsY4cEHOpkeuZSNjCSYcXqhNINaqweCZ4t6PwiX7ucOjamV4RN4GERx
	 9TBGR3yUj9XGxm9JH4QMbfEHUOLV5hESj+4RBJ/d6tqzJf5PSJMJrWQzbTV+9y4X+fsBI
	 v0QYfqV5kz+djWUKBuIeDfzZGsgg3ZlBAjA+Ou9FtPZOjWyRYM6IoOSbTuUin3xzgLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NL8T+VLi;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 512BB606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 23:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 512BB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NL8T+VLi
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3af959b569aso1080381fa.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 15:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797982082; x=1798586882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CTp2OAdX34miBgmDQifw1UZu/cVOAlkGPymFHhTUuc8=;
        b=NL8T+VLityoZ9YuInUFgs2ZFa3CMbXJ9SWTtbts2kZ7qDXd+SGq7X2f8UywNqsSl7a
         Oc+UhxBe/4ZQQEtw9kpkzaKaLolUV+qOmkLMSBgZVEU3yu03u8s19sx5cMwUOkDWE1kj
         ljg7WY45JMiUlDgCvJ0/0E3W+GibWlGlvHU6SMXqfDBfV1HIFKjM1puU7p5OA0lXe19h
         jZvNMtZ8Qut+WxvEqc0bEDFqqIwGdvRk4oerWlYVALMAgOwvutI7ql1T8gLcgfZo9RCG
         3cD3s83BgCKL4vBEplt/lTKDC04C2HfABYh8ra1ma6I7HfIuKMIqLBlR3Yrel+GysuUr
         SD7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797982082; x=1798586882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CTp2OAdX34miBgmDQifw1UZu/cVOAlkGPymFHhTUuc8=;
        b=2Cwv+P//jQtAE6lFeRJCgNtLG9x+AKDJpFZ8OHyvwRMCjpkD242MI7tE9/bfqpLALA
         P3zPkIL5MGhbMVcX8CAT0BNoA09FIoGjG4wYrwgAKwHTKGNlSd9W3YGXybbwDwAV78tg
         /xKBKyqO5VikOGBvI6Uq/GFG51LDsnQBcQQGXlMypPAqr283TxcTJrGNgZcVaClbZurB
         WRzO+hjdEPR4bT2T1zMvtpu4tZv3j9R80upjyiE4qZy8ccuJrbFBYEXj+I/lwmNbmgMT
         mjMSbg3vHr0C2KrlCOTCxltAsr7+zyIw11PbGqSfarpXX8WcOqwm1dJk/CPp+P8Nbajo
         it+A==
X-Forwarded-Encrypted: i=1; AL+hErHTlNyzF1634epkSjYvVhiGNGNWP7qLmT9zr2DH0Kf+LUMo3HuWzr0BbJdzq5BIJMxIt8KfGFPMxUEACGyF@vger.kernel.org
X-Gm-Message-State: AB4q+uHIjPMqEcJk13rnkW/PvSrPZJcAbG/vFqrbkE4OoyvTG1sk4u7P
	uKc9xAU2d4pOnFMhlFGyMZLTdgqw0meguGnhGCW0GxRBM2MRLxr3gMQ5UlL7MtHeZZE=
X-Gm-Gg: AZFdTZer4uQu/yX9p6jehRnK34ekBwk6w0kdsCHWe/8iiyQHB7flkwed14S5uhzjBpY
	T10st1X/ao+GNoevyd4GQhhv0/fZ3cSKIIdDSepHKwe3l5jQaE9vD8400HKkY9V0Rd+zzJ5Sms9
	lhhg0V89hcNYZObZrugzaRcpgBaRcoOIY6KhOVM2y3l/ahZOzBQTcczGSfDpNH5N64+/0cXke57
	vS+uAqVtfe3kjYAZwdK2MF4nSnxx2mg7u3AJqq1xODaZH/fDreM/IuvqAwsuM82RntBj0fLdddi
	6IFWsepd7I3i103MHJaBYJK9tymvz7WLElSLnR3bRa8+5ztJkl31NlTyr27Grq57ALcDnr2peYS
	d3bkZwk5jZ2efYfnsdZFygbaxXQc9IkYX7F0ALPrSrXX2QJDO8VTtMxrWSvaasATBSN9c7I75/x
	7N6eASh6Tfv34QzJOGeFcQawZOVUJjJ7/6CYejXgEKplryZWKBFE1BU9UANu49V8v6KwVE78pUt
	MWkEMWneNxM2o1d4qIZQvo26ufRROvg5GFv4MwgNrgEYUvcoYNq2fMyWBlnCtji3y/EZHmCF3Qd
	oE1P1xbuLJuyYy2e2Ywn3ZGJNxYuBUp7cIiUBUusio/X0JidcbNPucbnTIioSKefXtgP909pofD
	l4UHrowbUAlof/Gg=
X-Received: by 2002:ac2:4ac1:0:b0:5c5:85b8:2e19 with SMTP id 2adb3069b0e04-5c5a3aec918mr826785e87.2.1797982082353;
        Tue, 22 Dec 2026 15:28:02 -0800 (PST)
Received: from thyme (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2e063ad04sm4917691fa.36.2026.12.22.15.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:28:01 -0800 (PST)
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH 2/2] media: qcom: camss: Use dev_err_probe() on sub-device initialization
Date: Wed, 23 Dec 2026 01:27:51 +0200
Message-ID: <20261222232751.2767897-1-vladimir.zapolskiy@linaro.org>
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

Initialization of CAMSS sub-devices may be deferred, for instance, CSIPHY
sub-device initialization returns -EPROBE_DEFER if CAMSS is probed before
the CSI-2 PHY driver, logging a misleading error message:

  csiphy 0 init fail

Use dev_err_probe() in camss_init_subdevices() to avoid logging an error
on probe deferral, and unify the error messages across all sub-devices.

Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
---
 drivers/media/platform/qcom/camss/camss.c | 44 +++++++++--------------
 1 file changed, 17 insertions(+), 27 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 189f4bada15a..e3fb4d1a645c 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -5416,23 +5416,20 @@ static int camss_init_subdevices(struct camss *camss)
 							    res->csiphy_res[i].csiphy.id);
 		}
 
-		if (ret < 0) {
-			dev_err(camss->dev, "csiphy %d init fail\n",
-				res->csiphy_res ? res->csiphy_res[i].csiphy.id : i);
-			return ret;
-		}
+		if (ret < 0)
+			return dev_err_probe(camss->dev, ret,
+					     "Failed to init csiphy%d sub-device\n",
+					     res->csiphy_res ? res->csiphy_res[i].csiphy.id : i);
 	}
 
 	if (camss->tpg) {
 		for (i = 0; i < camss->res->tpg_num; i++) {
 			ret = msm_tpg_subdev_init(camss, &camss->tpg[i],
 						  &res->tpg_res[i], i);
-			if (ret < 0) {
-				dev_err(camss->dev,
-					"Failed to init tpg%d sub-device: %d\n",
-					i, ret);
-				return ret;
-			}
+			if (ret < 0)
+				return dev_err_probe(camss->dev, ret,
+						     "Failed to init tpg%d sub-device\n",
+						     i);
 		}
 	}
 
@@ -5440,11 +5437,9 @@ static int camss_init_subdevices(struct camss *camss)
 	for (i = 0; i < camss->res->vfe_num; i++) {
 		ret = msm_vfe_subdev_init(camss, &camss->vfe[i],
 					  &res->vfe_res[i], i);
-		if (ret < 0) {
-			dev_err(camss->dev,
-				"Fail to init vfe%d sub-device: %d\n", i, ret);
-			return ret;
-		}
+		if (ret < 0)
+			return dev_err_probe(camss->dev, ret,
+					     "Failed to init vfe%d sub-device\n", i);
 	}
 
 	/* Get optional CSID wrapper regs shared between CSID devices */
@@ -5472,20 +5467,15 @@ static int camss_init_subdevices(struct camss *camss)
 		ret = msm_csid_subdev_init(camss, &camss->csid[i],
 					   &res->csid_res[i],
 					   res->csid_res[i].csid.id);
-		if (ret < 0) {
-			dev_err(camss->dev,
-				"Failed to init csid%d sub-device: %d\n",
-				i, ret);
-			return ret;
-		}
+		if (ret < 0)
+			return dev_err_probe(camss->dev, ret,
+					     "Failed to init csid%d sub-device\n", i);
 	}
 
 	ret = msm_ispif_subdev_init(camss, res->ispif_res);
-	if (ret < 0) {
-		dev_err(camss->dev, "Failed to init ispif sub-device: %d\n",
-		ret);
-		return ret;
-	}
+	if (ret < 0)
+		return dev_err_probe(camss->dev, ret,
+				     "Failed to init ispif sub-device\n");
 
 	return 0;
 }
-- 
2.51.0

