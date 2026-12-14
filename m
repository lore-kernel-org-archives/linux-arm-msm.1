Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269252;
	b=JSZd/aVa6HYsK4ApzxxgPUUCycBzmChWtiousGBzYaFh2OneGF8AHBhgcSQUF6njOQwK
	 wbwvzoUPJbKzLaulkep61asHUwNJfjD1vqUSOFct1JdQDuWPCbVf75isOdwqgk7Ywgz+z
	 lawHxjGx0QdZ+XFv+3yLH0/x5aApmzmFp+U5O5sJQgjv2IvV89YAvSIB6fRwqB1/5zPsc
	 YKV1jFplwnr60+QuNLl97Sz+qrm34hDNqZM2LWNpX0mJ5wRuyIz/dwDqToHWaiTPnnpV6
	 HrpZF2mSEhW4JEk7Ias1ToWPlKxx08R9pG/0+BDY1aT6SPlVic6mmJKxdsoRzZGRjtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FtfbRjV1GdGcX1WKtGOlcWvCNWl1O04qLMhGEisw8aw=;
	b=GhflYnIci3VAPiP3/hqhUzYnx2FqWKGzpax2ECUMc1OuWdIhRXUPOiB28kAtG7JYBKDO
	 OAFj/G7Du1ezL98HZuQWgt0lE3bK+GI6Fggnj0E130rgSj4uZZHFHN0M3e+jrIyPg4BoR
	 AzIhgnoBRu0v5bo1t67JiVwkPOu+g2ucEUFwwj61cgc7Rx95Sybj7TlN5racE+HJIiEB/
	 tUwEvB6UT1vtuOzkTh9KcZUBnfGbtPwLkotEZj9XP6DO3G+S5ZGbSjXwhlm+gep3XUWTu
	 lFIoWfl4sk4VbsmaW+O1wbkFWXONP5n0fznNxfnZhFNTWiy37EVPDTJd8PzuQOU91ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V64t0n+Y;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31800606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 17:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31800606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V64t0n+Y
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55ca0025c1so662025666b.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269251; x=1797874051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FtfbRjV1GdGcX1WKtGOlcWvCNWl1O04qLMhGEisw8aw=;
        b=V64t0n+YDRMFmxzK1BVkN19lW5rhY96o801H/vXV7BgIWR4LKEeuF9fr9VCv2IeeRf
         O0JBpjkXTDdskZFiDqruWsSoqPM8w+WAuPWOw3DVMi+A22GoWXvfYmU5JEqojFXYd4eQ
         pRSp1L/7uXV+q/IAFXs9mjak2x4hQwFbmE5q8ei+Ykm3SAICAhfyLsrloUaVRI2CSq+A
         nricEjRUcHuNMTtIENOKmM2EgxQzwXWbcRG418Ld+wbT4PLypbrejxrw02McDJNv6Rpi
         jYoj88iOpZVvDGDbl9kioXXDuRdM6/LGDr0ktyIBoR6EX8BeOC5DPY0jvOXVbgL2c/a+
         PFjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269251; x=1797874051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FtfbRjV1GdGcX1WKtGOlcWvCNWl1O04qLMhGEisw8aw=;
        b=hwS7dvk664k2Jb0C0LYPoipM8T2JEboKTwWUWhqMUcPOj15gyNRhpKcN8FWOAkjZEC
         ncokmWYa6jQrtLu4OXLplPd3HRHQgq3ZowQet5sEivy/S21OVYvv0xW+KLDqAN6ndMSP
         siOYRf9q5NLNgbL9LFLPH7T5wf/VZQsjWuLKfgL6EOZs1IsNfs7jJ7Z6xyBwNKScHMjr
         8ElYJzJGEe3E6zRAUwa8JUdzsSDWUpIA/VLSb8TFboMEliNgPbfOyAIm7NF4mV+kuOkl
         OSlmQ149IrJgSQj2u6sZf+RwHkLc4fWcvfGmbcl+TpIcw6qlu36PDa8hJjUHvXe2hLBo
         fNPg==
X-Gm-Message-State: AB4q+uEshJK7frNXlqkQrHNsL7AFMyya28K3HEjWCaImU5QYvvsak+HM
	WvGwjMDjxNm/Au6NjLz9hIKTrPaMA3ls4TOriVp+aHl+Vp9sNTk1S1x/
X-Gm-Gg: AZFdTZdhtpfOA1FbZV66ujsBCvcKDjWRJSgfDtnmyQys4pE95w9A3927IjyPJmICu2H
	QdkcnGUN0+hAal18vV/h05MxSXE5HRdBe+nQfiDoS3OAt8n00NwR3/f0n3bYTmbQ24iqJQ3QOWx
	y7utmErdTdfgCCRoVoaLrTMkUNIqDvRwkHuK+dqy4OKDOkBRNEujd3PXU8jefjKR3W71mx2+iAZ
	S1Db8Hz5N1uJswnOCEeyBCRbV2orXf0RxsOHaXgG9x3qQ0Kf9mraXqdiLr/J7k3DpP0r1aMaYY4
	lBJd9STNzfrRCD7O1r+ko66cxbpTmujhgYKgHFXCvNiMlGFt9gKq9PmLREH7XVqVhuBX+3xNofL
	dwW1OB9luxJcjcMBa6EhD1q7GfxQ8waT1spKE4L2SKP33pwEAIoCRBjhmZEf6BcsvTMwLO85/Tk
	Lync3lyc73UuxFbmJTSfPB20Q6mw/I/dPgGLX+sE2/qXoJx1mdJJXwvXFQ3AIIIUOTD1zuwrpmC
	LOSl38MQRZt91I/AcD1Q15P/A3s7zLN8dJXQHYCbfALNskVTJCFBlh18KoeNxucoWcg8emnYzIK
	bnFm6QBPzd81olS3xmVp2pGOHZaAeei6sUJzbCU9tkTQOhhAHJi/j372+2zD3KFGVeoVgFTXs3G
	JIp2BzMCPwsjJqQg1XRqJCjbzoKFusRhnqOFuV2EH3pCmUgQ4/EA1eG2LQWn9y6KygYH91Ho=
X-Received: by 2002:a17:907:d25:b0:c55:4409:71b8 with SMTP id a640c23a62f3a-c55f397df86mr448733266b.20.1797269250665;
        Mon, 14 Dec 2026 09:27:30 -0800 (PST)
Received: from workstation.home (44-134-210-87.ftth.glasoperator.nl. [87.210.134.44])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f96d8sm206798766b.66.2026.12.14.09.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:27:30 -0800 (PST)
From: Stanislav Zaikin <zstaseg@gmail.com>
To: devicetree@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	phone-devel@vger.kernel.org,
	Stanislav Zaikin <zstaseg@gmail.com>
Subject: [PATCH 4/4] arm64: dts: qcom: sm7325-xiaomi-taoyao: Add CSOT and Tianma DT variants
Date: Mon, 14 Dec 2026 18:27:23 +0100
Message-ID: <20261214172723.674944-5-zstaseg@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214172723.674944-1-zstaseg@gmail.com>
References: <20261214172723.674944-1-zstaseg@gmail.com>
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

The Xiaomi 12 Lite 5G ships with one of two display panels, made by CSOT
or Tianma. CSOT units use a Goodix touchscreen, while Tianma units use a
FocalTech one.

Prepare for full display support by moving the common parts into
sm7325-xiaomi-taoyao-common.dtsi and adding one DTS per panel, as is
done for the Motorola Edge 30 (dubai). The Goodix touchscreen moves to
the CSOT variant; the Tianma touchscreen will be described later.

This replaces sm7325-xiaomi-taoyao.dtb with
sm7325-xiaomi-taoyao-csot.dtb and sm7325-xiaomi-taoyao-tianma.dtb.

Signed-off-by: Stanislav Zaikin <zstaseg@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  3 +-
 ...o.dts => sm7325-xiaomi-taoyao-common.dtsi} | 28 --------------
 .../dts/qcom/sm7325-xiaomi-taoyao-csot.dts    | 37 +++++++++++++++++++
 .../dts/qcom/sm7325-xiaomi-taoyao-tianma.dts  | 13 +++++++
 4 files changed, 52 insertions(+), 29 deletions(-)
 rename arch/arm64/boot/dts/qcom/{sm7325-xiaomi-taoyao.dts => sm7325-xiaomi-taoyao-common.dtsi} (97%)
 create mode 100644 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts
 create mode 100644 arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..029da59f3c70 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -463,7 +463,8 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-motorola-dubai-csot.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-motorola-dubai-tianma.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-nothing-spacewar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-lisa.dtb
-dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-taoyao.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-taoyao-csot.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= sm7325-xiaomi-taoyao-tianma.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-hdk.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-microsoft-surface-duo.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sm8150-mtp.dtb
diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-common.dtsi
similarity index 97%
rename from arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
rename to arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-common.dtsi
index 62282e4f28ff..18ec2266d45a 100644
--- a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao.dts
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-common.dtsi
@@ -3,8 +3,6 @@
  * Copyright (c) 2025, Stanislav Zaikin <zstaseg@gmail.com>
  */
 
-/dts-v1/;
-
 /* PM7250B is configured to use SID8/9 */
 #define PM7250B_SID 8
 #define PM7250B_SID1 9
@@ -31,8 +29,6 @@
 /delete-node/ &rmtfs_mem;
 
 / {
-	model = "Xiaomi 12 Lite 5G";
-	compatible = "xiaomi,taoyao", "qcom,sm7325";
 	chassis-type = "handset";
 
 	aliases {
@@ -952,30 +948,6 @@ &remoteproc_wpss {
 	status = "okay";
 };
 
-&spi13 {
-	status = "okay";
-
-	touchscreen@0 {
-		compatible = "goodix,gt9916";
-		reg = <0>;
-
-		interrupts-extended = <&tlmm 81 IRQ_TYPE_LEVEL_LOW>;
-
-		reset-gpios = <&tlmm 105 GPIO_ACTIVE_LOW>;
-
-		avdd-supply = <&vreg_l7c_3p0>;
-		vddio-supply = <&vreg_l2c_1p8>;
-
-		spi-max-frequency = <5000000>;
-
-		touchscreen-size-x = <10800>;
-		touchscreen-size-y = <24000>;
-
-		pinctrl-0 = <&ts_irq>, <&ts_reset>;
-		pinctrl-names = "default";
-	};
-};
-
 &spi15 {
 	status = "okay";
 
diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts
new file mode 100644
index 000000000000..cf9645cc3def
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-csot.dts
@@ -0,0 +1,37 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright (c) 2025, Stanislav Zaikin <zstaseg@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "sm7325-xiaomi-taoyao-common.dtsi"
+
+/ {
+	model = "Xiaomi 12 Lite 5G (CSOT)";
+	compatible = "xiaomi,taoyao", "qcom,sm7325";
+};
+
+&spi13 {
+	status = "okay";
+
+	touchscreen@0 {
+		compatible = "goodix,gt9916";
+		reg = <0>;
+
+		interrupts-extended = <&tlmm 81 IRQ_TYPE_LEVEL_LOW>;
+
+		reset-gpios = <&tlmm 105 GPIO_ACTIVE_LOW>;
+
+		avdd-supply = <&vreg_l7c_3p0>;
+		vddio-supply = <&vreg_l2c_1p8>;
+
+		spi-max-frequency = <5000000>;
+
+		touchscreen-size-x = <10800>;
+		touchscreen-size-y = <24000>;
+
+		pinctrl-0 = <&ts_irq>, <&ts_reset>;
+		pinctrl-names = "default";
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts
new file mode 100644
index 000000000000..c3be1a2822e7
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm7325-xiaomi-taoyao-tianma.dts
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR BSD-3-Clause)
+/*
+ * Copyright (c) 2025, Stanislav Zaikin <zstaseg@gmail.com>
+ */
+
+/dts-v1/;
+
+#include "sm7325-xiaomi-taoyao-common.dtsi"
+
+/ {
+	model = "Xiaomi 12 Lite 5G (Tianma)";
+	compatible = "xiaomi,taoyao", "qcom,sm7325";
+};
-- 
2.55.0

