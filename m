Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797988044;
	b=dpP/uGh1bvaPEFgutE0Lr2JCISMy+/eTQzw2x8MYeS5Q2FEbnMZtqFKHMZzEDt3bfps7
	 EPSGk8q3Wc4XsE4DRE8AmNwR//I3t0EMCe0dRS3+ODCcFMsTCMLWQavxwaOjylSIejqqg
	 6o58dKdKmR1dja07EzPgWn4PvQf9NhGVyFeWaWdC0rUzMSEW+7hOnkMibmjdQ9CKQkzXX
	 IkfegcHGdJkq1cBdFugK4vkpDOY7H02/4oICrZO70bSYUb+tkjgUyGBstyejYhcwggCcj
	 rKvNZ8Hk7wOxczpJZKRxk4CB0xliovPC5wG8TXIZGlCCIld05WMsABp/4YV1uHkwbfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797988044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
	b=JrJBc1XbPNYEmSiqS4bJRzUoRt3aLY3pjsJQm7KmQY3+lVwBXFFFgeZWjO+4FkpZEftb
	 vnayECGkJ6CtQQOnXddF0+KORGsgY73IwTZf/2VDbSc+/QIvxyINDEKSUtmDHkFjEQmRG
	 VGtXQJPPxysTqBjh4QqRkeKyF1IR0sQXJWvoJQdU0KxD6BcCV0iHFJGumMCgoPvuRh8/A
	 IFcW51Kc4JE2ml+12mu86Y6+KfeqyNWWh7tGm/T07Kbx8iHIrtnsymMbAu/0uv6sXzwAg
	 kka28ImO5Gb2fCd7/rvtGvtkIKZ9xlJTessgGF7yx2PoDpNsQca1YF4R+pcxmSNtmRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=exdUOLeh;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A50606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 01:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72A50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=exdUOLeh
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c566b9e2899so223756366b.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 17:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797988043; x=1798592843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
        b=exdUOLehKKO1EQZbQl1wkd9HyRJAirwDaWnPQSYVgnJVeZKkQmeK95RpbPxxBFCF+B
         K7Vn2Aqg9DUlMJs/bX07BH/mZEgbCpJl6c50xK1QCP5l7jEOInL5s29GMJw7wnNgNZmR
         /bsapCbVUPMRK6gsr9aappvE2DS1TpjMiuNhcUGF3J0u4+Z1VPdOJy8U8z5g8ymZkUs7
         ahjQf6UTe4qtzCb70N5fl/e2mQGjbvta8QJg1tXMiFyYbl3x/Sr34R6APVfA5oQ5+19p
         zYsQZlE6dU5+v9RRrTXrK5AvlepG+eryqu4HIchB7obEUK69Y+jrCaKIUzY66kOc5hCq
         RXZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797988043; x=1798592843;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qujmctlCzvSNKgPzixltXyfkyIaIvIzawfe4roMYoFo=;
        b=jKZyvM3014via4ta33X4WQ25elZXQvBQDRS376PH3rXUNbw7lp/vwW2HK9NBHfsMi3
         9j9VBmVYB+331KDclqnJ6zB+UQQfHeP91HzYoT+/6ECRAGElhYmbSbpMiUrrgqksLSBo
         oxwJ1Wx8ts4ykR80QHVr6+H4TZ/+KQS1CZf9sVW/HNXVZd6kCpmVv+os6lZDh/RM1bCV
         tjDvKl/FwCrfkgsTVkQtR9CgtbKdbbvU3pQfwleJQzfULbc9bOresEoqMi6QS2SWKP8W
         eHL2LaN+5auQrQAT0mKdS9AJUgg6H8p36neoSmQxvhFkRORhpcoedPzueEkcBjM0LndB
         dmMg==
X-Forwarded-Encrypted: i=1; AL+hErFEm02Olxm8bP+DtL0T789qheeKp5aAvGnmtLzeZ4n5OREdxTPXD948mTva1IKRHenKSa9BlFNgMrn6VZIQ@vger.kernel.org
X-Gm-Message-State: AB4q+uECs559W9GV54e+JhYmHm7ieSlRUT+8AJc7JUhoYiOaueAudHHQ
	2Wl4j39syZ9d/NHTlvAfaT9OhE9QsVigYHkIyvfqD1gJyRaktggG4K1B5YfAVtGERg==
X-Gm-Gg: AZFdTZeJdsJiz07VZ16BS7A+FrTrtNn+sUtsCiYgq42K6rYd3FEAVajurzW0FRrKvGt
	bSYTpkxfJh5Hqhwa6Rm2k7M1ecH4n0OZbBqA4LIuAuFrBbiuNhaTOVC5JEMjGGBHxE5PgJSAvIT
	wdWy6gYW357Pjyv50Rr04P7HzMfWZZZHeP54sbkUurTt+o7aQGogwHBOxa/AH3np9+sBEv3gRq1
	WMyjauVYreC/fN+q8geBfB5WA6JodbQho3GHcFLK5wdaizAC8bAba1m7o8FhKtRSgB8NH0J1ZIC
	j0dZ9hOH8ZTyb5Xk9dXGZzKOCzOHGpl6JfaV2JfPd3gJLV1Ts54qvKzFoxr940Y1BfRdm67BzHM
	tuMODXZ/CKWf3xi5ALMu6YAk7qtXA6gKYqsPEMnv9WpNssmFi/6bBayFcGhI5DPBrx2eaFtxtNC
	Tg+xLEzk090s2YlOgnjMBGqQcqfxy8qDSs4GHIo2EWOjNrx5Gy1fwovSEhA4ReW+TG3xX7Gv86J
	/V+iDJTMB5gdwFaNK0S2QzHtUf2E1Vf1U3MlOYfWMxPUWK421Mc+Y/DBsrG7iFCbZ660Q0tlWUK
	OM5PBdaz7x+RChoZ12a7J3bDvZGxHuf6nK7xfmZJIJEHzU1cui1f+ZWF8Kso6iLQQB9G6hydmHf
	qlolM9XTrzxIUvf81TATiReB02jQ0eP6XrEexPaTTYfohUqyF/a7bNwirTY1Vf3/2TV6kar1Ycg
	EqwHHlX9F2FcceZ6xUfoETWa5f0ASmD5nBDcCjEUxI1FB+vroSa0BVce4LG2CWCTVBvv5qxeG4Q
	cLIfnDncl/I9WoRsrt08M/vvZdkn5QC/V1blZQZd1A41cSdoLMaOwndP1cE3eXOO8ZcwGTyd7Jn
	yLtbbEOjxLuhe/N9mYiuvgfKUloHxFASNgZAjvU5B018gcczKGAeUSE=
X-Received: by 2002:a17:907:94d1:b0:c59:8903:41e6 with SMTP id a640c23a62f3a-c59ea949ec3mr245680666b.41.1797988039177;
        Tue, 22 Dec 2026 17:07:19 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a440027sm290722066b.1.2026.12.22.17.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:07:17 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexandru Gagniuc <mr.nuke.me@gmail.com>,
	linux-remoteproc@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] dt-bindings: remoteproc: qcom,ipq8074-wcss-pil: convert to DT schema
Date: Wed, 23 Dec 2026 02:07:15 +0100
Message-ID: <20261223010715.2061076-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

From: Alexandru Gagniuc <mr.nuke.me@gmail.com>

Convert the QCS404 and IPQ WCSS Peripheral Image Loader bindings to DT
schema. The text bindings incorrectly implied that IPQ8074 needs only
one qcom,smem-states entry. This is only true for QCS404. IPQ8074
requires both "stop" and "shutdown".

Signed-off-by: Alexandru Gagniuc <mr.nuke.me@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
[julius: require the resets like the text binding, accept the single
 smem state of QCS404, drop the sentence about an example]
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
I resend this for Alexandru, who agreed to it. It was 2/9 of his IPQ9574
series, applied in July and dropped again. The failure that Rob reported
came from the example in 4/9, which uses clock IDs that 3/9 adds, and 3/9
was not applied. This patch passes dt_binding_check on its own.

I used Claude (Anthropic) to help write these patches.

Changes in v3:
- Require the resets, as the text binding does. The driver does not probe
  without them.
- Allow a single smem state. "maxItems: 2" alone also sets the minimum to
  2, which rejects every QCS404 node.
- Drop the sentence about an example that a later patch adds.

v2: https://lore.kernel.org/r/20260109043352.3072933-3-mr.nuke.me@gmail.com
v1: https://lore.kernel.org/r/20251219043425.888585-1-mr.nuke.me@gmail.com

 .../remoteproc/qcom,ipq8074-wcss-pil.yaml     | 161 ++++++++++++++++++
 .../bindings/remoteproc/qcom,q6v5.txt         | 102 -----------
 2 files changed, 161 insertions(+), 102 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
 delete mode 100644 Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
new file mode 100644
index 0000000000000..87073a599aa45
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,ipq8074-wcss-pil.yaml
@@ -0,0 +1,161 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/qcom,ipq8074-wcss-pil.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm IPQ WCSS Peripheral Image Loader
+
+maintainers:
+  - Bjorn Andersson <andersson@kernel.org>
+  - Alexandru Gagniuc <mr.nuke.me@gmail.com>
+
+description:
+  The IPQ WCSS peripheral image loader is used to load firmware on the Qualcomm
+  Q6 processor that exposes WiFi-6 devices to the OS via the AHB bus. It is
+  generally used by ath11k to start up the wireless firmware.
+
+properties:
+  compatible:
+    enum:
+      - qcom,ipq8074-wcss-pil
+      - qcom,qcs404-wcss-pil
+
+  reg:
+    maxItems: 2
+
+  reg-names:
+    items:
+      - const: qdsp6
+      - const: rmb
+
+  interrupts:
+    maxItems: 5
+
+  interrupt-names:
+    items:
+      - const: wdog
+      - const: fatal
+      - const: ready
+      - const: handover
+      - const: stop-ack
+
+  resets:
+    maxItems: 3
+
+  reset-names:
+    items:
+      - const: wcss_aon_reset
+      - const: wcss_reset
+      - const: wcss_q6_reset
+
+  clocks:
+    maxItems: 10
+
+  clock-names:
+    maxItems: 10
+
+  cx-supply:
+    description:
+      reference to the regulators used for the booting of the Hexagon core
+
+  memory-region:
+    maxItems: 1
+
+  qcom,halt-regs:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    description:
+      A phandle reference to a syscon representing TCSR followed by the three
+      offsets within syscon for q6, wcss and nc halt registers.
+    items:
+      - items:
+          - description: phandle to TCSR_MUTEX registers
+          - description: offset to the Q6 halt register
+          - description: offset to the wcss halt register
+          - description: offset to the nc halt register
+
+  qcom,smem-states:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    minItems: 1
+    maxItems: 2
+    description: States used by the AP to signal the remote processor
+
+  qcom,smem-state-names:
+    minItems: 1
+    maxItems: 2
+    description:
+      Names of the states used by the AP to signal the remote processor
+
+  glink-edge:
+    $ref: /schemas/remoteproc/qcom,glink-edge.yaml#
+    description:
+      Qualcomm G-Link subnode which represents communication edge, channels
+      and devices related to the Modem.
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts-extended
+  - interrupt-names
+  - resets
+  - reset-names
+  - memory-region
+  - qcom,halt-regs
+  - qcom,smem-states
+  - qcom,smem-state-names
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,ipq8074-wcss-pil
+    then:
+      properties:
+        qcom,smem-states:
+          items:
+            - description: Shutdown Q6
+            - description: Stop Q6
+        qcom,smem-state-names:
+          items:
+            - const: shutdown
+            - const: stop
+        clock-names: false
+        clocks: false
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,qcs404-wcss-pil
+    then:
+      properties:
+        qcom,smem-states:
+          maxItems: 1
+        qcom,smem-state-names:
+          items:
+            - const: stop
+        clocks:
+          minItems: 10
+          maxItems: 10
+        clock-names:
+          items:
+            - const: xo
+            - const: gcc_abhs_cbcr
+            - const: gcc_axim_cbcr
+            - const: lcc_ahbfabric_cbc
+            - const: tcsr_lcc_cbc
+            - const: lcc_abhs_cbc
+            - const: lcc_tcm_slave_cbc
+            - const: lcc_abhm_cbc
+            - const: lcc_axim_cbc
+            - const: lcc_bcr_sleep
+      required:
+        - clocks
+        - clock-names
+        - cx-supply
+
+additionalProperties: false
diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt b/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt
deleted file mode 100644
index 573a88b606773..0000000000000
--- a/Documentation/devicetree/bindings/remoteproc/qcom,q6v5.txt
+++ /dev/null
@@ -1,102 +0,0 @@
-Qualcomm Hexagon Peripheral Image Loader
-
-This document defines the binding for a component that loads and boots firmware
-on the Qualcomm Hexagon core.
-
-- compatible:
-	Usage: required
-	Value type: <string>
-	Definition: must be one of:
-		    "qcom,ipq8074-wcss-pil"
-		    "qcom,qcs404-wcss-pil"
-
-- reg:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: must specify the base address and size of the qdsp6 and
-		    rmb register blocks
-
-- reg-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "q6dsp" and "rmb"
-
-- interrupts-extended:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: reference to the interrupts that match interrupt-names
-
-- interrupt-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "wdog", "fatal", "ready", "handover", "stop-ack"
-
-- clocks:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the clocks that match clock-names
-
-- clock-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: The clocks needed depend on the compatible string:
-	qcom,ipq8074-wcss-pil:
-		    no clock names required
-	qcom,qcs404-wcss-pil:
-		    must be "xo", "gcc_abhs_cbcr", "gcc_abhs_cbcr",
-		    "gcc_axim_cbcr", "lcc_ahbfabric_cbc", "tcsr_lcc_cbc",
-		    "lcc_abhs_cbc", "lcc_tcm_slave_cbc", "lcc_abhm_cbc",
-		    "lcc_axim_cbc", "lcc_bcr_sleep"
-
-- resets:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the list of 3 reset-controllers for the
-		    wcss sub-system
-
-- reset-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "wcss_aon_reset", "wcss_reset", "wcss_q6_reset"
-		    for the wcss sub-system
-
-- memory-region:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to wcss reserved-memory region.
-
-For the compatible string below the following supplies are required:
-  "qcom,qcs404-wcss-pil"
-- cx-supply:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the regulators to be held on behalf of the
-		    booting of the Hexagon core
-
-- qcom,smem-states:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the smem state for requesting the Hexagon to
-		    shut down
-
-- qcom,smem-state-names:
-	Usage: required
-	Value type: <stringlist>
-	Definition: must be "stop"
-
-- qcom,halt-regs:
-	Usage: required
-	Value type: <prop-encoded-array>
-	Definition: a phandle reference to a syscon representing TCSR followed
-		    by the three offsets within syscon for q6, wcss and nc
-		    halt registers.
-
-- memory-region:
-	Usage: required
-	Value type: <phandle>
-	Definition: reference to the reserved-memory for the region
-
-The Hexagon node may also have an subnode named either "smd-edge" or
-"glink-edge" that describes the communication edge, channels and devices
-related to the Hexagon.  See ../soc/qcom/qcom,smd.yaml and
-../soc/qcom/qcom,glink.txt for details on how to describe these.

base-commit: 7ad834322f1d5d4dc923aa6399346b4bfaab19a9
-- 
2.53.0

