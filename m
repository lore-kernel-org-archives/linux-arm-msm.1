Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884053;
	b=Z+tYKRDhUl24V9oIN2CAmve5E113wmFkObYsPgLo/Y2imlcubmKCJxYYtjzyLmQqPadH
	 wC9DwpZ9lSXHsLNGQQM0KDA31ndbGTzdcsMvyAsK8y7oScQxiGqqfxpT3dbwItm5wa0d8
	 4zDOXU7PS+pxZSAeqwg8d2YUNc/XxgeuuOnm8+B64ivqeGD3NH5mSPwzaSPb4qoW2k7nY
	 I0GbIWhvtshFMCSl6P2ip6FRKtvxoJP54CPBOG3jl378RmTf53gLLE+SUemggEfKiHFdq
	 FZta6KgsPk1cuInRsKKfpwCI9MwCAqzQySwGTzK+yXjq2kNFev5esbogPGT4BU/IMBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gqwCM20e4thss97/NymCbPz7xvyJvWhci3TE5KcOvpk=;
	b=nJCetRP+7D+05z64rMQowMIbuke68nc5zNfasUJJiuzyjapKXC4+nUmG0xANqoCCn7Kr
	 yEDHJ5UwgIc704Q+Eem0tMewmn4p+FnpRzPSv7er2Ka4C5kxBCWonakQllSRaoytODJQi
	 c/vqB/dWDF8vfWbvUWEktgzkbhp579zKvNChIOedZBpTieV6OZZ0LN0+OmVDkg5MkYqKy
	 AygeIq4r96UxcqVuTz1ILP1Vva5zPMB/X/Wrh0HBxHdgqOL6HryDMCwV/MB09ig9GiTva
	 XYAcmwgoi5vQlpKzwkxBd3lynXd8ibiFn59gIHqi4L3mmzIAae/B/K8VslHzt9B8wbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFwOe+mq;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BB5606A323
	for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 16:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74BB5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFwOe+mq
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3866a784546so12635802eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 28 Nov 2026 08:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795884052; x=1796488852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gqwCM20e4thss97/NymCbPz7xvyJvWhci3TE5KcOvpk=;
        b=LFwOe+mqJyYywv7FAiqfjH5o8OKh5Tr65bsRwzCBOn0okmlUCMllB7yKRA9hTaS5t4
         mnBJrr0lVIRT6kwhDPGWWdBgEXtV5t9hIfaHwRPXOFDb2N3opjxKF3wD+FTb++qMa+g/
         3KkjzBsOdtdP5qsSCWcHuT602o+gKOA46fHAut7P3+eNkfpJ+4DCQjfWDSa4YQHa5cy8
         ZLfErxv3efWT8I1Wjz7bTdQYaP/ydiGP3+JQjohIOVsfnD1M/Y6tMpm/6uchJbm9QP6y
         6NQv/lTQ2dclw4qLE4xnl8IfLy3zR8yRn1JMTUXB3eS5JIloxuVsPYTLSWbqHu4T6gTD
         4xqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884052; x=1796488852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqwCM20e4thss97/NymCbPz7xvyJvWhci3TE5KcOvpk=;
        b=ZKRityaclrbEB8ZHmOTdZg99qk0SOfYLqJFouRqaSgs33hZ2nkTLe+C3c3z9QbBOJh
         LHNcAf848RRoliam65MBx8He4SLPAOv41oDRNCV+5m9ZS7FLCN8BYWvJa/qCAJlRx1Pp
         8CojX4RAvWx9QUgrJXBoEOrlod8JZ9BNWMhpFGsgyl23Ta0N9OTuEsJZbe4Ec9l3CfRt
         6ksDdePi7A4s/d6G1cjNItzsZKHydLlvd29AgWg2QD1i4rR/bnbIkw6wJHUS1qdX8+XZ
         Dh45ON/+oSk9BGZzpmsyKddEXQXkWbmaZd7gLI7WdWNrfb9JlPtRenk4Vj4bqt2VT3vN
         L3Ng==
X-Gm-Message-State: APuU4Z/iHlScNGv9PZTANKMQDI1anwvP39INUgR/Lz76FMtM2wZy2CDL
	THrc5JFfljSbkszh8SxfzHkkrCZp63DeC/5zRU62cwJCv31cxnaEyITnqEqN1w==
X-Gm-Gg: AZFdTZfvZxk7WS0j988JXsG0Z3CpZgMytsPCopxKSi0Hf9RBh70+ivSlRcn1CS8WMOO
	GZq7QlUtqAkzvHaFpxUYxkFNI56CDCG64eUYBcmN1unZT4gj75PPJoLobE26smq/xxhhodEBpRv
	ueI7EVYHk9vRzKbpY3XwTbJ5Px3Mq5cYIFH/blk4oXRu+i+UibjOs5r1QiB2pXPog3/ZDO8hzoI
	4Af1Y3qWCOhdHLUhiC5FusEA8Kuiag/dGMXt4gl+7mtna4bUjyk2FK9pCoiu7amZCdNRO130wgU
	STyFrel8ih5Vtd5s0R+K3IRXAZu0HX0A9MfRdVyqNJJ5PsRUcoVooeyMs4iovlSC1kDFOh+xnz0
	XpcheWKX6foRrO1prcg37s5MPbbSkTnTvV6on4LhLxTAnYbCmlUGvIX6UnAbOAM4b74sNnJzSDC
	R6ApFVhlIU99eB/1LWK3Knq+OY4kZAlgruQ4MaKgq2WqbAXHGgLtyDoqSpfX6E8bDbTIr+BtOLd
	jQ3VQNf7VfMfwf0jvt05Ob7UvxGrtgicxWDAeYP5/ZEz0/VSmH9qRJgUbxk3HyrV9NuVAS/Ki21
	nto8Wec020/uUKDGMaX2GhXovYTW/c1JbimOoLH0ZgCkGWs=
X-Received: by 2002:a05:7301:4d11:b0:386:c666:ec45 with SMTP id 5a478bee46e88-386c666eeb2mr12276045eec.12.1795884052525;
        Sat, 28 Nov 2026 08:40:52 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm93606966eec.21.2026.11.28.08.40.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:40:52 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] regulator: qcom-labibb: print the real error when registration fails
Date: Sat, 28 Nov 2026 23:40:47 +0700
Message-Id: <20261128164047.1831945-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

When devm_regulator_register() fails, the error message prints ret, but
ret is not set from the registration result. It still holds 0 from the
earlier regmap_read() or devm_request_threaded_irq() call, so the log
says "error registering lab : 0" while probe returns the real error.

Set ret from PTR_ERR() before the message and return it.

Fixes: 498ab2fdf855 ("regulator: qcom: Add labibb driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/regulator/qcom-labibb-regulator.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/qcom-labibb-regulator.c b/drivers/regulator/qcom-labibb-regulator.c
index 8641e69b55c3..e23f29fd6cc7 100644
--- a/drivers/regulator/qcom-labibb-regulator.c
+++ b/drivers/regulator/qcom-labibb-regulator.c
@@ -872,9 +872,10 @@ static int qcom_labibb_regulator_probe(struct platform_device *pdev)
 							&cfg);
 
 		if (IS_ERR(vreg->rdev)) {
+			ret = PTR_ERR(vreg->rdev);
 			dev_err(dev, "qcom_labibb: error registering %s : %d\n",
 					reg_data->name, ret);
-			return PTR_ERR(vreg->rdev);
+			return ret;
 		}
 
 		ret = devm_request_threaded_irq(vreg->dev, vreg->sc_irq, NULL,
-- 
2.25.1

