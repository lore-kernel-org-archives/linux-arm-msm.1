Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130771;
	b=NEFx0fgRcNetygwFCa6EVh+/caXNA0FOAU77BOsvoREIrT1kP2WXbca8zOCx6soQMyPY
	 HS1jG3aNLgZDkULplbIb/c+rt4MzYBF2sRqMcS8g9xY5WOUq8yoNXeTPTQPu+geIfmiKM
	 S78BkDGcU5sDiCcgvEc8QqhFRQ9QUA9M+92jVfpqNsgqa5fXJ5B1jRHrV69cEIfYQGLfF
	 avAQmIpwe+25hyct539r3YYKy+oeKq7z8EINEflDkBx5yROjyA6iYu6DaIzNUppcBr4Y0
	 wJsUgECIe4pq/TsWXkedFfoPQKe1nJJzE/QK83m9UuIyawNFT3nr1z6VSYh8ZSdV5Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
	b=bGvUDKID3rTym+txduocErLQ5thrdtsF17PYsRsK8IdVIrR3d1b9qJiGsPiQ5VfSQkpW
	 nWWCik8xWSsIO64fWohgSPAzj3VmlGKnRXks5Fs5edb2JJ2G8ihRDmqOGN2IBLQDHIt16
	 vO8KSI0PzAyY3z+BL7v9LcTne2TKS/XbiqlVVvINo1HQqwHrkR2rn3QxldZcrFioORXTs
	 ENsMkhBVAPfqckgE5SceJ4RoupXMBr0uG6jGYzhGkPTIZxZ+C7qwCEAQWm+Trltxidtzb
	 BCuYb3yLh281cxC5nTdNx6SbNIBiicjICDXnfHcrQYVrKECz/wxShvyxOH2K1PPUpqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fB1KT7j;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5D4E606A691
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 16:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5D4E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0fB1KT7j
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso27865745e9.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130769; x=1798735569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
        b=0fB1KT7jV12zNg2aIX/8ydV+s6EEPqicy/vKYoFiWGvcY6iP/GsFhoOymP0DuAp8jw
         BOxgktSC+T/ZPgFqDLPbsKl755Z3E+2dR3iNSUAxBsCeVBmqzeNODooX2pexHUdgUcep
         fI/Kz3Wr8HtK9aElFP7i79OxbaCkU+7IojT/bhGj6qAzDCPzijwLaINxOzUNVam2eO/V
         7BVu60rebWrTHclmy/PUdJXH1mLwuJP6WjwIGaEvuHZx1bWrJ4xebz6QoixS76BHcerj
         Svu09cuN9kwNh/QuoVVa4I2LfmFK+h0kfgB54Xj/aMJtdcDiZez8M2ld1GJqUB8Zq4BK
         NPFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130769; x=1798735569;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qhK0ysgpQvjhfB0Yygm8QuQg5R1OZhNokCJDLz7Ahog=;
        b=vdKHAFWqFV+e0Xp7B/z3SESbeUdCPpBLaMBw2K/vOwzyInlllTE4cbazuimdJwaauv
         4ez/xyLcDGGyUVUFSALmE/apORtFQ5AzbQCBCegfFaeqzG4qWerYwFTn6kp1/+4FDUrO
         a9ifrNs/ofH0pcaqxuPlat9kXew3sM2PymiQdq3lXR3z0zvtq8psghFxRfolUjT2HV4C
         VqGVSMDolzWTYdyhIhGMbIu1i6iuJnKSfZ736PAS2XT1AlwIMGWNyLhGtZa2JElvgYur
         B6KfKZElI7aXo970KevxINQjZ6/VUlMkwaZEQpyM5rtI2A2e7KWWkf1LAVObcgfbnmum
         hohQ==
X-Forwarded-Encrypted: i=1; AL+hErHUxw5WfaDdWC0vdDG/WnhccrY1Nt9mO2jiH3cSTSVkC5D+WZIdy47Iyc+VYWSAWcl5tTINDxVw0lanBbh/@vger.kernel.org
X-Gm-Message-State: AB4q+uHsJXp/5rLGmBw5EwC1J9rOxRutgj5npD3DagssnRCgj2M2+tSm
	7RpaQp3pqPgAD+ZgRw9bP5mpaYS3qbWEkfm8jlUmHLqMbsMpMh6lL04N
X-Gm-Gg: AZFdTZfdDtlttcZF2n60/40GO4tOE8bmloLWOnvHS+upTMYPfLAfiLKkcMVSulLw/eG
	R7Qz3sAnwnfOweTFy5YXgDwsWoDr8QH5UxqInptfg80xA+YIMnk3SNbvRZ9spHnVssvYiXw0b0f
	1U6ZfG8bRc5PUcEHNg5IN2SaNSto80RcLErJQ4/Y2sH1raNRP9bg7PmuI5YSdKUL9YE1UvJdsre
	XG8r/lBrY4q4/nhL78TwcgzG30hp3rll2zRmxThZnQzgOm68NGNZaWUBW/dSHj6eQEi4ftaoVMs
	AsQSfSYSWeEilnFxixOK5BQ36kNberbnvvUSoTfD/8Le0Dp4hC4rZ2KLm+4bbunv4d3qX17x+KQ
	VG99JItsalmRBaNPqLwLQZHy7ePAOgoKvbe1ZboXMO5iJDjagSZW9gPGi0Azw+M61vtCfnalC7m
	reFnQ2m2VUQuQ5oJZAUEAFI916XTz/2GBVsEX+foXueC772yzyqsiV/mtTUSVMD4pE6T2L3IyAj
	tKND8uon4368mJwDNCejY9SneQ670jo0nBQtPVJ0zbx18Pz3nZq+2pOM3iaJc27TkmcYiYsD3o8
	e23OQ48O3eyHF1S+sBACAdsGlaBLFZToOeEeMoZgQ0zKPNXhVIW0sjw9JQAYmzqgl5GaiggYtCF
	A+i4HXHRwyOZkIOVQ+++Mxwn0cfkNk0sY7Kde+w68CfdccAds3w1Q1p99Zzfez5jNQPiB8UCZjC
	Hbu3IULcJllDCjv9gh5qLqyGbppSNUIWKBvX8r3RT2rGZI10/9E8jJyxSYmtXI8HC2GwFlF3+Th
	Dkm
X-Received: by 2002:a05:600c:1d83:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdcf8c0766mr165155055e9.13.1798130769164;
        Thu, 24 Dec 2026 08:46:09 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:08 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 3/7] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Thu, 24 Dec 2026 17:44:34 +0100
Message-ID: <20261224164554.970498-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224164554.970498-1-robimarko@gmail.com>
References: <20261224164554.970498-1-robimarko@gmail.com>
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
Changes in v4
- No changes.

Changes in v3
- Pick up Viresh Kumar's Acked-by.

Changes in v2
- No changes.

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
2.56.1

