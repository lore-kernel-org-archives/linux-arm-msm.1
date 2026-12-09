Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815118;
	b=5ZY4eLeJCwVxme8VXZ8X65W4w8wtSu1GbLFKcXJbgwCQ6kgGChn3nhHxsfvBnbzf2QPw
	 iCXwSGqbCkwzRxC+Gbb4r+pVybLAHdofOH/Z+LdjpZiq8aJ76WnTLDWW/d5fr2cdCR+rc
	 3HfUN628ACG82IsbgWNU/qwBFaazKjmACGL4ueMED5m6x+yoPN30jj/6rtFMzZjTlCn4f
	 UqlUehde8BCL9F/PrwzqF+nC1Owa980Hk6FDbZD1bVf37dP2VPtClhRMY0BBETm/KwEht
	 UheE15AZoIM0FK/ab9nU7GuBPA86ZLA9FWZMByE/NO8ymYS9/ahkFKMy7cunjt/UNOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815118;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
	b=esKDVRK0xe9wEwJHDAfLVAVn5pl4gO7LI2mjT8SUfwKl+ZB1gW6lnl27pC2GN3o1x+q0
	 3Wku7L8fBGtMXovZmovI+Uch/9l2k6OFfOfEBu2G8iDzUlsJR6rNHF9yeAVBe27PpaLV5
	 SBgC9LcnG7GqMWHTZoYr9QJpWAsqDtpfgOUr4vX21J+nkgHM6mLDgThbsEZqIl7/lpiTa
	 gjcPoOcP11g6/Sr05O2ouLWvXpc2fBgohQdTAFtUyzcNbwEoJ7+Cscx4LGRF9tKGdi0tz
	 MzYxEjUgeI8v+XBb3kxgNmQMFW81fPBx/gpQo9yEiDO1MSnIqiRHDKGZU+hLEfU4wuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImS0hR7j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPO291di;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3764606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3764606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ImS0hR7j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kPO291di
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATADV1101596
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:18:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQl
	I9TP1+7Q=; b=ImS0hR7j3NhBDdlDJvWkfHWtX0rirBEx6SSVWjLOt0tt3jRYypQ
	GLCtTLglddHHEBpeTndBJ0khzT4yLTpFg4AV3f6nU1RzIKN+w64S9b0uVlK+PjMz
	vy2CHnhPlYbK/9hxr++nTaPccyBmxgS6mV9650hZDeaCs95C7qMsZPX8N4qcSji+
	fQeTlBuJgEmCfpP4IXeSfYFUZtlYqgxltdxp9EfCBQ5vvokaDvWwY6GpyNH7x6ne
	SG0HQWBARqbwuD7Be/UAPq84Ab2s8KovAEsRfXSmN5WqlW77ejTFygvtxrotYZjy
	XjB6E1hJKI1UrlvV1db+mAbKPuG6DKVmINg==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh932t6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:18:36 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-55bf11583d9so902292b6e.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815116; x=1797419916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
        b=kPO291dit2bSxMaKEr7B+CaJu6CJiWbM+ckIQPpbsUFWhA/w9cFwY8ytvH+5znZjrm
         nbZFL1zDGUKhEYrP5iMsd6dLwg4N4ktD9SFxsMCstdxakgGKndvJE3KcRWBZIlJJnDaZ
         o1PyHY2js9yYNEF8nxgfl4dR9n6gl3fskU85qVsY3OgI6bhdJNyq9sYNqruQJv6ZpVIl
         iBBza8EDWfJAQGmPk3GR9DYh9erajxIXG00/BLSQ46eQLFZDcdpiRes1Nac+RwDIDFNt
         donJVV4wzd9cGF4N7m1Do6wn+oxRCXITyxT9HgIfIOZ0HtV2t4v5Q7y5v6HGwynHUzWD
         k0zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815116; x=1797419916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U9FBaWilqJGDsRXiMuFGl/M/YNkGrWXmBQlI9TP1+7Q=;
        b=zDSeVzL0jqcbXZkoVWOz4KFnjThdc1aWnLL98CDbxpHECtcA7HbEAjR0pjKsx6fxLC
         XwoALKIs0SyJ4rwjEpbAM10i8iWdOG+LhXUTkPYotYg8nEVERt20YvJeIROAHSdMd5gI
         pGyebt7UIBYmbW1KuGCQTPU5K45wqc0B++RmEnQ1YDic0Cj8y8zdLlnBrPXnC3HpAhZm
         iVhKYOUsDTyeY1lpcoD4k2Ak+LTlxQQK4OyMl35jnoeKfP3nOUeI75Q+3WwODeByz09v
         tR3gijAbHNIOUgrFapaxVscJzHdrpGrNaH9EGqg01XaWp86515Mwcxo6ZtjOtS2TIhky
         jWMw==
X-Forwarded-Encrypted: i=1; AL+hErHWRwZYD3NO0NS+FRSPRTL0KY7+WS4AByr/3COa2YqhzhVoLBT4gCDLtSyMsLSwcteD7X7hcSVYMkBhNcyO@vger.kernel.org
X-Gm-Message-State: APuU4Z+yyrrjTnHGJasfpJUahtmrgEBkNvdsHdttbaJo3XK2mCpGZZz3
	rqejbW7IygQb3nIuxRMTkLe5nZ90pacKvv60DNXdnqRIHisPX9VL9rDbyiGjyUBLcRGrylIfc61
	0NmJyKPt9xvcP2H1kqQPuG92MMcWSvlueZPReyCv1PgGOr+fH8bdKI7QFpVjxpDOXau/j
X-Gm-Gg: AZFdTZd7dFx1VY7FBdWplGBklbbLueYC+ZB622i018kz2U8dVq0/A9zVm/uTdf2SI4L
	NM2f1s3VYDElSTi332yO1ntwWpKEyTmkeNqGOqBCCfh6UpsSU2mIwxI1qrLZqpIIJevQDfxil7O
	pBXALxJamv1at0+7FFbKmSPDvLS3rcBDdTAIiUZABNz67twjJcPN04680FaVdXZ9ueEJ5kdWZbe
	4VxVeuLI+8K35eqw1muxJ9q8Y/324I2j0l55iWTAeqVFZP/8tLTvnQ4TvXPVLyypI+4r4Ily7Ir
	naYtVrt0D7BJTE+mrWfjexX4SH24YNhlgP+niBA/4BFqjjyIPlrOn7nknG7NvEUL2nyMAMc1I/s
	DREilRWjE2Psertsyu9I7RZqWWdxuFO5NJ5RYehka5imjm5DI+DQHq6zHaa47KKhaZolBK4ttpZ
	SfFnLJQhzvg+lA87FmwFI0s4ywIA64h84hBWyK+w==
X-Received: by 2002:a05:6808:199f:b0:4f1:5068:b93b with SMTP id 5614622812f47-57f7ade736dmr4309208b6e.14.1796815115927;
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
X-Received: by 2002:a05:6808:199f:b0:4f1:5068:b93b with SMTP id 5614622812f47-57f7ade736dmr4309180b6e.14.1796815115462;
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f96097180sm1368324b6e.13.2026.12.09.03.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:18:35 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: thierry.reding@kernel.org, will@kernel.org, joro@8bytes.org,
        robin.clark@oss.qualcomm.com, konrad.dybcio@oss.qualcomm.com,
        dmitry.baryshkov@oss.qualcomm.com
Cc: vdumpa@nvidia.com, robin.murphy@arm.com, m.szyprowski@samsung.com,
        sibi.sankar@oss.qualcomm.com, linux-tegra@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] iommu/arm-smmu: Zero the extended implementation structure
Date: Wed,  9 Dec 2026 03:18:24 -0800
Message-Id: <20261209111824.3059787-1-gopikrishna.garmidi@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b19390c cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=MvQxESXISQyttu3FnhAA:9 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX9Ju6wupSIQSP
 c/Is9nU22scUGaL/bE6fGduR2uGDc0MPqkyeUNmRg5o6gUM2sr12yYKtb85zVavaPZC8jySOWiN
 pYRL4eR9TtEmamE1sMg2aBlbhCXEkSQMJOKvfZlt2q1mCabQACnnaBLgHqg/6pUXnAytHKXmcHR
 88cBQ8YQIV+z+wH4EZKUkt/NpYHImzhYcJScAYzCJ/0FtVXPNF8jnH56GXgrfh6by2kNdRq/JH2
 Nx1ObtM/v6ReToh2LA2w6F7b825wlvhBGXygG7mN0KXrQ6GRN5IrshPoM1uugVoJ6Fm2qK0RY1V
 H4Hb8cpz74CzyZaJym30Jfhu0OnHCn5asb/Gauq/eezOz2Rh+xdQq3qNPKFHo61oqJoGDK5guQx
 DVLOaFtjTl5NvAoqjyl3+ATpLxOfT9kh2a+z9weGaBF49tZadAqXvznUO0YxlqsnzXoybEYr/jT
 hID3S+iAwBWfyLMwx5w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX1NJv/nQxkHhz
 Qd7YTEfcPgAqPVYDujkNspygEplpb9LWe3snqHSxguQGlSrrKAxFgqQku4xmuq0wRVAIXPx+HLO
 v+DfjkVnFYjaRA+XPcyOYPSBj5B8oH4=
X-Proofpoint-ORIG-GUID: Lt5LnTxT0VGGhB3N6F0MbUpmMEpGxXZ6
X-Proofpoint-GUID: Lt5LnTxT0VGGhB3N6F0MbUpmMEpGxXZ6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090041

arm_smmu_impl_init() implementations grow the arm_smmu_device that the
core driver allocated with devm_kzalloc() into a larger private
structure with devm_krealloc(dev, smmu, sizeof(*priv), GFP_KERNEL).
krealloc() semantics only preserve the old contents, the added bytes
are not cleared unless __GFP_ZERO is passed.

For the Qualcomm implementation this leaves bypass_quirk, bypass_cbndx
and stall_enabled uninitialised. bypass_quirk is only ever set, never
cleared, so stale slab contents can enable the S2CR bypass quirk on a
SoC that doesn't need it and rewrite every bypass/fault S2CR entry.
Garbage in stall_enabled can set CFCFG on arbitrary context banks.
Whether it triggers depends on the slab contents and size class slack,
and init_on_alloc=1 hides it.

Pass __GFP_ZERO so the new part of the structure starts zeroed. Do the
same for the NVIDIA implementation, which follows the same pattern.

Fixes: af9da91493e5 ("iommu/arm-smmu: Use new devm_krealloc()")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c | 3 ++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c   | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c b/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
index 2fce4f6d4e1b..818807e46cf1 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-nvidia.c
@@ -310,7 +310,8 @@ struct arm_smmu_device *nvidia_smmu_impl_init(struct arm_smmu_device *smmu)
 	struct platform_device *pdev = to_platform_device(dev);
 	unsigned int i;
 
-	nvidia_smmu = devm_krealloc(dev, smmu, sizeof(*nvidia_smmu), GFP_KERNEL);
+	nvidia_smmu = devm_krealloc(dev, smmu, sizeof(*nvidia_smmu),
+				    GFP_KERNEL | __GFP_ZERO);
 	if (!nvidia_smmu)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..a369d0a1578a 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -685,7 +685,8 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 		return ERR_PTR(dev_err_probe(smmu->dev, -EPROBE_DEFER,
 			"qcom_scm not ready\n"));
 
-	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu), GFP_KERNEL);
+	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu),
+			      GFP_KERNEL | __GFP_ZERO);
 	if (!qsmmu)
 		return ERR_PTR(-ENOMEM);
 
-- 
2.34.1

