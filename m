Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796534184;
	b=F5QT3gifMMYvcJU6YdNuFhZlDIozEyPjDh8V6xh1lrzSAe/x2vAcSLDKmJo6p+5g0Z+8
	 GsSU5RJNLiK0+Vb3C4gL8ZcRcFBlentbLt+t0lwqWr0U6/IVDHJ5yLidPUczrQcW1l0xa
	 xco7QpagINIVOx5CMj2Z3pX2/z4gieUTs1dGRi2MgrHR+52fmOVKMEyoILeQI6gVOQhGz
	 88aYL+x1l7RKerJWFflW0mWkZ2v1oEphduKinmXE1w1BeNIs2TdHxa4ys3JuWvr8nF/Um
	 L8VXiGLCYuLC6HM8tjD3ZXtqjjdDPwoNlXe/YmGG3Rcj+khi7vwAvlUcicnObLicC6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796534184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
	b=DusxlZkZOrUW4sP/5/Em5mFtSDqdV4rfkr7QRQEAWAYPx6pnhV7IaABASZXZJb8y2LAu
	 wH7x9bM5y3Zh5sb91lWFLemXdP0GASHR/NC02TKbRvVWPL9l7r1FL2iMWrJZJ74lVgN0B
	 oVqsRa+iPEFItmth9tHWXIZsUGlUVkgSBGdkqUUoXQ3swybPB4GNZcG3EyiW1kRWtjO3T
	 5Y+icdWZ41mQQidbx+AtbVd7Fbzt46emEs6bi2EdP+M+QQ0xlFAFbgc4FDTzpdWeC4RbY
	 ZPkD2wnb6zzl6IEHWoBY4bEwWOzBfFBpJscW80Zh+ssUm7xIBSwJ0lLhpdrQfDuKdHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t/zWze+T";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A09606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 05:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A09606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/zWze+T
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso3311853eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 21:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796534183; x=1797138983; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
        b=t/zWze+T4p59YrPCtaKlGz4NE/pYmNoFNP2g91wLOGq9pi1Z5v5g9CtbPrZRPGGmkq
         uK/NjJLHkctSWmwUq4120gefRPQw9INWq0FCGz6V4hBTyFnGj7pRa85EGTOpnU6tl/6o
         TFv9PdCrgXEQ2tkgiflnW4PloYj2V8AyZQezTdBX6Lxu/1sSQxdguskHdzrbZvacX46l
         JfS1xS4MpJO/YhUco1Azy4wkLi/SrhKnBNwaa4YMMssjvhFhvaG9Fr7umbTVpI9RDV3V
         Si7b/J+OsuoE06uLf3b8YRSYFhb4zM3I2reIfc+ssMz8G5NXWesmmOQA1ah8Hd0hwisJ
         8anw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796534183; x=1797138983;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGS1Py8WHF0GfRdlamLzwIG70zzkUOS3N4d1EypmVHo=;
        b=poVuhNyn0cvUDS8hxEnEsiSEAa6Q82B05lhqZ4zLH9emlYx6STvXELSkMKVy7Y5mWU
         K1SFr4Q8uYr3F7OwWio+w24TkxCgFn2hKeAFNySSpwYCAjdzXQ7lnL/pLT77QWeuZyIG
         4LxwAN2NBRIRcfBa6GepjUc6n0om486yzrX85g0KUb1aLq1M4jgGxt1XtpiAUAUPXeFK
         OtZ7beE724rL3dJsHxCTQjMzDYN2ZJ8B+1fZylLlap+DYnf0b9rYyP78301b/Fkml1GW
         BgZ/9wanWQHtLkWEBJ/lYh7ZOaJO52nqh08HYm1l+Vzb1ba0hG4Z4ahxf8714n0zXt23
         uICQ==
X-Gm-Message-State: APuU4Z9LlH8fbXvgJJiU1Y1epPRnxU4xtUh4NC6XCwdNFNp2CCywVm1S
	7VDtA8EE7ZXY99H+0TgPwWjUuJ9WFmJNcvVhrn9YZRYIYkYtlMcYXZ0T
X-Gm-Gg: AZFdTZfkyi21fEbdiL/dgmKWanBO7HViofXefRGVoFto4pw1CgPj0PD2/ZfMz66FK+O
	733/xTDb2SGQv8LO4fOLyOfNI5uVFk2n1mEMVdKwNj7pFX8G5oH4Ymjq/6cNFkM4ybwxIoZPb+W
	7phkiyROxLyiMPmV8AQJ//gvAWeBqPYnTIfohG7eAeag8snb/KQuzhlEK3mFe5s9fNPohX/EoZ2
	gN7E+1iWRO0hNONUlilCW3cC0axMDAngpjnALaVTx31sVNMzWcGuAqVSqz3f4c2ahjRSJiAFCM6
	HCl0Q3spyXnVW8BPf258WVdIrZM0x58lttQ5ryUZ10FLOel6X7Olnz/A+JVIK6BpGPGNMuDgxuS
	XaSokDF3iq46m2el0HKqvE3ZaPPgBiIlnQ+yFt+eqeNAuM8sdkN17eSin8z3V+Xnlx3dUsiC6ka
	AptVPekLnlF+SoEbrGa5t5C5S6ioIIj1A25RzK0NVYRpmiJbP2Lo2+P1a3Udu8bpX2Gar+fufdo
	D/5NsDn8xW0cb3qqMYq0/wlu5R0weEWzWHxPmNiz84p8f6Dm+AeO7lwcCAF+EDJF8BykLKvy9yH
	xyJ9/VQjWp0qji6iWnJ5ATKQj2scx6Gk5HWZOkW/uuXMDukEoXuv8UDCpZKbHp9u80r1Dyd3ZtE
	erIy5IdezCYlVHBIIyJAif5nCxBow3A==
X-Received: by 2002:a05:7300:d213:b0:381:6b5:56e6 with SMTP id 5a478bee46e88-3875211bd90mr6601042eec.16.1796534183545;
        Sat, 05 Dec 2026 21:16:23 -0800 (PST)
Received: from Sobhana.localdomain ([152.59.222.253])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5c89sm42643132eec.18.2026.12.05.21.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:16:23 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 06 Dec 2026 05:15:17 +0000
Subject: [PATCH v18 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
 SCM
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
Message-Id: <20261206-sm7250-v18-6-954befb935bb@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796534114; l=880;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=Iek0wPbNgnvA9RR3uq8PWC5Nc8mc9/VH/211tSNi/84=;
 b=p3JT5A6ehAGJTFOBopADuI6ZpQYK8nifBmmlvkkJd6WTnus4kowWyuk4PAIAotjaq1bwlDHEU
 OIFV5zul5O8BQsjMifbjberdJ+iW8J7owkhHZx9F7VtHWeo+QKOdBd0
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Petr Vorel <pvorel@suse.cz>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54..ee02a9c20 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -76,6 +76,7 @@ properties:
           - qcom,scm-sm6350
           - qcom,scm-sm6375
           - qcom,scm-sm7150
+          - qcom,scm-sm7250
           - qcom,scm-sm8150
           - qcom,scm-sm8250
           - qcom,scm-sm8350

-- 
2.43.0

