Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117897;
	b=f8fbAZpA7i1PnW6rHgw2CVlj3U7WK0WKwWTlVrzvCjq/A0I/XKpBJynlatukt3DGzRtH
	 bYWGa/Cg7TVHafItCDI/5NZFreCjdWM8td4snvog90nkrZiG7OgFUixiMJlYgQuN4uBMH
	 0p0EzF+/iZqwc7wj7GYsaR1w9Oyp26WBoi+v+c74cJhBpOozEU2Xc0iPLcJTSNwCf2x4L
	 Z/vT4adHU8yFyhGG5rOx/BnzY+n8YIpHcQm3SAjOL+3MoeHDo5ZJXT0bm1ESI1D7wygnf
	 BlGye7FSv3gxe5dGe41T0FCREr+WX/PJpu6xH5rk2NHIzQCo200Elj51cNz3NwgKGdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=;
	b=QP5PMxOQhFKA77G1egUMl1TxIXBPPr1TCEvCBU2nJP656YAEfDDRFHIf1fq8wSw3JLG/
	 JiQLxWIRNQbNECebV14hmTKEooZ8EQluM3e4XnmJ2GLJzQdn9InIxdqWpkdgLmbU8wnox
	 VATjEhwoEau90pAs3XEiPZ+MRRaW2KF0KIOZaLQdJCqdwz580Kv+xJrdHgira5oy+2a05
	 7EKdNjQrmXdwsbOzhpGrZ/Ass6RHIJNwO58zJkA0xGVvbqjouq1w/PDHdsK++ko4RL30g
	 uPlra+WjDg01Ntmqwx4VcrkbOgwnb6oe4YQJH0NWjb2Zune9iYSe4K4Iul+hXulLoGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAiKfgUp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SRE1lznq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD028606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 09:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD028606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KAiKfgUp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SRE1lznq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18aL3U851513
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 09:38:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=; b=KAiKfgUpQSrKe8mX
	KwVQ0qjA82GLIFJMqVnqVVF0oiUScnSz6tOMiJD7TEw7T77OWHJ9F+FXijHb+DfT
	AZR1mSM+I5bIGBakIQA6kAYjteXvzVv2I81fSJfcnCL6S+NpCrx8CeRQ0sfsYdD3
	wZuRUtwMWfQSH7hxaBvWJp+JStYZlH9MhD6knr54TRYwnt2Qyo0dgK9P59BS/csC
	3oTf602nIKqPQ/2Tb7FcntwGaDIm/w8uB/sw8Lcy1rqoAvQ3vxCFpClqW6KLUvmW
	npqQ5CAR8fXYwIXD3D3lsqJYQR9L6oBdmRVuh+iVMTc9+r82XGMnWUymL+3Mkn2e
	6n1IEA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg892n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:38:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so8840887a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117895; x=1796722695; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=;
        b=SRE1lznqw8YMpi/M08mCGJ02z0FDG5oWFT0Kxttrk5Wjt+qRjUwt0ReWxlMrBpUijZ
         R2YkguCNJK+kkwwo3xyQma313pwah0Rd+8Rd5WUYuiED4FBXsdjquo5nunNFXsYtG78g
         C3WMXc1TDi8MOTiO8g99Q1crD0yxw+mY6dVtKT8YdvLWXf3PssNYsuX2yIDatkA6pKmE
         NuZ4JfQUI8QBJ3FzDPTO2ohCTn4a+TGJGCuQyZDnkbIN0JtWe7j+EUhhhUiZaR8RZzHD
         bU+/tsJbGFf1arYN+LM7JaMJamL79zYvkw/+XhDCkpLxPWsmmxYTMBLQ+feiXrkRIB1t
         sfmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117895; x=1796722695;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvKMzeq4tV7kYBXFAb6bX+3z/BmbmaBVV1vFq7H/gKM=;
        b=a3UPS5LxpwSIBuF9JVGkx6pqJxL+JSIA20k9P+Odh1mr1a2+zdAuBDc/k82QB+8ukE
         iqIpT62d3NvAhk44ayQywBcXOHkDnT/d/iZ9zgsRu7kJV0EJ3YkDcEhw12yt0V3fLOzu
         V7jWbRnGSrkhodDnqLzs0ZeeT6ljhdpatNl6Vda5pCUxZUgjo9nePgfeEf0yrk7Eldii
         O2P8S2hRCj/8+XC1XnvFbxbe7W+pGHQbo34kav6xjiREdO3b90gm/8rXlHqe7pxVWOtx
         HLkY9uobBzBryrq8eBOwePObeE1k52XgDXx9lJ2NPeLC6e2TVKBwtCdmJGQuy7C65Ln/
         Kg3g==
X-Gm-Message-State: APuU4Z9mY6AWLgKUQQ/owi31LTEN4XA9lO+DF8tSnT5XQHo5wMVZecfX
	6ekA7vJLTwkLQq4VYXNaWsPYO70wyMMraikn75nUL5TeMsDHesFwKxTN9SEw+eewdN5IrW2upUF
	ssb6ZxPRF3j94SZy8vDbuUotz5d3pLtHIsmtjYZYCJVPnQxwJA1DJ3vKkwEqGIW41g0JE
X-Gm-Gg: AZFdTZeHITV6PxIaIi86tteRUr7a/TnhckTi5TKk+BfmYF8NHpLZL+lH+VSwJLRyYDk
	Dkt6I1pOsadQQLtq/wEJ46G8rSktN7WPURHCChl+X2v5Ic81vx52zLwwD0shemRqRpwV+kuK2q5
	BOJuxRW1EY6SNVQ7tJHPXPBPJ5XGxeml6BXU0oPwFBTxeYWi3FGExJT9X2NKHVTv2AsSKrEMfRl
	xcXI70eNyHNLWXUrQa50Q6H+Pdq1d32ltnJSj6xt0/Bp7DIk89U6zgMqCU9g1iuNawcDpQEr0YH
	lqWZokeH7nsvWEcME6xpGb+n+BYLTD1SNrk10/gS0r2fgdP7twiuIy2d/5rUzUZVyUaFrCN7A2I
	P7iAtPmENTI4XqiR4AxBvejSltHfIHQtckSUwwT27ntgjsOESKMi/AG2xhdpccUUt8F2Y3Ry+xF
	ZEpjBVOnU=
X-Received: by 2002:a17:90b:1802:b0:3ab:de4:7fa5 with SMTP id 98e67ed59e1d1-3b41c95b11cmr34364600a91.56.1796117894736;
        Tue, 01 Dec 2026 01:38:14 -0800 (PST)
X-Received: by 2002:a17:90b:1802:b0:3ab:de4:7fa5 with SMTP id 98e67ed59e1d1-3b41c95b11cmr34364582a91.56.1796117894238;
        Tue, 01 Dec 2026 01:38:14 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:13 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:07:12 +0530
Subject: [PATCH v6 2/3] iommu/arm-smmu: Enable contiguous hints for LPAE
 page tables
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
Message-Id: <20261201-iommu_contig_hint-v6-2-674811c372d5@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=1087;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=0dTCZyn3KmGhOfTb/L9msZ3A7LqbRFYQK2yLu0PHZ+g=;
 b=8cA91RVWHcjPEdEU5BkdSF6+gmGF21UZfJl4aWsn5x3x09us3+zRKFjKSzSzaYQti/+r7C4Et
 Rl0XEHEDmxJCydNum1EDURm6IYsbcekwqNYHwjEKjUtDbnju3A6u9T2
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-ORIG-GUID: zwi-ZKMXplt-kME2KJu5ikLq3RmVFf9e
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0e9587 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=KX8Zrc-ST58giZvJJAAA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfXyetkQS3GCh3D
 TLe9V3UqsUFwvgiWyXpNeTkSg5GuT8BIk3ovaOHBi0ys6bxARmhxIlwsrXF0HpeX7KKAfPRnATV
 dIG1T+iNxZJMBwXhJm5veKniDH6s39Ibudu3F3IkTgiDcqkEiBEDAPsmnVaywLnn1jrbTzzXdpm
 CYqoE6LMyVz3uG/4HoH79TwPtaj+C+VMz0jQrUTTDYhxNw7LLlWkKslAsqW7zF8R8yWYJQXD9ym
 qlvIs6p0ItqaRm8bzTrtf/glpVR0OCdnEcAWCtZKXTIFBBFwuZxdLFf5Xnpv8i2c7M7pcO32w6j
 h0rVPS7I1yl9fsNQ968FZNy3xK9pr+VH04weTrxcd1VgGbYAUsNLubUZijp4dgi+yr82MAkji5f
 P7dAmm3it/bPnJ3ewkfcYvaI9BuDYeQrvXMebEDNleiWZMhOYgr6pgSBIuvH+zTyypcctvSStkx
 oNoBeSgxfz/xeTvrZ6Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfXzt21wXOsI2Zu
 NMUgqjI/8bSOKuTcuu8O2JFKj6fg4BHVyFWO8uyHVZ/uFgJS7BL6zvy2XvYeAKxxL/cKrCttXCb
 kpywXowPvn9RXnmC1JZlnaIPZH4potM=
X-Proofpoint-GUID: zwi-ZKMXplt-kME2KJu5ikLq3RmVFf9e
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038

Enable the ARM LPAE contiguous hint for page tables used by ARM SMMU
v2. The LPAE allocator derives the effective CONT mapping sizes and
publishes them in the domain page-size bitmap.

Restrict the opt-in to v2 LPAE page tables, leaving SMMUv1 and ARMv7s
formats unchanged.

Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index 889a0966d36cd..070804139f8e7 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -822,6 +822,9 @@ static int arm_smmu_init_domain_context(struct arm_smmu_domain *smmu_domain,
 	if (smmu_domain->pgtbl_quirks)
 		pgtbl_cfg.quirks |= smmu_domain->pgtbl_quirks;
 
+	if (smmu->version == ARM_SMMU_V2 && fmt != ARM_V7S)
+		pgtbl_cfg.quirks |= IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+
 	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, smmu_domain);
 	if (!pgtbl_ops) {
 		ret = -ENOMEM;

-- 
2.34.1

