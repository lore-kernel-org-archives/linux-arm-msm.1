Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796937020;
	b=plIhq7Y81TTijv9HclAHriFXsKqhCmw2CW7TtL7+M3/dP1qGdoLg+R5frbxwU6BZg9ih
	 pOsI17WL1ngxRIebk838KZ5cdI5RySLW1PSKE52vlxOrX2Gz2z9cZ+CAEwKnxQqzQl5AY
	 Myi7lqbL+uI5Qowmt6XCqNfwXq2ssRzvjByPiRsvAeJ8X1leiJY3IzhalxGqsIHsnhJV8
	 3li+gpoSKzxRLwi8u1dVU6e/hsZZCl8pRsNwS17/G1NvfBwD/rKRlVhWKUnIWL5rIo9c0
	 0t63z29jOCMr2OOKAoZiFcXiozcXKYViGVA5aTRqt+Yk4ZIzNZ1pJnk2VeXskltrpRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
	b=lrhAwTwe0GfdKgQaNavx1v3I4LN1ZIPg9nskkPgLL9gTWnx6+4eD4t3T5uHkj9GFRqeN
	 MV5u5jByBKuxYO+CVZ2+NNFXdEPJcszgVf8HeCwSnnUgyXvr9G1bppik6t/jmVgNTI5ip
	 Ec0OmxQYeWRe8A/lhGKeTjtaw92WPfCkVcP0Ju8r/GgqAesJjdWL5nJBXc8QPEvOxz8Mq
	 ThXKcD0rBCdMpNDAGMTfbpD+f4JKNIpFumeQQfufpFLy+MzDumN/i+heT4ETHBAmYL9E4
	 XP8e1PJ94HkM1rlhQJhLYRV0bC/QA+dLYrCk36f7O3+Qrrl0a1ydInq6OPyU9G9JDMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/pNzavy";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F06606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 21:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F06606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/pNzavy
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b00573377eso318061fa.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:10:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796937019; cv=none;
        d=google.com; s=arc-20260327;
        b=BoTuFFwYgwMCtkZRc+edRgTePrdZZpxM96nlE8p6OkecycbUCKMi8WugiUvGPkjUGj
         Ics+GLtMry60XWMr38hAyXRU1B+hfoBrqByrd3Fl6d6dWMLe3rHpJGLa22GjbBZFPJZ9
         29Z3lqufEL/L+h4VGzF/z8jl/8DPxqHbUQryq73LCbDGMB8sCiQFkJ2oNX9XKS8SXsUO
         UbeVm1Xs6DE7MClbHyWgmUf1mo1DsP0IwCl33VWc6E2vAo/+xUXXXCnaMSJ29sve6dJz
         +mjno65yTofxBxRXpmXrZyqx5drnzyJnB5oMU/Q3j5PkWDN3mSpLYXeACcLChbtj4b/q
         tDEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        fh=YSBN4wuTPXM2/hPaZTaIYBzf+W/zeNCJSmNuBWRGm4c=;
        b=bEgK8spwdezvckbEUe2A5zkQumdgFxNUqz3F+2KbnLgyhaQZTSbvi2uwbnnTA/beBi
         ua+2SS53WPxhOARTA+HDTa21ygzApx7ZUpjjd7WQYqL5z5O77zoWTtZhRBLejUxpNMqR
         zPArljsmMpK2Gg8Dipt5PNeKL279SSvgvzHHoE03k3p4572rmWSztTvWs5Vyjp6gf22T
         6USGc6W0O6mUd5QLFguWczRPHMwYu+EpQqRbVlgc2TzorOiFpsRHYS2tjjYrV0P0uHrf
         s/fi/mHdQqvokdKZRRK0SJq7bu0SMtEdRTIH4tr/YrsKJdE0KMU1vTzBmM6THZZHfmgT
         xIVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937019; x=1797541819; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        b=p/pNzavynpGD9YyZn4rihvSd9kw1/sbaOKsPFedMUxRsl//mQA0YuzeJL2UkUi8Yy1
         TDoW0iEpKo1eZkZQy8FgP+4pcnln54Qt48nt/ga+8GANn2Mx3aDXv93X5oxsqAjGkjeh
         VL//l2mtV+ECzWQBk/M0SFjmHNxES1Ilv5OsGjFlSMgpx4KsXE55IN2y2XYapK9sp4Zw
         woHQYSHWArbd3V410RfalrPOhw/WJmqSMIFusydh8gVo440WUitGJVM+Udc6FDaHfLTw
         9vLYQzsXOscUlU6wM/vfZ29yE5WFNe4aWz+Af2dzxOF3uiFQcZm9daw/xX+Z7FyiIFvE
         sz4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937019; x=1797541819;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4dS8V9h/78k9FrG309wJS83WfMXSv7SDTPWVKhkKL7Y=;
        b=LiMmyxiHMfk3g0VtT2CyYS1Oh8Cg+mEt3QcUk/30kTc+RQ/riKQbZIzX0ETKfs9zqt
         cBwWA93g7Eh07Gn/TJZJjzYIgN0PqUBtfkRNSZBSm2BrMFDUhsSdYQeiUoj0w3+ssLLc
         HjYBbhobsoXkZM2E1de8xBxMKTZ67auL26Nc6FXUoazKxOsrHmOFkPQvGrhehg7gtVnA
         5v5b//tiAq6Zdhe1EI4w0tIH0kD4SJkfGzOoWZMTmHuFJehkeQFa29ihR2f+eK12Q6Qu
         cLNAoVZNpA5qpLCod9B//O5RNsuNb8cTU04YOJoUquhryWmAUSifaCPwEh0NrjtDF6eG
         YtVw==
X-Forwarded-Encrypted: i=1; AL+hErFWv5ZoSRMgz2IR/5jCLq0LiugDamzKOvh5/SV+ejL4xsEMaEr4Xe9t3hQLSmh9BGgvPjw50ALDjmFV25/N@vger.kernel.org
X-Gm-Message-State: AB4q+uGbEB/Azsp6G4vriSHR2lufxAlk6YYKBK8+udAOuannXYqkpH/b
	1Kmn55XErhS7Jrr6IE/Vcy3HDgANsPMXmILNYJhGiOb6NEYg6+JnAvHev7jzo3EiZ376fAkaZKw
	EpDdV6hl/3nM7XcIjJISJP9hg/1FoZQI=
X-Gm-Gg: AZFdTZfT95iSlxJc4wN1KPFGzq4arJvZe1ZfnbxudAtx9y0arYLozBHrKHYqmSSSBp1
	/uM0C+V3R0nTzCmMTBg2ZopKGcvZmVpyUzRkew+71TVVh5CPzuj2evrstczXlCqq8jadZt/J4yT
	UGBBYS13W8i2sAE+oB7RKGe1P1rbv0yUVphj+VQDq5QzJg4ySjd6r6Iuy29Es7Qjy7MPrErK7xZ
	uPCAW9ZpA+Ns+k4pf6YjkzlJQ+abn8frPcTbeuSPxvFt03QK1PVnvUOAxubxR/5lYDrZKEGJm9o
	HkTsP3S3wH2KnodQAKNsEtoXyKxxIWgPPLzGcyBMJlmq7o/UiSzzqYWXe2zsbKrGgKXMFhMSkES
	3SYQCvC0NBRyy4Sfm0iUTQqogc7/0SYSBrfloNZXs
X-Received: by 2002:a05:6512:6c6:b0:5c3:99e3:2e94 with SMTP id
 2adb3069b0e04-5c505462de4mr106732e87.1.1796937018457; Thu, 10 Dec 2026
 13:10:18 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com>
 <20261210-madera-slimbus-v2-6-dab7c9fbcab1@gmail.com> <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
In-Reply-To: <84732817-81f1-4bac-b06f-64ee021d5f5b@oss.qualcomm.com>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 10 Dec 2026 18:09:41 -0300
X-Gm-Features: Aa3M54r8Tz2TcJulIMqyhXRTDHR63FayAw9HAYODkPqjOKu9RUoD2ulBH7oQoTE
Message-ID: <CANxzQdEKDzRo8C2toWaWfQSXVPcqjy1knRrSRbt1Suv3sJKBfg@mail.gmail.com>
Subject: Re: [PATCH v2 6/7] ASoC: qcom: sm8250: Set the SLIMbus channel map of
 a CS47L35
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Richard Fitzgerald <rf@opensource.cirrus.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, patches@opensource.cirrus.com, 
	Lee Jones <lee@kernel.org>, David Rhodes <david.rhodes@cirrus.com>, 
	Srinivas Kandagatla <srini@kernel.org>, linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Are there any defines for that?

No. apq8096_init() in apq8096.c and sdm845_dai_init() in sdm845.c have
the same numbers as literals in their rx_ch[] and tx_ch[] arrays, 144
up and 128 up. I can add defines for the two bases in v3.

Thanks,
Fabricio
