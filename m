Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084763;
	b=b+33whDF/TvpTXkkePCsQ5Dd8iwGE6yNu1s95VSo8ZsY8YAlMZMLXQhh/ZD9Qv3eFpcX
	 myABjCukZCCIISAeM468QpOTSpy8axz4cq+KVIljQED2ERibMtwXUMUhcVxojKvpNPe7n
	 6hOXumgpV2nEvSktFx+1pruQeSSr2OZPHiH2k75po7x2hhxEfZYS814G0nsujdIM+e5yo
	 HFRldkwusFYng5CISiqtGTwrdvBZ5KxyPZH3nCasgXDlPsuJmNAQKIor8ODCTWIIa4hPc
	 AV0/Aw1ZOKgLrP4bWcfWCaMQZ6IrqiueTbfbRHaZBEmhLkaV3SsdTO3nAFZZLq/7Img==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nuSA5UL41dzoC7gPAH3DyIZ4cCslk2yKWgu9grmaAV0=;
	b=K1qAYmVGYTAC9RA99XQ4bhl/BkvrfCgX3eI5Tnpkemvxk/sLaA9L//9MSqL/FqA7Ifr9
	 hLOwA13tW+3DeduaJsTbSzE6GyMb7t7nc31lFofOz95yaACAMxBE+6Ea9+T/0JlDKiwTi
	 NwlkdFbopLR+ohilQT8qf17/RiuO98WrXbRNsgxIaWgzAKxS38zy1RN/xRR1kCO9yPVXc
	 V0D2+ELa0XsVm6W42SAgoLP1NPVVcVSOkvyLzHFGK3L4PGWWlY+Cupi7D4/ETbEMqFtqB
	 uhzoe4I4+SMgE1if1UJt8p00ko93WkZXNzyGC9gpPRtysgybozQmr2L4l0nMOkprKFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="sgEe/BL2";
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6500A606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6500A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgEe/BL2
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbdb234b1fso745039a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798084763; x=1798689563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nuSA5UL41dzoC7gPAH3DyIZ4cCslk2yKWgu9grmaAV0=;
        b=sgEe/BL2SEUKaZ3EYn0gcGj/4uEZ5hliWGiUq3so25oVmOb9PbuU28bReKKmd74XA6
         J4bCzbi9Pwi5qJnJ5Q/tggHlil3/ubFNusbNgmEdmBaP2XKr5lMYwXpooX/PtlbtYvAf
         gZ9DF6OzKEWBPsHd8V67fUockfxvEl3ycuQPr/i20qIB+T0/DuggRPoEkf7h5HWqhrp4
         HGealdj3el1DlBuFXpbCoDd6qU0ddtE1Wo8EYEdD/S6yQhM4NxDnXorgOO03dcuWwjZ5
         z6mGk+0NfuLaKTNHXVF7g5K6BnV8t4JWw8RFhE9ztaHPKHgmLG/2nacZO+++ehQy9yC5
         8zHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084763; x=1798689563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nuSA5UL41dzoC7gPAH3DyIZ4cCslk2yKWgu9grmaAV0=;
        b=X30/WCpZYQZI4kJoopU6WZbOuXR5dIZRXQ62BBQpqVKpEmxY6c3HVZuPViXcmSLqEX
         lxaB214hCJaHko1oaCskqeOc1kjwzrPJNuWykyNrXu5QcxHhY4GR4iGCvReUklLwd2jC
         gnha21Mye7tDa8H0gL1GJ+cJ3YHVG/Jw04Eh3ay3CPFNgvtVXHDH9hLQpKKWmSshgb9X
         HMEhTQW+iRbFtgRDWHK4RQPpt8paSa/RMX+6GcjRDg4NPENv+Xhl+e/ztWLUgidqWjNU
         guMXfWd6J7vlYn3XatUHsseO6EX2rEZMNNQeqON8m+KLdspqyLCtUBcX92CPRWxBOLzG
         nPLQ==
X-Forwarded-Encrypted: i=1; AL+hErHIwg0T36nFFot2ITZCukv8dBvodcvf9wy1tBluCEyAKKArKvXsojX3RoH7M5xvH42yEXxjwOJHWGfZfuf2@vger.kernel.org
X-Gm-Message-State: AB4q+uEsujKVFjW/zxetTogHfRBLe4cxBLZANTzI8zZ2CqCvTjFgJSbM
	NuzZsbhRVYjhJsLUxxCSM3Q/Xpo9gJcTzEmb7Fx89orTbBNxbv7rjEHm
X-Gm-Gg: AZFdTZdnIZlAazJJ/YRiGh3GsW3WsfPEogTcDZBFUQgJFfNeRbS8RSfRwH9y5w66tft
	z1Wni3BV9yPgf/bQo/un9/QMBxIOg1osbzk6gni8f6+Izygxah8HBdeDhE1PvBhk5UxbeIKkcrE
	j0aLD8BYeFivMEYW4C8xIfX5BGsUquvs/JDEYpnIvKUiS4eFTP7eQPQwoGlBMJz16kFGbdf76NG
	fjfODQyW4FBwIZyrLwG5o/fRrYeZkT0bTrPh0dBkiCKPqbgWcLvikMYbiwGmGdoYJj8MGAMKk+9
	/1udMVyhAmDyNn1vTmRHAloMTzseUtmLIogKvdk4jWLQGSIiDSWldvnA7yLVx4UFQ8pKjhAp55y
	w65qc7HKt3XW8IuIJtkEfuzQmFHXI9W/48dJQarrRiKdF41wohfvwsYDC+NbrzTJnEBWacYABaE
	EHbVDQRgUFT/HL2d2Z9gErM7JF1J7jelevMzYcRDDyoe/S8dzPMprVGWCbEw0wAaLy3T3CRDMcB
	Fo/OFdgetCAU7/HNW8UdgJmsLtW1P6oK2uhWdBai4UkHGRLck6dxOEmtE1+qPkAutY1b9LNFWOC
	N79ske3z7oFr7D4cSmlCKfH96pU1ko/hdSwwjyg58PPspNCkct21+r9EXxnfZPupZGUcSd6nete
	JD/kz+TvgNjJcFa1UMDF6W0tsfoGCTkqIudRoqrzCDwO8wfMyyxAtPQ8+Yt1cuojzss1qatWQHB
	YsGdTpDuorES1T
X-Received: by 2002:a17:90b:4b89:b0:3b5:32db:12d with SMTP id 98e67ed59e1d1-3bbbb4a139dmr6561198a91.16.1798084762550;
        Wed, 23 Dec 2026 19:59:22 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f24c:77d3:9d5d:77e7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm16684990a91.2.2026.12.23.19.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:59:22 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Ho Jie Feng <hjf3108@gmail.com>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm64: dts: qcom: msm8916-ufi: Enable GPU
Date: Thu, 24 Dec 2026 11:58:51 +0800
Message-ID: <20261224035858.3782329-1-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The GPU got disabled by default because hardly anything uses it without a
display, and because the driver only bound it together with MDSS.  The
latter isn't true anymore with msm.separate_gpu_kms=1, and these sticks
can work with Mesa to run OpenCL/OpenGL.

Tested on UZ801 v3.0.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi b/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
index 5719933fa8e0..1224235ab5e3 100644
--- a/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
+++ b/arch/arm64/boot/dts/qcom/msm8916-ufi.dtsi
@@ -83,6 +83,10 @@ &gcc {
 	clocks = <&xo_board>, <&sleep_clk>, <0>, <0>, <0>, <0>, <0>;
 };
 
+&gpu {
+	status = "okay";
+};
+
 &mba_mem {
 	status = "okay";
 };

base-commit: 457855803966543b2fa0d6407e87df50820ec572
-- 
2.53.0

