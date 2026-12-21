Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851730;
	b=SZZYFA6jn6S38/Mb9Rb5s8XsXaZuIZ5HjwyjuFysXBqijlNKcMb9rKwSCT6TYEqyp5up
	 KNy9pjhc3Xyl1RVrOxpjYwJ9zg1eY1hkmR0pdCdMMR33B47ll79aQV5aberkncbSqBECA
	 iIsmNwL7yrh1/gJ+nkWkhYX53omsfhcI0AomuxuzmVYgj9VHFjLM4zCPGf7mrql3mQSJR
	 z3IK1C6DUzgrNJ/nydn1qtaKm/+7C3w6921N831nquWdWlr87LGfd2/7Z3ddOE7Wd+PDl
	 uOP5xUBo3F15biKU1WgDXXHpikpMdshn8/zPv3BnwUbVi0763b+XTK1F+AYpEmA4+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hLCTOXjtqnI7uReD4VxcvYEJ6zdxmcklKSwxf/jds+Y=;
	b=yE1Jqvoym1NyFtDTTFTsB/onjCVwO66WKDnu3ElpbxBDLs4nWxtLIxSM0CS7z5vD12Eo
	 LFhdfKl6EePSt5MJwEiVMlPjt4/IgoSUGSAOL+hyccEy4KShPNGmznhaeeB3ijdSCAzue
	 m54dixSSEJYle1PX56PeG+xsf4O35ubYNcxEUD6yuUg97TYYiqOqLKJyWS9en8QY6GDZ5
	 j6GmCeWiGv+R0WVDDyQ5d4H0lTGxnjyqCGl6W4nwbkyUU3dJuEuLRA49RXYEmquK6nMYf
	 0S0ozd7zlcikwO1AfhecIfPwH0V8Ar4hS0YiBuS7dY4ufz7LC70gg9I41T7P7sFPnoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZXgMDp5K;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1788D606A332
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 11:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1788D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZXgMDp5K
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so2896511f8f.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 03:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797851728; x=1798456528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hLCTOXjtqnI7uReD4VxcvYEJ6zdxmcklKSwxf/jds+Y=;
        b=ZXgMDp5KO5QMxgLtogzTZozKKI6dFkM9U7okoozQMN5EZTVdWzQBZvoNjcNuFgT14t
         rxxBkd5TUB9pwkMKPeswKsfiLSeHpA/sUFW792pY/NZf7gRbVeNvO2odqcwG5kufp2i5
         CZp8hsBa2i88s0rjFxjIEad8oTTTI6JIpPUhX+RuF4wX0VGG/Q3K2J8SDexD54UUCaHM
         Aq5RPce/NWEIC9hTCbFh6EuklDflIokNFt6myp2WFGHVbMEoRFQou8OHuGXrmjvacJks
         GZHC1SefvGeb/xdTQEEw+Dn3yxOpWx8xkB78sWqBt6algiU2s44D0Sl9/psaaOpaHpIA
         jSGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851728; x=1798456528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hLCTOXjtqnI7uReD4VxcvYEJ6zdxmcklKSwxf/jds+Y=;
        b=kUZ5Mt8WBuxet5n7bWb7WWJMIPjj0jG3rEDo/HU5EwGGi3A7ZMPSL6C0t+5GgZCwQU
         7l+x0o5XiRL5LpZYLVGXGuKh6UpsnZClfo5JrmZZSmMmqzOtQcBBnxD3wMO+LTTjwA2Z
         GdTBi67ctM+wyWmCQHykU0hfQUCJaOaVLqHgYeQOh2ivjqxIH37CIMuAHE/75OZMEWp5
         mz/WqMs9hYHYD/0tPKiRN6+K07QSnqDD0ti0mDWNl27H+mPjbzpnRQ+HsmnDIpV04Or5
         TRd/1UwgJa0Oj4iARVrgYhUc8zlAwmsUjwdLabMDQkkH07nDrXGQzOY2Ce0f70r4DDla
         kkbg==
X-Forwarded-Encrypted: i=1; AL+hErF+qcxaFH9fwsd220rq9ceAB60nyDGTjej2/9rG/oihOx9gd0ztD4XYXsC3F82mro0FWHAMXUEUTiprgtC6@vger.kernel.org
X-Gm-Message-State: AB4q+uHMrlQPFf+8H1Z5wvIGo0zItEEzU9azdEdtSMRvS4aIX7KKNrhP
	y/Nwy2HQTipGLF8y6W3UEWxsA/bssWq9uQAZkjWG1Wo9F8eiDWRdhiA=
X-Gm-Gg: AZFdTZfaPSw7I2jmeUIaEoHVKzGEkOBWEvSQwYGTpLmqbqI5lZCWzYlSZyS7E7y1AjN
	GZ/7nauWpe5mTkffeK3NJ78rYdMfy2yBol5r78qgeAHp9jSG6/HRn625ShXr9FRUD+MQeRCVRFN
	remvK15Z0yHM9xPkOtp+dzHw5KTxcB1T83AXBuOW4HchRbnktV95s8EyqMsZsbJHZ+CwPwdXE9Q
	uwlithQ8JU15sJ/Vk20e5lChqQq0aulGk6pLG1Wy6bYzUOhS7GbpT6gxJwhunyLfQlEnx6bMmDI
	379Gdv5/ea31Z0GbFkVgVL6JWOpupZvlTC3xT33QVQCi2Uf4CEN2mV2zH6QTczvf1LKPFyEikxP
	JiAUH9vLSFnpg46vX3GfndZOnyOXs3HqtTdJLWqlG5C+BsNoyhBGQVqwBnZFpBhlpYCeiAXcue2
	sczLBV2htwmltEVtZaOJ9UW6tE3uTLYZSWKHxI1DdYy6Y/UEXK6iEiDbwLE4YhlfUUW3jRmUn5I
	rzIRH1DN4JkkHosx0S3LTQeGDCNut+S0ql20Xu09unVUSVZigQFmQS7z+AcBLqRZua6QkUXnOVT
	2VuibAerNhPnhfARCh2y+HGmjW5GP3fU9ywHL8lJcCoyHcBo1ypNpAJw9+gldwTswTpurDrG2GG
	8l6wYb5KPjgVWOiyBYaXfL+4=
X-Received: by 2002:a5d:5c83:0:b0:4ef:ce18:ac83 with SMTP id ffacd0b85a97d-4efce18af5emr5542420f8f.51.1797851728227;
        Mon, 21 Dec 2026 03:15:28 -0800 (PST)
Received: from book4-edge.tailba9a2.ts.net ([77.39.161.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm16017563f8f.43.2026.12.21.03.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:15:27 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH] drm/msm/a6xx: clear initial bandwidth vote on GMU resume failure
Date: Mon, 21 Dec 2026 12:15:26 +0100
Message-ID: <20261221111526.12324-1-nicola084@gmail.com>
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

a6xx_gmu_resume() calls a6xx_gmu_set_initial_bw() to place an APSS
interconnect vote via dev_pm_opp_set_opp() before booting the GMU
firmware. If a6xx_gmu_fw_start() or a6xx_hfi_start() subsequently
fails and jumps to disable_irq, a6xx_gmu_pm_resume() returns the error
directly without calling a6xx_gmu_stop(), leaving the boot bandwidth
vote pinned.

Clear the vote with dev_pm_opp_set_opp(&gpu->pdev->dev, NULL) in the
disable_irq error path of a6xx_gmu_resume(), matching a6xx_gmu_stop().

Fixes: fcf9d0b7d2f5 ("drm/msm/a6xx: Add support for an interconnect path")
Signed-off-by: Nicola Nicodemo <nicola084@gmail.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1411,6 +1411,7 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6xx_gpu)
 disable_irq:
 	disable_irq(gmu->gmu_irq);
 	a6xx_rpmh_stop(gmu);
+	dev_pm_opp_set_opp(&gpu->pdev->dev, NULL);
 disable_clk:
 	clk_bulk_disable_unprepare(gmu->nr_clocks, gmu->clocks);
 rpm_put:
-- 
2.50.0
