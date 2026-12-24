Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106404;
	b=SYYpvcs5MZ8ebfvBo3kOSBJ6wc9y2bZk7mdUx1q7K2enLy6U5CSS/QH+9ElP42USAOZE
	 pnmwk8WEe0ZsW9zlUK0Ag8mUs5xuGYFTX2WCSFZTbkWYX44/icNiy/AGuN6n8KuiTDNUy
	 7L3x3o6remyTGLlBbaokZLNK4ZegscioEkB1FElFQ0sEqHCvNso+HToymu5+HDflF9XTU
	 TZepJ6/CO/cYP30pzMbDrgKyygJmy0Uc0o60OwwrxnTBkE/JPEMHcuhf4/hxlfmEBuSRc
	 kvp6jg87lvxPlEwa32wq19lEqIQbtPZE7W89zeiaL/bak5rjV74hjw+jnETu42JYxPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EHS4Xx6hbuc22/tAtcLmUwStaI9vfiMr1CE4og4e/Ew=;
	b=lEYYGrY3VFwyfs5sLsPJBK/1E0Y/EiLI8emOX1dy4bC+htUG03qjfNKnNXCHAsewROO9
	 konh5EvhzS18o4aZRSaqT1TxI7Z7WTRHMB3c8Abz5A5V0QaXpsFH7zCHbCmKaWdZwFFRn
	 dypqOKZ5WHzuMBLTIoX/okOZiSP1IPWOk9IGQgu6wD4b3bPMjovzfn4UYdTtPi7jSvuVo
	 vwzNv1r2oNzLn7VKGFa85keIjnmg8W57Z6/QMht0MsZAc8f2EunIGiM1XIk63lSke6SA9
	 2u/j0Ate0FwylfiyOyMUCWjqkhHaS02WlQpwZJ82dfiMQ9cNThQUvygZvF1GrxsFpSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ijCgPZnZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gh9a37lD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BBA606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23BBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ijCgPZnZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gh9a37lD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93qGf008966
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=EHS4Xx6hbuc22/tAtcLmUw
	StaI9vfiMr1CE4og4e/Ew=; b=ijCgPZnZfQKpRL9REmrIrNBoJDdGdkcAbePTFd
	txI+BcUpT2db3w3zHps7AwY6foMKKssorJ5qg4RcdXavnPH/slr7Tm4WFX6e1yLX
	otJmLHg4jiZm5cdePjc2GTNsW5+LEeLgJVS1co+VYGzFuvHH/9b380rbCAi/Touo
	+ZAiZ+VsEw4fI9IusIHwa63uKT4VL0H6MrHloSJ7XAPtxL5d5HLVJqKG08BIu4c+
	cqC0yr8EdMOFI3K3xO9JWlQ5RLYLLio/saigIOLEhtoqOwoN5yz5Q9njP1xyIQc/
	rxmNFhhlMpPs6+LIOCW0P8GpexcZT+U3MEM3w4G0+LVbuU7g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbcubjv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:00:02 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f586c53ab6so29290465ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106402; x=1798711202; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EHS4Xx6hbuc22/tAtcLmUwStaI9vfiMr1CE4og4e/Ew=;
        b=gh9a37lDs582GUNVjOJZMGnUI6J/EymTPRmPIZw6flepo3amIp6/wwENuKst3QU7l1
         pt4Wao3cUwkmCSL7V6Rxhm3IkvlnDl3JG2XwWeEONzXMc7zEpEL4JHpMmhMZBotyfDNG
         isag3O2qgu0zQV7/v0K1LmqA4GdQlw4bJzh/cwDnjlbToIV1wF7ep0ge+tFtl18owbrI
         EhoKNLOABcj3j7mvhjMaTD3GGQpHFSerrYdqHUAckkoWK1X2Hpmd3Yv3n6lwZFWZStYA
         wXCxoOdo37GsO+cC0vPtxRNR6ZvApPW/vlo6ycuEDJPrCMVpcnj37U1jBiY36o6Ak6D9
         O4hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106402; x=1798711202;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EHS4Xx6hbuc22/tAtcLmUwStaI9vfiMr1CE4og4e/Ew=;
        b=MAsp+fTMH3YAifr6p9URJCJc+Emo0UaCTDFiZKaXlpvx/r2C3ko70nWSb1GNpRFAYO
         hbNuBON7+vBoWbRaBtxF2AuPxJaxaOBv25O46J8+yOAW9rTh24bgiZJNzbTYrxbwLJYB
         4PfPQWNT5jSU3pYZpHN/7Kmd5y0lhJpYIQ3f0GYaPwljiiP0OInFBq+SGcq8p+gIxZEA
         548dcEWM/romi+TIPuKDgqbwaicDceJTOm1B83aUNm2XbSlSewvxuAfVLgP9owLk3MZu
         NsHn0yMvzcZEffRlaBlEF/N2ymsnMoVYjH3JVQhEfKUmiHCVx2Lk5pmDe1iAj0mR2WRz
         7h4Q==
X-Forwarded-Encrypted: i=1; AL+hErHIfisXJjfSGbdLutAiMI9JDs6NUXVgbW9JPNo1KhwDV2WvBs4e31FpxsxCQp+Qvz7sMbTj5xfr8IElhl5j@vger.kernel.org
X-Gm-Message-State: AB4q+uGzZmCT1SMbges/7Y9Y/bB6AhWWPlwOx3DL5oDng6j80Lm5Ttyp
	KtCnpVzZAzH+r9xdj9rR7rilKGh1Y99mg23Lh8eP3y/BdNVZHv36RZX7n0B0eMg+sm4l9Omw7Oq
	CMTw5dzfhR0qW9UjhlUFSr985TcFEJd/E0s7PrRtig6LskjWSqmUdx72VIXhy0oUdEAw3RQnpr8
	IK
X-Gm-Gg: AZFdTZfI2w/N+aaH2v5e/jtJss1wm/4efxAJoij8ui+OdjdeC0RSOGkHKWeTRM6PZBo
	WY4fiJExhuzxGDKncGHIspS++IkedpW7NROLgcipvUtZAPlKxrBUwXsKt1yoCBAj9ZMpzKcvMpo
	0JRffkz6s1VDWUt7TCXDo3t8r6M/6v9aps5KJ1Iqbo+a7IMyuvqmMqa88Q1JVPK0VDLNentAq8q
	qdLbpF9LQIvt9hd04mV4h78glqXH+xGC4wXSFGa60CJyJrEoonhlNreGK42DCqmQHqKAzW1x+nb
	YMdCJFmx6jLdBCSss5II87+cJWfqHnVCATKtGYLrElAupeDepaPphGJvBUat95X5jg/elwSLvMT
	6FbJ39ggSc5FXaOihOv90MhM2wnNwCJu1Fe875mMxafvkuFFaRmKo7/rusZcFomuFMXW6TJSxC9
	WYqsrS2Kd3eh8CiemvUEhnb6mvLAHEjAtOhObVsClvHf8kawlXwQmJgVht
X-Received: by 2002:a17:903:32cc:b0:2f7:4b45:29a3 with SMTP id d9443c01a7336-2f771d44002mr67367655ad.6.1798106401849;
        Thu, 24 Dec 2026 02:00:01 -0800 (PST)
X-Received: by 2002:a17:903:32cc:b0:2f7:4b45:29a3 with SMTP id d9443c01a7336-2f771d44002mr67367465ad.6.1798106401376;
        Thu, 24 Dec 2026 02:00:01 -0800 (PST)
Received: from yijiyang-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm42240215ad.33.2026.12.24.01.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:00:01 -0800 (PST)
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:59:43 +0800
Subject: [PATCH] iommu/qcom: program the context banks on every attach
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
Message-Id: <20261224-qcom-iommu-reattach-v1-1-1b0459c6c65d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAA/tLGsC/yWMyw7CIBBFf6WZtZNQYuvjV4yLAUcZI2CBGpKm/
 27R5bm55yyQOQlnOHcLJP5Ilhg26HcdWEfhwSi3jUErPfZa73Gy0aNE72dMTKWQdXgayNI4KFK
 HI2zmO/Fd6q96uf45z+bJtrRUexjKjCZRsK5NLwlzxcC1wLp+Abxmhu6UAAAA
X-Change-ID: 20261224-qcom-iommu-reattach-95aca650a078
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Joerg Roedel <jroedel@suse.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Yijie Yang <yijie.yang@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798106398; l=2297;
 i=yijie.yang@oss.qualcomm.com; s=20240408; h=from:subject:message-id;
 bh=Mv2SRciBFQ34Jwv+WCJI2g01btn7G+ZL//YsNtx2GL0=;
 b=b9K3FhPrTATRClYdbZHQ6lgSzMrfEYlOl9DVe+JhHGkTPt0W42tVoRmKOOWVN87n4wDmWHjJH
 QcqMjI7UmHjDBJL6+bvPJwhXllqErqWtbnJNz7NpiuebDXu44LdCvGq
X-Developer-Key: i=yijie.yang@oss.qualcomm.com; a=ed25519;
 pk=XvMv0rxjrXLYFdBXoFjTdOdAwDT5SPbQ5uAKGESDihk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX7o/LuGOXSHES
 LaMRt/Q9cOGE1np9eT5pmLyewoTbOjhWrtI7MQBF/eYtWsU2ohOPyle5NrQolwakldO3NExTRRT
 Uy/ldG9W+B0HyHaApy4bvkpZDO628Ww=
X-Proofpoint-ORIG-GUID: R-o-oKUIITvtSQEwm7ZZdDa6BN2IETKm
X-Proofpoint-GUID: R-o-oKUIITvtSQEwm7ZZdDa6BN2IETKm
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2ced22 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=6Buy2JwQzMim_DPXD5oA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX7fifM5Cqw1Mj
 FlradW1RzvaD1PlAzQ+SbFMXSEUrsyYMa/Cd+o32zzA966BoMtVJ5mmlxpMRzoYuGnWRyDJ6yFU
 7jGPGR/TcM5HVRbRRon4xU/4dq28JdNWlIVnPtaZJL61BUm1dUdSaNBvIV5FN6KAQabkwOQIS1U
 tBKIIPc5t0L44RhsOp/pJxHgWW/oMw272/fZcVGnBiPshC5x/ZbBT4Au+fMtmU8De/+WHT6HwbQ
 NQWFTyrUPf9IYRkiEi1X4Ej7ZyR4cy7z8lKD6kW4SOtE3DankdzY5ogEulJIRs16Z45rXjxByIa
 nU1tE3zlpjBS+H+4bWfz32BXrY8AlSzNmxu/5CfKPL9LabFG30mqMKbYUyr/Xw0FOnJjxZ9LG/4
 fWYVi4fbJYa7at52jCyXc1PyX9BQJ02nNPoYDglhqXmlm/v1zz4oMSyKmd650V2ZlY9pWJ5ByMn
 dmH4Es4ACCfYDQShRXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240039

qcom_iommu_init_domain() returns early once a domain has been set up,
which also skips programming the context banks and updating
ctx->domain. When a device returns to a paging domain it used before,
for example to its DMA default domain after iommu_detach_device() of an
unmanaged domain, its context banks keep translating through the page
tables of the previous domain, and faults are reported to that domain,
even after it has been freed.

Allocate the page tables only on the first attach, and program the
context banks of the attaching device every time. Keep the early return
for a domain set up for another device or IOMMU instance.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e93e9824150 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -227,8 +227,19 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	u32 reg;
 
 	mutex_lock(&qcom_domain->init_mutex);
-	if (qcom_domain->iommu)
-		goto out_unlock;
+	if (qcom_domain->iommu) {
+		if (qcom_domain->iommu != qcom_iommu ||
+		    qcom_domain->fwspec != fwspec)
+			goto out_unlock;
+
+		/*
+		 * The context banks may have been switched to another domain
+		 * since this one was set up: program them again.
+		 */
+		pgtbl_ops = qcom_domain->pgtbl_ops;
+		pgtbl_cfg = io_pgtable_ops_to_pgtable(pgtbl_ops)->cfg;
+		goto program_ctx;
+	}
 
 	pgtbl_cfg = (struct io_pgtable_cfg) {
 		.pgsize_bitmap	= domain->pgsize_bitmap,
@@ -251,6 +262,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	domain->geometry.aperture_end = (1ULL << pgtbl_cfg.ias) - 1;
 	domain->geometry.force_aperture = true;
 
+program_ctx:
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-qcom-iommu-reattach-95aca650a078

Best regards,
--  
Yijie Yang <yijie.yang@oss.qualcomm.com>

