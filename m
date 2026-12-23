Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057898;
	b=X4AWZd3qB+nG9odMYtzUdbvAfedwLVxbhOfUwwJh+zqZ8T6scjvl7L/mr5IEOBRJ9Fc4
	 gpTIxvk4gvS3LZvjmDOXkchErv0wf0sec//fETe2GCrY3jxzmqClK0nwqaeW2btwyoPfX
	 B8F2VBKYUt6bJXqlFXwOQL/rEuTAZnBZEq9YET6y5iDKRsyov/RX+sVVuG7Oa4u5txdq6
	 9ahUL/I6/KLmL7NFnTTTPdr5HUB+asT2nLOgx/nCvnHgAUXSSkVvlOiQYdFpdmGnb9s05
	 j7ajf/lP0sAXdviJhHUT7RWbs4+bmdPP1gb9a3vSI9j0tfRVWBw36YzsJjxtxsXz31w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
	b=g8ngQb0IJO7cu9f0nbD/T2DlGDf1ktciE0q1V2OA3C3WRmynFwVV2G7IEfftAUQb3i/B
	 OHWyE+t+HBZcHCpTf09wEm+V+bYkh0iqrOFNi0/4slCrQkGU8qmueIYKyhOrYA50uUpSQ
	 YdsSpaygyISDObrnLbLvZL0l9QjCp8wTu7dM9+XIw1MlWcuezR9pGd2+OJmiEtODH30W0
	 KzpmVXTaSSocOKSj2de1hNGAwrnki5Ea1g4Aj4rp7BSRBl+V44vdww7oCib0u/KAEWrY7
	 uOlpKfw1/cQCLT8wV0rS/Cw0/4u+fje98f59ESS4iimtUszjCZAk2aJv8vQfFsA9bJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feQa3cg2;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEC860A262F
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 20:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEC860A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feQa3cg2
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so15462025e9.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 12:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057897; x=1798662697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=feQa3cg24nt56oZCGtC8s3Snw1mT5PrUuA9QZvpnGbyEdiQw4HrR/o/UB/cEJuIkqS
         C40BUX+gmMuV10nB+PzFqvyAZKuj8vGOMI2b4aWqaq2htdY10qA4+aqfelj3JxZxM+/b
         oB5nBZBsAf802D2bdejEe11chrO89sQXJVYtbRHfjv3WG+4XJR0ppn4vyLtumy0ChwFs
         pQLd1zshITPv7CPedI8COexvT2RbaYXWRXEdbYDHLkXYP9W/6tYwtHIutw9xWPq/mY4B
         2y+6A5q1nbHRBt3YvzGfCOF4cAAgsJdwgM4dc90jy0pKOVS+BfevJQqSHncOxNr2aLNv
         U2MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057897; x=1798662697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=POokhY8s44Hv96WfZ1iYYY2mXiZGddINZekzwYHYzxpMCrQSHz6dv48N5nFIFEzL6A
         oo4f4vMWP+yPghSJn/oJ0/fL2Z6A5MpBfkiwc5GLo0HVNa+jiL2X0NblhAkUn3N+pIZq
         RJPRTcIWqf2YJEHcHAUfX+pJuBOtq+xKUFSmozoBI4UkJsdgWGorjaEBvcEceyYAhghB
         BB3MjRpaawOur6v0+E0HGYswDVayrgI+vC5jbDbT8l8Ydm5UCsSLM/dvjX6l509Z9t9B
         MLr/hoOfM3vw74b9ZCTRvQxgeXML+Bv8a9Hf5F97Kz2DvHwmc3JuWDNKpbpjdp0YPeDe
         Y4zA==
X-Forwarded-Encrypted: i=1; AL+hErEzg2Hqr5hz82ofK4hqcBVsbEmfpE1NyLPOPZXTP1Ga0NnE+m66I3jsmE7h2glkBU/57dS4Vc5uhT4ZpGwp@vger.kernel.org
X-Gm-Message-State: AB4q+uGnLHaTJmAayPRp4eGeDI11wbX2GnUBKvaKnFiHvpyKXTg07a+e
	kG+ZIlzFslrVX2Iset0Sg1BhrKN+F2AxSzH1pwybEjlPNhwQtzYUTy3dxW2yX2t8NNWFGA==
X-Gm-Gg: AZFdTZfEj42xdA+wz2knBvqWUzMLaWRjG01A0mMYieiGRuSq5kSPqyMhC48+d3G+ivd
	1UZz9ztxm7frUOdh+HL1JZrSqpufjEKvUcDL76XE3F9RWg2nlxuZqOYk3JcPk3QgbPbgeeUbsYQ
	FqLpDJAj3QgVB9OGXfkggYF0YKQ8acmTqcQBmXxpVmY5vvwb+f23kcj2VEn4QvEpTtzr5oX47XD
	lf1mdEH769DX2CMGnqCHDwd/DOzHC28u6XZvC6I8nbXqgnTWJGOZaw50Q3jjEYFz+sDp79UcZHX
	nw5MEAit0mMEUB4eF7iVooXQobd7qPzXFblWMnhbyqBMIbKT8hs05uR3ztBrcdBXDdEVcQ4ZBg5
	jWPRAEMiFy93FZyjAy54hI3Bv4N6YGlWLomGlyq69dN6MSTWaeUEwaKQjcdgQ2XpE98+1nsn5Ae
	M70So3beIFhNEsSjd6HMYUsARGzuBordFU0Xpygu62JoR4U0f0WD4KA8W7NvJX/Rkc+q5TKKEFw
	X2zHjEag6GA0C3Bs665Ue2jKYcRaRgE0ELlS3ijGi86QfIkXX+4sOZb6lkoYJ3HekEdFXTi+mi9
	3NfDvcMesPfUcaYHtbxd9cFmZJArdOuKaYN+n3Z0tTcvaRBpjLhS5pbcVSxl+GYkRGsUiDNgoUy
	wz7qEvrfWKtxbjMifV0q/FQMJ5NFsswZ3ADNaxX2I9SXgXirBivJa3u6tr1iyYr9SQxTbZEonlg
	85wij/qlUEXzMQyiFDzMsKb/oWecVfMBSDLHPMInHu+ZPELalP6wlokdkf6BZCbWc59UE7vEqpn
	r/u
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr114342355e9.15.1798057896831;
        Wed, 23 Dec 2026 12:31:36 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:35 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 6/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Wed, 23 Dec 2026 21:29:57 +0100
Message-ID: <20261223203117.1652562-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..2d8d773216b0 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

