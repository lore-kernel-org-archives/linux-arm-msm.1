Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797673831;
	b=ib7mM5NqEqK6Mfch5C8JMT5PwJvzeEx8ZysIQuh9iiXqW6p78iA7QxiBeEfiRnNwa3Fz
	 mbboIjlccfG4qW2csmDyHP1y0yNYQ1BROcnF/9tnZwVclyk4tYtNAEuK6AmRLEpdnKc13
	 /Sjc07EvMVPJUWhdfZ843VazlsD0ljfBFbb240cOvdFbiC6FjSpNSsIr642OY+R1r8tNO
	 wIBmo1P0AL2x32p41xgx1rX8DoQGobGE46r5xMXt+9xiofW7W6SXrlpO0ye3RdydBdgh7
	 oHjec3Hhv+rimau5nVdMYQ2sEhdk4RDL1bfmDfcAkOHFPAJAgPjRMYKcTzf4me7k4cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797673831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
	b=PlQdTcxYF+yTVjBRx9pGw1IpMV7YwzVuB5ZU05r+xYjmY4mKo+kYMBhvC6E4Wti+IWY1
	 QDkc5AInbxDQUsuem4bdA68xHXP8Ml2W0/ylZe6hiVckFsng9efyPwNNbZ+UHZrHCQcNI
	 jj3WPzlUPq05CCBxHoEc09jxQuXVYfdOex6WZi8j+bjHodnWhjRUrR0MDUI0HNhO0s75I
	 2dHXd7tlCYx6pAvohsUfcLyV8cY7yZNQ9TwZ7TCpvhEoer2XQLD2qpMxFlyiop+wYVEzk
	 gi+zV0aar/LmxOxOV5e9jr+SxEGvUmRCNTA51U7TgMOZztMFmTVD7u33xMY/O3TV8Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KstvsiSf;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F70F606A334
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 09:50:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F70F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KstvsiSf
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so1852215e87.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797673829; x=1798278629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=KstvsiSfnQD4SnKzH9g9qO3l1LhrG9cts6rQmwmQ4HxJhiTTwHWXVRAotQkwrW7oR4
         qTqqBC2t4+dTA4ZOyXa9sF1NTrB/Dl3ksjQhWbwYab+vdqsYQ5nMbLu2gecxfH9Lr0Tg
         j8hxZTxOmcB44Q1EHf3pUU21tIl/bLtf6F1TaYo6Yv/kACk6Es6/IFt9tI3owV3nTwov
         StOGXNDF3OJeExFIHptWdEuwMLQzSW4ivBbrdRKJYNNb+WzSeXXQq1B9UL0npvchDgwa
         sLth65CV9la5At0gZ/EyO4myskH6ZIBnJT9dq688iTsYIY3+1gqGQzoTdEhR+GgozYZF
         U5eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797673829; x=1798278629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6JSkn+aOVcYXQZ+SR8bZ+egWOBMV+W3Ugt7o8+RfS0c=;
        b=0Dr/3pHmU3vnZYTa5M3C+inys4Nea5zbKfaUDOhBQ6ttFBoX1/Zz0tJB2ep5hOIqiS
         BSeFOT++5jPaURPKZf0//EqMNhlY8h2shRhGlWFG8rlxoE7kGP4y9hrfWHSnkk6Js7/8
         vNzbrHvQfyaOSMcea9FNow111oT/m7tINO2N8aJYFZ2+RFgSTS2183qTP+cPfwzJaTnh
         zBFUoVTUqnfxKcRxtFt7MoDyEOg+PMmoz26gHWk7evVbBTTfigCxHDyKF45ZbpzNjIoP
         T08fuaykp67nK2WvgQZ0hysre190YpR1WDoWgo5DXiooPzglGTDTNKatPJRSyCWDwp1S
         e01w==
X-Forwarded-Encrypted: i=1; AL+hErE9296SWUYWa/gUfcIoXDwMY4/tyb6ISmLsLErICwuBwxKt/2cqZAk7UbO1CGvpDWRYoV2pa86e7C+CbZys@vger.kernel.org
X-Gm-Message-State: AB4q+uHWUz/kMDtyd5C0LAeg1y8BSUBYMC8sBZgXu4jkZtndzknCSPLc
	DRay3Zga/Quw7ATWnrxSARuJXJelXNwaQfXQ9Dmgpg77CIcRCrWOmsYz
X-Gm-Gg: AZFdTZcnN+1ZlOEZitvAUuEoUlvzBN4CJJdX3DBzz5eGdG5d5ltBh9HiNui1uw6pzL1
	xvHkOY3Weuh8VtxgRk3Bv2TvycDj1gHgMP+3RP5qSgdYsT//crQlarGzpzDmFu+DOBqc3jF24qm
	BUUUbB9xv3tM8PCUHitYKYKuRAClPR0Mtf+IRECpKrhp/wfjWcdIKtQTReRbG+N6TOVOK2NOT/x
	bz2KAxp9V0EB7A0hQPfWv2ROJ6QCrKr9TZWQmr7OuJ+juUeQYhOQzUtlNb5Bk1p6iK1JQOEF29h
	n+ffMX+poK9+Q27GEIi31Wk8eNE1I+MmvpSptTMVmMnXGJkZSROo6dlujwbLj8C2H1nUbyIdoO6
	2WGWJFtDQxTqhvfpEey7nMWpT0TBrGma4qtGt7jG6fhF4xgNyLouZPWRJrSu4z7PIAJwE1pqwM6
	vrBImnSKFqhOaGNb3Dvj0LW2Zj18gQ6mDUovxgCDBdJsO4whjG5LN+mQKlfh/b9acE953f3RIdr
	NX1etIX85me4ewHWb3XHfBLwPU9QiAk3YEZFVcjOABJqg0UC+YMmW+aA0RkMG2sVDxO82lH2wCp
	8a0uSVaGQE8Z8or3JZHtrhddbw/0DtWC2Jse2OJPbNCL5hg80tzkXMakb6Cks7XagtMq2MLajTY
	ZR29F+mCNgNapQsCflAHN4A2NJDXHxWD+yVPoJFqvViJVdj4VaCVJWJZc+iYaTdgvFwDoe1u5u1
	qg/C6S5NJD/pUbxtQw1qSQ/xL3lQtYmxGjxQm8WYsjlBkgvFD9jK/0
X-Received: by 2002:a05:6512:3b11:b0:5c5:84d1:4b3f with SMTP id 2adb3069b0e04-5c584d14d75mr93736e87.37.1797673829011;
        Sat, 19 Dec 2026 01:50:29 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4bb3c43dsm3766551fa.34.2026.12.19.01.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:50:28 -0800 (PST)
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
Subject: Re: [PATCH RFC 06/12] usb: typec: qcom: Add gen1 Type-C port support
Date: Sat, 19 Dec 2026 11:50:17 +0200
Message-ID: <20261219095017.2252365-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz> <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40PM +0200, David Heidelberg via B4 Relay wrote:
> +	/* Disable first so the state machine restarts toggling. */
> +	ret = gen1_typec_set_power_role(port, TYPEC_DISABLE_CMD);
> +	if (ret)
> +		goto out;
> +
> +	ret = gen1_typec_set_power_role(port, role);

On the Mi 9 SE (PM660) this restart raises no interrupt when a partner
stays attached across it, and TCPM can then wait in TOGGLING for good.

I hit it when reloading qcom_pmic_tcpm with a USB cable plugged in, on
both reloads. qcom_smbx takes the port as its supplier, so it probes
again right after the port registers, and its init rewrites the power
role bits (the overlap from my earlier mail). CC comes back 100 ms into
PORT_RESET_WAIT_OFF, where TCPM ignores it, and nothing follows the
start of toggling:

  CC1: 0 -> 0, CC2: 0 -> 3 [state PORT_RESET_WAIT_OFF, polarity 0, connected]
  state change PORT_RESET_WAIT_OFF -> SNK_UNATTACHED [delayed 920 ms]
  Start toggling
  state change SNK_UNATTACHED -> TOGGLING [rev1 NONE_AMS]

There is no partner until the cable is replugged. It can happen at boot
too: in one boot with the cable plugged in there was still no partner
45 s in. In the boot I described before, CC came back the same way but
TCPM recovered, so it depends on timing.

Reading TYPEC_STATUS_4 after the role write and calling tcpm_cc_change()
when CC_ATTACHED is set fixes it here: TCPM reads CC right after "Start
toggling", attaches and reaches SNK_READY with a partner registered.

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index b4e3e49664f9..84059abe44a0 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -399,6 +399,7 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	unsigned int role;
 	unsigned int try_src = 0;
 	unsigned int try_snk = 0;
+	unsigned int status4 = 0;
 	int ret;
 
 	switch (port_type) {
@@ -440,9 +441,23 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		goto out;
 
 	ret = gen1_typec_set_power_role(port, role);
+	if (ret)
+		goto out;
+
+	ret = regmap_read(port->regmap, port->base + TYPEC_STATUS_4_REG,
+			  &status4);
 
 out:
 	mutex_unlock(&port->lock);
+
+	/*
+	 * A partner that stays attached across the disable, such as a cable
+	 * plugged in before TCPM's port reset, raises no interrupt: tell TCPM
+	 * to read the CC state.
+	 */
+	if (!ret && (status4 & CC_ATTACHED) && port->tcpm_port)
+		tcpm_cc_change(port->tcpm_port);
+
 	return ret;
 }
 
