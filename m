Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462541;
	b=KR60vITFDohUkz0Mv5IpoWcx5TilzFmn8omC7pzx8F4AM+2kUBLfuHvIP+sS8NzWDWIM
	 /WIZWISVUd/yK3fPh2XCgw7TyacwvwcvYFl5wIVKJ/YGLte8Yc3X47QnCPiVWkt0A455g
	 KbA8t1hv85KpEOa7aDyNDivewUm7bQkATPGRAfEiofpEbf9As99zqbdFJ+2YyYQnSQ+gv
	 W4jn1PiZ9QvdKOljrPEVYJkL+uoQqVsvos0iZ74Oq6EOxxlhCkPZK32iaH1Xzid7jZRr6
	 2BTGSG5wuV1H3B9qjNFdNr6rKm3XM3n1pPWCnav5Ahk9qGYN3mowgReMbIXjO+2qgGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
	b=Lige3iy7PfME0gey08dkUjbf3iKyjKhpR1IwSKUluOEWEeQS4x3ilw17pOF8l+/rhyaZ
	 Yk4PaimW2HiPVFpMXEfwznEymW5HpQa+q1LcUdRzFLUa7X4CBbp6Ud7aXZdGZ/ZUXKGkF
	 HglVOEUMLIaDpyahiHc+SMz3cZIxKAtE0eGqlHKh5c6Xc/16PNbBeTqmjn+mBkUSOgGtX
	 JwhcCrW+dABiki3dkJ7pX3I8AYq1mG6QluZDsDo6VMZ9YdI2d63F+qz61cj1gO5UHDHPI
	 73yY7LKTS9KeEnTuS3eqTX0yu01KIikDmbCf5uv5ofgFWD89n6Ea8MqbmjzxFyZZJKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ek0ZIIUv;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87126606A6B1
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 12:55:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87126606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ek0ZIIUv
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so35756965e9.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 04:55:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462540; x=1799067340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
        b=ek0ZIIUvmiA2qPNBQxWKoMk84uvBGLCtHeFXyPWoTHScLUiBFByGOBF4YkVacG1xeU
         Y+ACMW5FB7FzlKQXDYxylVK6mWoksitlmQXH7fcKevAEXB8c8EzO3opYbxlXHXR/O6Bb
         gHYIhG4U4FZyVq7NCqQjZe8QiMvZICL3BtAlw3oisXdH8Ih2gDy3SwnxQbpi1lmA4ZS4
         5+8+Tby78rnoLWtBp4SDgbcaO/aGHaB3gOQt4AuNK6Bmw8eOga0olJ6uiHIiEnRfVwhH
         8WSVp3B1FXg2ZcJRlXiYC/CNjnh7XSyjmoRPPtrqPl7MiKkiNBcZ9qQv5hHcMA9GHBHN
         38Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462540; x=1799067340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r1ToxW2zYA8GeKa71DVkaTwLBFK8XmdpKFYqm/ezd9g=;
        b=Ia3W6gGXZ/r1HXBAPFEJXCqoP7w5SjQYqPMLD1iRtMq5txo33S4i5ODbDjMVzaItla
         aFnESGbvKIWEtMF2xLuD07sBI3MDy/PjW/lvsHPAP1WkasYxqNTmFlZPTKkFhL/Ta/sF
         eYmaqzcpP6jjlW6y6Y65uNs2SCfRpDLgp3oClklhUJvfDgtSHqjEAtARfKUzFelvnraU
         +1P7rElSH+sYWdx1ABJpYsTaXpSfKAxNk3Om0yY4xdk1ebsui8mtIi3wJJ9ghc808SRY
         d1ZAG1VHHYUGt3cnsmoKf1KBTzvp6qcF+sAZzYLwVGmxeUzUfOmaizSo8O26zKdvMNx4
         5Heg==
X-Forwarded-Encrypted: i=1; AL+hErGqdejprznDTEBew6TDnKndpaGv0eSA5f8fiEQts1HPcTxqUwMGY1k0OoxMSih2qa2FH9EVBeFztDCUwOzM@vger.kernel.org
X-Gm-Message-State: AB4q+uF5QS6SdaXO8qnTG0IzN9ine33sPSpys5W6q4rsRngclBg9VD0a
	f1QA31Ioz1I//VkPc30iBUt0zCoeoJMSC8RAXE/O9Ybj5DWkfocgBprb
X-Gm-Gg: AZFdTZct8DKwppUeJsVy73Anmu70nbNvQ6Bm4jLZBxbq38IF3RQyNu9EgGhP6ly8oN0
	zlvWLH6FtS56Opet/Ff2GEoUut8BMuDDAyOwkQJf0f3e1u7kRhbPTsdh6MSwo9tT6Wrbs6KT666
	WYR/GzGHOnyZd1B24poZK+qsm8cNVmGLk78R18gvN17eYYUJAS8nNpsw7ExHc8Op6y4urXIjxFd
	MAnlXnWTJ2AeXN21bKwib9xJBayrkiKspMDis838GoIl4q8H/5rAWozOhcEP3DF/TDx4zOLgLaM
	b3sHWvyAoMvu8mWVYlRwct2W2y9zdKvqKEU9hHWvg6O1AEGrN7uSp3oeXoAKLZoKmRFnyTFhzSY
	UTw9gNx5zHTj2gM+jOSDAVU7SjBn7Ks7dw8G04PxC6BX9rZWg4075n7KbglYaXB/PdYGevXWira
	V9UaEU+s4TgZFPj0OrTjyBi3nVjZLdHEFPnKmNG8AAup+dXx9J07AwZGZQQgzhXk2KEcNMskEkU
	R9xZ4qiRzj6Tgzk9Twhy3NlQ2MjqxZkvK+BuJlVXaS9Rkhwrzd3ttA0EK1HLaxQ2POfDHBgrxtP
	SB5Hm3m4ROnWhyzldN9PzHt0YByNZ2CpDkWJSRAPu68GfPBu+dVlR9F4B9Euxf4LL5fffSdMGlr
	cESQy3n9Rn/OWbdpLeC7Fe6skAyD0kH1wPa5FrwvQLtjfN9y/NoZbFSc99yD7YBWKYohIlF2/DT
	KUbvHggDVrjv1e+1jBY8GbZre+8FoUGJ24Uo5O29weJBHl5VXUhrxKit80/fUn8IGX0GFA6rI1S
	paM
X-Received: by 2002:a05:600d:f:b0:4bd:d5cd:bebc with SMTP id 5b1f17b1804b1-4bdd5cdbed0mr209117355e9.14.1798462539865;
        Mon, 28 Dec 2026 04:55:39 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:39 -0800 (PST)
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
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v5 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Mon, 28 Dec 2026 13:53:54 +0100
Message-ID: <20261228125528.482525-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228125528.482525-1-robimarko@gmail.com>
References: <20261228125528.482525-1-robimarko@gmail.com>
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
Changes in v5
- No changes.

Changes in v4
- No changes.

Changes in v3
- Pick up Viresh Kumar's Acked-by.

Changes in v2
- No changes.

v4 https://lore.kernel.org/r/20261224164554.970498-4-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-4-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-4-robimarko@gmail.com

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
2.98.0

