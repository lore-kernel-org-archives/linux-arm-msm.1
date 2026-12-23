Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057893;
	b=J+r2I/qHNYw/vuyQI8HahlQx0ENozpMfmjZ+C6yIm9gU2sAJiq+UlvEQ+Vfs4SdJlmLa
	 rcZYuRyagNnqAhJmSB7+xx7YqHJnTOQmxRSn5iEOSKfZZVPiNjNdJXnpLgWmG9gsujfnA
	 9HRrvFQ0AMSdPbUYGC4xf5UQMR1No6BzAqvFVwe2plHlMuqgvSeY9UmuH9n//6uaPmZDR
	 Rs7nCCahmDUU39bNFlo6e/x+mVkuaj+aZetHTsMg0qj9WjqUNriIcVAlQF5G4T5gpjytm
	 Rb55zExlq02OMLQQgHQWhe/7zT0rutNGzBwvKvKHJWFCWevItybXU4iAW7E6Vpumflw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
	b=EJS6IKQc5MLcmgBE4m6ya9aKDWj439QWfTpvsxIVOBZpi3e+gpUKV9xCwJQCN5Fqoxrh
	 tM6Q9esLw+kbtC6zrgGGrsW3sCSoo1UYJY4YTPEWHy+MGkbpbbFJgdgeqwIxTw/4sbsxU
	 KcmVll7SuIaL5C97iWPf5uD3WKkE8TsCZ0EBRSgJowsTUGmpd1RvmN8LSuExu2v6zugLS
	 6LXDH679agfv7UuszdHZ79suDm4W68L34tUJ/DEKtq6FwDYDeeSpDNwkRIcr0E3ZN0oGZ
	 cj4PKoIoRZHJP2IQXS1KHTD3ncwDjDZd0Ng8icCxpHle5dJ5whZ9H3BKcD8C2i2EnJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBXUaLc9;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4ADC606A684
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 20:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4ADC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SBXUaLc9
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1265749f8f.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 12:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057891; x=1798662691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
        b=SBXUaLc9+ofujNNsla9Ybe07O0CfQnLrSVvHNFxDcBt9OCStMF0/NZCbCSAzMaLoEO
         lZfk/5wdYdwEQZh8yuDDMnBhXFwM0kpzAJ6MbMmGdK6iu99Tyw6Defxe5l4iStXirD0Q
         9anI98NbWgFGdxbgtGpRAswLo93O3hMATisma0z1h191SmvSefd0BEwwA3bNk8SM6rfl
         wnOCXuEBJjP7ku24XJIn/b4vPV7ODmLinaXRjfpGx/d2k8UHLlcQntTXtD/bRUPrd9Dk
         RYsii6AgDVjiFfSfCMdPhFfjj09lxNvGsXnVyJYFmDzqE8unhYqCzCd8ME19gFexu7YV
         6A/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057891; x=1798662691;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YgNWDmqw+4WTdt6Jr278F3YtrIjYvHsAcfC6XZrvXg=;
        b=2mPNwoELFDyWI/0Ks9nAsFFL8qklytuvecBTjI51mpGibMoUo4Q41dIK60p/UYhi58
         /tfVvHrjylL6naVJxn1cj3YxiR5Q8hgw4Yf5pIO0plWja9h++sEVYre3SpNOg2EUUhzM
         dhLiMGClitUSbyG7QJcdKehYnU1/OYJx7GrnzeHzDVc1MNYdS3eAz0JFYnVEeCAk+iSQ
         GIXogteYOlB21KV52YiPCo5LsrC9N4zBHeg9guFm8sobeboXK1jokLrWhM6W5Vg5B5Oz
         Za9iUxxyK4kSPtvq2HncoER+jhk76fkcVcybyIzFN+PbpyRNioWHh3vDomNm0MOi4Il+
         iJvA==
X-Forwarded-Encrypted: i=1; AL+hErH0uRIYVibKSDo6DnG+1Fk9DW5e3fe60j/nS20MwmVmu8KBe/maT/7eZPeEl25i6pibVKS+yyfixTh/n4Eu@vger.kernel.org
X-Gm-Message-State: AB4q+uEGNO3hHwPCqQf+1gSM7WfgEp4ic5O5M/ndS6ZJI17PrEQ1d36y
	tqpan80p+RMUiqB0WsG2X6sHfQXyHB+8ZfsSZ2CxogOB97dGi3Vl1o3z
X-Gm-Gg: AZFdTZdATAuGx1i7TOAd3Rlz+BiESPOmB/FB6MZcQIMucUMuAYAhsqrc8/uP3Pg6Xfm
	0VQHZ+YnRv4geyzyK539eJy+CLxpaIj3jgdjz7aq6d5m/EoMLYn5ZjEFLikFR67otolAfeEuLyG
	K+Cf6HRMSKBYWdbDjmG95IS02wvWClaGlIFpQee61OdVQDUijMlPzwWlvTTBvtNwPoJf+WR8Qjp
	YKTbESnloV9VxaAFkIBkerFUllHaQEcfxN89A87UM5iVT48pHKUPTsZ/t67R+SiYa9oIAXrMGNR
	tgCgAjIbme6zlrtkDjx6MyK08mr7To0XxWTpadVh6i6sERkcu4ezIjMFHd+UmyfSE83eZuFyS1w
	UA3wVenfKJXPRtHCUBfqcPpe8/cnSFm2VHTJtEzb/al7g4bHxzt6iAZrv6qs5D0X9bsjVfrpJmh
	vzLkxTXlhsJfFXBM6d/u2U8miOJBkRd2whzizgYyfreqWU7dA8RG59YE9jo8r93sGlUe3CH2RM7
	aIanlfG/dIo/qOAnHrVsMtvgN8vPvyIgOdnCc1eK97vS/TbTw94hvDAGeCXc8cLqPDNP9JutcdS
	ROXiZHoGAx4jXQsGfQn3pnzcNLxJAv7AZqj/cCQAVCgrOQjdr3+41YODnndxfg/+5lDvQ36QnA3
	I6Ax8qiBsQd1Q2wHNXGVeLCNlNG4fklMva19nMHA4XTCMZwA+XQqL8BUykeG8SxtOCCr5HBJU6L
	metmo7Dnav2ezaaAKqXkbhF1nnOlk3tZfL5fSzWyS+TlJLendUSErh9i45KTxbe6BDpbBZIL9Vt
	75U
X-Received: by 2002:a05:6000:3103:b0:4e3:f3d6:8e9b with SMTP id ffacd0b85a97d-4effe8b8d6bmr12816683f8f.37.1798057891013;
        Wed, 23 Dec 2026 12:31:31 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:30 -0800 (PST)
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
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Wed, 23 Dec 2026 21:29:54 +0100
Message-ID: <20261223203117.1652562-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 drivers/cpufreq/qcom-cpufreq-nvmem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
index 3f933a434526..74abb3f47081 100644
--- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
+++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
@@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
 
 static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
 	.get_version = qcom_cpufreq_ipq8074_name_version,
+	.pd_names = (const char *[]) { "cpr" },
+	.num_pd_names = 1,
 };
 
 static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)
-- 
2.56.1

