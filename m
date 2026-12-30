Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798650259;
	b=Bv2ZryV6TwLExubSSXZRzH1wmP1IkdYuRnboJYSqWeqpA/fkfidoPBwcfoef8FXFFT6n
	 W0dbuDygAMKIU69a5Mhm71gKQ7oFtysFu/f/vU93bg0MS6W4UjQkbTe1u8pF0MI2gvm2j
	 4doyFAWQqn3mCsNUSx1RQY//ZerOHf73q0joMsORN6iPEqM+eWqSrT7FVen9NppMzx112
	 PzF/c2fjmURZHc2xsYpjHMRIrtKqV2oKKeo/4v/2QknC7s3M/SX/R/1AUxkS1m8cEWwqA
	 hZm1N7oXD65I/NsBzJ3b7f4V7u68b7W9ozxa0+hDEd0b2S5OINdDUhQCFrUuXDRt8Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=7GY6O94+yAdZqKm16CoBfRtFRJ75ZxIhCBsBxqn+FV4=;
	b=J/kdHq/DDkj0jtLfqbfWVoC4FBU4aIhGu6I+Nczf9BZy235+IxmJooE2G1m1RpNWONp5
	 n00Jpd0/8kaAHUMTDjps2Uhm+winScYpH0HRFhI3f88nWcPnAYJ/gV/SuHruQ9sZv3N5d
	 gTYBkl8IODOfh8vmxXBUvGrLvjdIra9gdsEwMbzuubF/4+1lbW53Y0LsSnIhRX201SIlZ
	 zjXu17Y2Rn1M4VfRONnXB1WqWErDJckjjXuPe4lvrETQoJgwqwE1r0PCvUBYQ4/aQ4UMg
	 p/18wYVEdHU3KrCqvmMafoap6wf9xVNf/0YzlxJ6NPMlnmqKstWAf5OFRB2KqJPLroQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4DRrzo3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCE5606A683
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 17:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CCE5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4DRrzo3
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681ea3db2b7so5955358d50.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:04:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798650258; cv=none;
        d=google.com; s=arc-20260327;
        b=MlDkH7XIhMWd3IGhLt4k/s3dRpTJxGxKTGTsCeYKjloRe5kaXANZ0oLVKgYPvT1sGT
         fcRtIgPOGSIFzfBzrhKGPjiGikoecL2xUnMBARD+RMM7hxgI0BGbXfrx+usly6YvESsA
         yHt/DtjUTdOw/d8K21TgXsvBqIFUTJgoAWEgMjazX5NFoXgx4X3A7vdbC8XsIlyfzQcW
         KAvIrGiH8kjq4RApkImFsLgfYWWracyM0z/02qDgPQx2/oxTPRNcXU7QXWVRb7Hf2Wkg
         4zt5T8/O27/QEeO8oh+207j0A9iiCbUgPS3xmvSUw1SLVy5C67CJGDJ0zwzxnWYirQof
         P+8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=7GY6O94+yAdZqKm16CoBfRtFRJ75ZxIhCBsBxqn+FV4=;
        fh=H6JSxhR05DpMoG7G0EbNk7LxTYnkJsap/wEYJEVuiJM=;
        b=AysiNSIEifLmHDAKylUnPNVDaRHWAK9EyNoT7HIyekJwUTFxH3KLDcXlnPOoRNEz1X
         TfsGr9b7PieE1PoJBEg2hkk5dWPc/4D1EnBe/LBW8o/evTfwiFxX1ej/uuZfPLAAYQMn
         ddjJzAFam0k0KrX0DbhcBLBIASFqB2cuDDQaSz6DN8s3LTzw5LomPSScy2Yv3831OO05
         +c+U6Yxb+iewQfKYg4Ta/UhGHDPZ9Va+F/jw9neledsSIsXNFFbM8mtj2rGrEzfcFDil
         /TS3t2BYG988AT9ouWE1SFIwiD6/7kGoQXyRpZVi8k0jipSfZJQzh8SMMudUfpzrkwb0
         zyPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650258; x=1799255058; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7GY6O94+yAdZqKm16CoBfRtFRJ75ZxIhCBsBxqn+FV4=;
        b=r4DRrzo3DKDFzuyo0DsH//dcdUG3DfzJnNHhWFTSwaYLN/iwYzhd4szg4luHo3KIOU
         WJ2kJQ5UuYGPDL0z+zzSzl4paDA0843cSF/sKNen3cLGL7l5TQ0zedaYRjjt0MptQjN2
         r7DBdEWSVg1n8BdLWtiKdVdzD97hTw7o7Uo4JcWMkC/Mu1P184lU+BOmsknJryhG+Vb4
         G80tbRFchbFBTmY8JlP2OCBUWHNzbgHuUnfn7TeUpDm5LhQFjZggnH+IOF+BBkM09tHT
         Hg8rYrgf73lNoIgJ8kQKr4qCj1dzoisHEZQ55nDwY/gtqnEmW3kHySLwCB4UGrAlaq9S
         TuWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650258; x=1799255058;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7GY6O94+yAdZqKm16CoBfRtFRJ75ZxIhCBsBxqn+FV4=;
        b=XxWzidEQsjZQhdcSAb2RWgdcS7BqTTXT3OtaMOUIWlZQqPDllVPkdArbO8+7I8+dZQ
         aVY4p5RqAZqfLplXmI51oGum8uv/Inv3vO/Gf5UGAa9v9sgyU2kBKHiA6uig1qAizzzJ
         8l6xtfPxvSKln5AV7QafiN6U5x4j7beYj50CwnzPN/yLlFS/38/MxcNtU7tOLfOt9M28
         hb9sRWRGhzcwxZblWfc7We+9CLwe/nTG0Aw5/kBXGqdP11QZWiebFx3M0ofy3V/ePsPz
         8Xu5m3+8eFEkMHdzhdKvAiwk//XEDsV2TNmaoSvHY1gwU/3M7eJ4/OFX3vqN2olbt2tJ
         l3yw==
X-Forwarded-Encrypted: i=1; AL+hErHl4dKtli24cE428kqP6spmm9ftHPuakO1dtpK5vg9N8F0fv9qwDmcovuN1fzmvPq4FGcL5u4T33Ch0ku9A@vger.kernel.org
X-Gm-Message-State: AB4q+uHbJ23ij8B41BxGCh10GvREtSxhXHTZdU6s5tUaJ1/d+/Gsiw2d
	omqKGgmjJNudjVUrkd8OFGlP1bAMG6+d3YRQuMkgj4Pa8Qw/tXrou7SVx8ym4suSHVGE6L+AtnA
	idw8tBtGIhl+FS0HpJCDuqG56eYPIeVw=
X-Gm-Gg: AZFdTZeXWfhQ6TmTL1+ssL3v0ECgccVlg3rFa4m3zrVWq/KPboqTT15rSUdQQCxRCBr
	HvQ7oZIbL6RvwH35U2qMdTRuNyhe84vVHZLJ3W1nIV0Vj+eaHSAjy3+eyWu1Y6g1jXrKgCQTMgW
	UjSbmO/x7UDIU71LgCGMs1GYcGXkVogav+ylo26W4YU2Rn2kg/MyUTQHXyImaV1QvJ5IztDnoAM
	Csd3L7MoqM3dV9+CUe4XH9FjhOFU0WQqT7+GEIkx8qXrycmyyNAoYiQso9Q3qoOxNkLlVINf7Jf
	vmlWI9aj7dYTFUkJeaEvIB17EW0pnslJXkxyuFIFP20wZBfUFWQJXcj3gY/X9C8x1n4rIGJyndF
	fggiTXPNymXuF24INdUEUURwk2zBpafIwK+n8oPjkFCdtR7FiCcKzwI7uPw==
X-Received: by 2002:a05:690e:11c3:b0:681:f878:5c1e with SMTP id
 956f58d0204a3-6820eb7d3fbmr6482763d50.77.1798650258350; Wed, 30 Dec 2026
 09:04:18 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 09:04:17 -0800
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Yongyin Meng <mengslwyts@gmail.com>
Date: Wed, 30 Dec 2026 09:04:17 -0800
X-Gm-Features: Aa3M54rHinhoFqrFZSNA7uOft9WSRbe9IFkeDQqDRQKkRYy2SGR2EbxUituJBNA
Message-ID: <CAGutVTOu+eLrzYbnUBkqb05-C5YL-QV75OOy27p42k91YrKSPg@mail.gmail.com>
Subject: [PATCH] ASoC: codecs: lpass-va-macro: add SM8750 compatible
To: srini@kernel.org, lgirdwood@gmail.com, broonie@kernel.org, perex@perex.cz, 
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

SM8750 describes the VA macro with:

  compatible = "qcom,sm8750-lpass-va-macro",
               "qcom,sm8550-lpass-va-macro";

When snd-soc-lpass-va-macro is built as a module, udev matches only the
first compatible in the modalias string, so the driver is never autoloaded
and the sound card remains deferred with "VA Capture: codec dai not found".

Add the SM8750 compatible entry pointing to sm8550_va_data so modalias
autoloading binds the driver automatically on SM8750 platforms.

Tested on Xiaomi Pad 8 Pro (SM8750 / piano) with Linux 7.3.11 and
PipeWire/WirePlumber.

Signed-off-by: slwyts <mengslwyts@gmail.com>
---
 sound/soc/codecs/lpass-va-macro.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/codecs/lpass-va-macro.c
b/sound/soc/codecs/lpass-va-macro.c
index ee279a21a..c6b4716d0 100644
--- a/sound/soc/codecs/lpass-va-macro.c
+++ b/sound/soc/codecs/lpass-va-macro.c
@@ -2247,6 +2247,7 @@ static const struct of_device_id va_macro_dt_match[] = {
 	{ .compatible = "qcom,sm8250-lpass-va-macro", .data = &sm8250_va_data },
 	{ .compatible = "qcom,sm8450-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,sm8550-lpass-va-macro", .data = &sm8550_va_data },
+	{ .compatible = "qcom,sm8750-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,hawi-lpass-va-macro", .data = &sm8550_va_data },
 	{ .compatible = "qcom,sc8280xp-lpass-va-macro", .data = &sm8450_va_data },
 	{ .compatible = "qcom,shikra-lpass-va-macro", .data = &shikra_va_data },
-- 
2.53.0
