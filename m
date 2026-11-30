Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001629;
	b=bA6TIeTKEm5Nf+rd5w7Y8uUkzAqKJgykX9/F5Ki2/AC0WkfsZocH/rktZf8Gx4sKb/Yo
	 xICCJxp6YW2ZMNiYieA9D6Y074toig/ZsK80MpVmKYnaByy19dRMiYhMPz/5xS1to3s71
	 qeZM4JIcakmS1NHBUK1lvvyNrTaRn589ybjoOtB23xxmiR+h4LuabC1P0Z2W/TUWXMhlR
	 ZGr17F2iXA8LyYXvPrgxjP8foeWiHAKl0EvkGPcFtU9Ksrf8b8JwiR/xGIan+Ao/RBYgQ
	 /BhIaC89O4NmTmRqjak+/qp7WRgpXeH1l07uEYDwBm13LYB5RnXx/iq1fl/9WoOLrtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
	b=4xgt3fVMlP/qwizlWynLPkcxshmF1ORoikd0J8zNJku7LpjMer944k7GmNR4HpkOtRWn
	 BYhNo8pSX3oLqhjsjBCXW1RHU5a4xhPDDr2RTPj2FuY6bCOuefZNQIrQuEtwFz7Ugl5wb
	 neqngGUqSNcy4I/ePDClzU5BBBk9q179n9IQLXuELEQeyVno1A3I7vNwe9mFISa1T6lLH
	 flQRVAepo+p8jG94qkbfW1cJz+ZuvUT5964FvmguDxUd650otbQlbtC4W92gSmJtKZuuD
	 f2l8MGK1W0+7FPkmqSgFNmfDDiamEDBa9+XFShMfMipmpiQJjOr8I7P4DJJ6g76FoVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G34jNBOO;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC821606A689
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC821606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G34jNBOO
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ac95761c85so76206835e9.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 17:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001627; x=1796606427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
        b=G34jNBOOzPjwYVLMv+2+5dhQENwonnmYE2zhjkj/AyhXPxPyQV2LV/ZWrJPXE/P41B
         Sr8T5Zjr4IjyVmWhqG5gcYyVPErZY8OuwR71hOKcDWx40AxTJ7wU+EzflQw5H6KUJuR4
         hxAvbhj5uB0VySphvgA+n3iOtpTIFpeuQ4SYgZuv8ys7xi6uumYtBQdOB21LH+BoVeHH
         wfLjksrOm7TG7krbGIne0AqZuiLwbOocxW6r/r9lR8r8qbrI+kIjAN9lE+S/74cLCDr9
         0k51437r0f8iZeRQ7TnWWe29gTy27w83fuWCpYvyh1isKVeZLbmWbaoxSdyOfCCaLuH7
         yl7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001627; x=1796606427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
        b=Z39qQZ32l0UAkg0pXrAZqATBfp8+zNyn6NUz+Za8LdKCURtZVXwt+uo8UyX1yuRosf
         Zm3YpDIMhQlR8DDqoatHEqHJ1zff0stUO6aTMCmMAUvMd3gbyn57fvpZnFjHcV+rrUV4
         PtXTZjzmW+MDJE1uRUgBNHnGKQCkkDehJiFM/DLn90Bc4CTEja4fcJFMKBTs6EYgTC6O
         fS66JLuib2TY5wwiB7+kUPNYwIChSPsAscolk48erGdINprJixcu54hbl4nlG2wtF8OF
         fGxrMSBWPfl+MbSxWSmZ4nYeRfpLmrsJNR7PmQCrMTuMRDrJ+zfF6YhzJYPx9Z4rNUsa
         Tz+A==
X-Forwarded-Encrypted: i=1; AL+hErGCCQF0EZPk7Pr77hrOfAiRXFp/USxnC7BraK+SbyOOgOw4QbqGcgdrzN6e9TZnhhlOLm7T3RoZBa+qJgrx@vger.kernel.org
X-Gm-Message-State: APuU4Z+UoJ8UC8jNPsnChgTuJziDztSI7RuC0l5oHY7kai5TlS+EBRdP
	DJC2SAgk6mx+JHlGwdSIPWdZWcOWEvzVAY0ADQtxISOZwjFA+Z+rXVg=
X-Gm-Gg: AZFdTZcz+27FvcYbP7jWkkzwLDdhc2cAtLjgBVUDJ4UWlUUVObSQDcbI3hYEkr9Z9or
	ok/fWZD3SA2QD6gmKc/Itx2Oft+wVIvIP+WE2E3PCN7KwugMt7yUnuOVqnw9nrdpofuCP4evXnq
	OhzaSXQ/ii/phm1CzLrc0aqjgtcN/MJXXjjbrXeo+Dz5D9KD3wG6kiAUOxn5na0jSgQkWf/BbZr
	ZXu0DOSWRqD4sKSwjwPtK4AcI+noBWasOYrjdX6jv7exOkq3e78I0/ku+XJLuRrGrRVXo47zy3y
	BG0/VtGxHfECepRBulDUMkQJAj8sCQnqOBy5tv33W71RD82DMFR1fFZDhirBcuBRGQOOhqcPuWI
	BizLt0VfNsP6dC4CxuNNXWYuUnv7qZ1/Pfj+0A4mtMGbnnWLV+5bX9xOIeQRfbl2iF3/EQBwCP2
	q8W7X9J62coepv8ShcwLtZBn3ntpJitlOKLaW3FKAdsRk2CJm9MNd9oYK6xt2O4q+Fuk4wwYqxe
	zDtIAlqtC6XYN/BQ1YYCaa6gFP1iDKHulk14NpsXIhCA24Zvogmssg+KgSQtHoxxrtiSc0f62BJ
	wCOgnN8qyjnlKSvrW0JZ6LsD1u9dxLUmHbfDmMbNwkIKGPK6qaXCUrBTKMnVbzqbM3Ya0ElX9C0
	=
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr633558805e9.3.1796001627219;
        Sun, 29 Nov 2026 17:20:27 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:26 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 3/3] arm64: dts: qcom: monaco-arduino-monza: use arduino,monza-sndcard compatible
Date: Mon, 30 Nov 2026 02:20:14 +0100
Message-Id: <20261130012014.181326-4-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
References: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Use the dedicated "arduino,monza-sndcard" compatible with
"qcom,qcs8275-sndcard" as fallback so Arduino VENTUNO Q (Monza) matches
its board-specific sound card configuration without relying on the
generic QCS8275 sound card data.

Fixes: 70e3a6120ef7 ("arm64: dts: qcom: Add Arduino Monza (VENTUNO Q) board support")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 940a03732eef..004b847e8571 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -62,7 +62,7 @@ hdmi_connector_in: endpoint {
 	};
 
 	sound {
-		compatible = "qcom,qcs8275-sndcard";
+		compatible = "arduino,monza-sndcard", "qcom,qcs8275-sndcard";
 		model = "arduino-monza";
 		audio-routing = "IN12",  "Headset Mic12",
 				"Headset Mic12",  "MICBIAS",
-- 
2.34.1

