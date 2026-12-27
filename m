Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798355753;
	b=4eFCEq8WfBS6t5M0DzXZNfhbgVBaAhzj5Rkn+T8Gg4dyOxSNWIXPcFGDMlqN00lTvVUy
	 6TGZfQ5fA4xfkQ4OH4x34VjpjOiwDgRiHeP+1jjg0gHn51YSRjGMSXEZ+0qZqLpiAArVy
	 FxwGM4SGkeedBWVQUk5ubepJ+FK/xaCn8vBrdQA+icdAgq20ahJORqSppwy7pEiF0M/6J
	 dQrAxc9SPK+o1vgL0cDqLLbyY/9kbEV4m7ZeGsYLL5wxEGE6V3XIsG14D9iSI5Mam0jpO
	 nu5LBioxGDDAbLHFU5i0aQYPkPwcNSSKm1N3ID1kqJH+xOp5ZP4L+BbeEZxtQhkUBaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798355753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=c509eNyfodUFhFpwf1oeLZRPaMl88cyrYucQJq6/LqDQ5MMFAvwCTDp4sz4lkh5Ozbni
	 VwYXBfspTbpMSZ3+pZ4NNhXtfKnhmFWXw2GuJh9p6ilm7INrRTK1wxRbO/YEJVku7QEBs
	 nomqG2yWMcc7uGUlFkLHEY/QAgaMN4zxDFQWzs5zurI8yeD0RuP2UV2nTdrGCeDO/C/f4
	 MDhdt5Ajf4emRv+d1fmz6KON2ogEyte/3jtlEwCkb6mBeoJ7ExDTvRgEzcHfrXtFY0HQw
	 iBEcOAd4cy599zfCs6YON2hvOgShUV/MjSSLrLdIBTba+PK3uyXnA7IBHN+w3LCGu4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXcngflu;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EA0606A33A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 07:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64EA0606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXcngflu
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso34558525e9.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 23:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798355752; x=1798960552; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=cXcngflureHr7/4eVrzY1iohXg+ysFq/+nX8sG3blAoc0npOQQNyzSZk/YrltqlphS
         9agfGu3XNh0uOmUY6WRk4dP0DiAmKjpXlL/JTLrsyg1Oeyx9x8xdk72DaFbTQcWXm48t
         F44mJqWV6bWr2jS3lLjsTts1s7AAhs31/kfM2ewhk8URhOvfnDasjb3M7vbJooJ1tt2A
         iM5nu54k8sZZlUaihO2oIKtFTskYbK1+Sd8S5+DhH8Q+fX7z53NHqUoUGgjsBB8Pfpc+
         PkEK+XI1PXYFW+9/KGk77uGFU21uBl1va9P19mUINIAaRjKUpd5c/TtXzeV3vUT/lD+E
         is/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798355752; x=1798960552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=zaN9lJJPVqm+0ztjxDX3oXN3CNY4ft3x2Drcd/z9Exu3O3hTT4H50l5gh9jJEvXq/f
         JXsqSQsdNILGEyh/Ez7uh2wTWqA36L4829hNfICy6SUpL7aaaVwPZ8KFnZOmPvoLnrHp
         6EQX/9psCJIOtoBuczuKBegtbSkKh4ExqpoEu+rocjhUYof436NIT6JHC0xyRrbzdsBQ
         7CMQmmgOwXYVF7AHhQ/2f7myEuUe9oCV8tRKkUNXGyKogtfARzh3jUHeyZ1ajgQGubHI
         0T+HutJdF31jzex9a9v3lS33mcMFsa20SVNCo9CrvYECKZV4yKhUotRF1j+/YFf4lJEi
         WmyA==
X-Gm-Message-State: AB4q+uH6hpCw3Ze4ku2+QcWjI/oX/EIWHXdwHCJJN9jOnwgzAr3HASFX
	qaIfyIoHW1ii+uUJljfpii96sjFl2U9Qa1yr/wdfh4thAJiQTZSA9g+AxSgHFlWG
X-Gm-Gg: AZFdTZdHRj7nLkn3sjc34bBRJTGECSiUDfbC4pMom9uZeqVqTyKxzSVW/LgOi3kvUVB
	CULPfMTkrTfHY+tuDoEX/FBmX/29IjzzxdN3mWbcFy4J1B9yLeeg8wvaqmftwvp3OcJutafSwEM
	eXI1CBBFFGu6al6i47Tq14ZowDXJQ4NbOUAi/LxBvtQI0m0W01PTJkAs+o8X/AP78qDInbZibyx
	CSNTcDzvmSRhyWPiTX4t+hYyJCrjY4KWO/Y1C1emY84q8QafIqwNxOUg2z/cb5Yb9LBUGlTbtPN
	Vig9LUib6+2wsjtKwwnldduvaQbluyGhUiYipBJl3cA3ZHQHkmg9az7HnFsQ9SOJns9raVCMfqr
	V/j8KWDTn2qlcFcIIIz+PPof7nrXyC2q0PQ0xpzyExOIekYhKOmA+qKOF+EeCtp32V0VtrQi9n1
	b9Vi1f+1kIveURPpRSRPAylXcZfiN+EiKc/0bShtjsrV9SUdRZS9RWHi/L49tfGVL/yXvPtmeJ+
	13blmJDnAvrDToO80J0lnKB9nZUeHeSU/dR2rpB9nkrNDGRidxflCG1exsAHnudFqscjZsp6W1e
	3S9AXuXCT8V7U8+22vR1lS/AEt/LWZXqtq7ukRsDi7ttFfi7H9puJ/cdUmXc6LmWj4VeQ0vZyGV
	Ambtf/Q5uVKf3pYqmrLmRGiszMmXgNT6D2II1QobVcHzS
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr250668785e9.4.1798355751758;
        Sat, 26 Dec 2026 23:15:51 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm346374725e9.0.2026.12.26.23.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 23:15:51 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	linux-input@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: [PATCH v10 4/7] dt-bindings: input: touchscreen: add LG SW42902
Date: Sun, 27 Dec 2026 08:15:41 +0100
Message-Id: <20261227071544.11513-5-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227071544.11513-1-rofikcoga@gmail.com>
References: <20261227071544.11513-1-rofikcoga@gmail.com>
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

