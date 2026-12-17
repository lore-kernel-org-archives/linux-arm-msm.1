Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500273;
	b=3dgAqdysWG1nBhFeLVxb/2i7ywJHnJ9ui1BF/6rvzvRL3obA0ORUyGPQ8gMhpXAMxuyE
	 ReDnOUq27L4R3O3U+ElFTHZmNnmm0FPFumr/3AZQo719yp8F4TPDdqnEl9L+tzcQtBJoc
	 uyGChUgXJdLmDa4962g+0Xz1He1k7YR53mDAOuD7Z+ptcQ57kgvKWh5DCaFOuzPeCDoi/
	 dQC+6LtOLxmJv16ApNi67sSbhjFEEn47IUXOx1Miy+xrawQhk9OlD6qMv5TccmXpG1isc
	 O6h1ZNwyOuHvAp/w1hBkWUWBEKbwvEEXPLAOzYuxmqQZHmIHcoKFH7vHqYZWc/kB0yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=jkztJzlZdusVpeFxg8qYdp2931DIWIgIJLVNITfeRCw=;
	b=2s7kXHMhTpovmaUlraKNa3r/AbnLMooKCefcDh7Uc11glYkR6ftzw6xlrgnj/Ix+7mEt
	 Z+7wMU4maA9hQCzFXdijlmXjbaM680divHVutlF1HfzEmxQe/QeMVpjGhCSxL+CG/oN1w
	 EWntBnVVNDaKBjXMKDIHCHWLBVR72n+mNfXIs2Bn816uBK3x+v9ox7oahXTxInbRoQalk
	 S+AgHLJ1dFhkekU4bqFSfNapgGkhGDbQwfHck96JWl/H77FoO6pjbD9bIYJf6bfj+wKaE
	 XonK8k5+NxXi6B9X/OxqNcvoZbMCSh/SpgqnRrpS4qY7SilljkfoObgo85aI7i+5shg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aU7Uk8B9;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF41B606A32E
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF41B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aU7Uk8B9
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso4842095e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797500271; x=1798105071; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkztJzlZdusVpeFxg8qYdp2931DIWIgIJLVNITfeRCw=;
        b=aU7Uk8B9i68Q/VkyVYi7vDku/WanJGzzY4m88aTiHCXVAHxBVITR8yW799S60j0e00
         CHVEwctUce0UND4L1GMCkfuu9nJCsvH/VNuqRYDaUJd0E9IGuXTd46P156o7HP2RlCa/
         nJcVF28Ku+wy/cR9M8SBHkCinm1ZBgmhubulvT2Nv8y5StW2iP/ev7jSk4imLgbrIA2W
         fz3n3YM6Axegs07X2vSN3Mod+Mi4Qp9bVVLzvb3lnNroJJ26DIPVIsHY/OqHrp+Pm4SE
         ugAhZAB36xjOz9y7G2/0uoWmHwPu1Z9UbL3cTwAb9Vab59cY7dpwB6UijAhjJob3SQq2
         Rmgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500271; x=1798105071;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkztJzlZdusVpeFxg8qYdp2931DIWIgIJLVNITfeRCw=;
        b=pDAmuxngIFUd743IuxG+FE+qdwtRBGhrAyzk5mKG/3Fgvu5voziusVnPNaLZA2ZTaT
         +jSvow6/77LQlf/QDDhlql+OaytbVBAvx+8H5/DhB9o8QNjKCxcSxDU95kY2UIcKGH80
         /Cb06cDrpq4t1+lCqoQmxzbgfn8Dcuu5n1/wJ2Uv1JmOASjwOatNFMxmbKfICAzEc7gU
         +9244qeRYlZ1TpyiGUv9QxTNRbI7CwgTuveiuDYPTHfFIp3tzlIUm1xdy3n9HpSjiMzV
         AQNgTsvBIyi7CJ2x51bmwm30ZyfjKT+SVNMOVI75OyeOiZMyIxOXqJSBbZHWds1038eo
         rjmw==
X-Gm-Message-State: AB4q+uFiC07NpTizHcy4pxYi5yaaYRcPW1RSY6fPFd6Fppuc5sS4eNQk
	f5JAFKplmEIWCdcIhqKTTlqaE09Acc+2F7f872Gy5dFk3PSDh5PF2zF9jAq4/JdriAs=
X-Gm-Gg: AZFdTZd1QuLBcUBv0H9lZe0cBFoxHez929a0aOkPIstyjCtIxiKyjGP0a9rDNMSpm7G
	dIylqfiR+prCzYLaxnbzLWoLYLh6LpEtMKhvZu+omOrl9NARuAmvW+oO6J8AKMVfq4iOBBTjDcp
	biGiYpBg3dLCmTLU3rRzVbwY+9+4lF+tGVNaTSHShWOvErtFdecWkCBV5anxqhhAFNEH8zt8D6o
	peL3CJr8Jgp8b0iLSW91wFfqiRPzd8dlmhB9Qg4tWh2DfboA41QSfzn4iZmo0X2XxCBukSpqEOY
	/Kj0ExMHWb0Ue9woZKatXe+zCDcIFnROOfRSP32+wLlUE5pq1XSvRONdZkR/dD1lzTzA2I1sEZu
	FTi6LtJYklEXO9XlSHczM9kdSD/qYzBeUTFoRT0h9gmMJmdZQpdcfFRNwO2wAeV2GiTXu4iTC4V
	zBokUYHIucrwuD8cMcFWuACQHg1YVoTT5GtXcWxSa5nFaCuP4+bc2QRx53Ojt7oEWg23cb6wVf0
	XkAKkpoqmy2zZdCOdtnmsLDkXnxU19a1xkt9f9irk4C9oSeFBMBiwCHTus0zIU/0lvUngqdEe0k
	H7OLceYNTHVVnCwxjSvoXGnuLAtPn80lbucAh9wIbA9fOyz1iVzaTpvivUux/JEW0B+9wlk=
X-Received: by 2002:a05:600c:c4ac:b0:4bd:9cbc:bb6 with SMTP id 5b1f17b1804b1-4bd9e0ba859mr23888825e9.12.1797500271204;
        Thu, 17 Dec 2026 01:37:51 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm92862075e9.4.2026.12.17.01.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:37:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:37:47 +0100
Subject: [PATCH v2 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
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
Message-Id: <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2459;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=r/goIhY3MJgLe3+N1bqPoR4THKhLZNzONc0y1i252LM=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI61svyZYEJ/pgGM32x0RGecI5NBCpYN49vhnlj7n
 tSO3/0mJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOtbAAKCRB33NvayMhJ0c6ND/
 0d1upttKAhZkBoAJ2c+Hs6FEsCYVh09e7/AYuGGRVFTWaGQQDLGMpQf9K3DeZbRTSSSmHDYYJ8XTjD
 V652L+QnOuxiuAqULX5rVtXDSU+fTeMe6c7SUC+ZrLa3kJIc/nDK8ZUop1IjWmmCdXhhGhT18XFMJ7
 JkP77/4I00XPnu2T27vzHgmWqFc8nTRoJx31Q4cVA9W5pU4TOh7v43AlyaZoI5vgZqRjNXJ/CLEcNe
 XI+8Odwc2VoSXdalcTah4ffTM29Aq1MpsRjMSBLFwlAXszZyij0QTrJ6JCjng7/iCXpXZ2qbGFIKmC
 HNhMti/NFPDQr1WZhtr7kjGCB0fxnLksLY2f8aeBM+W5Wy8Wmf/zqlgvmv4emii2gRr3NbOqcVYpXQ
 cOxhsYXiWIstmXSU4fdOLaOUbfqvvUZLa8QgXPxe7jgxBKlyL6OB1GSTqN6ctQ6U37ucFrcZH+KgDr
 Vl4NX7WvbePEA3KzEsyAOBuH4DTCe6m2gRcnxSY3A6wJYTN1Snb5bkSuS7YTRCX/ml5t78R9yN8GBb
 Q0dpFaiVgYAWDA3PoJfOfLi0oaOXwrXgnaCqKwae5xwQ6Sm8svmj1w0xjNIT51zvaG/KepIqmtxEnc
 0TqeTqP1qcqjT+u869P/4AeiyRm4cDqD2n6Hq5wnjKtp7eKIIIXs3lQTaPDg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the 3 MAX34417 Power Accumulator used to monitor the major
power lanes of the Deckard headset.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 101 ++++++++++++++++++++++
 1 file changed, 101 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index 789da3ad2d6c..a95c609d7bce 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -997,6 +997,107 @@ &i2c5 {
 
 	status = "okay";
 
+	sensor@10 {
+		compatible = "adi,max34417";
+		reg = <0x10>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		channel@0 {
+			reg = <0>;
+			label = "vph";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@1 {
+			reg = <1>;
+			label = "s1c";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@2 {
+			reg = <2>;
+			label = "s3c";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@3 {
+			reg = <3>;
+			label = "s6c";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+	};
+
+	sensor@12 {
+		compatible = "adi,max34417";
+		reg = <0x12>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		channel@0 {
+			reg = <0>;
+			label = "apc0";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@1 {
+			reg = <1>;
+			label = "apc2";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@2 {
+			reg = <2>;
+			label = "apc1";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@3 {
+			reg = <3>;
+			label = "nsp1";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+	};
+
+	sensor@1a {
+		compatible = "adi,max34417";
+		reg = <0x1a>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		channel@0 {
+			reg = <0>;
+			label = "gfx";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@1 {
+			reg = <1>;
+			label = "nsp2";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@2 {
+			reg = <2>;
+			label = "bob";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		/* Unused channel 3 */
+	};
+
 	eeprom@50 {
 		compatible = "atmel,24c64";
 		reg = <0x50>;

-- 
2.34.1

