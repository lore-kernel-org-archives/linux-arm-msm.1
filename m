Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074427;
	b=uUidHXtaw3moQAKarZ4fDl5Vj+Nu2KJHWm8JcgkXFGhsUeScPA1Qxz0rAW+OBc69xoXW
	 /pmpGNfl8KiHVwQF32SyqUBO2SaT3GxoMt5tCJST8Fdo1KeKR/g0kBQOjVU+nI//lwFeH
	 H75WIV2RCjkzAdVExtrh0NYWeXvg/kReHKuzwkrrqhsY/GWyKTHmEFZL+Umo5YE5FWP1s
	 dbXJWzuRT1brIpyn94MPCDtpkNqI77AMnJfHgYAa5clhyOccGzMnp2+phOJ1YtQ+gDOEl
	 pZQTAGykBkJ2Fpsis8zHDskkWiwNktFDLRTfFaVx5wGvZxTb3a93s+LDFZ7aJuDcNGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
	b=AJOP2dWbH7C6/mRpPceC0JP8gFC2fNjnW2kL2qL91Sbj+jL6oSv0i3H/YUPr/O/0C4ie
	 Cys25CWqWSlL/WpFgQ+1oVXcCFvB8oJcXMxgdZqxXYpAn3lT5oQLixpswloXuijI+WjHp
	 nrxaqAt2D0hir2FKdet4iXQpX1VCxqwlfT/+0ojZBguybdFcvMgYPlrJ+epCtEK4nNMIf
	 7GkVvUhrLxoaao9cqrfK1zYBD9fXGJwV8J0THZa2DVnzbkP7h+wGGStIhhZrxjKthXFp3
	 9OzNmpW2oEv6msXk4Gq9VLLJ1X2mEZzMG7pQQrM7oiUzfoO7Gc9XCPLpxZkxcgVr5Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpKH+0tC;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8795E606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 11:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8795E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XpKH+0tC
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1055482b3a.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 03:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074426; x=1797679226; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
        b=XpKH+0tCCR53szXsmGew/AhT+7Lsd/wrbk3MkXgg/Iq/JF6UiTgPZYZT2My2OwcMkv
         l0wf1BYgSI43ESeemE/nAEAIYo4fj9NOLTSmQ2VyPXxCE40FSsYyk6ss3l5LBUxVm/65
         P5OPl0RbqNCFk6MRuiVVdsLZhEWzRkb4+QiNnxTvRnpVs6/QYQ86f6jjRD8UP6wn9d5q
         4Z4/ndQT8DhWjn2oqu7epMC/DCBYAFrO1Qmp8gkNwfo3klO6n97A/4RIfqWziDB1FHnf
         wqSjBYxNRnihGn9FeBPQHPnYAXm23+U2j2HnDbYGJEHLlEBPPRh+JNIhI8mUC11VKrgH
         X+3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074426; x=1797679226;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
        b=Dpe2nwxE/8ieeUEzE3EKQwq4dMCSriWDKr6gkTPo40fjjtJX0IEXqPUlRKmqk0v/nP
         cLZ6/iQxledlf9iMPA7CLXD2a13i1htAjq6xmbEVrDhec7hGIePJQbpz3AXMxvHJeTDu
         +a2rfOOJR0K/GDD8ZJPsolaQl7a9S3hvFiiDGAxRrtKLDoCTrbugWBrMnp4I76aEWuuc
         F57md4pdTka3Q67EZrvb2v4wz671LDIT9rrk5jSsZuPI6AHazHYFGwT7w1C4Wq28MlQu
         FNj97kwts/auJ7GaBhQl6D5QIeT+0ZJslCn75Di/z0dYlSn1Qy+9ieG8Zur0PS5IflVC
         GtnA==
X-Forwarded-Encrypted: i=1; AL+hErGz/aLCuCj14FM0MYWc9ocjWJxSR4PS4k36iHY/pd/lWWqn1QHfh/0v2xZE8lze/qcGOoge6QTGT5Zw5fVk@vger.kernel.org
X-Gm-Message-State: AB4q+uF0jKhFbSxfd0BK27/2Z91+ov8n0C5G7i3StHjPOEAvCjJ4Comv
	sVPm83EiuXYoEvXgjjC1Ip+psxERzZ8RA8DLjClyrcBgReg7R5F/wV9G
X-Gm-Gg: AZFdTZeyB1d2IpjoGPwriBLFJ7tbxKtGtPHKs6WYKGZZQuVTfSnkR8Tzf//F6VQRFq1
	ZqYeTH0P9dO2GgHxJ4KELIdTyL9+Yv2dJMuVj8QBu0FeWrxcx97cZuNWdl++H+/qEmaLJ1ogbRA
	i7mcsEJxYDI+xZB7KnTec3V3xxm7eJJu/d9jDjkxHdnBOHa0KDTxwo0KFsYwO1Fst14ij4rz47o
	wz5F/rzWTNziqUtLVpMFK397royBNDeI1cTyngySHeBjz6olF1j/qa/HhL6noMCf+scRBFaLuRE
	owFgSEX1+86nT5OyWGWiv64PNpoEvRkkfy3lxqqTBWRZGuRcfqJ0CAI/oKSUxtOL/l8MZ5Cy7Hm
	p+EKnHutkJNrzKi4CH8vbst/kjln7W1HCO4Q0Y+gnMck9DeE6p70x8l/KTEghrrjj4xQNRg3GSc
	pq7heWsN53rGED1clMSvowWupwbb2IeIt57DNvnWJ9qN5MRjBN0jpIVL9W8RKxcY4ureUHrnL9D
	mi4SybWywaOuQVZM/yGSGPCiVssrXQx4NGwx06AjWoLfUh2sY0HeIkYboeVJ9JqscmlHv2GSi1e
	Z2iKhp9ktGDMxdqgBMq/GVld2KuU6Q+6uidYIKbhxoWG6wf39ng2qgd4nwqzu0Hm2+Dy5VcZLTq
	/AaHn
X-Received: by 2002:a17:90b:3ccf:b0:3ad:5c64:c7a0 with SMTP id 98e67ed59e1d1-3b8e9fe8967mr411756a91.38.1797074425910;
        Sat, 12 Dec 2026 03:20:25 -0800 (PST)
Received: from [127.0.0.1] ([178.95.1.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm8296528a91.8.2026.12.12.03.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:20:25 -0800 (PST)
Message-ID: <cc2eb0c8ead0dfcdc0738d05f618fa4cf3375b7c.1796989190.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Sat, 12 Dec 2026 16:19:30 +0500
Subject: [PATCH v2 2/4] usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as
 Hard Reset
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

qcom_pmic_typec_pdphy_pd_transmit_signal() selects frame type 1 for both
TCPC_TX_HARD_RESET and TCPC_TX_CABLE_RESET. Frame type 1 is Cable Reset
(TX_CONTROL_FRAME_TYPE_CABLE_RESET, defined but unused); Hard Reset is
frame type 0, which is also what the downstream qpnp-pdphy driver sends.

Every Hard Reset therefore went out as a Cable Reset, which a source
ignores: when SinkWaitCapTimer expired, the sink sent two "Hard Resets",
gave up on PD and stayed at 5V. With an Apple 30W adapter on a Xiaomi
Pad 6 (PM8150B) the adapter never cycled VBUS before this change (no
vbus-change interrupt) and does after it.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
index 435e076..35c30b2 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_pdphy.c
@@ -199,8 +199,9 @@ qcom_pmic_typec_pdphy_pd_transmit_signal(struct pmic_typec_pdphy *pmic_typec_pdp
 	else
 		val |= TX_CONTROL_RETRY_COUNT(3);
 
-	if (type == TCPC_TX_CABLE_RESET || type == TCPC_TX_HARD_RESET)
-		val |= TX_CONTROL_FRAME_TYPE(1);
+	/* Hard Reset is frame type 0 */
+	if (type == TCPC_TX_CABLE_RESET)
+		val |= TX_CONTROL_FRAME_TYPE_CABLE_RESET;
 
 	ret = regmap_write(pmic_typec_pdphy->regmap,
 			   pmic_typec_pdphy->base + USB_PDPHY_TX_CONTROL_REG, val);
-- 
2.56.1
