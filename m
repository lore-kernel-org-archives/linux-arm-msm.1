Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845736;
	b=3IqL5mZyjjf44qjDaqdO2Lk0OXHHrL4PemDJoQtCMNuGsTtUS/5gVA2iGYRxsOG/02+B
	 fvAesbZcn3zYkPewHRlNT/F4w9WJ6YKMzoa/feDVwd3kxRtaCEKrEoRa3ynYrFAmNQGTb
	 6jfZ2dJkuUXRd2ZbUHyn193IGlQwhxxIkB8Os9hymOWb+5Ij/AA9dmkQYqAleonpDeexK
	 IEKVkiYlvJ+MqazjjdmExzCn33zB09X8dA1pX6n/VXNR16CtfL0x+R0CH0LuzShagwG/O
	 fW61h7OjGGSd/bQJ/hykRqgo+GPI4UdOmnA+eUFtiOMuahrybSr63KYGlaAKQT6cSnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
	b=pB4o3GtfwT+oDQ/C0c69/xD5SOyUvEcd3Cz+LDX49a0bHNmBT2KPDXI+u/oL5hIT0nkA
	 hrOmitgFo0TJMzqgwEAGnawV4sxuF6sRPcCkIr+fzU9bAZxmsdB+OtD6ZysB46cTVm+45
	 0JZitdr9Z0n711OHEI0C62f4u/38TTnLbm2tAvb9fyb2SckiXdvWVXAAXGS3RYHFN/rVn
	 uYS8+NZdaydtjHNt4zSBSSV6Mw5VSv288juTuppSA7zdUCaZuMJruw+HXxqZ+mYZJrIfE
	 h3yUr2PFNG1fsqFq9VjAOQkbfv7lPpc8qCorICnWVHPIgnOkThcnj12eYU4xQWYFJ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO3tTyw1;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8411F606A6AC
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8411F606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UO3tTyw1
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3c052d47e9aso6923691fa.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845735; x=1798450535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=UO3tTyw18fU5nkWJIZtmh+QpZ3DGTpENnD04uC6aWVHkC17VEI7+vhjx/NyxbHYIk7
         j7zPHY3ST+P+Sqsx5prJ6RrF+dCA0WK8/Bnpz8AqKljGxL3xryOSUITGxaHkFkNdIij6
         4qM60L1uglvcFvPsptsdh65LwiB4vtOCzThhp6Lm7wpyBS2RiOyNg/i+5GDShH5VvsaC
         srr7Ntd68hIkNX2jYEddq1ns7gFJlkoag3hWnWF8z801HCF/f6AyJltuyc8PnfmiJJFI
         pVlcJk5068U6++PowKW3tsx22CZb+Sx+7iXjYWikEkuwajJKuqEHVsmGqXRieEcBEIaf
         QDVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845735; x=1798450535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zZA53MtPEHcj3o6BloZm+5UI+OkSwpXbe+4F2MKXQP4=;
        b=KLNlfz/HSKywFGGr1vWWFfA4gQx3qtX90p2exIw26bdFLgAPvyjpfHgQH8X3HG/O0w
         z1rGky30QTHBdfCqR2f6vXuuXNAx7wkb7FsNORD8BHYGcxKDwCVJ9nKDcLYatw/YNMX6
         CO1amcLOTbGH1/QN8989lZjnUhTQ06iGvMqhh2Cjp7gWc3BaBNGHYbCvTIz57LE7JCEI
         Voh5G3L7DGOjXYxGHGjF9Nfzjl19sw8J3E1xmyB9X/0Uc+eDXbtBBsOE3hk4QP4ewOsw
         jPU33jsJdEz1wIKMJN5HmJyRVdWfZD2uTbkw4iSLkKsjX0eRr9kA6t2GZfZFlgYcgZ7R
         tN3A==
X-Forwarded-Encrypted: i=1; AL+hErF5ZdBXWXhmzWZEfpWPE+QwtI8akGXc92d6EX+u+Mz8vWxsLBFey9+Jdct8dbwHBaWykdYusN6U7pugZ6cZ@vger.kernel.org
X-Gm-Message-State: AB4q+uFGxf6YQZAUky4aiI6epPtTAyI37pp2vyrt+Qbn6ukhE8Ay36Hq
	N2ClA8D2jtdVs4X4M1nZfJwJKjI1/RAR449AbVYbj35DvBvHP7N8YUxG
X-Gm-Gg: AZFdTZdyHwMn41GSOCyudkHfLUoqN6P+yA/3tcLSf3vQdupEH0D32vIp7FK3mwNq2vg
	uOIxhhIXz8w4Q+0OVHNInQDR+k/wv57GrF4u6sLbQPO8P1u1lPswE6PfXD+aSqodAJjj0Wej28S
	WnG6Rhm3ro7gbPoOS7m7+T4QVsNRqK1R9ZHAR/Hg4YKQ/wc9WC+hUPoiko7RGpS/QhlsdPUmlvS
	SUhZr8zwuBm9ilbuG7mDF16flcfwUJ7TqYiZLkHJs3vRcGo5TKTLuNUpYzAo4TZJsZ9e3NaUFaa
	aEq6RFnF3vW2DEJ7SQxsLI/7ffa1tKlpx2QTK3jSp8d+sX0rtVIgWNqdx1tdPqlHOaqP12HdmG+
	0koTJehuDAkGkv+Uc0DYkhxc88fBi/FuqMPkcjTj0BTdOh5JA0CaARm5W4Iwq5PmuG5Prw+pizK
	z2wdlngRqvod1dp1/e+9CMTXOrZIvCDTm3JZwF0qlrnqj8zZ82kstbWwoq3ROQzHIoyLDxCMWN6
	27S3kTpKgufhXGtaWZXlFdkpwiyxnFK9vJ4FO/AQlfGzlOKBNnQFEh/i9vMwPgHJZaJYp005BmZ
	bDaC3tz3uBEYtzf5EOc1IYWZnXORB4MYLrCxy4+aE4Aw7Xd8/l4CVpHADRpedjnb821etQqUKzf
	HOSh2TIqPyO3SdfmVBFCTaRcrPJAUqdbFLF7gOQJiGG9jwkb38viRvHKh8aCCy1iOE9+TDCpKL7
	HPHFxVqIMKn2EbkfkTRRQll+AWcfaf+6Bh56gXE/K6wK+6KMCgpg6n
X-Received: by 2002:a05:651c:a336:b0:3ae:7d51:5e5a with SMTP id 38308e7fff4ca-3be7e60ce34mr15145491fa.26.1797845734401;
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:34 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH 3/3] usb: typec: qcom: gen1: Use the 20 ms hardware tCCDebounce
Date: Mon, 21 Dec 2026 11:35:20 +0200
Message-ID: <20261221093520.3310571-3-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221093520.3310571-1-gabin278@gmail.com>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
 <20261221093520.3310571-1-gabin278@gmail.com>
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

The gen1 Type-C block reports an attach after 120 ms of stable CC by
default. In TryWait.SRC TCPM waits only tDRPTry (100 ms) for Rd, so a
sink is reported too late and TCPM goes back to toggling instead of
attaching.

TCPM debounces CC itself. Select the 20 ms hardware debounce, which
the downstream driver uses during power role swaps.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
Tested on top of RFC 06/12 on the Xiaomi Mi 9 SE (PM660), connector
with power-role "dual" and try-power-role "sink", with a bus-powered
USB-C hub (Rd only). Attach report to VBUS on:

  06/12 + 1/3          1.0 s   TryWait.SRC times out, second toggle
  + 3/3 only           0.95 s  PMIC leaves DFP mode in TryWait.SRC
  + 2/3 only           0.63 s  attach reported after tDRPTry
  + 2/3 and 3/3        0.54 s  hub reported 41 ms into TryWait.SRC

Charger hand-over behind the hub and a PC port (sink) work as before.
Not tested with a dual-role partner.

 .../usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 9f473175b100..8c722ae9a406 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -76,6 +76,9 @@
 #define TM_IO_DTEST4_SEL				0xe9
 #define PBS_CRUDE_SENSOR_ENABLE				0xa5
 
+#define MISC_CFG_REG					0x52
+#define  TCC_DEBOUNCE_20MS				BIT(5)
+
 /* Interrupt numbers */
 #define PMIC_TYPEC_CHANGE_IRQ				0x0
 
@@ -515,6 +518,16 @@ static int gen1_typec_port_start(struct pmic_typec *tcpm,
 	if (ret)
 		return ret;
 
+	/*
+	 * TCPM debounces CC itself. With the default 120 ms hardware
+	 * tCCDebounce, an attach in TryWait.SRC is reported after tDRPTry.
+	 */
+	ret = regmap_update_bits(port->regmap, port->base +
+				 MISC_BASE_OFFSET + MISC_CFG_REG,
+				 TCC_DEBOUNCE_20MS, TCC_DEBOUNCE_20MS);
+	if (ret)
+		return ret;
+
 	/*
 	 * GEN1 exposes a single aggregate type-c-change interrupt, the
 	 * handler re-reads TYPEC_STATUS_4 to find out what changed.
-- 
2.53.0

