Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046696;
	b=5S93wHfBHfyEBMf7PaayjzIHObPcf3Mn1xrpG3b1qRl6r6Bm/3R3S5i9w5h0EaRAsq12
	 PMItvlJ3xQoJgpSax+LEdzD+8/vYc0/pDD8yNxFOFEJaSeKaAbNWcfCBmFJN89tjGrs2L
	 +kvD6+OSSS2L/jTvI4msZybYuIgkB1wiYsft+UBSbQSLs7T1rfB2GDPyKww1Zk7ovtTlc
	 jsDZDjpMBmfn4ia0+BLDFs5rm+OuyGcYJUTJoeXMFXoF607mnn4F12plK6C0rqj/z6rgw
	 Emy5059Mn6loIqABvJlUBadLqxpBcJlpuo3R9wmh8FtmimHVyaPEmv+7nC/33r63N9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=zwzKxbaWGuMy5CbSFHeb8SLgCfWZaQyG49QEwZ0aPpIAPD75R7EKv+w2UsKbS9E7CwIW
	 hfqICQ4khQqH51QoyNT7jd7b2GGenqiNrAaWBHOCEVxKpbtw1GVDBL3vozlUZfUwbu1JI
	 Hh0Bfy0fl8BS9LHK8a9zHt3N3a2Xk3lTTsEoDMdLnzcmagA/gzZg7Y+9evHvWHYDA+i4H
	 FdTD7m6CIRf93VDGnb9APilBPjnRPqGoZc2dOoBr41AubQspqengFTq2LEBik9qACDUsj
	 ezJat8+CVv/QunC91kuw246EqBiildgvKDBK88EGGmvR8NqwbLuMx15zCDOT9Hznyiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcRdu7Nb;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B01606A6BE
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 03:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B01606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CcRdu7Nb
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so14783975e9.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 19:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046695; x=1797651495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=CcRdu7Nb6uHCrIZxLRTTLGiFDFtWS1h84i6x31zVw+ORdk38V7vNFHT34IQ+vuw3pm
         KhOedWkZs+LYSmx+k3J8RGI5rYL8YqWukDzyYtoRsIB4fTbLHRdthCdT6dwLNfveW2Bl
         1xfFQWpc+aRDoA5XyDobsAbur/BCzvkOdBybvmBrNfzPA9VKXXOSEJkxsb1bcNvsT+ep
         Eca15Y4u9MDtFw+A2ZQtbt/5zcCvhDEoGU7w2I0a9Mt4kUfSw062lYmsmaIsebrCBECW
         arlaNW0vENcCjR/Wm0adPPDnPVg+sZ1eOKuEDiz59LUtL/hqnIINrmhCPoJHWzzDisMX
         9MMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046695; x=1797651495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=2Z4TANobZwwK+1FQvKYh1vBRsp/glOtmWgsAUB0ag8eF+Ouj1a2okOm+GM5vCgqRTs
         DivoT69hRjGr+/hSbr1xn901rs8TBHZ50tL7qOkaiFkzLhfEKKCwG+4TAB2+xU2aNrWH
         b6RBckFZHVFSCU4y8qz5BOfGuJpKZkEnoINV4gJsIvsKzQhEiPrhwyAJJx2WbMGb6YLm
         39gREOOwp+Brn6P2Fej73ZZKVkOtZjjWkcHHQEtr1by0AU/y609/oQ/KF4fAdYdT7AO3
         BM5ElLWpguKaGX8O9jjFDobD/j5cUrbvUIp85RDVrYWbm9y73GUt2JaUfLPS+LxJstNb
         3YOA==
X-Gm-Message-State: APuU4Z/GhIzGgwI7IuexUu3qjB7BtHQzT53w6cOR2/h9WIUHlOopi13A
	yo0SQjFj83zQOe3tFvd61OKhLi1eyrmZs3EFBspy0k6sGXzKAJP6J7KkHeXZk6BM
X-Gm-Gg: AZFdTZdyatLZamGNb56hev9POw/SKDZ1bIjPK4qgHLfa2iYC05iMy42cViYoWjKEzrt
	lnJSJHJtKubXbeae3cADQrcfXHskmfpi3PnE3PAq8Q7qMV3lVjplrSz4sgOutNIim99r01m0uKU
	aej0YiXJE90RFO3a25ibgrA+sGrYs7BkH7s6kK2qhtj+KX5MP/FLG4NGGNA64FIkgBqjNpxkcAV
	EkKn/OwfIwRgripdvgd2dBZ2T9SIOy2xm/s4BjJj8A6F38vj2PvBOF5zoCG4yyoS8IVzJBQ+i90
	tA3k9G1FC5wiWi7/lMZxmW0jjmIP6v/8ibNor3yi/xDEp2YrA25MOZzkFYwVuDj7VS1yu2PgKq/
	VvE0j/E8hlawPk9m9YPRY3wzKarh6OjB4n87HrFY6PgLkJyqpOG9HCOV80z0V26/fc2hjBsKTKy
	1chn24TTaKK3MHPz9WwKZi/6Ls0IdH/x1C8o+IRrGtWAINoZA0mFyY5aKCKwpr4CAEQA4dAJ0Tz
	ZJgIRc2dqZxc+p0RDjVOClh02ABErvk5iTE4uR6ywBx5jj7WTv3SOM63PH0u0a6OC2v9GUTehEM
	bAS4lMKwNhR8yUUS/GfKI+KXC8AO42pxgVZfrzo1z7zEm7/7bS0aiQ4nr39UXzfrACd0oNlKEPY
	HiWS4swVEn445agxn/Ki1CSrxTw==
X-Received: by 2002:a05:600c:a110:b0:4bc:1aec:986d with SMTP id 5b1f17b1804b1-4bc27a0d90amr83605535e9.7.1797046694826;
        Fri, 11 Dec 2026 19:38:14 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (91-83-111-125.pool.digikabel.hu. [91.83.111.125])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm71347855e9.3.2026.12.11.19.38.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:38:14 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v7 4/6] dt-bindings: input: touchscreen: add LG SW42902
Date: Sat, 12 Dec 2026 04:38:05 +0100
Message-Id: <20261212033807.32422-5-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261212033807.32422-1-rofikcoga@gmail.com>
References: <20261212033807.32422-1-rofikcoga@gmail.com>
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

Document the LG SW42902 I2C touchscreen controller, including
its interrupt, reset GPIO, power supplies, and panel touch properties.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
---
 .../input/touchscreen/lg,sw42902.yaml         | 72 +++++++++++++++++++
 MAINTAINERS                                   |  6 ++
 2 files changed, 78 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml

diff --git a/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
new file mode 100644
index 0000000000000..e8ef2d325635d
--- /dev/null
+++ b/Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
@@ -0,0 +1,72 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/input/touchscreen/lg,sw42902.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: LG SW42902 Touchscreen Controller
+
+maintainers:
+  - Abdur Rofik <rofikcoga@gmail.com>
+
+description:
+  The LG SW42902 is an I2C capacitive touchscreen controller used on the
+  LG V60 (timelm).
+
+allOf:
+  - $ref: touchscreen.yaml#
+
+properties:
+  compatible:
+    const: lg,sw42902
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  reset-gpios:
+    maxItems: 1
+    description: Active-low hardware reset
+
+  vcl-supply:
+    description: 3.3 V power supply
+
+  vdd-supply:
+    description: 1.8 V power supply
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - reset-gpios
+  - vcl-supply
+  - vdd-supply
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        touchscreen@48 {
+            compatible = "lg,sw42902";
+            reg = <0x48>;
+
+            interrupts-extended = <&tlmm 39 IRQ_TYPE_LEVEL_LOW>;
+
+            reset-gpios = <&tlmm 38 GPIO_ACTIVE_LOW>;
+            vcl-supply = <&reg_ts_vcl>;
+            vdd-supply = <&reg_ts_vdd>;
+
+            touchscreen-size-x = <1080>;
+            touchscreen-size-y = <2460>;
+        };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index a7dbaca40de64..b64e3ab9f81e3 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15209,6 +15209,12 @@ F:	Documentation/ABI/testing/sysfs-platform-lg-laptop
 F:	Documentation/admin-guide/laptops/lg-laptop.rst
 F:	drivers/platform/x86/lg-laptop.c
 
+LG SW42902 TOUCHSCREEN DRIVER
+M:	Abdur Rofik <rofikcoga@gmail.com>
+L:	linux-input@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/input/touchscreen/lg,sw42902.yaml
+
 LG SW43103 PANEL DRIVER
 M:	Abdur Rofik <rofikcoga@gmail.com>
 S:	Maintained
-- 
2.39.5

