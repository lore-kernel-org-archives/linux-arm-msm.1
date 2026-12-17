Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524191;
	b=0VY55OZqcRAxk7WeoUJwxrsQl8G6vG7eqGVSlsiaATrArM9CLVdvjr+9bphJyjbrsdw4
	 yd8r9NP5hF67Aile1BaNTlhT1QXpC+Msocr/9V5ywZcxIclGzVEvCZUMmKCZ0h4G3pNFQ
	 6vIr3Er5Qwt68sKxyr2ZAUfLEVG7QzVPO4ZdNGFQz/FvYG5Icisef2ENmF/15Cv6AaWvp
	 7ulgOYRYTjPcgtuF2+w0oB+2B9KVOZiULsyAJtW3odew9YtBUrXbcrK9VxYeSMYbGRtUC
	 Td9Rh1HIr1tpvKXbOc734ZX9p0ORlEZuIIOyXct0qbeEeGb/qW8T0Kz6GBneO8+DYYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bqnfHiKE0+ZIJ4YNdI2ye26oeXlcORwTrwzxnkt7rzw=;
	b=zDr/pBQZfnTJvCXOoVqX18HNmLLg5nq52KBoWielHVoV5tU2lh4PlWQTHwjducpZXNPI
	 R24QcDx4/EgSswWb/vUP/n3VQXATDA81Z4HQsv72qFZrF+bO7INvSdNiuLxofrfp5gXxm
	 kpAoaY0TFlPxznb5txmiVbmwiD7PE1bsS9Dd4Glq8AcggrnUs6Zj3rQjMFYu3B2KE9Mm2
	 U6zaaDxK1lj+rJJq+K5qilMY4zD2JVn4mobfQnZ3RaRN3CEJUlsSzZAvPoL8r3Ql4J5iY
	 GNzqiMyQ7wgmTjJ9Ycz2BwsNtjK7/qxYEFsEMcTE1P5KXSTtclB45xUPayrMbGvmYCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CieCwGqV;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A7A606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A7A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CieCwGqV
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c559e9bf774so135534366b.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 08:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524190; x=1798128990; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bqnfHiKE0+ZIJ4YNdI2ye26oeXlcORwTrwzxnkt7rzw=;
        b=CieCwGqVt3XE2bAhI8exqIXVIX9zUvK4b+faVeLq0532YU1c/fFZ8stTpQRdJS11HA
         whTFgQ2j8Ac2+O3Q5Ww4rDKAIIAexCC6NkTG9dyp8GnMG+K6W6kQD5t+DPtX/BS0HKXf
         lcTTmnSUiEnFM9dTdTh00OhAewcfRc4T2H9vhVIxESqLN/MZRDlGLpV123FKvOT+tlIc
         zKvtxiNegA3yTgLWsSU2In01KASNNOAmYwJITdb/+AFDqiFMMhmAwSmDqcr1xIN+0ZrH
         EbAEmthbcu2YQbXFxDtUHyE5y273xtfunDprPTHldBRATi11VvQrS1AZNzO84KHHE6t/
         FGUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524190; x=1798128990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bqnfHiKE0+ZIJ4YNdI2ye26oeXlcORwTrwzxnkt7rzw=;
        b=E+hWmtsriAOboM7DNmzRp13S9ALNY1I3Xjgq0qTakb1fCcN9XQ7CSyIBGGtlLgD3LG
         3NIiOX9rvoct3XhfZeKjzdCH9u5vJycaGO6Eys0DNoOudYeSLbk9nbCX51Fvfr+itzxO
         13kKbhexZdrNrZnKfm8UM0JduInRX6Tt0jM5OxjFLa+VXJFfDO7Z9IfFm+RLCqZ4JJSm
         JNES5NbYzN8kaelboEmkjKBrtd+TW2qiIIipqy/u+j5n6SL/vM394LRVMsZoMelHj44D
         Hjmd0W3AN++kZ4I6/rw0zEJ7nJxtQBXs96oXf6IQEXJc5xpArdftwLpSAYAQ9XR8qBtE
         BJUg==
X-Forwarded-Encrypted: i=1; AL+hErEXkPwUcgInC3diOYp/5oKGoPZrB25Nj7/pIRYPDgOLF4P5psCUfFmIqQA1q+e+O+Ea14MsKFhyaduqhqzH@vger.kernel.org
X-Gm-Message-State: AB4q+uHxEhqOrUNaJnJUGrPIzKW2Ju7yOtASc5SXSyz53xjTYdkAmV/f
	5u7GT05i5xN0BiCUxlWUT4xc3CNzfICVXcAdNhIeEoqSvtv81cuFE7wF8y+6VlE9Ag==
X-Gm-Gg: AZFdTZetWfyxRs8bOOvmKWMcy+eBu7TF2gHQwy/GzXpMG+mc6MLAFdGNAiEZpS2XEQK
	muYYDkHZShTAfG5YR40IgkTjwv6aP+mIdgNfe9oVp+DUbCUHP84mTxB7HzV/pPIM08wzrl1ts90
	M386tkEbTzvGxN3eJk1BLbg/S5SQk0V8ulAjp7zDI1infy5/UxKV3W0qveBoSFJp045/zZDGqnF
	r8QIlZLQwzJ39CQZk1pPZNXted0tEAZZklUkiuBk7HkodJtkOs8VVeuAyV5V1wke2hIvbTvQc4S
	BUfTAlkvsY0+X88hH+S3sjo6sDx2jkDam7urwo4bzFcaZ3Kyza/07YsWvs3T2bmYmh2BFiYU/jx
	ZDwPWeahqO6uZG+kqZ+HlMbKp+nwXnHiPXT8uIIY8sGI0FqMSiZmKrLTKEVu+DjYv5SCtZXXJ2z
	/FWqQ44uGGI7dCysJApW/gKw33VnfBbsOuy5CqsmHbVvspO6Var2pUqJv0PBKWlZUtukmYgX9Hc
	ziKB53cqqGRlqrG9Pr9ZhmOBiwK4/kkIP993czN917X4DRHsjCyVpZ0J9dNcRWY0gfcM1SEv+4j
	VJukONGAzF4wBzvxCKVZ+K8qY+uivwDIsLGDMx/Ibi2ANLDy03/vBZoVzklusv982DYPc3tFWUs
	yw01+dOedBnY6teFwGOf7Wt5fhuE1rwfli0f5o1PEzUx4RPSC50+uY7sZ
X-Received: by 2002:a17:907:c20:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c56a36db38cmr187930966b.28.1797524189573;
        Thu, 17 Dec 2026 08:16:29 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefa4sm190003266b.53.2026.12.17.08.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:16:29 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: sm6125: Add cluster idle states
Date: Thu, 17 Dec 2026 17:16:28 +0100
Message-ID: <20261217161628.18833-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Switch SM6125 CPUs to hierarchical PSCI power domains so the last active
CPU in each cluster can request L2 GDHS or L2 power collapse in OSI mode.

Downstream trinket-pm.dtsi specifies CPU mode 3, cluster mode 2 for L2
GDHS, and cluster mode 4 for L2 power collapse. With the cluster mode
shifted by four bits and affinity level 1, these give PSCI suspend
parameters 0x41000023 and 0x41000043 (matching agatti.dtsi for L2 power
collapse). Latency and min-residency values come from trinket-pm.dtsi
(matching sm6115.dtsi).

System power collapse (0x42000343) is left out for now, as it requires
RPM notification through MPM, which is not yet described for SM6125.

Tested on a Xiaomi Mi A3 (laurel-sprout) running a 7.3.3-based kernel:
PSCI initializes the CPU PM domains in OSI mode, and pm_genpd idle_states
confirms usage and residency counters incrementing for both states on
both clusters.

Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
---
Depends on: [PATCH v2 0/2] arm64: dts: qcom: sm6125: Add cpufreq-hw and
CPU idle states
  https://lore.kernel.org/r/20261125215550.1834075-1-majidhhdri@gmail.com/

Prepared and reviewed with AI assistance (Claude, Gemini, Codex) from
downstream trinket-pm.dtsi and upstream sm6115.dtsi / agatti.dtsi
references, and verified on hardware.

 arch/arm64/boot/dts/qcom/sm6125.dtsi | 122 +++++++++++++++++++++++++--
 1 file changed, 114 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm6125.dtsi b/arch/arm64/boot/dts/qcom/sm6125.dtsi
index f30f7b16db6a..4ba29fec58d8 100644
--- a/arch/arm64/boot/dts/qcom/sm6125.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm6125.dtsi
@@ -44,10 +44,12 @@ cpu0: cpu@0 {
 			reg = <0x0 0x0>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd0>;
+			power-domain-names = "psci";
+
 			l2_0: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
@@ -61,10 +63,11 @@ cpu1: cpu@1 {
 			reg = <0x0 0x1>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd1>;
+			power-domain-names = "psci";
 		};
 
 		cpu2: cpu@2 {
@@ -73,10 +76,11 @@ cpu2: cpu@2 {
 			reg = <0x0 0x2>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd2>;
+			power-domain-names = "psci";
 		};
 
 		cpu3: cpu@3 {
@@ -85,10 +89,11 @@ cpu3: cpu@3 {
 			reg = <0x0 0x3>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd3>;
+			power-domain-names = "psci";
 		};
 
 		cpu4: cpu@100 {
@@ -97,10 +102,12 @@ cpu4: cpu@100 {
 			reg = <0x0 0x100>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd4>;
+			power-domain-names = "psci";
+
 			l2_1: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
@@ -114,10 +121,11 @@ cpu5: cpu@101 {
 			reg = <0x0 0x101>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd5>;
+			power-domain-names = "psci";
 		};
 
 		cpu6: cpu@102 {
@@ -126,10 +134,11 @@ cpu6: cpu@102 {
 			reg = <0x0 0x102>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd6>;
+			power-domain-names = "psci";
 		};
 
 		cpu7: cpu@103 {
@@ -138,10 +147,11 @@ cpu7: cpu@103 {
 			reg = <0x0 0x103>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd7>;
+			power-domain-names = "psci";
 		};
 
 		cpu-map {
@@ -182,6 +192,44 @@ core3 {
 			};
 		};
 
+		domain-idle-states {
+			cluster_0_sleep_0: cluster-sleep-0-0 {
+				/* GDHS */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000023>;
+				entry-latency-us = <360>;
+				exit-latency-us = <421>;
+				min-residency-us = <782>;
+			};
+
+			cluster_0_sleep_1: cluster-sleep-0-1 {
+				/* Power Collapse */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000043>;
+				entry-latency-us = <800>;
+				exit-latency-us = <2118>;
+				min-residency-us = <7376>;
+			};
+
+			cluster_1_sleep_0: cluster-sleep-1-0 {
+				/* GDHS */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000023>;
+				entry-latency-us = <314>;
+				exit-latency-us = <345>;
+				min-residency-us = <660>;
+			};
+
+			cluster_1_sleep_1: cluster-sleep-1-1 {
+				/* Power Collapse */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000043>;
+				entry-latency-us = <640>;
+				exit-latency-us = <1654>;
+				min-residency-us = <8094>;
+			};
+		};
+
 		idle-states {
 			entry-method = "psci";
 
@@ -228,6 +276,64 @@ pmu {
 	psci {
 		compatible = "arm,psci-1.0";
 		method = "smc";
+
+		cpu_pd0: power-domain-cpu0 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd1: power-domain-cpu1 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd2: power-domain-cpu2 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd3: power-domain-cpu3 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd4: power-domain-cpu4 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cpu_pd5: power-domain-cpu5 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cpu_pd6: power-domain-cpu6 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cpu_pd7: power-domain-cpu7 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cluster_0_pd: power-domain-cpu-cluster0 {
+			#power-domain-cells = <0>;
+			domain-idle-states = <&cluster_0_sleep_0>, <&cluster_0_sleep_1>;
+		};
+
+		cluster_1_pd: power-domain-cpu-cluster1 {
+			#power-domain-cells = <0>;
+			domain-idle-states = <&cluster_1_sleep_0>, <&cluster_1_sleep_1>;
+		};
 	};
 
 	rpm: remoteproc {

base-commit: 457855803966543b2fa0d6407e87df50820ec572
prerequisite-patch-id: 3fa224cf152930c63b3564eee347d30c16596a6b
prerequisite-patch-id: a740a349159822f05fcb435999df867154c352a0
-- 
2.56.1

