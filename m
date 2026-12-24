Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133905;
	b=wjbGdiujrgL4+h9dHgeg6A+fvEYMqhVFXJQQPHpDMbe27WzCVKlYO4+mx/ZvHVRJ7lsu
	 BCfM8bqmui8TAejIj3I6DOQPLpbS7Hl3Sn/TA+3GnyqLIb21Ck3zrI+SiGby9VBVDLYrw
	 nRLPTT+nR6ZRO9F7xtfRkYMIs0SJppfAc+2tZ952EOBozs0I3h1pSpPhEo/3iOz5JwunQ
	 TOG8IAZsb8pBu+4K4+kbeyXd6+wfyBBLA3RjSlyLuh3HPxL26hX1A5lKRrWHY/3fOh6MB
	 QbCxwFUgC3Ctz70AD8KipwrsEM5aisH/86mZN7ECJyp50EpQ69o3vFJCGPFn8GvRI2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=;
	b=TjJBGj12yQyXypcRdZGLMfJ2Th70fCp3Hkq2wRDTqK+13tOC+DuDYp8x0pz2C+I/qc+J
	 /3LoFqAGE5K63b5otP43wMcGqFz3lTLWSXE9SDMDvVawYqX/UHxIRTqP1Ot0+0SJsVouW
	 8QlKAQNxVRTxW47fAGsfdLojTuAIO6gT2WcXLBcGdxU1OzNRoew5BuBA9mpHM0RAPLHsA
	 64zJmEj5dLRRwyAuUmiDZhdgLfVTy/1hgpBLDIj6fSNJk76qEGCw2bk2BnYh8DEv9yzce
	 97hPH2SdMjx2AOzdMgmhxXHrfn342de6w+a050YRhEVYDsPasLMIhc006XHHitkZ+6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6AJoiBr;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B80606A322
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 17:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B80606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6AJoiBr
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1cd844d8719so681947c88.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 09:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798133904; x=1798738704; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=;
        b=J6AJoiBrdeElILsHLtcv6iXysxwKbjxVLjOInBswXHYQmId9zRtrinUsaI8ytXRbCn
         ABv3XwlgAI6pzI3SNUss7uU5Hmdwv9h7z239OPhcAKAcT7ydjsCrMbD1FAv4od6X20B6
         gdGjK/3xIF3mFWp4eXSbhcWxjtZg1A2yFbDYfk9HF+GHACL26E+K8kTp1SKK9bTasdIm
         +RmB//QmgLMq3Ip84Tj6Lb+7Ax1XkUfQT3ZOje4Fl1eYo/Ik9kSuKIGG53E3YfoDnF7/
         Ea+c0n5kV7Yg0wP5Qd6XpL5zKeNAEB1xGlvRB/QEAfrLbPVfvGVUX+JulHcchmfhFwvW
         Dqow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798133904; x=1798738704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uPpXkESONllPcnhHEMXGsZOSLpUzN5WUt9jYRJk9zXk=;
        b=jR0mPOlICgW4h0GgxnkKbzICpOFz1MsWwYfe/c/OWvLTz+GummUhDvmcPWlplmiR+Z
         lkUrye1LNOCvCbR9LQTRid4JkrY8kCJ8QtJOwoTaqtHXJe8sARDvTdsUHnYUYvLKltqa
         +BSvtYfjv7rLOflyUQDwgoQkqnovVZGiul0IEhBVkX4ILR1OfeyKw9Kg5ax0PzMTITCU
         /5XrbmmRtm4Kh5I4UDjuC6AobMJ0Ad9EExc5WwgD50FW35vOBvp6NGaW4KcxotAJLOnt
         yJuOc5Gkyw24NVhc+U8ScbCqu/5JmVH8KnD0qbUySVUSmLBfhGek6MNuCYlYwjxOjftY
         SmPw==
X-Forwarded-Encrypted: i=1; AL+hErGI1gruL/kvT0fee38jmNQ1gFYYHO+ISFRRf46u1eS6r4naLvf7IWZxLLhoo5NKAu+q4W4+wxgk+S1/yd55@vger.kernel.org
X-Gm-Message-State: AB4q+uFMCtrUbDqfXxAXmKUJrkB9n2GB0iL3ysalzz51GaWz6aV2C0vy
	xn6yUH317BPfBrVyqKWxdsbZOAlqRRKIfnccyk5iWNp63igVcX92cJjHmLA0cCdy
X-Gm-Gg: AZFdTZdiYlgXkHfqBmjm3AixdvSKDn36w+OJutgwQ6xNufcwxY4RovJDl8jRSfE3oyu
	3mPxFtWpMZaiSZxIUSuFO+R5gs1DCk5HyMYAWqDr7ony+Zm+NRpKGmWVMZNb3FiN6dWOQuHD2wt
	06fp5PJ9BHBoP/rTyjiUwu/RVb6trTg/SWesjLvQmAQmw9/Ow/H9GuNfmo/ca9VmxzFUTQVpoG3
	fJo5LowFQjPOTfZvkjKp15Y4msK+6XBJgnXrEVS92VyCxpoh3eLWoPmHALocMMkiZ9oh8a/z1zE
	KFOiQK+ESmTs04GSwFSuqKCdQZszT1P13iAFkHjYT76aRFqaYHobBh/U+xRXJtpVvHnBJMZF821
	oFycueXXsQJW5r3Q/qws1OzE/t7BYjPXSylJOXDQBLNv0z+CzzCGfIsTeMBYdUFhLSR0DXCigQc
	2j4Ci6md4rG6wEX8vdjxNfUQOLIsVoZZ2igzBBvmptDtnyr1y2jZ7ykcfZeI56OPzU/aDuzs9ky
	qh5Vt/8ku3qvWQhCYUlJ0gawNEojloR8lDNt+IrfracPKstJ7rTARLXcBbheoU0wDb5asO6nCVg
	VJlZX7ayFlQJTwEt8TOiJ+ORQa/lg1EbXRXfOFiaGCkLmtl2bEXDerRY2g3AWd8uKDPL/ovwkV+
	nB/raDw==
X-Received: by 2002:a05:7022:281:20b0:1c3:4d6e:973f with SMTP id a92af1059eb24-1c9b5ed8760mr8161670c88.10.1798133903947;
        Thu, 24 Dec 2026 09:38:23 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm49907083c88.12.2026.12.24.09.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:38:23 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Thu, 24 Dec 2026 14:37:57 -0300
Subject: [PATCH 2/4] iommu/arm-smmu-qcom: Rename the interconnect voting
 helpers
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-sdm630-mmss-smmu-path-v1-2-59eb5f9fc6d7@gmail.com>
References: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
In-Reply-To: <20261224-sdm630-mmss-smmu-path-v1-0-59eb5f9fc6d7@gmail.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, 
 Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>, 
 Martin Botka <martin.botka@somainline.org>, 
 Alexey Minnekhanov <alexeymin@minlexx.ru>, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798133881; l=2526;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=aTBkXfJgTzE+m+j7doluZDwqI1MeIvlcHsO+D9otby0=;
 b=siO0V5PjZBs4jgMHcn9JuZlDNKQEso/TfUpNHL45l0Y3sBb2tHufzfi3590C+cFlh7Nxx4oEK
 bnHq8S6ObnzCL0aGd1CgfUV9vkIqDI3TwEWTL+RP0iM773D7OlZtbpb
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

The helpers that get an SMMU's interconnect path and vote on it at
runtime resume and suspend do nothing specific to the Adreno SMMUs.
Name them qcom_smmu_icc_*, so another SMMU can use them.

No functional change.

Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 2ea0daed70d2..106dfd4032c8 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -642,7 +642,7 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
-static int qcom_adreno_smmu_icc_init(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_init(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int err;
@@ -661,7 +661,7 @@ static int qcom_adreno_smmu_icc_init(struct arm_smmu_device *smmu)
 			     "failed to get interconnect path\n");
 }
 
-static int qcom_adreno_smmu_runtime_resume(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_runtime_resume(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int ret;
@@ -671,7 +671,7 @@ static int qcom_adreno_smmu_runtime_resume(struct arm_smmu_device *smmu)
 	return ret;
 }
 
-static int qcom_adreno_smmu_runtime_suspend(struct arm_smmu_device *smmu)
+static int qcom_smmu_icc_runtime_suspend(struct arm_smmu_device *smmu)
 {
 	struct qcom_smmu *qsmmu = container_of(smmu, struct qcom_smmu, smmu);
 	int ret;
@@ -736,8 +736,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
-	.runtime_resume = qcom_adreno_smmu_runtime_resume,
-	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
+	.runtime_resume = qcom_smmu_icc_runtime_resume,
+	.runtime_suspend = qcom_smmu_icc_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 
@@ -821,7 +821,7 @@ static const struct qcom_smmu_match_data qcom_smmu_500_impl0_data = {
 	.adreno_impl = &qcom_adreno_smmu_500_impl,
 	.cfg = &qcom_smmu_impl0_cfg,
 	.client_match = qcom_smmu_actlr_client_of_match,
-	.icc_init = qcom_adreno_smmu_icc_init,
+	.icc_init = qcom_smmu_icc_init,
 };
 
 /*

-- 
2.56.1

