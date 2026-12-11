Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980033;
	b=z3mLhcHKUZZiRGeabTGCkMsLeKBtwkEplABQFN6uVUykWj2LXRhK34GXQ7e2PEUip4q1
	 06/cNMPppmFD7FZPbWeYAenDW+kdzlhdKNI7jjwxLETp5PowB1mFOtj/BWNX7zF1MX4fx
	 7jj7WtrQNHtpIWoV8yEEI67Zp7Rf9EmXZ8dFGc9otDKS24FuuAFHnzUEoD+ZqDtk4yoND
	 2oDb2PKtTDAQSHM8uXwihLc6Cbkyrb7EMXv39WJOCZP6Eeeprl/m6kSBrB3WZX7i4DzFS
	 8cRVJQkU6UKE2G1cU1m1glaCImuMj9JHWJkLjJsJzMzjnyaxnfShokhHgATzPi08JFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:In-Reply-To:References:From:Date:Subject:To:Cc;
	bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
	b=tn6xOkhmGDIkcj+8idTrC53wkbRaHFsrDnYM8h8YQBNpfttBDMU3h+PKaLoCE5bzgE/P
	 spigHfvRaefaNZltZNvw1XNY2nczVCoqq7+N8NVVsAFYLBrdnFWF0tDz8Kole2sWbSezA
	 TnngnwpnkbPNaV/twDZbRgHyBoE2c9FclyeUDfpzsI20LfvVbjlZB/6slwZQqMMBQt/3K
	 oN/6dcBAZK46ZAvxOtDb9iyamlBxUdDaGcA4ZzBCe2r0S5B0jEQsUDIUochd/r3y8ICPw
	 7KSkP2aOkZ0LSircpmMprh5RxHWoPuXAPCFoaV041PbeTruG7CDiQjiQkcRpH6/WlNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mq1Mb6s2;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7070A606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7070A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mq1Mb6s2
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c50aaad19fbso51965366b.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 01:07:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980032; x=1797584832; darn=vger.kernel.org;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
        b=mq1Mb6s2AgmKF74qVlToKOpm+x7j48Jr4bho/3wDbGyBLme70De3wlIist4MeqBN8g
         ZIzTbsVi9uqFjrHHF76yk/ORz6CEkuUjT3qBHL97WneuLt9Aumm59x0n6iMa7evPKz9q
         OzCNMF3dzSQE5n8g3i19Uh6r5BvFK0IgMROWToJRxtMHArw9PChqs1a7GQAZSovBtAwN
         2CVA6nUo8GuC5PHNcfXA7WZJedWuwxEDV2Zt/NXhRMXfuhh4Iw6rXagwlzUU7TxiEGx9
         YQUZ+amxvOFoyNGfwVqU04+1qT03hV2zCWty6Q2J1tdWwG+xA9muFg1YR2SEDfccGo1C
         kn2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980032; x=1797584832;
        h=cc:to:subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5yVCNmWFLhgvwkLQzQcEIz7zeDYYnboIZYr9TebFXg=;
        b=bWvxzFlrZxrLtCvDHA6n6azYB5k6y/KIFI5tWRm9FSUOmVQ1HPkdB9vshry5F9qRmt
         KoOo6oN80DmULX35CZ5llLyOhtpQH67QT75NeE2jvcQQAuZs8xy7zLdVGBwkL+c/vKiV
         ojUIXALdQFQTsZMpiF0aTPHOeax2BThGacELdbAqYHlANdK3GmDM/xga4xRc7rlrQnI4
         faAFfeWrW5W4yAd8hw0YmqQ2eyPfDjM7WCVV1ZitZrs8dWAELeNVhtCeIGKgRySEayFd
         Iu9lE65nKe6YZD5InDKLXGp18WEh3aNOtOh1FtP8C4F/sjEgKQul2rsc005DD99IwBZt
         fTEA==
X-Forwarded-Encrypted: i=1; AL+hErHq8D8ZwMlbXSgfflIG49zwWSPZ+O6kWyQ/rDMukjjrdIxmkFp3hvKYrz18CnV/PFzl46xeonA/rhiDQRQ1@vger.kernel.org
X-Gm-Message-State: AB4q+uE5wfujiwYQ6UALGzfZkv3pqbdrUootDV3ls11C4ybdw/968bF6
	dJiWMlJE78ugo1RqOA9Hhh7art1f+Xf/n47ZFXWv4uyBZnWkoDGjtaAoGM9r+FEv
X-Gm-Gg: AZFdTZeVEb9rzUHGCdZ/wqhK6EZFRylz9I8FWiqFEWRpZyP+tkTbTiRPkVeNhQhGoXj
	NDua3whaYKaZzMFcpLo9NqqgnBMYR99/pTlnosLoNbwgkVVTPTryL1NrImH3wJJ7CnKAqdm1T2V
	IpLnTfODX9HeN/0HOTcecL3LvoWudjt3ZW5TKVKfAnWqj4Aem1IqAiyvSGVYOE4sG+K9Mucgkva
	YPC/FlQidN9GZaCXiKanPv69qrf+PiHXwSpOjgX6YD9U+tIpC1XqJm5x95CXZhamaCrFUzyj10q
	0WgMSeZ2Y/hNOV9U7bz06UEyhyxc187C12+BTEN8kMF0VNkyLv8ldohuzwoswIZ69UVqpM++qj4
	SLdDWIdvmUAWcAQt7uosMz4nzHpPeheRBsaXA0++KKZ0lq5YEUqd6iRZNJ0rRJuuD5rs+teWu8I
	xaQYfUcuYUFeuunex/e1vxfqU5uMdjMQIB/+06oCy5bRVyVTuUMJhabrRwkk2aCjkvT8dojRUdG
	Tz8d3kDHUbXCJ8glsO6HXrR5Jc76WtDi5CfJIYkNXahePAiikj91f6OfiwW4j0h0xYoQ736aaa9
	5L+iodPrhPuV1Z+79DhCC7bNQ2ik05hAPd/n7meRITpNeOJmzzx/OEztYOOe
X-Received: by 2002:a17:907:d092:b0:c50:5545:b66f with SMTP id a640c23a62f3a-c55d11558e5mr128303966b.23.1796980031621;
        Fri, 11 Dec 2026 01:07:11 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bca720sm57803866b.78.2026.12.11.01.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:07:11 -0800 (PST)
Message-ID: <cc2eb0c8ead0dfcdc0738d05f618fa4cf3375b7c.1796979655.git.vladislav.poplavskiy2004@gmail.com>
In-Reply-To: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
References: <cover.1796979655.git.vladislav.poplavskiy2004@gmail.com>
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
Date: Fri, 11 Dec 2026 09:00:45 +0000
Subject: [PATCH 2/4] usb: typec: qcom-pmic-typec: pdphy: send Hard Reset as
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
