Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462546;
	b=YXpc8eCYr4SIxiGTTf4ChYoZF11QF5V3htRukVxhTrirEGVQBJxC5gHe+KEx+BZePbXY
	 AfFhFVvy32UW/qhKJJOmLFZ8S5VoRLM+aZtbD6J6uEK2tyyCFTn6vQaUsP8PMq4Pcag29
	 UoAVGwVp5sOBMmPgIHNszkCUpjxV40DmT2fk/yhcD1dAYrtKq2BsarcVlxCbAC/ccHZuw
	 9DHp0MK2wnd7NHKrb317R3MHWmOEWjCRzgA9dCLQwKBEr8Jv+4epenzngsFe0xMqf5p4/
	 /u7/jBsy/1uA3OkpRfBFLifZV2lwPNXKSzj5K61GQOQfiRcBO/S0v8t6ve/MbWkzJvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HyqH6UjRZBKICYdf0MrI/Tv5mOe7+RG5B0ePtgQ9pqI=;
	b=Q9XkEgEG7SotbOhVkcR03xPaTkMtk2Ev6ozsetpkiGJlvCG7PYF1a5KOjjnvhjULpTTV
	 FeVhIrbdKrkMR8NFRENa5M0voLuRw1ca+aUvCFk+9i+g9EpbMH8lSfRGz/pMIZtoXsHRb
	 MFYxQgAtNV77f4ZW/CrCGEh7mJmc+RTUqYmTk3+f2lOao7aXGfgQa/ZhvTNyw1RS757AZ
	 MwdC06aPzpDNjluZqaMR0YE5VNfYYW1yWEAGa97iD3I18mKgo/Rql1F+BEM5ut9Njwlvs
	 EGGOslVwxroPOJ5s4aA7Se3LmYSrWkh/oGypYH+GJBY+JfJ/U8/YWVnBpCTPMQ9H4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXAAC2uo;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3FA60A2624
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 12:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB3FA60A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bXAAC2uo
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so37043615e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 04:55:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462544; x=1799067344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyqH6UjRZBKICYdf0MrI/Tv5mOe7+RG5B0ePtgQ9pqI=;
        b=bXAAC2uopiyCAz1bK9wmEoNH19WPxxQmeCqDgkJu+kaxniVGm8zEX++jKectSLpPPp
         G0py4Vl55o104BQFTdDqig4mb0haKggzxTDvC9m+O+7XyzyPVBKkw2MER2bac0ExNdlg
         wrgreMXd+FwablgnFUQlqywIMRDKW0mEQGw44pMwh2BmCI7npam7IHPKiZxfYhiR11V7
         xj8mQlMZ6klExubybekgsLYZ/QY7EGL96WEK8hTgN6hu9vJX+bp+t0+cxqKtKkQH/6FP
         d4WUwfAV4l7DKUEWE7OJYj3UVaRwz8qK6+nEfLLrILIciN9XgojgU8qzp27PpL97geef
         tP0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462544; x=1799067344;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HyqH6UjRZBKICYdf0MrI/Tv5mOe7+RG5B0ePtgQ9pqI=;
        b=TTUfxVsOU/WQL49BavsJpggNaGC/iVbSUcsI0WeAavSAhkOf5steUIVCMUjRCT+Z7Z
         aFm/NU+UqgaDKxy8QL6oLDbOq5vWv9MAhhcp0XExIiaCRWgqFzXHjKhxBYaKLqk7qIpC
         3crNbT+FzfSo5EbKV1//RoS6Xjpq8w02FPG8uXa0KvEd9CxkrAFNQ0fv78wXU/kN6fSP
         B9XYUe9+qHFBOMlWyT7lz9Q/my3qDKpdCBBl7b1cg6obz/hL9tHOID6tG0anBb2RfktW
         r+6y0N9ZmkpokBaFnb7OkJ3pNgQnIoMaZVyjwNvszFqnAS7NRU8X9emRRag/1Gmcrbap
         4gvQ==
X-Forwarded-Encrypted: i=1; AL+hErHA2c4OnPJFaNhCY85JHbqOcI22sSqiaIbbThX7O7m3Gg8iCRTT8Fio1FO0+47ajBvrKaI+m85IBaoaZsBQ@vger.kernel.org
X-Gm-Message-State: AB4q+uELBuj02KacAUBJStIRmupYyk3SO+rA98Supgh7Eq713FcBzg6j
	UbeRLapOjIV9e+w9+iwqSIYhsVe1bgJ1L35ZLSRpZF8LKlNoA6cFnMyW
X-Gm-Gg: AZFdTZdhflMErzv1Y7rlGAzF/7Rcg5aic/H+NlK55IkYLYG2SxArXTa9HxlpvfnY34s
	wth2xoFzHK14LXTGR+MZIXS1HYmbwDZBkZ2MJhdrSUsjjoe3dtjL8YdzpE7qy55ofChV6iQMpI5
	ZTntnwJ8jXgsHlXzsD3n8+BecwCVi0GuPpQk5dG+6oA0wf3PdqgIw3/wSe/gqbDwOmct8NcaT4Z
	SYF9cnSf+q03utteFfw3X+9UZv6Lyq8JMn7Fy5T5uiSOiQ2avh5njT+/b5peBulBjP0zgUHQUZ3
	d0V+uRnXYtcrDCfRpL2qG0SmKm8aGVu0hi1GzLOM6niKiyhOCM7T3PScEBZRpXfKpAmY1lQT4S+
	LY20XjyjQW7BBTb77iQLjjqU6Bu7gifI80j+mnp+g6g/AiMT7C7t+3knCiUNs6ESxJd3RL8TC4L
	3xklwb6f7r78aKXH+Y6nufooKxD1wWFsKk4h/9zkkJurcSV8Wj30AUSOLMHyqh0yPePqw6xQAZw
	mkxMrEmg8Z228glSdwQo0IA24I+YUtqhclVxysMdjfocv01N6lv0f4SvGx8h4CBH4NP9z/cb8f1
	hraJyPXYtnvar2BoUxB/Ee9OfUycfZkCaTnQUeTWlWkaZUxCCy3bc7S9vuyPLUEnaC1cv0h/phN
	jlTuF2Fq6VWh8BStInveFXLzaYCJ7mIu1467BSmVGpkyTser3lnKisXsc//ZcLStKJMoinkoNC/
	qfnvPksdgYIJalBZ11BGjPpDWVJ041UYd8lb9GlIuZsPNQpkKxEbglRYTGPTVBNY+oWbjBzTKiK
	b1P
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr307075105e9.6.1798462544328;
        Mon, 28 Dec 2026 04:55:44 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:44 -0800 (PST)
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
Subject: [PATCH v5 6/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
Date: Mon, 28 Dec 2026 13:53:57 +0100
Message-ID: <20261228125528.482525-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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

Describe the IPQ8074 APSS CPRv4 controller and its voltage corners.
Connect the controller to the APCS array power mux, provide the speed
bin and fusing revision, and reference the TCSR register that supplies
the firmware CPR mode.

Connect all four Cortex-A53 CPUs to the APSS clock and CPR power
domain. Map each CPU OPP to the CPR performance level required for
that frequency so that CPUFreq can scale the voltage and frequency
together.

The cpufreq driver uses the SoC ID to select AC or HK frequencies. AC
supports up to 1.3824 GHz and HK up to 2.208 GHz.

Leave the controller disabled until the board supplies its regulator.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
Changes in v5
- Leave the controller disabled and move the S3 supply reference
  to the board files so the SoC DTSI has no dependency on PMP8074.
- Move this patch ahead of the board changes (previously patch 7).

Changes in v4
- List clocks before interrupts in the CPR node.

Changes in v3
- Set #power-domain-cells to zero and drop the domain index from
  all four CPU references.

Changes in v2
- Use a standard operating-points-v2 table and drop the fixed
  qcom,opp-fuse-level mapping from DT.
- Pass the speed bin and fusing revision cells to CPR and reference
  the TCSR register that reports the firmware-selected CPR mode.

v4 https://lore.kernel.org/r/20261224164554.970498-8-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-8-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-7-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 136 ++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index 1771130f9d5e..83c3b33d4337 100644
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
+			power-domains = <&apc_cpr>;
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
+			power-domains = <&apc_cpr>;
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
+			power-domains = <&apc_cpr>;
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
+			power-domains = <&apc_cpr>;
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
+			clocks = <&xo>;
+			interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+			#power-domain-cells = <0>;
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
+			status = "disabled";
+		};
+
 		apcs_glb: mailbox@b111000 {
 			compatible = "qcom,ipq8074-apcs-apps-global",
 				     "qcom,ipq6018-apcs-apps-global";
-- 
2.98.0

