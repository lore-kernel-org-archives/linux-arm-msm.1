Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969191;
	b=dxeoXUvdaZ6xgxriNZWZHN43eUh0nXxKKkw671dSMzDpjZBTxb1wnGFiE0A+zHggYhAa
	 N0oNNVA2PBZ+OpYQp6AClRfOOUQyYm0a7T6i8dxYy04tOF8shJpMC4MskJ/5F1Q/EEI3Q
	 HSnqGuuO4eYfVmvWoBAzmfhxHUkxgGDHjt0yWG5kXHysz8OPyukV7QgnHtPfV5Dhdknd/
	 VoU90x7QQWniBPKnbSjgPh82IBS3jczWIUvL4hLIHrqtG+n9YAk3vSfoTjOt9k1vvOS0Z
	 DXf1ZsQkQTq+h9QtutpmuPvAqbCL0a+YqrmbvkDqF9x69ta1YhStN5o/Zhwm1yHNyZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969191;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1OihrjE/7A=;
	b=oyTZpoH41XNSne3gSilkScElhx1XA7BxKiRjHVR+Bvk97fXZSawa88Ly0uaNjwRX14Qj
	 GMZAlEvqKZGmfotYOFNJc3GBRbGmqlDQEam540ftL5pnUWBrr2YSaUaK+2fcsaunGUf78
	 yZeuLzZke8hBzqJrBic45bodM7K1RCasL8GEGMNmHbzZmcBVJkpriQ19Sh/uxmX8a/faN
	 dZzCXsMNAjr200CdACJv3LwCGTisY0naRSxCSz48fB5XPB5riabApKDbJOM9JXU5ITWOb
	 S/02nr+SG86nf+CbJHs3y5yf7HoF1xNM0kB5Xc9SNiC/FzZBR+qd5BWnK4L7+KinxBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RF2n9J8T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j3yX8ngJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03FC606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E03FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RF2n9J8T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j3yX8ngJ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u8Dt1847462
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:06:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1O
	ihrjE/7A=; b=RF2n9J8TokEsajfW1SVrNzHAgZCUjqvXIa4H4EYCgGWRUzB4ZsF
	6iBn2k/NQmdMSAx05nXO+x78waRCD+DCNdKttdPPaMficciAXU2Z6brlQTDuDNDA
	GRpZte7rmsXOiZ0bLOHzE8y7EgHwK1AU/RMX09YVGEftuuGNui6oz6LZPbZY2ZgM
	MvixosXjEafN70KtKn6tUa4yAjSg2OaraxNNupovZCOByhMGS6/CXjJRehJ4zTrx
	G/wLVY/8nNZrkhinLngt8rz+I8ouY6hMGqSpDpxJ8MrA0WPjZmHkGOZp8Q+9hJXJ
	M96aWjwmaGTvgTcalWSuHaJHjZaC00X9PBg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb9276-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:06:29 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso345678b3a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 22:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796969188; x=1797573988; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1OihrjE/7A=;
        b=j3yX8ngJYAd6WIyMfRX5VbNyp9gdpu3RTgqU/YawgRJcQNjefdShMHtCUM3hyUX3+M
         oZ5zJV/wYd8q6FMw+ouUZGQQG9ca60gxI4G+QCOHNg65ga0bbtS3C/vgNT79dTIoZoVi
         NlPyF6BDMo+ZP+VydhyiuzKHknd0Dqhedu8p68DEfB98DtpSR6QwJi8zzHoChcU63nTo
         Cv7RNGDaR2Sdc4GhjmzOjeEuDzEZ7p32kxYaLasymtYnxVwEJBJ77DeMqWlQySQ2QWiO
         w5d0JPXbYnK+EhP9msO2I8fdfhtY7CAGKQ02aBhZJcfmaj+e+QlAcRsOVtoNsPmcJPiw
         /Z3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969188; x=1797573988;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1OihrjE/7A=;
        b=XhGGhd8QDsvE2xh4XqQazSOeMCMI+tExnJxV10dNV87d1rD6mwQSBinTud9/GGrter
         1n7LbkU4gGbxDc4tF3WwTUR4xUtPFWmMdG9nxEXbJ16HMlX3VaVud0br29d/PBXCRf7h
         gOOZpOGsVaMxQ3Ml0ibCLx6nSrKYoTIibCEQA/HJjtMWP/Yhvycj1SuC+3iDD/2VKc1t
         yAQeDotNiSm+v2lRihsxXjoPe1pUnRK1dLVtP1ewbtHdDn7X7hCdDk7XvmyLN2sj5a7l
         XpMq+4RkOptEqGIovdXDsfJPpiNcQ2MqdCZzaA8V6fXghup/Ts7Oe60wLLLi9ZfgcrZZ
         tpLQ==
X-Forwarded-Encrypted: i=1; AL+hErEkn5gtYKFYbSpFDOWWuXXkYcBVfFWDJ3ySBNKV8czs8lowrMRrQDAxKNM9nWaZR/3Cs7ojQ/DJH4ZzHs+P@vger.kernel.org
X-Gm-Message-State: AB4q+uFU3ooYFF7QWxLFN2gPQEc7kCrgMsiwYinuLjhabbEW+Cui+X4w
	W9hQP0c8VJt5S2lR/Lhv00U9fEYTKfNqG2b2VN+wnDgT8VlhpMRaXh7Y8IvUSMYNQ2wI8LE2DzL
	M8ypgBEBc6dAOdtxl/ygeBMMxCq55kl7d8Xmn9KdPeikRxj8a/cOzyXL1dYVrQNz1NLV5
X-Gm-Gg: AZFdTZfUXiTHVBRRgXXFBdTHMVuZMLorZLvfPVQV+v19dLoBNLAL0GBdKt1G56qghFa
	lfvPzQnWyNcLKiV/O5EyGy3E125dbsx6W2sb2QxS8WW6d6ycXTBTLJFcPDUAZtauiXoA4IpYInY
	5qYdgD7uIRXpD1FCWXaVMVPFesMG1cvGi46593+ateV3ZDcWIy2LmH6kaJFk0P+nobfDdpyNRfk
	EUUWZ/uqyv2Lgv+8yHMBcbZzfEgi74rrZu2DGeFRcs5u+YyaDiMFj56X4AJc+ubLoCpI8eqwS0L
	5V/v4tR4FBnI5dpWclSOe4cfgKqWNRFux5emGoPhaNLWBZFMkF1rWclORttKaMOB81PDbymU31o
	k1e+PfkB3tuGKCpsxj5Rall/kfQCw3xffJtJqW5xQzGfhI8GhOlCW6XGUijz4axQRRTVkXlFYBV
	y7pCrOGH1fYyrvzLVxEElW8T52umUNBQrNzKpG
X-Received: by 2002:a05:6a00:14c9:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8e7c7ab888amr1684133b3a.30.1796969188494;
        Thu, 10 Dec 2026 22:06:28 -0800 (PST)
X-Received: by 2002:a05:6a00:14c9:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8e7c7ab888amr1684098b3a.30.1796969187980;
        Thu, 10 Dec 2026 22:06:27 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e92sm857259b3a.12.2026.12.10.22.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:06:27 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, will@kernel.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v2] iommu/qcom: Invalidate the same range on every context bank
Date: Thu, 10 Dec 2026 22:06:24 -0800
Message-Id: <20261211060624.4095162-1-gopikrishna.garmidi@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX+Mk7qd3pzL4/
 eFIv3BWBJRjQLywybdJSM+aMv3peC/6W2UPozdWHNujInVpyeDxweSIBK5+OqLZ5pJebvZ8HQ+M
 L38vhM3ObSGDBnBl5cqjk7i4Vs1atGs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX2hDWCzKFdpVr
 wfG9m2JT0t5D10O3hBLIMBcg/KOg+aiRSQBk0u52Imv+nl4D0KX9j45gBtsdE4oQ9kS/u/PK1br
 Xdumwyb2AUt/nak9QS0WfllKGsGgbHoY75ARTJyWGCPTKvfz0igxN5hiP3WzroZ97yoAE/Q+3MD
 meAFPx40VDChWH+ZxB/q1YlVvAa8BCv4gXKf3P37I/Uz/EDRmuGxjX24m/9J5eWQYi7eY2i2xTz
 UAymeGA24cVoSMrV8Wz1Ff1hAoSVUeQSV6nlMGlRVJj/sbP6yWLLk8lRLy0G6cGuWEUD8yDDU27
 KZ5sTrAQEXQ+GDEef89K6cbBdsat3u61kQrUQY/36yR3J22C9p3agFDID7PmSXe/6es6XV6GT92
 NTTzlY/eMQVPkRnY3q/3CDX6M+yRu+/a/EzjIwdvE184B3lSZSp5ZR6MLCVHee4r/pqkkhnKZPx
 xGkKzkboZAOHaoN7PzQ==
X-Proofpoint-ORIG-GUID: YfI5clssMVkqJJrt-5zliaVSfBRuQwt8
X-Proofpoint-GUID: YfI5clssMVkqJJrt-5zliaVSfBRuQwt8
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1b92e5 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=WsxGCc7Tg8e2odjc1tkA:9 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110024

qcom_iommu_tlb_inv_range_nosync() loops over the contexts of the
domain's fwspec, but updates its iova argument inside the loop: it ORs
the first context's ASID into it and advances it by the invalidated
size. The next context then starts from the end of the range with the
previous ASID masked off and re-ORed, so it invalidates
[iova + size, iova + 2 * size) instead of [iova, iova + size).

A master with more than one context bank therefore keeps stale TLB
entries for the unmapped range on every context but the first, which
allows DMA to reach memory that has already been unmapped.

Use a local address for each context.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Changes in v2:
- Send as a standalone patch instead of as part of a series, since it is
  independent of the other patches
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 96903cd9cfc2..c52e7a9f8233 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -156,12 +156,13 @@ static void qcom_iommu_tlb_inv_range_nosync(unsigned long iova, size_t size,
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 		size_t s = size;
+		unsigned long addr;
 
-		iova = (iova >> 12) << 12;
-		iova |= ctx->asid;
+		addr = (iova >> 12) << 12;
+		addr |= ctx->asid;
 		do {
-			iommu_writel(ctx, reg, iova);
-			iova += granule;
+			iommu_writel(ctx, reg, addr);
+			addr += granule;
 		} while (s -= granule);
 	}
 }
-- 
2.34.1

