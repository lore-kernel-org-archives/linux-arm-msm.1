Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639474;
	b=QIcW/FJkLcCNf84gmzEm5uN5d76dCLzi0MRvo2/Gt6Sy3Z+CWckEthVn+zMKkdYFOCVn
	 hh4rA7ls0VxTiDDTWJ5K040auPlkI8S4L3vHUS3nd37Zd5Vw+wqbb26JXW0eBSCheSYP+
	 ux6oOUkV4T7QvWm8wq1yU5SXWiK7OKsuOmcZNeoRqTYSRz8esJxIrFyt1QqXiOlDMk1Au
	 M67q53IpALowe+cA9IA5+KxUXPPd8Ep4jzOwvuw3PfQlru0IrwtcqsNZF242e+96T3rnt
	 Nca7sF6EGeN5zvD/QigA36F2z5xCXW5yIIkSVL3/7zdJ3ZlWE6umvG/GUac+OfdSc1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
	b=QwMwDRQotHeEDhD2W/mtjqLgaQ1nZxv7arouQQg6zZiDl459yhAiSs2tH0j/duKS43x4
	 yPLSdJm4WYuDVcqbd4WVMna4znirC512OfquBWw9G3hTKlt44IIc8dqkmJYDZHcilcYHv
	 RYa3ED3MrGNIrPrSVhoF18NUlogNyqBAmCHckDXe6M8CqLXz68fb/NNhkS2b80THoka2J
	 6cooVNb25tq5UG26h72Otb9MnOJuRBeNJbpQ/V0tjrKOcutTOwj46ObaL45+i8u8Y2O/Q
	 vZtDCm7EhpvH2LffXr4muo6cdBWurrRMn59uuMFYAwRfF4++qQ3jjpCj9TG+jiJeCOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJUAD6d5;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C45A3606A682
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 14:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C45A3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJUAD6d5
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so66873875e9.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639472; x=1799244272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
        b=GJUAD6d5d4hJJhg+LCugEjCRHLV6eJnb/8FympYGifSFrk0o4hDF7ZJa7kPNzkK/me
         DRC4rI5Dc0IOQhoGhbAgC2AF43p/9WlLwjzvFbfF+ynZwtldpTRZYSK9Sqj2mu/oAdIi
         45f74oP5H7p+L4j2GrZa2LYuamlAjXLcZhGrH7YfNuZGtxK02RSsmnPEkzh/SmCblGbV
         iOgo7JeseIZdJDn2QhWm85PM+nmz7evit/47t/8Ds4Hwvb2svdI3TY0qA7m7B0cMRYZV
         ZHTnFga6yAsLNYvg+5IujYnnhBFahp5/Q2MRT6DldUUXg0gRsrybzyPUkro3GNyqG0TQ
         fgvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639472; x=1799244272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
        b=neIz45fEmWfgT58KxN24dPwmxih3iXa5UPNQ3wkwjVW1ewk6gIPfBxJrWi6KUpGouO
         R7zlin6xKawDkEfRG+vyQqYE/YSz7s3hy723/iNY/uiC/430wkEqv8bZDZuGwcHsXei7
         N2CsutI8IHcyhgn3n+X4fs0jf343TjBqMvxcPHW+H+W8hk9KUkncjUllLyt7P1/ooLTC
         JiOl1Gb8QJqYCWCgXqZ9wolOXVjgNozhVo3b+PRddt+HaEBK81J/Q5zM0Z2G4pCyePIY
         lzWA7KuuzQcjlbswifTQn21hVTeH5Flk33uG55xMGdQ63rDD2OLNcgbOTcc9VVq4TY4Q
         Ckdg==
X-Forwarded-Encrypted: i=1; AL+hErGBt9O/mNxLbz86ZJVPZBPyNfhCATHyamCxd82nyLWhU+HdkxOQYhr3yaCWFJgejYBTSLgzCOwLFS86KmOB@vger.kernel.org
X-Gm-Message-State: AB4q+uEScbeO3vL9mUtATidpE+8zXRg1/rFHuhh6OMF0fVtNdqrcDg23
	cQRq+ZP94dfpnunWJIqHIlDu/cu3H5quZzQ0PHBMim9s5u3ZXOdUE4eT
X-Gm-Gg: AZFdTZcTi9Ssz5ZCO3mj1YFeINQCWq3uo+XjIObofXD2YcjIj7imikJzyl2qVqozvZm
	15RvM5HMNFiazg3V3i3qDwMunNgO5tjr86JfJQYHekZXy2JCvv/tf9SzDh9i1pmcP9qlCMWPgE7
	8xAtwnW2slJxtGY1AP4QN9xqLKNHyMqWGS/viIDneHIjgmTfiZjw/8jZCORZEtCcZEaCFBZtcdV
	O8TFBwLT1Xmc3e6u9v/QFs7bI6N6B6v8WjJXLwBPWbPg4xIkG+kSkuyjaqFqSieDgcyvughlIBp
	axFRBJYjeIveGzm2bvZSghPHxSKOTipfvhE/PFACQCm2TPKf9q82ag/F/08hN7jfKker88YXqFG
	dX+vIzd51eua9G8KSYAqZutUO6oAwTHTN2J4YnCujY2OmLlY/Ksj5DzVa9FzpkT4qiUGkFg3I4P
	i6krB9iZ4RrJzwfSwMQ1mocA/JUSgofCQioVwirJ9biUTVl0h7gGaFQdy2wU1WAuPv65dXh6lQP
	rprs7quY126ddJLeVLuSpFH3rA9v4damZa7dRyCN21E78/stMQlaCkveeOQsOiHKYUjeL9r+gh+
	Azo01npPDXNeQaQsdWR41VRzBryaKKOvCImo4AAqzg==
X-Received: by 2002:a05:600c:a47:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdcf8a1f4cmr428461395e9.17.1798639471971;
        Wed, 30 Dec 2026 06:04:31 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:31 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 2/3] media: i2c: ov13b10: add OF match support
Date: Wed, 30 Dec 2026 14:04:06 +0000
Message-ID: <20261230140407.72041-3-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230140407.72041-1-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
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

Add an OF match table to allow probing the OV13B10 sensor driver

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 drivers/media/i2c/ov13b10.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/i2c/ov13b10.c b/drivers/media/i2c/ov13b10.c
index 4910f0f77..d80dc965d 100644
--- a/drivers/media/i2c/ov13b10.c
+++ b/drivers/media/i2c/ov13b10.c
@@ -1706,11 +1706,20 @@ static const struct acpi_device_id ov13b10_acpi_ids[] = {
 MODULE_DEVICE_TABLE(acpi, ov13b10_acpi_ids);
 #endif
 
+#ifdef CONFIG_OF
+static const struct of_device_id ov13b10_of_match[] = {
+	{ .compatible  = "ovti,ov13b10" },
+	{ /* sentinel */}
+};
+MODULE_DEVICE_TABLE(of, ov13b10_of_match);
+#endif
+
 static struct i2c_driver ov13b10_i2c_driver = {
 	.driver = {
 		.name = "ov13b10",
 		.pm = pm_ptr(&ov13b10_pm_ops),
 		.acpi_match_table = ACPI_PTR(ov13b10_acpi_ids),
+		.of_match_table = of_match_ptr(ov13b10_of_match),
 	},
 	.probe = ov13b10_probe,
 	.remove = ov13b10_remove,
-- 
2.98.0

