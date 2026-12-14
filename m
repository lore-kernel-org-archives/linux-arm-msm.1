Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242578;
	b=sGiN+KeXZYJXfuSFYcl658jh8jd8NmK0s5sSX+6BKgUL/rmIPs98iFHrdXrOERVO0J1m
	 /zcVlmzNpgvum6FBnRs1S8jYM1g4v8G7vd/boh2pziXwpTJjgJQkJz7B8qvRRvgYJhEkO
	 Z99vxG0F7BPR41cxsiUt+zV3O/5HM/KNnrNYfMbR7jM3kIpnTxJ/nN6PSarL3NFcT0IBy
	 erOtCTqnWMCi+nOHh1YupbV+qkboSgHdGFv69Xy48HptOiXw8Ocvd6JZ56uMnPxq9N+gP
	 nTiXXA2gL84KzFU8+tHA+OvvmQWbXKjOB6+JzK+AuJTbzRMDihvCCmBpxLhyFEP387Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yIlFDFOCLlOt1ZkFsp4BTd0cM3qgVmPIY+YJA6U1sSQ=;
	b=YVuMns50ybpnsfK6AwPyZcJpcxH+h6rwg+TGNd6506s7Ryc9mz8Esppo0DLjAsZwPG98
	 sIitD4F4nA4Bl5Zdcwgx8gupKm2sGVTiGjT37f8oanuXdq698K1hf8L2O3NeKMj5EayCo
	 WxUOZxGb+zd2uIy2v/9wRbb7W2Y5UmRjzP6k9EaMKWnPD/xYarFwVsKJJWmHL1dn3Gkj4
	 N3D5e8EpEEOxU6Hyfls3Ycq4Tn4ebASxbQWzZ5SKn+9WUTuQdeqqlXCpE7MPGpetFsXmg
	 mMDa2diSDDlMFLUBj1JdZ1izZ7sw/Dd78Lv4GMxbCNUXkfZqS58pVwzckFe7mZRAbbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwaKUlht;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F63E606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F63E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwaKUlht
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf36e63so4879061eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242577; x=1797847377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIlFDFOCLlOt1ZkFsp4BTd0cM3qgVmPIY+YJA6U1sSQ=;
        b=xwaKUlhtwlzGuF4noGgSMlZDU5ZrjvNsYwropcMseNbV4ShsW+fphYK6kRg1exS1Ey
         Fs0ZL54KrEV9DFL6J2LyPVInSrufKGEwvew87pYDeRI0Vm6gD8+T1T3FYj/GbOZkpm3R
         /yoLfZF/6OdijV8p8E7Dahoj4PmcgR3KtKnc+fN9W8dd62zE+UvHrO5q6OFQLH5ziPA8
         dNLawIAV/niwSWA701dvt8RIMXTz0h9XC5YBxu1WSFsOfPynsGWfVwPOe7Jp0hQ8+Jjt
         GtQTlwkQfMyiBPYd6cjfPpJhnHioog4OfTuHHq8qDLvuMkJV9cV9mezN3CAyyVJLtv9P
         WI9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242577; x=1797847377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIlFDFOCLlOt1ZkFsp4BTd0cM3qgVmPIY+YJA6U1sSQ=;
        b=g7Pu/o8zZephhPNhboOm84fAfQEnaXDAHbejJU7o3pCQf7B3NAEHAvBWuLiAO2s08F
         z6ksi1XeB+CHhnDuT0RZyfwuRg3yYqvlM0QRCSqGefX9WkSE7MPCguUgZ9Xu5YkjZaPe
         8PZ5+uGp7yPo7TCUIsGgXwTLXdBag0gmzkpbm1oVOdzbzvqLFHyWgg6NF/2RiOsGEdMc
         XM/hsYcN0Ir4j7AfZd+VJMx3LkuKOGmz/xqD9A4/Hf/VJZbiglXK8RReYh5QxcA+JZ6S
         pHWh7oN47sdMhSHv4L1lyGJkJAYYCaqo7rucL149WgzI0gLBdZbgXWYR69m5AkUu1jml
         CFPA==
X-Gm-Message-State: AB4q+uE7nCqAfZDfC3wM/9C4K0Ad3T2T4YiP05tXuT1yz1nCekcNsrDc
	RMAQpKM6f15C0hmrkyvwB0LRK7E9ADz5p35JoLZ0d3BlGVn/mBA6eMkS
X-Gm-Gg: AZFdTZcpH2li68CzuGNaZoy6/l1JoNZuMYM4LGHktnHTyK0wkm6pZBV5N6swXwLttQq
	q1iK2gMNDZhoozgAKvrTBtvNcDYjychPfpiAIqNDI97XAAhYg31B7H/SKz/5tRMbL6EMc20RUMT
	9dXKtgboMEpkAwzLnMP/wzFxEbw7KcWkDKDqXglok+q6M8pOwdHDUplyOfPAy9P+gkJMyGxaHdY
	0R9mpsLB9kaR1C5uG7qlmqz0cl9axhKRL39XkeRSTMwG0fkP6ZSabbBFHtP96TtKpVOGiZBYxNL
	hXh0rxP43QfaVj3tF6Mf0GdT9S9NNVG1M/tzkXi7fRFW26rN/bj14qb8gfQCjimDV94Ps6T8lMz
	qsD77sKLtdzjifLLGUbAJ5TDB7gwdi8g2DtBaPYG5N3r40MpinKJtgBZXiiNndsWi2egD8joO4J
	gsEa5+gRGZRxoyelJgp7Wa3iHV1OgXOxiWmoGxtKxS9s86xvMgSZzTr9feGq8TSRG5Om2Ta9DiL
	krT4IGygTMuEgvLc4hGg8NPBR2PXUGy4WfkONNe1aCw9RG5aKXVOsvJS0s0nAYU+WRx++rT3E7h
	Hog3ho0iUFGbZ4oUwUkfBCmNuAZ39WliQ58f+dqUmVj1kU5MRR9CG45PtBl2r3lj9ZeTTLqm6/D
	74v/H0N00sZGQf6jZ6iT/zknADmc=
X-Received: by 2002:a05:7300:2215:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389fc991ccbmr7361077eec.39.1797242577110;
        Mon, 14 Dec 2026 02:02:57 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:02:56 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>,
	KancyJoe <kancy2333@outlook.com>
Subject: [PATCH RESEND v3 1/6] arm64: dts: qcom: sm8250-hdk: Enable the sdhc_2 port
Date: Mon, 14 Dec 2026 18:02:20 +0800
Message-ID: <20261214100225.2115624-2-dc_redstone@outlook.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214100225.2115624-1-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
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

The sm8250-hdk has an on-board SD/UFS card slot,
but the SDHCI port hasn't been enabled in the dts,
so we can't use it after booting.

Enable the dts node of SDHCI for the on-board SD card slot.
Add the pinctrl node of the SD card pins.

Co-developed-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
index c1c673086..ad60be5d5 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
@@ -396,8 +396,47 @@ &qupv3_id_1 {
 	status = "okay";
 };
 
+&sdhc_2 {
+	cd-gpios = <&tlmm 77 GPIO_ACTIVE_LOW>;
+
+	vmmc-supply = <&vreg_l9c_2p96>;
+	vqmmc-supply = <&vreg_l6c_2p96>;
+
+	pinctrl-names = "default", "sleep";
+	pinctrl-0 = <&sdc2_default>, <&sd_ufs_cd_pins>;
+	pinctrl-1 = <&sdc2_sleep_state>, <&sd_ufs_cd_pins>;
+
+	status = "okay";
+};
+
 &tlmm {
 	gpio-reserved-ranges = <28 4>, <40 4>;
+
+	sd_ufs_cd_pins: sd-ufs-cd-default-state {
+		pins = "gpio77";
+		function = "gpio";
+		bias-pull-up;
+	};
+
+	sdc2_default: sdc2-default-state {
+		cmd-pins {
+			pins = "sdc2_cmd";
+			bias-pull-up;
+			drive-strength = <10>;
+		};
+
+		data-pins {
+			pins = "sdc2_data";
+			bias-pull-up;
+			drive-strength = <10>;
+		};
+
+		clk-pins {
+			pins = "sdc2_clk";
+			bias-disable;
+			drive-strength = <16>;
+		};
+	};
 };
 
 &uart12 {
-- 
2.47.3

