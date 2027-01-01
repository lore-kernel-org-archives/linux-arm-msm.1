Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790340;
	b=2PCtn1HzvbIvjS2EUDOGQA2abZ1BhlLk/xfx617FR8TXyprnFzr0/vZ+U+0wdEe+0RG0
	 MHgxCkMYNKIQ+1RfI+awiXxgiqy5/TJuszQzU/DCREs9Mm2S4jEUT0zECajSBWU8V8UZI
	 h77Whl3TDIzcGjMYMbwff1RAM0uMSSNwLt/RfU49/tZt27fWTpJATHwLABvb29VdL2IS8
	 cZq1552FfpYhiRHDjUaURFedzvTV90gYXw9JQUMhIQSeLHR8oTnfHhyPXAH2iynY/YD/W
	 z1u78pkp0fVtSymqkIUPgiYUehMFcFMPryfK61uEiIxy8V5wR0KyjsxBhBWSvi1/wmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c+1q3fvXeYjxRBxSOOUJ7qxeKo7AhX6IWBXWcW/pKz0=;
	b=aU1wgDuRCaJtIgm90QEXmORpwDA55Dyq5qmuJIuzb+6ZixErPnZYXvXOD6ysp8tfnMMq
	 EdQh4ryaSOeH+HFN6dXyubqUkiHxbXX2bhROUi/WB/55iFSwkWvrirz0ecBtEuqro8PvF
	 O1BXw5xyOYUUl94wWdwbKvXjxTTT6xYsQvlkE1m0A5orqHr+bU8JpwP2x8NUrpQwoXZEK
	 9/qXDsIMBAyaD8yTEow3KBSwP/a4Lkl656AU/wcPQWaxaGBYoJwgd3wWw7vt2gloXS3ZP
	 VdnOMcOtRix3IsoQYCr05xGzNnfoTcc37jXGZQes89eueEgbphKX+GuWKxinzlvDRYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeaHZmbB;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2B70606A683
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 07:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2B70606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XeaHZmbB
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3c2e8ed67acso62228081fa.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 23:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790338; x=1799395138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c+1q3fvXeYjxRBxSOOUJ7qxeKo7AhX6IWBXWcW/pKz0=;
        b=XeaHZmbBP2F/hg6gLm8lIAgPGJbLwkXXsEPtSzvF+Egxl/puiR0khUMw/wYI4dewX5
         r2JySGAb45j69yyRW6yYpSGo7i9ZkdpAZvdoJcP+D8R8VpWPRtbJr0dsVWc8xSu4BsaZ
         SBdN3X7DUzT5ePPzc9WbAZJnDikxL1afpvHMlv86SoQa9DU/HE37KQS7hKuOhefW3yls
         cCmMyqux8ZR9gvgm8VZBUiDeDXj7ro2xoi2/duEHGGEf8uz5CHkoaX3X82+jLbOsOPOj
         Z0Xu0OeTJwimIpLWhx2a9vNbFyWrwrqPO54PleitKcjG7EKumqZL1/MazLvXCq+Y3mM7
         pxmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790338; x=1799395138;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c+1q3fvXeYjxRBxSOOUJ7qxeKo7AhX6IWBXWcW/pKz0=;
        b=kgU7fjXzvLE5AUIQiHAv960hjYbnAsgdT0UttLeboC8u8qHM3skaYuiKC1qPAvKl9B
         aVGg/bODdPN5haEqFiG1rOSn31n/dFKd386m8mjpWIWp2fYoZn2+oJ5kSln3ItH5GRKK
         Jw4XWA27kCxlhk0wdz8JirxEYHrkL+WKq7loKguNUY5WzdjlN3p2wbji7HuXA0Wy3VXG
         VO8uNds6IsdKKe1zGFeAY0usMvGpmgGVrtrW5jGH8mx/k+5qQf41DFk+1lwQdEAN5FTn
         W3BwuHDtnVcP90dA0zJ5jEHW5ZEBXTdO+ASQfh517udXbq1oJmyd0Oe4uhrpQXbLlQ+6
         HGdQ==
X-Forwarded-Encrypted: i=1; AL+hErHdBmGlQO0nMPaLpuGAJG1WGzAi0O2pcSzFzw45jmYXooOwu3ppg2nbthQVMkmktk0LguP2q0VyA450D73R@vger.kernel.org
X-Gm-Message-State: AB4q+uHUGRIA9IObtMa9tUIJUzGXAgWzzPT4UZKl4m1uoipWfvq9o6P5
	8SggLU+LXntUNbSwKpiPAfH730R3DZ5pFuWt0rqJ+7mlZn67wBLfn8dMW2o4sov6RzM2Cg==
X-Gm-Gg: AZFdTZf+dSW4fRFMqErRdvrGQCFemerduriJZouKr8zYbPVy+CE+WOvrKO66KvqSSHo
	vSbMRTHvtnKUrCCFaGCsEL9zIOL93L0ant0HwWn6cp3zHdAgzclh9LFws/vuWOK3e5AgkhE8LUv
	945wWW93rqBP6WABhIVurPN5LgBOJTgosVpSYh1rbbFVEO7VHBSd2UUtyutNrNxPTsS7RzKgCzO
	ibpz206CIL00r7DzfG4pcTfL2OPVnHEzUESO+qOiPhgi0LjFuW0oKYgNzIDMPCsG89o6w8nbQhh
	cr+miNimi/rxPX480afd4gtFWpCC01hHVXlShwB5hj8wVoslF/fQ7U8n+cf8eaJMXPG8s77kWmH
	/WndYE+NpcdmoUIWtiUSNYC1KVDJuKw8eXwLiQYyNjYHyDssHl00p/n5F8sj62RloGreysnrfQt
	ruk2KLCTthYJvYwEPAQBqQF+dXfz8diCG2FfZfmZF0YNDTjAC8iN3N8J0Lzf5tdBP7bqFrxHHbV
	w4ozRH5KaLbrxiZdWBP3lFSS9cY5W5V2hw1EvDbVRiDeFITzMjigak2CNjSufxyLCWx0tBgWcdN
	l4Ql8EHCNViwU7In/WcXsVtLPqxrAHdsBDHJWV86dPwGvY8sfFQ=
X-Received: by 2002:a05:651c:a1ae:b0:3c0:d19e:a127 with SMTP id 38308e7fff4ca-3c254b1f68bmr67780911fa.27.1798790337755;
        Thu, 31 Dec 2026 23:58:57 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2026.12.31.23.58.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:58:56 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] cpufreq: qcom-hw: Mark LMh IRQ unavailable if request fails
Date: Fri,  1 Jan 2027 11:45:56 +0400
Message-Id: <20270101074556.268-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LMh IRQ setup is optional, but a failed request leaves throttle_irq
holding an unowned IRQ number. Later cpufreq callbacks can enable,
modify or free that IRQ, and the frequency read takes the LMh branch
instead of the LUT branch. This case was noted in the linked review.

Mark the IRQ unavailable on request failure. Cpufreq can continue
without treating the failed LMh interrupt as installed.

AI helped review and draft the changes. QEMU/KUnit used an already owned
test virq to make the real IRQ core return -EBUSY, then exercised those
callbacks. No SDM845 board was tested.

Fixes: 275157b367f4 ("cpufreq: qcom-cpufreq-hw: Add dcvs interrupt support")
Link: https://lore.kernel.org/r/ff263bb6-1e0b-4cd8-a1c3-82ee162427bf@oss.qualcomm.com
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Validation: ARM64 object and SDM845 MTP DTB; QEMU/KUnit IRQ-core
conflict and callback checks. No SDM845 board test.

diff --git a/drivers/cpufreq/qcom-cpufreq-hw.c b/drivers/cpufreq/qcom-cpufreq-hw.c
index 2f731ec31774..9d690b9011e2 100644
--- a/drivers/cpufreq/qcom-cpufreq-hw.c
+++ b/drivers/cpufreq/qcom-cpufreq-hw.c
@@ -470,6 +470,7 @@ static int qcom_cpufreq_hw_lmh_init(struct cpufreq_policy *policy, int index)
 				   IRQF_ONESHOT | IRQF_NO_AUTOEN, data->irq_name, data);
 	if (ret) {
 		dev_err(&pdev->dev, "Error registering %s: %d\n", data->irq_name, ret);
+		data->throttle_irq = -ENXIO;
 		return 0;
 	}
 

