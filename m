Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046412;
	b=fFxkMeWpZ+20pMxEuTDMcIw+AyJCk7q5NfMjd0peaIPyIETQyZBNtZpoD181N/5OIlZi
	 gMYN1s6wvQS1MibZscNBDqq9ibmo6/4kE+AXyz7FEQ3hfs9mH2leMvJ+UjrUfUSCSKhAg
	 eZLXK66fGr5SaR9SeL+2pX9yBf/1aOL5d3r/hUPSw+SrroRRJy/f0hc2kFlXuNJy3z7zS
	 M8MOI3UANdvwB//kgNjSzVQhp+NO6igWS1VK5NrmZ2WsBclxI/xWAyteE8BJjDofdYF9x
	 NcPc09JFogiIWbQU/xHvO6wiJOdUTChmSnd/uhJsiOiFT6L27rXxx9WxXJ9FwqLipTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
	b=fvbl+zy0LWp8hwzv80vDLvibhyc2VsrXHPFhUVETxKWbX0wU2RUHMxu2jzVB3zF+VFv6
	 E8Om3D5/jjOLV7e5b1HpxT+r7beJz4995b9we7aUX5/xXC6B3QoGcIybofcPdiWK6mDMH
	 eqGrRzBmXIHYsMUBHhVy+T1rsyZD8GmRWtqQtoERf2ors9e7cwCO+89HbkeIHK/GsK6Dd
	 H8WLUDY9yRR6869LkjC06pEvWpi5a6DzUp2lf8OuoqB5e9y1xvT60/6pUF+dVdmldLMIi
	 /dre+AM+bEoybHhGbrw0O1USL5F0ZB8+hAv9Il9PRaxHrqwIFF7ksrR1uOc9/BbrqJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D802606A339
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D802606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQfBVZVu
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491846221ffso9258993f8f.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046410; x=1796651210; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=YQfBVZVueFSnsWJBDh8U8ta+qPnR3UvmUEfK5SgyWC1f37jwIncDEaSmnWhy/ZRuJC
         PFJLeigXJGHZEJWjXe6EAhg7+TMFSBxSMVqfuCO3JjGQK4ojc7q4uvkgZFtOZQpNjXqc
         COLnfQM4KOGFN7iz0uSNGnmzRDNRMDW/DIb5hhHgOFhO2aw1NY5QKYjBRhddXsYaJsjK
         CsF0VN5jDvOrJh8rqWlgPZVolPWQxZAcNN930SNDFq83YHQ4GYb1/neW6qxOzKz8td/Q
         IRb0mb3iqOUvUbudnBgaSfD6VyJtuvLECz1rz5806oi7vthewqUsxPgQ0aFrO9cq8kbZ
         ajyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046410; x=1796651210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0gMkbbLOot3bX7ZvRSJsql+Zsoh4W/ttXNIHMpReErE=;
        b=ekJFTAikZeGXZCaHr3/TYd1dV3ffgT7LU0UAeWL7gHPk9wpCWDjkm4atgecbJ57LAy
         zU19fOOdxVUnEo5eAP8RAc6V6i42f8tVbzjP8Zgk5/pRDLc6ZEj52mEMLAUhtVznK9fw
         dgy5Issg2cZM3a1V7xsaWZlB7PynAAuRa4bdu5XijzsBZk3a68XEvAsyxaquzrSuvzUP
         2MEpBh1qXQmXQgAkSlP6vGs8VEcg2zM8OHhwbDJ/xkYsAcmvdSWpnSdTWDdoiUsHzEJG
         73e3GW6fd5L80ptITdfVhevbJhwTMg/fW3fh+wiW6mK9WDpDGV4q1kTAtJ3yNyFVLMc0
         vhmw==
X-Gm-Message-State: APuU4Z+R/UC5tl68e2w9gSK81Dz4UJ1NjvSvTroYfS16ghOeVy0XY0uB
	FBvG3rfYcJ+m5XSx596mc+batQysCxJs3Qp2DdHIvhAPIMLRW+RykHb8
X-Gm-Gg: AZFdTZdebBjpvSRvs0P+pVfog430nzaUs1elaCxH8g+MQq8GnQq/B27JTHHq/3Xvjiv
	FizaJtSI9oXPIPF/cyx4ukh1t5ZpJr0jVO8kA0jJYKS1l9RcPaFmjN4IpcV1TpSxI+7XYgF6f9L
	KAoh3VWyeCyOJC2su8o6UEQ6xu9c4f54VjoJq19PGx4gszu4VeZTIs5jSvtNrsaR+JSCEiPEQf1
	LPpqAzywVN+BwttMNf3dCyQEuF5eQlt9oUTXNI2aAcKHk1DYUQVVAkiYDIiE5Tb25q+nH6lWIxE
	CdFnPOYTp19S42zEkP6tFdYmaeB/G0imUxzjdQ+Jw0QLkW4MwxlC6+wCxfMGycho34z0SO1JQ09
	JvZpVLtiz21EHm1txya2Zwix98fZa8A4OMnh9Z10l9CnxaGd6USoUsn+c7KbDGzvKeHM0/Q7w7j
	aJjCa3MeQ5MkXVNR8jGR/NJA2Lym+dfxLSQi6ZissG1NGqO/LMldrhZ40wXS7XNF2+m7M7jcJov
	7/jHDJ7e0Ho1A+dLkku+MIUPKuqFw8FCIzcROE4+kOSyGgW5SRrhRqMZ5i+xDS4d/Zv3FR6VBr3
	/pPFb13PHD+asQj7nfOKkDKOSCnjY9s7ZFG+8Q==
X-Received: by 2002:a5d:5f85:0:b0:4a7:1613:7206 with SMTP id ffacd0b85a97d-4abb57f7b6fmr66872525f8f.47.1796046409766;
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:49 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:20 +0000
Subject: [PATCH v4 06/12] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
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
Message-Id: <20261130-halliday-dts-v4-6-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=991;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=iODhhsd3yfvGtcciUvxgx8qkDXgsEtkBlczLh6ZRfrQ=;
 b=cT/P1iaEthC7UfC1kDW2iao8XKyMiFiO+fMhoZxscQCJIUi9pBWNMrNy2C1vNXDxFN1gkibev
 zzgwH9PSurcAKE1LME8v+eW/I8BXNCTcA0uCaRpbADv8a/OTj+tLlVA
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 23bf98c2b9fa..1512fd1d7471 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -14,6 +14,7 @@ properties:
     items:
       - enum:
           - qcom,eliza-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,kaanapali-inline-crypto-engine
           - qcom,maili-inline-crypto-engine

-- 
2.55.0

