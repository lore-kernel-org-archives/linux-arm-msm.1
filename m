Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075890;
	b=tjMDN9pwriU5LX3iGp4FYZe8ofBiUx1UIPpWQouOOIVmt4UfHMiE0V8xaEwAvllGZMab
	 6ZoeghpI+Pe/AujsjFHTQbHDXj6e9xtyPzg8Jk0YIrwSSwXXdc3cTdRJKIAxa7o8+sTsJ
	 4OTdTIqllO6J5B47v9zvfpTvJUnNliu18Wm+RYzoJvdDPM69Qzc+v/LsRmkda0Rh/kUM1
	 TL7nYGisG8iBV4DeuEssDpZxQdFJAGd/slCRRvMPXGnItrwxhOvkuWIenKqFIcuCRiSnM
	 Pt6WMK2bdGuUGGK0mCAZy9A00syGDuKKWSL6pnO3X5gb4nJHOGQLwVzK1XM7oErSUnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
	b=iDuHapEf2xYC60qNGKuH6cNbs0vSqVNRVA9a8J22FI05GJUpVl2sd/gifr5VaNkxZFCq
	 46HnRCnkcs48MGJbsJSWqXnzaLu6AgBmKzDjM5BirdENbEwsAMdTprlYgfChpWKF692CV
	 D/pymCyriakO4wLNqQM5kjyabN5pxHAfCtT/SqNeIE435CiX8VZ9TlgbKZtGMLnxyCJdx
	 w8dS2v3UqrxkaXy3zT1ZxIQqght6QjyilZO/yur9fVihqHndnL+oS/kLJ6JdS5tOnPQ7n
	 AVpx76cDhvP1N+ts8rKtessVyM/n0/1n03esJ8uTnXWZl78N8pcveqIG7lkGRZPx2mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2Pn54Rh;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F2B606A68E
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F2B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2Pn54Rh
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86662cef137so1217425a34.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075889; x=1798680689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=a2Pn54RhB+xehiFcjRxU+CMzO3O2v/Qp6PTCyNYemjZgUFFzL3gdije8UX4YP74tYO
         7ewyHHmLodacpBUeP2mz8pofhyOkTbxqPsHRS/293hiYRtPpZKAOSXv1XmTdAQGF9Lss
         chsiXhs5hJVTFjShJcMO1DYpN9BamdlTSVQ2k1R+g6EvBZWoLToWatlSOeVTTUAfaN3x
         YNagwgRQ0qlRZO+uFYqiXZbQiDm7ScTKZnVL5o8z5u5DsdymJsA4oiEr/gLZmOc9PKrH
         vrp0wWerO6D3Z7QRXU4rdGQ6AXbkrPsfx36YP3mQbkKHav/iwqPPE593XOBIFFcHpbu3
         pMRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075889; x=1798680689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=hZF7axsaw0A/xvGMj5q1Xs6XayS+IukKPFVrwpZGj2xJO/YIUt265jGrSfSRqGcNTb
         vYi4dR5Q5xS9JKMKzcJOG1iHlO28My9bhvlLG7qJd4IS6JTUV/DeXYZw3pN6ZV/6rVVa
         ge4l/eSnTt2Y4Uq2h2Pi1Peq4zfUOyrtlBdQ+u1ouzCCyncFhEazyT3juhBWcfXwKtEP
         paaeZ5XAEJlAluP1Uv9gxZ211veDIZdmBQOamD+EDxx22BPt8MwNGfgDxn8ytlw9E90k
         UGbUjT+hLstY2UqYTNDEPHehcqe9o/7VKP2T84T2fTzIbhZRSPL9rWEKpiyYuZUmhZur
         9gUg==
X-Forwarded-Encrypted: i=1; AL+hErEBLhrgjCuH2Tl89QaEfUJClwIZ5F9SH9cgmzt1/Ml9UUbWruJ81+91uycKqx8KwPoG1iEEJuva2EOdInKS@vger.kernel.org
X-Gm-Message-State: AB4q+uHG7AIrd3plBtX2g0QLs6GmmrXpI5i/pyhEBAkbyNnYQsB33IGd
	bDWaD93UFB7jwRSvjqkwZIVsUAduUx4Xy9Fir8gmlXDs8anaC18LnVMJ
X-Gm-Gg: AZFdTZcKIJ2+amIQJpCnSKuVGKENAF6+ij8pl3q3jQCr5PoHsVBw0cXleu25pnXnmaW
	kGLy/+1pNepJovb4laYVhVUEmcS0aropR8FaY3VTOEeJ9BNWaNqWPcsb5IO09Gqd+9vVNsLwAlL
	qBzmFF5eizqrLVKhon08GK9l7UzkGTsbKhpcpL4fAMq/bsbz3sUo1u56uTx0+7Ky+DGQ6nqDOnK
	WdHZkbMWdjiuboEVSKNnIOtgMZQE9BxsnkGKPbEc179t4lrqe7ASnaq4s92ws7aDxUTCC1eJ65h
	XWRv27i8EgFE//ioYnlFCamnofDzxTa3XIDlXpwvy2YF/NmwrvkajW4t22dz+coMLAu+cYg26rj
	G1z3qNd6fSUh2mhlykvs/x5I6k8yBsAGOvSw7A13FsAFGzIrvD7j+mmE/lkSpi3cDFC7oYf3afN
	LYeI/kzTqm8qWN6nb0kMyr7RGivWDfuI9e/1FQ1VnEyPypYy8kutRAzZAcQFOCvYEOZTMHlc+Mk
	OKmS0LCm4Wza7gK2mh3wTYGbiFhzBndew+m5v7qBpp441/f11SGYEh9WSkDjd0/0MWVMKCHl6nq
	6WCp0xIBUjadto3+zlRIVAC68neAKdOYZxfvm9P5UlC3CsqlnklcighYypXencdRbn9gNmHj/BH
	+k3N0R8RUB2eme5R4BNFclBUGjxmP3LSCIT5tU8Q/ljtjKcpPz/hLfNk0RlB3Y+HtOI9R5+Fbzg
	d5ILE2iktGSer8sRdvm+pEV+ONACPZXVus7g==
X-Received: by 2002:a05:6830:6414:b0:862:a48e:24d7 with SMTP id 46e09a7af769-8668408ee70mr6272644a34.23.1798075889435;
        Wed, 23 Dec 2026 17:31:29 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:28 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 07/12] clocksource/drivers/qcom: Unmap the event registers on errors as well
Date: Thu, 24 Dec 2026 01:30:23 +0000
Message-ID: <20261224013057.3518964-21-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

msm_dt_timer_init() maps the registers twice, for the event timer and for
the source. Commit ca140a0dc0a1 ("clocksource/drivers/qcom: Add missing
iounmap() on errors in msm_dt_timer_init()") unmaps the second mapping on
errors. The first one is still leaked.

Unmap it on every error before msm_timer_init(), which starts to use it.

Fixes: 6e3321631ac2 ("ARM: msm: Add DT support to msm_timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-qcom.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-qcom.c b/drivers/clocksource/timer-qcom.c
index ddb1debe6a6b..8154f8491310 100644
--- a/drivers/clocksource/timer-qcom.c
+++ b/drivers/clocksource/timer-qcom.c
@@ -212,7 +212,8 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	irq = irq_of_parse_and_map(np, 1);
 	if (irq <= 0) {
 		pr_err("Can't get irq\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	/* We use CPU0's DGT for the clocksource */
@@ -222,19 +223,21 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	ret = of_address_to_resource(np, 0, &res);
 	if (ret) {
 		pr_err("Failed to parse DGT resource\n");
-		return ret;
+		goto err_unmap;
 	}
 
 	cpu0_base = ioremap(res.start + percpu_offset, resource_size(&res));
 	if (!cpu0_base) {
 		pr_err("Failed to map source base\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	if (of_property_read_u32(np, "clock-frequency", &freq)) {
 		iounmap(cpu0_base);
 		pr_err("Unknown frequency\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	event_base = base + 0x4;
@@ -248,6 +251,10 @@ static int __init msm_dt_timer_init(struct device_node *np)
 		iounmap(cpu0_base);
 
 	return ret;
+
+err_unmap:
+	iounmap(base);
+	return ret;
 }
 TIMER_OF_DECLARE(kpss_timer, "qcom,kpss-timer", msm_dt_timer_init);
 TIMER_OF_DECLARE(scss_timer, "qcom,scss-timer", msm_dt_timer_init);
-- 
2.56.1

