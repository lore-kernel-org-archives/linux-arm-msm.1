Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273153;
	b=i24Uo1Huj4DSAbDKwPeQLZSUqhCnzPJ8qie2X91MfMrou65ahpuWa5GGbdImy7xFq0oO
	 wg/cP7giwCGC21vP09hXupp314gS6xJ6M3gylP8M4xC38MhC3+D27piGTl8ClGKoCXw3u
	 PhqRrflrBXIiF/ttd27MkrW0QCrhxM18UUU9G/Gzv05cMej3EN+49FX3DcGNq/YfBlLMP
	 0/LdWbkZPWvlZkviaJivqRJOPJRPRCZQzOrrXa+biUePpKUjroAMA/FD2mv4Z0vDiGNZ8
	 XRrZXXM6WCOGYRxval0YwptnB3n+b4oA4q/DdfS1HVhhxMQquOi1+txix+TSzB6Q9cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4Pd+Dmz7ba87nmjDjMJ5WwRgYQHr5vL8P51/A8r7UCg=;
	b=Nji1S1V+njBkth7BYk5rVM94PE6cEZPjgOEg9hWeYKHHRPEX+5PgDrmdEk6XwlUeUDG5
	 RK5Lzj9IpFJ0opjlSt41wmNMsWHkgM4oRduh7MhYDWJXBji+kGW/kWlHsDJ8hdox8kuw5
	 igjeURkY3O7EVgATCzs8riiFtk5VIvL5h3kfEFs9HyL8XH3b1b7j1yaRiF52CimcI9TtQ
	 M21jC+zfq0Lyj3lGX7AsPf4pXH7kE1MbbRfAPXd7+j+h6ExxDGgJjaa4QLG2c6zrgYUVl
	 KHniKKu+k/Rr6nAr6utOhYkiPgd7dVyUVvuRX18w6SN5Ht9+zpDLj+pwEzQxjiM40QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qWKidNk8;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A95606A32A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 08:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A95606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qWKidNk8
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so5101858a12.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 00:19:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273151; x=1798877951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Pd+Dmz7ba87nmjDjMJ5WwRgYQHr5vL8P51/A8r7UCg=;
        b=qWKidNk85yqPBj2m8CNv+UiA7wkg+sFGME3VOdEsVeBza+IfSr9cpuo4bFfYfPTBR/
         lm7/t/PNSKLDuYIX4u+rqnYXB1DbQNNi0szK5QO5xBHKUfxR7mZxCSP6eFKVYw3ysgd6
         NVk+QPGL2WIhKM1jWWqb27Iou5cIOaY5Ew0PS5YxGTpCZ7enDRQuAZ6nPNHomEuN0p9w
         4vk8iAu5fFPcUGXPKtfY9gc41YBvTHydPQidrAayKpzyVa6NPQ4/Mtb73YZvqJOmcsiW
         WHR49p8ahn/8oIck+sSNCzUw6v67hVMbHIJEwtnpdxWLShdhM9pxpOy7Op63pKmjeyvf
         Usog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273151; x=1798877951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Pd+Dmz7ba87nmjDjMJ5WwRgYQHr5vL8P51/A8r7UCg=;
        b=AXFuiGagadvWKOCmRZ6fl673xr6gD4MHC3+t+O9Fw2YFYOgFejjzGljYOXjU4qjBxw
         2q0XyiNN6jOymU8odQf6kfRUtv32lm9EJHMaBpGOI7T/1PsHcALWEPa52dmlR55klEC+
         8vetz+1vHvkpMehWvDUCKQja0Fme2C5yGI1HdswkCNOiJDLC4WDimqdCdAKw4f267SU7
         q9CEOJZh7d2BHC7VxZLpGJljwENGhqnXJ/fdFuuKmROZsVxFQFSX6LHx+g/mZ5796Lha
         O7F9lK1SMQp96fk01b2OtQCuog5QEUNBUW+MBetCA50G2neGPh/2bbNZV7J21TU5HU9B
         Gkyw==
X-Forwarded-Encrypted: i=1; AL+hErFj2jYRMaP2pTHjjimgio/jev7zyOpCywtt5iPGkPmhA1TTNKPHZ/vTAUeEnrEdQbTNTc0gnx9cunk4p+pQ@vger.kernel.org
X-Gm-Message-State: AB4q+uG1F1MpQAx02UNrmdwSjE2StUHeubk+cntpSt0LIm/0Ncd39N2f
	tD2Y7rHG9zrtuOn4doNMjcUW3pIa6lAFiKueW3GpobpUNfX7rYuWyE5geVU8R3hDdCM=
X-Gm-Gg: AZFdTZdh2z8q+u5JlmC/Vv0FfJ8SY478by0mHch/MEfloY31LLlOep6i65fTD16BptR
	lXlTce+Vboq9NnP81H8XV8EpuJKEq1bK9dnT8x8WwNvN74cJSbhsp0s0ajygw0RUcfLsjngCj8o
	hV+aKktRwJh9+JQjiZBs/s1R6KkVhGaWouNOvVSg5ZwnzXtPsU7nAol0kg+jTQVINmo+sNAlMMa
	TevBQlB3+R5zfdnZATD3vUvnzEMLlpgzJkhjn+PtFr5wS1NmVd9ZGfAUpHdCuuEJ2LhKpjuxC5F
	mGTuQJtlJ8hIYH5Bf8MRYlLn4C8LeSO34iZjx6b3FHs2p55/K1+aHF+44TIxblMEcuKZuJ1HiEP
	M8+UsBDdzJyKiKiOgiA+J/L/QJ3W0AOZSNsp1oYfZHvFkS/Dnvm+/qS/WlqlcvsU1X5ZnnaKWFm
	APpB4vtQvWNaL9U9k+nNbvg+So8wcaq1E5V69jS5KqZRxTDQTzmuOdJAJP+DWQdaCmPcebO1lHY
	Ixc7UwUFBiUbrq7GUfsL8JI1VJeXjFaVwzLr7/8a5ReEZuMpZnbcdckqXPBgPVqWAhKIPI+8/Sg
	k1krR3Xde5cW9PDwBDX9rWEc601RuIC7b1p6Y6n1tqi90tHFSPcXpc3Ofm4fii785uWh0RRXNnK
	S284pr3hiQRsLoZPOhleEGk82Tt1MuppLUXh0dQ4=
X-Received: by 2002:a05:6402:4056:10b0:6bd:73e8:e040 with SMTP id 4fb4d7f45d1cf-6d268092417mr6184997a12.20.1798273151034;
        Sat, 26 Dec 2026 00:19:11 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:10 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:18:59 +0000
Subject: [PATCH 01/15] scsi: ufs: dt-bindings: allow multiple interrupts
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-1-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
 Ajay Neeli <ajay.neeli@amd.com>, Heiko Stuebner <heiko@sntech.de>, 
 Orson Zhai <orsonzhai@gmail.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Chunyan Zhang <zhang.lyra@gmail.com>, Jan Kotas <jank@cadence.com>, 
 Li Wei <liwei213@huawei.com>, Peter Wang <peter.wang@mediatek.com>, 
 Chaotian Jing <chaotian.jing@mediatek.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
 Shawn Lin <shawn.lin@rock-chips.com>, Zhe Wang <zhe.wang1@unisoc.com>, 
 Avri Altman <avri.altman@sandisk.com>, linux-rockchip@lists.infradead.org, 
 Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.15.2

ufs-common.yaml caps interrupts at maxItems: 1, which rejects UFS 4.0
controllers that wire dedicated per-queue MCQ completion interrupt lines
in addition to the main UFSHCI interrupt.

Relax interrupts in ufs-common.yaml to minItems: 1 and maxItems: 33
(one main UFSHCI interrupt plus up to 32 MCQ interrupt aggregation group
lines, matching the 5-bit CQxCFG.IAG field). Add explicit interrupts:
maxItems: 1 constraints to the existing UFS bindings that relied on
ufs-common.yaml so their validation remains unchanged.

Cc: Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Cc: Ajay Neeli <ajay.neeli@amd.com>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Orson Zhai <orsonzhai@gmail.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Chunyan Zhang <zhang.lyra@gmail.com>
Cc: Jan Kotas <jank@cadence.com>
Cc: Li Wei <liwei213@huawei.com>
Cc: Peter Wang <peter.wang@mediatek.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>
Cc: Bjorn Andersson <andersson@kernel.org>
Cc: Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>
Cc: Shawn Lin <shawn.lin@rock-chips.com>
Cc: Zhe Wang <zhe.wang1@unisoc.com>
Cc: Avri Altman <avri.altman@sandisk.com>
Cc: linux-rockchip@lists.infradead.org
Cc: Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml       | 3 +++
 Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml            | 3 +++
 Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml         | 3 +++
 Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml          | 3 +++
 Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml       | 3 +++
 Documentation/devicetree/bindings/ufs/renesas,ufs.yaml           | 3 +++
 Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml | 3 +++
 Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml    | 3 +++
 Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml      | 3 +++
 Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml      | 3 +++
 Documentation/devicetree/bindings/ufs/ufs-common.yaml            | 6 +++++-
 11 files changed, 35 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml b/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
index 655cd7fa287a..194cc47d7e7b 100644
--- a/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/amd,versal2-ufs.yaml
@@ -31,6 +31,9 @@ properties:
       - const: core
       - const: ref
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml b/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
index 835e17269d2d..df46b109c87a 100644
--- a/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/cdns,ufshc.yaml
@@ -43,6 +43,9 @@ properties:
       - const: phy_clk
       - const: ref_clk
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml b/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
index 4432bfa0cbc7..77d710354bb9 100644
--- a/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/hisilicon,ufs.yaml
@@ -48,6 +48,9 @@ properties:
       - description: UFS register address space
       - description: UFS SYS CTRL register address space
 
+  interrupts:
+    maxItems: 1
+
   resets:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml b/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
index 15c347f5e660..5c7d89bbdb05 100644
--- a/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/mediatek,ufs.yaml
@@ -31,6 +31,9 @@ properties:
   reg:
     maxItems: 1
 
+  interrupts:
+    maxItems: 1
+
   vcc-supply: true
 
   mediatek,ufs-disable-mcq:
diff --git a/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml b/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
index 962dffcd28b4..18bc6867b9f7 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,ufs-common.yaml
@@ -29,6 +29,9 @@ properties:
       - const: ufs-ddr
       - const: cpu-ufs
 
+  interrupts:
+    maxItems: 1
+
   iommus:
     minItems: 1
     maxItems: 2
diff --git a/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml b/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
index ac11ac7d1d12..e46e5d08ec1a 100644
--- a/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/renesas,ufs.yaml
@@ -27,6 +27,9 @@ properties:
       - const: fck
       - const: ref_clk
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml b/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
index e738153a309c..469781b5e29b 100644
--- a/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/rockchip,rk3576-ufshc.yaml
@@ -37,6 +37,9 @@ properties:
       - const: pclk_mphy
       - const: ref_out
 
+  interrupts:
+    maxItems: 1
+
   power-domains:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
index 710ce493f3b6..38af8b34c676 100644
--- a/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/samsung,exynos-ufs.yaml
@@ -56,6 +56,9 @@ properties:
       - const: pclk
       - const: sysreg
 
+  interrupts:
+    maxItems: 1
+
   phys:
     maxItems: 1
 
diff --git a/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml b/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
index 671a70d95138..56191543a26f 100644
--- a/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
+++ b/Documentation/devicetree/bindings/ufs/snps,tc-dwc-g210.yaml
@@ -34,6 +34,9 @@ properties:
   reg:
     maxItems: 1
 
+  interrupts:
+    maxItems: 1
+
 required:
   - compatible
   - reg
diff --git a/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml b/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
index 36a8ae77949f..7c8fe763c65f 100644
--- a/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
+++ b/Documentation/devicetree/bindings/ufs/sprd,ums9620-ufs.yaml
@@ -28,6 +28,9 @@ properties:
       - const: cfg_eb
       - const: core
 
+  interrupts:
+    maxItems: 1
+
   resets:
     maxItems: 2
 
diff --git a/Documentation/devicetree/bindings/ufs/ufs-common.yaml b/Documentation/devicetree/bindings/ufs/ufs-common.yaml
index cc32e1189d50..c8713640e86e 100644
--- a/Documentation/devicetree/bindings/ufs/ufs-common.yaml
+++ b/Documentation/devicetree/bindings/ufs/ufs-common.yaml
@@ -41,7 +41,11 @@ properties:
     type: object
 
   interrupts:
-    maxItems: 1
+    description:
+      Main UFSHCI interrupt line, optionally followed by per-queue MCQ
+      completion interrupts.
+    minItems: 1
+    maxItems: 33
 
   lanes-per-direction:
     $ref: /schemas/types.yaml#/definitions/uint32

-- 
2.98.0.rc2.307.g244b56dba8-goog

