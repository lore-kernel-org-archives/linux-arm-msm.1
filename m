Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845735;
	b=kyV7xWIfAa/yxPl5EOaBMkWeJbIxF30g3oOwnuT9ZxOEYsZ4WeWxYt+J7t3BwcJ/w1To
	 05xHiU9abWExxntoT8ykax/cLJLs8xiqOeK9DL6MkTj/UxoyrJHmlEf09oXX3jn2LSzJt
	 dcpA6KUBGiCOstX4Fl6hXR1aCxDkHQ1eIQ33Fd87x7ARRG5/RetcX3gG9+Nu6DMnfeLFn
	 x3/KqToOKm6RZpM0ode+jgIO4cWsOXZb1Po9gopydCyL0UeF+HVb4IvPwo88moEYaWH+E
	 LJ59LcIdhgiMQsYXrc25bGFZQUOLTQwW/otJALkEJlVcmOfIK5gdM7Bgv3r96lzf0Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
	b=bjQe6sPtazga8YQdNIQAHk9nJEUXgOIbf9cK5mQOtEsodhf7zP2HB6pwDUliWywGu9S/
	 ynkQan2eeeJZn+FD1pMGQtIihc9TT3owzJ/vXvKi7YRO/oxWxgqXfri3aIs2iEbR+m2yL
	 Lf+8RYDXFCmA277jT6DSfhEPjHvIA1uFtTM8lFAh2Ip+O+Vww+iLT7r9LmhBU3thd5r6G
	 QqJIzhoS1g11i3KHR+tXHyB9M/42Yd/LkXrTSLIWsfPsRiAwawCJ7I6EoEk/2fjjycFuG
	 Dgdra5E67Z3dIO9uFJKlKtJdq0N5gtOblEkdHkqJjtGkUXdi+cZLrIi3BYqvoAXunuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X/62B/2n";
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA16606A68E
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA16606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X/62B/2n
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b008db1662so30505211fa.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845733; x=1798450533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=X/62B/2nDrA6ymvK8bDIssDHlqdI6eG6dXdw8odFIUc+1xQBv/qF0HadBy9oCKmBOx
         VuYicb+lgDgzK0rrn0FX7LyqwUXrnEyk3G6bUgzhey9fAjsAp3v+vzj3AKTOjCmbmYeV
         ZB2ppvposPtBZGZtfoIGu/4ZpkOa2KJk/CnoeJ6N3BfJQHUXUGr+adehBqliokMucsLj
         Vvd8Cmx/P3yHpqKR/cwMzCbXCyYmboZZabNEAOuofaR3vt7JicWTotDzEsOmHCF13N1e
         3NaAD4AjDCG2mllUZpGDHtFqbSbUDwp3Hwh8+wSFwwxbXnA6M+pb4f1r+wM4CxVcWMLX
         mwuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845733; x=1798450533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DQQo2uWM7Ux6wuMetoIMc9KGLyRD/cCSf4QYaT/X3oA=;
        b=BFbWTPd6Vee/adl3Q/GDLSEyypqqtDpbDWSXjqK1eYWj4AJgRDmz2OztgqkWyNnqbz
         wy94J44kmncHEZttnobmkg27qDcgz6WA2iLCSBL3muFo1Ek+JaNa/eKpSzo9A5PmezlS
         bTqodvDkfPvPc0FFfghIkhDo4Qk3sFxC5G5uyyGtF0hp7yqVFD934jaQpMyKIXGkzA5S
         9whnOaqjYxmYnmvt5jU+lyi/hMTk1yPjDPj42KLfeukiLGBcv6a9L6G2vmlwRi0wfzPW
         ILIAzMlkGF7RCQe+BeoFBHJmqsu3j3qYhqZI91RLFhDg1bgdHIvFqnaxtZMSSyNGhtNi
         PsOw==
X-Forwarded-Encrypted: i=1; AL+hErGIp3alMrpp5s8Y/s0Q92uUwzR76iXeo6eCZxLM3/svfhVa7TO9pZnElKtWLfd9/1S7zrhn2OLw52d1pJ0B@vger.kernel.org
X-Gm-Message-State: AB4q+uEuYILMPB28Xcjh9srLNUJ2LMWO56bTXxkbVsOsrUr5k7+oKrUG
	zNPVwZrfcct40daIB87flCra9j4cknkdCISaMdSY0B5iw/eFOHDz4Nbc
X-Gm-Gg: AZFdTZfTak5QT8LGLGfbv1lrXoJ1bLNCQ6BPUL1wyCjfyjKdgHvVK9VZTmdjXakPZj6
	s0R+I2tVCMX4HpCeQupBg1rPv5Iz57g/nmzY+5QamJ/LW3xO9J3295AB3VVJrQVbftla+4E/pYL
	jwJamjl1MtGqMV8/v0loo3PE2lAOSckpF62WZmXmfOKm61W4sGOZ29Q+tsSIf5UUVn2qsKlccpX
	0nmJLCpI51HRYJwjV+ROo6nbvIovKd+30v7EdATDTYrcuHJn3KV6MqI3oPm6FaDk4VY2M7rcXn1
	lPpyUjwewjWXMdedqeyXsHrmIto+vqvdN/WRroVzxpurS0wvJxyfM/GYYohMGW5aIXmFVhXbxfD
	7iYTkfXuMnygajM2OYQDKQXr5BaI5lAlGnQTAvdp2M6x0Hrgyws3wofHJ/+l9beeJnTlrZVoHqm
	bjDmm72af1iVLoyDT8T125pX21+1pnuxGPogM3YVRMiLT2hz2fcexCdLFza9bYldfcCMbPMT9YX
	ebgNjVDmRyVZj+1h5UzGQ65Qg1l1pVSPbs/8JumjYpH2MKBrSxjSXifN/pnvBEc+TtXFvoCOTH1
	AJ6uPj2/g/X1LPzr61ZkBZCyo4/oXyysnz9HC51LLfH/jwsI7CX2I6jHEG3Kj7elaq2zEef24ZX
	bKG/b9HLk1C+gSAAgR8kLBjfUe4vOA+tZkP08wXPTGRFiOgB5qAhb09xOJZmlXRiNGONmqbDiEd
	IoAO0pn+c5F7CJGuVdu+nSrjIcXkyvD2ocSjXCBWn5JdUCfzP+mILC98DGqxQ86RZBHhDbW0lwW
	A==
X-Received: by 2002:a2e:be1a:0:b0:3b0:318e:2c9b with SMTP id 38308e7fff4ca-3be6cab3b7amr13001291fa.0.1797845733147;
        Mon, 21 Dec 2026 01:35:33 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:32 -0800 (PST)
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
Subject: [PATCH 2/3] usb: typec: qcom: gen1: Leave Try.SNK to TCPM
Date: Mon, 21 Dec 2026 11:35:19 +0200
Message-ID: <20261221093520.3310571-2-gabin278@gmail.com>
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

start_toggling() enables the PMIC's hardware Try.SNK for a DRP port,
and TCPM also runs Try.SNK when the connector has try-power-role =
"sink". In TCPM's TryWait.SRC the PMIC then sees Rd, starts its attach
debounce and leaves DFP mode by itself (EXIT_DFP_MODE in
TYPE_C_STATUS_2). The attach is not reported within tDRPTry, so TCPM
goes back to toggling and attaches only on the next cycle. Hardware
Try.SNK also delays the first attach report by about 300 ms.

Clear hardware Try.SNK and Try.SRC, and leave the role preference to
TCPM and try-power-role.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
 .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
index 84059abe44a0..9f473175b100 100644
--- a/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
+++ b/drivers/usb/typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c
@@ -397,8 +397,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 	struct pmic_typec *tcpm = tcpc_to_tcpm(tcpc);
 	struct gen1_typec_port *port = tcpm->pmic_typec_port;
 	unsigned int role;
-	unsigned int try_src = 0;
-	unsigned int try_snk = 0;
 	unsigned int status4 = 0;
 	int ret;
 
@@ -411,11 +409,6 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 		break;
 	case TYPEC_PORT_DRP:
 		role = 0;
-		/*
-		 * Like the PM8150B backend, keep hardware Try.SNK enabled
-		 * while TCPM owns the policy state machine.
-		 */
-		try_snk = EN_TRYSINK_MODE;
 		break;
 	default:
 		return -EINVAL;
@@ -423,15 +416,19 @@ static int gen1_typec_start_toggling(struct tcpc_dev *tcpc,
 
 	mutex_lock(&port->lock);
 
+	/*
+	 * Leave Try.SNK and Try.SRC to TCPM. With hardware Try.SNK, the PMIC
+	 * leaves DFP mode by itself in TCPM's TryWait.SRC.
+	 */
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_2_REG,
-				 EN_TRY_SOURCE_MODE, try_src);
+				 EN_TRY_SOURCE_MODE, 0);
 	if (ret)
 		goto out;
 
 	ret = regmap_update_bits(port->regmap,
 				 port->base + TYPEC_CFG_3_REG,
-				 EN_TRYSINK_MODE, try_snk);
+				 EN_TRYSINK_MODE, 0);
 	if (ret)
 		goto out;
 
-- 
2.53.0

