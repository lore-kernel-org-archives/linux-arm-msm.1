Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540147;
	b=d/SUfCrCMUg21YvzFGsGO1WTBV7hf50OxiZAWrNljXddsBSwa4LCUj1BsMUZIWI7DHj0
	 JBmMoDf3HAZnzEmTxY3IKmTJUV2vt8BR/E2kQkMhemUZE+66kpp8Yfahobiex8Tn3fyxU
	 Q/iZtl7AvWfuwk5X4m84wQjfWSmC/eeA/34t4E08m0brlGBjuR8osGrIuWMWsH/2NHxK+
	 NEhnIwqQMlMpjhVal6LB2fhujWJUyKs9ZQ8c/QSEkajrbJVXVBMa7hSxLpc2IMOqHfwGo
	 pAc6hp6DC7KRZs45PvkEc91YWRbQkktds+QRzcDzdOgjDqbRtwJZcTOTjL5Y3j2AhzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
	b=l0Nl1bIfiyv+8zUqWlNOPu6X7cYjT95vKVyUPHVGN4DAdTjmIVRKxyyYBIuYieUZpiiF
	 kMh34lgr39ZCKnoMZCpk5ID2XYYnM0vDTgdq+DYaqVOj2suG/Z0aWYeeK+vB7PfBI/k8N
	 z6jt7SW5EDzfAB0+FhrIU26d1aU2UXTYL/CbANLM349aK/Ee7KKfaMJpv92UhhzYP1Xs7
	 3kdA7j58pFm9ih3Kj5JzadlBYL8OSFpL09/zkArRyFzBfpKU3zZl5tcIZjM5fHBR5ifNx
	 UAQXBsJYbI3w5MEYymTc85E6wmvHS3zUaM4TUwCWsSkvwAEwkYak6/NnpLyjRcUG8rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IO2lLCXF;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585D8606A33E
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 20:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 585D8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IO2lLCXF
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94960131b30so113305085a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:42:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540146; x=1798144946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
        b=IO2lLCXFabn7h8JkAugcNeXExDLg9IUlbohCVTQZwU46zzpj2rVc6z50hcVwX8mzsL
         28rcOamvhwi5BU3yG27oaR98lbpVNSpvGJDQ+Z7pYNvRu+1dXRbw6DpeIGsT8Nxz11JD
         62yUUMOd07JhEIQpFbhxho3BlIXsWIfXr6cheqt9YTq+4IMdYIQ6eaTeoBC6WrDAzPTy
         G1MLUW1SYE/kXt+uXIV9NYcbbFXEyZoGVTHUbq/pzE2TIvNQdmCRv7ke5HPv8Czzfzhi
         Q9bieZcerH3uavgTTzdz+Ujg++/1EgjOcf6sBB5QPfbsVFXsk2VbkK0XrWh4/rIvPiG0
         Vz5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540146; x=1798144946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BGPGqOs1zzn0+2uuLooARem1r9tIv3v16Sgk4EZRVWs=;
        b=DwA6QyEHWWlwbUvpBT3JOmSLcMxv/QpjVCTNZvLkRhGLcJmWJ9fPhkFHdMBkWO8qB+
         1cAct/GcSkRPz1n4F+JH0Tmzicc0U/F12xkbkKRKZMfgOoEK4KRFBV/PbCXtkt6dJAKZ
         wxUHn9WQpcATvRitnr4hGBrfLRCFVPgJXwqBFYd9N+InN78EqH2Vapghk32/LYEHOctV
         jW1NZy2uRfefFTooL7/2+WNkO75KDpTs3yAGAlPRZnsJZJzAn8ENtsLgvTNnF+ms43BU
         4Z+lPL1ZZPYQy9mj6BwCUj+YpwU/EO56tObtmi61BAlX6kxbR4a61+anDOmA+Ib52Za1
         2UHQ==
X-Forwarded-Encrypted: i=1; AL+hErG5vqjBcTVxSfO10Hb47C6Zn1OmphH00AxILfkgbiIH/7zO5m1hWpb5UEv9bT5KEmN3XKeLteqtvr+JwW1T@vger.kernel.org
X-Gm-Message-State: AB4q+uFEqq25/7miIkdPrjoKsDo9hOPxNGNojrCaNJp82ccHkLrnySB/
	dBoCRSYW6mAg9aGH2krUhyc0FhDWvnyDHqwLDgbdrsKd4Od0M2V4TEh4
X-Gm-Gg: AZFdTZdL9L8kTsmK9DcU8Ry8Sk5qIGUTC3dtE4czYZaOyzfQ56XlEf30ZY2GL2urL47
	vu5mc4X2vsjQWYaUsRiu7OaZc+MSEdzAUZJjw/HJgU7yHELayya1pZS5fISCoX+clgRkHMDrhcg
	nbSc/MGrhLKDMP8LOPRPeGuWL764Yvqi0aVwyqaojKGfmAuVeFF2C8Y9lw/F9XarNW8SnIT673b
	7szZQOQQ3NkZWRGzYxa3jfVw2xT5ZM37OBR/5Bq0euO2Tduwp3JidPexBiNXi9GmbgqXBA7dZKW
	l5pp/1BvXgoKmZA5DC4eD9mlT1NFC4q53rFT2IbuZm4dTgfHmrV/OMI8fZvvWtp7UmBlJPCglSG
	7RUYbBz6BTHUxO2CUelu7oHInVw6V5XZ9F2gCFMdNrOdzqN/n+hoKmRhRygF363O7IA/PmK5Pdv
	BcaIp+cOKvmE4bnWPUlJjr1CHC2etGsCmq7l4bEcV7U1vS+V7OxG1y2Dm8g9gEyQdIhoV0W7GXd
	wDLv5pph/j5j4+W/11dd8ICiyR4a3xbyrlXJH9s2IdNxv+IBwSRrrs0a6MbxnmCgV6f8KumfFi7
	h3lUH+toShYQTanEkvCKFHpYPJ1tw5WPqHJ4F82YQ6pxUBaBc9W62UTPp/xCQkJF3CbYu6BroeE
	7C9pSvDFg9u0HhgMyppigTKtArZZnBL6i+npp1AK4aahrnD7WOuN32b74Vjn1CZ+DO3QhFx5rH7
	ZNH5aNy8eM2Y3gZoC2a5rpRKDnloObdiJBBY/s+fMZ61Bq8BXMSxjUI8JE4cABLtqgLIzZGHobh
	QsGhnTCG0A8AOsheqtxEiYb+tpDCu9+z0N10qKZNwolzX2pKxSKK30rU26XtFETMFPoRPGt8Buk
	MhDsCvGaJZ0=
X-Received: by 2002:a05:620a:6589:b0:94b:8a9:7aba with SMTP id af79cd13be357-94f1162180cmr367279185a.33.1797540146191;
        Thu, 17 Dec 2026 12:42:26 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5051:1300:ccc9:a930:d3d0:1d4])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d82361c3csm448055785a.39.2026.12.17.12.42.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 12:42:25 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Herman van Hazendonk <github.com@herrie.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] pmdomain: core: Add devm_pm_genpd_init()
Date: Thu, 17 Dec 2026 15:42:22 -0500
Message-ID: <20261217204223.54227-2-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217204223.54227-1-jesse.casco@gmail.com>
References: <20261217204223.54227-1-jesse.casco@gmail.com>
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

Drivers that register several PM domains have to call pm_genpd_remove() on
each of them when probe fails, and again on unbind. Add a resource-managed
variant of pm_genpd_init() to take care of both.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
---
 drivers/pmdomain/core.c   | 31 +++++++++++++++++++++++++++++++
 include/linux/pm_domain.h |  9 +++++++++
 2 files changed, 40 insertions(+)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 467d6e6e3..5a0d168f8 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2660,6 +2660,37 @@ int pm_genpd_remove(struct generic_pm_domain *genpd)
 }
 EXPORT_SYMBOL_GPL(pm_genpd_remove);
 
+static void devm_pm_genpd_remove(void *genpd)
+{
+	pm_genpd_remove(genpd);
+}
+
+/**
+ * devm_pm_genpd_init - Resource-managed pm_genpd_init()
+ * @dev: Device that owns the PM domain.
+ * @genpd: PM domain object to initialize.
+ * @gov: PM domain governor to associate with the domain (may be NULL).
+ * @is_off: Initial value of the domain's power_is_off field.
+ *
+ * The PM domain is removed with pm_genpd_remove() when @dev is unbound from
+ * its driver. By then the associated provider must have been removed, and the
+ * PM domain must have no subdomains and no devices attached.
+ *
+ * Returns 0 on successful initialization, else a negative error code.
+ */
+int devm_pm_genpd_init(struct device *dev, struct generic_pm_domain *genpd,
+		       struct dev_power_governor *gov, bool is_off)
+{
+	int ret;
+
+	ret = pm_genpd_init(genpd, gov, is_off);
+	if (ret)
+		return ret;
+
+	return devm_add_action_or_reset(dev, devm_pm_genpd_remove, genpd);
+}
+EXPORT_SYMBOL_GPL(devm_pm_genpd_init);
+
 #ifdef CONFIG_PM_GENERIC_DOMAINS_OF
 
 /*
diff --git a/include/linux/pm_domain.h b/include/linux/pm_domain.h
index 0f2a9bf48..8e9f065b1 100644
--- a/include/linux/pm_domain.h
+++ b/include/linux/pm_domain.h
@@ -326,6 +326,8 @@ int pm_genpd_remove_subdomain(struct generic_pm_domain *genpd,
 int pm_genpd_init(struct generic_pm_domain *genpd,
 		  struct dev_power_governor *gov, bool is_off);
 int pm_genpd_remove(struct generic_pm_domain *genpd);
+int devm_pm_genpd_init(struct device *dev, struct generic_pm_domain *genpd,
+		       struct dev_power_governor *gov, bool is_off);
 void pm_genpd_inc_rejected(struct generic_pm_domain *genpd,
 			   unsigned int state_idx);
 struct device *dev_to_genpd_dev(struct device *dev);
@@ -379,6 +381,13 @@ static inline int pm_genpd_remove(struct generic_pm_domain *genpd)
 {
 	return -EOPNOTSUPP;
 }
+static inline int devm_pm_genpd_init(struct device *dev,
+				     struct generic_pm_domain *genpd,
+				     struct dev_power_governor *gov,
+				     bool is_off)
+{
+	return -EOPNOTSUPP;
+}
 
 static inline void pm_genpd_inc_rejected(struct generic_pm_domain *genpd,
 					 unsigned int state_idx)
-- 
2.56.0

