Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967123;
	b=YJ9dfit5YloreffxHNT/9XNpICczwzgKKQjbXHcKUW5fp5hu7Nq/L4+XxQDGCkzhu/tm
	 R1myciNzXWcXUHuEifHzJzGjoUUYhSaSLR6aSVuT/8CZ+DBXB3897SakYlJX+VGoRtjzi
	 rW+XWUWuFHfBlYpYoSoXKCMv16nqAscAzRWOLclUye03fsIfGeKSGeIRqUdWx0nxGgSEp
	 LigPhKckDjxWwDfqsVTZ5drxOPjrfA+E9BUB2w5Y0gcWG7eBDJdaFwBBEa05M8nsysT70
	 WWidLHbsK8nOi+9CaJw/fm3vWOoOgCVxDEKCD1bCtH0uSNbgkM5bRJCntjl+aJ/ujwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
	b=oViXhP0VYcSN19OtGqDy8Jiz0ySpilys4gXtQSx9BRAaic+4RXf+i4DBXG7BGmLFMegG
	 3mGCx3imt+Vm5KG4nQzuklBd86aCQc/BQbp7/bU85KrebAMM9C2rXuMXQlDGsvH9TWtW8
	 bRvz8oS/PHRIwY+1Rplx0xQ+J3n0wmQkk6rkkikV+hPNlgX6e6Y70Lk8I5qBl6UC0pcV+
	 H8VrowCp70256Dla8hAHVt8NYxIBdC8JAYSHNWcDGNtRNXzWzLqWfb4Hxmmsk1fl0DV/q
	 UiLA43yqVWw+cAraqQ3+6ndXYsPODKQsLrI8YmnPMolV9kBufP03WOSj8BCqZ9kOqsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pydKeXYy;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2233E606A695
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 19:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2233E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pydKeXYy
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so723086f8f.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967121; x=1798571921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=pydKeXYynRvqURXt/U8GQUfKHwby984B/jUX1iMGAnYUC5h7QFRSJ2oyUuA0xxmx0t
         jBAGPMe7O4bDWEldYTM/WQyvFDgIaYBC5ebWzUu1mgCPKXZg9R3V9rUMDINv1vTWtGQl
         CicD5GdhBbTK1ug4BMzRPv4tECdSu2Vak158aRtIDFSLo2rlCplm46b41vsFyfiBDN3E
         9aSEtvUg1+++EXNjKZLmI6ZaUByeR1tCl/1QxuNldz6jWcGmtVbPkg0Jg6FXoTBj/EFi
         Wulm5l4KB9UC8I/mw4Mwwe5mKUnsXF46HOuY3diJb5wN6GcaB8ajvWTWs8fOKHPfJeVP
         h7JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967121; x=1798571921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=1qZ9F+COx4eqhaG4UZnf1CIUp2eBPGxVz1BOlrjdMHkxSBzWnGq8Hln9PUUv+IdaL0
         Ed3ybp/eYeBtaI6QYcBcrrEXR930/mIDTUoYBZ/dNtu4lNLVVOBibLHXINd0VqJQdZpp
         Ktxsc/D40+XfyM/+xRgBPvVcET8gtVajJNZXnsbbCja6LgTh0j2Mqmx5fzovFdJMCs41
         86/5ZXCIoA+UbI+7N093chLMIaCOR2r+SU1Ls3Eanwp7kiU4CZjwvbm2fNfTtS9BAJxA
         3xo0YT4Uub8axnJw/szY29jiTndlz+kLgyxhHab4UV6eI0t2KuvoZc7pYKN9wnlVAjaE
         tcNA==
X-Forwarded-Encrypted: i=1; AL+hErGDElLA/ntlQS2ERdlHIvLYZJ1CgnD1UHuYxaG41TKk76rmcL2hylnpVvozm3/XH6CZEn1O4/D3oiCdj/rK@vger.kernel.org
X-Gm-Message-State: AB4q+uHFxwSdmRTsi0o8aE3XsQsNd2NqWWqdRs9VWE9GHY4/j5EGPp9q
	A+R+XUvOHfJSmTBVm0iVl77emy6Rskx4n7MrThkmQwoytS0jtff5OQJo
X-Gm-Gg: AZFdTZciTOumcGzRGgDxqLzjY2LykJ4zggedgVPq3zMk35LqszNzy7EhSAuJKhv74fv
	hHvs+xM+UJDtUIdLdoGc1ZkMffS4GyeFUdsUMuGxKP1qfBxNFfbtn/WLoo04zzSdIbXnQujjmeu
	GClJjGbQSjjtEPQ4ij2tXgPewxWhWY3TFtI+1QnjlWdsootoSBt+3nMynaohiMKk01vLFMoNKpt
	2W0i4Q7JKjsIMvjBDc7He4ddgH9nRqPyuoyRkViRo6GcgaT3gRKUxxlTAs3sNdmPdIxtE4/cbVA
	E/79PUQlLLUZ+Vo+6kpBUSyidHT02CyM1C8V0NgZraaXyUH+SV9+oWSDcjcqiNkWx7YunEa4SA3
	fw3AabAXsHZ0UzmRoMC5FsV0/e4y1/yL4iPwN36Fl8p56trKeUKi1fDws3/8RXDe3rJ2Ad+IgEC
	1HbbsjJoytGtlwpLvT6YEPPvR7zyQsFoMgRpAl20d3zxLz6enO+QGImWSx/fhYqhME8pYwtS7fL
	mCIAr5JEYYZh3n6MNTH/9WkiEnGHMAVA63umVhMAQqh0OIFfJQ7RBP3rZCNP5CvAyR/jyMpY6sJ
	zmW7OdQQuFu/ncD/h8ElskZETl7nNBUot7IWK2kJTjtsT++L+xd1Ax41ha2GOyuc0oMrHv61l2O
	i075rRU+GqLz8Q0csTOy+5e+1lPk4/JOCV3qd6QY8EM4g5ScFQBQsCClaGOmUZ5ZVaO45OT4ZiY
	v3eLwVDY8Ho6tVmdmxzsZ61pDsS94ef24rvDF5wR/KE52lPrhBCx7kGr0eB8y9AnvjQoagxAawV
	A==
X-Received: by 2002:a5d:64c9:0:b0:4f0:42fa:8b5a with SMTP id ffacd0b85a97d-4f042fa8e31mr5416122f8f.3.1797967121392;
        Tue, 22 Dec 2026 11:18:41 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:41 -0800 (PST)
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
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v2 5/6] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Tue, 22 Dec 2026 20:17:08 +0100
Message-ID: <20261222191825.1086039-6-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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

