Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914588;
	b=uhEus+19QFoutjsMwgvsPa0p2cs6DagxBbz83l3TQvHL5XBL9Mo1VruaIoZPG2SuNXrJ
	 e8AdJ0xGoMl7Rie9NybRg+85SrHFk405KO/QyDJTS3UwyYEV4j4uvM6+UNUCFK3Ni1wum
	 XjM4MM4J+2xeec4PCA3kq3oLpUzpP/TOt4z9a2RIjxEIqk33C+zhBT8UVlQdv0sqz4y1m
	 HI6xS78MhfO7RIWzyA+eI6Q6DEWsHQPtJ4XJaEZe5r3YxyVHiHwpYEM9YKhLkw9Cslo9h
	 qbMPBCMbH4M1OVgtlWHKWDIwE++WHLSPGAVuENXiVxxqt1AIPg0HqOf311AfQ1LViqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=VVl8QA7k/0Q63+EIbiSXCtERYZ2097UCtEIH+dMRaDY=;
	b=VSwMuGno26T2cDMzyOqYd7yqemm4PQUgUTVNIKcAC3J8OXjefMHj8q6bNyzr/CD7/N4f
	 7lufM7UcLkZE0tfvLIea5Mrr8qAOFXXixeCrrvZbU97FnX5BrkG/mZmGFSBSi+BZfEqY4
	 LHaOXpeqD8BTl8ifpC60NTBC5FPsBbbnbuYGi3i9AYM0Gzt2UKGC8CP+ohVLoUx9zlud6
	 P3iWwv4i7+jtpLsJRfpYfYlhblJtJ0T1CxNyOUz5wubhMu5oJct7lPFwHYtQl3/KuNop4
	 cuZdUKmEnbcwiCHcNOZ7Bo/jmj6DOz+1AWeA4ZIkQ8Ufbg0BL7MtM6G+xFfXLIFhMKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ARSfWveS;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFA31606A69A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFA31606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ARSfWveS
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1392009f8f.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796914586; x=1797519386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVl8QA7k/0Q63+EIbiSXCtERYZ2097UCtEIH+dMRaDY=;
        b=ARSfWveSHjNr5De4kKYSTb0ZM1vQKHliGMtR4RRXmGWniUXzH7PDxFEShF043zHY5n
         /HA6ozs2QsgEoMabrJfDzJPU8zE1e5O6bMcwgSc3gS6Ven+chUU9gHCqnUKVX2NqviPC
         f73C/VSeUXS23I/FT/RfRkif2/IY2HdOCHLaMcXPCt7b3i2ehXEvGY6X/mqhG78tSupK
         Q9BFTtyYE/dgL7ZgUN53Es9dxVPr5a0CofKhldMbwpFVNMKaOGgvbTy+LjAxAEE4QPYl
         w7GYbhMIfZpOgjVg/SiUPilPfSc0pJcPu+nTsL9S6bHk8tEAK0oIDJ1jSxHQIqCfIADn
         jcaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914586; x=1797519386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VVl8QA7k/0Q63+EIbiSXCtERYZ2097UCtEIH+dMRaDY=;
        b=Ikj/+EK5OVkTE9P/i1FgLmIXYaEgRftcIM5S7BA6zJEHCdLIleEgQNfEXZ1pc2ABGg
         eqt1KPzZmT8UdRYY2K7M8gYq1buYjzPqFZa79eexfLa6FUvxaMjTZE4nPleXErlP9I20
         4lqBmxa+yzzn+R53N9QGu9s00lSY2HP8f9AHa6gUtR4gc4la1BqwqebjImb4d53LFCLU
         gk326KZcybksvoFt+p1U5xAhzW48CsQTscXwj8ozQ2+4MhVLONTNzBiBxlc6Cpju4xAs
         nWuDRL7RAoNd19Qd5Q9h9KUNbnBdeQDEmF9Uv+dhV90E3a2pkFPKN0j7lBjBnO67FsTu
         IK4w==
X-Gm-Message-State: APuU4Z9jUjkWE9pp5M+IK22UcSp8LdhQV0H+hb8rvEDXOykLo1t85ApK
	LOuC/wkropPspUj9vjZeP2FL3V5CdtOr4LQst9HL7KmBf/kGbK+UN/TVEUxrTrGnc1A=
X-Gm-Gg: AZFdTZeGG1GMViV3ryQ8YHUfulFDx/CWlCx4iiX+kdRo0d9gYCr92Sb+tlNnQcOqrl+
	0zWQW30pQIVYv0akWTCqW0UAGLTe/0h8qTVA/DDvgS9xs6eR96ZaHESiaBwzlTqEoxgCeXFMO0r
	qet2mX2d9Xf7RHS3ErYZZYaxlgElTGy9Gt+IS53R2t91k7ud0vH2nNMgvePr1PR9irOT08QT7Jj
	xU65kFk9B0GJWk9TrFU9mZYV43qcjAakEKazRJD1dsxbedWuw1vODVn8xht7E+MVtDiz5v2rPq1
	TSVLzqzDR1ZwoJ2YOe3DXnHugo5Na2Dh6A9cVuOIbYf9073f5IG3t5nXXmByJsr4JlF13aXOVTd
	TPjQuq1iqhr9y4W5yVDEludTfXlowh5aUa/TUYqqH/K4zMNpJmtoDMPO4KGKmGgIDkhNo8cpH26
	L/BugWG6s1Xx+mjOmuDMcy3c2ZJo118vk5Adjg0hTeiJ4SFW2YYGOjypIiwXI2AU7ELzjOhQU3Z
	YVo2m1U0N9TGpQ7y/8e9VeG9tEAnrXGpM5Fq+A8BjOHJEWZ8JcJLJ0Zirw4Q+LigD/GZHKAAlwt
	DCyUf9NvfsCshW748+tPx7syq2wm96tbcAyYR7RTrCO0+ERsjQ8=
X-Received: by 2002:a05:600c:8b01:b0:4bc:aa2:3079 with SMTP id 5b1f17b1804b1-4bc0ec703c4mr120230725e9.0.1796914585835;
        Thu, 10 Dec 2026 06:56:25 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a019dfdsm72306135e9.8.2026.12.10.06.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:25 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:56:19 +0100
Subject: [PATCH 2/2] arm64: defconfig: enable the MAX34417 Power
 Accumulator driver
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
Message-Id: <20261210-topic-sm8650-deckard-iio-max34417-v1-2-602e53b62f57@linaro.org>
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
In-Reply-To: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=674;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=UmvqhXKtlAEgE4Mmzgx+igq/glb91XJLa10S/bkgLyU=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGr2XBuk4hY0z/X6f/RSS1J7KKsBotsmwI4E7TvGV
 bP+/kXuJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq9lwAKCRB33NvayMhJ0S7pEA
 CSlkzFiXSCTqd8o6Hl7FJar3LyI9j7J8EJGR2+jd/YIHGpVDu2zqb3UKNjcLrBdH9hMxTP691vJDhj
 gYF+X7bqHJNrcxEb3L/Luy9+ftjdhyFfg3/d9t4qyr7nYrOahsWsn3Li0+kkkNPLIHoSj98nG+3pZB
 egJzQOBZ/zEwL5JkeOicS1WjwZPfhPs52UQH23vpwMCRYLdt1Q2KNFzq9Fo4ryQ8uvRP9DkHisuZli
 xGgrIhIgqOWJoXFI8PNsMj7DSopx4p1gxWRZ42HWmN0/Dbt4LadgWqxJTXOMoqBM553sRndvsE0Iq/
 qaF/+sOlrAJx/n44r6UO0vJq/MDPXzNs2ROqCFh4JB6kd2tcN+qoYGNIv0pmoC1WVQU7TJNRHR2hLs
 /KrqtH0oKWZ80PTbJ0pSQ8dzSU4KydfUDqnmDhPsIBIYdYPg67PnhxyePjjgvdq4Q4FVU/HmLFSsw1
 zJUu5SHpewBvnN9RL27sMK37LvZiM9GktkFxPnalxtyiLOypFOoI7dNAzTrfvp5sUsu6c7N9gPFXwt
 b2ozB0XLN0212u97UNNE37yu0jTXnB+K0mhBEFFDCYYbY4TESp+m96d9RQV/iXTmYhJqlB1rlprSsC
 B1ReSs3j1KCH32X5K4CzsUe4BLoOkEFK7pacKc7SzUFJsBK4sJdy9v+cKrmw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Enable the MAX34417 Power Accumulator as module being used on
the Valve Deckard headset to monitor the system power rails.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7..71324302e44f 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1588,6 +1588,7 @@ CONFIG_IIO=y
 CONFIG_EXYNOS_ADC=y
 CONFIG_IMX8QXP_ADC=m
 CONFIG_IMX93_ADC=m
+CONFIG_MAX34417=m
 CONFIG_MAX9611=m
 CONFIG_MEDIATEK_MT6359_AUXADC=m
 CONFIG_MEDIATEK_MT6577_AUXADC=m

-- 
2.34.1

