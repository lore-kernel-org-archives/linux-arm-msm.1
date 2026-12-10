Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916626;
	b=l1bxkL5+8SNIXB7zX23fZRveEQyIIMmg019G3l390aepZR/oFyROtjdkt+U7K/gwD9Yr
	 msb3RKvOE4EsVm4pzZ0U3BfbQlqYRBPZG/E+SQT6dqDCVdeA9DTm3l+LqTeaLMBpO6nNY
	 KPJKagxk3qZKc5bljjl3uPoz1cKDadA9jicL17+B1kZGqiWoaY5/WukllQbk/29dYax9S
	 7PJ9SaVvndCovIs6G5BYTDs3xUsvwnsAYIA3UcitpnSYi3phJNiGFq/tf2+/tVIY9BBtG
	 +PgXvKpIkE71Vw+5NJK39rc4s+gmR+9NoXaDVahN0M7kCvFdB4bwl3TXBmjhgWpAMMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916626;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=;
	b=ClkdaoQ+ZTGv1xzITDkj8s0iezMQjiIWZ3sLVFrUHk8ENJGWlnG96+CCyu7LMwsE2cCy
	 y1pFONesr6z8nZE4TWB0/14jf/z5+WzkArY3WHCDf5x7qX9lpOtaHMeGrOqW3xj9uZhbq
	 ZwfoprLbo8ATL7mI9SX1+dyUfEQMFLno0Pn8GvaZHxCIjOClDKbUYdttmNCxfciscJbn+
	 VSk67VgDoBtZ56qBca/LDQhJh03rKoAAjPrXMY0vY7evqfj4T4YtMMy5Wl8OG2I/mbf92
	 yXFFSI+Om1fASIYRQTgerfJJ1fR5CqY8aqdcREMG1fiZ/r7giykliWOANT0hKDj/Lqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJALn29H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZBKqAm2z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC064606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC064606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DJALn29H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZBKqAm2z
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADrxmO1715471
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=; b=DJALn29HNx8pHt4j
	V5kTEk11rm0HEaslfYz/64Ok3MR32MTT1nWFtIFy4SOkhJsNNLv/FvSOtvSXM7o2
	fPpy0ox4zq5lCCyTmR93soUIeNjoHmkxIPjL47yPWBnMuUYlKMxJ8hi2EFH3x2+G
	JspsmirPlUcOi6Clblf2vYAu/RY4n+r38h/8ZfCywSmGluVQTKGDfYYDro0efmov
	o5zS/r/9dDUQDf7usxGUynFFionylTdtfWdhkN7Lr8wKGVrpgHvB68mThqDuI26Y
	ugec1za0u3AbD+7JxmUZtMmHGNS2IL7MXoW9yWg1+J+13bhKlCwTqbESGEk9g5Nt
	3v7cjQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd8f3v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:30:24 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0a55e4b4so394498241.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:30:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916624; x=1797521424; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=;
        b=ZBKqAm2ziQlrCPSv2lW699pobrEA18L5/D1AixEDfFr11w5tok151BrmVsQVEsMyuD
         HTvwjg/gm7TXf38vWKUG+C3NSr5Zis7CXzuk+15TqMKucuOr4Oz03bM/N1jaMqZl5NeD
         lMOgWlOfUUNQOJFQo/JaDr/vtQUc/LwxpXRn2tUM1y9h3QD5cIdcwlq1og0OZ/Q6tJfJ
         d1MaDXBAexiFTqlSY3fi2unPdoPkwrPOUoJG8+62mwBM2DjEpQDpZmqCO9Gv0mWi5jBO
         /1zL5Vc6TMQX4Oxu2xw6OyU6XXs0o0ga4Rt2Jh219EtZBSf9H4SLC3Jyr07/KvQv1KrM
         JZ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916624; x=1797521424;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ny8h8kvOsKkLPL2JV38LVb5MzyE/c6QS0yvfjjwlypY=;
        b=Z+2uuqujsUwFu0I+VyMEOYEUIMP7PG0mvUNnJuvE1NWwNoK4/IbgkOwydqte17cpaQ
         duUL1wd4WcyJs1xrK2hR2ghviF71kf1puJbFXC98lnuc3E2Ngdp+An+A30AVMxtFjlBN
         pJsjpkzkDF/EMWMvmUM730Prl1GHG/z0uHr+zxyuBLezDJxrAokAniaA6ViCKioMB9Bo
         vhrhEOsFk5O9dQDRoipqYoSv147uoAZn+yryT8V0u2UdkORbv9wAr5WkFs4nGC0FMwEi
         SZ4wN90aQEd43X4jwS0jyGFIPoqiCP6m8kKwnEXMXnjKcYWITE6gInWArSUpsYHXyXkq
         4EaQ==
X-Gm-Message-State: AB4q+uH2H9+4zWbQBPxw4aiNdy+m8OtXrdbRIA83E2gZTarG8CS4GQSP
	9a81lNKlqy9XCKHtS5YiV3HPqy751GllpsMu4rSYUn/skHGXfRJGCSlXLxmTSZquNCfgrClLf1n
	f49bNcY1pdIpcamRH9Lo528/e0kSBoNI7AfpuXGGACeCqWj64RZQ0i3GPiCnUP0lk35lg
X-Gm-Gg: AZFdTZcuqPkfC0xAkNo4KoGOWuhx9hsJyUkv26B0NUdLjvc+t/dlvmIO2LAuvSwdsXn
	SEJ5cq86ndyVgDu4IqODr/DxfsGLCj/YKbJQeHowc3l2fXiCHgeZc3bJXTIfgAxm7A5iiDtdnuT
	Z+49iIK1TRUiwzQtPJE36Zdjd44/S8sLxq5irwRnlq8xoZXrZ47A6ZCWVBjccNIyOYPHZosZRLy
	TL+2UbzSi/m56PzuQtsKwy+J6WaQs8LxJkaKIrK9yZWNctUEfQcTTkUl88BMv1Yx7n7dkLbosEJ
	PfWpr8UHRCdivvt6de57/js3Fjxbjy5hxBSd9+p9uQI8HxRkXKAw0nS10jyWrYb4W3mPl26BLhB
	oEreiNVjjmahrVMg3PtZvBg1dpEQqjHD3i5EYogCrK/8FSsmgYNowzN05
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id ada2fe7eead31-7db49030c30mr3575974137.26.1796916623605;
        Thu, 10 Dec 2026 07:30:23 -0800 (PST)
X-Received: by 2002:a05:6102:4191:b0:7b5:4700:3a6a with SMTP id ada2fe7eead31-7db49030c30mr3575899137.26.1796916622903;
        Thu, 10 Dec 2026 07:30:22 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8656755f8f.15.2026.12.10.07.30.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:30:22 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:30:10 +0200
Subject: [PATCH v2 1/2] iommu/arm-smmu-qcom: Program the GPU PRR again
 after a reset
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
Message-Id: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5879;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=M2XCSLlhBeD2oBbJANNxj2KBxtXe/+vhC8/MMafVEW0=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGsWJUMMaSHXMmGz6RY72IDIVvRj2HEKFurfYi
 1NsU6C9VH6JAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxrFiQAKCRAbX0TJAJUV
 VrsfD/4r9eYXmF6HY2/MXLzeCUzXmkqXJwmBa/lUZu/qVocTJJoQL6iqAiWmPt7EZtRlYTU49K1
 RqlSKV4TdOWVxkMhwTRDnJg72d91QGo+7DKYo02yjzbka1abY7yHxMzPtJ+34GpMEC3PBOS6kt8
 HvimN+xHKceyV1s9cyi7FueJvBYfGOLs8Wwd7mxvIDc4Lghc1DMqp/PhbTAPgrJK6b9/AmIv/i4
 kdVU5rsn4cy/slgD9yKFx47yBS8V1dJaTRFpc2f5qPzFvcRVVj76gQBkI1xDVnaPH6lJPMkSSu6
 otyacJC6Mipjr5tMFKdWRer2bd9le4KqNqNO0j+HPOWyAW2yrpA0wR4lQpj3G9MNgpDumXmSj/f
 LAKwDP0o/J9RDm013XbMEz+odOMkTqzEaAHt1X6h6fC1VLrWqow3OEUZsgVObgKOMJujKdhhepF
 39MGP64gg3u8s3tG8hzMfPgn6TWdtTTOJC+5LNlUe1x17tVRqj43wpQ2tj2aOWAKbUb0rIkaOtY
 zAhjdSZn8jsembjW5ZmIa4GEegF4yfQLtr9FGnL24XxkWSKWoUsZxq6YH57RWogxAyFhWoTw1s0
 7MAIX/U3ybjxwcwGphuwJiRG32h9qztbHVlj9nAeNvymHPpQZbhT0j2nHudilu5hlLECHrxMP6j
 F36e8uTtkaDAb8Q==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: vTnX38n_y8sUpf05FAAhxEHcbIPuegvi
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ac590 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=gYX0rVpIFdY8DSuIfjUA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX/OZp89ouiz+W
 h/I6tZg0PNiJ10L40sxvgCYmRZHNN8MARf71F2BkQFeiVGdFv4Y7IwcBBl1HGI5ZhrS/wDcT2+f
 k90ZdYQnb8zaLK0QCYx/a3NwzM0GGg4=
X-Proofpoint-ORIG-GUID: vTnX38n_y8sUpf05FAAhxEHcbIPuegvi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX1CvARzPBlYro
 rQH4WW5T2zwJ4q2895EE6d6/NdviLkyceo6YIYio2ol/l2HNWApnL1WssaogHA4/TfdZB04tbzF
 mOMJLsxEjCiJ8bslboL7Y7nCxsCHmwq886y/Zg5EKOwlHU52JNNFIcLdltv2OEsvMjL0Nt31jPx
 XoXcZq97vzW3XD+0LKOwNks9T3Amanh3AWchgawyVFDUkS7pXmqCh9QPMOB8z7+LFILEcZHpP/t
 790CO/E8OfM4fXn778hC32RU+j6haZOPOpJUfTGIc6M10QJ5GIpkC32JkfYZuNqC5Ke3fg5/JLr
 2k36OG57dDg4CGRY/9nqT17cLmuLFKChZ66NKNs8jDzw8Img27OmesT/zxrtJ27fE21nc17lulC
 0A1g6Mzg+pDdqIKs6KdLVDC2+2yl8basSq35IkxTFHkMu5M5MMPS/suEcWMybPdFhf22mHszhjY
 rNDBQ9iEhv5dfPZplpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

The GPU driver sets the PRR (partially resident region) page address and
enables PRR for its context bank once, when it creates its first
pagetable. Both live in SMMU registers, which are lost whenever the SMMU
loses its state, such as when a hibernation image is restored after a
power cycle. arm_smmu_device_reset() then programs the context banks
again, but not the PRR configuration, so the GPU accesses to PRR mapped
pages fault from then on.

Remember the PRR address and context bank, and program them again from
the Adreno SMMU reset hook.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 93 +++++++++++++++++++++---------
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |  3 +
 2 files changed, 69 insertions(+), 27 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..10b13767310d 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -177,44 +177,59 @@ static void qcom_adreno_smmu_set_stall(const void *cookie, bool enabled)
 	}
 }
 
-static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
+static void qcom_adreno_smmu_write_prr_bit(struct arm_smmu_device *smmu, int cbndx, bool set)
 {
-	struct arm_smmu_domain *smmu_domain = (void *)cookie;
-	struct arm_smmu_device *smmu = smmu_domain->smmu;
-	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
-	u32 reg = 0;
-	int ret;
+	u32 reg;
 
-	ret = pm_runtime_resume_and_get(smmu->dev);
-	if (ret < 0) {
-		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
-		return;
-	}
-
-	reg =  arm_smmu_cb_read(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR);
+	reg =  arm_smmu_cb_read(smmu, cbndx, ARM_SMMU_CB_ACTLR);
 	reg &= ~GFX_ACTLR_PRR;
 	if (set)
 		reg |= FIELD_PREP(GFX_ACTLR_PRR, 1);
-	arm_smmu_cb_write(smmu, cfg->cbndx, ARM_SMMU_CB_ACTLR, reg);
-	pm_runtime_put_autosuspend(smmu->dev);
+	arm_smmu_cb_write(smmu, cbndx, ARM_SMMU_CB_ACTLR, reg);
 }
 
-static void qcom_adreno_smmu_set_prr_addr(const void *cookie, phys_addr_t page_addr)
+static void qcom_adreno_smmu_write_prr_addr(struct arm_smmu_device *smmu, phys_addr_t page_addr)
 {
-	struct arm_smmu_domain *smmu_domain = (void *)cookie;
-	struct arm_smmu_device *smmu = smmu_domain->smmu;
-	int ret;
-
-	ret = pm_runtime_resume_and_get(smmu->dev);
-	if (ret < 0) {
-		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
-		return;
-	}
-
 	writel_relaxed(lower_32_bits(page_addr),
 				smmu->base + ARM_SMMU_GFX_PRR_CFG_LADDR);
 	writel_relaxed(upper_32_bits(page_addr),
 				smmu->base + ARM_SMMU_GFX_PRR_CFG_UADDR);
+}
+
+static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
+{
+	struct arm_smmu_domain *smmu_domain = (void *)cookie;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(smmu->dev);
+	if (ret < 0) {
+		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
+		return;
+	}
+
+	qsmmu->prr_cbndx = set ? cfg->cbndx : -1;
+	qcom_adreno_smmu_write_prr_bit(smmu, cfg->cbndx, set);
+	pm_runtime_put_autosuspend(smmu->dev);
+}
+
+static void qcom_adreno_smmu_set_prr_addr(const void *cookie, phys_addr_t page_addr)
+{
+	struct arm_smmu_domain *smmu_domain = (void *)cookie;
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = pm_runtime_resume_and_get(smmu->dev);
+	if (ret < 0) {
+		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
+		return;
+	}
+
+	qsmmu->prr_addr = page_addr;
+	qcom_adreno_smmu_write_prr_addr(smmu, page_addr);
 	pm_runtime_put_autosuspend(smmu->dev);
 }
 
@@ -608,6 +623,28 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
+/*
+ * The PRR configuration is lost whenever the SMMU loses its state, such as
+ * across hibernation, so program it again along with the rest.
+ */
+static int qcom_adreno_smmu500_reset(struct arm_smmu_device *smmu)
+{
+	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
+	int ret;
+
+	ret = arm_mmu500_reset(smmu);
+	if (ret)
+		return ret;
+
+	if (qsmmu->prr_addr)
+		qcom_adreno_smmu_write_prr_addr(smmu, qsmmu->prr_addr);
+
+	if (qsmmu->prr_cbndx >= 0)
+		qcom_adreno_smmu_write_prr_bit(smmu, qsmmu->prr_cbndx, true);
+
+	return 0;
+}
+
 static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.init_context = qcom_smmu_init_context,
 	.cfg_probe = qcom_smmu_cfg_probe,
@@ -655,7 +692,7 @@ static const struct arm_smmu_impl qcom_adreno_smmu_v2_impl = {
 static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.init_context = qcom_adreno_smmu_init_context,
 	.def_domain_type = qcom_smmu_def_domain_type,
-	.reset = arm_mmu500_reset,
+	.reset = qcom_adreno_smmu500_reset,
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
@@ -691,6 +728,8 @@ static struct arm_smmu_device *qcom_smmu_create(struct arm_smmu_device *smmu,
 
 	qsmmu->smmu.impl = impl;
 	qsmmu->data = data;
+	qsmmu->prr_addr = 0;
+	qsmmu->prr_cbndx = -1;
 
 	return &qsmmu->smmu;
 }
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
index 8addd453f5f1..c4b6944eaf0e 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h
@@ -12,6 +12,9 @@ struct qcom_smmu {
 	bool bypass_quirk;
 	u8 bypass_cbndx;
 	u32 stall_enabled;
+	/* GPU PRR configuration, to program it again after a reset */
+	phys_addr_t prr_addr;
+	int prr_cbndx;
 };
 
 enum qcom_smmu_impl_reg_offset {

-- 
2.54.0

