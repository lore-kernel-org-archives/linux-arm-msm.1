Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790135;
	b=0QIcCD80Qni5PQY7VpnWhVODgXVs1cuSElpzsloA0I0iBz0Vby/T4N7epqMJV+2LS2PN
	 AXr9bcXBFd9ARHUJC9lEwFCNzF/GvA1vLBeX7Kq5jC+NyxiCt/xRJQ0nBj5IADdJfQhXE
	 zoTokKguCheaxRPEFLChXoAyI/MUC9pgFDxv5tLCKyJYFniIknIe9VAhQyN6leDbSyFaQ
	 jIejFOuZY5XuvJiIxS3scU3s8uR/2xtQbUgVPCHC9ECtXzJmQDARObdNb+cstA+D/oOwM
	 QyIuxrdvDy2mc45OsUI3XD/dEH2QOgYBaf6XnCyOedfBwEI6aU8btTVrwU/Re4M14Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=dIj3m+TbSFc0Gvlp+LMmezXkN06M1qv17CpEpsxu4j8=;
	b=rWcVYWZyM5623ug3r9iRYdbgD+BywkL6K7KsBI9Ptt+gU2AjS2QDUkvGf/FygFLQ8o57
	 bL4gI40ebcgrkqIJ5p+yFR41Qlxc2aXW3LDPnfmkCrFa3f4ecYN+5GkmpOIpqSaj2pMAI
	 72utJBsg++b2GN7rSV9zZkOnyG8R+Xnp/FKYk9wO1cZI0eLiEZwkRC+IFXEb60xxOPOOn
	 ZFVfzBKIDTOSoc4X0x6fJZPVpiauyGDa37I/TcBMq1GiGlKS6gb/e69ktVq2AEV/0VeWE
	 wpnhy1Sd1iP6H47pwsN4bBal9OSZrAc9QjemNcd7T31e8P3RTxXqd5/zb1EUku/cg1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkrdwMZ5;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC77606A332
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 18:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC77606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkrdwMZ5
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38abd922fc3so307236eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 10:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790134; x=1798394934; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIj3m+TbSFc0Gvlp+LMmezXkN06M1qv17CpEpsxu4j8=;
        b=DkrdwMZ5secl3FcgyH+sMGA3jeP1yuEhkPBlW2EFV2FQ5eNVypRjetJoz7SYMVjwc4
         kxTLSTs//058Mmhb8jRzJUEKzwYYyhtCpfljIg/Uj/5tMXS6yX3R4zryGEhO6ftbQU+z
         yP9ijnueVIK6YsUKfln1trnkRmW6MFgmPPLyzsuyHbWuFDOCY64KAOsZ0lSnpd9Bn+KP
         rHOI8uDTPs62PiZYjd4h0EMr2u5kB0ChT6UzQme/sYbY7qpw7WXraaZgGZIDNDxXuokW
         Hnd4svEB8fKkceNca5gnflotg9u4a/WplAWYBTL/3fckKBthl7/iMohpdYiPW1BytA+5
         b8NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790134; x=1798394934;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dIj3m+TbSFc0Gvlp+LMmezXkN06M1qv17CpEpsxu4j8=;
        b=Xq97b+Z2/UodepxS8Wdk9scQOYZhYxc0WgvpwkA30tLWR29U2fHw98X8wTcCoPF0c8
         09Lw1VSsdKh49Oej2WFw+2elKXWZbbk2wH0EfvqbptCWg037sdk8O6szxMX6vilnuGBC
         n82cIhVPvZEXpwHHSC4+cqwM4OhOWhcg46+pAJ4acN13Xn3QUFRj2CzOMIiFEd75+j67
         Mop9hBlLt1EQ/HC9xvQReSSG9TxGTALrFT8Tdibywnb2/lIYSuTtkrjYvS2ckuh9vbRV
         qxoN75utXVDTbF7bqgmdd7+p+zYG+nGf0RfHAsuI5CBFixTTkKlt/OJxDGv313PG9Nwd
         0g1g==
X-Forwarded-Encrypted: i=1; AL+hErFhTvxZpq232XocNCC+UeB4dSpYtIg9oFaOPmGBBiL3h+C2oB5XfCc1JBzwfYEyjrpR2WL4tNCYBsRcJGTV@vger.kernel.org
X-Gm-Message-State: AB4q+uGFaFoi9VK46du6sk48m/KdYEzRFRyJAR0GungWExCWNNfXuqAL
	nE5FbTWKJqXU+YxHBtTGd8ins3ZVVnlcngdk1w8qQ+BHLmm9JbE8is/I
X-Gm-Gg: AZFdTZf0TnyYB0lXDvYWqnE9vmmtTyxXnnr+ClQvO0bCHoL2p820RoSXF1Bbvd+HlN6
	dZGyGKVB9ASW+eJM/rd1XX5tbN93hE0Zga2M/OQTAfjoPrGSdaY1wNPfwrhPHdUgRJuBA6Z/gQM
	qJ+njxhpHxdoZADbPc1myo25QmyLAoFgU6SbkqsxE2o3nwHKMFgJ45Pjw5ogRjMzol64qon5Ke1
	gtJt+pzuq+XfwkeqJN+q4GKwKaIZrKMtapJx/J7+JLNjE1BnsCXYq7uqyhj9eGd3GRaIcHOldOw
	MqC/sGEH0vJDHzRlqCkGxclarEgyY7+Pb6jJ4xNrsI1cveFhn/QK5Zo8D2bYKEN8P9fg0lT9vfU
	co2uXy7ZaZOk3bukpPJ87gFADzjV1ULEYGk/Nz65r52WEIS/8VJcRn0n6UuMPNTFlt+2Nufliji
	avD3PaaCZSgdfx0fEyqCnUWhQJlBDyrvRcSJH3G6nIjFYM6uO8EzH/xz6on+6T7KxLDTaHTPF+p
	1RDNERbmlH/nNHckxZ94I6wZj9D6wydwA5OuVtbnviGGRSWX3PfGX3jOW3TuoVeBAvoxFD2/kMV
	yXHiSN+DrBY5sAqs7Sj75dBTRcNCSKBMHvUUGH/jleSLH+0sD3hH+F2E7oK/
X-Received: by 2002:a05:7300:30d2:b0:389:abd8:9f87 with SMTP id 5a478bee46e88-38a9a362fb1mr6327663eec.29.1797790134057;
        Sun, 20 Dec 2026 10:08:54 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm17417686eec.19.2026.12.20.10.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:08:53 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sun, 20 Dec 2026 15:08:40 -0300
Subject: [PATCH v2 2/2] arm64: dts: qcom: sdm630: Add the SLIMbus
 controller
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
Message-Id: <20261220-sdm630-slimbus-v2-2-66f04d7a98c5@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797790122; l=1389;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=MsaG58wV1f9cQZS/2AMq2Lt+NKPwdVh6zY/fnSevbKw=;
 b=9zCwFc8wXtN+RZ4GoNdcn2IoOh3r19IlPzgUa2SLo6JPNBcrIDZWO9dowVzUAd8tG+atqvqBH
 1FyWlrJhUbwC/vrnCCZTvY0fWwZzSbD/q5K7QpfKM6caKosoPuvIAX3
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

Describe the SLIMbus controller of the audio subsystem, managed by the
ADSP, and the BAM that carries its messages, both disabled.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 arch/arm64/boot/dts/qcom/sdm630.dtsi | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm630.dtsi b/arch/arm64/boot/dts/qcom/sdm630.dtsi
index 327a8049f707..f2ea66f0c214 100644
--- a/arch/arm64/boot/dts/qcom/sdm630.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm630.dtsi
@@ -2397,6 +2397,32 @@ dmic2-data-pins {
 			};
 		};
 
+		slimbam: dma-controller@15184000 {
+			compatible = "qcom,bam-v1.7.0";
+			reg = <0x15184000 0x2a000>;
+			interrupts = <GIC_SPI 164 IRQ_TYPE_LEVEL_HIGH>;
+			#dma-cells = <1>;
+			num-channels = <23>;
+			qcom,controlled-remotely;
+			qcom,ee = <1>;
+			qcom,num-ees = <4>;
+
+			status = "disabled";
+		};
+
+		slim_ngd: slim-ngd@151c0000 {
+			compatible = "qcom,sdm630-slim-ngd",
+				     "qcom,slim-ngd-v1.5.0";
+			reg = <0x151c0000 0x2c000>;
+			interrupts = <GIC_SPI 163 IRQ_TYPE_LEVEL_HIGH>;
+			dmas = <&slimbam 3>, <&slimbam 4>;
+			dma-names = "rx", "tx";
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "disabled";
+		};
+
 		adsp_pil: remoteproc@15700000 {
 			compatible = "qcom,sdm660-adsp-pas";
 			reg = <0x15700000 0x4040>;

-- 
2.56.1

