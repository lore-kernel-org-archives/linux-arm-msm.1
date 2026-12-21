Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845735;
	b=MyGtn20jSIf5u1wBNODET2A2xir4OQvw1JGU0nGo0vjJ/p370elZcU3HMU1uxXDVLqJO
	 MtTYOeWUJNdrRWis8MnW69Uih0Fluu1MDA0AtFFa70lEIpblqDWDo7vM051TGlQwt02Ot
	 onDCq41PCNXuCTI/IO58Ls9ChamgDjmJ6uoja2ZLXkgScRawki0qgvTmQdlSYESPw4mvl
	 FKgyGt7JFdnBakN/B4GNmEcMra7OrJ1nc/u+/xVSLqSmdRlh/97O42ekUmIt9ru09esUE
	 XxUwvgaMbeugR3dfjOcWK3o6Y+oW0hXTzdHtytbZXflGldzGCF5buZLcDGqQeGyiDcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
	b=mfkcmRXivuXHqbTAnbNZOa8v4z7WjzGPnToaAG+Y41/kbvNJkOfCNmouQErH9aLZSpfa
	 lArPm91jGpfBMEk2jCiEM7VwdQ2tleCTuX9O2eEcWseoc4Gl0YLu6qYA8TYGeHPxK+qnv
	 ureqA4mwo7gC+dUi/YJovIiwz4RTTAXwtwPE9qivHC79sl9blOUvWGcm+mzCRfpg/SXoa
	 hOiL/hMgzFvV9DOBaqoFyUbd5YcnVw+bUXEFL+61PcPBVasCPNN9fE5NS13ZHPn0RhNt7
	 V5m5iP/BkCdk6/iDEwneth81aac8l2nmKMn/bWbVSFbQEUwvtIcrj2SGOExM7oJbWEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLUndYoG;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F11F606A33C
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:35:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F11F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YLUndYoG
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so2073091fa.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845732; x=1798450532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
        b=YLUndYoGaTbS57bJ+TGBhiCg+gtvhAKOVHiZWS4It3Q8ISFSKW7t4MszX5az5B7joF
         6Ho77lRW3S3dEHxYuAblahRm9+0WcYSneJOl9X69iCl5GkDYGE6kSV25iK6X5uvO8Rol
         iE5XSn/bmq4kUIsqdyNEcWVcKHVkGDbNe+lAcoDAlQ88GcyZpwY76ldC/bxh3imp/H0G
         QYW4qkk+zkKgUbuk3N5pc1oBlVosJ1QRJYWm9V0cqHucvCx0VisXTb+RTH2P536SZiR4
         vUFP09VWQJfaiG3ZqoKXnCnbmrpvjM+DgLIVD60U/1HHGomHwM1em5baGyfvGdxv03Xk
         XH/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845732; x=1798450532;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RvwY819Cwj3m+rfHI24hogzywyohuLLoE4K1m2icghI=;
        b=yLpNQl9CuPf71tDexad870g0/9Nnk8wGAEw0V+sUF6UOrj5QDD7oI+8kZWRdNx//h8
         y3d1MMUPFPp2OREN98S85ssm7RnMC6QVp06ayRm5KwMY/R5j1JyKbdr63pJ3pugfpw5M
         tFexXCb0+Y3GOisGn8x+kspdsZFsKBkf1uauwZadNiZu0gsM+kpmZSIFTnE3JRNbDCHc
         peA5DCWNTRHWrvMZvtiCwVorq5SNJly+DKqdomrAISCXRuwh/dWN1k9HMifDL5wA5Lbj
         URVVVOiVmDoGRwLVNcy3NJoTBXv4EsfnyhTDPKM3VFQmM8I7fepAtDbvzfJdG101ExD7
         Gx5Q==
X-Forwarded-Encrypted: i=1; AL+hErFN14qeOeBumOVqnKM08OxuzTAsEaJLAo4SeNW/60pxme3fBwOQisW00SbbjyK+YB+RL/Q2Fuhs7axUo1/K@vger.kernel.org
X-Gm-Message-State: AB4q+uGnIEa4WP+ckR8qFgHrBqflbAQfCZkBhGHm44cDMU5nMytHbI7T
	pzqNXnu7oLYxgZGBk/X4TF/6WhDGv/7fF4YGHLndnGIWDuiwvVLbnHcu
X-Gm-Gg: AZFdTZdMxzNy0BBTxAzBNn7whm24BPYTDwpbE+fwB+EpZdzyohPVigzjo50rzyxw26V
	LtayMweUU5GHkmPvUpGJf8/7GyeEAMsnO8CXqYjfU/m65yX247/X5GLqaj1P+NHbVgpZ4LaYlbk
	2/X87P95DGeY/siWjiI8azFA0XD8fIlwggGONFxAeUUbrohWYrxDe5RGQ+ntjuLgWuiCSaOnwbX
	Z4w5u4dDoZygFXlqi3aXL59v7YzciIhyRTOE/yauxbPDvhbu7fY2uSOw8d+zuyVO5XrRZQ6UF43
	j9WdaitmnB65yGesqi/6Mb+aKbMsKwtRF6f0sIJUFO7DKw5QR6TsigqN10j5qxDCLGBI/fyutWE
	b15EyUM7WMvlBEgEFonsBaU8IXwDUCPo/05jeR9OT9+WfMSAaD0AeBeatxkIXia2EbqdQgkudlN
	OKGTL7T8SolLgyx9N9JdUigvl26sWkbFGVznuvGvTyseemgGCnvTUKLPZKzJVvWYusnFoYVcDYx
	Roc44x8olse+XomDa6Sad3uRVSaHJUk1SWTK6JJNk4aYwPkRKp81QeBb74pLkq8ku5ykOYJl5xG
	iiijnkXdEULKAeJCJe5RGjexq/Lu+iKtJDrWf9/4jXAW8TV/vLT3qBK80uhnibC9JAEJb1mWLf8
	46yoyTI+6UU/bKURLtwYcgRK8ZPcxZzuTNrkmnbR+9sF3jfvHKH0j6MD5nq37kG3filtEGiYkfV
	Hy3cLk5KnRi9f916Rq+WovXgMCeYLTSgLYBl8HRHYt7+kARGTgU+AU3A==
X-Received: by 2002:ac2:5f02:0:b0:5c5:80ab:f508 with SMTP id 2adb3069b0e04-5c580abf564mr1104464e87.30.1797845731888;
        Mon, 21 Dec 2026 01:35:31 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm17744891fa.7.2026.12.21.01.35.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:35:31 -0800 (PST)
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
Subject: [PATCH 1/3] usb: typec: qcom: gen1: Report a partner attached before toggling
Date: Mon, 21 Dec 2026 11:35:18 +0200
Message-ID: <20261221093520.3310571-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-6-31adc19f32c6@ixit.cz>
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

gen1_typec_start_toggling() disables the Type-C block and enables it
again, but a PM660 that sees a partner across that keeps CC_ATTACHED and
raises no interrupt. If TCPM already saw that CC while it was not
toggling, it then waits in TOGGLING for an event that never comes: no
partner and no PD contract until the cable is replugged.

This happens when the port is registered with a cable plugged in and
the CC comes back during the port reset, for example because the
charger driver, which probes right after the port, rewrites the power
role command bits. On a Mi 9 SE it happened on both reloads of the
driver with a USB cable attached.

Read TYPEC_STATUS_4 after enabling the block and call tcpm_cc_change()
when a partner is already attached.

Signed-off-by: Andrey Derkach <gabin278@gmail.com>
---
The change from my 19 Dec reply to 06/12, as a patch.

 .../typec/tcpm/qcom/qcom_pmic_typec_port_gen1.c   | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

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
 
-- 
2.53.0

