Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534194;
	b=Q/zySZvbMVo/qBWkX41vmS7z8awy3a+QfQwwqxJ8LhxLWlPWMaUQqOPNCiHOQOfCsQsV
	 R14SvqiHOtRw8NSb+2Yx2M9vth4+0ogp/FFJ/Xo9QSeHqEyhwG4GAJrzTu7ug1tyq4tWV
	 w/OCs7LW5KQSXjBtAZmDzy7tNbggMk0fVc1ZuBLwpFGqsuOcyAFr6jO2Xp1dhhyJ7xI7N
	 mMTDtvtnSLrch69ITWsF/dLwXG2K/fBSIcppPkRH1iRfzy6JqagY30EY/q9GvS2AJPTUP
	 RjWhrob8yR9S53TL2BjRQE9uP2K12fkoiT0fxPpaudmR5H45fZaCS/YR5/Hot0kjbtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
	b=2vz1z0m966iMsvdu+w9krbKgm0NX8q/y0wy82DMs03uUQmD/nXYXaB0+wUaR6ZoS+Coq
	 WcK4ZOc5F3hHMRfLxdggVdd5vNMzOU+QXADOiVs3bvseNq9uQqLf/r3V6bsxvBA87zOdy
	 JDNaEL3xtzziSDql+BFqhQDlFpx+n8rTBwqF9CzbRM7OdaskMOvdPLUZSBd9kls4r2PQR
	 TI7HSLXiP5cyLGLbeyT/7nYOktmgES5zom/r2NOpz9TNl7Th8rkBwKkZ3oHq58Lfjg80j
	 iLv91pVyaroEEtppdmTNWifPJdD1uOP5p7D1i2CkmiQBicH44tVibVSc1Z53m740HUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa+musZi;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34238606A32F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 05:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34238606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aa+musZi
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38747f42472so3713106eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 21:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534193; x=1797138993; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
        b=aa+musZiCCWdfGPZEzH9lJw5wfjlxlw0mJEbCSTjubTgoOMMG8FFwRjKQW5U/nkXaG
         frjtEb5bc3VrWIA1DHNgGoPsOVSHMwfNZ9ORoa8r1t+Z4YSeg1b8ymiLNnEKUR7bltxx
         5tkzDetr/Mrz8AtG7JNVPBnjhY6i/QkLg8C0gIiTrw6TtPyhdyX7lGG6UV2hDlVopeme
         oNtL//XpwKnAypRT3k+3BXwuHzPmFXpeeq3lyuwVh6WgwPkQRu0i2z4bwf6gYXUh4x9F
         3WQZPqLx5nrIBA7wM/XlgO4WZhEj09tlXmljxZNxjf2uxjfcm1EHthbgnARG2KQpMLRo
         /q0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534193; x=1797138993;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xEVKbAA8ykzyJoBAs1WhUorDQ2EqxrP2p3V+Kr+FI5A=;
        b=Fl6w2jesFktL4BEj0ifdMAmse53oKL0ZIzvPIBM9IP/NWhY2hdHmiAmVoWG2rJTA5M
         pc9nh6DW0Yr2Q6uATI36Wqee/VA8Po/W2cYGH3o5oa8r9JYTF9lTEtGhNeSewgyodiEw
         PdX3siZ4WXUr1twY9cX0LSJVsBaoq2mVI6iAtUYjoJpOLehtqqbO3RFftZkYgOZzMYzD
         Jx4H9pt2DY/ZrJ+zlhyoj7pROPH+A2yTndxAbxkmUbSL8T4opTgksw31U83lZmlUYyDT
         vAXcrtRWLiY0gIKm7pjCcXU5UO5d71/prwSpYDa9gcR20WLecLPmIV3kcvDgp2RlgFdA
         S6bQ==
X-Gm-Message-State: AB4q+uG9jCxuRR2t8NAeG8lYe10RiuAWdkfQwd27oGA0xVBE+IEmgxXA
	4oGKybOXPEUvWNdGrtBmJOq0heqgPpRGo1iz4ANwQ2cmhnDrDGryGh1F
X-Gm-Gg: AZFdTZd8hIr3cuPh8WdplYHGrn9j7EfoQ3Sh/PCJPNvqKQlegHGK0v1h75W7v2bAN2K
	nLGGnDPzSnXd5EOQtgQY2AjpI3AoUIMpjp+txm1ApNiYEhXZUw3YZGXGYVzqIDo+omdNInjoisb
	2eeFjetk0nXmv9JvEEJcduxZ6U0kcUY76scThokTsZ2QkaFAgCO8WhZ+v+5oGKnTxC/9JmKW0wx
	K9haPdQ6sKzd+wT9MKd6guotaSjKEa4yArC0nGfYE3coKHp5NF5P7d9J6mOwSJtMT7x+sjR+g26
	lyDg1rZKWBCREVP4UCjWKH+04QKq/I5pmZsY0KUNQ+nGdwldfO7Z6frUpa/IZBFx4zWWmU1IJCl
	uA19Cc3F64WIepB9oB1bOulY9mn6cd6NYuIL+L0SNWlImGTXc084v+s3OrpmTikcfudKiXns7gF
	Jj3x+SAnUGDZOzh8wMWrtPg6iDaSutLbUJLJ7tGoqbce2ZTooNQgccpv4XjgQjpYGQmhUt79wJs
	vkshQ3zkTODuhpk1Ihs8yA7mrSpid2uywp44mvz+peMH2kDfepiQLatZyOtxYMOWaO67zYZBfWT
	FI60S4K62iTVzBZjDgGnL0KqozJAHJc5vAiJUf6t251n8m18NvdiVAJRGirNzWk9oaBvEIGQ+Vl
	rPM90Qug=
X-Received: by 2002:a05:7301:550b:b0:386:9ffb:33b4 with SMTP id 5a478bee46e88-387521e7a98mr7430884eec.33.1796534193283;
        Sat, 05 Dec 2026 21:16:33 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:32 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:18 +0000
Subject: [PATCH v18 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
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
Message-Id: <20261206-sm7250-v18-7-954befb935bb@gmail.com>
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
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Petr Vorel <pvorel@suse.cz>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=1196;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=147AtSBGxFF0QYhXl0NHCsAVFha5o1ybZnYo6HBnHx4=;
 b=5Nq+52HCZ5wPrkIRis8wauIv06SnQ5D3KKFiSH6lVwEtcTYrfG7Rw1URpVDLi528lAxAbyfHL
 1lvK3+jSZrhBxeueofp9PqhhTKpaKkMasPX8N0ZgjKypXLlJGH9QF5/
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the cpufreq hardware on the SM7250 SoC.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Petr Vorel <pvorel@suse.cz>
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

