Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160952;
	b=K1rLaKJyH2597z6Qwpw0ZfMg5JXfAIUG7nMIKgQKojHXhdZ6IZhFL266r4/Y1/nQMEMI
	 m29qjhR/0Qi0QVAHQt9I62GLthN6Ntegaj987uCCE6NxpL9OqfSljvVQITZIHSL5DjLYn
	 e/U/UPAicB/HHuQJEgDtTHQSM6g5bMUrA5HlVHOhMjZc7HMq1ugl+i+2WMQZshwXsroKB
	 cFz1VYWC/ZptIBc+PyBOt+2e8cpJmaNcgIxVnZ9HiBMy46WPWCcma8rJY3a+qiWJIfRXf
	 YOzRZUqZsUashdzc6Qp+O/m7f4DmLUFW2b580bsCizn3qkpEcHAzYTCLy6gdEd21qbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
	b=1g6tjG5FFSWcx83Xku+izY5DulslTgpmNMvdRigOjGMol0xkV8xxxCKmOem/V2NlsV0O
	 QlhNfe10Ws0DQkq07OzT5IZgkNJQBTQ+nY96nrTjlBNCYaTOZuT24oPsywA36Bf4SC9Vd
	 VoeZwj2dvv/WuJhzBKtlHdDmvExMpetO+P0x6ouYOJY9ezaiauVJpmh3jhwfoPYSGlpfI
	 WAZnM5iBv3kxmUhRuJDyd6thm97CQDb2DhBg2rNo6dFyeKmiuh1sChHC3bqXN7vypkv39
	 aAB4xkuwqXJatwDQ4CvvQo88kWkP9Xw8fPzlDuNNYfYGN6zcGwHkpRacvmV5tuxFHKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHnxWx8h;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455CB606A685
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 21:35:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455CB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHnxWx8h
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so14931895e9.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:35:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160950; x=1796765750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
        b=uHnxWx8h9xfFVgtpxSA99M2Cpj4Te1M806gLk//hxB1nmxzhWOgxTSN6/emtP/U3Bm
         Y9AQWjs6Bzw/6uhNwJcTrJCwnuNUD2e9/NLdU9B3z4c9eIQus8QPksBrjwc2ds1X2LnQ
         Rq81dNWvgQdULkBe9hV6+R+cd+BbjM4mfXgyqASqYo7QaUh1ByD2S5gOM8TIi5fhoY2Q
         V5N3YXstu4sBqiZAAP1Kjupklf1bt84AbiLgz6JzPyWUvse0AkWVZlSeGuHaICPnqRjA
         A1QccEWYjrFLXa7FIwzFvhsG/KMX5eJUE6Kum0G+Mq6MbJe37hD2FOmTK7ghoNrTAuWj
         qHsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160950; x=1796765750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3tnifUza4s5i4WuJaRub1rllm2SH4a4usx76qBKyQ4w=;
        b=kVjktiOiLj6AmFuDUFeTWQ/vV7J5XlubXNrkogK6+wUPPk+JJw3U7qkfgkCn34Bw0x
         Byz2gFqBreOw/KSgEDLMk3Y5sl0qS+D/rrmiaPB+ZrGD0SKtuijrz2gF3XuZlKq5oKSI
         a4WDQkRhnAe6mXUFgVfzc8pu0b2zRpnIWJ4T546bYVtUevWEFeHTk8oXI0cIZcbVCIjU
         3WUnCxvQxVEFSm8jQla3/VVpRt1k/SKA83L6Jb3yzdIwI5HUYrQynadMgVMcBaw9sCo9
         t/9RRcYJ76stVfpKYI6gok05gTmy2qcRri7PPdOclGPuCm6iXQIgIfjKc4VmAhMSLv4o
         S1NQ==
X-Forwarded-Encrypted: i=1; AL+hErGt5nplTiujS3zCow4Zce0XrG3Ka4Iqa9XVW0pSqfrhUpF+mHKnLWHfuuYQ8AR9cHt8hNlIfkUYV9uPdcU6@vger.kernel.org
X-Gm-Message-State: APuU4Z8CUj69u6rydkF7pGsUSHre+lbjqvTekKi3w6swFWt81bD4HBgS
	VduoOq9ai1R2vn0MZYFnDUdWjEP5+btjoCGgZhM6JoLsWfpZy67AJ5JH
X-Gm-Gg: AZFdTZfNdMWGDPqK5a3QMXfmeCcL97WIv0MFGNTGGcom1MDJvjhpolOudNpDDL8JnnF
	dups55t9aqizCN7wEfFElAiJUJRV8tOysSSlcav2lzlVB6SGVZ+0quXRmISQg/Usdbzy51IQ8AC
	gFwiAMyaMy01nQg7MezRt8aJPJxmEK3TW3bwR/TPu66a8Vqx581XkhO8syEyqapkHIYnSAEAH29
	QVeqRJfDC4qbC6IVi6u/o2NgcKUOZltq8FA2s6Due9aKgmp3wq/hIXa1MZtTKsNoeC4aINmbDL0
	T3utyQ5Ck1Bt3Q6K834+X8Q8D+mnsU0cM8qOHU82iR9ynw5yUDhW4fbksaotWsgcsjv+lsxXNHa
	TMEU/cyo4ysXm/tHY3DdckLIpNFHjEnT8bS6MMjNXWf94EnI0Ye+ocHdibDcUBRcBF3i+NY1ZmM
	PcHOn2PocJhCeepHqkMFabk5qaIdbajqafMy6WK8TSWZxrnSJ1BggqyF+aXrCkLSJuK3SKKW1Mi
	8UOhUx9+x9fg82br00Cr3Ac/0PfqpH4+sJ0bctS1TI924wr+AQdRt+20BQAw5o9Qy/EDA01Cxkf
	PObS3XGdEy9hmdWvxWEkd4iBQZgrd6DYYf2AictXS50yVq7xk+mG9oSpI22vn2p5D2uwqy5dlz2
	ewRu6OFKdiI8HOhEpBqdtzvqkL6glaFLWrtaQFtNtrQ7Zx/qU6G7aTiZa2MK5TY3hEzm3qj4PkN
	gn7r45FdZbHpHy8ho8Fh9Oka4LCmrUviqS7G3aPl22cPjcSNW5YBCDZQ==
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr291114145e9.8.1796160949702;
        Tue, 01 Dec 2026 13:35:49 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:49 -0800 (PST)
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
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 4/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Tue,  1 Dec 2026 22:34:17 +0100
Message-ID: <20261201213534.343361-5-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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

Attach the CPR power domain while setting up the IPQ8074 CPU OPP
configuration. The existing SoC ID filter keeps AC and HK frequencies
separate while both speed grades receive CPR voltage control.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 drivers/cpufreq/qcom-cpufreq-nvmem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 2b458ed1f6cf..776cbaad9a25 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -470,6 +470,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.pd_names = (const char *[]) { "cpr" },
+	.num_pd_names = 1,
 };
 
 static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)
-- 
2.56.1

