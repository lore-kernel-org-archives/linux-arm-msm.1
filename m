Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160954;
	b=cMfGRI8c0W+Eq7S0/bI6IHLgY+9rOjEpq66tUyrLVKht+0T2hecCp4PQxmicdZA4NLCO
	 jFEOuG3CqrSFDUCOubQi9JKyqbwpvZCitLGuP+wAVG+CsgXWyjc9rn5panxvgZbnGLPb0
	 EgawG4UjyFRzcCq9AdV2cFcYt0Pjc/cAiB1ACBe3r1J5mnPoOZ5W6v2cLnlObT5yCZY3h
	 yJHsbMtvYRs3O5L/TRbc3pWj+s0ouZZO5wDOCpr/NmJoLe5IX6zkuhCy76Q56CMcmcNKP
	 C681++ykRYEoSUBVuBgVd9xKmeJyyoFHSAbqgC3vODQD5v32q80UBFdwkiZo4d6bB2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=daJzuC0S1F9lQ+Gik0xg7yRUaH0O8D48Fi0pw3HSkNs=;
	b=wWoqdZ6G8ftdrbvwqGaG0ZrvQq0B/yJ2pEwdjkGsVwvM1EZrI5zM4X0XJMDT9JXSkpJF
	 JQ5LK47A1yGE10gEGs9idCUxDOf3iQSVUG+l6zn3FnYL+k1UAKBganHZ1jsB+kx7d2Dhj
	 Wf08Qh3Pf793Yk2vhIM5ZoPEpmnDxoyWsXSs9mAJEUTTmHD8FI4DWlpUk/arWtnwoa0x6
	 CFojlNLpTy4l5e09POzfx/dgxvxWSf+uq6tXQHiQKTh2I57qou06e9zzb88HNuZ3Psz7A
	 5HqkfgDyd4QZNskIGeXg8BoyyvcB5gyYh/BnRvRXTfd/2Ia3YTw0bAm92Su4hUmhJbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMpal1Fr;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1E49606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 21:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1E49606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMpal1Fr
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso62509715e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160952; x=1796765752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daJzuC0S1F9lQ+Gik0xg7yRUaH0O8D48Fi0pw3HSkNs=;
        b=XMpal1FrbmvbOlvRlJMZk9HqqAgK1szMkIVb0KXqj6p8eIz6StSj6Jw2PEk06wRXfo
         5rE3Lw+YaduEU/JsVsB+rfbg22/l+OKV63PsoWllEUU24s1VxX9D+aSKhcRUra8LnOvR
         yCIcd9jZS740HyYW5y5yc+ljg8r7Yp2Eaba8h5yA0AgGM55JykfFX0b2RWl6fZFr6J7m
         A9ifDmxUYsy0U2geGbvHqC1C/vxq1bq+lYHbyKivqWD2eG29qre+fBIZunwjOGgtEsOT
         PNBzFrlldBXVRpKGw7rfLIYom0mPtghYlv0sjH3aUjUxd3rE834OacuPJTVplPvQGeuJ
         CDPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160952; x=1796765752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=daJzuC0S1F9lQ+Gik0xg7yRUaH0O8D48Fi0pw3HSkNs=;
        b=ONhK8+bnLe8E3zax7r76JYY3SEsESLJ8MXZ9HU8HE//H+J5torCQly7SANyVabl/09
         KMqF3nrXBrArAqBfTYBriyTg2VQe3b3m+ioT/mli+dIvvwkbAQBbRnu718tahY2JpqPh
         ExGsk3XRqFqXuWWzKO+UpW1ru5DuJAxV+UZ+VwQg8YNNdMezn2mSt4wo1Gy3/qudrQgw
         EyhW0b6+u4M9rm32AWrKI1x7h6jp4LDFuP4UTupiD9ILBOK6YrMmvlZa+oGyiD5KdRPQ
         cj1Msdse4Z6D2ZSBKBEWRclC2HF9L87YgIEk4Km+RLvv9QHiRyPdjjPXoBa21Az45EjW
         LemA==
X-Forwarded-Encrypted: i=1; AL+hErGNOoJew9RXvYSM3X1ZgQPbNSfI1kXVAFg3ny/Z7WkJjrDo+IvyHp2FmVs/uKxZPgUnsjDxV1KPl9MjKCq4@vger.kernel.org
X-Gm-Message-State: APuU4Z+5bUasESjRagERED9hWqTHO/aUz4xHUitwJI3c4Y+zwp94p4jC
	KjGVxigxPExQ2tw8dQxksnGhxGM0v4c/jh2mlc5HscMlO1lT1adi7IWp
X-Gm-Gg: AZFdTZfZUPFpf+oErBhWVGNS4xxg7fKxKWEiQApoKntLnunvW1GE3x+TTMz5c+B8Tky
	eMAMajP/79wV5IWnVmM/3gGX5jOIEHN6lKseM63fRyA4jA3FF9V5MA7spit8ysoWbFiKpIdWwHz
	YUChL95QmgrlEmKsRpk0vQMiW3s+QST0M1UjlHyD8Y2XBqxtAdLQItzHiZ2eycDXrYkXejNpFnB
	+Mw26sHzAhm9qlF/bqwtNqmdBYxa/YW6ervn+T4XCugKhLZ6lJJzyLvP8reueUz41KJoSZBEJqU
	iU/9qP3Dl8xu2SRZ3I2FL5bpvj+LlhI10SGgb1R2qGVNETsUlCsB05bbbbTIO6LF0g+M6gf3yq4
	B3nGXdW9vK0VkaFS77q8kQhDSs2IfJje/+z7mZfBbnYx4LN4Dp5bjwQuPffS2lOXkkcHAP/aLS5
	UIU/q4pWnYg2+5tBdKRLX0V7kX/hFJynxCG2qQwNCQ0LbefetaPz8cvVPUnPwr6URkkTDPs/k6N
	3SHMn/obfybysaeT/38VuYMRrtBu8Fmp6fluHinUF6+AyQpuAF+rENjlmGoIYGgiBThG75QKMZd
	a4TG7y5wbig7gfGjSABnxTRy6bLxzfJA+SNhbJ+OyKm0iGmXH0PX1skyXo4QDuYS1y11D/Nuyw+
	NaeneJf1TLYerzg+sS4kzbfKuJy0qWXitgxPnBdgE4ChE9gURmxYhE5Th/dwne+ml9VNn6Y1j+b
	obvxD3IfpldMGtMeXf6s4R1SFUSIkQB/vD
X-Received: by 2002:a05:600c:8486:b0:4a6:4d6b:a840 with SMTP id 5b1f17b1804b1-4bb88819468mr771682045e9.31.1796160952123;
        Tue, 01 Dec 2026 13:35:52 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:51 -0800 (PST)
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
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 6/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
Date: Tue,  1 Dec 2026 22:34:19 +0100
Message-ID: <20261201213534.343361-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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
each CPU OPP requiring the corresponding CPR voltage corner.

The cpufreq driver uses the SoC ID to select AC or HK frequencies. AC
supports up to 1.3824 GHz and HK up to 2.208 GHz.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 138 ++++++++++++++++++++++++++
 1 file changed, 138 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index 3859c54b5ee4..025810e8c046 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/clock/qcom,apss-ipq.h>
 #include <dt-bindings/clock/qcom,gcc-ipq8074.h>
 #include <dt-bindings/clock/qcom,ipq8074-cmn-pll.h>
 #include <dt-bindings/net/qca-uniphy.h>
@@ -46,6 +47,11 @@ cpu0: cpu@0 {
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
@@ -54,6 +60,11 @@ cpu1: cpu@1 {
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
@@ -62,6 +73,11 @@ cpu2: cpu@2 {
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
@@ -70,6 +86,11 @@ cpu3: cpu@3 {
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
@@ -79,6 +100,89 @@ l2_0: l2-cache {
 		};
 	};
 
+	cpr_opp_table: opp-table-cpr {
+		compatible = "operating-points-v2-qcom-level";
+
+		cpr_opp1: opp-1 {
+			opp-level = <1>;
+			qcom,opp-fuse-level = <1>;
+		};
+
+		cpr_opp2: opp-2 {
+			opp-level = <2>;
+			qcom,opp-fuse-level = <2>;
+		};
+
+		cpr_opp3: opp-3 {
+			opp-level = <3>;
+			qcom,opp-fuse-level = <2>;
+		};
+
+		cpr_opp4: opp-4 {
+			opp-level = <4>;
+			qcom,opp-fuse-level = <3>;
+		};
+
+		cpr_opp5: opp-5 {
+			opp-level = <5>;
+			qcom,opp-fuse-level = <3>;
+		};
+
+		cpr_opp6: opp-6 {
+			opp-level = <6>;
+			qcom,opp-fuse-level = <4>;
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
@@ -902,6 +1006,40 @@ watchdog: watchdog@b017000 {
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
+				      <&cpr_efuse_quot3_offset>;
+			nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+					   "cpr0_quotient1", "cpr0_ring_osc2",
+					   "cpr0_init_voltage2", "cpr0_quotient2",
+					   "cpr0_quotient_offset2", "cpr0_ring_osc3",
+					   "cpr0_init_voltage3", "cpr0_quotient3",
+					   "cpr0_quotient_offset3", "cpr0_ring_osc4",
+					   "cpr0_init_voltage4", "cpr0_quotient4",
+					   "cpr0_quotient_offset4";
+			qcom,apm-ctrl = <&apcs_glb>;
+		};
+
 		apcs_glb: mailbox@b111000 {
 			compatible = "qcom,ipq8074-apcs-apps-global",
 				     "qcom,ipq6018-apcs-apps-global";
-- 
2.56.1

