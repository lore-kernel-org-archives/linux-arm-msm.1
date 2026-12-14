Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242589;
	b=aLqNEYSA2vZ/u0NhPgD2qvm/MEj/d+t+PdqAnMtjZ3alG/lx6HFbgi8ur2szuMLmEAPE
	 6KCRrzoiFzd50dRd2eF0KBMaLjpjzXkfpoxp0I7hDGezvA6QEZVefV5fIyLvqipUIIBiJ
	 jEYdgQnqjXIpGYM532hA8KtJs69x6zFM+R5ik9So1oTI1DZDMM+ZC2GVdYfhJOAnWoEhO
	 OvbTV56PHW7Fih0INd+LHPShtd6nf9hk++/vxxXIPM/GgVrlNSNzDSqcQOS68pxbGsEEs
	 GJiIsQcQOZCyYLPOw05DYw+iKqL3/B/S4WFAA8xayHAkES0WlLExx8lJmBXmFQIUkqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bLVb6wA6hpXv4ng1CXTKPHF6TirtWtpxB3LCEmyOUF8=;
	b=vasRIPFirXWF3oWu1+fFozF2IULhzjjLMa3Ach7yfJioTqOssthis/jijIGuBLK3kn03
	 robde+M9QgzYETeyipn1b5dL/tfLfvNnY3ESOPAYaRTyI4+xKJE6fCxIX3Gb7x4n6swFR
	 cftaMJRdb6XslBjk2OfzPkrBkloH4rnbC/CDVHFRHfhuDj/j3pmQEayeFfhe26F/pseJ6
	 mJ5ZHFex2j//BZxszojmgbhawu4vI17xz3EoHsSbch//PVZBe081Sx8RaZP3fAxoaQHFS
	 pW6XJCpqXCr7OlU48KivsxLMv0muedXyzxSvEE59CI4YxK9VQE11CzO+MdyGNA6RVQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S8/GpdWe";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB98F606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB98F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8/GpdWe
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38692f62b22so5564323eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242588; x=1797847388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLVb6wA6hpXv4ng1CXTKPHF6TirtWtpxB3LCEmyOUF8=;
        b=S8/GpdWe/y5/2TnQ5GJhVDG2OvJQHz1xk45toCjOSuBE9eKBOGpnKJ/k4MofrvHSeD
         g6uhjALXBVhRIoIwrYV4JGsCtIfFqd4uQvOWlRNUbhLuEpHpTRD9SAsNPqG8bAUPZR+N
         K/giyDZLWGwMqwcIFhNUwp3raFh4/XKSlBhG7RTZohCwt9cmTiaPNbE6Rcp8idwdR9d1
         agsXD/X9giq5EedOly27qFfbNrRGABiYi67WOF3UgZMw4FjBpAru5SaGDolFNqvpFr91
         rHm6rIxSap6zccwsmTRRjGB+7wMXGOduqzBXMokn7mfVhNB+IZUMmooEwnKLB++jCZxY
         3Nzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242588; x=1797847388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLVb6wA6hpXv4ng1CXTKPHF6TirtWtpxB3LCEmyOUF8=;
        b=rZBN2iW1D/2vluLysAPP4cLFsMEyRATykGi4S7JvaEtVIaWdwrcdcsB1pXyxOfMLW5
         3ZGblnZXxDe+dctdIVhNTF1MeDCtVgNNPbcomOB5tOM7YHLkD9a79Pfmy5A4Tno/Yd9B
         FeLcqrkU0IA3gbBe59ecXSTfiOCh9ptaY8/SwoFf8lz7YaV4aIlMFIDrrJqf8v5M5W2F
         5XrCkONW3h0P+AXD9jCOG7uOu12AQE+loE4e8O3FWRB4n4zeVsfUqFz08g2lBygv9gms
         8sOUHpKDQr/VGmHuavrezLiiS00Npndkj9Q+xi0bwJ5t0uUG3zkJGykTEUpiOgmKkcNE
         86xA==
X-Gm-Message-State: AB4q+uEAi2QKQPCOkv8biCITXmyN16nCbXLttwcEq0ysBhuEyngLyV4V
	DbYqzepYaTEwWPYYE3AXESwrsktt+iaIrs5EIs8ZQ7LVkaSH5ddPBULt
X-Gm-Gg: AZFdTZegkgUvJC2fyquc+VJobgATAZLIP5dc5BlNO1VnvifpBqw4mdGib/HLPYCWLPD
	uxOrjxGKqNxIylurwlREVAATWKrvZzrnSHAP3ZDrKoAiJv0c4NMxROjk7nTX6by5C+gI2vKHCSF
	ZTfYu7CmJNucOi+cNBRPJqCjnUuUKJAO1NeJvHnnveeFI2hPHBaOZkLJK12kbPWXUOYGl9urMuA
	v5wpPkNmknJJ8CJPhyC8qg+KXeLVk7Fx/G6xSlrMdC3m17e93jDoJG1fA0D0+zHhR0Tsvx3piYS
	QL+xswYMinfD46SgXBYV+AzJ4wFVM+6A8CfZ7ym25BTrL1s7qNfrSzjP1FgCMn/SXfO6Vl44EVP
	LsAK2bYgy4fanQ8wYZkTHvr6KbB4cdIfteDGH3Py+lhkRtFbZi0ejM1yVjRFqf3IS01eCjmag5z
	7Fn7aGYixwF788G5Px7uU2VMUldC1iU0k2APMZIxQ9EgzhD83aUmEyklOSFxx6aN89mFgezJNjR
	364WcvV/qdVeX2Kf/sVhLHJ2Ld5jaf1ZBEiMG7DGibxc2GFA/jc9KT3KECeniqc8b556x4/78G/
	nEZspnpA8Sw2Zoc46HFP8+Lxzesm//9UtoTrn5X2gS/6y5AYS1ddwcV3qkuMTJGDjDtHwXqZspz
	Wtl4o
X-Received: by 2002:a05:7301:3f18:b0:385:774:fb23 with SMTP id 5a478bee46e88-389f63128b3mr7583877eec.6.1797242587788;
        Mon, 14 Dec 2026 02:03:07 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.03.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:03:07 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>,
	KancyJoe <kancy2333@outlook.com>
Subject: [PATCH RESEND v3 4/6] arm64: dts: qcom: sm8250-hdk: Enable the PCIe ports
Date: Mon, 14 Dec 2026 18:02:23 +0800
Message-ID: <20261214100225.2115624-5-dc_redstone@outlook.com>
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

The sm8250-hdk has 2 PCIe ports which are not enabled in the dts.
The pcie0 is for the on-board ath11k WiFi/BT module;
while the pcie2 is for the M.2 connector.

Add the 3V3 regulator node for pcie2.
Enable the 2 pcie controllers and phys.

Co-developed-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
index 1efa9d53e..fe89af067 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
@@ -55,6 +55,15 @@ vph_pwr: vph-pwr-regulator {
 		regulator-max-microvolt = <3700000>;
 	};
 
+	vreg_3p3: vreg-3p3-regulator {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vreg_s4a_1p8: pm8150-s4 {
 		compatible = "regulator-fixed";
 		regulator-name = "vreg_s4a_1p8";
@@ -499,6 +508,30 @@ &mdss_dsi0_phy {
 	status = "okay";
 };
 
+&pcie0 {
+	status = "okay";
+};
+
+&pcie0_phy {
+	vdda-phy-supply = <&vreg_l5a_0p88>;
+	vdda-pll-supply = <&vreg_l9a_1p2>;
+
+	status = "okay";
+};
+
+&pcie2 {
+	vddpe-3v3-supply = <&vreg_3p3>;
+
+	status = "okay";
+};
+
+&pcie2_phy {
+	vdda-phy-supply = <&vreg_l5a_0p88>;
+	vdda-pll-supply = <&vreg_l9a_1p2>;
+
+	status = "okay";
+};
+
 &pm8150b_typec {
 	status = "okay";
 
-- 
2.47.3

