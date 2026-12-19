Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680969;
	b=PnbYedYfxZez4H7n+P9+g+1wq7zkzry5vh+62uxeg4Bgd1cNnW8vU5vwZ6AAA8a93cNd
	 01Gb7kJuqMgdXQD90mueD4FEGGXyfaY49+VQBUuDtUDRZNc9/ziyvPTktARdPos+pH2Fd
	 HPr/mrQButBowczWKz5lSx/sameiuI5uYJnol7S1xPtR++MYiJkymJ1X2wQpdsL1eL1j1
	 rMR/Bda/x9lvmR819f3aoVq0f7tBVuiNoClK3qj2FQ+DZHOgRzEGhLjhhmST3LHF05hln
	 z94O7BcjIMRCHhjhDcyeKvS7JaeCh7fPgTfaqaZGcKr92B22T01Ujh9aWWupm2ww48g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
	b=XC67/+5VzDCi9E8vt5hy20EnsnRFaryaf4LKmEGBAirkOQMtrR1tCWhs00d82gsGXXmL
	 XCdBVx26RMJlKAkCp4yyNvp64x8/KSDlnYp8ahQy7miFqW8+QfvLGmwd9ayQiR4uQ3C+9
	 8tO6zalafkvFQ+Q5RgIHcfSF/o4w73NT1RcO+RcB6UjeAI+3XQ2JaLyxrz8dVdQQhbPoo
	 Hnta35X/rnH1GoHdrG3zRlTQkNqQNYjmdj3JlebpE6sEjNhN58fnWeLn33AyYyLeivwYK
	 Qtaxt817CWu8JoW5XLVh+9rFjf+uqHVo0aOXDnQpKYKcKQktAPS+xu4n6J8+WUO0ldg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9SUpRfx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNVL0J5P;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930B0606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930B0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F9SUpRfx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNVL0J5P
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u0ux426279
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=; b=F9SUpRfxwsbQKdVd
	zANyrQMnWjzi312+3HMPIG27xIjZYcK36NTs/5cSB8LatcT+VeFi2RGI/GOPnTgc
	8Ao7uuZtrh266iDUgR3NhffW/hSde1HbV2j4G7y1iAyHJGvGwYTEGofSkD4+NMQb
	qlBz2FtXTioAD8clpFdnNdomaVu+4jrwKC9Ocl/363fUJxw8TYA8xjJGaqvon/y1
	WD2NAVdu3bWSqBAsOz0n8aBktP++QTUDrqFscstNqHNP7U7qE2Xy4ybQnIzSGc3m
	CJKHz+np9aXxRCObJ9ZZxHRISvQMWtUX3eyxMJiFScYEMsLuogGAutPrQG8Kuahv
	mg9wVA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrs0x4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:27 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so676511985a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680967; x=1798285767; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
        b=BNVL0J5PazQIzCPY3bbyh5Q8q3aiRviXWVmsCvXGp0MEiiOkkdSjl1vKcnOIGsrGDU
         vcoc6hnOZeyK1k/EiKdd04g+zs1kT/99CSwaLlVGuc+5rq5lyT3gCZBJARJu9j1j3teR
         DmBJxcxJdhv9HDhH1JZXA8ajBG7o/YSmbmswdTy/ch+v/QQggfgEOfTtZLUKIbzL0w2L
         9+8bmQSQ4WBK8aITW19Rf0ez53mFZXqcM+seOrpzV+N5exfEEOxMpk1xr1VZfL6D+FXH
         o1DpiwfULz5nSESB+pwE6q5a3Nby1Nxx/KYYw+u5Gfcb1HUB2FY54tiNwKEMc0XXRcDc
         h8mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680967; x=1798285767;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sDW2N8Z4KGbhNJAhHNnLh5wmSAnoHjqjny09DhvRO0A=;
        b=zXEciYIBqoGDIw7T/nl3WjG2qbfeRKL3N7qMgHUAK3YY/tEhB3iZsk9dXFZYkPMpoo
         Kfd1IHuqYBoAIoIgQcEQ6HBGeMqD/CMWZ09uBmyDfW4L2386Mwr+rK/7dYmq0uQYlUBK
         IxwrxrIWadJd83PRBQYUMryyz6Z8BtNPRHgHSSH/stjb31+Z27l98nLHA9XPIv4JhtAu
         9LwFAeoTyzl8RmpQqMQUHLtM2WnW/UCfXRfQ24HVFMp7zJ3NAuQBGBUBimhqA7bFmeFO
         qi7meJOFxTfgtgrhptDq5fgbfpU61iBwcTZ/fobEGg9lIaaz6c5dw5hIkqZXSdEO+22m
         r9XA==
X-Forwarded-Encrypted: i=1; AL+hErE5e/i1t6FxHjAYz1IvCDlqCBk6bwjaCVXeETA5aGXUeJ3YpiO37xY1NQB2I1g+/tZyST8A6Ey28rtCUe6u@vger.kernel.org
X-Gm-Message-State: AB4q+uE9mJwdqdG9IPx5+7iaVgzwAZlGUTzMkvNpeuDQweglB1Hq4cUF
	sNN8kcZDgTwJqFZ+uRlV8EHObwz27zA9CVPuzVP8XWUc84M54/HEE0mqqkcQYMSaLtXDO21f2ek
	nZjie3xEzzJKRink8VjyjBYG7lmBBzwsh0gSTPuEon3FOsOPs72zVHf9ihtRmh0fJeyrb
X-Gm-Gg: AZFdTZcbDUzhH2cm1RuZ1FNBJ+D0rMg2A9nJ6IjpNf8wnraea5+FRQ1FgkuG0m9RsEZ
	vvTtUzG1wAXtz8WMopGN/amT3to55Voadbooewm+Rik6GbfSjHbXZcTRmBxa7yCURkR+68zxIkw
	8VMH//NChkmQu6irB9aXaQz1CLJd4CtSh0/HcvxLIzYM2DdlHXeiOkxNqtSZ/y57G5UW9ubWnxR
	tMr9KRrlKmrS+EDNDylgQ1sAD11pksxoJDQOjs+QH6C5ZzrRqOJJLgd06H8JTGzdO+HfbYDNutS
	3PU8da0BJAZAsqCNmdDcHIhJn6k8sSdk/hFFIrG7Iq1hDYVo40WM8i6xVA8jGdjG/hNYWzyOGAJ
	vYqiDShM+r0eQlJ+99FiqT6Mqbf+KdPRDYlMJsbKdo6XJAqgJ0z8mdisHpv+Jr8cpgIorO9wZiZ
	ifv/QnnTN3tOhT/6+BqmjzWUtVUr5WU0YwMrfElUgE1hHqdM4wlhjZtpML2o58GvHy1iwCG6kh
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr247146885a.3.1797680966818;
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:d402:8706 with SMTP id af79cd13be357-951d9dd8172mr247143685a.3.1797680966408;
        Sat, 19 Dec 2026 03:49:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:25 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:56 +0200
Subject: [PATCH v2 09/18] iommu/qcom: allow disabling the access flag check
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-9-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1704;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bHohydVGqKJ03ku8hHiI9hkF7Ylv2nqH6FPTpvcriTI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8rP7rX0ylpxUsyZTfduFqNW63ubxu7Vm4pG
 FcXdIKM6a2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKwAKCRCLPIo+Aiko
 1W9jB/9QIMFe/6JzkKFAlfQRNNyBIHIxApAMOMi91T57ch6rxyBxDq4dS7xrEDRbnmhgOivrEUj
 s1k3lNGimeoRRHmDiqzxfX9Hq29u2XLKSDUk53Va98m8IkCzznkQyjEGykVtAwIQAXkCrBaJVfu
 SwqjAs4U5J8Oo381jA6ao/4XO7b14Kf3VhQaDCtD6ckUO1SQ8/rgb9iC21lztkcBo0yXD6s+Bcc
 IFACLKcvMQBYV9hfqRx9zN3e+uV/dBRv6FGVe7MGKWoitmuhvD1amDNLXnNr8q2pfqFypPPnGo4
 cOcvWlu8phz3lAXGyOWIwuf2oravc2hUyKhOSUMmBpQkBQCl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXx4D6fZ649aIq
 njzck13zFbM7zxBdj7//rxss42coSaecF708/tVoXj0y3yL2ZdFLaK9KfHjctVagOlUwHQL0DVe
 iA+08WrT5/PZXtYhEElbm/o+So6LKuHOGOyAEDCuZqtdHLRw7nDiZhT6iHbP8uAgyFmE6SmXxes
 yzE8fBc7XFGMgAoi9COD2V60zrUTTuoMfmBjKB7tISLeGcFqejsR2LCrcJq8TlcByENt3DU2oA1
 KN6eioYJuu15uwukQYIpPNF25tTXJ36qavlCfVQPH0aQPpYB64zeK/YjTsBw1sY+e1aSEijl1HL
 FJ/KB0mbgn+Ar/xWNDQA4kZ6CX8KtPNeYwoksXSOhmzrNhWpbhR5nieOGeUpHRCX2GQL9C253hS
 PjpOado4fKvhIyGPrs2HDMr5SEiQkVkMjzsWRG+mVjnDBxRiK9j+pf7kxhlfTObBtMgVb1UK+pG
 Jj2vYllYDZ8zhbR06zg==
X-Proofpoint-GUID: jk7SPhPbHSXF2Oyi7zOTnv-0BXFbTE6D
X-Proofpoint-ORIG-GUID: jk7SPhPbHSXF2Oyi7zOTnv-0BXFbTE6D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXwTKLOntOSwmw
 44DtcRx8Sz86CE1YFsbkzeQKG7WdY4loVtYfSk2Lk1SK6A9mNCkxN9nUEc1gDuLZWt7OEKUSePc
 UenwIyixLx0OOW3xtPTxdue2PvsclZk=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266f47 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=N8QGO60PzOrCKgfNF1IA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. With
the short-descriptor format the check can be turned off: clearing
SCTLR.AFE makes AP[0] a permission bit and removes the access flag.
With AFE set, both the display and the GPU instances fault on their
first fetch (FSR 0x4) on the APQ8074 DragonBoard.

Add a per-instance no_afe flag that keeps SCTLR.AFE clear, as the
downstream driver always does. Permission checks still work: with AFE
clear the full access permission model applies, and a write to a
read-only mapping still raises a permission fault.

No instance sets the flag yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 799a2c712d9d..38a4f493d290 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -47,6 +47,8 @@ struct qcom_iommu_ctx;
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
+	/* the walker faults on the AF bit despite it being set */
+	bool				 no_afe;
 };
 
 struct qcom_iommu_dev {
@@ -354,6 +356,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
+			reg &= ~ARM_SMMU_SCTLR_AFE;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

