Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277708;
	b=H4GMmcKXNqu/FlVn7xkJgWkkjrAohyFB7TL4JGr+JVC4rchbxhgQQ9/WUsP0PotoR4OZ
	 X9LGAe6qZA/VcvFTsLUHew+mkRVUfTZCaWH2deSzI5e/TuRbGzZhYmPpRvuqeXpgHfgbL
	 lWUAnDyAvE4jJ73Grkfpzl8j1ssW0vPcVA5HofmTanEQuysm9uyR+avD/Pt9Hkw7iqqHm
	 L0fUHMd6r3Lt4tZfqYx5VjGREv+lsW1fGx25SnmXjyw5BGTbVmJXFK8KSkM4j1KJaXXJ/
	 vsPuuz+zITURNbFxEN47p5m88BxhwHfOuULCnX/41fBJj7yHVSxrapRFBTtbDBEPsfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
	b=KgtjIOwv8popSDStCkfGpcwmfdvFRGWsMgAwp2d3vfcGt9BRe7mNdS55Xd47HPAb4WT2
	 nUdtY7Y2zs06QAmlsWqS/dNly+LbNAuy4Pi03/82mj1s5FdJK6xTCFRZ3x3vzv6VIIV+b
	 vXAqfWHcUvUHZnUzDKLHrwy/3ASVVz5YiVH8B4X0GlMbdcJUWgms3FYcbD7F/Zfa6I9Vo
	 OKeLn1+8Exx4HL/VLysVdHGh7gHNGrbBQEr4xHBIWfC9odhhV+ZkaUPrjLa9YgZXkC3Im
	 p+HskVlkOarEs5BbSxvGjZbTYqo4NmVHwyuT4g+PU6oOxbRtugGPT3NjasSXJRy3L/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g004+WcS;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C2A606A32A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 09:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C2A606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=g004+WcS
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6cf0c1da5adso4504357a12.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 01:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1798277706; x=1798882506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
        b=g004+WcSeaYfHrHNvWnuFB3lXIdQhHhFVzVOc1srlTzbBH2Zb4RFuPfjCfIleXXoOu
         VJZltjaX0W6GdqhymL14l5HMXkSG+VpsukmFtxP64s/oGFA8fMb+yRhk7JQEnlF6jCwo
         5mHsdej4kv38JheRu8+DKWtkUfSLGDI4Uf0U5XsRSD4nlQok7o+U+vr/c12JaveSxEDQ
         XeLqeP8su0TKdEQqFPCKdOH1Ka4D9SlzPQw1yNI093GAEzyV/c+Oynh4zBRp12mkgY9q
         EkRwElV+Ou90+QGed5BBv+3yj2rO/9hi7iFWxTI7HAMT2LdLYBonH4FMRRAnSn1/O/in
         xmgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277706; x=1798882506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wVLLYMo7N9IaM8V7Axhh8DrZLVL5HU9jO39OUrkFHFY=;
        b=jMWsbmwWxE4uKWQ7VWlV1FVvGo4+49VdqBrudFsGd9JZr7EMqKBKU7bcDzYCcntrf0
         fmwMaqo4MHavN1sbyup03+kQxapAMDHyh6Y91d87Nz9oBdqd1CGcLSgnF0T3B9ZO4XVw
         ujDQ1Zq/HWkf9KqTOg4ekfpjxwcHklrln5TO9/+Js6nPy+ZOb5Hd6Q97VRtXMh0O95lk
         cHXTUdi4kP+/6ciH2+mbjYmr4SyOrUQg1tZ/NriHH09T6WtcI2+OsojD13OvaGNPz5gi
         hNMM0x+vBYds/qHsHC5b/C9cxZhVRzxeoRdk9w9imU0/InpoyVimTmNff8GQxKJ620Lo
         nRSA==
X-Forwarded-Encrypted: i=1; AL+hErFRNH7UFr3OUQDwLMJgpImKIs0O/5QjJJMI2lV9xruWl60saPDKP6d+LBhj5v/e8c3J1SoO3jWLYvSi2fud@vger.kernel.org
X-Gm-Message-State: AB4q+uHmGiHjrmbE+wBi9a2LDh9YP4IbqDavGY9vGbz7D4JaOIDhkwhJ
	5yr5tkd1SN6DpHZlX5/fUDVdcxCS89Iu7RvKdd/G9772JvTuBbFn37Ii0TL2MBUOu20=
X-Gm-Gg: AZFdTZfpT2P10VEoQUYZPH1H9xBoSotS4yMATRj5fnuU9VXSfOBk/hXFWXEkiTznHqJ
	n+MmDQxNjQApor5l1zhTnEkIG9M5aZ6EDSAE7m+G+fx31pzxE/XmK6z/6E+rhD0Hh49P3onXWhS
	YSZQiGVhIP7xHTc9IxgPa4TrFJ2wGw5P5xEGocAd7s+488DHVBi4lKM3OL2VnImwiWNtI5f8Ppj
	ca1RdHefIlUb6UZgJ1RFxNlZshchEPQdp06q8+Tt9Q3/O31FgmGWO2wLdWk5xSjwFRyG+5ousKj
	Bek1k3l5QKafc/8ctL3WrlUpqWbgSkdakIDLfU1LcqKyVV7e+9vQWW+i+lxRgTR5Mf+zCU6QOhK
	dIg+RB2SELeWPB1QeiKG5T0qWllWluuPVithjWuRLD3RwHGZ36HcS3ZUPt8DgK+8semaeFOFfPT
	R+p8aW57SCujdQc0WIVAgG0D8HfJMJzrbGW86pjd45oavSZwF2cAKsAn+aOODwBksqXmtwxDX2H
	igWjpQ900r+p9hc4F/lM1/Z7/EU9WdaHaVARn+wN0LefY/3lI3J6uTNKGqJdMAev6ar3WYBPrtD
	9YQlP9etBrNWGC0IwKdprF7AgHpzGMyxFNPDnQMPWk2F2g==
X-Received: by 2002:a05:6402:2b91:b0:6d1:8dc1:740d with SMTP id 4fb4d7f45d1cf-6d2ff7d41eemr6511201a12.18.1798277706175;
        Sat, 26 Dec 2026 01:35:06 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d0b9893065sm5050568a12.34.2026.12.26.01.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:35:05 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: amitk@kernel.org,
	thara.gopinath@gmail.com,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	abelvesa@kernel.org,
	majidhhdri@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] dt-bindings: thermal: qcom-tsens: add qcom,sm6125-tsens
Date: Sat, 26 Dec 2026 12:34:58 +0300
Message-ID: <20261226093459.3957913-2-admin@mswin.me>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226093459.3957913-1-admin@mswin.me>
References: <20261226093459.3957913-1-admin@mswin.me>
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

SM6125 has a TSENS v2 block with 16 sensors. Its register and interrupt
layout is identical to SM6115's, and it needs no calibration cells
because v2 self-calibrates, so it is generic apart from the SoC-specific
compatible.

Document it in the v2 list, bound by the qcom,tsens-v2 fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Roman Linev <admin@mswin.me>
---
v3: Rebased the same compatible addition. No change since v1.

An OpenAI coding assistant recovered the posted patch, rebased it
and ran the host checks.

 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index 3b440f395fe8..2436e51d7e20 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -81,6 +81,7 @@ properties:
               - qcom,sdm845-tsens
               - qcom,shikra-tsens
               - qcom,sm6115-tsens
+              - qcom,sm6125-tsens
               - qcom,sm6350-tsens
               - qcom,sm6375-tsens
               - qcom,sm8150-tsens
