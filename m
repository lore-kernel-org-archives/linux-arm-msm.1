Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133172;
	b=x5WTTzB2Pmr3uw7kaH+yXu4ts96bL/wsXrH3p/0LuLvGXDFrWpQ7saj906GWvin38rvi
	 rJHc7iU2bPMdJ62w26gbNSjqOKXgIVKQcvKyb+IYWZhxjnatGAhIrXTXJuBPi6Z8meUnM
	 ulEczcxs64wY9yByPEHtJ/p74VhPrWLSdKG/4ZhJErROmsVzfnjxQZza0HDKn7qdAQZXZ
	 fjg+VCOFAqp+gnxtITUtAGCMNGNJ95tS3UC6QM7IQ6fuwmoyNwCC+R0lGfDBD84FKGFsZ
	 6wJD3WR/JoykvfxZ/29xq9wmKm1cDNhKCII4h33f1Bc4J++aulx1PMv+EOlH9gDsjQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
	b=BW5ZPF+wXTPxcerCUqrjKRngfO1uR9Aty6v1HV28I4yU5O4g9x4Hui4HTuRjI0nxlm2D
	 pZjW48assLqRh0LMWoTABDXXQ3Re+VkpOqeTo2sIBFC4poKai+mnGgnHyanAFtIxN24CX
	 /xvk0aMJ93ebe9fdOMP6bWitjSGdcY+OJvHNi88+hqjl14H2JcrO6TLSCmwDHBT6TDLwo
	 TqHYGkQojUifFFi5ooAlCdmueOsIYHQYRgAsK0oy0glE4w/XlwOaTM14yzfv01mMvYdLz
	 cN+LscS5ZpBm6a8XU+yvT/EwyugP4JlUix6Qit3LXnqfMgD89i5ao6cJC4TzdrP1WVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yclKopP7;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EB49606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:52:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EB49606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yclKopP7
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so19263404c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:52:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133172; x=1796737972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=yclKopP7HAGSvGLUENIVjIZYFhpuE8xH4giUM3Qf6/kcq0jqBENokhPIHu5dXJUOoO
         b7ZSQH6wTTgiPAnkm+SoX2XmnENjTDZdEvVvfIIU1HEGKQHD1M7TlrQvifje/345zNeM
         FXmev2UNOHlG8UZ18JYHe48z8aem6rj+Uio+9qvUk9WhT9f1u2ux7J/wpGHuYOOeUNOh
         UXzAj002XXkIpyEVayRaUZkV2sr1vAXo99S/1lSLNc3I4dWbQe8LkutvGYJpFSTC0kL0
         4nWkxac0W64isDhqBa+ClN6U57plgS/2inhMUv6aWb2AKNUBqsev7EJxSYWvGwBKMsre
         UBhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133172; x=1796737972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qOERypWJhWIh0EMLri6y7PTlFgXfpVg7COFVnAl5d1M=;
        b=wI3xBEVTnKoFcCpKXnvHs4KzENIXIIHtqUEUYMUFgYTvOndtZgqU2sBb6X2fzkAvBx
         +ffAaFbvHeujsxKcG55OPLHMtRTlMf3BeVzhnZoeN3BuAP6YMmteS72OChPUItseL9fD
         BAvgI04lVVqZ64YGRSxHSiUcQ1cwM0fpaV+74dzHPLzQtaXBxzXL3nqeRvsGZZEfiI61
         umD5RF9CmJphdRBoYK9NdBdhzZ48VgILs/OHFzMdKSB+aV70lcoDpvFZ8fcb/k8w7uC6
         /jndNa0DZDT/R8k2lUt9zT3FUF1sjgfdoggSmyVtiANOGmTIdZXNS2i/6ghoLhjP6y3t
         BmAg==
X-Gm-Message-State: APuU4Z9waDO0g6gWAYj55ioFyqM+c7U4ocOQvCuEHukItQZ0qPMhZLbs
	+BI96ZK7+1lFDF9wy63R7B9/s1TIo3ckMRvh9s7+8KnOWUKulqj55+cr
X-Gm-Gg: AZFdTZeRp87kObasgE5gb0/5pJ8KyYH6DDOwIq7YcyYXgBfh1Izu62K5RGYdgQbWDGh
	Iu+jtzniMOXkrcu8pVXVDgHYEDWSDvmj1pHwl6s5OTpWg1WFnQbglJv5EBKHX9nmhNNKJsgL/Xj
	Hk980TVDLXSNVijzfcfYpHeMnttc9Ek2/hJGG9+kCaLYV1TarEZVg9+ocxfFcolXPSbp+QrqmYF
	nqKRikSSoPF5+lSNmOnCH/nz4Mbnaz3AMSbC81kfTMBnIPzT/u6uYJIspwpwULcWgho8wefFOzq
	yt/3N/BYW8gHve95XPzqy53VRjRbYzW3jD6ihwGxlptMSWF3iRv5y52GBOSQDq0ROIo5folskRx
	c6awOCmozvd4azHOwhQqRUlunjt1x4+Rp8vx+ATg6tJn8z1VevR5DgHtna2V7iJJ/QLVUybq3xv
	c+AAD8e1M2mquDoWAItWb9tBEnoLyfTvKG3bgOieIhW3TIL+OAFu/i+hNbQ8BJK+P7ulGqvZzgz
	UonShT/ev4f8+gnoqbbueHbCOe4HHO04XtJO5uhQPlLjS7bxqd9+EyXkCtGJE/yImdDbK86VIsu
	ycXV+bS5sPil0MWMYK0u7/w1JIobKAeSAtzsFPBiGYoUbYLt68zAF9nWmOlaLGxfhqFMct/4RTz
	CLkh1EzU=
X-Received: by 2002:a05:7300:ff48:b0:385:3595:5e87 with SMTP id 5a478bee46e88-3856fd5b5damr35292671eec.16.1796133171304;
        Tue, 01 Dec 2026 05:52:51 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:52:50 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:42 +0000
Subject: [PATCH v17 6/8] dt-bindings: firmware: qcom,scm: Document SM7250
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
Message-Id: <20261201-sm7250-v17-6-1477c54422e1@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=838;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=rejlxjgmjiSGoOQieemcJFRPRnZEl4/NvRv6It0RMUo=;
 b=2KIlC3jiBagKT7OnNRO1qXmud4KqVk6inp8fIRYWnVGMzyZEi0h18vw7BwKZozctn8k4cMWtz
 u1f7EFs5ih1C/baePRIxuj71xJHIKawec3YIM1Djtqr4V+bww0oxlv8
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the SCM compatible for Qualcomm SM7250 SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

