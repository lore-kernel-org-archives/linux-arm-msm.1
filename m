Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133152;
	b=RcT67FgnuqEaS0Jx4cpZfP/4JRLJFoOukvW9IMbmLeMemPBXNZAPI3oAc1a5udum/iHy
	 TX/9dDMuvUqJqiUOFHInP2iLpEY7KrpiZ6ffhp16ntcmayDR0KIqbbaGhYTj0tk72TnSC
	 ijkzqRImc2DyD3FnL+9wQT5tKAByIlQXVhJ9gxojOdjIS+21Y+mq/XXhxKiwPRrqIJFqm
	 hPSq1PcKHMomivP2ToGzFWdmK7+vT7/VF6DTHu8nAvDNO+G0gCI97fYNSXQIyOCB8ced9
	 5YMnNvdInE4tiizCesBdZlV+AjNaRI/brDG30hLdhnaJw2riEYEYIDhFSJFJE11LQKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
	b=R8f+5RPVtVIpzupNrWiA35hbM7rVPGA/cp9up9uJ7xUiBkcdOlV0uTCUYJiRVeIV31If
	 onRiAVrBWdMdOlW5AUkN5eNV5rcZrKT/yiKhGoweTlLHG565N081MJEYGdAs0G/cjkLPv
	 Lz9LEeuZRrG4FOc8+fjg2X0eEjo4ysgcPmFxgvYxexpXPymubwQCReLuHeyH7Sv7pHFOT
	 MlzTZrmkSGPIxBkWpSdrrZXVC3zPJPqTzuLCMVSweOKYarCyOD3N7sltgd85Iz0R42yGZ
	 Bi6ChOaN2/1JS0XggwnECXoSM/C//+XdvHGuZ5kWs+YQBDldwoKaR9PD4Zlho3/jioQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnvbp2AE;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB14606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vnvbp2AE
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38431138772so16059890eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133151; x=1796737951; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=Vnvbp2AEj6orw25hUTmJkb/STrs0UGFDiXQciSmVu/JoiDfPCtEoOtrXkJk1tanL5M
         HNRT0nUxv/7VhCV4in2zbMiXEXDiLzx6f6sFOhJAlHMQ1PLvEMkGi2v1fXqOi6oRLFRw
         HBkqx/EZ2U3dncbkpyuhzWyZ3eaUdOKTNk55PLq1Mkiio2nOtmRrZcGFC2nrVRnS9vFh
         okgjnNPdH/eYDKewLt7OjjW1OE1ibViE2Y9RnNBIjrY5m5y4RZf0tmvEW6LcxrwdXJ0T
         AxKvOJDQC7vAIoT9+r0L5RDmD7Cq7J0JP0l34RzTf2Iao1z6E7me98hdYlYoAgBzsbqf
         ke5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133151; x=1796737951;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=rxMEPAjKhg9MqODHlUDnEalVi/h7wg1go/yBHcY5bBKDXUYp5iw3lSjHUB6HqFRwyq
         ofJ8uYMWw/nfSB9580MC6tcxs6Ib5G+apltoXfYShDZIxJKKFtpuOM0gvI9D91PX8+Xf
         h7CT0al3MlpXC1/MoGCYhBblPbU2ySL2H2PciR5MF0l+vW98SgoQpRGLAb0ltyvWh1Wx
         1R6IKtNoYQ67wP7epDtI7Fi+w0ajT7Ly8F+79mfLW/fHOKYnxvbJMnmJIYNz5Z/eb0bo
         xKiiesgYHxdPbeFafNiqK/IHuQrUO/e9o6tpgpxqV8OlPviMA/EOPho1KsYPzjCxO8Gt
         m54Q==
X-Gm-Message-State: APuU4Z8b2wTpDrXZFYklirho+v7kQvYHpNOuh9DsbbU3R0Dw5HwPHvGn
	5tk+isi7H7BcoxmcAze08oT4UqP4+BxUv4/tdzMom2Am2Ytai3X/+LLL
X-Gm-Gg: AZFdTZc6v6csjBBq/H2jmMZN2b+oAHLGRwgSm3gNfRlP9GQhI9JaEo5B0kVXsLEL+/4
	BUMTO13bM+J/nIjFuveZMiw86kEZpINQp4UuedLHx5McbzYc0mw6zqVBhgtNm4DHTvBA2ESm9Cq
	Y+1itMDB4z1Ad6cLzEzB83w3+FDNK8/fN1TxshkowLiG7PGACPucc2bZeejfqGsxW37mz+NmtTW
	GI6R0oLRcPPZ95v1QO3Nt3z9WNGfDCWRhuhfKoeoeCXnoNFLhwCX1Qi9rLeh0vhwvxsxmo7xk27
	nXNZMbbHEZK0KYXOxCUpQlXjvgwRaxlyyKNELmWa+ZuNUnlTizyF1TWjaA6Fdyt67jo9ORT6E2w
	x8gyeQE2sc+sGNXhXohDKh3MbQ3jnupX5eJ2hY04+gfseLGQG1oTu/4k+nqHAsxGaYqru0gmDnf
	Nk9WXDECO3E8NFpuQZGtxtsQucHrmUwKVsveDkOqj+5IoXnkKxPWsgwC018fooGSfKSU9Xs67Sw
	B1EQrGkBxbz/jXoIol3MYNrZJv6FPxuRPuZihCv8LykeyPze4/CPLkhXZ0ZUvPPE3zPpTQjFM/n
	iEOEnEvTuS9vNoib6jMT0QlkldmFF58ZJah38xn+Hmxl7kUDmRVBaJEGuSIMlUxE6zKYzQiKKCC
	PzIA2eWQ=
X-Received: by 2002:a05:7300:dd08:b0:386:ce6a:b256 with SMTP id 5a478bee46e88-386ce6ab415mr20902168eec.7.1796133151283;
        Tue, 01 Dec 2026 05:52:31 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:30 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:40 +0000
Subject: [PATCH v17 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261201-sm7250-v17-4-1477c54422e1@gmail.com>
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
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=791;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=VBYR2sSJ7gPSfZ1zDIlxykyMXb9GohC2X09rRKZ3wIw=;
 b=0Q7Q646gETKT01ILzcWM2Uge+HHw6MVA0SEzOzwwljFKhLXzUl99Vk/56gXtBk36f5/5Cz5VX
 TCGx6/wHJBbD/DmNfxzIPdUmWtygMAc8GHQeNOqKC/3e1gtF83oHvkY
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

