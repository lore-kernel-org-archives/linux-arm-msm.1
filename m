Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797967120;
	b=XFMse2lIGjsRNJ5ZE+KpLo0XHNrCE4xrm2ZlT65Q+bNgrcwLpyc+MiPehJCee4haJrZf
	 JsOrO2xClZtB4phDFE9axAop4dQ8j005Iwe1elRa9vR/V1AfKPpns+2PHci7+QdelHa0H
	 0DWB1zPohR7UGJmkv62w/pAabC71jrpmvkU51T7ULwfuZqRCBUx0NPUX42SXUCUXlZxyo
	 7d291SID0ErC6ZgUaQMqJ2c9b9gpW4XdWy/LCUHPlyId+AOvYF4W/Em64tYCyQznZBDtu
	 GLCKDUpI5sdVIh8nTItZrY34ydTb5RvR+3PNGcpwuqXaEaOu8cKsq4/WKXonNbFJCNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797967120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
	b=gon+j1bVh9hVNLU5OVsYC4jJNkB7i2+q7ese/HJ4d7p3qgoREhH/v6MJb0czZv9DdRz/
	 FUA4aTBvw+jlXzDB9xafLa0sVrnGOpKyE9qHkElZLM7V3YIm2vU5dVSi9joaYK1AImlVC
	 4dw3sHdnYQngC2IFdTR9uCNyQt4inUzSHWY1Dn4HV+eLhUjuP49CBGO5g6DTtOvhdcxS+
	 RGTB4LbdbvmJYfQloRCECRG00LHwJ7d4ODD+2DJvuJMJHYFuGaqL1lEKOYs4tuzI3+kfb
	 x42BLBTU7JvqVrPKZ9x8FhcvZXJtiJJxIugyk1E966fUqEsKozkHdklUc0v0ensSVBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtaXsNgM;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C23D606A684
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 19:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C23D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtaXsNgM
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso598291f8f.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 11:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797967118; x=1798571918; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
        b=qtaXsNgM5ZhtUE0T7k8PbU5cKwrIflfn3J2zUxQ1Jttmfw+XQZHhiK2y8CsaAdqcIY
         DOUBudinuK6hgjxhSpf3LPSXIFG0VAWH1p0FWR3nTKUCUrtZB4vjjljOFV+GzBDLSdCr
         l0DPgWJ9JVh8HFhXgJ2R8w+XrNeBOuXTaASiWXwDoPukpazenLrnsvU93/F0tXVJlmen
         TisNZD7Ei//jHRXF65ysgG6YHSrZ3bDEP/GPFUfZYwFZ7H9icxcuxkiNqM1W90xiAa/u
         xnPWnzVUEaj+MsUaU8jEsJDigxKbzfTpC9qn51cAG/GK2QIzlCN8n1b1jPKxzRSh7/Hk
         2BBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797967118; x=1798571918;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vVfqB+OqOOMrQOjc7ocIaMvtUKJoETLE+EG308hvkTc=;
        b=w3YHkNOe6G1Aini6kAr5abV66mcWaOsCYiXpaU44BzVLfqML4R9+V/PSQupV0/5cvu
         cEFSerwOyp6F0AsiPjnBUR2PcSpr+T76hnoB2LFNArcS1a0WeGyGNUJV9QCFVYHrzkda
         41IFYRBcJjg/7TiPdjsCA+XeZVbySpno4rscgy1nVU1eVehb7+rgKeajr5WS5Apu65RG
         J3Oyep2wG5tkHlm1hgDb8tHErxnGjn8eCw7VBYwdWM5HQxghQrAEjT6ZJ1cgUFXuqJph
         E16Yu3w419ksGR4kst1e9iVenVxDHNDgJwAiM0ogH6DAYY2rkBaPD+OTwA/gqYvFhWY3
         kHbA==
X-Forwarded-Encrypted: i=1; AL+hErGUX8Gw55weD2ownN6sesX67Up/VKWNBThnYo+qZFzpMRCOkcfsaxT71Be3wuxSNEMSe5xi6CuyvHnszfi7@vger.kernel.org
X-Gm-Message-State: AB4q+uFg8VpKanGY6N/AjOOqX+GyOOztIsNMqgIgsgZKeY2m/LYv3OY/
	TauAjsF3g5cd2XQhzcu6WbK4gXOT0Un8l5+0HrfnHWHUOA+Odf7EI4wt
X-Gm-Gg: AZFdTZfQV5xi9Dd4+XsS5AXf6Y/0JL3/VtS13MBrE7XwfR/2hVP60ap4+UmQwV6DQUC
	KL7jEXF496+Yjkm+ithcS6zSBkpF+vsR8wweWHXv/jco/bAP1AH+TwjSIhX8wX2RSrpceDUJEWY
	BpISniDnO3dYrLFvNtvIFyCETEtfV6bJcBK9Da3OlCRKR7fp474qhukpp54rWvqSkwD3hzIVzzs
	cajsc7cx1QhH817Y/QUi+VgVxL4uhaKITO8xSsrrq+oZRbXfiATQoMQJ2xbgCTQdYZlU00xFmag
	DK+SCmAZPPYGSMItc6AjsWz14U23oLKUQplPpB1tIv+DUzelh1N54R3PFhWlTxEBdMHkutdLNE6
	SNMegISl5aliO1behxojlsB7PobSwmfMt6yE9l9e4SfAnL1FAqE9xFiTc4DledC0Q1mhF1n3cjW
	5nIsGyhQ98FxL2EA/7E+Qn9lJvhx0ICPXIfrR2WurjC8xV0aUlfPuNPups4O+LhDTWrayV4OHff
	uWwvHLRQ/F2Pz4ZEXLsD/jC4RoFS756lK10AsBDeN1Acr8Rx2uEh/DXPAwqFAdMrjn+oJRWWcoY
	si/R3nT1wJiuQpwtx84z1rovatOX6CEg1i+tAJguj2+93tfEXO+HWFpnL2fw4SVpU7mcf9duyam
	WNEEHNUqUlLY/EDDKcic9NqcvF4QW4O+Z8imJJU4YvL1bhZKUXZcFgNiLha7ia2+VOAasgyx+SW
	SHFosgQiT5Z/L/TbW12B3jMIArvbGLqi+z7dbSj0d/nr4Fm4HBnlW/
X-Received: by 2002:a05:600c:8718:b0:4bd:ccb8:fade with SMTP id 5b1f17b1804b1-4bdcf8bfb46mr59707905e9.14.1797967118334;
        Tue, 22 Dec 2026 11:18:38 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-32.zg3.cable.xnet.hr. [109.60.83.32])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff5baad8fsm9947526f8f.34.2026.12.22.11.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:18:38 -0800 (PST)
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
Subject: [PATCH v2 3/6] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Date: Tue, 22 Dec 2026 20:17:06 +0100
Message-ID: <20261222191825.1086039-4-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222191825.1086039-1-robimarko@gmail.com>
References: <20261222191825.1086039-1-robimarko@gmail.com>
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

