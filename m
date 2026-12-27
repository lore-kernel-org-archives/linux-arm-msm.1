Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798346792;
	b=23uwR5k7dh7eRDWzC0+Y7GuqT2vo/bSiffcTWj7i8JtEd0dva23vqYz9w/BiuHV7rb3q
	 Y9iKYNt/bexLObR0fC+IEz7Sn7K6B9RkuIcG4iCSdXTxO8KrcbHfUgjxVjiXb2yKDdUmF
	 7zJHPB5B5dCWl9Y9LNQ8ppcgoFWL4bFb9I7uGk7eLD/W0zFOzZuj0p6X7lDW/PpRg2cYY
	 37OH4gQ4T+S/njW7cyT70nxmKiXnP8G22bVplNCJajj/YvLEwvDEpuHlD/zgEtxTGJIWU
	 vDTwxPsAZ8wtKWspWXOUp5PRJajN9FOp58VOlXa6UkAI+pw2nMHhXpRXVgaDyDXdMxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798346792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
	b=eCx/ZjqL+ZKMbOpaWB3MH2aYCHotvMUOOtBadFDwMbWqMY0aJyxNRogZ/r8M1o5RBhVI
	 D0l9VKbENiVAJ37rzD+mezaG2uo6dPOy39/i85j0+tjJpIa3pPZCUK9SeBUY6SxFXs8N4
	 51iTOz1Zn7ItVeO33Vki5V5zpoBXP1KwvEaXN7vcZFHt3pCdVbK0SYSBbukdpl309mfP5
	 6bi3ms2tFbC7BeC8zt+l6ELI6K8NrVBfmGqwpDBX4Dwr3k1LGNN7ssfkdKbkVf8o/1KHK
	 L62BuKuzVuE3YxzjBsNHmsUuZIBZ6ND7y1gj6m1OmVDbLoCYfkFl8t3wJ4yGMguyqEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7fBGRv8;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02033606A697
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 04:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02033606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7fBGRv8
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so31503265e9.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798346790; x=1798951590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=t7fBGRv8sUjdJMXCxe3R7KYbQauVpviY+EUjPDF2saZa7CzmS/TFCYV7icacyUh+La
         FAz/n4szMm4Wy5+m/MnCSoI5glUYkXFXLqOeEkbLe6LtUdDN2/+EyxO6Lem05KOE/SYD
         LQhxKkDWe7lBf6rO/Mwndfz32v608PW3fxHfMUBaTfMrE1kIuUxt6V2SHRWx6j7joPYm
         6+UCdDp2B7vy7Yo9STP2vz0qV9fNeWKeYg2j8+TV8DO7tGlMt69TzkxYhfNMJlzGXMtt
         XbvAChyZ/Xh6Tg77y1VpBKK8YfEzL4hKcXsXzjNSisL+pXwhU7v284ZhgWAzqmHniIkO
         3YsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798346790; x=1798951590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cveJmmTdMtb9uClRxaSmWYBaSd7PKDdgRzeCAktn0V8=;
        b=Bbw4Dxyx5rTtpReLiMiUi0L6sowiupDMxELDsuv0Vh+VTyH7sjYLz+KFvvh45Fksyz
         pYx4Z4C+cnL0WKFrzk1BzgGq/K08eoCD7ERRghZDShDnJTh5xZm4XgLmiqJFm2EDeGOS
         sSOCjheluhfyx4CEt4QWkX57ZpL3B7piI2Dk4SrmIsHHFEYSqPNM5lR/KYg6lL/s2R71
         FHD9P1qS5z6XRBLwEsdlF/E23kX7OqQKrc8Kjq/RXQ0XzC1YV7donjVEGXyS756mIrw3
         dOixtKL+5ofAjBnEyQ0ySslVUV4cvrMgy1AlOEGk/DlxwYJDL69Y7PjoWNq+VHDjAYi9
         zugg==
X-Gm-Message-State: AB4q+uG6XrRhdsYIW52XIOpN3md3JJ2VeXAkKkEtKRZLJV05Hz1suuVn
	p3RARXvxWRzPOyX6hkgFkZAhzwlj3jLzEkxYM83QxXh7VkneBr5bNzCv5k9ZsVHF
X-Gm-Gg: AZFdTZefkuWJGS/5l50DzGfTx8IltGZdPNoK7/iQsFtSzhs+XXUklOVlme+DXVvKdc9
	V6fts2j4fae7Di0yGuBdG5EHj296KHsaE7CXYEyGWJigqCg9+eifF4OvhuhtJAI8I+tOgMAt7eN
	wRaRe9gB2g97Qy0RAcaDPmig1dEMTdkucVnIvMnHOo8yaY1ocgrQ/8K505o+Lcp8HEnsgLASQ88
	1KLGRDloJRywBZasCxMNTcMnrAzG5XHP3jPbZ1Yl4qtoZBMUnlVot5/tTYhnn6BTYz5Obq5bdae
	Hy8zt2kyYcCyIF/rsK0bGDTkCvUc4c/ESPAyzSkH+HZkdNG5m23vicx82gkRE+FL7H7CKTqZ9Ym
	/vCbOebYCHZNygbn6ca691ovuuTZLoXo6OMQEjkqRAZlPoG3MQwAmFnA7G0BZDGKhoNwZtcPCf+
	dz4xovoKr7bSQCdhvFZ4qVTiO+k3awQxsYoOW0iMEfmZykCXbiDdVBiGYVI7o+9de88LKWdYZz/
	ouaEwPBtyb8f8OpYqZkJIEq7wLaPfi39ArFlHO6gqCnD2o5MZvobH3XpFiqrb85RFZRt7XXTWhn
	oxyc2kxKNaqwbWjqcLL1u3oAmtBpCgRPUFAy3IrMe05lOwDb8kGaxIDRp6r8vpDPR2guPXoMHTd
	nEclBpY9WHa34PipV76exhgslxA/Il0bu0ba/iDpb7z2pnwne/D9ANIprBmHTD+HKHg==
X-Received: by 2002:a05:6000:220c:b0:4f1:5fa2:f8f6 with SMTP id ffacd0b85a97d-4f15fa2f9cdmr7636942f8f.19.1798346790367;
        Sat, 26 Dec 2026 20:46:30 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (85-67-246-30.pool.digikabel.hu. [85.67.246.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm52219680f8f.9.2026.12.26.20.46.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 20:46:30 -0800 (PST)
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
Subject: [PATCH v9 4/7] dt-bindings: input: touchscreen: add LG SW42902
Date: Sun, 27 Dec 2026 05:46:20 +0100
Message-Id: <20261227044623.20952-5-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227044623.20952-1-rofikcoga@gmail.com>
References: <20261227044623.20952-1-rofikcoga@gmail.com>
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

