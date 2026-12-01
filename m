Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117894;
	b=ZDod8wWynRJyHn1KQgrx2WbPInEmuZkr4NQvjNKdoejOoxqRmh/eTnSd/AgxiWYYecBH
	 7l0Unc/uzcIATRBxMJFJdNwpd1egw97D+dnRjOm0QeVmGdizxibn9HR8GFrwQMjNO9dSU
	 0ouTzcTWHxGLi1UQ3cX18ooivBcl34V2mJrY9PR2gBGo2C4eGd5LKqgrXrzcMmUeGIO5e
	 OLKakNLx6xMw5oR3nottfdCEDvXGMmkL087MNC4DKu+S8Xx6gqMAI3lOP5i4H1C4ueNCq
	 r++CbRybXjMXFZK6ShbL+F98tjcDW+rt7bY7ipD89W5TRmxg75l2RTsvqigXYNNGQpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=;
	b=xTs/ZW9oOx0y8AdHq8qbyNFF80AQQyAD6M67rZS0Zt6cZINF0M63xn3ZQVmVQT7Mm+GB
	 xgQArnHOD0f0NubPHmUOz8H6cHAz1F1fs7K8FvmT0dByO/TgKYQP/70E+0xJBtn2jNE2f
	 PCkZkM2bE7GhIWgt3ujrBXwhxBhr6r8oWpM40xGu9JK95pxHVuy/Z1B0/lwJw3C+zXDXD
	 +fBv/weo7+Cvg/NxPrSGU0Vi59MrgcNWkBD6EXvc9d6+zFTpCjHG95QdXTTBcq9Ag+KaP
	 MnVB6gy65xWFt1ysalI29p7dPM7TU5L0rSaQcdbioD7jXspRkAIwBiHrzU+DSvTXBdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LUsCNlAL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aty0IdGQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C43D606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 09:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C43D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LUsCNlAL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aty0IdGQ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B157TOE3936118
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 09:38:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=; b=LUsCNlALJLi4RIpj
	O/1QopMaF+W8fhmvkMeAkzWKfuH+t3n30hJUFH+FBqv3uJoRR+vQLZGRRN30lsFQ
	NnpoeVA5ndOMH3DbWiajG3iT5RL8ENFrNzs1NX3vTwNQEJxwCB/OIHB90+z25uK5
	gkdQofOjM7kKDAoMNN+YQa5ZVsTcMPyq86u7Ne/TreBbL/GI70YxrEYM8a+FBUxw
	QicFgSjPME26BJmlVjQ1tWtZndO9Xb+ybt5bZ4PWR9uK53XpNSsS70CA+dKVhZRm
	7PpN1JWHqCtEabDr2kcntgMKGyayBY1LDi+etobX5RO12bT9uhGD037i0eubYsx/
	0Xup2A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth13at-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:38:12 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5a5c05993so357743a91.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117892; x=1796722692; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=;
        b=aty0IdGQzUSmGy/H0MROxUpjotiR0zwobDyaxyzBRYY93+qMId41aq8sgCWxOsP3Tm
         a29HUU9eQvmjSkSgHyYApNNpN1dW31NQkIEBJyXrOooimNA/qmRRB3XclbYR4WccWuOU
         khhSnPkNLX5+5DVE+tQ1BJuPk+V+DyyqQ82zc3eER9KPZ9DTuOs7XIhaJVs3BGHQwZ4P
         aA69w8erHV+STNpbrbtGt5pKZZzrj7JoKIma7K/QhKWHogsv9lnWwkSgLvykAnAGuTF+
         AEvoL3jFAu4ESN528Bp2/T1j83xGZEEcqSwComZVAc/nA/tenBRUqFCJVFr9hrwk4HJb
         vMIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117892; x=1796722692;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhk2wHPbsn0RMNXTqvvgBKtx2D++lnZStvlPiOnvZHo=;
        b=zc4hv44nZQJ3F2PbjpF5yQtv/Rb2xUWSv0kISige2a7MuW5RyC2Y+ybcrMj52LFa8B
         Be0sahZ7jZCUanCwDFLs9kz4F3R+UHgZeAv1Ke1X+9omu2u1oEUS8th6VfPQ0a7/v3rQ
         ljuZ2EQQbFZccYHX8qJhkld+BCCJu54DTXElg8kTbnhjQnc66u75zqdoBFfaqd5bhiIo
         X6ZzBpsiZNsjy3d1LUm64P/4AEsROerbqrxn9a9nTu8dAHsL9xjxhgxqiRZkqExfbVD9
         X4STBROoWKrgJzYbzNi0nM3fh4KGyhbh79iZNhUcjeEu5HpJzK91Ysuj8NZqU0zxtM/y
         3SRQ==
X-Gm-Message-State: APuU4Z88eiVItOVSENAgyxI6rqWvNx6LbUWloRAevmmjjxFaki91t/lP
	l7naob68jKa9o1dFMOGHaZRDZuc3vDq5n7gY44j90JW6Y8K+s9VKDn209O4HuO2K2J201QvkMga
	NxF5txs1MEXhSFaCS0jgtbvPOJA5bnXNWBsd4GfuD8N8ezo/MAcIo26IRf9BUlZrHVaHsuf5sea
	Lr
X-Gm-Gg: AZFdTZf5lBW9/xJh9F7v9RNPs5gash6vf9RdO3CAyc9WeJqG9T/fp757RbdZ75yW0pD
	JUSCLoD3B2A42U36pPL5XiAcvVM89FBznkrPTO6pEn5NVz2GGjqLGBVu9DTW4eGlNV6tRvrSA6U
	Eq+jCgPh9wAxH8cOzqk8efNxjBU1HZuouCzMGG2KOkEFtEf5lyCl6KrKUQNVzpBl1dQeRBB27f3
	Mgc7CdrMo9ynsl2bJf0zEoa0hnj8NujJxVA9ppmo+QixZnQbwy7Dwtm3wf93mT9oQx2YRuAk8bI
	QEfCsWceAYLWx0EAM/WQmrEkSGeyY+3QNGi8kNy2EjNEtrrcQQgLk1fubHs0zx7Jk2ycsShsTH4
	BXu5TmoBplogAFMyceQWcgFkzGcc+jDw994j7mJWOCbbtPNlBvC657JSZyQDIAdb3R8Yt1A7Oc1
	OhmKgB7NI=
X-Received: by 2002:a17:90b:3d92:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b41c7b5de2mr32227743a91.7.1796117891566;
        Tue, 01 Dec 2026 01:38:11 -0800 (PST)
X-Received: by 2002:a17:90b:3d92:b0:3b4:a63:d581 with SMTP id 98e67ed59e1d1-3b41c7b5de2mr32227715a91.7.1796117890965;
        Tue, 01 Dec 2026 01:38:10 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:10 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:07:11 +0530
Subject: [PATCH v6 1/3] iommu/io-pgtable-arm: Add support for contiguous
 hint bit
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
Message-Id: <20261201-iommu_contig_hint-v6-1-674811c372d5@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=9746;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=K4ej9VjMMoRH6qxKBUZRPQhOzZXwm57Cl9QImP5xg+M=;
 b=RZdO0yG5Fe1ggx5faVwXbY8G6qUcvHdwTiRvTEADg/DSIO+UOg9NxKs+aewGdvOx+V2KIQRnn
 +lTNbvxu1LiBUGwKBmeP/qgDHFxXk/Zvi5DSwgcoVgdVNMLhLG1qoEO
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-ORIG-GUID: -PXa_CoLmC0OwJIO5xih_zWxmL_uxayf
X-Proofpoint-GUID: -PXa_CoLmC0OwJIO5xih_zWxmL_uxayf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfXwR8fMrnQjwyV
 cXgkBz3926jJXlmf95czf7Y55Un/h2Z8o2DpE88huXee4WKrRCndB8O9Ll+Zh5C46wXYm8n0dmY
 1anNIkk7bxN9gHkqiamEn0CQdcq6+cU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfX54qZfjFkccY5
 ftan/2vx4RK99QA1Gtx4tWpssJSAMXOVsMeQBKMCm0mbsm1JCwqWp6WxaSkAJDATeElg+BYuYIG
 7Iyt3/uNFMxvQuxN+AP/ZeIxtTwrKT8rVCPmu8Fx1BC1O+Ss3P9H8wwab80DV1UBYk5BmYDEutV
 /pdBveWoJrHAkLMMmMkAhNLc1n82VRKsuhqSVl5AFB1sXGD3eXgrOq9wff4WjPQul1pM69z2bNE
 O4f17NJPO1C0AoLwL1mFPEHzugbqCgjd5PGhrCoFvilY289hcqCbQevbQnE2vzv5dbAg66JdlQj
 Yh131yesTs4PuBa1prFdmggjZlW/yX7HA6yMMjJFqQbokKO6Yr3IB59ySJ/rBZkkwk1QPbqAedV
 RwOU0cZjZT1dAYz6pP6ViX/+VPmtSbkuhBmB9BNPWp7XJYACseeCAUOD30NCjsm+/l8pezZmOfb
 1IWAV59NmAA3BeJTQaw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0e9584 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=xNxtku1TxUzYbYIa0HgA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1011 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010038

From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>

Add opt-in support for the contiguous hint (CONT) bit in ARM LPAE page
tables. When a naturally aligned, contiguous range is mapped using a
supported effective CONT size, set CONT on every constituent descriptor so
the hardware can combine translations and improve TLB reach.

Advertise effective CONT sizes in pgsize_bitmap only if the caller selects
IO_PGTABLE_QUIRK_ARM_CONT_HINT. The normal IOMMU page-size selection path
can then select those sizes, while io-pgtable-arm expands each request into
its native leaf or block descriptors. This keeps unaudited consumers opted
out.

Dirty tracking updates individual descriptors, but a CONT group requires
identical attributes. Therefore ARM_HD takes precedence and disables the
CONT opt-in.

Suggested-by: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
---
 drivers/iommu/io-pgtable-arm.c | 120 ++++++++++++++++++++++++++++++++++++++---
 include/linux/io-pgtable.h     |   6 +++
 2 files changed, 119 insertions(+), 7 deletions(-)

diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
index 476c0e25631af..333343084d70b 100644
--- a/drivers/iommu/io-pgtable-arm.c
+++ b/drivers/iommu/io-pgtable-arm.c
@@ -86,6 +86,9 @@
 /* Software bit for solving coherency races */
 #define ARM_LPAE_PTE_SW_SYNC		(((arm_lpae_iopte)1) << 55)
 
+/* PTE Contiguous Bit */
+#define ARM_LPAE_PTE_CONT		(((arm_lpae_iopte)1) << 52)
+
 /* Stage-1 PTE */
 #define ARM_LPAE_PTE_AP_UNPRIV		(((arm_lpae_iopte)1) << 6)
 #define ARM_LPAE_PTE_AP_RDONLY_BIT	7
@@ -453,6 +456,49 @@ static arm_lpae_iopte arm_lpae_install_table(arm_lpae_iopte *table,
 	return old;
 }
 
+static int arm_lpae_num_cont(size_t size)
+{
+	switch (size) {
+	case SZ_4K:
+	case SZ_2M:
+		return 16;
+	case SZ_1G:
+		return sizeof(size_t) >= sizeof(u64) ? 16 : 1;
+	case SZ_64K:
+	case SZ_32M:
+		return 32;
+	case SZ_512M:
+		return sizeof(size_t) >= sizeof(u64) ? 32 : 1;
+	case SZ_16K:
+		return 128;
+	default:
+		return 1;
+	}
+}
+
+static bool arm_lpae_cont_size(size_t block_size, int num_cont,
+			       size_t *cont_size)
+{
+	if (num_cont <= 1)
+		return false;
+
+	*cont_size = block_size * num_cont;
+	return true;
+}
+
+static bool arm_lpae_cont_enabled(const struct io_pgtable_cfg *cfg)
+{
+	return cfg->quirks & IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+}
+
+static bool arm_lpae_cont_size_supported(size_t cont_size,
+					 const struct io_pgtable_cfg *cfg)
+{
+	unsigned int shift = ilog2(cont_size);
+
+	return shift < BITS_PER_LONG && shift <= cfg->ias && shift <= cfg->oas;
+}
+
 static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
 			  phys_addr_t paddr, size_t size, size_t pgcount,
 			  arm_lpae_iopte prot, int lvl, arm_lpae_iopte *ptep,
@@ -462,7 +508,15 @@ static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
 	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
 	size_t tblsz = ARM_LPAE_GRANULE(data);
 	struct io_pgtable_cfg *cfg = &data->iop.cfg;
-	int ret = 0, num_entries, max_entries, map_idx_start;
+	int ret = 0, num_cont, num_entries, max_entries, map_idx_start;
+
+	num_cont = arm_lpae_num_cont(block_size);
+	if (arm_lpae_cont_enabled(cfg) && num_cont > 1 &&
+	    size == block_size * num_cont) {
+		size = block_size;
+		pgcount *= num_cont;
+		prot |= ARM_LPAE_PTE_CONT;
+	}
 
 	/* Find our entry at the current level */
 	map_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
@@ -660,12 +714,23 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
 {
 	arm_lpae_iopte pte;
 	struct io_pgtable *iop = &data->iop;
+	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
+	int num_cont;
 	int i = 0, num_entries, max_entries, unmap_idx_start;
+	bool cont;
 
 	/* Something went horribly wrong and we ran out of page table */
 	if (WARN_ON(lvl == ARM_LPAE_MAX_LEVELS))
 		return 0;
 
+	num_cont = arm_lpae_num_cont(block_size);
+	cont = arm_lpae_cont_enabled(&data->iop.cfg) && num_cont > 1 &&
+	       size == block_size * num_cont;
+	if (cont) {
+		pgcount *= num_cont;
+		size = block_size;
+	}
+
 	unmap_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
 	ptep += unmap_idx_start;
 	pte = READ_ONCE(*ptep);
@@ -681,12 +746,25 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
 
 		/* Find and handle non-leaf entries */
 		for (i = 0; i < num_entries; i++) {
+			int cont_start;
+
 			pte = READ_ONCE(ptep[i]);
 			if (!pte) {
 				WARN_ON(!(data->iop.cfg.quirks & IO_PGTABLE_QUIRK_NO_WARN));
 				break;
 			}
 
+			cont_start = (unmap_idx_start + i) % num_cont;
+			if (!cont && (pte & ARM_LPAE_PTE_CONT) &&
+			    (cont_start || i + num_cont > num_entries)) {
+				WARN_ONCE(true,
+					  "Unmap of a partial CONT IOPTE group is not allowed");
+				break;
+			}
+
+			if (!cont && (pte & ARM_LPAE_PTE_CONT))
+				i += num_cont - 1;
+
 			if (!iopte_leaf(pte, lvl, iop->fmt)) {
 				__arm_lpae_clear_pte(&ptep[i], &iop->cfg, 1);
 
@@ -724,7 +802,8 @@ static size_t arm_lpae_unmap_pages(struct io_pgtable_ops *ops, unsigned long iov
 	arm_lpae_iopte *ptep = data->pgd;
 	long iaext = (s64)iova >> cfg->ias;
 
-	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize || !pgcount))
+	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize ||
+		    !pgcount || (iova & (pgsize - 1))))
 		return 0;
 
 	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_TTBR1)
@@ -904,7 +983,7 @@ static int arm_lpae_read_and_clear_dirty(struct io_pgtable_ops *ops,
 	return __arm_lpae_iopte_walk(data, &walk_data, ptep, lvl);
 }
 
-static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
+static void arm_lpae_adjust_pgsizes(struct io_pgtable_cfg *cfg)
 {
 	unsigned long granule, page_sizes;
 	unsigned int max_addr_bits = 48;
@@ -914,7 +993,8 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
 	 * translation regime for a particular granule. Aim to match
 	 * the CPU page size if possible, otherwise prefer smaller sizes.
 	 * While we're at it, restrict the block sizes to match the
-	 * chosen granule.
+	 * chosen granule. CONT sizes are added below as effective
+	 * mapping sizes, not as additional translation granules.
 	 */
 	if (cfg->pgsize_bitmap & PAGE_SIZE)
 		granule = PAGE_SIZE;
@@ -943,8 +1023,25 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
 	}
 
 	cfg->pgsize_bitmap &= page_sizes;
+
 	cfg->ias = min(cfg->ias, max_addr_bits);
 	cfg->oas = min(cfg->oas, max_addr_bits);
+
+	if (arm_lpae_cont_enabled(cfg)) {
+		unsigned long sizes = cfg->pgsize_bitmap;
+		unsigned int bit;
+
+		for_each_set_bit(bit, &sizes, BITS_PER_LONG) {
+			size_t size = BIT(bit);
+			int num_cont = arm_lpae_num_cont(size);
+			size_t cont_size;
+
+			if (!arm_lpae_cont_size(size, num_cont, &cont_size))
+				continue;
+			if (arm_lpae_cont_size_supported(cont_size, cfg))
+				cfg->pgsize_bitmap |= cont_size;
+		}
+	}
 }
 
 static struct arm_lpae_io_pgtable *
@@ -953,7 +1050,7 @@ arm_lpae_alloc_pgtable(struct io_pgtable_cfg *cfg)
 	struct arm_lpae_io_pgtable *data;
 	int levels, va_bits, pg_shift;
 
-	arm_lpae_restrict_pgsizes(cfg);
+	arm_lpae_adjust_pgsizes(cfg);
 
 	if (!(cfg->pgsize_bitmap & (SZ_4K | SZ_16K | SZ_64K)))
 		return NULL;
@@ -1001,9 +1098,17 @@ arm_64_lpae_alloc_pgtable_s1(struct io_pgtable_cfg *cfg, void *cookie)
 			    IO_PGTABLE_QUIRK_ARM_TTBR1 |
 			    IO_PGTABLE_QUIRK_ARM_OUTER_WBWA |
 			    IO_PGTABLE_QUIRK_ARM_HD |
-			    IO_PGTABLE_QUIRK_NO_WARN))
+			    IO_PGTABLE_QUIRK_NO_WARN |
+			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
 		return NULL;
 
+	/*
+	 * Dirty tracking updates AP[2] one PTE at a time, which is incompatible
+	 * with the uniform attributes required by CONT groups.
+	 */
+	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_HD)
+		cfg->quirks &= ~IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+
 	data = arm_lpae_alloc_pgtable(cfg);
 	if (!data)
 		return NULL;
@@ -1103,7 +1208,8 @@ arm_64_lpae_alloc_pgtable_s2(struct io_pgtable_cfg *cfg, void *cookie)
 	typeof(&cfg->arm_lpae_s2_cfg.vtcr) vtcr = &cfg->arm_lpae_s2_cfg.vtcr;
 
 	if (cfg->quirks & ~(IO_PGTABLE_QUIRK_ARM_S2FWB |
-			    IO_PGTABLE_QUIRK_NO_WARN))
+			    IO_PGTABLE_QUIRK_NO_WARN |
+			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
 		return NULL;
 
 	data = arm_lpae_alloc_pgtable(cfg);
diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
index e19872e37e067..016fc1cf1de9f 100644
--- a/include/linux/io-pgtable.h
+++ b/include/linux/io-pgtable.h
@@ -85,7 +85,12 @@ struct io_pgtable_cfg {
 	 *	attributes set in the TCR for a non-coherent page-table walker.
 	 *
 	 * IO_PGTABLE_QUIRK_ARM_HD: Enables dirty tracking in stage 1 pagetable.
+	 *	Contiguous hints are disabled when this quirk is enabled, since dirty
+	 *	tracking updates individual descriptors while CONT groups require
+	 *	identical attributes.
 	 * IO_PGTABLE_QUIRK_ARM_S2FWB: Use the FWB format for the MemAttrs bits
+	 * IO_PGTABLE_QUIRK_ARM_CONT_HINT: Enable use of the contiguous hint for
+	 *	page-table consumers that have audited support for it.
 	 *
 	 * IO_PGTABLE_QUIRK_NO_WARN: Do not WARN_ON() on conflicting
 	 *	mappings, but silently return -EEXISTS.  Normally an attempt
@@ -103,6 +108,7 @@ struct io_pgtable_cfg {
 	#define IO_PGTABLE_QUIRK_ARM_HD			BIT(7)
 	#define IO_PGTABLE_QUIRK_ARM_S2FWB		BIT(8)
 	#define IO_PGTABLE_QUIRK_NO_WARN		BIT(9)
+	#define IO_PGTABLE_QUIRK_ARM_CONT_HINT		BIT(10)
 	unsigned long			quirks;
 	unsigned long			pgsize_bitmap;
 	unsigned int			ias;

-- 
2.34.1

