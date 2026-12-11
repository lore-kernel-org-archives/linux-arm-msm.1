Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007693;
	b=ooAIV6lqpX4Ql4yoTP5AGGqur4Sg2pGfMCS1MyrYTLo/SYua+/Ni9drgvzW0tVkuAK8/
	 z9uwffcLS4Hjf6xsT9EViScPnnkFKw4UME4fTjS4rH0FhKwvX/RTuPP54AhV2fB97Xhoz
	 qES0hIW7EeHGGQjuTg+6oB62tLG4XBcTbJeLrysNChg+KXQcg/RchtmtB7uwVxXXdzcK+
	 x0xjj0QowMIrK59kroWJ3nRjUdVdg8L6sDWb9CeegacZ+eqwPyivX4AYI1zxaCY1adWXa
	 MxNDY3JYZMI+hZ8wmebl/3Di941CsJK/G2NZwXIEwfzv3oKzEYArurITyzrFqET88WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
	b=YXpnM94u6GjHCNozJrBuLmV0/X0RO7j5OAXC5OtqFQt0cFW07KOe3KDrbYTMI07q/pUW
	 fD9vYBPEGoa/DMYg+hs/M6PMNBY9WPy+Ke6C9YYdaQy+F7RFmCk2YeeCEQmoPaRha6OAP
	 S3nQ6sDyrothZdX/889BCvCzmPH1SDIbbOVkGP9YlhxoCsEcpsv/fvdcZRjaJ7oqidMQ3
	 vwF7wnC76NetBXlndn+1E2pb2350fNTXooGm+i1b09fjE0dSkZdluMtsNGfNebpqps9o7
	 3CTRooaM8EqDiUgGjr2BXAWb+jGrhORc9q8CNBOqPiOev+ZJPkjccE5F+m+2HO2OJfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNwwbe5F;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FE9606A339
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75FE9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNwwbe5F
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1298491a12.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 08:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007691; x=1797612491; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
        b=YNwwbe5FXknN7Bs7ycFby8DIPy4T+ioEt8l8C63Phu534CqCHllwgcEGo4XYZKAaiG
         Fm8zWu/VZepEfwIO6wEEpaRtnarcGFggPjhNY440lNXNrvfdJxNQ60PiV6menAJSoIOu
         xUqFj2OmrvlHJGqeaps1DhIaXMgC/iQ1B6JhBYBqoEmvFWU+Eu/VFs1OK/NGAUWBvMo1
         IJC5EPQpmEii2bBWiWSnp7v2EnQ68xLneoRsNncipJ+duX6NybLpF5TVPFVb+qP7onEp
         UjSpG/9k9YSTOTXrKlLyFE+CCFXm/Y83y/DGTDA1vC4qD89iB6D9SPXJGY60ntso3KCX
         ar/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007691; x=1797612491;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkLKsp+17gARIDnDIxGK868R1A82A9Vop5ZODTfMMsg=;
        b=0cXt104UlS75IWSUsdosYQ0zfvE06Cj4HsoRszSMd48PngLuw0aXz+9q8LHSW/Kwxs
         3OP002S5YsB329sL8Gbd5f1tT0/3bqtnyiqdF0RrdVAfqg+JvOc8H7ETIDuGUnihZljy
         Vt5m3Vpz1yt+KwKKrFzSdcv1ebxAjJq55W/UKpFOB+E0apkSfxSBUMn6dTdTu8PkIrbg
         BVl/IDs2/9LpUR7gkdzEGGEnGLYYK9dSGs64YKM+sFAVTVGZLdpddc2TlRrpY67Jl75E
         G6sTNDWOa3ubr7U6CZLYIWGj8L91rJbu0ZzjW8l/hPeravtW/tL0egHT5X41MV7t31Q1
         LOaA==
X-Gm-Message-State: AB4q+uHLHSI9WHAW/ZDK6+xjA9AApydcA6uFLnn0E+TWJNQclmIk/bNS
	iibfTZPN0mGiDu4hwBp6e2PpqVs0334bBMlr7zpiKgyEQbaTWTDsOqhB
X-Gm-Gg: AZFdTZfA+cOuF1ii/X0LDGKl0Kh2AD9aU8hWFeQleUkPqZdDt0VrB3gqNOZUwS8e0Qu
	jUIOc0+Tk8MeVFpNw6AyrIXEgyLPd1MD/A35UIQtrY9Jg+ULkJ3a0YEA88dez+ebNRFHpeoGhlh
	T1XHIZm2Rpcg7J5tnCjlajwwHvWWO6J3HnzmDwidqcatZ6AFKMF+t+8xHW1DWXZhPDKSEky2IRS
	aFtfn9rffDcKi3tobfs09tuM0jxGnQ8TAoGqYulSXi9iT4ej4d/9YLaCvo+xVBimk6WluXsy/SA
	gnsMkiyVXeD9JQVOW3VA4fDJl4Fc8pGoKpiagSOGdOxGD8rogKPSZ/v1c9dG3w8tFJzHM6GMOkM
	lIvyZoflW7MNxKz201y3/qOxEvi5vxUzrJkiTl3AvqzxSpziEw6pW7fO+ohD79E5hFVR5z4vmiC
	wvu4b/+ourSEbKKHNTVW1y+R277Aj2rHyb3mmFjz99di4vB8tIw2Mciyas5bW9BoLmbil7MOdVO
	t38AnW9CY7Od5fr6W4bo9i84DEPTdovloSngzpWK34FHigG8ppQ4xUtM4o9avJOg+USpGqMtX1n
	DmyyaUgf7KMVLnObjU5LKfPZoQY8Pc2ROuv81hYB+tc=
X-Received: by 2002:a05:6402:1357:b0:6bc:a904:b3a2 with SMTP id 4fb4d7f45d1cf-6c16c7bcc57mr1565200a12.20.1797007690702;
        Fri, 11 Dec 2026 08:48:10 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:10 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:47:58 +0200
Subject: [PATCH v4 1/7] arm64: dts: qcom: sc7180: set GSI loader explicitly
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-1-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Set GSI loading method explicitly in SC7180 as per the modern binding
and set the memory region for IPA. Unset the memory region in SKUs where
IPA is not used.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts   | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi       | 4 ++++
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 3 +++
 4 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
index fccd0931a969..304117068a55 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts
@@ -431,6 +431,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/acer/aspire1/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
index 58b93c49ccf1..d58ba3f02d43 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
+++ b/arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts
@@ -275,6 +275,10 @@ &gpu_zap_shader {
 	firmware-name = "qcom/sc7180/ecs/liva-qc710/qcdxkmsuc7180.mbn";
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &mdss {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
index 560a650b0966..1896b4ef1c57 100644
--- a/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi
@@ -421,6 +421,10 @@ codec {
 	};
 };
 
+&ipa {
+	/delete-property/ memory-region;
+};
+
 &qfprom {
 	vcc-supply = <&pp1800_l11a>;
 };
diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index 29e345a6a13f..edb5575976c6 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -1659,6 +1659,9 @@ ipa: ipa@1e40000 {
 			qcom,smem-state-names = "ipa-clock-enabled-valid",
 						"ipa-clock-enabled";
 
+			memory-region = <&ipa_fw_mem>;
+			qcom,gsi-loader = "self";
+
 			sram = <&ipa_modem_tables>;
 
 			status = "disabled";

-- 
2.56.1

