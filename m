Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985077;
	b=4yGTDwMod4HQVfKcxk7flgTe8fl+ZcLPQraH+IHIFgdgx1hClcj53k1YTsAFfLyGL7yJ
	 /7zroLB0FhcCDD4OoNiVtatMVVhBN2C/oAQv/YCiwo0FiuutwnMLM6QCwlUcTfjXntYZX
	 uZUgLjAJ3OPQtEywkSPetQpd/Py/5Trx9h1Ep+GRnv2L9j2io6AXN+LA9UlR1/rjs77jY
	 n7MTf1mqJPjBtNsqOLSt7uYVMPH4KVlGF5RcQFCYnsWOPtUuChp1VXc/9INQ8VR7AjCnf
	 iEo5r+6x84rSd1tRBcN5Tf8BBl3OH/H0MI4g3AjwLhSO3TSZWIOFYq+z8avc+q7VggA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985077;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=;
	b=ul+Pz2KpzH5N5LVVEM7hpCtZXrV5IVwmhjg7+e/C7Zz8tthNGqlvVxW02tJlkoanuECx
	 ZBrtgdn7sUWFfJ3VuNqKfWTuts5fFsJcL5zoEswWVAlv1JbkRksD1Wtj49S0lvBamaSBQ
	 DC4HMY29OL9eqnz050HgGeZwl8ltkIBlCngXknDSdIJDFs2kIfpW17C55IopMx2cWQSuZ
	 YqHjh4ILdSpxagKvW/bnfo+fk4HQOuW49i8zfIkIp4ZXl/9H0HU9GL81xPb/cB+U/p3RB
	 hi7SnOsO9lZ9n/LdGhoPT5IioOtNZ8sOTqn7GwPeAifrkZ7rKdhShB7kBoCAQvgmjnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hw0I8I5g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXAN2f2w;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B04606A334
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B04606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hw0I8I5g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXAN2f2w
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa8Q2367499
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=; b=hw0I8I5gMC9qoVQq
	rGL4Rqkc3KHic5USa3ngMlmmz1FKUKj+YyH89lwT07CY7VJY4dPQAzoXQLCCdIr/
	NPfFhjDwTDG37fOQAh7bvwJ145rufr0rGp4o640EWAVjkwzJRA/LwclQRKeHLdCQ
	Yn4VduYR1jGka+9VuOqLrwR7VwlO/KhbPpqmtyDeji+aQoOHH8bPwM7jjhQm4Hcf
	OG5C7dNK8VU+7/2D5tf6IZ42rfe83M/1cdCs9o9CEDJ8brqsN1e7oT2bOWKopX4G
	5Ye/TBX0WrxrPCVk+k+o6KLt4uC0cpRhfxSNyVOtIjcJ2Cjma766cx+ftkm1/T/x
	8xYiiQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bg8jyh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:55 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953fd87160fso84306585a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985075; x=1798589875; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=;
        b=QXAN2f2waG8LpAFd8QogAjNC33AWqhWTnIZ14UU/nqXEsHUDmYFem9lOWTtJC+vhjE
         AYIDiub9vWhmuG0qfOJBIuBVtBoWhKY0I52UG+avxeD+fZCnpZzeO04y8iEGfNbnTZgm
         UBShTXem8kaZ5YwkOIuGJ1e7z5nq9nf7ZwleabgJycZqn/NHRKvlQsbzTUazxRBs8yAc
         Bf8shhyFqqf6KO6wXgtSAaoruznaLir3AVQK3EdHwp9vs4/n9tTmp2vTLa58Pfkm5q6U
         MoAJbgm2GQZKa0sbdHoLuko8znsJk9LkZCKy2BvpVsVT0kU6R8U1hBFn4bmspmExVZVL
         rsAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985075; x=1798589875;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWg2B8fLzHWUdyaSNN6BggzfIGX9qJfpsuNUBaLCfQ4=;
        b=cY+J8Tp+pKQJ0FfrxWzVc7E8RSe3ws3hbutBjF4zQ4wgSOrlRT5dxmpvx7oyUElGpt
         MwJMYyZrYLPddiOGGSHFMvS1TWX7e/xa450PoPy1RsPegTFBzpG6H1Fp/kv57R69Vk2v
         HMWhboSyVxGYBLpHc11oKkH1W9dWzZ/Voilb9oo28GAeWiCoKHLcu2bVWR6ckp/kJyPx
         ex6TWjK9kIWjGzklspE+5exyh8d/YazlwG91jgWN/JmDE9r8mLidH9awk/3IWZBIBK02
         xNwKrJlAXcSipXroWn922JwdtDZHtfQvtWdmuI1VGPIsBAjC6LYIE39pGGtfPCQsvGjS
         K28w==
X-Forwarded-Encrypted: i=1; AL+hErGEWvtRB5hj7tobOJF2Sw3jbhP/hepcnj4jSwpQWqjnGoIgKrgxRRG01O7F8rAEs/ZNYZr5SNWAYoaHgz7I@vger.kernel.org
X-Gm-Message-State: AB4q+uHhmzMGYI6UKrRBHdKgPKgbR6PONihEw+PSuNXXHnmdIIZdeTUC
	+36Q2LBZv5tP0SB0+b34FdpWSa30UzacH2GmDOwhIpyRo+lK7N+cwKxE5cSL++7LuSrNj2rF6nK
	V86jFD+5aAYQfb03uS8mY8Q3eScKGIIHueN3JCitWytqclGJzI5Xp2PWGb+b1oByae/ru
X-Gm-Gg: AZFdTZfyxX5EUsE7BdnzfYxbbwc8dN9vbduWYnWV8WJdQeMUFVhv1JEe7yNK5kjfVID
	BO6UoSSnAU190S2gdHtvHouWyMmHOu4LbKs2ugs30Jwlreb5029Y73BQYm/XqgPN6lKgVU+R3t3
	aoy7t6rBpxrMi5pYLwDaZmu0NfZ6CmEgq4Ov1ktslIccr28isp2hfCkQLA1fZXQYz2EQQ2dE/u4
	LtNxf7Le2JHWHc+iYnUJJnolhWJ82A/kHsN/RICiRDkF1opVRgne7E8nuFX+pNCPTeYzJomkMC9
	CZxrEsCrEKCR4pkXhQQm33GIV/6oGHZv/iYRqACFwyGSwyTOlNyv8hcV+pL/tYCIVbjcPNJ6jA9
	HZe8byeguiZGbQoQnXLZ3BYEGPY9k6WmR+Zgpdza7bzk7KSxw8Wg0kgK9VgD0n6TzxKJKIQ7rfA
	Lit11u4S1ZZcM91iXf34EnEwPXJp8pmGjtSDwudjmJq+rKm/krD/MB1wouSsedF+GXT1BBuu5m
X-Received: by 2002:a05:620a:1a0e:b0:94c:a0c9:3bbd with SMTP id af79cd13be357-9562c1f0593mr712523285a.56.1797985074706;
        Tue, 22 Dec 2026 16:17:54 -0800 (PST)
X-Received: by 2002:a05:620a:1a0e:b0:94c:a0c9:3bbd with SMTP id af79cd13be357-9562c1f0593mr712519585a.56.1797985074156;
        Tue, 22 Dec 2026 16:17:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:03 +0200
Subject: [PATCH v3 09/19] iommu/qcom: support the short-descriptor
 pagetable format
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-msm8974-iommu-upstream-v3-9-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6806;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ClkxKCaaEFbO9C4Qsb2lxhh44wBhjr0zw59G4Dqq/YY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMBCzRz9XvImPT9rW0lJft/feyYF3GQKu+SW
 vwpJ14ltTuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAQAKCRCLPIo+Aiko
 1QrMB/4n49MLFnitDAG+9LLlzlZXIUtt+l/UpKQJ+Y+LQYaXqVbREnqPKQ3PeWrXzLRkzxXf4QZ
 mhszO5vpFD4Np2PsCMLDdw/hl8/5si/ywM7lKWHr52AlUa1jFwupYzH4awirA8pHtIebRRKjhBl
 UWtCLinj3pdiTflxmBOz0CgiRYQSkBiO5+42myZb5li4G+QJzqWEm4IzGukoiV/HOnpoAOT4zSW
 kLyR5gQNH5q+Nk7So7w9lspeh6CAwqitf7HK12ReMzv2rEfW7jVf+QNpmgRF7IIjpTc0wVQfKn+
 vN/Dzam4EDaK7m5GJvtJK5hyoCZm5IiWawHIrRwtnH8XdkwO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: Tckq01-qsb9yhweBEtvwkTZpbj257p2v
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2b1333 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=aiaqajgxMVtR3Km9lW4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: Tckq01-qsb9yhweBEtvwkTZpbj257p2v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6xpObDzxuonf
 LuamN3DQMowvtBBQpFz7G58xvzUYrxA80CvE0l+qy4qxQe3saZKTOlK7b7EENfXYa9vWH7/Ad0V
 5dt3YyF96mKBkW/OcX6zpcUwMNUAvkA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX+bulPRvqAEZR
 z2FvJP46+U5EYvxIIvH4P1XzFP7ci0FkxQp/F+9on/VasNykDNMcPPOs5PQ67nZbC6plwBA4nLV
 /Gn1SNY45/WZPV/kye5fcF+6fUOf0DxaPMGR6/KW76mf+j68AAgsliFHRaVrck7Z2J6bCuq9nCx
 r+WLyfbIC7klaZEOCxuIxbFr6SrpahURCNEZFwmNYLNZ9XLGTipPSWE3GiTGY5zOllq257VAVdF
 eIbuwRR8DrhyTAyjnbUrwjphWfWh7ibpCnr72bZCfNZr8m/JJ+SI5ngdtnrivDEnXKHCsauvK+M
 BFsK5K8PodztIWJ2i7BIKP3sG+a4/ouAuiwjsiQBL/cV4mWeBmB79NwB3o+rPibTA0NLhnV4oFX
 egcJkGBqM2twi/6skX0pC6WrS63PIPd07pTlgJbnTI/WpUb/X/Cvjun4ZVOrIeaD8zmNAZLyw/1
 mKH7t73BSSfMsEhbvAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. The
LPAE tables this driver hardcodes always have the access flag checked
(SCTLR.AFE has no effect with TTBCR.EAE set), so the display and GPU
instances on the APQ8074 dragonboard fault on their first fetch. Only
the short-descriptor format allows the check to be turned off. The
downstream kernel only ever used the short-descriptor format on
MSM8974; its LPAE support was reserved for the newer APQ8084 IP / TZ
revision.

Introduce a per-instance configuration structure, selected through the
of_device_id match data, carrying a pagetable format field. For the
ARM_V7S format, program the ASID through CONTEXTIDR instead of the TTBR0
ASID field, write the TTBRs as the 32-bit registers they are in this
format, reuse the MAIR register offsets for PRRR/NMRR and restrict the
output address size to 32 bits. Program TCR before the TTBRs, as
arm-smmu does, so that TTBCR.EAE already selects the right TTBR format.
No instance sets a configuration yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/Kconfig               |  1 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 61 +++++++++++++++++++++++++--------
 2 files changed, 47 insertions(+), 15 deletions(-)

diff --git a/drivers/iommu/arm/Kconfig b/drivers/iommu/arm/Kconfig
index 9a7bebe16f39..97d230fcabf8 100644
--- a/drivers/iommu/arm/Kconfig
+++ b/drivers/iommu/arm/Kconfig
@@ -141,6 +141,7 @@ config QCOM_IOMMU
 	select QCOM_SCM
 	select IOMMU_API
 	select IOMMU_IO_PGTABLE_LPAE
+	select IOMMU_IO_PGTABLE_ARMV7S
 	select ARM_DMA_USE_IOMMU
 	help
 	  Support for IOMMU on certain Qualcomm SoCs.
diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 571e92f5de83..0e71b8693919 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -44,10 +44,16 @@ enum qcom_iommu_clk {
 
 struct qcom_iommu_ctx;
 
+/* Per-instance configuration, absent on msm8916-style instances */
+struct qcom_iommu_cfg {
+	enum io_pgtable_fmt		 fmt;
+};
+
 struct qcom_iommu_dev {
 	/* IOMMU core code handle */
 	struct iommu_device	 iommu;
 	struct device		*dev;
+	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
 	u32			 sec_id;
@@ -58,6 +64,11 @@ struct qcom_iommu_dev {
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
 
+static enum io_pgtable_fmt qcom_iommu_pgtbl_fmt(struct qcom_iommu_dev *qcom_iommu)
+{
+	return qcom_iommu->cfg ? qcom_iommu->cfg->fmt : ARM_32_LPAE_S1;
+}
+
 struct qcom_iommu_ctx {
 	struct device		*dev;
 	void __iomem		*base;
@@ -70,6 +81,7 @@ struct qcom_iommu_ctx {
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
+	u32			 contextidr;
 	u32			 sctlr;
 };
 
@@ -249,13 +261,19 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
 
-	/* TTBRs */
-	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
-	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
-
-	/* TCR */
-	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
-	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+	/* TCR first: TTBCR.EAE selects the format of the TTBRs */
+	if (qcom_iommu_pgtbl_fmt(qcom_iommu) == ARM_V7S) {
+		/* The v7s ASID lives in CONTEXTIDR instead of TTBR0 */
+		iommu_writel(ctx, ARM_SMMU_CB_CONTEXTIDR, ctx->contextidr);
+		iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+		iommu_writel(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+		iommu_writel(ctx, ARM_SMMU_CB_TTBR1, 0);
+	} else {
+		iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+		iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+		iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+		iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
+	}
 
 	/* MAIRs (stage-1 only) */
 	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
@@ -273,6 +291,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct io_pgtable_ops *pgtbl_ops;
 	struct io_pgtable_cfg pgtbl_cfg;
+	enum io_pgtable_fmt fmt;
 	int i, ret = 0;
 	u32 reg;
 
@@ -280,10 +299,12 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	if (qcom_domain->iommu)
 		goto out_unlock;
 
+	fmt = qcom_iommu_pgtbl_fmt(qcom_iommu);
+
 	pgtbl_cfg = (struct io_pgtable_cfg) {
 		.pgsize_bitmap	= domain->pgsize_bitmap,
 		.ias		= 32,
-		.oas		= 40,
+		.oas		= fmt == ARM_V7S ? 32 : 40,
 		.tlb		= &qcom_flush_ops,
 		.iommu_dev	= qcom_iommu->dev,
 	};
@@ -305,7 +326,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->fwspec = fwspec;
 
-	pgtbl_ops = alloc_io_pgtable_ops(ARM_32_LPAE_S1, &pgtbl_cfg, qcom_domain);
+	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, qcom_domain);
 	if (!pgtbl_ops) {
 		dev_err(qcom_iommu->dev, "failed to allocate pagetable ops\n");
 		ret = -ENOMEM;
@@ -324,12 +345,21 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
-		ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
-			     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
-		ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
-		ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
-		ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
-		ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		if (fmt == ARM_V7S) {
+			ctx->ttbr0 = pgtbl_cfg.arm_v7s_cfg.ttbr;
+			ctx->tcr[0] = pgtbl_cfg.arm_v7s_cfg.tcr;
+			/* PRRR/NMRR share the MAIR0/MAIR1 offsets */
+			ctx->mair[0] = pgtbl_cfg.arm_v7s_cfg.prrr;
+			ctx->mair[1] = pgtbl_cfg.arm_v7s_cfg.nmrr;
+			ctx->contextidr = ctx->asid;
+		} else {
+			ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
+				     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
+			ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
+			ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
+			ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
+			ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
+		}
 
 		reg = ARM_SMMU_SCTLR_CFIE | ARM_SMMU_SCTLR_CFRE |
 		      ARM_SMMU_SCTLR_AFE | ARM_SMMU_SCTLR_TRE |
@@ -860,6 +890,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	qcom_iommu->max_asid = max_asid;
 	spin_lock_init(&qcom_iommu->pm_lock);
 	qcom_iommu->dev = dev;
+	qcom_iommu->cfg = of_device_get_match_data(dev);
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {

-- 
2.47.3

