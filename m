Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639935;
	b=XvzFaAg0wFiD7VdE7PF10K5WfiSBBS7loamBqzHSgb5uAdkqjlS4EXpI4+dobEOnM7y5
	 U97v3lCCrSVjI9TpGncPE0U4xiWMTS1dMMsiVCYlBhXmpSERGRx1Jr8hX3BXio7ctao6V
	 hzjnK/23D1O3m8AlCcRB2s99iyx0f/zzUsFIfr7jJal2wh9RFmriePwiekJP9KLH4+QZ+
	 2qv/YEvDcj0QZ93xSB8c5a3zj2WrzE1TgQ8zIYDqqBklISiAhTTFIq9GhQ7Ptdij+2oQG
	 K4f+fE/1LpQu3zLsH1lzrWq4nRWoWdhf6U7EO8c0ldKhWXZo2CSsRE52Ct5O0d1sJ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
	b=qdLgQuHg9Wh+jVxl66/IZDavnYuknCW4w+ZrRFE1g6sXpZ/aE7afj/e+xrYnmEur1BVP
	 LDggp/LS9+jyVMtuwRtLcOMO6w1p93YvMY5DxgfMB8YVsdBndh+QnEcDslBYMbAGXyOGl
	 cjAOPDH1jY2EVHWXn+uMjJXOVTNexmb3gqztIe09nLf4czokRKjIGqRgpvSVbt9d4knZc
	 MDtzPrlqTcYk5oFvSKrzgCOCa1YNoFOBqHAqUZ9y81eFhFwAoAoOx0bveDTQ70xMHmFl/
	 M3hGynv1r4panx+dHgbC7kAqPFZLTMA6kEum46CHv9DLPyf/vksnl2LgCLW/Q4/c9ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AseNZ3+D;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B6B606A326
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4B6B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AseNZ3+D
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b023d545d6so7260951fa.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639933; x=1797244733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=AseNZ3+DPx4bOMgXkL9oIn6vw/NbsC1atwwDqd3ZUvnVvTptVEd1pxI4p1a6ASMzna
         vgizOn6x+F05kLac/suIrLh+by/mIUAKHvctMg0GnvEeBWfGcVEDDneNO4PGyAzhVZb7
         27p3OB91kKoTlleYNZLE6U5B8fZN1t8jsEZOyGUhafDqPTeuZOPUFST3vsjGGXWLeZxf
         /xEnk+0CrjzKHetQUOJTX85wq1kuXQgeP0vDp0AtSrze3nVgIIAwOPkjlmalt4EuxKFb
         dqCBDANqdVD/Zms7Pki2ipmuA8UI0qgJkt+3z58ms2ir1UXnh2HlDkDLlbCPA2A/mmon
         qlfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639933; x=1797244733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=HtIawvhGOkzZYZOugiAVWEq/zbY7b6KJJadHPVETmRHYKPGNCy4pdEFcmHn5Xxo3VD
         ifU6sGRKoHump+Krtvo5D4+Ys250/yAyckOYXbLqrWHvdmK9DvR+tzoGm0XQtLEKONOO
         YEFEWA2wvaXb6disNysu+CNkudu8m2PvbkK93Hf3jOiv6vWcZTus4FXd6CuzmGAg1pA9
         I0Pr2rSjGFHIgltrRlMkXjkjWr5khCcC9uMkLMOjeZJ1xlonSse0jYWo9jW/VOgXN/YA
         nBvzbKu0EDhk04THIqOMTlibLICI7ncIrbHzuSVfkrJDRz8ZrXoOyXxiWnQVqH4h6PZQ
         HIMw==
X-Forwarded-Encrypted: i=1; AL+hErGT5X9vEUBFqVwalLZ0QH8gAL125QDJQzECeefaybKQZ1Ng4joIgD+y3x8FOG1rG6BnCJbg9A1uR5ahr76x@vger.kernel.org
X-Gm-Message-State: AB4q+uFHrISdllreDap/zTm2lwYZJObfCfQMfKHC+qiVEGbyxxqdYG4R
	yYu31H+Y0tWb34xhDs8KE812Mk+KRZQ6eUo5dbW9CvtoXYDILpfVP7pH
X-Gm-Gg: AZFdTZcckrExU6dNpVWGudNfI2xhTmcTXDo7yzMDsZNZC7gPvS9DnHcgtCrZvySH17A
	6gounLgbWyBaf65vApsp3ru7XzxIk01jqnYp8ct/cqRm8OEHVuq9eLgF4EZvRNlc37US2mQaJyB
	ie1Ei0iag3tFyOokMikMzEiczamU+4HkM/Ne2LaFEmorCuvvHoanXbqDhENoNrbEqPhSceu25wP
	CrWJmZ7nIbAmF/PF1znl5Jxo0NVLaPZywBn4Svg9DxpJujOJKRbXfQJkEQ6BIiNFTiSSqDpM0OF
	/frPjpfgQTCB1SjkukxYp7KB1T6QL8cDeGFlD0q4CDH7Mf/D+5ReZztO/mgqUuZ1nRbeyDN7Oq1
	D+bhPtT4uTVrwzEhNY0erpgGgS0fibnqdwYcECEZe8KY1aKxRHW14p71gixkzOReVzxJUzq5ix/
	zU5XI4qGZbb/eDiPR9T54ZvsM26CpWSBCqwaAZsyzj8O9UQ+qcAt3vmO0pmlLiRzYmtnz35OyEY
	PCF3mY+g3dP42Noo+5q1/R4HxjcEie80pSgehqhuXL/GVeFZU8zasVczMsWNpn6rOJfKuketX8P
	ct8cOiJqankoBe6+98u/PdQkQJYCJg+ViuefYwMD1ndvOOPyjJhaEy3mTQuxYQqZcTiGQtaLpjC
	c7eX/HS8tPHWomPndl+am3NQsiz/QaETv0jVZNrht7M6qA2lYHEj/rGQWACeRIqAgzHRGRzSGXP
	Y3y3iqEoPD6yspTKeWLmhpkG5iqbmHEvw=
X-Received: by 2002:a2e:a108:0:b0:3ac:e25f:3082 with SMTP id 38308e7fff4ca-3b0044a6e20mr23884541fa.23.1796639932815;
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm36476491fa.12.2026.12.07.02.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v9 03/10] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver
Date: Mon,  7 Dec 2026 12:38:45 +0200
Message-ID: <20261207103845.2548058-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz> <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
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

On Mon, 07 Dec 2026 00:12:54 +0100, David Heidelberg wrote:
> Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver

I tested this on two more PM660 phones, using your codeberg branch from
just before the posting (754bfbc91644). The only difference from this
patch is the old name of the ERM property (qcom,play-rate-us instead of
qcom,drive-period-us). The driver was built out of tree for 7.3, with
devm_kzalloc() in place of devm_kzalloc_obj().

- Xiaomi Redmi Note 5 Pro (whyred), ERM: ILIM reads back 800 mA, the
  first play after boot works, and so do rumble, gain, 10 ms pulses and
  unloading the module while it plays.
- Xiaomi Mi 9 SE (grus), LRA: the same, in both auto-resonance modes.
  Auto-resonance locks within about 30 ms and never sets the error bit,
  and 10 ms and 15 ms pulses work.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Xiaomi Redmi Note 5 Pro ERM, Xiaomi Mi 9 SE LRA)
