Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588388;
	b=Usibm2t9ANTZFlAtz4XRmav3n4dJUbll87s3ATfMwBYd8Qbwv/bJ2iAkxkulla2QCBj4
	 UTahTRFBLnnGmc15P89fNj8/V1bUjxERH8ka6t8aZCRk1AWFC3U9G1trdr++6wT/w6hqt
	 F1q8VRysNGRWm3Jp7MgJazXa7hTgbLz/HIGM4LLgbV6PH2KBAGkz8Kajp4jcjj/bYSSeZ
	 y3sk52vRdUxpvzCW2Cj2TBCVV4aTCpJdWBU/tsUx1txs+fi4q0cWGscpZS7i45c8vjjxu
	 354trfRPc9DsjM/DD8dM/bKwkWTzD6MVUQ2j4vWqY5dJCMJJv7slz1dOQNDpFS2mRRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=x+8+AUsrR3xMQh0o0yDAMj3+2+okm0G+1U3tvxc4dpA=;
	b=IkPYDSmH+Nb14PaEtS0ShAEWpnaZZyhYC6ljjGGpuh6KeatjxIomC5EbN2UnwrF/NrAa
	 A44VxYgyadWGuV4M2V757JCH9kycLU5me7jbK8jex/JPkzyEHIpaJixFLyE3Rw9cK1NUg
	 00rBdkAykVbCJiz37WpRQe/kqsXp7gerMVGFpP7giQurLSCTj0QEOG4MJtodVm0KU2hX3
	 O+8XV2oK/siH1+3Egg69aykX7QI/DcsQlyzXBLolCeZa43D9+aA324uNW7OMhS5DWjI7i
	 KTwtiCy+69HjVM4aw7ACT229YgIk5od/YwB9sadLJgXkMEdTBFFf57pXNlYkrswa3Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PHaPpzXn;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E97FE606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E97FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PHaPpzXn
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso338496f8f.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:06:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588386; x=1798193186; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x+8+AUsrR3xMQh0o0yDAMj3+2+okm0G+1U3tvxc4dpA=;
        b=PHaPpzXnenhaEzjaWe5EcIcviNTCBJUrfmFeGd8WH8ANYuoJEl5bfxAGzGuHodJHzU
         zQjtZBPYur6My32LtSGfmCUKhfPrItpxpvhWBvIwdI2rvgMx2NqHjFp99t8uUNAupL27
         ruvGoxhFpZTPHtFKnXgAWMwKCj5bXCzreenWg2Mm7kU8o/NWDbRhMJ43IlMPTV/MrOIm
         HULqmgSsAVjodQf9I73JZahxhSmJzz3WbY+ViPIvAKyBKpNiKN1XpyYipzWUnclsQCL7
         n2v08c73KX50zC6NEul0hTUjqQhz6ymBIdYueFFvdeyJH22qyIDVTNo6ts/Y/LPOlr5O
         kZ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588386; x=1798193186;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=x+8+AUsrR3xMQh0o0yDAMj3+2+okm0G+1U3tvxc4dpA=;
        b=IJhnqPyCAHvCD5o98QWqZjE+njJQ9DpxjJV9T67ObARk/ot3JnRHHJeUu+XXFCveSy
         BV77npyGkWS7SznVzJsmIOe8UoB2ollgDddTjAwUSQHS+99A+bZNUiNM0Q3/6RWseLSm
         p9QW90+7R/xSJgBJwHVZ4IBl8PmoVCqoTWghpqwiYy2LhwKvfVZbsReAFY6MqGIPuhdR
         eylHsHZOvoWP9oRgUPiaoybmMErWA1RXYyKteQGe/S3eKQAvF79uGROxnIZvirJZF6k1
         SJKfTltGDqLSqn55AfnG2XDRZotLhKI5hL6TOssl+WZcKodnArolH+/aku5eF4saBlVd
         PRGw==
X-Forwarded-Encrypted: i=1; AL+hErHhAURUEEpHO5WUQeVlEqzXlim2pUqpAsH5rY8g8tVwCZ+4SE6NfH8CRY+QrNffuA83gBEnczessT60KVC0@vger.kernel.org
X-Gm-Message-State: AB4q+uEUj0YGSC032+KcObedRIMlhEN9hW3/BAbjohdNi/lkxfoQTdS2
	A9BN1v8k7h0RyaYZjEjxOhmRcnXeoKnARo9T18bfSmZ31//U2GG5zL9u9aTOJQ2FqRM=
X-Gm-Gg: AZFdTZf2u9U2T5XCHGZ/K8YM5H7tVLL9lKH3ZMW9Fs0wjYTlNd9qNlh/PaP80LdMukV
	Wss0Q4SFjSZdlq1QdNPknQY3gIQRoywlDaRzvPgVQIQHh5NMro17Y+HIGB3Jxd3ciDD/NDVPb4G
	tY3p7IrBDCUc5HkLwdGoRhAkUe7vZmnbgQffDq+mbhvmaGNFnA7BSUq/ZL2jsqwGbB7nVC2t9/8
	I7UomvzErnhVvnYDzKERGpzqy1LmIiImxQ9N0DaZocHTaIX28ubWvK1HU2HuEDjPZjU45lu+WZE
	4svYqXvy92CHNNRh8/0owBKRsjyKJcnpPN9OTz5vJbYrB2/i8UUdu5PTkVqxefBl8UvANASofap
	vbqcaiKS+xyONlf+BVeRwnF6VRBR/GZYm8C261nFrDGMuzdBaiyJVgXrLKevDbL+hSuPsqBWTJr
	hcQIhz7cksMbg519G2FrHm7Tscz12ePlsGlmRguAMJMr3VF5PsJvCCmN7lm7MjC1YpnJ1A49QD6
	h5uO7ayzWUGv/FNS3AWN2mdTN3zUJkiAD1bWwVrcmNxU+92POeMLwykUPudLd6ce8c5V1J+eDyB
	9vN6+i323G1dA3IA11Sg6dhBwesfePzhHCxpwtG/NgMCfVhx4KW6ex3iArDbe+Qn1YPS8ETidBP
	l67DPqZnyR6w4C1TYTg==
X-Received: by 2002:a05:6000:4313:b0:48e:60a7:e0bd with SMTP id ffacd0b85a97d-4ec1dc6d941mr8975904f8f.17.1797588386157;
        Fri, 18 Dec 2026 02:06:26 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm18448156f8f.52.2026.12.18.02.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:06:25 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:06:24 +0100
Subject: [PATCH] ASoC: dt-bindings: qcom,lpass-cpu: allow up to 4 iommu
 entries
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
Message-Id: <20261218-topic-sm8650-lpass-bindings-iommu-fix-v1-1-06f9585b979f@linaro.org>
X-B4-Tracking: v=1; b=H4sIAJ8FJWsC/yXNywrCMBCF4Vcps3agiSRUX0VcJOlYR8yFTCtC6
 bub1uV3Fv9ZQagyCVy7FSp9WDinBnXqIDxdmgh5bAbda6u0GnDOhQNKHKzp8V2cCHpOI6dJkHO
 MCz74i85ejHVn8s5oaK1Sqc3Hz+3+tyz+RWHe47BtP/tgMt+JAAAA
X-Change-ID: 20261218-topic-sm8650-lpass-bindings-iommu-fix-a6956a3eba52
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1083;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=YM7Rn0PW+ZSp3eJwS3VBHSCloBSwnIvR0p6Pa8IRbuA=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQWhFEPtPTBkgw662ZYZEjrsuQXRb7Pn2ANZwhzz
 C5LaoJCJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUFoQAKCRB33NvayMhJ0TBGD/
 4nxgY/YTDt11F5n9/eSkC1HrJodHd8U0UhEjUHQ+7Alj7qkHiJBCcWAnb/1orvBFOZJsk+uawhXvYO
 T+JjncL+DSqwHesNfVRPQnZecF7Z9bKiij5wIV6DtsPhGbgsOKTZiM7HtqNDGUYEKxAJhTD+9+NVSK
 R15t0CJRqKmcT79MNXQF7HYAXrOAOB+KYxgf8WGT+wIdPmowvfROLKYqgkBWMm1uGxFjkcTY84MNb9
 Sg87oXYNf7+o8bD6mzOA8iKeUIHHx6IuB1pC8wL9t7oKR37FxAyF68B8OCNAJYYGrKBEB6ifMYGf/B
 A9AEsCPqaKKaK9n/0hnH25JFmBI+lCE5nLLkyt+ABdsKRyrF3uVOXQXGQd160GLAFhzIqSF5oshXd/
 9puMrJ9qTh380P38C1OBXoRB7DRPrfyfmtHFLbJNm2ZG5r/ehTjNjrafzKphjURpE4GCAPu7dgtG9G
 hR8njnEhjYRz3+xAryETJAkxv8zQT2uGTWo6TSJHmn/9BBT4ARI8dw8a6q5kC0uUyeN/V3KShzx1x2
 DH1SOZI6D4ZRONIvl7xHxxbrXUyaXo11oZEmYzWKuB5wvuBiwu5L1p3wECdgVmctVz/VpGOBWM18QK
 EzPxBwi71bLaDFS6CHXkLDuENaeBRVJeuI4w8gKSjnmXvNvqotE+6Qno6cIw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS HDMI DMA uses a separate IOMMU SID, allow
up to 4 entries to allow the HDMI SID to be declared.

Fixes: 72a680046576 ("ASoC: dt-bindings: qcom,lpass-cpu: document the SM8650 LPASS")
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
index f431173a0e88..eee805b96f12 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
@@ -57,7 +57,7 @@ properties:
 
   iommus:
     minItems: 2
-    maxItems: 3
+    maxItems: 4
     description: Phandle to apps_smmu node with sid mask
 
   dma-coherent: true

---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261218-topic-sm8650-lpass-bindings-iommu-fix-a6956a3eba52

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

