Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013966;
	b=uZPo+3XkNKE3XVbCJVp5qQTXboUATbJVQDPPEpzhFtH2Jf3ItyiG1rDa3zB3GDhkhL9X
	 ITKjo3Dfgh31XrZHhIqyHt2xNTiZFm/mJJ0gftkkPhLsnBxzR4/9WCwvjhEnJMjdlQqc3
	 aK5Q4Dm8f1zrXVW9s448XNrZCLXLSOKnPX2u53RvTH64b9Ux1nhn/HRsPTeWIKW31RuLY
	 HnLNCUX56WH5j0WncFTceIJuBkR7j57odF6MZMknf1T3t4J3pNtw9pTSWv1jqARAl7P3p
	 OGmpBgXovmFaAjen902YBWG5q3CSC9Wr+JLodj1MpLEujuooNTGr4Bly7R01bTx6lgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Fr3uDmHBZ1mpgJEDhdfAtRtp4MjByAyc4gXYxq+9HqA=;
	b=GiGnYxuHBoocrGLeEs4D+5h5KJZggGoHMPtDZ7ZEX1uOUxAyDHc7G9qroV2Z4Iu6Um6K
	 cgrsfus13tLc69terlQAVW4nf7sD6wdEvjdUndmnVYVwaighFTbiOwyyn3uaMMinQxFTN
	 wYCSB7XZ9rnyPJlj6XRjl2rUI7EyMtW4BZ4J1pXLsOegE3ye4/s3QRrTWVVeKEeGC+4nt
	 M6e381tKTXSAFDfUA7tOAKpTev124DsiVo9VQrTZ+b2f7GE8hpQ97tpIgK7ifgo1HWnyn
	 r2w7gMlABFkF4EVAI7snT91CfEc6N3FvCspO5+tVT4bcNnB2SOi3iNceppCMVozjlSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FJWt/ziH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O2aH5gy0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7B5606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7B5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FJWt/ziH;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O2aH5gy0
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7qTrR1631311
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:19:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Fr3uDmHBZ1mpgJEDhdfAtR
	tp4MjByAyc4gXYxq+9HqA=; b=FJWt/ziHMWTGotnX3O67gUweMJjwNF2IBNL1fm
	8nutm2U2Vn1fjof3rnLpkxaR2d3TFAnKtTKUJA7Jk8VJ5XvY72V+/X6tf/Bj9tBa
	Ie6fC71CHqjVcY78SkM2t/CI4F8xhC8jK7vQrp/b3MY65oTM7ropqYnJOnEaBMu4
	4U4xWNeT09jOrB00G8yszqBQV855yLzZVoZakaLB/qSsR5OqpQc+k/oLRlt1wxO8
	1C4RFTOHf6uNYplU0uNDT97QZxI1qmf2R9XbC3kPZsAm9oTPzV6w5INUKHDQFpiz
	2ZBUQgMaTGOL9KmcZ3CB1OpniFybYOFIUZM+FPp768mBeQIQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb36rs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:19:24 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f24b1c3349so1043677b3a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798013963; x=1798618763; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fr3uDmHBZ1mpgJEDhdfAtRtp4MjByAyc4gXYxq+9HqA=;
        b=O2aH5gy0Z7oPdo3gRfKFzpaziIRfhrOs1uFixetxmbKJA3m+R7KUQpTU5F1g8VYX4h
         QiFnUgTkccP+ydfGAyv001Xw0STpcdTYEvUqzk/MZoSGij1NmtMuv5c7rmTN0W54T2vY
         wSE03fzwEhbaucLFgGrfptgxj6Oadw1FLzk26dAbpc47li9Ppq4ZY+P4dlEuorypwMu2
         UGBMLbDW3m1u+n5BALreyDhkZek9vUkQZsJ2NQ3ndMuiNvaDUVw1v0xTDrUACc/2Z4rP
         02LQb36CdtgmcEu6Ys3RCm/ZzCHgMOX+lR0Ij3GMl/5zPsJ8xSQ+KAFVkw+pUqwJt4Yc
         ztnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013963; x=1798618763;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Fr3uDmHBZ1mpgJEDhdfAtRtp4MjByAyc4gXYxq+9HqA=;
        b=RgSaHv+B0n0FmBsj7SmTY8k6GHUPau38lGRGp3OkYBP/L2ol+FY9yUfXI1kNBq3wmq
         12a05iAyeV6NytM8ir6oObbDCVm/zPaefwVtdtjUXRAmbRT/BDg80XQj+g45W13zZwZ7
         0yhoffT4s/NUxf9BLjzKWkDZyX30lsJUwyGfLW5O2U/KWYj0Kgagp4B4eHfGkIGkjodZ
         ilYoqucRbnywMv9XwqqAZ0TO0pLd/9oPHiuZic8kao4mxZ6LdXrxaLGwkhzJokaBgCx9
         OZSkwAZvv/vUYJvOC3TVHgeQ8z6QlCiNXlweGNu+wwd1EPpfGzZTL34Xo4n+/UWKT7FI
         bJsg==
X-Forwarded-Encrypted: i=1; AL+hErH+SakmD+/YKUeis2RzJj1PXsIHplUX4xI5CJTVJpjou1G0GqWQRs5K620RRSkDKC/ZjDw67Cx03piwmD9C@vger.kernel.org
X-Gm-Message-State: AB4q+uEr06FBGfMf5OWdLg3vLcl533mi+I4W0co5tQSGIQvu9DYhUTRs
	M0lPdgllCtiMT/gNkNBcmzp7m/ZV+/VLq50o4GqLGzzE4kd9IBWp63xPhnY/m9SkF3PEQuCP85I
	iVBqECIAGHrUQ4Xnw1dSOoXIy7pni6zBSVGR5LVVvHw52Dj705IfVzf3hgod9YD4ocq8yYpvlnK
	VC
X-Gm-Gg: AZFdTZeOvGSYy4dIYeMfwE2pf5TNCuB+qcUxesjXYAp8XgNgXZWmzv8prAnlmTs++AL
	dzUyFyS32L5fuCEPtvKI+0ubgB1GH+1wUFLz9gsmc11PbKmeUMHi1GSYLLA0j12F16TQ3JzTH6S
	5/+sG7DHfg/mz6vVpsNbw0RNC0JS4gSVuoNXl2kLYMDmQ3wDVCbYewTwBfYlTZdR9DAL1JcKcz0
	iqa2u43Pu2WnaWJkp69w4z13+cQ+kj6prJh4rvrn/Cugz+3hyChJzRhmxVVEMKVR/LT2t/wQran
	1Wmm5wdhh+t+QxEwcgWU+X8jLeFAs5m8kdQz89FL6oidLdGzkF7p702f34ZSHgIeWE/LH6cqyWz
	6QMg65XJr96YMu+ePX+xm8aWYb0Rbg5sGnL34m591C9uJVTotp5aXusC4o+AEpE/du1UPvnqe3F
	ittjpaaTFKnNm1aqc=
X-Received: by 2002:aa7:88c1:0:b0:8e2:a121:fe2d with SMTP id d2e1a72fcca58-8f274e26541mr4259756b3a.48.1798013962900;
        Wed, 23 Dec 2026 00:19:22 -0800 (PST)
X-Received: by 2002:aa7:88c1:0:b0:8e2:a121:fe2d with SMTP id d2e1a72fcca58-8f274e26541mr4259731b3a.48.1798013962084;
        Wed, 23 Dec 2026 00:19:22 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm10090631b3a.40.2026.12.23.00.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:19:21 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 13:48:42 +0530
Subject: [PATCH] iommu/arm-smmu: Fix interconnect hooks assigned to wrong
 impl struct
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
Message-Id: <20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAOKDK2sC/yWMQQqDQAxFryJZN+BkVEqvIi50Gm0KxjLRUhDv3
 tQu3+e/t4NxFja4FTtkfovJog7hUkB69Doxyt0ZqKQmEEUcKrR53lB05ZwWVU4rjvLBEMO1L6t
 ITR3B9Vdmn8902/3ZtuHp918PjuMLCn2gb3wAAAA=
X-Change-ID: 20261223-b4-smmu-interconnect-fix-1318a0432653
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Fabricio Akio <fabricioakio@gmail.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798013958; l=2211;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=vYLGuQyurHvPh48dQaxFHMa7uNF1RxnQke4jw7aaoEo=;
 b=LF7dDwz/j2lnjrjtvuPrfoJMaoV3awT0rykrpLoIubIVAIAaaeA2yDRReqH5Fk6dEsKolRBOY
 +Dr/qtTCXJADwsPAR34QQjVT125ltbw3eh0A6TnFyWW8JdSS7owYXzE
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-GUID: OIMSgFAWlpKQzwAflufpUHgI4Am-2J-_
X-Proofpoint-ORIG-GUID: OIMSgFAWlpKQzwAflufpUHgI4Am-2J-_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMCBTYWx0ZWRfX5ciXrpcEAzI1
 2SPdDCOTduF7Nwyb/vUVtKjwxr1yLBPh/xAEjV2yXVHoWnmkX/i0/wXXtQsPIJEV6danM7Ud0E6
 KUUAPmxFhr9ZR2KxanaSh7YWjT39B+o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMCBTYWx0ZWRfX5Mh2F02KhrPB
 3+VRZiyNjafAxLatIEU0Q6p60l9HUmkKKrhkvDxEypgR8vfu+o4cY4rp0MRiHHyzj6VdLIVvnNa
 mUJCp+l0StomyY/zVh9BuNO1hkz6lV5D8bsCxXkgi2QTf1zC95GOQv5+atI4R9Bg4oWeDQfGsRy
 KOF1IX4cr3VxabSG4xBiDQAe011PQINTvvSkQ7ErEy5fpNp/eG7v+YTx7g6z9lVCRhXVSEQuOcM
 8A66iWokxm4uv6qt/j34RQzdhM1B8G8t3DibybNXQ6XyxvAEnjp4pRoDSegA5EZmVLkOQxZN18t
 Zi1iIo7u9xEyRFqmpi959IuQ+3aJj0LXo5xWIq++mwEgUKS9/hY12brBDbX+2G/n+vd37RhsTd2
 2RKxLhNzFvIDIPBlhQgpiHQbDAkAUo+xkdMyCBziOLBZM/RsRDG2VAAT0U/P3hF1Z0veL7Cr6VX
 v+pWPD0s1Gd4WTGNkMQ==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2b840c cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=iSlDzyHLOBV_Snzl0N4A:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230030

Commit fc543b428340 ("iommu/arm-smmu: Add interconnect bandwidth voting
support") accidentally placed the runtime_resume and runtime_suspend
hooks into qcom_adreno_smmu_v2_impl instead of
qcom_adreno_smmu_500_impl. The two structs have identical context
lines for the hunk, causing git apply to pick the wrong one.

The ICC bandwidth vote is only needed on SMMU-500 (MMU-500) platforms
where the GPU TCU is a separate hardware block with its own AXI master
port on GEM_NOC. SMMU-v2 platforms have an integrated TCU and do not
need the vote. Move the hooks to the correct struct.

Fixes: fc543b428340 ("iommu/arm-smmu: Add interconnect bandwidth voting support")
Reported-by: Fabricio Akio <fabricioakio@gmail.com>
Closes: https://lore.kernel.org/all/20261222015853.1089366-1-fabricioakio@gmail.com/
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 583bd58fc7b5..2ea0daed70d2 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -726,8 +726,6 @@ static const struct arm_smmu_impl qcom_adreno_smmu_v2_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
-	.runtime_resume = qcom_adreno_smmu_runtime_resume,
-	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 
@@ -738,6 +736,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
 	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
 	.write_sctlr = qcom_adreno_smmu_write_sctlr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.runtime_resume = qcom_adreno_smmu_runtime_resume,
+	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
 	.context_fault_needs_threaded_irq = true,
 };
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-smmu-interconnect-fix-1318a0432653

Best regards,
--  
Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

