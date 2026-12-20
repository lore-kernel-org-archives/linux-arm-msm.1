Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790131;
	b=hc6wFN4N29F1BRJzMo04ZRFYEAIIwNVNXxVedTmrkiOzBhc6jK1T8QRSC9ncIAA8yjD6
	 s4YJ3AupUwzNt2tpnn1dkIHgi/T0DgGEgB2odouOgbaf5A578a7Df0W8uV0GJcbJMv/cR
	 qkKnR/A04Ji0QMMV7k19uHcX0ewiWVSc/9fsVuw3coOpuAfhgkCD4Cse3rpqp3cKOV94P
	 I+Px9wFv6qmakulNVZXUNtIkjnixizrk53yqJgKBV4Bd320D7F9jn2Tn09CjYB5acgqbl
	 p1cMVgyLXzRzJVk/SUxa1tHkU37asQ/kXxtoAj7wL6upeQ5lS4tp5CKjxH7fyGsCCCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fjzvXS0/3vKj7EL2+C8VIp39NQXJ/7uamBAEqKWrobY=;
	b=d/kGPi3HuafrF1YLVO28dHEhKieek509fiSXGQHVkHiJ4uBpPbndpCAZnMzsi2B/Wwhd
	 oA8p9JbmDfMWpCs7fY6aKk9cPdtzqg48jvrYolbn2OrM7RfOoEQM6LKsz1Vy4iplBZmW3
	 jAqEu5m3ADCEBKnYVvLLABsNUgqjIOAV4g8RTpHSpeX/ILjyl9yETJw/Yzw8lQZOn6CXt
	 Fw/uAtdFBpXHx5Q6jDX+uKrO/c1erDroIBaNCrjw8XR0jDyKKcLpWNG+GAXmyF9FHSFSp
	 9VelAN34gMp3+KjnVN/XYwg34I53JerTUbHQmani3OJAtKSWtpHcIRRQNb/ZkLsmukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnoLnE5I;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BEF606A32F
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 18:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16BEF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BnoLnE5I
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so9088974eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 10:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790130; x=1798394930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fjzvXS0/3vKj7EL2+C8VIp39NQXJ/7uamBAEqKWrobY=;
        b=BnoLnE5ISXmK4tZ4L3StMQzG6bZaUwdcggxD3A/LhjZ3HvpBTpwnHF1hUao5dcZB0E
         rNpjPg0xSxjpfXt5C5Yq+tddbGk/IMawS1narvu3YWdnZ4YIhEetFmRFJsfhwsCoUJQg
         jOtYW/npcKPTgWT5K4h45vstQnTBwbt2+AxKA7ADb0dO/Jky9TMNjK4Zsj4jQBx6ogdP
         AKsxAzUfWPDvic7Nhm1J9IBPY/x+juI0hlpXDN5ABl1Zw8zgVm9tGXaF87C7joPIw4vP
         thZY+te3bL/qRlDR02mJSU4BXFbGthq7lZ7HKsWc9Anx1TIJgAUQPQA9kx1OWwrtsODj
         Uj6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790130; x=1798394930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fjzvXS0/3vKj7EL2+C8VIp39NQXJ/7uamBAEqKWrobY=;
        b=ibPnNboSspldXBfM/+yIZf7eKsKy7Fj9WmwR+gpFoQ+QruIzNVJdjTf/HjnzWh1NO0
         PPcntBU/+OLQK9McyonqA3V32d8gk5KXdSuqC8SN/rysdrkhzOAtH2Yz/PyUoBNouT7o
         s2FzO3q0NaTUebGz05snyTOKKOQsygDTBmrkxae/hu5i99uphZqI1D/5BXZReHDd+rKB
         HB9+0g/eoLjPOBPnry0udIOKlHSKXBFwoDbCnV0XofSfy/tLLwyHRRv3txD+gZLbwfrX
         ANeYDW4Kft6dyeUJr4SfyzCU8b6ouXGnB3bcLKTdzzf/Wvm5UMdV/SSZC245rXauxsC2
         p85A==
X-Forwarded-Encrypted: i=1; AL+hErGLqGcUkRf7oPdfFXtBJBwCd8hTMxWuQEtfRh3xGubT0+57h/F8WiTqGp3ceFrQSazsA4RR53sOJQ7jUMgP@vger.kernel.org
X-Gm-Message-State: AB4q+uGasj2MYtpOvqpZ8CWQym+3Z90olqu0ET37agj2iK+RHfcvDqQo
	9LCo9/a2tuv1hdRWpHLDOfoCc6K0Xmd/gG5WNqMMcN3cMOziriB3lFYj
X-Gm-Gg: AZFdTZfqTI3sJ1p6gCVCfITxc/gjH/qoy0x/K83Bzi4RJgriEZkTmP7mkCDlXLmzUYn
	it+uohQBiuzHxqLsXaLITuuIjmOUwxUDot2vIYAaVJxU8Gb3uuY2QKdvZ0ZgIRXmce3oRlDnKA6
	FtbQYU4aU3pzx66gklMblAdoMWCeMgQNgAwUoXIAlBD8MaOhxnXGDkzzcWqrPxvEq9T9Pc4G7ft
	ESQLO0khZXiw5CQDj40h1fPIajaQeGlWHz6hvyPpTUS6TmTLNWzA12hxufpmmSPgNt4i1OmWRMI
	qEFL/zNrPGHxTbrKyEICgIOov/TAeZviPTJYUBgdvpsZfk7KsAfrU5iftkuKepv0NwQuyQeAxls
	73YunucuSOKLh79Z+7/U3Qhy7XoAArBQrlbxFxDNCU4Q8fSH79Bdw+pbyZHg4PwSv3cGjpB8/z6
	8Ak9C5+N69X+ZPK0VHVaTZvtxI+JNztbCgEfD+9wewmHbD9TkiWNGI1rB+EXYyvrBQvW6d+mRrW
	1QPz0wFAnsUd1o695yWhktgnfBLSnOxf2owc7amw5V67uuZoyc2GUTGAjL+zJkTeFpkeI/UwdiH
	1tUpgt5OP0z9yFesTNv75RzYBJp5Ca4GyYM9PQMLGwSQzkaLIPtEFIYmDOqo
X-Received: by 2002:a05:7300:1826:b0:36a:1709:458 with SMTP id 5a478bee46e88-38a9a4c16f2mr7570663eec.27.1797790130185;
        Sun, 20 Dec 2026 10:08:50 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm17417686eec.19.2026.12.20.10.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:08:49 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sun, 20 Dec 2026 15:08:39 -0300
Subject: [PATCH v2 1/2] dt-bindings: slimbus: qcom,slim-ngd: Add the
 SDM630's controller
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-sdm630-slimbus-v2-1-66f04d7a98c5@gmail.com>
References: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
In-Reply-To: <20261220-sdm630-slimbus-v2-0-66f04d7a98c5@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: Dmitry Baryshkov <lumag@kernel.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797790122; l=1123;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=SgOcXxSj1xesp6oz3Y2YQig0i1Tkqu+85CEnIgHiE7g=;
 b=ZqYKfGwOoQ3/hIDC7Au+S3pOFMpyb1sC0/8HUjtAh5o5UHt1JzUrvjxIkpQ7w7bCLoGO2g32b
 q7jMUpXKw2qANMZoHutW+DOlSJAiTbXeO/c/xTv4A5INXr89L30FUHd
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

Add a compatible for the SLIMbus controller of the SDM630, with
qcom,slim-ngd-v1.5.0 as the fallback: the driver handles it as it does
that one.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml b/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
index 27a92b79c724..fdfd83792830 100644
--- a/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
+++ b/Documentation/devicetree/bindings/slimbus/qcom,slim-ngd.yaml
@@ -18,9 +18,13 @@ description:
 
 properties:
   compatible:
-    enum:
-      - qcom,slim-ngd-v1.5.0        # for MSM8996
-      - qcom,slim-ngd-v2.1.0        # for SDM845
+    oneOf:
+      - enum:
+          - qcom,slim-ngd-v1.5.0        # for MSM8996
+          - qcom,slim-ngd-v2.1.0        # for SDM845
+      - items:
+          - const: qcom,sdm630-slim-ngd
+          - const: qcom,slim-ngd-v1.5.0
 
   reg:
     maxItems: 1

-- 
2.56.1

