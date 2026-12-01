Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133182;
	b=FpTTsmlTrn01mp/QEjFGqy81PZg2xF/PkRFFTrk6Mopye93Sgz/WSTJTCT73v79sZ56a
	 kTEl/HQ3DPB1u74YMoT6yGz1ZYyKOZNCwlYwCBDBk7lXvY/61oFzneb3n06x8nZdZH0n5
	 /zQd4LUZkF9QtrbI2Gp6Ib/b9d+0FwPagGzAJGMBdBBZItLcFPTaDlyseGZ7lKCkXskKf
	 mF3jJlRVkm6kV5z8k9SWeFPCyTPRX1WV05TpXEOZdmB4Zb4+wLPnTo0wLIwDngQ9azK8b
	 AgTIPwmemfVZ2EksOjCggkKp94qL94mzFh90D/kK5ssXK06B+RZARRK3fyoMuL6l2NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
	b=BTBO7NO3PALkpCdP8+53LlY0YRL6nTYYo5bWUt750pg838W1KzPpAIrw/gM3jZq72qls
	 6XlU4Img3seqVc61ycRrPQiuinNzhUAdTvVGZ0+PsCjNbyCfb6oItuUttN2zleutZrxB8
	 OCoGDTYq7ojtFykAvAApMbSKVKcbaRRsN5ggD6Hrj8GLyjcR1i1EodiQqjZstgeyoHqPo
	 F8+FqDwe1hVJoDc3d8cQnkCDpDM76E94QvByTNJcxd27u+BfHKZIedi7BjvBY76aHMMbX
	 d1/WMCu8F1FRsSWUlw2uKRlWsPGpRo8OphDMdyC9VRSkdvg+x5TvnavE26y0M3vCCLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3chDMFV;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F963606A32C
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F963606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3chDMFV
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3863db981d4so16273147eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133181; x=1796737981; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=C3chDMFV/P6jlSXyTabypuBi/bZZKuQsUYsEUOGmThmZ/cIPtI/G2Pz2F3dJTlhf9g
         YQx3qYGA6+Cprgv0ScrZFwKvvNPRAKLlJusSYWxOIqs0nzRydQXyMDKcASOTN3rBSy3t
         O4g7XEPV1gS7B8INx5hS6ZKtyrqlfhwfayykwJaiQibJROJJtwqB7/pCBYCpqW2kZBQn
         Sql3gWbdLKgMlut/MMfDuXSXdimoyL36atU9G5Zuua9jmlKui4d5gxWT9ovZg9lBHX8C
         PpB0chyQludkopU78bt7JccT/MZ9boemMwa2sNKXjpT/pvKnp1X5R73UDdiW+Fhnx2n+
         yOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133181; x=1796737981;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=cSRirOfhWGc/xF2dX/mny2kqHB5TG7LNGotIedsQPZab1Lg8GUjjnCHJez6ZCYBBnx
         d01+jdxtRJg0wOkTUOLO3m4UYUkhJRGSZQ/OcbpXcPiY8RE4XRN5upn8605rZ79Dn7FC
         fR2WOcoJab8RbcWDI0JMjbeNJr8hKeAdXJBKNOzZOegV1qnCPy8qpGgdscO6yRwga9AA
         ExRo+YXsm1xVn4zMcZi6L0+oRR+G6XdUd1opSYT38+3HpuUv+3SHOpdtBPIA1eWGXyKQ
         fSaER87jbGdXR0f2JfcyOn/3vDm4Tkeh9zqzis4aeFlfufmHCKuIRSMG0K86ni1SpjuS
         bl3g==
X-Gm-Message-State: APuU4Z/YIjt/byXZCCKJdErElYx7nitIXmx4KgXAr/hQ3MvZklOBQERy
	+YmRJV/7ehG4nEZ2eBKYgBQ+S2VDSJZev2lBVPWYitmaSiM688b+JcTe
X-Gm-Gg: AZFdTZc1PIRaxY+6eUGUmEdvndmTquHxDUXzWN/lbbtVn8VlMlvo01Iac9sY6Y687V4
	LG44dN2X9tC1LxBZyzcmzGF/VsxpvFS9iJGG79emgQKhdVOHRNhJiRG7qfWrwogSBJFH1p9Qgyg
	nzDz+/j/l5OUJHyVFi8o7jNYPeH7aIBiEjGxzKcm7rtSD05EeHuPg+i1EA9EPQwKePvEyHLvQ1l
	Qf0gFY3RFlcsJRFor2n6Ev+3FT9AO0Noq7R9r5DEbjQE1jaj2VpU3sUuoSuUAPYYjEpHIhI0Qm8
	QyFFbsM4ZJgMUJBnIYyHp6HNUcL2RifRnT/TMUtZI9OE0LPSY3rfVrBeJ6YL2qDPAnDK6+Kjy7B
	6HwQ6hkH0E+9wV9+3yxi44G6Go3shENTeUMIA09HHkiF4FBFQ8apxQLn9/PvACKB3ctHdH2CQh1
	64aPWobBxmOiUbWp0zU/Q4XjECmE9JQUSf9BQz7r5KhuwkKwVjByvJwgeUaEgDEjBo+mZuYt77Y
	rvyBnz+W/gGoRcO4gaBIdqd+kft0etob8hytzzR7L94IhrySV5bxV64y2bd8WvjWea/Z1aO63/w
	ytwTxINBhKEGGNsmVbl9U5KhUYot7cVY5SReXR0FsMC23olJ3kcVTnQG0CVYY7t5vyKIiFQZ60N
	VW08sE8c=
X-Received: by 2002:a05:7301:6486:b0:378:1191:43ca with SMTP id 5a478bee46e88-3863f1355b2mr30511742eec.18.1796133181302;
        Tue, 01 Dec 2026 05:53:01 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:53:00 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:43 +0000
Subject: [PATCH v17 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
 cpufreq hardware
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
Message-Id: <20261201-sm7250-v17-7-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=1157;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=tYOW7ZwAVWXKL25nNQ4vkjon/atY4Dhfdawj8MhM0Nc=;
 b=HKVKfpT/FLB37AazMyR79NVkTIIsf8DO2Vx0OVhRNExc0HVnCb3Yt5xi0iBXf0cEq0rrqIS8z
 weL83F6JitNDIimRM5huLPR4Ffq0NueSsDUdfPqWCsYUz5sOG4SWw+y
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the cpufreq hardware on the SM7250 SoC.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
index 98eb36bff..f8cdb652f 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
@@ -29,6 +29,7 @@ properties:
               - qcom,sdm845-cpufreq-hw
               - qcom,sm6115-cpufreq-hw
               - qcom,sm6350-cpufreq-hw
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
           - const: qcom,cpufreq-hw
 
@@ -201,6 +202,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
     then:
       properties:

-- 
2.43.0

