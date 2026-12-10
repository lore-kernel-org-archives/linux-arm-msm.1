Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871416;
	b=e/9BHc3S0iol8roLVwQk874UfJYdWRiSwfDsdSFUhg2hEnNRSKG3N5Vr75xXGdmMzUKa
	 xQ7V3hLwAvd30e46IjyHccFdTjKc16cyJ2AvGZ4wp5QeT7bsdStEWo/bQNkL4D/DK72An
	 gF1jPxis6NOraQ5c8V4qEtMx19bGJCVTbJmqBaBH7Czk1lQF+uhVLNPA+AWDGq/xIAg3e
	 WJ735uzNMexORiYj8uQEyLRuY6as4qhRlNqt670sKLePLua1py2fcsnSsO/LYyF2CMPwp
	 3s3/WLZOXezLpjl4OdEqPClpw2R+lj/L7F9AYD29ehC4iix6YbHLVrpv2KJ9AbttTFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
	b=13q3rIyQKSr5Ftbpl8zZVFUIp4iBk3HAQRm9uSqSj2hqlePSBRr9ynpsRyh9bmTrHolg
	 dK8JLF/dZ0dxV3mQFPf+IqQ3a36I7KaN7ECtLuCoiAyvA+KEVkmOliYLWjjsjOi8ykKQp
	 10xZBIuSSWJpdk1bZG/3mETlVnJ8BJqj85sWN153MpoEtY6PhIHxnqn96SZ8llEUK+sDZ
	 WpIOjHuEaO3gcivOvbnAeCpwa+82CNRd1lazTNQKJXlNOzNFAzxKU3Uere5jlDwXdYUTE
	 QJfocpHsbGCqrAhy6idnsGRC8F1nbgfLlU0kWGy2hONmv7NIZGuQHUEXE5SyfNppW0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM9Yq3CO;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E139A606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E139A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LM9Yq3CO
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so279494a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871415; x=1797476215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
        b=LM9Yq3COC2yZxsiruV+gyDEHFtgx0bDCKF7oYln56DBGvoJq+NUW/dEY/TKQfWoeL5
         A/9+W3uG1Iosgsllr+gMVCvT5aXgUBgdKhaqYN+ykyXDd5JbUq9bNLe4efJlFQEtHwep
         IfaCenCBXJc7qPai94hC11iavf2gWJECEyoy1FzJVqvdL7h/peF5U7vXQQkEAdIVH9l3
         Y9jAuWe9xuzKauH4Fa5j/mJLVrEPzs1vVX8JYHe9VVWNtsSdZAaNGDDU7tQEM0hc3ABu
         AgxByUTVXHveFzAxDUeTS5Di3ir11KFw8lpYU2o+p8YioQX2z25VKuGGbZR9lPXTQidu
         /2hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871415; x=1797476215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eo/p9TzbyEt5MQuLWdmRFevA1H5mKBuwWlrkTXy13Vk=;
        b=f79eC4zklBTKNG9E+vVOsGANFpvj3VJCas3cP8fxnL+04veYhMOfUbV1qzam0Q8CNy
         1EV/NbTwM8I1dSOdvXxski610jhwJQkhIEjo11Aqial0AzOLW5BjS7PEr5+2zk2O1PFe
         KyQo6cMG/6tTDx6zlEZKGWviwlMhRKI9GETxl6J+EIIJLXQIbRU/gzwh7IacIRgxArbc
         wTyP17RIHRh/vvptxwuRonWByY96kgXuJ8SJRqsk2xNoYu8wm9TV/tjbHZx1KgsNeO9G
         T1KM/O1eWhtRPn4HTUwMbfY9/8KlcHJRehcCETzW/CymmEcYO0ZMwJzPk2NYC4npIggQ
         eppA==
X-Forwarded-Encrypted: i=1; AL+hErF945wmmrwEqcuY8dpPmf37ij6ibOEZJC9dzvZqqr3VCVrqkGz6gKN6tUT1MVFgWFaSi0jtsRo21mnZbwRu@vger.kernel.org
X-Gm-Message-State: AB4q+uECZjAVqN5vY8Jhcktd/UWoUlJQkom4Uno+KoCbpmteDwtMqZDe
	W0T70DtOuEPFNO0SIj3iYXgCWIl41QSjf62j8eeM8pwO85+OXTfIGXWv
X-Gm-Gg: AZFdTZe3OSD14qgJIxwKcX7SDYsY1UOqxo+QZnzXO2Y35KKJVX1jpzGJGuPnoWzUV1y
	5nk153swVKwkMqt/RG7ngsLlO7/mRa1PdbZRWmj4DCC8WvJZ7bRV8PA3YuafP8qfGllfAPqBQ/x
	J6HGMG61lKubIT2KDM92sbtF3F09vZkKE1zpDt4CZCAX49W1LBj/vVzXb4EoxAHhtBygo74znVc
	r4mNiAoWWzEccQQ2A5L0I7QywS0DJyFwl/WlR5zbwxRYBmbFqwrj//Ay3NDb2Vm7EQqo1pPHPKI
	bTa0kPqAVg1PI4sXI432FHwBFDevsxFZNQAOXLkOQ5SvtPcwjez3YBv0HMyDz/fbVFZzu5/TCP+
	L4ndqNfbNj6xRFneLZiH3eiKQGsWQ+QlD6lqtdLnRGzK35T7+8Iu0s5YK7nWCbnSSXA91F6t4+q
	H2GAW/7dTJ7MjBBhTWp3efkSuLbXDiD7/8UKyp5r8gPQbJa65UJy1jy2wRrIO7oy95KCQvxgyCj
	qmQP2hLs2NPgc6Wq0MyZbnmprpD/7MM60wodCXE7Um4gGOaJXeU/+sygabHvpmNe7CjJix5UZ7X
	gLUTNp4yPSUUlaFeQWwHT694YakA2Vj8
X-Received: by 2002:a17:90a:c2d0:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b88144af01mr4755365a91.6.1796871414944;
        Wed, 09 Dec 2026 18:56:54 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b0b:7850::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm610627a91.0.2026.12.09.18.56.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:56:54 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: usb: describe the Xiaomi Elish keyboard MCU
Date: Thu, 10 Dec 2026 10:56:09 +0800
Message-ID: <20261210025628.3190701-2-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
References: <20261210025628.3190701-1-liujianfeng1994@gmail.com>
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

The Xiaomi Mi Pad 5 Pro connects its detachable keyboard cover through
a WN8031F MCU hard wired to a USB host port. The generic USB device
binding describes the port but does not define the MCU's supplies or
board signals.

Add a binding for usb3206,3ffc that documents the two supplies, the
default pin state for AP_SOC_SLEEP_N and the optional notification
interrupt.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

 .../usb/xiaomi,elish-keyboard-mcu.yaml        | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml

diff --git a/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
new file mode 100644
index 0000000000000..9d675197f2887
--- /dev/null
+++ b/Documentation/devicetree/bindings/usb/xiaomi,elish-keyboard-mcu.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/usb/xiaomi,elish-keyboard-mcu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Xiaomi Elish keyboard MCU
+
+maintainers:
+  - Jianfeng Liu <liujianfeng1994@gmail.com>
+
+description:
+  The WN8031F MCU on the Xiaomi Mi Pad 5 Pro is hard wired to a USB host
+  port and connects the detachable keyboard cover to the host.
+
+allOf:
+  - $ref: usb-device.yaml#
+
+properties:
+  compatible:
+    const: usb3206,3ffc
+
+  reg: true
+
+  vddh-supply:
+    description: 3.3 V supply connected to the VDDH pin.
+
+  dvddh-supply:
+    description: Switched 1.8 V supply connected to the DVDDH_BE1 pin.
+
+  pinctrl-names:
+    const: default
+
+  pinctrl-0:
+    description: Default state that pulls up the AP_SOC_SLEEP_N signal.
+
+  interrupts:
+    maxItems: 1
+    description: MCU notification on KB_AP_I2C_INT_N.
+
+required:
+  - compatible
+  - reg
+  - vddh-supply
+  - dvddh-supply
+  - pinctrl-names
+  - pinctrl-0
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    usb {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        keyboard@1 {
+            compatible = "usb3206,3ffc";
+            reg = <1>;
+            interrupt-parent = <&tlmm>;
+            interrupts = <83 IRQ_TYPE_EDGE_RISING>;
+            vddh-supply = <&vreg_kb_3p3>;
+            dvddh-supply = <&vreg_s4a_1p8_mcu>;
+            pinctrl-0 = <&keyboard_mcu_default>;
+            pinctrl-names = "default";
+        };
+    };
-- 
2.47.3

