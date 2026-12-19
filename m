Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680956;
	b=Tu0bvLlC+BlCayPUR1NQjpLxE5wcW9WrK4uBZqTWLA2cl7l34LerrfSF3ZG2KJQYoI5I
	 ejdShZBNsf4Rz0zNYij1pUnQsSvdzaMWe0qE3Lm0y6UDJy1Kjo2i3OHY50T8Fmtle7E4R
	 0z4MPVa0XrpxUzXb9VMk6uXq9KbTA3xDuVuyPcLNqTGEiDICLiiL8SWpYcWYGpxOP0I8j
	 Jyc+vkpW3AMWpChiXmKAmGd/MR1w++AH33UZw3BcuR691p3OAhEe/4D6O98O+Lw4xwzdt
	 Hux26/wK/J7UlBsIYvpDvd9BV6Gpn2gm3q2Pl++gOH4pO4WkMYuPmC4kumCq66QrhyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680956;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
	b=EBIlVyjWjImGfc6l31ZR80ZbdskwYxwxD6+PvrCQdGaBEqDwaSXiRSR0Ljhz7SZQRJIE
	 frGjq76a8zXJ1pQB7lfZhOnuFb9VNbAVXKx4o63yJYQndDU0c6sOo05JmdROC8Ci4ZCP2
	 hPmXVUBdACn8xWSut1uDUVfXoC54VmXrrNZAtsJkbrHraXxD4MPqCMII8gie39y1L8JTF
	 vX32LgezaLabpPuGW1XHUQOJWWZkA4jl/BwUU0NbHz/lY0lYIotwl5oR/6pzqkEbyMDGG
	 5RhnnWJLM9AXYVseDBLRxHdK8Sb7/gP9B2NtTTDaHuQnMzqTH7yHY3tQfP0kWWVns1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukbv0AOb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J8JH62AE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58973606A334
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58973606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukbv0AOb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J8JH62AE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uIH02073590
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=; b=Ukbv0AOb1evVbPAo
	Xw9HFpkgXknnwb7c/C25OYso834QZ5BOfpeTVVwnxkmbqePgOl5PmT0eFSPHOjgc
	4i/a11IvFukgYZelKEsMhA5U4oeaz9XuChhZYc0fLEiKp3ybTJPZgZJejjLzHp48
	LoLMsY1p5aYKFf2HYfAjo6u1UMNH4CeucCW2zcyXP8wPrtJ/irzgHNr7/yvIalKd
	5Z9SJarPkMt7KDemv5oxmAnAQ3uTy3AG84y2FDxKnEngKlib8pAFgL9APBjfgRRU
	nTkg9Tji/4/AFEn8pCP7lWVD8/26ZQz0HvnV8nHQt8t6WAqzKIfcylnHVu6cKZPP
	GpUgcg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0p64-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844cb60so275864885a.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680954; x=1798285754; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
        b=J8JH62AEaeZso5C4lexpkKRqNAM+q1nbkFKPY5JL+3+TXyzGExhuVyXtLsRGQ2r8dI
         Ab46wdeDr2d4uSb44dlWFQOYZbrUqZrHWeT7oIbmAJJOm/qhRv0xHFbxZMS7B0IrZBVF
         Ot6B6tWiVEoxumaYHeV2/ZiQyeVtra/5FJ/1mNEjs7sRBWhboptsvRYbcbK7AWwgicLj
         66bvMFIPdZ/3Ih9ZlDpFmSn/27cRaDZwLjxhYzJbPhnv6c8J9zJo5m0xhc/GO+vuJ2xe
         Ht5d0iGrSFPz5lA8s5sHdSajmrmsvVYcIugdk0+eR4Xzl+qwWK+W7Td4t4mrqf9qB0GK
         /5ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680954; x=1798285754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
        b=psbkA8PqcTlSIyzDqZcgR8FiUN1o9hzhkOORkGhkPtu7PG8TQze6OsS2AkuVMAkkLZ
         SyuGAnlqgdvzmWl0rQMPb6q+GdYmt9rXfor4GUlNSP1/c5/qV2mgMtgOSlYorHkHoGkz
         S0iQ4T8LoX3DOjmpCbYzmIFWdQMb1ThyVAdIykoEYTE2tiuVTmbKzc45aXVFhE2AxADF
         xUCqiQ0PQOpPyY8N2Dce9uh8y2BJrUem5DZorp67AiFb/XKRjsFGoJoDLQTKrWR5Xv9n
         PoKg6Iju866qMwVr6L8mD4pHOd8JfNookjrgPXK+jLmCDmEclyJNypkpcVC1O+MDDnDu
         6w5w==
X-Forwarded-Encrypted: i=1; AL+hErEXgP1WFAfNA9u5UBVEhMnQAvfxT04jDLUndr/JYPM/oCKsYR9FWbJDfMvfq4giPWjjo7mqkMPN/duRU8Br@vger.kernel.org
X-Gm-Message-State: AB4q+uHONi/ydDU7QzrkEBc/JEwcUcOUzEsDiDUAiq4ION3CG/tj5b6v
	TekRuAmCv31acURydFVXWjy7B4CsV8ZoPX9MzXVnJOPKeqMa/NGoJl5+530c/EJ+yfxo4+WJTHT
	tGSRjBUqKKqoRir0xZbi/95NN0TjLeIyKav3caKSdDFzQuGBTx7p3tWqBRLeDt0KjKFZv
X-Gm-Gg: AZFdTZf+QB5ARVynh/ViZtHRc7Ox3Rhf0/aTfdI3FsXq2KaGv7l3XwDS7m4/daFjC5/
	3qoqCucd26e4ZaC3+6mVqpByADaTL4LxfxLwdb3UykhWFQc6sQCKVFqL0jjcx+knbiyKHemsOn4
	1jnQWx0DFzUlkj7tZS0l44Cqt/tRSi3/ld+FRy7zykYXjjcse5dEY26YmtQcb65HJ0hKgQGBWNS
	zFOEj7hnZaqKnZ2Z4t9cdelknmdBbAEERQTEfVfMTksSDgzJ8BYW8BP0JEbYcHgymXSg816zgBD
	g1upyJrwxC3muzF2Lfdv+Ga6htlPGCdxIHCdaTo+mzs960ULW1CaQnMY6yjWewomTf3Gn26a47X
	y68QAIIFDm1jVsuOfnzRuivCGif9PS0Cj6g6UHxhJCvktqlSxKyvvHFzlBmtLK1Ge0WtnXgbXf5
	tTIBf93ND6d3IVILVGMgsEks6lA6r4Zh5p8pb5mi60RB+DKWZEjc1/uf2XP408YlJaU1SNpArg
X-Received: by 2002:a05:620a:688c:b0:94a:cd97:52d5 with SMTP id af79cd13be357-9515c439b6emr452767385a.21.1797680953752;
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
X-Received: by 2002:a05:620a:688c:b0:94a:cd97:52d5 with SMTP id af79cd13be357-9515c439b6emr452764185a.21.1797680953268;
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:50 +0200
Subject: [PATCH v2 03/18] iommu/qcom: disable the programmed context banks
 if domain init fails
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-3-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1761;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=x2+ca7aiWuYf7YCm/fbRb+Nl0eS3axxs6sXvmgy2qJc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8o3d+EgMSlJsXHFH2CY4woqeiBpczSz+0Lx
 7AJY5ELaRqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKAAKCRCLPIo+Aiko
 1bJRB/9/XGdvEINyZOx3MXZ9QhJalpFgS4rXO59SrBpPSuB5i50r3Po4FY+aWTVcpn/kXLmiJc2
 OwU8HmCSm1vOcInEhtVvUzpCur+6DNddi6KciQUMXxLs71qjR0KspvtIJsJDzJ679Sp03lcOj/x
 DacfOgxyBto3PgG+ivpfQe/WHAUTHeoDB+KT+IisArlzoc7dYh9HaF1VLAcAMSh/EpCsPxkbu3p
 BV7P7BQHgmQp/Fo7AmEr7BD53d/yIChAyzVHZEqSalIROZ9IzAwN+29nAt+jEfgqZbZ3itA2f4p
 g7oPwrpgMMqr6vmZlEzd9FDH17jm2X4ll10gNVMS7yrMfacK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXwJ+l3eirlyWL
 q14MuMTnjS0Fsj7jKjvpBvNQcyz08iKBXC/1QMmOY4s+Ai0TUT3MH8z0wTnz8DObaEYOGfHsozz
 O3QnV8s4TLnOQfrd5eubA0g3TbYisUg=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b266f3a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=X2gUxwXE-2zO49gu0tgA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: pc4gRonush3P-1jjXOUpFcGANJnHHwFX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXyL8T4lxjMPdd
 wa0YLQbGo5aBWpMttS0e21oQDKjNHrlJU95ac6ansdElqLhclZZwMiHNSjkqcUItQLOI1ATukZH
 epmGWSVGB5VownLPMpqY3voESmXq1jCHcJUpBWqiMFqtWCqxeTAQ1Wz+84VYEenDF6TLwYux1Sb
 0j6UnpKGES4us5Es4Vv9xSNvgxo/XpbUZtgs+qsRkeKXn4PAehyS440/xzIc+/qRLVoLq12U3Zf
 FZnShTcPBIRW/cxQTO1Fo5vm6RN6ojlnZ0A+fH8B6mO68DkjKIuCXf6NzMm0CP5QwYcrqeBEvNE
 PsUbVaGYz/QfvTZTxMqruD0LHnpqP7f0NMuX8McudqMpAuUoHgnljZOKaVa7CtmtHSBQbmAnKhz
 STF3F6RFMc7L0fWHc9srjTF3Ckilb9zekvmNmaKoyoieWWCUq5ktcL1OedMyRSLhQw0tJrhCwUB
 t2NAsmGg853fcP78NMw==
X-Proofpoint-GUID: pc4gRonush3P-1jjXOUpFcGANJnHHwFX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

If qcom_scm_restore_sec_cfg() fails for one of the context banks of a
device, qcom_iommu_init_domain() frees the page tables, but the context
banks programmed by the earlier loop iterations are left enabled,
translating through the freed tables, with ctx->domain pointing at a
domain which the core is about to free. A fault on such a context bank
then passes the stale domain to report_iommu_fault().

Disable the already programmed context banks and clear their domain
pointer on the error path.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e602732d9f1 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -258,7 +258,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
 			if (ret) {
 				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
+				goto out_disable_ctx;
 			}
 			ctx->secure_init = true;
 		}
@@ -314,6 +314,14 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
+out_disable_ctx:
+	while (i--) {
+		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+
+		if (!ctx->secured_ctx)
+			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->domain = NULL;
+	}
 out_clear_iommu:
 	free_io_pgtable_ops(pgtbl_ops);
 	qcom_domain->iommu = NULL;

-- 
2.47.3

