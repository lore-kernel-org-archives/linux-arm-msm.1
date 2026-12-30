Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627823;
	b=PEjXi7wViVnuWjt+Vli1BpML09qefDRtivf878x6nUPBBKfzALydaq4yjz3Jg2SUbUMQ
	 5hRJg1YudAdsg6siThfhgenXw4xDvhGxxWztMCfG44dgaDBQFbj/H+0ksyWtZeybKXbzQ
	 p+KYWxKcbyf6LIEz5Pr9y8BuVOjElnYqF4QdAycGf26yHfBV0Na6UJzgK1RuG0RahcxVM
	 OMI/IvJBlwib7GuZV6/VTI2VLefQVrq8LyaKThKe5KyKhYuTIQDcngPCBFUlhm4nQz/2Y
	 jX7AvIiNx1w1bKf9a1Y7CwCGFYbuqdSimCQ0XjzrerD3hZyfBPQiC4NRl/XQ191Qt0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fCn6KwSr8dvjiVJIciHlsFjNYV7svfmSMDmav0IHk7Q=;
	b=pbrpxYsv1k6X3Y4glUDXSNccZOiJBtNMcVPJOaLYALgwRfCm4EEBeM/SxV/Y5EaJQG+D
	 uiAHjRI+ZE6wlwmUXb6Bqkl9NIUpMhRtgVE9Zc799zvXaZzH4Yoy2DAwWqvBYk7IbWhrU
	 dwj1vzTvvVi+FWR45/sSYrkYr4qaHgK3aSG1uFyzoyyL8RbP+nS5joCbVsxIsKgRiKmSD
	 uwXkkrpWR7VtbNb7Gpye95azii7ORPXs5z7bgaju1kGsC3WaH3yHmA5rL9MGfDJRifUzB
	 h9B1TRAi6UNGTBqyAK8zz13FITMl4SbEIOe12P36wAODsEtyXO0vxlc8J29topbm/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4P0nZvN;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA62606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA62606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E4P0nZvN
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c598afac7ebso892737666b.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 02:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627821; x=1799232621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fCn6KwSr8dvjiVJIciHlsFjNYV7svfmSMDmav0IHk7Q=;
        b=E4P0nZvNSqA1U7LrrVwOGLvVVqY5ZiHdY2oo+l4UJOsaX4EKTBRtS3N8Ic+5xmDm+Q
         dKMRTy1W5LqBWwlJ6dt75qOTQmCo1eGMo+kFgXGxPRNYbH5cedYWcvTlftQwm/qOCMv9
         GtU/CLIz454kXqkZzTUmQ0Vcrtlt/N6ORv+lY2S/aWMsDd9UbdT3ISdjUJWarbJy/jBy
         FcFxbTyizLGRTVfQzr0o6g9ZDGkR8v/Mv4znjRnmnKD/DgrzAsyU/xdhPVDgQPnSE69n
         B5PduxTnC0carf9pT8z+r2nSdXFrB3RXJmhXDNVy5db07m5d8ItAocM3g0yez8+IYHWG
         Y46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627821; x=1799232621;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fCn6KwSr8dvjiVJIciHlsFjNYV7svfmSMDmav0IHk7Q=;
        b=wbvgz7npT29nCo73GnirOqHV0nXag9+5xm/fryd/S1fL2g0WiFwD7vz1LMgE2HWTUR
         x4zfqRnEB4Tw408tp1Clj2aKJbrteQitAKc7vzrKGXAfuf18X1rxfC3xNL1oLE/46RhI
         BswiDA12S3rYBNqZxdjUoyKN9C5nioCr0b2IAjcRc7DYAI92T8yV+lbm1qLlrEkpnJvo
         mT4/w9H5wUgn9ZCNqqf8PVmu25aEfIVehQVYt0PhH6rydOZdpDKZrm577Zp8y7ueFrVc
         fKOuglhGW8loLPtbJGwGMI9ooj7tUjRA+8GZejPwRXB1JvuQVuM+e02I2DA/1+If69Z8
         sqyw==
X-Forwarded-Encrypted: i=1; AL+hErEIon18jkyaZc7PYDwhNrtJLjsXnNUqCrjq2l7FqEsGzrS9V6Ig9lWlZpGiFTTyFHAnf5TSIk/cLjy3hVZk@vger.kernel.org
X-Gm-Message-State: AB4q+uHzOKC8cCQ808htJakWT1bXHbL4D1HjEqkHwGB802A+kg3WhGyZ
	PFg++eanrVoq96HogcdCUqc5ZTd+LNEKZpUbjVRSyjhxvEn3GSZZu7S8
X-Gm-Gg: AZFdTZesZmdcZ1B3zGRs5PfCSBHXqdEQ4zTkbwbjll5BXxugd7Oi5kCZF726mc4zm6z
	6xaprp197x6mGP6UhlxCOGXB2HXOycmnxEgbLdPWLSt3PmoCHAoAg53EZhQHI6toV57AromoGqy
	oIc5ClHeSiywvMW2kJSrhGMhyVM5Da9z+ZYdNSglfh33cBnYHZjsbPgvaOZLBBexZETwF7VycES
	nyl1Y2gVwUhedR0bNPtUlZiYRKL7oV3F5LlbPpA3z5vCAv2c/k9l+HbutwlCiMdDadeFgT6f6ed
	3iu+hCbSaofES0/EyOXZJHH3osqCKjdRQo7nNHvPse21wAit0KG6qwHXP12IgEhou2N3EfKYLgy
	yP5tv8D3540FCIyGtZ0Wv1jg2PMTMhoAEg/LKChWTSu/GNqVd8aYe4gBJgzMFmQLWwSomVDTlVK
	HZOrBd2T5T1+0R2Bxjcws94CnSDMN/Vz6xbfIkeOWc3v038pJarRCwLZU4g+1wjUdqpY5jF7W+x
	mlczmgZ9MvPAorayKntZeTcUDXnCc/hy4mIVDrGrv/05KUo0/Od9/h00mizs5/VMhJ7UsxXlY0n
	sNT8eSMnnR56ahKdNl9n2ZgmujLDNnjnYHzaGI1ZClDXXGwfEsmmGe39F8SmK7ApfvdcEw+Gnjx
	5u6ZdlQc=
X-Received: by 2002:a17:907:96a7:b0:c59:8e91:1044 with SMTP id a640c23a62f3a-c59ea937379mr1580453766b.38.1798627821327;
        Wed, 30 Dec 2026 02:50:21 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33absm948806966b.37.2026.12.30.02.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:21 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 4/6] usb: typec: qcom-pmic-typec: pdphy: fix the Hard Reset frame type
Date: Wed, 30 Dec 2026 15:49:58 +0500
Message-ID: <20261230120000.62001-5-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
References: <20261230120000.62001-1-vladislav.poplavskiy2004@gmail.com>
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

The driver selects Cable Reset (frame type 1) even when TCPM requests a
Hard Reset. On a Xiaomi Pad 6, an Apple 30 W adapter never cycled VBUS.
TCPM gave up after two attempts and the port stayed at 5 V.

Set TX_CONTROL_FRAME_TYPE_CABLE_RESET only for a Cable Reset. Leave the
field at zero for a Hard Reset.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 435e076..07eedf2 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -199,8 +199,8 @@ qcom_pmic_typec_pdphy_pd_transmit_signal(struct pmic_typec_pdphy *pmic_typec_pdp
 	else
 		val |= TX_CONTROL_RETRY_COUNT(3);
 
-	if (type == TCPC_TX_CABLE_RESET || type == TCPC_TX_HARD_RESET)
-		val |= TX_CONTROL_FRAME_TYPE(1);
+	if (type == TCPC_TX_CABLE_RESET)
+		val |= TX_CONTROL_FRAME_TYPE_CABLE_RESET;
 
 	ret = regmap_write(pmic_typec_pdphy->regmap,
 			   pmic_typec_pdphy->base + USB_PDPHY_TX_CONTROL_REG, val);
-- 
2.50.1
