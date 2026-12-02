Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205143;
	b=FASY8qI69eufOGL/9SkOghsc+s1GbJsDkNdlikAVYRynuQRDT5pmgSWN+2tefjS7JNPq
	 g7iFkkLPtdWYQsTi9AzXhyMESMce85zoOK0fy+Ion8/Olrjb9GyESHHSnWzPyTvPsLGEA
	 Aas4jbzmSiOzvEcKPPvmz8W+sGSvIrbW1Qqm5T4fF3bmPZbQ0JP/TSKVwxPYhcC+pza+E
	 c/O0M2PNpSiwQ8s6axPUtPRgdXQc9HPM5itJ3yI3EYtgypXsZUpaVewVoMppqbn12jU1A
	 Bebxo4gLLCEm3d6GC7DWgLZTbLYi1F0MEU6kWqFElQPmN206Tg3/7YweyW4jT4XTI2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wo9/5LjLXNxwDiV6tWQqWXw+kYGGvmbuoJGqhT+Wrcg=;
	b=av3rDSXiw47RB8dnvFaaL2ig5KrIIKCl4bZhgNr8faFeMXN7bXNH6fUbGJLVHqLDniCr
	 MWPJ5pAx+PpLB0fDwujsz4XfYR57hXS3IB3hEQlf46DOmPTRt62Wu4VOdDqfERuQC4Ate
	 FtTt56tz1Bkocg/0zdXmPdcAYwlsKTDOgAzddz7JohU5hubEjKxokelfXEsv/YrE/eyID
	 93CARFopkNKeNHg12N7Qbe1teb6auQU46NAPBq+tkp9DGe/ztfAIiWddVZz3V7RLwxUiR
	 hEFfgbekxeLuDpfPR+FQwaFYNCxlr/o3/TqoxD/9GWVtnC274ZpCEghuaaBcQN0rErw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ux06giPE;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57AE606A687
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57AE606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ux06giPE
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so118631495e9.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796205141; x=1796809941; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wo9/5LjLXNxwDiV6tWQqWXw+kYGGvmbuoJGqhT+Wrcg=;
        b=ux06giPEThS1XwxUmle2f6BvdYMyxtA8rTASEJZofgOCdV6kPT0q4JRBa4Ech1irRx
         9VKKjH5Hpf3VRx9UfUlk4Jz9+kjVKNHeHMc5zDMCXzVfYPgYiaiWBggegAqSdjv+JbkF
         zgxBkSdoabUDtHWg57nC5e6KkcE9CYy/PRSges0n9bDVugiCVeZ17M7SLPjxjwUpouXj
         ICqJzma5Ayll+BBBsJac/5d7jrljn1sj6Zl0ZtW4URoD9iu6LAOGN4U+UY7j6hW69nkz
         9tDZWnT+nzA9WgjHkHFz4dZbLgTxajxncYih7MdwpN1vjR0AjxDQMBor2Uv9GnHkZSti
         evOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205141; x=1796809941;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wo9/5LjLXNxwDiV6tWQqWXw+kYGGvmbuoJGqhT+Wrcg=;
        b=HnKW4Oc4D+ABeJV6LjVdxqkLAwIikvMx/fxBwAB8AZ1QldteTbKwnqiyth5/lQxizG
         eU813YKyySBUTn6tdmZKEcfx4gl97g7J88tH0nJ/bEj2XTWEFJujWFpbdyhqUl/9r/F7
         ck6Phow0DWgy9YBtkA2TnqBkH/G16DWjB2mgWifAXH/BLfiUlRci0VZm69h0aSr3xPNz
         Ig2ZicQoNPt2HxydEvNRHH28NORdhIROahlL6ljaFdjeztAzmsYdI1lAd9S1Sl/CQOVU
         /QuX82Xl1VCvIwkNQfgnt3duVIv+17hJ3akvASoWUB9scrt6p3Z3zqCUW8RHGNZIpylr
         Cblg==
X-Forwarded-Encrypted: i=1; AL+hErENPenSIQRfO0y7y6H+SzBC9y088uvoZWloq172VrSTbCJ+Ud30by3+236nQd1yDzKgOVmCwqobozBZtw6r@vger.kernel.org
X-Gm-Message-State: APuU4Z8dhJJKxxXG/29KqbY6+MLirdpdaSfqR6KWkWSn994NMHeuBCDF
	gne6jMhTVq9xZFnBVpGQlOWK9fKMbjpr0gRZe/z8hmA23yC2jx69t6qDw4gWmXMrNaM=
X-Gm-Gg: AZFdTZdmGV4mfLaa8uvO5R18FyKfvrUvo3ij44MYHKqvW5mkeIjcvqoITuj11iI2sCW
	Ao19lPavojuKproG7CozQPA0PAEQjd6dUTY+uoaQHLFID5GSd9s4PZHe1iUURBCfK2eH/drNnRK
	1QDHo6KcfYbKwl0H2K6P+KQlC+d80aeqm5gjCYR/ID35IIRRgDsmPILSQ0WDL+307PWoJkuRKxY
	6mOQiMvdMQSvhjp7CR3Ue3lhc3h+AiDuf+HzcFw0upVCgC8VeSPM8xjoTZTmM+AiBINFBlttbvm
	YQzc/1mBiGblFUaX5ibe3ynR+iwxYudiCSYjr2YFp4RcAem9MO264Gkg8wXmpqfzirKP/OD1ENi
	w443H/Lw581MvMzA+3POenIEAQxDGZ0EdnKAYvdZcOjkXKjYoqIxEj1ODKC7I8lIFd8eyk9tyVx
	S15h0ad67CK06rCvXmq54M6NAjmRPMPu5kQJ8l2USr3Lj9vJUCkjT11J+c6vQxbyQsCoMCXmWtN
	Z4poxuzAJlsZDrbIuhdvlyy2UuoIeIqd1/TUjLECpi1wFf2sNqLQ+G+yeq/45uG5J4dkynvbTHR
	PhO7jAvK/+8ElM7umla5iK1rUcj63dZKiZywhBzQLWRDzMV5yFd4J4ER8QJCClap5C9UeYo=
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr1005444885e9.5.1796205140990;
        Wed, 02 Dec 2026 01:52:20 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1201505885e9.3.2026.12.02.01.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:52:20 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 02 Dec 2026 10:52:16 +0100
Subject: [PATCH 2/2] arm64: dts: qcom: sm8650-valve-deckard: enable iris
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
Message-Id: <20261202-topic-sm8650-el2-iris-v1-2-18a504583922@linaro.org>
References: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
In-Reply-To: <20261202-topic-sm8650-el2-iris-v1-0-18a504583922@linaro.org>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=797;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=UoTOQ5a7kN0zU3AjHefgLGxAmngXC4Q76OQs1F95He4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrD+pSQ7WdF/lHqmv10XlQZ+Puvj2zs0Dr4emmewsn
 TDV1wOKJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw/qUgAKCRB33NvayMhJ0asaEA
 CBrtXqcno4W2s2w9ISA8sbpFNjkPiXP7UEuQy/chj8naoagOdjCoIanO5LeNskuEHhI6wfLxM5v2OC
 XbTmyvID72lpQ5WPbfkVsHStvZ67JEhL+h7KZeaNNkM+OmalUjlmgiF7t6dQju2mfNtwoRVqk9ZO2o
 su0d+Aq4JJgmAUXX/QJ7rf2cI68RZ9YLw6s3jnRUczLvNdV85QNVVqdX8iIsVnjEScOPfecCCWsmF9
 NDF97a4CsPxRZPxqrzOORULTE5vI/r0wL9AJn1LPeLogjEDqMVs3w6/OOlRm13+tYokbpmsL7yk9fR
 vB1B/mfUr4aUuniQOcmVVuawC3HRnb2fIyBCp7ovt7K5REm7t7HS1JSVkjORoWJNh/rByj9cnM/sRP
 DGxyXGWKSz/2BNC8CEfx5kRbZIQZr71rBtW5ur4OSaO2eW9YQ/7RtL9DjseKRgvEHf7bAZ9yd+9gJe
 z7dHq0ubRcsMZagBg0IL6jLEigZmg4r/i+SOawACzu5yZp0IN9kgK2MnXbJaNBen569F3MkqzPdfRu
 G7+wp56Rvg6k5Xr7PwwnWazvqKzmZF8E079piO2oRSr5cmGaDbUavg9qfh+kOrz+i2fc3O6FFK0q80
 UW7V2srUqQ+8n0MOlHZ/gNgg6k1meLCoIcZzYsd9Ji34Q/idgzIGRzvxO2nA==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Enable iris with the video firmware iommu to allow starting the
firmware from EL2.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index 6e7a8606d179..24a32400dd8e 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -1004,6 +1004,14 @@ eeprom@50 {
 	};
 };
 
+&iris {
+	status = "okay";
+
+	video-firmware {
+		iommus = <&apps_smmu 0x1942 0x0000>;
+	};
+};
+
 &pcie0 {
 	wake-gpios = <&tlmm 96 GPIO_ACTIVE_HIGH>;
 	perst-gpios = <&tlmm 94 GPIO_ACTIVE_LOW>;

-- 
2.34.1

