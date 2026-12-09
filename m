Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854075;
	b=0pz8i9LJkMdwr8S6W7Udloz+WMNUmd7bSvW87pP3ZnazEAljPoAXg47WQYGT+ppVJPhr
	 ubVHzaL1dmGg6Mjg5jXFekqLziNPFtjCGDf8Yd3SBXlSpohM5QppYfiTuyAeiOCTEfbXo
	 g2QIoUBnGM/Qqiz9OGvvTUZZAw2E+Fb9a/+/o0Gy0NnlnflZeRs9SrAbAnDLyGiDB/TVL
	 60yAu9JzMT+IXyAjKOI44xVzIGTDFSCjWNyLw/cnp4kMccU3EsCnRVpgFj8j+e7o3nHJa
	 oRucAiuYV/ubuICfJP4OVcn/bbZo+kJFfi1Q/P+XuTE7AZsnGmpbDpcPb5B9Gz3527w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
	b=DlJ9eOptvMiY1J8rPGNXrYqtiTMUnB32DN7A+Z+k696WFeQ3yq5TZCIs2aHUMSoAcGsp
	 MZFG65Z4sl2UG2uvZGQoUlMfPVEczZw/CJt8waSWIbbgveNFOwsNU0EGrRbbCAhdZzEx5
	 +kc8OUcoQp0SHUZSYFi9NDVg2RceNbiwBUjJS3ghB4kHPMYqbQFSVlhbY7thIvmfOOYzH
	 GLS7NZ/iM82tJ5Tsfx7gd/ujlbr1mdnvkkN525PGhYeC7ODxZ51a6Z1Br4O6vX3CMXliL
	 0wNB0f/t+s49Tj13fxrlRqDFh/dKPGRvWbbeNE4oBKftVTp6XdzYye+BJ5eRfQ9DSWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mez3NPkP;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878EB606A329
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 22:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878EB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mez3NPkP
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so168944066b.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:07:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854074; x=1797458874; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
        b=Mez3NPkPXHx55391F+nXW5CMf5nDW0CQiSYmvKhxPQdWcgslTACbcpCOgOqiBr1R3h
         FFF4pdoST+/xD63PmjwSwYb2ZeV65SwScDGqUKmsS9oj5tAnYk9uQ487AjCjKWwQdo/D
         Ld8i3Gg7aHTcYL2Lk2vSU86u2vBQqhNFGnL16QLE+rENyS5+e+eG/xiNBd8RhegkE/S/
         0URebHNRF62wVXWaKHCxppOz2to0xteKXvkRHL0WjXUBakpDzJ9JF2GAryhTBvUc3EKr
         ldbZ4zE5rBoBki3sT6fVaNjmPaCjm1gSvUhtevFR7gUakpcHdLLuLWoGCIztIeUEecmY
         QnBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854074; x=1797458874;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPynsdymzCB2zkTjTwGShJ/E1SsjcvhKXhrs/6eFDBQ=;
        b=SxjFCBTL+M06D4TNh+TWTZdB7fVcT4sZUni+uQ41wqDsp9E1r5RxlkSml61isAyaLN
         SCyG5H4TmDnK6lKrPEaoaOli+6RlYhWe4/LmrazcHnWIlQWIdw+sR49MIaktSV6auGRW
         edzwh5zt5/fS7lmOooA5dr7ZbxE2qEJv6jaUSPusHWrLwN4BINmnQsp9/EzqEa20x/Hv
         uIQZWtGwrAOoSBXAseX4GiYlOJ/k4ldGbCtiLQKGNlrrHsEl5iPg8ert1+pvGiK8Gf1O
         Ldb+1yBmCAMiwJ7PHhbNpEgCFg/inrmOtmH8U0i4ZLIq7WloAbGMwG0AwVVRPak3zYwg
         XX4A==
X-Gm-Message-State: AB4q+uEPnnGQQYmVqWA6Hpq/iRdzq1phoMlzQJaKaqOWmciPtCTKC1Eg
	SqzlnWO9CjV/fj+t8vua6319ohOGHK/RGx4N5kdX4wFO4PqHJyuzbnZt
X-Gm-Gg: AZFdTZeo97m2G054b8s/MPGAAKwKGlGYRotmMIUqXg/anS1/R3Jj6OxxklI4Uk/sMBf
	AjQexOVzkZ9mNcnXxIv3oAegTLgYOMPBzOQogo6QFesuFUoYYsA4OR/cHCUCAPsNSfOdfKJ4o29
	87VlL2PyMY2GwIZ/IK0+LE7U6EKxuKoL791q8dUtWxdGgWYYfE7RME7jhRdNlg8BQ4fH5HLFm/F
	v3mBeARri2J89gqAezNNNmARKQ1h7/mNVU8DOhltUDKChGQm/1yrLroyyZJWPq3mLDqIJkqW0pU
	vkS2smmJwtTWcfa142/bQXD1S4oYIA9C6YEj/vetBzGwsxkJ/n6t9Xs30fJnc673oPk3i0degmh
	djjzvjBIpEsYUfDv/gE53do1egbWueN9fFd1kEP4SJLxsB9w9ucK8NqWCh9C0o5sSx0xXvo0c6m
	+NSHB0C8hSMFBqLq04ADUXsyt2ojMa9RY2FwtvF3fbjyHtXz/mYDQAO1wY50swpk/jEgQRe5puE
	albXuzeYz2/7TnyvVsxM2QaPUcbPzh0LBvz71JyxMvIaOyetBdubDFUtb7id6chSis1eQigVor8
	IqijvjeHge0sMIi4sHcjrVdwNRadSIOTxu5wmHSFXo7crzcF417eJ+mCjjWpbBVH
X-Received: by 2002:a17:906:ae03:b0:c51:24ea:2bd with SMTP id a640c23a62f3a-c55961dfeaamr235395166b.39.1796854074129;
        Wed, 09 Dec 2026 14:07:54 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:53 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:42 +0200
Subject: [PATCH v3 7/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-7-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.15.2

Enable ADSP, CDSP, IPA, MPSS remoteproc and Venus video codec nodes
for Samsung Galaxy A52 and A72, and list firmwares needed for them.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   | 28 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   | 28 ++++++++++++++++++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |  5 ++++
 arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi |  1 +
 4 files changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
index ecba5be8164e..5348c328b70c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x6>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a52q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a52q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a52q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf4f00000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a52q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
index f18d03de1585..65aad0f4de4c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts
@@ -15,6 +15,34 @@ / {
 	qcom,board-id = <0x22 0x5>;
 };
 
+&ipa {
+	firmware-name = "qcom/sm7125/samsung/a72q/ipa_fws.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/adsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/sm7125/samsung/a72q/cdsp.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_mpss {
+	firmware-name = "qcom/sm7125/samsung/a72q/modem.mbn";
+
+	status = "okay";
+};
+
 &rmtfs_mem {
 	reg = <0x0 0xf3700000 0x0 0x202000>;
 };
+
+&venus {
+	firmware-name = "qcom/sm7125/samsung/a72q/venus.mbn";
+};
diff --git a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
index 8ad5d3947f59..4b7c31db0c4c 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-samsung-common.dtsi
@@ -13,6 +13,7 @@
 #include "pm6150.dtsi"
 #include "pm6150l.dtsi"
 
+/delete-node/ &cdsp_mem;
 /delete-node/ &rmtfs_mem;
 /delete-node/ &ipa_fw_mem;
 /delete-node/ &tz_mem;
@@ -585,6 +586,10 @@ &qfprom {
 	vcc-supply = <&vreg_l11a_1p8>;
 };
 
+&remoteproc_adsp {
+	memory-region = <&adsp_mem>;
+};
+
 &sdhc_2 {
 	vmmc-supply = <&vreg_l9c_2p95>;
 	vqmmc-supply = <&vreg_l6c_3p0>;
diff --git a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
index b9cff60efe6f..8703dcd0021a 100644
--- a/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi
@@ -13,6 +13,7 @@
 #include "pm6150.dtsi"
 #include "pm6150l.dtsi"
 
+/delete-node/ &cdsp_mem;
 /delete-node/ &ipa_fw_mem;
 /delete-node/ &rmtfs_mem;
 

-- 
2.56.1

