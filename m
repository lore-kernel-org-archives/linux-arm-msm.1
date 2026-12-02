Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170829;
	b=v/NTmslweP1aLHOQEaSIrFjeJUtZQ2hr1VyaN6bt7WFUB23Y8ecMZkPToBC98qxrMVZR
	 3BkIHt7Z6yR2MZ+rkaDGxGnvIFX0rh222kS9/fBnjP8Nwsyta0u1+m28G/V+RblP0WuU9
	 Ou+Zb2iXcCArJjfz2WNyFwa3W5wIxzI4VF/aZYbhAVHOnIfAiRCJll2XF6lkxSeMmY7xH
	 20a9Ft/bdmSYt+nFL0Vt8BnLgWBuVtSMpUGxGhCv28lPnt38i4nGlwClqqs23vpRdY6EI
	 wbUmEC/hZww9I0H41IAtZ6NKeHMscdka1+577lsTLplD72BhYZsU9dE5YVooN4qQDmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6diwxPt/WpiIAVXK9jyHzKkWOK5hCDcregGoPkKQwio=;
	b=Im162RYOlnF9w2FTXlyOJVdaY8s/GAcrvGh16RjtnAyknyFFqXOTQXT5Lk48ukZaa5T8
	 Y52B6K/iibsuZikkt7Bs/xl7S4ju5lWokZ91/FZvwd81ne59qoHNNwEvtDAqbJn3TfK41
	 //3SSATsW0cl5Yh/auHf34Xlh8rkWtfI3320z+ZFUL7BGL3P4/JRcqIjsMvzf4zUJXlbc
	 lHNXKxtfrasFPEyioJfsGYhdylBdHcM1arcRLDPcyYZ+gT45MQTP+miwFSiVZ5p9tNJWs
	 wc/wcETqSdEOuCyAjaWp835rjHo7J7wzxMJdl2MBvJaMbJfclkK3MGXvEKReOGXoPHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiM94Um8;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D813B60A2633
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 00:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D813B60A2633
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XiM94Um8
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a358881793so6611544f8f.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 16:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796170827; x=1796775627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6diwxPt/WpiIAVXK9jyHzKkWOK5hCDcregGoPkKQwio=;
        b=XiM94Um8F1NgL4RCX8eA073skpJnpHs916c2a6YQftmRYNWrHVuZT+MX0EM0aA3VZC
         4DUs1xzBmGUMLq80S3l6NNuT9PBuvREqnkSxquwmNGF+8DOqsOIZipGjEE/l1IyGjQMW
         /ibfe//s1ITVRk8fkhX6TPZK1MmiLQrKnESNkmVPkSZ4Ja1XkoQw+pvmNSLnYUZFRJLC
         aCTWTTzrYKAtsaTo1WCFVz9sTQQ9eWJtntdHo1S+RV2SWCAIka2tcfGqZREB85Vy1LJQ
         gOOKz+WyTxt4eyaU97lK5KuLD58GEo101yDUgdhJHlRvCA8XLGdxzXVvCpFsGr2bdeKA
         5ksw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170827; x=1796775627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6diwxPt/WpiIAVXK9jyHzKkWOK5hCDcregGoPkKQwio=;
        b=OHjuKihBamKRTDKJxKD/JHU/7cPecEds62I/h7tcubAK1LcjHRQw7RUe5OfuKIOW/a
         gsjeAxBDHSFZHrxDhVK6jKdgx1lszlK8DRYt55ktH84gTcmpEHxIztmfwjgQO84sqmit
         YrRbinWQZN8f08a01DIp2KCx3kPJu7y4th0FDkFLRP30e7S/rzmAEi227K1Sv6/tRpjZ
         oT8FFCpZ1Rq+eR4XS90sXUpSz9ulg5CchGY2fYx0CSticCRsge2Dkm+iTX5N1AXcl12U
         liCG2mD0Kq8Xx3eh8qfl964hbfN26TqqnWZp8qvz8n50xhkTNlRr6zsNcADPP4KCeevi
         EEGA==
X-Forwarded-Encrypted: i=1; AL+hErGS6+xNX35G0zkJ7pktlbgpjbJBlojejr6iMK/pLX5P/PMSpKSus8MT14hTUEdZUekSLylyidTY6X0jyk34@vger.kernel.org
X-Gm-Message-State: APuU4Z8KR4DgDD4/axVgl9+9PJY0q9eXHapUymV0aMgaOdNJnueECGX7
	c9q7YjH2atbOKQQ02E8zWUn5ef7CI2M/r1b+mWwr7gZ6sO4qPYTDZT49
X-Gm-Gg: AZFdTZfgwLo+ovQc5kzZJlSC7tCmbHVHb3i5zTn2RdiCDG4YQgL6fjNbmG3lU9qzP2S
	kqAvU4D4Pat7/SwFHOj2OU9Om8EyKC9xSO1WaOHFcnZyrp7YwNFFeh1zCLfM3Tb/IVDlEsnQZ80
	5ScNTLe1a+pXsTFe0+yEJtrUXZeot4PEES5ppNMw4PtwQKB0AbX5t2gJRWwnqxC5G2nlCSrUU9C
	ok70U6KujRe3MrmzsoKIXKtiiCJaG0fLf0uqA/zS2Dv1Dn8wfR9b+WDc0pUMEuTrbKrfOER93la
	y26obmeox7UCC5p5f8ut3s1UqNE066eUmg/YN1g8rfzloaGjhRw/B+AYqHD+YnCLAQdtkXsFdpX
	udLAnDQlIEGWjoloDUtlHQJexl2bZaBsNw/6napHqC1Xz7eemXfgaTYFf3l+sIUu1ftoNUTMirE
	Ju8/GXZn6Q7nE7rpu76CsT2NTk03DHcYAPB+s0OymUxL8tsskOJRL8SbABKiAsRYxSE8pad+Qc/
	bA0bLl0qq1mam9idZLAj3ZGF6Gvj008n6p9wNkmsBFpD8ZJJyGy1jAoZqLqOmCKBEqnB8RVlbkZ
	2o/AZnsdxuZ6NkzOsaoVEVoelnIGOlBdIJU69R46gzvwsSFSU7TgYWVHuEMZvIhbPmo1TBVjfmA
	=
X-Received: by 2002:a5d:64c4:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4abb5fa17f2mr79774278f8f.40.1796170827142;
        Tue, 01 Dec 2026 16:20:27 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm73933670f8f.44.2026.12.01.16.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:20:25 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Nikita Travkin <nikita@trvn.ru>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: msm8916-samsung-a3u-eur: Enable external cap for MICBIAS1
Date: Wed,  2 Dec 2026 03:20:23 +0300
Message-ID: <20261202002023.441356-1-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Samsung Galaxy A3 (2015) uses an external bypass capacitor on
MICBIAS1 (matching the downstream vendor devicetree). Without
qcom,micbias1-ext-cap, MICBIAS1 noise drowns out AMIC1/AMIC3 capture
(noise floor ~1850 vs ~55 with the property enabled, tested on
SM-A300F).

Enable qcom,micbias1-ext-cap on &pm8916_codec.

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Changes in v2:
- Drop patches 2/3 and 3/3 (SM-A300F binding and separate DTB) per
  Nikita Travkin's review -- SM-A300F is hardware-identical to SM-A300FU
  for DT purposes and should reuse msm8916-samsung-a3u-eur.dts.
- Collect Reviewed-by from Konrad Dybcio.

v1: https://lore.kernel.org/linux-arm-msm/20261129001334.988276-1-vlwwwwww@gmail.com/

 arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
index 906d31f1ea..7c889ab7b1 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3u-eur.dts
@@ -109,6 +109,10 @@ &mdss_dsi0_out {
 	remote-endpoint = <&panel_in>;
 };
 
+&pm8916_codec {
+	qcom,micbias1-ext-cap;
+};
+
 &touchkey {
 	vcc-supply = <&reg_touch_key>;
 	vdd-supply = <&reg_key_led>;

base-commit: dde0308a2f8867806a444df1fdd7e685b1c56d5b
-- 
2.43.0
