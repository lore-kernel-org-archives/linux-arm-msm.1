Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633493;
	b=r3bmw+HYRbtAof1lkEQ1j8vuipIN671d65d+kX+D6LJvq+h4UQ40PimJevc9ZHlq7oOP
	 vXmDIJPiLKltyKAE/Uve3sgMV3gK4JWeZmcctIh6eMIrz/6C9FDVdgtRMu1E+coEoW/3Z
	 0uE6qRm76I0YgyqVWsjHppl1zh1ApTRta8HuPT/ELdJ+KZRttvotmXp0L/onpWYHpiz5i
	 4Ppm4XNTZ02LBz2IdMUyfr6ADgpnYgBANRLAAe/UVK0RDxOT7kBkjJSLo9vzcLlIWxtsK
	 P91v4h9nk3ATubpITaMntjPpSqFYeWwKk9wnavRevjBuDqNk2amZieKYhABrOWimvgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633493;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jArqZ4qrHgsr/Pl24kYBEWU6+KhK/TapFro9IRL/aOQ=;
	b=NAfpQ5BwnqhOGcaaMJnTM+IKAsuMXUmzQe0zZ5BrXSeeEUinu2ErJP9buC6CWSbqhHX0
	 sXTlCDEpLCqVSg+THhbkriQmV8vRfR5+iCh+agXBHNsaehpAFeuHZSHnlkz/64gzxGUv3
	 /42/F0+Gs3IoID+0zTAFymTvaWaPxZcu0mNgQc4XtFXXRP0KcB0V0ND8NMfSidJdc10er
	 yL1v5N/3A1ADspOjI7pPGOTYF0wvXlcAQzQTKKZ9KlWnXoNYZ6+2EKw05G3wMA07Zzb1v
	 emWLGukqFqXZzKGq9Ky/XP4cGL4ndFpKOq0RYzPHc0qpIsFC5egPbs9+ExhsjLLz4cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=ekfd7UIB;
	arc=none smtp.remote-ip=95.215.58.205
Received: from mta1.migadu.com (out-205.mta1.migadu.com [95.215.58.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A4F606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 08:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A4F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=ekfd7UIB
X-Envelope-To: linux-arm-msm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=azRa8NJ1brHTtMXoSWZvDO69PvAeXhVjLpnnYMYcNMk=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633490; v=1; x=1797238290;
 b=ekfd7UIBIq4AfbIojSTIsjZFljQ0lGNYAXbLrYMwBRHzVsONsmH7ulYJLOlKO81RsXhzqp/f
 v8pWqyvpTXlZM8A6GH1o7145StWX+dbyPrhyRoQxHMcXKz6Q2sxkMppgMdnFGdosV7Q5uMTMpCa
 BUCI9t+Zys4/ldYRK6gPY9xypQgqHjOusduge1w2LGvmY7T62+Z4FydrUKg6KA0LD6Ul/+e7FuF
 NX4X5ORKLYhIwp1XsaTXVCBPqcNePy+O3D6PQiRIyICO8ZkywTe5cPCWAiJmeY05oXeVcvQltS1
 5/HWlaBKrKLm0G3V1uIsAl8daeTqABMyvFvGq4TjKADqg==
X-Envelope-To: linux-arm-msm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 819023c7627d1a45;
	Mon, 07 Dec 2026 08:51:30 +0000
X-Mizu-Trace-ID: 819023c7627d1a45
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>
Cc: Val Packett <val@packett.cool>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: mfd: qcom,tcsr: Add SC8180X compatible
Date: Mon,  7 Dec 2026 05:50:36 -0300
Message-ID: <20261207085040.152124-1-val@packett.cool>
X-Mailer: git-send-email 2.56.1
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

Document the qcom,sc8180x-tcsr compatible.

Signed-off-by: Val Packett <val@packett.cool>
---
 Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
index e8a681b5e6ad..8a4f0759ff4e 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml
@@ -31,6 +31,7 @@ properties:
           - qcom,sa8775p-tcsr
           - qcom,sc7180-tcsr
           - qcom,sc7280-tcsr
+          - qcom,sc8180x-tcsr
           - qcom,sc8280xp-tcsr
           - qcom,sdm630-tcsr
           - qcom,sdm845-tcsr
-- 
2.56.1

