Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075900;
	b=OpykIlHBimCwmfO8CV7pa411ZWOU+FPGiITS+GpyE3pHSkOiCQjsTca+TqvZH4UMy5Ie
	 XTbvWwgyeud9k64Rkhz891i6jzi85QjFmyLuGeslMjQrzxQ/+lRidbSBiiMKkOO03FS2V
	 UT6mR8LJN4yiFwG9YB7zbNx3PXrULru/IKROrvL4z/7E2hM/2cj4yNtwlf5DlwX8J6fJz
	 Wgbk028NJCM7DZ9jRgTUtoR0k+Px2+YwUs3/ivRUjSuH0WMCPej7oZED43NnJBH5FGq/r
	 rzzUuxPb74bTGqVH+56JP/EwlsOt4EeFhRTv+wssWI3W26M9ZDOm200aS/1zn3TO7/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
	b=0Msz/jUm6637t9/QwvAmnagCXG6wTG+CN6IxLbskDtMh2LDMEo7fACXUqVS23zwuTgTN
	 IXf+gQXCffexFVy51GVLLRScEx089+jZg3tRt9elVNabVKBkTExdIV3kR/nGF2PA1fLsv
	 /1WZ6XePHuhD3cous37qhJewfpjl6zfSUmA7owKVlmG8prCoVfORpc+UL71BvIftUuomG
	 hSTOI3azJpbMW4P1aTba7Sth/4ttRr8rxUYSjzD6gnicX7UxO2CrFPmxWM7inNmWQSrtb
	 +uEmSMlQ2np3YQ+xq5w9Dla8eUU/UwpVrWwTNnA5KXMYNg/Rsba1tblt5mPF2195ZzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ap155CEI;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D37606A6A1
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2D37606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ap155CEI
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8654b652497so1500383a34.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075899; x=1798680699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=ap155CEIgwbEGYndkPL44fY0gBKsf/7WssELagaV/WHntz6bAhqRDdtN3T2trAECyy
         897lifV0NWLOCA9heHX8gfDruYkM28g+kOzzll/CNUUxz21KfEAh/TaewW1TB6M3PxNo
         vxK62VYFqU4+kx3hnWgaiJWCFOttfLGkyLUT6S+4oQkcFcugd4COgBk7K4tE/oRtjW2t
         R3MMaqfcbaoPZ5S6ROx+HmAlP/9xlu4+jy92jXtj2492fphhl2e9ly7wntj2uG3cFaft
         bkFavgF1RE3lQ1/Yk7zhjZgHGD9ku0+0wTNlnO2xAXAsZ0sFO6K/b66b/m9BP3ayNJNN
         /Ltw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075899; x=1798680699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=F97filH9TmLTNvsPa80x2162onKc+b6YG2kjUPDEOhYE8VplpAJZII4cyuntllynwx
         lCtUzUri/H2WoZDsy4YcYII/1UQ9IoHT88gynyvqtHSQ/87+gv1JaPWb8vIRfVXO23aX
         uTplspC9NbGT7YqvGU6UZPEgnGt6pBEcmqgHVu4xlKDFITkaZoUtU16Q6H/19EL7gY/M
         6JeNOWcxPlY/OMG13jpo4dXpAH580S6wVbOgmG/QdfxCmv70DDLlWjCCa2qZWTI1ulxe
         /hiDidNmVQeOGusCPkT0OZevMbHyCsTA7/jAw+4QfV7/55fqOEC/r6PUHtdmrt7hv4vM
         qWUg==
X-Forwarded-Encrypted: i=1; AL+hErHexiyfH0ECIuQpx2JIgsThpQ40acRJmdfx3RS1zloQ17fHfM6xGzDrxRxNf87I8RRPsJ4xvkUM4wqbOiW+@vger.kernel.org
X-Gm-Message-State: AB4q+uFuYUFEIPR6vcQrDz6lnpaIYn8DdaZCVY327W2LBy2kF7Z6W9aC
	J49zxBrYsxUasq6C5u/msFs/vhhT+58C0klF58GpcrLXPBX1SFNgNI+P
X-Gm-Gg: AZFdTZfX06RHIdQtDXQvpCWHY+8OFdFLFTgOh4Y8GWhbAMu0oxSUHBkFgIMolTWIQFg
	aJBC3U+WPOCkCoYHJolcK1wzzq1VC+37E9fL5TWUfdZMA70QmIGNl20orqhWH5yD7dd63KETO6m
	ACB7N+TyMy9r2FXfEuO8a/4tM6EtQ5Q0AGjisUUg/HiEGVFUqDJ91wY0Z6A19uO5YZG7OorMGcA
	duQWZHleC6gsdgkuFK8fw9nkU4pwvstI0kMJ15T0F3E+hiwd5dtJcP2v4BW39Mx0qTvsugSUDgI
	LT/99CRwt/bCZRqLDn/A3MLZFiNRq3BFjzxkWh+E5+4XQSqt8k2QAheiuJ8iRt2CPWmSN2oPQ7p
	W3PIImKD2sD4GQYlZUyGNRMsvlTMr+CBphaATvLsq7d1L0L2mYTh8wAKgW7XtKz6+gTMpbDNVqt
	RJjBmPRifMjfg+9QdqHnok6mh0l4B3obyKCOmriDTdV87GiVGQ8F5rRkvOfEx19iMghzYLIRDDx
	b9xW6/K99oV2z5jF5z+RAysjbmXYJ0Uxb6Lnqv2wkZCKzVvKFFNb9pueQ2mvNLds9NpyTe7Jku+
	6kHv0Qt4XQdAyK5i0HKU0x77UoYQb/9cCtyyPVndc8nlgTgw4MbHba/kruzmaiXi4rqbJMikDOS
	tokLGOEsjblnbMn6GWNZLsFI2dUszTMtbyGBNVKiv0w9Q7oomikSe/7EflDNDQXxILi/xgQW4rb
	MkVNCZV6U2y3O6
X-Received: by 2002:a05:6830:264c:b0:866:6b2d:67a9 with SMTP id 46e09a7af769-86684080f2cmr6193235a34.28.1798075898967;
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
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
Subject: [PATCH 12/12] clocksource/drivers/arm_global_timer: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:28 +0000
Message-ID: <20261224013057.3518964-26-oss.patchbox@gmail.com>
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

global_timer_of_register() disables the clock on errors but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1b40e447af8 ("clocksource: arm_global_timer: Add ARM global timer support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..18983f387ba9 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -404,7 +404,7 @@ static int __init global_timer_of_register(struct device_node *np)
 	if (!IS_ERR(gt_clk)) {
 		err = clk_prepare_enable(gt_clk);
 		if (err)
-			goto out_unmap;
+			goto out_put_clk;
 	} else {
 		pr_warn("global-timer: clk not found\n");
 		err = -EINVAL;
@@ -460,6 +460,8 @@ out_clk_nb:
 	clk_notifier_unregister(gt_clk, &gt_clk_rate_change_nb);
 out_clk:
 	clk_disable_unprepare(gt_clk);
+out_put_clk:
+	clk_put(gt_clk);
 out_unmap:
 	iounmap(gt_base);
 	WARN(err, "ARM Global timer register failed (%d)\n", err);
-- 
2.56.1

