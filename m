Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469532;
	b=vB1YwTeJ7SSzg6DkiNv9Y3Lnipl+/M4n2q9khw2H+ytHqsvH92t020O8owXDGwnT8YQv
	 Fj9qjb1GeEU0IAAkGmiSHNJrA+A+l4XqBi0QxZ/6QfihsfUTopHSdxfTmNnH9+zhn4BHL
	 cI4ZNkPFY3FRqztcXPIRy07ci3RC+gZUdqBaCKCk15bxHLLLIiWWzMDxsg3o8ojTNv+Qu
	 2biBe7+OLgU3DP0RIDeOZ15OdRkGw4OoqA2ACIJua0pQE1kmmiCYITYU+fZCMALdtrTcW
	 s0W0nUhH+pXep/kMY06R/wOeEKprJWsVQt0XcFh3zi+4yi4UhRBWKq60piX6B63gaUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
	b=XzUsnhfbOReRzYIXO+LkxC0hHPbpGHw64GB7C2yxLzhRshqT6TBG4y033Tk/kojcdHOs
	 VCLMRo+g6aJex3so6E+y6ShcXLkluS+/VYnSKd2ssfftjjux6mpqZKK93F/689i6O+NOE
	 Q3IZhY4lN721R720fhU1UT9ahceX9K8/B5fTj5gclhqsLm5iqoufhqvfBcCiZsC2Pt+fh
	 Rw2V4bcSRPBp5tXS30M46nHAFTTk/XdFe1JpTlPbMpUetOYj6fRRGzjC0lYZF/AgBDOl5
	 KM1FA4rCUKi9KtMqZsoLYfLpi9AljKJ+zN7eEt8IHM95WM+2Ey32H7wXxAJIGZZ8PMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="yL/pbCB6";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0123606A6A8
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 14:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0123606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yL/pbCB6
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so42238885e9.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469530; x=1799074330; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
        b=yL/pbCB6wR2WO2DXlukPNTjZxOiQzKT26IX6LBePZfGoTukAt3rzkRQr3xp6TP7fJq
         qZ9o8aemOItfyNYAKcRkAfPodoS1Nr8UU1MxXSNSANdjkWnWPcVFuo54ZM5PEmjJBKx0
         mpPRmrClZOwSa86B58up1Pi5y0miAsMgSfIE75kyZ9YWQtDdzDuAJWTrRBjG/JE3N2Jd
         DJaekO4gkWisQ5IczQjzHTwuqPgPpmg6ymuHem9UZnJNhF7XXAC+F+hcRMKzbdWI8MmE
         xAv3Du1PpYTOrqniysMqHyLVFNGAuR5XF+lz8UI8Q5iGQC5HFDGKDb3hvC/qw1wHescB
         VLmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469530; x=1799074330;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XneSdOOsYZX2u+EzRSxlbVf6x9xihoY5avq9f14HblU=;
        b=nHiHJz0ifSBHGz4cZN3DSriLZ7z+2sblbTKezpJpKktvc9VVd8v8LhctVsp3EYXfak
         voG396GE7L9fzm0jsSkMpOrZj3g4OrYO3i3UrplSqUmuUM9ClHcXfysSj/0jy5fXx6Td
         ze1SPX9FCEAj4NtduWHFh05LeCIihOUlBYBW7Vs+rvEFdpjNeXl4F0AAaTWIoLn9XXAr
         ANbTWRRUMqAVdLpnQcvYglq/OAQ/bWHo6tCxNseNOMiS/qm3McmNKJgJuOtWVVetXNKR
         ViKVYcCQH/SyrRgIvOzVKjYpsahraaSTTBOWnwSeY6/QeFve9vKoe6whd6bjcZCY65u7
         3clQ==
X-Forwarded-Encrypted: i=1; AL+hErG0fT74Qtsi8CXiG5UsS2V2PWdgoSDIG+5/X6Bpx+U1Sxt9gxC0rxnQrqiA0A83GMpRMnx1mQ+wvzW/u4nl@vger.kernel.org
X-Gm-Message-State: AB4q+uEh3TLtH+JuDUsk2KSp5FiRvWYKfQR1OFxpFhVlBLp8mAveW+oI
	uoH0f+o4wt1HIU3c/GFD74qfXfZB+4VSVsKDf2szyo106jXtQ5bCtGAw0mSONLlE1FE=
X-Gm-Gg: AZFdTZeM4dn3Ok12rHuAkjIjQOyBiLlDJGpahDVKQOXE+PfPO9IClCfTSLl5IoCpQZo
	vpzGj6bEvAYiZWE4f2hVLQJ2rv3sDtPxWzx1kIg0I5oV+wAx5rZnAen+hEBAFDXUDLOk4ionMJV
	p/dL5bWiQg2GjlCX8yNskvBe6FymyuR6UUPNSSGteiFvRf8wxuwRsMGNrNrS2Z8CxHWUESdxnVL
	9uv7ryPkoKt0L9nbhwyZ5OeMVbHTZcxZJ9RkYaAXNhMk1vu+d4xOJ5O9iqC/ghIJdu1VjbfISc8
	8DTeszR1BUY+LQ+3eAzHnNdsJxwS6BRB/cGembOV40/ppAzhftpglvu8TdnOd4Tch0hiLW4zV8Z
	ljluECtd2AfPeCiU+hr/0VHHZlfPctcjFIInRA5TQsOnQRVuCVZKCuwUUxn8RQXkjI11J49c7OR
	8LQ6yKhDS977Vt5pk4fKO0elp2wIBRpUgMocimAV+W1Vf+XMglF7aAx8ijwkY9sof/DDsO/C+iq
	/oLMcfdtDZ/eyC+mihQAM8iQnENU+4YOaIsZpuWMyxRIyQ6oF0mTHRHU4hvMCsFFEMU762TGbLg
	tFnYk28OUgOvHFZ78SpByYbdSGA+9GDlitP7wkPejrNmz0bo6lGrUBLQw4F/
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr290149725e9.4.1798469530270;
        Mon, 28 Dec 2026 06:52:10 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:09 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:51 +0100
Subject: [PATCH 3/7] ASoC: qcom: qdsp6: q6afe-clocks: Add senary PCM bit
 clocks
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
Message-Id: <20261228-qdsp6-pcm-v1-3-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Register the internal and external bit clocks for the senary PCM
interface so consumers can request them through the common clock
framework, similar to the other five PCM interfaces.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 sound/soc/qcom/qdsp6/q6afe-clocks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/q6afe-clocks.c b/sound/soc/qcom/qdsp6/q6afe-clocks.c
index 84b9018c36ba..666b3a0d778d 100644
--- a/sound/soc/qcom/qdsp6/q6afe-clocks.c
+++ b/sound/soc/qcom/qdsp6/q6afe-clocks.c
@@ -54,6 +54,8 @@ static const struct q6dsp_clk_init q6afe_clks[] = {
 	Q6AFE_CLK(LPASS_CLK_ID_QUIN_PCM_IBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_QUIN_PCM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_QUI_PCM_OSR),
+	Q6AFE_CLK(LPASS_CLK_ID_SEN_PCM_IBIT),
+	Q6AFE_CLK(LPASS_CLK_ID_SEN_PCM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_PRI_TDM_IBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_PRI_TDM_EBIT),
 	Q6AFE_CLK(LPASS_CLK_ID_SEC_TDM_IBIT),

-- 
2.56.1

