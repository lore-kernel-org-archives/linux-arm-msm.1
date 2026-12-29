Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565964;
	b=ZndZGHnuEiLRDq8cWC1UAQZI62e2r9j5M72r91vymW0lA0C2ktMkobhFfrmk/yurlwlt
	 HLrF+Zg0OMbPjs6Lm0q1H9X46VOkRwM4VJoNE+AMIAc+uRJcTCiIaf5bpY3Gyt6ig9+Kk
	 K3n5WpAis7cig47i1LwlijjsbKfyqJg1pvWhJ/P7Nr3c9XtHL94mZse0ZIqBeOXtX1gM7
	 R5SWQWmXLYOANSOhMHrAwlUnbFFP6mvi6ycSjbyOJLwN3D/vwEMXmH5MotSvuoqKmZ9Xc
	 RX7bt016OXBoe+anhseu/ehlMIFP9PoHDz28UQa7e3ynGakhaAVjVzWUcK3YApdHSrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+wJciog6M3Um8HUz+oOgwgExQ4oPIdGs8Yi3/NhVa9A=;
	b=A3DEOrN2Gb4rPcNjZuMro2MpKXBo0HtRBUdBEp8x7IK0cOCVffO5IfvmYlLMAqXgpg0V
	 cxRFeYrG1CuqKMo5u8B1XSy/Jf2gC3RiX+zfZx+lsg8In6RQplfRvjTz5jejeamDFewDr
	 s8u2A4eRSGzbmkPqs/5LW3Hiumq851GP2hO+ylWrIPd5PsA9pq/GclpjLPul3gUSq13dz
	 YEg1c+KuVzS7UDSSck0UPOZpNymHJzRob6Ap9+ig0PK+XOJLiw7U4aWdgCFXPc/iodxCU
	 5taI5SObQ+tv1xJPjKuvL3o2L3c9ALF9+ruxf3B4SUaurZP9Jdu+NAoGM3gttgMGHbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzJ+zX39;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2BEC606A69F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 17:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2BEC606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzJ+zX39
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-95460a4e78cso776431385a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 09:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798565962; x=1799170762; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+wJciog6M3Um8HUz+oOgwgExQ4oPIdGs8Yi3/NhVa9A=;
        b=nzJ+zX39cmeu2sIuG9kHyoo390pNGyAd66jdJVLdW33VZTyD72eXNQEpJz0qvXhoKd
         qGOZm9Z3stTOPzVF+Je9jnvZNhPtSIoCT0kETF/V0/Q20AjZpmSI/T0np5DpLVh4XI2G
         5dzt89GgsWxHrTXzw37aar48CA6lDNYBvjM0w0e/siFqZgAeCChOHPwJyO7naYePHJ0M
         6a0MALqBkn2EDB+Nnlyi2GzVhzDNSPyL0rnb2dcI4xLVoRbW/I+kBgtk2XmEqhpF3e8D
         01xpOmmr4M6RgZlWiZJ+NH/At/jt0+7k8NXUKW/uueH15hKEjVWfx3MVEsjlDwztQaJr
         zwjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565962; x=1799170762;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+wJciog6M3Um8HUz+oOgwgExQ4oPIdGs8Yi3/NhVa9A=;
        b=NiUYnSX2VsbMd722C5LkB0pJSVBZdxtY8Ft5yz91h8cZIiBvsQ2xEIjlyz/kawQqhy
         2NnEASSAitcDFfpPT51Vzc+n6Cd5vKM2y8Rd+XjJfKFKB1sr6uzIDiLJOf2XDSaRDEoe
         p4aQZtRyFJbxhFbpqjf2drYKGLESw/JQmrjeCQ92IGG6FS6dwcNUFFDcueac65L5abXT
         5mWAP6/29qWdB+6bzPGlWnbmVViv2U2abqqhJhlWXHGRxJVhO+zYaTmZVGxaYBn+9VxA
         75Zsnr6lYKK8DjUJ9lb2uyeM/RkJjrjvGGLAED41Bxc5bZOChI5u8BgNmAFFgqX9A1el
         rylw==
X-Forwarded-Encrypted: i=1; AL+hErE66dY2t+qK5ARl5YXjN8qIxIJrxcpKG7BzeLHPQqWjZPKr6gLv8Q7geAWiqtehLY2NzZ9CKIdZLknQCkZa@vger.kernel.org
X-Gm-Message-State: AB4q+uEptJ/CnsIvoyITis+krSkQ8GZ/ULPmv7GTXevMf95LzndFfYsU
	W7gV7QYQ2jybPAgBODnJ78rnOnGHHyf4OU3GxvkPB2m8JAVDr3t7qCoy
X-Gm-Gg: AZFdTZfEXGXOI2oTbCB4kEfzeg9NKYwguHS9+7bbMT9hAxCFutjjAyCEcCnOxMEDpVZ
	u7Mo90qH+EQDxxx/mm7TRVqbEZzFHdEy+qTiTvghk7+uQcBmamVM3fkmyfSUuTuNuoRTQ8nbC9M
	yD0wmx046sTKi84FUW/wbN3wH0gs2qp/IH75Dxv/bslqpLc7h8iv1qfI+HD9Rfp2Sa+Ngxh2ew3
	/ss2Vt5Olc+zm7bFXOkeuuDPYl6Uc8LsWawYpqwgSV5Q2C7d2IDp+rMxR6i+//Q6lr8SjDT2pst
	+JKQyttr7utNjF/sHXQE4ZKKx+PeaPVX2EQe/Fr9T1mYv/V/tzK8jqMTeGn+42pk9PY5iH8Fo7o
	04s4jXcf9X/KJFbcVlqSNn7HOMqBW0sFIXRbOgb77N5h7MYbi55F2wZITClgo85eddOcRrH1+FC
	heZQrZi749NaJc9O2z6YeOpXc7kE57RJFUwl98KcbbJju0vxRDA9c5AmCgActZUUUdI4lJk61cb
	i5LwFzt3eaVjZqMihtLo3yikRVCtmOZ7MopqeCpJaEFNtzREphlvkz3OE8nMErIy2cGK8Gsywlk
	vKcn+hZY34WDuggkf47d4tkNdfxdeh2BJvCdB0os8yt+oaPhieTj40g=
X-Received: by 2002:a05:620a:28c8:b0:94c:ab02:5af0 with SMTP id af79cd13be357-9562be12260mr4440869285a.49.1798565961926;
        Tue, 29 Dec 2026 09:39:21 -0800 (PST)
Received: from zephyrus.home ([174.95.48.236])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm1972660585a.0.2026.12.29.09.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:39:21 -0800 (PST)
From: Jun Bo Bi <jambonmcyeah@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>,
	Joerg Roedel <joro@8bytes.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Jun Bo Bi <jambonmcyeah@gmail.com>
Subject: [PATCH] iommu/arm-smmu-qcom: Add SM8650 MDSS compatible
Date: Tue, 29 Dec 2026 12:39:03 -0500
Message-ID: <20261229173903.3088112-1-jambonmcyeah@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add the SM8650 MDSS compatible to the clients list, as it also needs an
identity domain at boot. Otherwise the scanout of the framebuffer left by
the bootloader faults as soon as the SMMU probes, and the Lenovo TB710FU
hangs.

Signed-off-by: Jun Bo Bi <jambonmcyeah@gmail.com>
---
Found and written with the help of Claude Code. Tested on a Lenovo TB710FU:
it hangs at boot without this patch.

 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc..a034863b8 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -432,6 +432,7 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
 	{ .compatible = "qcom,sm8350-mdss" },
 	{ .compatible = "qcom,sm8450-mdss" },
 	{ .compatible = "qcom,sm8550-mdss" },
+	{ .compatible = "qcom,sm8650-mdss" },
 	{ .compatible = "qcom,x1e80100-mdss" },
 	{ }
 };
-- 
2.56.1

