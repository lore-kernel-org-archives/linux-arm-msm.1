Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534165;
	b=K+X1ZtnzoF1982VoM4SEAwhZy+B1yRq5o8ze3P9xBnOKrd0FKHJAl/BKqGcHrOWmfm3G
	 kiKcmgYgw6U4J0blI2uljZb8h8uPfkYofBTkgx1nNreSb3O7M936+Z66/BtJ56uy9x9Jb
	 3UPOp/BKTCjCJPr1no6xy8LrsVvXf9Ls/VCnfuIeJA0EXOQ4bB0wl1HH9iL/zWHy2jLoh
	 3hqZOzISFsTINRVJu0vKnvWWW+7ZeWyrbK5o35Dchpcey0DMyDJGMrLYj8SYyhcjCqp8s
	 R6dYy8FrZI68RXs5y8RkXhF0HpXMo27IDk7KOW3HHd+kIKsfi8rL8D6IG4NfJ6wopNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
	b=q/mv47KG2ZlEvdRzTFXQ4xfHsCF7/OYv3XeE7cNWCI0SD97Ens0xPIl1g1hls9lnNG0j
	 L2BjEzSBgeY6uyw6wnUav4cNqnij6yf5HROfdZNykgFp6zlCdAxu4kmE5vLX7ngZJf2FT
	 YnFCkg/4Ni2StMmaNcYKEqydzWbowyLJyJV6+ta7fM+Jo84Xfw2sBAse4XYBl4fMkowi9
	 MVPldV+6dhiEQ9mvCZCqqLMmH5WhU4ltkFMD4Z9GpZiIXrN/sZ8tVDTfY5cxMGhPVoOua
	 XFA7D94w+ggyTf315WXcjXkN6zn5MC6t8sO/ylkrwD2lY3rVhuNxOFI4rUWNFSLNw6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tgnKmBe;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036A1606A332
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 05:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 036A1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tgnKmBe
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38431138772so3265995eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 21:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534164; x=1797138964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
        b=0tgnKmBeOC+UcB/by+DbRmijqKTirWbTfj+/DPMNLO2TK8fz16T57Wk8+pCl0/0JuZ
         gZGoT9dFjs75mvcV2UrMyr0F9Tot9EmQCyft7q96G4BuC4OFnuFhb9DroWiU6xmlvMBH
         4E2cLFQAkUDMpETvzFDWFsy3+jYB7OUPfZdwyi1xwv+A22dM30Yeun74KZdrhRAInA4N
         +P8tM8K0k3GS9XyJgKeeVkgOhATnOe0wvnFYtNi1I482qhvyEZibV2nTnMfdu+X35I0f
         +4QDv5VK9lOxYzBuCaLTogkesjWYpjUnD/QlH1nA1Yg+0W9G9uLDvjBU0/MUbpkV47SN
         NXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534164; x=1797138964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EeO2WF63/yKUFUpXEAprnCeWHU7VbmFocz9il1S82FA=;
        b=RPPmxWkLWh6hMyKOKAXWGJq8YP3QeD/4LcH/luHq/5QRB92RLERhGQWH85jvF0iqMv
         fshTeBT4t0Tvy2kqMlzcwZRIXSh44SAGPaC5iBgXFYDoYLRrhEoYkZkvzkhhStvapYsj
         ZCQZljNVX8YuNqbXX2+ZY64cUy2W77YiDhkJuotpbGCEdtmfwxjyYeBv6TBF2kKrOTgZ
         4k5wCPfHhkIgEQPiLO3wjNhxfsuFsIYJDm3gbTySY5Ox3Kg+QQBatrxWEIdM+x+4xPim
         B5NHPQgP2ji82qAp06H7FlHcxlmB3DN1LIIXCRUR0lq7wodKZkn3SJPLJ39xaLWt0Tlp
         n9hQ==
X-Gm-Message-State: AB4q+uGIAlw8N6GgnEmUBlabzKf7OnRtTB32CFazPAzSH33Fmz+uKvEN
	elxnewaSalIWQSkdxZVWG1iy9VPU/tChT3THvVypY1bPLLG93gxTxdBz
X-Gm-Gg: AZFdTZfHAjfmhN4u+Q6icWuiinxV3w7qdbgWoHO4x4TPIHbFNnj/iri6mn6jeVD3jNf
	q1+Pg8ylsCrPK2KAcj2Gb6peAy1ioOH4Iooi6kUlezg+A/YyIWwRE72EZRo+n8pR+fydaVjvkBh
	SNchYl6aNtusH011j7rk8oUuZmjI8KNc6v02rE/bvm32z7WmlHAv6zg2MpX31uM7zrZZOBb4W0w
	h3D6jovt9lmRYexS0KzSzDfaSXs1xhWs2Z9vR8Z4bvuVtYCCH8ldWOBUF+4KLsgpINgj7V28xXc
	tXR8EyHNRGOOAPsUsbPIxgx+trBGrhusNbV4v265Uk8mCAJKk1myC6yCV6FsDt5wMXQOttlO/Hk
	2n/ivtN+Jm9eLAvbWVi7smsmDrCU3qbi6nkCnQ9JIDKmhsx92f0VauMeMiQggbSRPnRIsMqrYBH
	KWvbXzQU1w3Bp2AIFieNnpJoCAbQhjPYR3GZry2QxqgUYucDEyuu1/flYVQaiHdEiG/AXcB1yuW
	j8M6283QcARvqxx2+Wcln0wmwQrBQe1vejAZNc1fYHaMWiLgWExREDSZsKPM2U76o/20f4BMREW
	pUIq8Dq5uSE5bh+lxTxwk2m7cO/GIiHi/LTdbA5xLFPnTBAxAt6YiyVSj+i6PS/kS6g2eV0pbXE
	A9u5JsI0RMaYUl/0cZ4R/ml/V624d
X-Received: by 2002:a05:7300:72ce:b0:36f:202c:48 with SMTP id 5a478bee46e88-38752155739mr9582747eec.14.1796534164092;
        Sat, 05 Dec 2026 21:16:04 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:03 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:15 +0000
Subject: [PATCH v18 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261206-sm7250-v18-4-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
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
 Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=833;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=OtKuoR3ySOVkH/ZCrsLxwkdKTJY/dBdjl4ns7Mty/xA=;
 b=st8qVEjnyzLyBzacSQ0YXVgNjLZ0dpLl587ASM4i6DQ/UtPPx2PkX3LTiWw1DM9d3atj5xEpI
 L0/8ZplgQGjBM6Q49f7oWUxNiBKgyx69xemQ/1wRzWGvHZbmATtZgjN
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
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

