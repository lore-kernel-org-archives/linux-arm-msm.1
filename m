Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489899;
	b=oCG/QOzeCwuZLHlFAXeqYwQyId8W2AxthuwavfntUrJbMMCs64PVbT0E/JqloqhY7ZBk
	 zbP9UKNH4rPhy5CstPnIu6qngQ8yTbJxfYXpnYWnDW7b2zpohm7DTW18yoiRSJBMonCE7
	 j8bQ9rVCWwiharhO3e2yQ7Yhnf3oFN7/b8gPCcmSP2TRZf2Rc8VU2s/cJZAwxg3DUZVps
	 FWYsUxRXYmD7Ai3U8U7t9/6KuiRuUVGGv2IV1xzlHDG1i1DcFinHm5Oetc1TZb+ww/fBd
	 7DeYt3KVGl3EFHyiREMoOpIm6boj695JcNZUuxr/5xKJob8EFXAgWFbHlUgzCsvlpsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S/hGPnDzQFkKmA0OgQVeIWS+2kMFyJLEIhKfrHGWUWs=;
	b=eE6XztsYfEcMcQIbQdadZJcO7jeVQTRt7bk0Wkbedb3vgPUC1jsfLi5iT9AfBkh1whX/
	 iLUlSuXjec8UW/VSadWM8mdguK4/b8hzmMeHdCj/OpvcBmI9A+RU5YS7e8ZPZXa9biTMV
	 +HduXjvAwn+aDBNvqmxKs6bk7kYzuwI8POrgmWw06+8Il//EwGSgwJE2Ikn26iHM7TOUu
	 4SJn+MH1zcpJpTxyRnJgRJ9wYzKwHu6+qMjek7PwFNlmZSteni4DJprDZvMIytl+NX3Qt
	 k//Btv8hskIM0plFIKz5vlXyun+vpl4oKuX36CEd+XoGOniMFcof7dsvH7FqNSq7lPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CukpAE+f;
	arc=none smtp.remote-ip=209.85.219.42
Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2699D606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:44:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2699D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CukpAE+f
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9243be03094so2498756d6.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:44:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489897; x=1798094697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S/hGPnDzQFkKmA0OgQVeIWS+2kMFyJLEIhKfrHGWUWs=;
        b=CukpAE+fcXFAgZdF+wlT0Ahake6ljcBbXg7GOGfl5glpghNO/E5N3zzVwosqzV5QpE
         pqJZj1vT9sTs47grJ6cSXebIFXlnSxxZ0/5NwxZTUdLv2B5Gf76SJZqeuI/5hZVKJDno
         yIcKvtuHy95lpk/tlxFOonyDot8evmmhzAcirE4nTMkN4gvHzDt9vRgQrBiBGDM+ZWMq
         pRryk5J+tEF2P55Kg8xd9o+I+If0rtTG49na+HLni1PQB+SctuR2DsgweZH0kqzLt0RY
         OHyzpXjKxAmPDm1vG5taF9txY2/YjZshKIIzDXsRFHk7ri5H1p0h7nbojhULkKPN1RI7
         Caog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489897; x=1798094697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S/hGPnDzQFkKmA0OgQVeIWS+2kMFyJLEIhKfrHGWUWs=;
        b=KxTewPrDTskfAnkkIlJvP6UUSSpu9LFv8iLtJ+v51CJOlck9cG7XWaImVmPFtLnVJi
         mWR4QuNfLBVFGYpBeTUxTxQhMyvaEsUIYrwLiJIIWuECqtUGYmsOuC8KETiFjggCtEF/
         q9JSFGLLr5Sdq5J0MygjQBJQ+zEixkYY59r6BUfLNWt0MAkaCw8mQodnIwXh7nKC3N1F
         cvmil2A09Z8yb0HvTstEZS+6vrcwEotGNs6mZHMaauz11K4WMNljUpzFM0UUbwA5xZMD
         hJTjnbnpisLAZeMs+CXUdhOOhdE2xVqcXzt5zDerVcM2LAgDS/O0FZpTEu1dURSWYhtk
         82xA==
X-Forwarded-Encrypted: i=1; AL+hErFSyeqXOJ/xvz807gaAMErWRZyt6yiicimiR7+wGNaFhwRtvKo1utFGtbCFS3S9fbTxe/5575lK2zX8IsTZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ0WDiiAnCBQEC4iv+4zGpMhap6d9qOm105TlJch9FYgYIeatS
	BY8bvYMQpYulOI6A0IgQvTkwBbfstMWMeGHRjTXUyO6WSQCleTvUVoSj
X-Gm-Gg: AZFdTZckKcyomrtqKSwlU7Ep2YSVIoPN0Uie7Ak1Dmcl4hsPIz81HPUus37HgcI3iux
	DN1TvM9mkUe1A9BE81whgOf6pvCG5CYXvoc5pJIvq4Xjze5k56SLpWy5T9uBEiXBjyyR75Mu00o
	PHHON4IoS9BEq849cuVi1kiDkUxey2BMGhUHi9bAOUoKBA1fA0IYxhyOCQOd0D63pMfsLg9txo4
	ZLB92mwRccaMdC48oHThRXCYJLS1sJcBKBv5t1kixn/M6uHj0gS3AdEQaRdOZOEOHQMB5Ze96is
	TwcUipSdb3sD9BDJvzW9PWV543y1msrjmE79lK4UdN1aDlqkI0ecFoVl0cxpgt23K335hG4WRwg
	IcUe5o9b2P5SG4SarMFrOXrT+vLIf8fgBC4Y/tq0+8adGWE5qfISnjB7T2E87NkpDNl8evVW71h
	OruojQd1lI1JrIthXjgYsC+X++jgempLmqU5AciCdY5NzWVAqLH+Ffdl9+wX1kxsqrylxA4mBDN
	Z+7KSsZ3vw6BOwEJphk/WmdBZViwi5+0SweIazo19Urui81QwXOAS79zCYjj3jM+CnLoIBx35ko
	1xQUo36FrF3x50bAJSgrjeM8sPUvhZiSurskop6R8uP2KWkHt8zOY5u3zkeXUFhfL0BzbMOUALA
	DCWwfRz4=
X-Received: by 2002:a05:6214:4a8f:b0:923:e7a9:b412 with SMTP id 6a1803df08f44-924534d7d7dmr16893226d6.13.1797489897100;
        Wed, 16 Dec 2026 22:44:57 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa9f0sm37886476d6.20.2026.12.16.22.44.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:44:56 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v4 1/4] usb: typec: qcom-pmic-typec: keep the sink attached during Hard Reset
Date: Thu, 17 Dec 2026 11:44:38 +0500
Message-ID: <20261217064441.54496-2-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
References: <20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com>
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

After correcting the Hard Reset frame type on a Xiaomi Pad 6, I saw an
Apple 30 W adapter cycle VBUS 47 times in about 70 seconds.

When the adapter drops VBUS during a Hard Reset, the PM8150B clears
CC_ATTACHED. The driver then reports both CC pins open and TCPM resets
its Hard Reset retry counter on detach.

Set EXIT_SNK_BASED_ON_CC so the PM8150B checks CC for detach while
acting as a sink.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
index d433fc3..b6c3471 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port.c
@@ -672,6 +672,8 @@ static int qcom_pmic_typec_port_start(struct pmic_typec *tcpm,
 
 	/* Set CC threshold to 1.6 Volts | tPDdebounce = 10-20ms */
 	mask = SEL_SRC_UPPER_REF | USE_TPD_FOR_EXITING_ATTACHSRC;
+	/* Use CC for detach because VBUS drops during a Hard Reset. */
+	mask |= EXIT_SNK_BASED_ON_CC;
 	ret = regmap_update_bits(pmic_typec_port->regmap,
 				 pmic_typec_port->base + TYPEC_EXIT_STATE_CFG_REG,
 				 mask, mask);
