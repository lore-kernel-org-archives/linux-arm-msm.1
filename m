Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627827;
	b=i+vsT8143Y+tcM1EYqAAoyC19WNHF9fSFJlV5oEvIWunhTdVa4Zk7G6mOvo+zIPB3VaS
	 +FyR1yEA7oZvlmVZufn523PtYorz5lm6fGW+uqJhX8ea5r4fxDd8vR0FxzqKnBFcC4Rsj
	 yh9+fdvGKsVDVBCEmmnRHbgRY+PRdQh6nelp+870tob5/ReWbhhgAttGTSFbx7dJ6iFxI
	 vtRhsn8fm2iAZYv3D90crtsdeKgLbTkI0jrgQjz/Bcj8pKfz64EtMYj8dEYEulSjuKyVd
	 mpowOKh4yXZVoqPDYVo5zmC+pGOi7wuvaGxnmmZsoz66ZZcYGsmtjT9dChdHMcXHcIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=immCZRF7qt6ax1s9GahUunEDn3TNG/lmHkzOsF11Pwg=;
	b=I9dgAzypNnwWh1mdzM9quRmaWVuAggwRhJx6JGNGOCbkjIvPHiwbIAOkCcfCemmw/5P1
	 PXpekWt+Ak9XtizOg2VqWBDYg0LrsiOhQiRgmTG/Ee3PEmCFOHCFqLvm6+GbNN4CHkXY2
	 izv/RsiB9U2ThxsHKtbtxrWL9qKkrVmdu/8UraJIAxCNNziiESYWYfCizac1OQGhaoxFR
	 rXkC/P2fZfehBAg0lfHBNdhkf7uGFbIVVpRTf9Thh/57OmSwobCaKExgtw8XLHXL2YccR
	 4cbEsCJ/THLtjrOzhlcOSVPCLOyNRL90MgO+3Ag5SQ20vtcGUP9wBUEK30DdJlShEbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhqZHMBE;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 289F7606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:50:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 289F7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhqZHMBE
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7729229a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 02:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627825; x=1799232625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=immCZRF7qt6ax1s9GahUunEDn3TNG/lmHkzOsF11Pwg=;
        b=KhqZHMBEsni9JpjJ1AznMAxNiYqi+dK6N//jfPjkaprZwH1awp6FB2H7K5FFiuVQ6i
         wRspOkQl2WNSo2qqVn4aSn/MBgx6Tv+Qq3XPEoYxXJYZ7t8H0cMqcGUvm9mKD6i31JME
         sPJvyuV1qBbbTiQQqjvI1erejwaiMy2iDn+CiAEbnmxkplPfVv1zE46bfUkYaH0XKrhv
         GHKl+NoaEK3+03G13MoTlelYuogoBQe9czmYYlfayjLAkeDDwwnQr1HXt2oBkLfQDMza
         gyzXn8vFrdNUqGQpk44Zo5JNzAXEMQeP/2/P4l0xYIsfnZmVxJt1ywHV0DB84o7Ljh58
         QEoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627825; x=1799232625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=immCZRF7qt6ax1s9GahUunEDn3TNG/lmHkzOsF11Pwg=;
        b=EI6iZDeAPvPDBv2YV7Hkxw9ZwS8Gjhth6pYOo8B3B1QRAWKQHXW1soYvqgkjqQuZ+F
         CeJrtnIqb7dMtPXO5BMwpn4bXcISBPOxC+2oScv4is3rDkudHdmKtpZKTnbTl6pjE3LD
         7Hly0FgpkVUO/EcM0Pxgxgl+QpxMM5kGJIpi0pEc2vdcAB//rVU22gB3F8rO+lSx58TV
         L3iP+xnXxT+hPkXMw2Kgd/IYyXfR9Y3vS3E8B6Zvq/HyinubjU0ugn4lHdBIzO2XzmjB
         vvhi6nIv7hERHTn7syxjV+g1tSsRe35CiKV5a8lJavta+ib6rMPqewaMx4lTlDTaOwG4
         Lsag==
X-Forwarded-Encrypted: i=1; AL+hErFapGe9E1jaIOcGPzDDeIvHm2CjKcrKUbM/k+wcn+HwLmNYv3LbOCt9ybynax0PBeoUc/5sPRN7kgF3AVlU@vger.kernel.org
X-Gm-Message-State: AB4q+uEMRAIE8j7T5DYnotNqekULtUvXLyMydtK4w/nFx3XOYjJ0/XlS
	y48QLnlTI2XERxk8bmLn8D3C72xQn99N4a/eqq+CBd/bjqxdlJfzdk5p
X-Gm-Gg: AZFdTZe7RFtm2j26zZsm1Aots888qdAywW1AUufzahsSH0wGeG92z1vw85r81IZX41L
	VxHi9o4aGz1yZ1MgpESZsmaELiMwTJK3K3GE6uKVXJEmpYcP99+yTHCEzUgFP9Bk82wZsuhwdcY
	da3NcKHU6pgjDyHGQm6Ujs5TcrfWQonbJJCWyajaIl/dEbgA3eqAm6m2SV82VoA79X2VgJdgwdh
	5jKWuaHqozLV+DhnMsp2pAr4LhM49fDFTV8FeNteUFMr5fnYUyQMIl0gRl1ulOIPA4wB+vdV7cr
	RTIOgSpht9sjkk1ZOhrCYCWtFUhwAo0dhYVwsfkcAWqBcA+BEfFdqPH3QqGHoJcslT94gzz58VR
	7dh+gNg49lbtnSx5iclol0ZsuvK/gcyTDhqHanmHPMhK6XFEsl2C8AUSvLkjJU3Kg5ANl22Kpjv
	qFw75JYyMhgyfiLYRsMMon5kaZySZN84dJ6ZEDnF2ub4El2PHuvotv3GjiyKFxHTjIuKeXwWGma
	ZlbNiEfX8OV8sSRK5OIkk3cKEeCsmB5/Tozuj9xElneFUFvFbHV6aiyofBIQHV1e5shT+ufoaUz
	FTRXfhVwnVYVaonEXLCsywC+rApNMK+Nl02Pllabotj6nlCr5n3VlrutZWNsqu3M4nzOsPpdJLL
	8gGuq7Q==
X-Received: by 2002:a05:6402:2b88:b0:6d4:6572:4ef with SMTP id 4fb4d7f45d1cf-6d93bc898f8mr6818162a12.42.1798627825489;
        Wed, 30 Dec 2026 02:50:25 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d36dba61c4sm7161661a12.10.2026.12.30.02.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:25 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v6 5/6] usb: typec: qcom-pmic-typec: start the PD PHY before the port
Date: Wed, 30 Dec 2026 15:49:59 +0500
Message-ID: <20261230120000.62001-6-vladislav.poplavskiy2004@gmail.com>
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

probe() enables the port interrupts before it starts the PD PHY. The
interrupt handler calls tcpm_cc_change() or tcpm_vbus_change(). If probe
stalls after enabling those interrupts, the TCPM worker can finish
attachment and call set_pd_rx(true) before pdphy_start() resets the PHY.

Start the PHY before enabling the port interrupts. Stop them in the
reverse order.

Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
---
 drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
index 58d1e6a..4aa5869 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec.c
@@ -98,24 +98,25 @@ static int qcom_pmic_typec_probe(struct platform_device *pdev)
 		goto fwnode_remove;
 	}
 
-	ret = tcpm->port_start(tcpm, tcpm->tcpm_port);
+	/* TCPM can enable RX as soon as the port reports a CC change. */
+	ret = tcpm->pdphy_start(tcpm, tcpm->tcpm_port);
 	if (ret)
 		goto port_unregister;
 
-	ret = tcpm->pdphy_start(tcpm, tcpm->tcpm_port);
+	ret = tcpm->port_start(tcpm, tcpm->tcpm_port);
 	if (ret)
-		goto port_stop;
+		goto pdphy_stop;
 
 	ret = devm_drm_dp_hpd_bridge_add(tcpm->dev, bridge_dev);
 	if (ret)
-		goto pdphy_stop;
+		goto port_stop;
 
 	return 0;
 
-pdphy_stop:
-	tcpm->pdphy_stop(tcpm);
 port_stop:
 	tcpm->port_stop(tcpm);
+pdphy_stop:
+	tcpm->pdphy_stop(tcpm);
 port_unregister:
 	tcpm_unregister_port(tcpm->tcpm_port);
 fwnode_remove:
@@ -128,8 +129,8 @@ static void qcom_pmic_typec_remove(struct platform_device *pdev)
 {
 	struct pmic_typec *tcpm = platform_get_drvdata(pdev);
 
-	tcpm->pdphy_stop(tcpm);
 	tcpm->port_stop(tcpm);
+	tcpm->pdphy_stop(tcpm);
 	tcpm_unregister_port(tcpm->tcpm_port);
 	fwnode_handle_put(tcpm->tcpc.fwnode);
 }
-- 
2.50.1
