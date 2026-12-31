Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718998;
	b=jiVjxAV+rGJ0JlIFbiciMGek8IT+7JhrDqjRLsfQBiJMbgHcKOd8/1kXGsGW9K/h3gz3
	 OedDFEDYp+g5viGGAMabAbYpyUoNZeZgOukLEij5uxrKHpvyY6OS+3P0G2aUGyGxgvF3Q
	 OoM2rNr0XMb0Pns4wFdX7CRcc4tPUpcfZu2gH24EqbaRN19VAgmX26YjoHa6bW8HQqrTD
	 dsbVAN4R8oOCIwwQs3plXMZChjM2x76LzJoU3kEhJLVn4eIK8IkzqiQyKv9x65boAJAOD
	 +iOIxzHHxLRlfpr7nv1NBoAxIEBuZrzTGymHo7TogKaw48sHmu6jcKG3w1GCBMcKcGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718998;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KKTojVtHW6pvemXkd6oId42LPWKAgZEwoA9hVKKso30=;
	b=bXQRNd3sSGtRn4TK2G2V3goyD9lDBtdF+cP3UGZjZXUb0R9nVScH5cAPYNPvKhBrpuVG
	 mKDKCv3/RxALcH07IEyBNTv/klq4/k0frsNDFBN+ncjJide5MoDFwXOWEyJCkA8uR6+rM
	 JlzMy8QwsKyZx3iqETRIXAEi9smRMc1CZsQcNb34cayR1OFdPT0wZgbZrJi1ztTwG2AgN
	 KHr7EU5dlMApjlHNvoevgajWTWA9lipI5iOvv5UYWtrbI+a52dzYrtUeqpqA7gGmejNnk
	 /ybyR88J5gCgi0VGUX3tHzmJdnM9NdiTuUzwYtfJlcaKjRptvRIH97FIG6Kj1cqziNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nqLE7eRz;
	arc=none smtp.remote-ip=91.218.175.141
Received: from out-141.mta0.migadu.com (out-141.mta0.migadu.com [91.218.175.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE6E606A686
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE6E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nqLE7eRz
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tAFz9OfUYRLs+iOpuPNKf4HfguZ96mEeoKfrgalSeAg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798718995; v=1; x=1799323795;
 b=nqLE7eRz9aYhYH0f/wO8iBq3CVKwMbnUuniM4LsMFkJD3ZhNtleCLk03V9ErzvqeXO7MYL3h
 Mu2ycs0AwrO2YT80XhciEicFS+ZH5IB4dhHs4CUBuaHyMqfiz8zG76pJyZV/SwwXtlov+8nn1uk
 ayrsV8CQMZGmzQ71nPTG6pLI=
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8b77ba01bb328184;
	Thu, 31 Dec 2026 12:09:54 +0000
X-Mizu-Trace-ID: 8b77ba01bb328184
X-Migadu-Flow: FLOW_OUT
From: Luka Gejak <luka.gejak@linux.dev>
To: Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Collins <david.collins@oss.qualcomm.com>,
	Trijal Saha <trijalsaha2012@gmail.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 1/4] dt-bindings: spmi: Allow controllers without registers
Date: Thu, 31 Dec 2026 13:09:28 +0100
Message-ID: <20261231120937.36072-2-luka.gejak@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231120937.36072-1-luka.gejak@linux.dev>
References: <20261231120937.36072-1-luka.gejak@linux.dev>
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

An SPMI controller that drives the bus through GPIOs has no registers,
so its node has no unit address. Allow such node names and move the
reg requirement to the three Qualcomm bindings that rely on it.

Explicitly allow device specific properties on the child nodes so
their own bindings can describe them.

Co-developed-by: Trijal Saha <trijalsaha2012@gmail.com>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
---
Changes in v2:
- New patch to allow controllers without registers while keeping reg
  mandatory for the existing controllers.
- Explicitly allow device specific properties on SPMI child nodes.

 .../devicetree/bindings/spmi/qcom,glymur-spmi-pmic-arb.yaml  | 3 +++
 .../devicetree/bindings/spmi/qcom,spmi-pmic-arb.yaml         | 1 +
 .../bindings/spmi/qcom,x1e80100-spmi-pmic-arb.yaml           | 3 +++
 Documentation/devicetree/bindings/spmi/spmi.yaml             | 5 ++---
 4 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/spmi/qcom,glymur-spmi-pmic-arb.yaml b/Documentation/devicetree/bindings/spmi/qcom,glymur-spmi-pmic-arb.yaml
index 44c864fd5fc7..1fa7770e3487 100644
--- a/Documentation/devicetree/bindings/spmi/qcom,glymur-spmi-pmic-arb.yaml
+++ b/Documentation/devicetree/bindings/spmi/qcom,glymur-spmi-pmic-arb.yaml
@@ -90,6 +90,9 @@ patternProperties:
           cell 4: interrupt flags indicating level-sense information,
                   as defined in dt-bindings/interrupt-controller/irq.h
 
+    required:
+      - reg
+
 required:
   - compatible
   - reg-names
diff --git a/Documentation/devicetree/bindings/spmi/qcom,spmi-pmic-arb.yaml b/Documentation/devicetree/bindings/spmi/qcom,spmi-pmic-arb.yaml
index d0c683dd5284..83933b1c9334 100644
--- a/Documentation/devicetree/bindings/spmi/qcom,spmi-pmic-arb.yaml
+++ b/Documentation/devicetree/bindings/spmi/qcom,spmi-pmic-arb.yaml
@@ -83,6 +83,7 @@ properties:
 
 required:
   - compatible
+  - reg
   - reg-names
 
 unevaluatedProperties: false
diff --git a/Documentation/devicetree/bindings/spmi/qcom,x1e80100-spmi-pmic-arb.yaml b/Documentation/devicetree/bindings/spmi/qcom,x1e80100-spmi-pmic-arb.yaml
index 0f7089e0950a..68fafdcf7ca0 100644
--- a/Documentation/devicetree/bindings/spmi/qcom,x1e80100-spmi-pmic-arb.yaml
+++ b/Documentation/devicetree/bindings/spmi/qcom,x1e80100-spmi-pmic-arb.yaml
@@ -84,6 +84,9 @@ patternProperties:
           cell 4: interrupt flags indicating level-sense information,
                   as defined in dt-bindings/interrupt-controller/irq.h
 
+    required:
+      - reg
+
 required:
   - compatible
   - reg-names
diff --git a/Documentation/devicetree/bindings/spmi/spmi.yaml b/Documentation/devicetree/bindings/spmi/spmi.yaml
index c1b06fa5c631..39b8d1b31521 100644
--- a/Documentation/devicetree/bindings/spmi/spmi.yaml
+++ b/Documentation/devicetree/bindings/spmi/spmi.yaml
@@ -22,7 +22,7 @@ description: |
 
 properties:
   $nodename:
-    pattern: "^spmi@.*"
+    pattern: "^spmi(@.*|-[0-9]+)?$"
 
   "#address-cells":
     const: 2
@@ -50,8 +50,7 @@ patternProperties:
     required:
       - reg
 
-required:
-  - reg
+    additionalProperties: true
 
 additionalProperties: true
 
-- 
2.56.1

