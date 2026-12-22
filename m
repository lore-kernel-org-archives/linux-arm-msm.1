Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967125;
	b=yrbrkliZ13r72DD1J5Z5D+RqzKubRxu+1v/mNZ1mc9r/OvTsYJfZU766fSXzeoRG+AkV
	 jHWtSOcQ5VQWbZ+W//IXQNaxauaUsWQCFZoV4T/Fbnf4w8EDh2I5XFulC2/pAC8d+akl7
	 eYwmSFvJWo27wCkAe9txc3y1rmfbIF9ZC3iPZjtRaB2q1g8JRRjUgWsZ2jlVmzFNrCF+l
	 zwdYIkVLPxoEmSITAthUHh4lkltg/dk1xpKSFEplUvPcimjz6BwJiOJ+fYtobc73o4XWl
	 o5lvH3ef8KGzTs1KjfpEz9EbaEN4aqhs2Wxc11TUB8toCIW7j1u+QjdvUzKsx+xZVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PIKBAS/ZBFkamLysXddVIOgXCetrKxb7+5zM+Pjwx2A=;
	b=h2i4EJH0kzAdPQoZLMJmLHFGwIB66A7beFcoycolOad89C61txpGGnYRv0PV+QRn49dr
	 ZPi3vc8VcVzh4fd2U4SCUHPQ+ySlGkhcTOdVHsy5kq/EbZK71xauiZie8gft+NeutZ1ri
	 wUb99F3Cc0a8TFmUvgaHyXEuQa3b+j8iL8JsSfetg6fa4EH1rK27w7oko/6jFWbF5YEZa
	 iniwUO85JHB37V6calzVsHG7+EkwGsvT1t9dpR4CNxAWdlGcBo/rOqw69sDD9frxLOTyI
	 LsqwJ2hL0bZc7/6F0u8fIVG7VeL4BoiAGD6peU4O71jodhV7rESRXCBI4RatPasoZNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gn4gOKtg;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD2A60A2606
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 19:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD2A60A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gn4gOKtg
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso649001f8f.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967123; x=1798571923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PIKBAS/ZBFkamLysXddVIOgXCetrKxb7+5zM+Pjwx2A=;
        b=gn4gOKtgz3IvT5+dt+me1Z5+mL4HEcyulnPudOH/MpjX3fxXQrStOwGXl6A2Uzgt13
         gSN6WqqHuMw0gCEtPOvlCQ4YrcgIhvRn9fwFjG9VpgwyTP+9fdJ4bzxjMvbUDKfPs0rL
         bwmZOBcztOf1H6KyrL1/eFqXYY5ZYtNkq553VjhUdnnxcE/o9oU+l28go5YIXe/IGPjt
         G+tIsMHkxgeC9OboZYoWMbYomJh1mQvIYjU8daZp4ykzXpsCQq/p6VM67qO4B6x7FrCr
         ZP3UixCANx9ijfz+AmIj0NUGs0HXVIyxDqjbsb65SIAABnC98TsESZ2W6dgvqYEKAWnF
         H6Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967123; x=1798571923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PIKBAS/ZBFkamLysXddVIOgXCetrKxb7+5zM+Pjwx2A=;
        b=aAkjCRaqvJKUaSAN14wr8EuKY2Stbb4Ow3ULVn5/9iA977QP8CIy5dNoZx8aW7w2dw
         7ECouGIe2o8gVpHDWByQ02QSHAxPPLWK/T/nRkNESJJafzkSrbm8MozjcsTUnL2m88P9
         QzdBOBitNyjztou4Nb5hQJtA8IxNweDCd9NQNM3hOmCiPA9a7ap8WBYFxSYDNOsgcw0r
         HW63oUXspeA9Y/LFXt89bUsga16mF7qyFHBG6/TrfDDqhhaS6fiCl0mrh4XN1dfalNC0
         6Y4gtvXjdDw5/hRLU+gmhNx3OVLFgbJI5yHe5QroSimGwKO0kGBIRwAMcpiLQmGHO61u
         0SNg==
X-Forwarded-Encrypted: i=1; AL+hErH0fLE6SsIGNLVYb9txhXebjzLkHI3rH1K0csRXoIPcHofb4CYh67Uza9Iq6jyciwrmDNbyTppgnm2fPSLW@vger.kernel.org
X-Gm-Message-State: AB4q+uGUB3vSZoR3ki4JakJbJ/+OM6lAszggdYR0GTZ0GHdeT8NYLcKy
	w9LJYjW2u//A7mT3tlHJFUoKOvfLeff7gNL6XdkrdVwWWYVKSKGQlgDk
X-Gm-Gg: AZFdTZf7GzbZdeQveyEQkCOR0xp+ljwVfxSsL1ttE2ydWgapPOuDtubhMOLC047Mp7X
	WJIt6Q4L//NAfN0eOpqjaP64vaqP9y6qtp4StG2esN607bHqnIbe17sYAZ63M4YlpoWiQfylqno
	O869iFUgDtpeNX4dLkXl3M6Zt36Lyxo0kRmeQyUdqypsFiD7+JZogCOkJFWPI6Y7zxY/UvkPdEL
	tGFbIFJTR0j42DoW9dKd9jGwnwnKlAeX8jC/mxMRWH73JiY56YhOI86hLFucN1gNtPoQy/LpjSQ
	ThplsXbG8MNMdeKDsMF5aVQoGOxIc3TRJMxVhzyL1GkgeLwrOYpKLWDQdnfuzaiIkcZHtHDo6n2
	OjdFgFseZa4FjAfEYcmLE5Eo3zylHroAJ/HxWuIDsHOm0cb8yvpl69QOtnuc9Lz9WOV7beSO00q
	RbNOHNQ9+GUPlVZDHVpXG5Qcu5qmz5Zg/VIKtTUYh88rSUHvXJlwgkGQqDGNLIrutfur59WnIJl
	KawkgMwZLvE3HrNP2xI5syeOAeLtePu6Lr/sm7cZPj7wqkFl1z4rHHtZaGGnwqRCKdO63Ihz3vm
	NYPi55c/LLlXCP86Ed0BbCdDLVLkDGhmA0curka4/GmbUB8YdAEfoZvoyK+FxAQKtjQxIXacqCY
	+8DqgXLf8aVqkB9p5YChd3+/dgXtNszac2vhd0+B72hrbZ1WOhg3FEe05kSQM7nq8v6YO5X12VX
	CC+0VFCYOsN610krBgCoMU7pApEqk2AIOEqZqOuspmOdknX9CyTMRz5tMa59sGAoR2oClMq6sWi
	Q==
X-Received: by 2002:a5d:5847:0:b0:4ef:f9f4:7ec4 with SMTP id ffacd0b85a97d-4f00dbf8f7cmr6630346f8f.46.1797967122572;
        Tue, 22 Dec 2026 11:18:42 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:42 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v2 6/6] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
Date: Tue, 22 Dec 2026 20:17:09 +0100
Message-ID: <20261222191825.1086039-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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

Describe the IPQ8074 APSS CPRv4 controller, its calibration fuses and
voltage corner OPPs. Supply the controller from PMP8074 S3 and connect
it to the APCS array power mux.

Add a CPU OPP table and connect all four Cortex-A53 CPUs to the APSS
clock and CPR power domain. This enables CPU frequency scaling, with
each CPU OPP requiring the corresponding CPR voltage corner. Use a
standard OPP table to describe the CPR performance levels.

The cpufreq driver uses the SoC ID to select AC or HK frequencies. AC
supports up to 1.3824 GHz and HK up to 2.208 GHz.

Pass the speed bin and fusing revision to the controller and reference the
TCSR register that supplies the firmware CPR mode.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 136 ++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index d3ac8a6e3493..e240a223b3dc 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/clock/qcom,apss-ipq.h>
 #include <dt-bindings/clock/qcom,gcc-ipq8074.h>
 #include <dt-bindings/clock/qcom,ipq8074-cmn-pll.h>
 
@@ -45,6 +46,11 @@ cpu0: cpu@0 {
 			reg = <0x0>;
 			next-level-cache = <&l2_0>;
 			enable-method = "psci";
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr 0>;
+			power-domain-names = "cpr";
 		};
 
 		cpu1: cpu@1 {
@@ -53,6 +59,11 @@ cpu1: cpu@1 {
 			enable-method = "psci";
 			reg = <0x1>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr 0>;
+			power-domain-names = "cpr";
 		};
 
 		cpu2: cpu@2 {
@@ -61,6 +72,11 @@ cpu2: cpu@2 {
 			enable-method = "psci";
 			reg = <0x2>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr 0>;
+			power-domain-names = "cpr";
 		};
 
 		cpu3: cpu@3 {
@@ -69,6 +85,11 @@ cpu3: cpu@3 {
 			enable-method = "psci";
 			reg = <0x3>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr 0>;
+			power-domain-names = "cpr";
 		};
 
 		l2_0: l2-cache {
@@ -78,6 +99,83 @@ l2_0: l2-cache {
 		};
 	};
 
+	cpr_opp_table: opp-table-cpr {
+		compatible = "operating-points-v2";
+
+		cpr_opp1: opp-1 {
+			opp-level = <1>;
+		};
+
+		cpr_opp2: opp-2 {
+			opp-level = <2>;
+		};
+
+		cpr_opp3: opp-3 {
+			opp-level = <3>;
+		};
+
+		cpr_opp4: opp-4 {
+			opp-level = <4>;
+		};
+
+		cpr_opp5: opp-5 {
+			opp-level = <5>;
+		};
+
+		cpr_opp6: opp-6 {
+			opp-level = <6>;
+		};
+	};
+
+	/* HK and AC speed grades share corners; the SoC ID selects OPPs. */
+	cpu_opp_table: opp-table-cpu {
+		compatible = "operating-points-v2-kryo-cpu";
+		nvmem-cells = <&cpr_efuse_speedbin>;
+		opp-shared;
+
+		opp-1017600000 {
+			opp-hz = /bits/ 64 <1017600000>;
+			required-opps = <&cpr_opp1>;
+			opp-supported-hw = <0xf>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1382400000 {
+			opp-hz = /bits/ 64 <1382400000>;
+			required-opps = <&cpr_opp2>;
+			opp-supported-hw = <0xf>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1651200000 {
+			opp-hz = /bits/ 64 <1651200000>;
+			required-opps = <&cpr_opp3>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1843200000 {
+			opp-hz = /bits/ 64 <1843200000>;
+			required-opps = <&cpr_opp4>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1920000000 {
+			opp-hz = /bits/ 64 <1920000000>;
+			required-opps = <&cpr_opp5>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-2208000000 {
+			opp-hz = /bits/ 64 <2208000000>;
+			required-opps = <&cpr_opp6>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+	};
+
 	pmu {
 		compatible = "arm,cortex-a53-pmu";
 		interrupts = <GIC_PPI 7 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
@@ -848,6 +946,44 @@ watchdog: watchdog@b017000 {
 			timeout-sec = <30>;
 		};
 
+		apc_cpr: power-controller@b018000 {
+			compatible = "qcom,ipq8074-cpr4";
+			reg = <0x0b018000 0x4000>;
+			interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&xo>;
+			vdd-supply = <&s3>;
+			#power-domain-cells = <1>;
+			operating-points-v2 = <&cpr_opp_table>;
+			nvmem-cells = <&cpr_efuse_ro_sel0>,
+				      <&cpr_efuse_init_voltage0>,
+				      <&cpr_efuse_quot0>,
+				      <&cpr_efuse_ro_sel1>,
+				      <&cpr_efuse_init_voltage1>,
+				      <&cpr_efuse_quot1>,
+				      <&cpr_efuse_quot1_offset>,
+				      <&cpr_efuse_ro_sel2>,
+				      <&cpr_efuse_init_voltage2>,
+				      <&cpr_efuse_quot2>,
+				      <&cpr_efuse_quot2_offset>,
+				      <&cpr_efuse_ro_sel3>,
+				      <&cpr_efuse_init_voltage3>,
+				      <&cpr_efuse_quot3>,
+				      <&cpr_efuse_quot3_offset>,
+				      <&cpr_efuse_speedbin>,
+				      <&cpr_efuse_revision>;
+			nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+					   "cpr0_quotient1", "cpr0_ring_osc2",
+					   "cpr0_init_voltage2", "cpr0_quotient2",
+					   "cpr0_quotient_offset2", "cpr0_ring_osc3",
+					   "cpr0_init_voltage3", "cpr0_quotient3",
+					   "cpr0_quotient_offset3", "cpr0_ring_osc4",
+					   "cpr0_init_voltage4", "cpr0_quotient4",
+					   "cpr0_quotient_offset4", "speedbin",
+					   "fusing-revision";
+			qcom,apm-ctrl = <&apcs_glb>;
+			qcom,cpr-mode = <&tcsr 0x6008>;
+		};
+
 		apcs_glb: mailbox@b111000 {
 			compatible = "qcom,ipq8074-apcs-apps-global",
 				     "qcom,ipq6018-apcs-apps-global";
-- 
2.56.1

