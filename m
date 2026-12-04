Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399607;
	b=iTwjI6a9ZPzqGAJuBMw3m4aOY1HEfu1DKiNuikEiNBxExpfdyiXXzG7XJ+lgknhRDguk
	 jh2IE23Mzgzu+rTBhA4DK+jVow6S31O/qoYAV6zv+2hZ+e7fYArHppg2vcwnfmXmmiZEi
	 tg7Y8Q0lprAKBlVgtUruImNY/N6qGt8Ue+xeAV8hoLqGOg3NcziI5eeCLg+AxLOiWiiah
	 +bZMoDRjBDyC3hww2PHfoe92s/hQetmnSxEnaEkW6bdkcWbpfsIBSLbobwlrRxvyXBUvG
	 iLsehPZgP2sLTHIPwoJPA93txlofZBlzsIwq5zfwX0l+aEvaSpSH6hqeJQu7zoEzsUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dT5O1aTP7y+UEk5Txhdx2U0R/E/+SkNIQi3fwJ0KY4U=;
	b=aCoTd/Eh1wLQ2EQmb+K8DatVgSUCd4jZDqM4SWN3vNY964k1pfrj4KwoO/EniaaBqEWo
	 IyxmZutJtFfv50K6ZYOarFTySa1HDi/6Yr9Qqq9WOa88+zeDRUnLiQKt8X5oIHsrmtfKf
	 zs5y3zxiNuzVUbjvtuWNeYM88NV6jEOA0ityef+H32flArDonzorR/ebOt+LyOnm16YUy
	 HKM9h0gmTv5EiNrXulJlgZR9qOSOiEtNg7frBxlFoQfe5RkR96KuqLLoLw6DunHg4ybga
	 75dWjVqTD2h9ksfLpOPIHWE7DLQaZ+3Yei78+Vr/10eIBdR/X1D7DNYdO6OFpWUZRKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qbSwhqMp;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A967606A696
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 15:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A967606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qbSwhqMp
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so787683f8f.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399605; x=1797004405; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dT5O1aTP7y+UEk5Txhdx2U0R/E/+SkNIQi3fwJ0KY4U=;
        b=qbSwhqMpf0c2JbSmI2s2j2DblOF9FlPqsm3T6ZJC7/QIE7zFd6C4nhUpdvEOxD2OCM
         zvd7ZR+DsDmh9zVpmiSYXq76nuOxVME2FoNt9zo5YA0Xd7ihWS/Ztwjooz2GjFp9KyNW
         uuu36kaFbmgYzBxT158ChyBntZuCbcUx96Xo9RHn4ik1RzBDa8y1eVmUwflPzR4GJmGc
         sGVx7dhNdqzDltwf5WY066ueaLDouvsQBRK2t3CguUktUt7PQfLdufuIhCGAy02E+JkB
         2zh8MOuCf+G7ctUPsNR2e5fVqppTzRHjmlkR8KG/qPenUJx8nH6EUZgvUF+JjpqYTfUo
         JM/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399605; x=1797004405;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dT5O1aTP7y+UEk5Txhdx2U0R/E/+SkNIQi3fwJ0KY4U=;
        b=XkJKM60SZRaOBJYChSGcYYy6rigrLvpFKn7Tn8MlD7X1wORn8QQzjeH8z0U+8rajfr
         oHVmqNXew8HzDpXrHA8c4vvcBiyOtRonEdy48qH1rQj9LVB2aoPpWuhtJ8jMELWx2Pgr
         HsbkukC1+6AMekBFogbncA4y6CjwFSABvilUUdVPyo0i6psUWbVzwC27HFwB7FU6D9G1
         yEVR0P47ZnOpN/UvG5iGHamJU58OBKdkusV+LL0FAdGrCgdQliTyrYL+24lyKDiqYs1/
         tgiZgzDv9XwUvcYVuFLWDV6VPOKhntIhyJJAOrkNzNipwvBLCfCJulBpjylWNLhpgApQ
         AdKQ==
X-Forwarded-Encrypted: i=1; AL+hErH9bkwUWuq8lVzugLKtRYAsgfA5IyUM8J9FIVmv5pEgAadtPpz5712Uz8hp8EqkYmuOO86B2LUy12pFZCh9@vger.kernel.org
X-Gm-Message-State: AB4q+uE7URJM8Xp+tezM84qDu+2/e4jYGlTZStPxK+7ZGCgHlV2U2Vlw
	yOrBxk/+cOFitgjWDGND4b72+/pPM8qPqJKeGdFoIZhMZSo06zdxSWu+Rz9wh4AqyJU=
X-Gm-Gg: AZFdTZfcDOMfm6uj3iiWpfrvzksdc+vPsFg328OffduHhP7VX9QttAzcy7qrxlt/VtP
	xLa2TbHpnE39hsGZkIu1JQrCCd8mK7Q0wjbAw9NIP3v1qzz+wl68S3GsGCVWI1Ym8Xwd19bMacl
	gqavvcDPLTjR+LeSytFrEDUPZ+yfu6VrNTwprkDs7lQwwTrHEUaugFR+31MfG+nILGtouXgkNAP
	9qAvIl1g3s+Ks6ArpwLtzDXRtU55mwP9eYezSxoC8ntZr9DQn0SQa5c8QFCI2ROGDZUlJxN7Nfy
	otUwR+Nu0PPrlR3AlCM+uAx9BS+Bbn2D4R4MMYm/mxqcKV9pIVk7gvxmzeLVjHq2Bymie4aLRgv
	+N3wpmfSiQvQI23IaNYxGYYyHlD4HU7TXdFT74fBHqo8S0oQdBwoM8qOk5nuryJ/O7mL0SYe+ny
	dQESy6yLgHyk4IjHpURVUTYQ5iE1nFYBFcrpPFd9hNlP6i3t5uc/0hDlUHjkBvwL3ubGDRgdhTP
	NEPimjONXUnF5+2niIxUwApwv7MxwAspM4n0n4eu6r7qbjuoEhIZ95ZvIySxqkiyJ7y3fhN33oa
	R0HrjMxD/PlQCEYpZqp+fMswcuXUPSMq/RIMX6uqPa8JjzFCbg==
X-Received: by 2002:a05:6000:490e:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4d1e7b82966mr5129538f8f.13.1796399605472;
        Fri, 04 Dec 2026 07:53:25 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:25 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:11 +0100
Subject: [PATCH v3 03/19] ASoC: dt-bindings: qcom,lpass: add Senary &
 Septenary MI2S ids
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
Message-Id: <20261204-topic-sm8650-el2-v3-3-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=835;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=S1jOKNPM6OuRwRE4KMhJTDw8tIGEj6mviJPAhQU3KOE=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHqobK2kmOTuVO7QNp3idWw0ciJvDVpiLoysQ05
 KavmxcaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh6gAKCRB33NvayMhJ0VB1EA
 CuYOF05YKSzjfTGPkrwd1bYoroYA7HYihGxmRaybftlsHsM4irGkFkY97jklbB0e2Yl418VpMOB0Se
 DFiWzUFAPqwrz0PhnfkpRmMk4uQATYoRIpiDCx2mGaxhuGatg+lH8EUCrNGe+/4H1EO/jCChzT+FYU
 JUgXC6xaOnM0hJPCdRegx4xnbBUnuy5pOTZiBZgZY8Zk0hpU8u6/yl/pAb/Sdk6kk4SvXX1rnF3SuT
 rXXHa1uLKXIcISWe11JrWYRSXTy2KzAM/d3zubjszvIWfGwR1+Diy6eVqv1qtnwx6nUN+krsepL3cw
 SGOp6xKdLrjAFtEqoygLmlyDFZ58kzu4IBlt+TRYVy53OKubUG6XwH7kdfdbnnSFQTyLzDEjmNmQR/
 T+DPxj34N5r62IIeZzHtpHE45VEhCiCJ39FfbUr24dBealRA8I9uvIC8zHBWCq0vTZjhC707U+tOng
 EV8fSi+RFNDEaYL9+VPiYQIW0WryNI4wgN5GTirRks4uNETA2WmU8oGzrGKYdYBKKUp/+Tac2gFcHW
 /VsDvZm9EYWJE0vNIYv2WmVcfhR7RzFypJ8FDq/Xj9xEui1H29X3sffRAdd9ENimPx4zlRT+HaqPkR
 RXt8Dn0SOdv6zq3ZeH2scwyWndxkVmd1LQFDV0yAhMKgxNa1VjvjT//zL/Ig==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Some SoCs like SM8650 have Senary & Septenary MI2S interfaces, which can't
be referenced by the LPASS CPU DAI ids.

Add the MI2S_SENARY & MI2S_SEPTENARY DAI ids.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 include/dt-bindings/sound/qcom,lpass.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/sound/qcom,lpass.h b/include/dt-bindings/sound/qcom,lpass.h
index a9404c3b8884..22f5e1fcc8a6 100644
--- a/include/dt-bindings/sound/qcom,lpass.h
+++ b/include/dt-bindings/sound/qcom,lpass.h
@@ -41,6 +41,9 @@
 #define LPASS_CDC_DMA_VA_TX7 32
 #define LPASS_CDC_DMA_VA_TX8 33
 
+#define MI2S_SENARY	34
+#define MI2S_SEPTENARY	35
+
 #define LPASS_MCLK0	0
 
 #endif /* __DT_QCOM_LPASS_H */

-- 
2.34.1

