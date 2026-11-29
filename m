Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911228;
	b=3u6D8n4uKo2tE7p0PgX8bw1MtJA+3duYfDAKZISTzoMfOZAq7COjIc+COIvT+J+ejgJu
	 SpmE7aYCQ6gmUK8eC+RmXraYM/c6QH2yr7lrA91wBW4FUJzHuN0FFSrzckUm+jc3qdu5Y
	 pLFvw1bDTB5SXXP59S7rCYdHVGM8QChim+xsGXsUuzzx0B6dmhHAq6OOGVdwdgNguHQKr
	 EOhQwmr6Bnd6bbE+BwpVzBC2j+QFRUvGOPKvAassPOrM3rmf2DHDrq0b48+Er2upZxrex
	 R3jk4mWrC7h9YeeeI8GOPU1IUaBNZDyqh4Lm60NUC7xlFdlbEbgAehP3w2MTuYuIxQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MCMtyEyd09oi0b4qtBUEGKU/yChTyTP/LUOPRQobgUQ=;
	b=O0siiWzzyIrLOsZdvko2ery1Yw5v1bM0QUmk6I1jzCZh+XujzsTk2nYeTtGrELPIB2ax
	 3hRlbk1utu1Rq4KW5uoytmMF67NxF6aJ4XEm2UzsJZtHC16W+L06jtj3zdOUXPJO9tSLs
	 YvFwWnkL3068XqNcH375Tl5RMQ5keWvCKbq6VJp80VGtCd21okT3N/hdo7FGHsXdzwQ6T
	 niwgTqGfWnWXz5cV224hIo2tRdkWcMUF2jjBwv/9s7N+0T3W6yKVvkUTmhrdLhf5hy6OI
	 zP3d02SrC0SVt/HOWs8yBXl2CN8HfDhBw7n8I0vOoOp/03GOsIfVbJWrop3C8wMKU9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xaxy4Mhq;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D32606A681
	for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 00:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D32606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xaxy4Mhq
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so89735995e9.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911226; x=1796516026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MCMtyEyd09oi0b4qtBUEGKU/yChTyTP/LUOPRQobgUQ=;
        b=xaxy4MhqFPNYyKcJv34iUd8Q+SUmxeH+7aAk+e3ZwNoDD3l5PcZsG6qFdqkqjeQj6G
         Lt5jvZi2Uz01XksZDpT1/ChAIWpKqnI05wn+rfF6i4ptzFaDMaBpBQod96Qb0+cxCWyL
         kU0xgplCG0wGzVVVn5HFVKXRaSk4uZpj9obr87/XaQfocmr3uj6nyGExr5iUQJ0wYC1w
         qpC2rlwFyyFcy9ymQZN9HwG/iWDsnOK6PxaposWLCBy89PDPOI/NxDdwOfvmY5XnGCjO
         fgZQi6X9L8mo62yPcNm3snpOb9E4jPFhDu/xtU18GGqsQMois2Iuc3NcBj8XHbEPWq/v
         GP8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911226; x=1796516026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MCMtyEyd09oi0b4qtBUEGKU/yChTyTP/LUOPRQobgUQ=;
        b=rg0mCocNcKxzm0XcJBbpChEvM8wR5dvLc6xxwWcDoPgra8KnKAVCgtm66t5YDjTPoo
         2DbgWJxBIRCpy05Rb3toePG8KzFExiDTJ9ZUI1ULnmH1cQ8cN4yZgmgHW6IsXuiq//Ig
         zr2fJMFNVTNKWWMeGIH9D0SST6Wso1XVRLJv8dwfzxtyKI3ZuSsT49c3bCO14Cnm13Lr
         yuHV5SoKed9lJmcNdujX8qBaZ25bph6eyMRXMv0hLdNkgUfKklXRCOuD4LvkRWV6DanA
         A6qswN61HLns5l+0NiW51O8UOf9tjdIVsGvGcLkGlOQ3Q1GuxSX7KM42XhyyGosW6ESN
         FmSg==
X-Forwarded-Encrypted: i=1; AL+hErHeJLqt+eEsttl3Bw05HQ0G5We6pQ0/BskAwwqxzena/24Tk5eLnKfK7X4rtYIY7CR4np5oG4qdLnSxDQ63@vger.kernel.org
X-Gm-Message-State: APuU4Z+NLpWdjIOEnzF1jxKI6j+fON4ZWsah7+PcdJbP8thPzWXGKF8s
	lEOclNtEAIQY3if4CqNyY+wBSTrzzvTGf13omtjp08gr9Wzm05MKWqRd
X-Gm-Gg: AZFdTZdYUmcPheVxVKJBYATPLuFS8Ag8i+NlWgVUPYLpDg35irhvzo/h4/PO6C7IG3n
	cL42X5KNMdj1hyrt52zKP1rL+3QSxjt1V23QZg94pII4vJ7iBDOO6X1ajkXAys18IEaYF+JuZ5Q
	HoeI4GT2qL61zQ1dtq4DvzBnl851pmOHrEsne6feH7xxNpPg8LfHR6AolsDA4rwWwT1AX/T0CR1
	TPKWlsXEVX2gcoiUs6eRrS++90yycGWv5otd+xTmAkANZ108j3Sn90QFXDsRrZQwuRB3vcKkyNA
	yIlPo/A9PWRvHlZ8T13ByoYPDqjuEg+KWsVkJWBy9gxnxMK5yy3xp4mUCMYdqjaicrbCKODC07N
	7UKI5LpvjX4kH17ep9qnKCS5by9HE0MDnYl98LCjVeqrDozE0rS5sVKzuFn0JTBhlboOvjugaae
	zXV9DUPB+iTJzaYXJW4GLNJoaSj2lb8ryTn55bJgZi2aXwIHEVFI8EJsIB9IPscS1dVXqwTTJrY
	4+DStAFU6kEfQWVVqPYnB9rnVdegkDanL5le154GxgnIbPG0vK+knxUgg/WgwyCwSrCYppzWjNP
	ZcyIVJGJ1rWhIAAQRLvNtj6RlfbQNuSwEvyjch+nHtAnwz8P2/PahN97Z8scrv3O6dHBxjbu8Jc
	=
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id 5b1f17b1804b1-4bb888277b3mr619937565e9.16.1795911226265;
        Sat, 28 Nov 2026 16:13:46 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:45 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 3/3] arm64: dts: qcom: Add Samsung Galaxy A3 (SM-A300F)
Date: Sun, 29 Nov 2026 03:13:34 +0300
Message-ID: <20261129001334.988276-4-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001334.988276-1-vlwwwwww@gmail.com>
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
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

Add devicetree for the Samsung Galaxy A3 (2015) SM-A300F (a3lte). It is
hardware-identical to the SM-A300FU (msm8916-samsung-a3u-eur.dts) except
that its modem firmware uses a smaller reserved memory region
(0x5100000 vs 0x5400000, freeing 3 MiB of RAM on a 1 GiB device).

Include msm8916-samsung-a3u-eur.dts and override model, compatible, and
&mpss_mem. Tested on SM-A300F (display, Wi-Fi, audio, modem).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile                 |  1 +
 .../arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 193108793..c48c4463c 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -118,6 +118,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-harpia.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-osprey.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-surnia.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-mtp.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a3lte.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a3u-eur.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a5u-eur.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-coreprimeltevzw.dtb
diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts
new file mode 100644
index 000000000..7d402948d
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/dts-v1/;
+
+#include "msm8916-samsung-a3u-eur.dts"
+
+/ {
+	model = "Samsung Galaxy A3 (SM-A300F)";
+	compatible = "samsung,a3lte", "samsung,a3u-eur", "qcom,msm8916";
+};
+
+/* The SM-A300F modem firmware uses a smaller region than SM-A300FU */
+&mpss_mem {
+	reg = <0x0 0x86800000 0x0 0x5100000>;
+};
-- 
2.43.0

