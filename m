Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130776;
	b=cJy8Pmyqsby7ZWFyVZfAwzceIgb/e/r8gNfa34VytOCX956kP2qBQs1AD2ZlNDBOTdiT
	 OIBmk94zxZZrIrboMp6CvQpd0e/KypCJEOyhOWyR4otkByfAF4o7/iOo+QKfnylcbTbwa
	 BT4374Yduvs+fY6LfjMz0nt2z9Qg/aCsEXE0QjMOLj6WiTpsxB5bJF5/XB85A/vj2bUjm
	 GZUtFQKQnHYP7y5kHTwIs6HSBVaYvo6b/GgRsR0tgrz9XnRrGZaJ4v1w44277Zx5rE639
	 MakGuWtiV8Vdw7jhuweCH233Xbfe3+53D50x++EHRX+5mAucj3mvRFoS5ZPDVcvScBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8cdMVD3oQYl5ZOfFLuejMmlIdypWZz+l3dhvdst888U=;
	b=qB+1CbZR+3uf1SLbJVGLodJ1CyT2SG/JCibIgwc1VNxxTR5LIHDo+s6kC4T7JB6P/Unu
	 8XSHpEZbnb9Tprxac2Xwri6DdGlWXo12fNMCr+/nJpSd2ICe1GJ1FRsa15l0jkXCPBBqH
	 dOH8yTpDR8FbhDYFQvIascrmrzlpSO6qFEajvWdFByDQUUjGqTHHl0KW8czhd2fgiq74h
	 G94ZFGleGyzcUkgolp4Dae69uo4+WOu+eg5AORbcBU6JRLoIRp+HJlkck2SkGzR/R0ImJ
	 eGmUAALSWNte2suu70dw1EXW6DpEG4aSymUZr3UOUXmd9mOvTUPKWvEfyxrwpYOdl2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hG4+THUA;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EC9606A680
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EC9606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hG4+THUA
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so27842055e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130774; x=1798735574; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8cdMVD3oQYl5ZOfFLuejMmlIdypWZz+l3dhvdst888U=;
        b=hG4+THUAmQC86O5wRAkaEW8oaaPFHScXryjXtbxoat0AQz/00QvPTR3d2sg/+1SPkA
         R+NHC3Np8zzcQLgHVcTu2w202jd6dQqMBcVSxM+ibBSLgiNIaCQSuFwApEc3JwTMXO1l
         7v8jt11pUpEmSLjaey/16tsgJbkJrmu6P2yUyR3o9vc/Sw9dX0qDQ4BRbfB6LaBbDdu8
         DbWqPoAM3mE9w8MHDrS+gHb6ruKnASabaAkeMlhX42JnB9Jnyhp8J4xuQs6gIWSzflY3
         es49ow2fzAlx2vtf99sL4Aw0vGtQM/8C+h14HM5s9C5QP3rSOUk5pU6kJe7HdjcoPmOo
         FRmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130774; x=1798735574;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8cdMVD3oQYl5ZOfFLuejMmlIdypWZz+l3dhvdst888U=;
        b=HrANAB81KNFJ42DkjukKbHsL0PHX3EpEuUdoKMtRWAfeGuWqHxPb7ircZ9CYMzV7x+
         5bFVryHoTVLKNetVTT0UjLSozYaVWXC3v+u1Y6O740WQhKhQxl3O9NxOuU1WDGugWvDc
         w9IY3kiGdsC2nPyuHRG8ueeh8txdbsqMOFJ2dkBh+CDRy60bXfKqZIBv87szpV36CR4+
         dgr0cWQe1L1QVe1TMK8VDFrhRUatha0wwT3ZjfamOvqVtUTFmrpBX2lQrMzSCB9eTX1U
         aZ8JPlqPBvywNVVWLJXsKLiLZP1Tjmw1ekyrBZlJSKgqQVOhb4tIvA1ayT4+Jujij887
         J+Mg==
X-Forwarded-Encrypted: i=1; AL+hErFnTn8Pc3rbMU6/xlBfAclcSJ7kMG0MBI9pKrBXMJlx0td8PeTjROqzUQkNEYByNc6vLyOjzQR3YJQd/f62@vger.kernel.org
X-Gm-Message-State: AB4q+uFLTf3myMZDe2eFhpdFEhLfPKfzxX968qiV15MpL7fRmMdqfSKR
	4RmWvuN6AWJp9Zh47OHHHBRvvd1tNlr0TFsnO0zfFUQoSaXiVLXZX7byxqsGJ2S99D948A==
X-Gm-Gg: AZFdTZc1SYyIBK+uRG/eiWtcj1BL5Ui0/CONTqJutTDav5ofv4NJp47XZpu/t/5gIax
	dxrT7/2u+HNsY8mHwv/OiDxjZAlDRVf0lfvvWIeOG5mjEfqDKE1+4y1fjkHMfPWyQkUOYENvbKO
	CcwiRR9ZvsepZs3R9VpgfCA984X10iWrweb0oBdxuNxrLVVRE+7L1gGABo8MiYmml/cMX1BMCVc
	XdgpEy2XNPGSGo3p3uNzUwTYTjbokVJmXvgSj7l1Jiqpn2SyCcbd6ukH5ttzZuydzjDUaaUvAv/
	vhL7/ymEc6oO47OzSL/tdaOGuIacMloSyhkIErkiponSsMeRrvwDdLTEoRC6PeIBgZjjGV8VBJV
	AGLgYxj5Hyb+mCt05UClMQS2IAxdqSpMWYm4vYIJ5e+sGVH2nGdguA+kq+NkJZZQeiTPGLNtDnE
	b86sT+Gsh8MHy+VGfHRPPl8uu6pE/K90iGdZHIPC9ooqi2aR2M2BHi4eHRRVgAJGncQ0+BF7YJv
	Wx+NU+deEOZCN63XzXeqZ+WSPJcmsEs1qyxOLP8uoSwcwC3FOapBW+fI8zFtYfsyDvx+yaq0ByP
	NPGKr5Y6dvUhA7Jpg9Eobj36rj+IIFvMuiada2A+lqknvt4DvrkDBLX0Vgc25aKUApOlRRkPTS8
	KepNvy1NxhVMjvo7tY6wSYhgPjbI6BA9YTn45MNUYNvIxQrg8jNpJvQe57/0OZcjSCSlRS/O/wS
	jJNPhtDubknnPVl1rV59GnaIKBrcMdCBz1HWilf7hM9MI74VoVg+Tfro85nFsnZ5KJv1jlHsM6C
	P7F
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bdcf8aa528mr173857695e9.17.1798130774011;
        Thu, 24 Dec 2026 08:46:14 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:13 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v4 7/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
Date: Thu, 24 Dec 2026 17:44:38 +0100
Message-ID: <20261224164554.970498-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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

v3 https://lore.kernel.org/r/20261223203117.1652562-8-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-7-robimarko@gmail.com

 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 136 ++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index 1771130f9d5e..53cf2ef064ef 100644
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
+			vdd-supply = <&s3>;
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
+		};
+
 		apcs_glb: mailbox@b111000 {
 			compatible = "qcom,ipq8074-apcs-apps-global",
 				     "qcom,ipq6018-apcs-apps-global";
-- 
2.56.1

