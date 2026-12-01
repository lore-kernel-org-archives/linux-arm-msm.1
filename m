Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128737;
	b=obWTW9WvjjzjJLLhKoBiQoOa0vg4Y99v/MADyYy87BDkeb8ZDTZGSwHXW0Re3S7YAkoD
	 0tciOaUt7Gpvi/E6rJyU2Zt/tleFzYyH7ALB4nu1ZtRSKK/B2GKWHJlBjAHX85tm1VLCr
	 5n9iVREZa9WEprJTq45SVtU9JQJHtJFJ1A/pfKTdSD5tXfK2shzPoQx2ToKNQ68YY+yjR
	 WZhrJ41vbUSWgvbX7narHtKNsTdlNcDC7lmGmEIeCmLmCXI+9JhGtE0Sil7BIEWKUOGeD
	 H/ZuRN6KhQVboW57nBVxWogmi4FWlyPddSUKKwobLblY3CEhOkiMzGlIHcRQP5eYLLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
	b=bc23QuVEt7xM/dOLWqzdGNQDwVrv/7enazqFD+VzaNtuI3qMMNiVXSYrtVx+G25r8893
	 1aIV/buWwOBggvqYEnvlGiKvLU8Wm7Xcr/a6Ft0yTo5AfUxO6GHHr78XOUq4AEL/R80tb
	 EVHlPIV45UVlRGJ0fdgXkHHHstVi4Iq1AVKA4z9f13L7UHJI5Oa91uQ0NuReXp90aVds1
	 GKIYhGui7Y8TXVuCZamgrkQqhnGgzxUAFbfovhaYkzavN7TERAugLs93+ovc8PgCqZIor
	 w2xdcenF5VOH4EJDipeyUnRjkOFkIxhFM1PS5tZHlBaUw/C5/90dbwkmkHZOtyhStWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H35hgXox;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B72A606A685
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 12:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B72A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H35hgXox
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c336eab8so9087921eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 04:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128736; x=1796733536; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=H35hgXoxoqCyT9zyIXZ2U3ghxSKyWDNFxR48TAbNY3gtu+JxJS4Ow41yjhPvM4PE8V
         Ia81MGGW5tJ7MWueU5mGgHsmkFJqMZZ9l7SlbMrllzCc7Q90TxScjZnmohliMPRtTlVT
         vxLbVJu+crGQQFQl/FM1nvXABGiwt8ENZ3Qnbm3ajIuGGJ1j/JHGK+h/gAvxjpFfWcTM
         ceaH14zuLX+aW2PWqg7ZlSQ3AOnzfoUqmMxKmm0zsW5M9rlGlQA6sI1DL3mVFp59Onia
         JK7Ooe+HLMpE8kUu3yFesKTjaUKyPm2smJpSjepIJMK6wVK+2sz7V3vgxwLnM/r0t4uy
         2nTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128736; x=1796733536;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=M3yxDuR+/j+kfSQtjC1+VXYaJe+z1fziCzjIGiVbE2B6Ma5WVc22IlNoGcCLyZqGpm
         wEdD2Sps9Dl2vOa7MFzQOtVQG1pZjoY/si94piujUFHkU45mDNjq02EnuW9rQI5ecrvM
         VPwrMBY5ymLqUeOawgRYdPlDT2FWV9Asa6ItXb1ngnlqdZn6i67sohRTQHWgsFx2QsLY
         98hSVm09FIUlgIV8B3aWfWzyWMR331Ij3EODOnCMGDMRMXhFuSlvvhF22o0RFe10cfD4
         OuVX0d8sIgaD6tjEU0r74n3KdRvRVDXtb7whcSZ2PtDXgvPMd1OhBSV2Rw8dwoFv+FSc
         fhmQ==
X-Gm-Message-State: APuU4Z/Vxv0oCW37rPzB1P3EKIDP4LHadQoNNs6PRPRLrw/WgpytkZZS
	suJ67PImsdrEOvg8tLFbqc0xKdpqBXBByp+lJ8Disc6vJgsKoN64dh7N
X-Gm-Gg: AZFdTZcHw8ulXGJCpjz4dbOc8WFTS8Fxs5rmoNbeGmnE8BdOB/hceGDExSjuw1sybHd
	jhUO1Zv0k70YjGvpr2OG+9tLGq46QGmW1d77nb53IzrJFTpXU81UPElI4O0Y9KIPa49K/2+XC9W
	jSgFXmJ33TgjWgseexxke4T/D6Subt+l+F6Ca5IUuO649q89lERk+cy5aTQgGKiSQdD2KxqY1WL
	Np/+ebxbYZTwS2QdTKOtWNA3NqXVhoIX71KGJMUMU+OMLQLrbc0TLqv5RN32KtWOo1wO2kVKOG6
	Mvmq+gMdORdJhIa0mQtAjHh8TgSryWBEXqZDQVuu6sNh1A0qvdZ+URkEN0zdLV4QLJ0PfFXQVB+
	0Qw9c3aVPeZL5a/uzRA5IhLIMAQnXNlbIe+OCyysymkWcKzL/MIk26Z18xreS3KsGDWOnHOXtiU
	kPsH8JidU6G1qBUKUkWeCeZnz1K3gX1pNzo118W38kMSPYI9IqK1ZQkMSmBByOn9aFPA3KxYjFJ
	xadHY4PMySL7Dy6WuISkcUCozjHtubcqmzHmpjQa9QHbPs/e3wAc2R3bVE6j2M4JretEeNnz3V+
	IJMl7cSYe5QmayS0irvam1MfV3f1GSKpYt1c7b2p7B42Th4ponnNiKSxvq/D1x/KDIdXsBVZnd4
	yRJNgqzM=
X-Received: by 2002:a05:7300:d589:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-3869ff18213mr33476035eec.4.1796128736444;
        Tue, 01 Dec 2026 04:38:56 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:56 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:56 +0000
Subject: [PATCH v16 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261201-sm7250-v16-4-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=791;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=VBYR2sSJ7gPSfZ1zDIlxykyMXb9GohC2X09rRKZ3wIw=;
 b=iTaxikAA4zrZVKlrv0ckxnUhERlvh8AtEaz767wp+qg1UYRmfqZrK8yaWqgtlzn3S0V6cU0W1
 7O5Zj/b0FkxDba2jNEhL5dlH5B3EVoIMX3JoqoVeGMRenm70JeEyobb
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-lmh.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
index ce72347e2..e1d5cb871 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
@@ -21,6 +21,7 @@ properties:
       - enum:
           - qcom,sc8180x-lmh
           - qcom,sdm845-lmh
+          - qcom,sm7250-lmh
           - qcom,sm8150-lmh
       - items:
           - const: qcom,sdm670-lmh

-- 
2.43.0

