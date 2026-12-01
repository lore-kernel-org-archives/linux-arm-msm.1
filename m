Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128758;
	b=3yW6bc7pV7N4wqG4gPS8HMBhrp6QekDAaik4IUXkzulronNO7FhWx/pXMvL/VDZLj3eE
	 WK6YcIYHt5B9Ew8gfkX3Jx/MO5EjeDmfY5cbBGKpv9XIaBTnsS8HPDTavreCRoKyuOsCz
	 9nqHUN7RiALzulOH1X5PftxARNyOqhREfOfninIrsOdW2xtMsgWpDSZXB9ecIXNAWnRMd
	 CR7enwtaYosVoLVQ5dfdCIIw4pnYH/Mi0YQ9G/b8kZt8d13egJ1xAdGCydH+bNmpSCypX
	 NWfVh8dnZFKAoasFNVssqB5Wg4uqkz3it359pSv18N6dNbrALvO1vkf6R1k/lQ5rVUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
	b=ihLbjBa6whv/JIcLI15hTkHbELixaYqaqJEoKMuMwy0/QLf0ANIxdkdA1cTkv+5sZnSP
	 3aXg1JDktll6MNua4+BeWiKgHUQU+yN1OXIVtJO4XQFbqRus6D2/7P4LUvtZB7dWcxV1Y
	 WeM3HcUc7zrSVAeiMZ/pNb0UG7q0pPftSySL1Y4iFHCDrmepn4+sEhjdzB6p1FQzL2Xp1
	 00zpHSUm9dqPIbPo9mISe30Vx5/q1qTXlJFNzXgdCU51dS0bNO/A6qkVzgv5MsC7hiDGg
	 iGrak/dhfgis8ORjC/nBz0wRgAMhFnp+irhWuqhXvoo/MrEUxrAzPJKTcs0WH/CBrQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YA/6I52X";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56B80606A334
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56B80606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YA/6I52X
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386c336eab8so9088287eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128757; x=1796733557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=YA/6I52XVVO5+599DKWqnBs4wHY0k3WNKK5gZ5SzEI0dbxEBgqNa9P5ehMNBKgUmk4
         YU5qcz3OUi2eTP4xsJufRTkQONvTrozAh1GGSObUGAP7T4ZSpQYl5EYKtLnV7PjDNhVd
         KoIFz+ppErDKjuEmlbuZMPF6/A9QAWhZMBWqh6u5bxPMPJa01eMe5+aqNp3czV1IJaCl
         L2t3W90WnNcE/BnJT6rzrK3vRxpRJKf/Pnb5OQPNX1kyHRbFDcs+182152CxSP3osksH
         oVI3djjQxxBGzea8fn94fxMwBBfyKA34aR4Q/b9cRiI/RYcVz92KzMp12fbN1N+jlIaR
         NiDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128757; x=1796733557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=PbaLn5n6wTUe5U2Ysmk4pIxyHVseChOCdAYC+bfu3he1i7sPmME6oHWo3qwis2+7Y/
         sV4HLlGESYx/NKxXYUwkfkdSL+/PHFgw7yxS7yO05meXLETwyculJI9r56oneUeJ/k9/
         q8228kpXINUZWmlwIewsV06HrsXnYk9LNOarvxFxRIyUBSpFhqNYPfxPhtisRu+kBAtn
         TBeFKM0qbWF+Et7OoHJ0PRlsJcf6nHDRt78kNKKc1gzq7dlbfKOhBFiRBRibvCWkd1YY
         ASlX/0+iWYbTGJX4+QtqlfA7bFBMM6YB0m6XsD3YZHOZUvx3xsZVkOHRRUz9lhqzK0PT
         eUoQ==
X-Gm-Message-State: APuU4Z+pfawt36xfmbR5EM7PZLF+PJooDi0Ohz8nanEnNI3tCiiGiBAD
	5syhrUXdEUQ/5Rv8rHswYPUTSTXEI3xtxIXaZmgs7qdyzgAzIDMFCmJD
X-Gm-Gg: AZFdTZdWSjM1dwfYs7cDcYw7U8Mmjbcfd53JT1mAXm4ziJDfQvf4yCpIa0qkkxKhaqD
	vz41unh0/wO/owLuX1jCdmSNqgSgMriXgmGbi1huxKlnVmY1KamguMEV/i0PmBgZTW53wg2pTd7
	HcP3KvBMSK6cKKFdY3xK54hC/nY5obc3QYuWuaQ8fRILdG3LqR+vvGMxUREvckGox8OeFNWd6VV
	ZAr2FLYTjDP++coNB1T17iYcOP+toizGRlwwzq7Un0z4AM9E1o6Q0Wuq0trmxTlSG+XcAx1MifN
	Q5tNdPTCE/2XSkEdy66WfilMF3XJ1yHW9Lxg7QhqbjhTRYjbLQC7ZvxMz/P+ijqbEpLpPZCNJRb
	OPRxZ2ohPWQAL8YNxXbNpiR8dpt0uj7RR/3oTWEsqF1YUd/GRO9EsCljBJ26aAbBTdSFBDfwtfJ
	twAKbFwThy0A4ziaHfk0Y7jMejEgIVo9RHUM8uFamqplgHZIq7dY2Z46DTM4GK+exn99zeg8Jw2
	TL9bV/izK9UhJVy3JmlSUIVOcTlelkk1WVTio70GmGQefvHkHxCm+XJUKoUpg62mzSAwFuFI/If
	t7CCvWUVyiX//qiMv/OB7SEtfKqpHr8Q3frDTpZ/Si5GemXqiNIH328n93mD1hnOs/7hv6llvn1
	y3aBokjR+qyv3W2PRFp111f3xZqRoBg==
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr51595725eec.5.1796128757410;
        Tue, 01 Dec 2026 04:39:17 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:17 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:58 +0000
Subject: [PATCH v16 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
 SCM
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
Message-Id: <20261201-sm7250-v16-6-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=838;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=rejlxjgmjiSGoOQieemcJFRPRnZEl4/NvRv6It0RMUo=;
 b=OdlB+ki3JZh9p8l4+3XYi2gVvHD9/4Or97gxxjXTcSLOtqOKYTJyBlcbPVtpVGjfQ5VPRc9gB
 bHKJpKUD3QlB409FSbAmUGQjL2OmmOJyxQN/7amZOAawvxE0ab8HasS
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54..ee02a9c20 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -76,6 +76,7 @@ properties:
           - qcom,scm-sm6350
           - qcom,scm-sm6375
           - qcom,scm-sm7150
+          - qcom,scm-sm7250
           - qcom,scm-sm8150
           - qcom,scm-sm8250
           - qcom,scm-sm8350

-- 
2.43.0

