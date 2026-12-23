Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985093;
	b=O1UNZ6/doQn0S9kqir0vYGvCgU1n1D0A0a8xs+8n+5aBiJGe8ng5A2uSOP+76eJs50+u
	 8aagFm8j/lYTBO1buoqWRLFt8ip2Uzs6mcf+ow34e0JiyCl4VSPTnzjYcTIO1tWPePuMu
	 l2fXDkrrtaUGZ9SYtJOBteLyVyTcq6FKOQ/O0WUTypFzcwyDwYeYQEssn8FOUYOOYqSEV
	 mAX+XOagU7mztM1Qs6EIhR5V4e8w8SxUCrC537cSHRekEA81gnsnliSC+MMlrJi/Pjh9c
	 t4SLDoXbh2ma3ZN2Z4s3klOx4UPzmBmoPL04xN6rCXu8moJCkMSn5aqL+U4mm2KJEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
	b=4/0pT+lOcuPrY3hRqyH2kyrTBL1lwhyClAXfbHpLZPVLPh4B9vb/tDlOtilqV65W1asd
	 9CT2BE9dJZI7KeDuio0HgSuDPHoF2Oao8y9TSNR/IaKWzNCgGw6yXaPQK2AQwks5W558r
	 ZliwFXpC0tY1qXAciwQYtyp8FfPxEIq2olWB3YKebE5IneF3dH/H5NAfe2zp+0gj+lMBj
	 1TQSp6Rurym10umCnbg/toX/nHV6g6/6GLw+ljMsBsY+J8S0Dk2BcFxUdsBqXz4GjTpRI
	 qL/FBApx/l/hFEzCCnNVOL2nFRB1X+jGZxF5GyzAKwKkeCdVmdU9xUFDjP20+W5Cy2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RobAygSb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atTj0r3y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B468606A334
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B468606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RobAygSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atTj0r3y
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa7pl3566543
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=; b=RobAygSb8DzljPGH
	s9FT8FWq0A0jodd2+M+xw/vARTysKXRrwpY3c877SuWdj22CCj6b8eaM9shCGWPF
	SDDh3FDsEFoGunxAglep6CgilUNdJY+59/vOg8yczCE1L2DkMnAIfxcjpKCjgukt
	5sGTiFuEQzHbVd4Ch3lsoeGJfavn7foCkLihXPgLFz6NYtcxopBC4ic5NXHe75gD
	hdkI2hLMns/8WjHT6GLv7iEimJq4rngla0NlORLk4/kNEPbEGRN34MzMehlHzXPt
	wXovhA0Bg8cVk5EJ6L80z+mVpcZhfUGSlcgHZq4beM/LnvxE0BKKGRjrTMlT5CQw
	MnUXKg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj1s1f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c91069873so239498985a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985091; x=1798589891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
        b=atTj0r3ygkFSgvBzt1BybbBlvRH/IhiLEc3fFn1BfiR40xlGOM7XF55526AjNVTulv
         e6fPTii7OFU49y8K+EsoXGrm5pMw2qMAyHneqWorYOf7QtvDgDvLBOVTiqZGBGpKWSD1
         jqd5QeeLnQrbzthPQpFcJ/WJPmmIbC85BUhxSSk7NAqDtkWmBS6hK76QoqfpbIp4gRTk
         6m7W1M3drgpTS+scADwuQ4CXYzVLySaZP5DzbLK4WAUM7LIRw2oNwQi697UI5H4QMCgr
         iq4uTuHD5jKEjU0BzwA2a+nGh75wzDfE3MF44R1iKFzAhGgS4SoxaL8iKjb2oZUjd5mD
         R/UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985091; x=1798589891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GdItxLZiT+3TZOjdY2TcYKq8cyNObVtdU9Su1yDVgaQ=;
        b=xECaGnJQVrh5ddohFS7KKrnK2W8DNqLF2NW6pxshNYsvnvHrdcpln+KIsrV1cUUsWW
         gNgSYaB5VIBob3pbVs9ra+bN6M5cmygb9hkyeQCPMUba99rq5HVv3fXODitmNBDAdbvr
         pRRVWb1PMSB288QUY/9MeGdIa/gcJSSR0X9cTXkikYX4wVQeJl+Iz8Yb6uQjRYCLtzau
         HKueDdv239roiH+qDor0tRxFZKYstaCrOvRuyKhCzFoREnc7nYEUhnTid9SnaeQJZYxr
         kzZKkceOQo3jbrl6ZfRlNU3G4ivE+lEVR/84xOPSSWiAq93Wi5AJTOqr0o7FfWCDSdA8
         4yfA==
X-Forwarded-Encrypted: i=1; AL+hErGST5I21pwQg5nEdgPshcC8Bd3kwiQCszQ0seaSk05fP062bahaoirFZCSocRgj0ZfotTChcIViSjj7nV1I@vger.kernel.org
X-Gm-Message-State: AB4q+uFsBCdmCEQwEhayB4et75QdajDmt9nG9VFaQrlpu1gtm8TaBZ6O
	a7El6nFMK2O56HBgX91lSjN1sKAqjXKdFtsYOz08OXlyldcyor7WN12waelyj18cutf/k0PoET0
	8ruSSG3iHmXjJeQqfTfOJiF6YJ1onhmkC9o9uuu3P1fcf3IrZoeLLS8gnalQvMObO1zJs
X-Gm-Gg: AZFdTZcUA4u2xlEq6r5Ko/TooC2k0PDqxBlddLZoOLSqmsqZwwO3wlzP5s2G5E07UPi
	zvi/fLwGFwwzQ6muiZV9OuErFo0F/DBM4M73Lz+9IrwVI7LkwsyW6HMRMXv1uudgp7drgZopliR
	8nYkQDyT2kUfOJhtDFe4eVuEHslvV1Et55fUh/VPpn4946GNlfuT0dysAFljEBpHMuTlL6snxN/
	+ANkU3hEdDFLGtUbZ6b49Wdu5EnWrhj3T8pUxlQvZE0ZR8xguCBzQUAWQ0P1LTgzFpDyPnoQpKK
	WJTWCSZlUS/65N7yPXi1thwuYYCMEUf8jqBcQcEvaKfwTVCjBRr01erscYSN4wJQhD79I0iOORo
	bxKwGvgH53DPqF6Dez5eAri/vENp6IRVsMIWWfRcQOCZwkMCUY5TZQd4Yc2RUKUZlH6ZQ48Qv1G
	ROTH4SmNyfctCxqf/jNinbyQ7hbvMCrClXkKsvbOo3Ek8kJKboJOBIR1dAkJLoEezix5gx7cLr
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr716923385a.63.1797985090613;
        Tue, 22 Dec 2026 16:18:10 -0800 (PST)
X-Received: by 2002:a05:620a:40cf:b0:949:7502:697 with SMTP id af79cd13be357-9562d1827f7mr716918085a.63.1797985090064;
        Tue, 22 Dec 2026 16:18:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:07 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:08 +0200
Subject: [PATCH v3 14/19] iommu/qcom: allow faulting transactions to
 terminate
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-14-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2254;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZjgsZMLFfAJ4pgfwF44SfuM1k/7Apfvf1OCPCljgMPg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMEdMLQsKBDLYVdImz3kDphHinJD9OdFEWAC
 ca7GVMx5KiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBAAKCRCLPIo+Aiko
 1ZSgB/94zVNJB/iIoSKWQh1rAsGPg8YEofJnERmIxD6d/anKs+hsQh+LYU4OstQielBN3MLwG3b
 /Jhq10GiwUl5wnZ6h9KLXeUkNBYFHT7TvnHZZ6jLPaoCKJEZLB7FikUlDxMLc/984KpCdDJQbwv
 prQ/wqv3DJHYHVrebp08oSbMxJotPgItFraQCJ8bJHxNwhBMRVYu3brwYoEhoksfYfnertJSLrF
 Z+1K9/HKrQHRP2WaGJML3UFcwQWPiVh4QUkiee7pdMm3ax2oAeYfv6mLQB2zmbi5UhFFKn5iPJq
 GFjprr4l+5LOjjvTax11/S2hupaI759z9I881dtoYv4CSnE6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b1343 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=HrhGixQSWnQlPW_KxSEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: eMGx4qItMz42IreK5lgJX8gawADFyaOL
X-Proofpoint-ORIG-GUID: eMGx4qItMz42IreK5lgJX8gawADFyaOL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX8zvNG3XhoP5Q
 iuhjW0HpYmJGad8ugBCu8SVPSp5NeVGtVz0O3BZhd6obhzkEi6vtTnsBeBk5eSLBk22w0UyFxX9
 nLIrTgb3/W8fNJRh9FiIqWEDd9FG3CI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXwxPPbPSM8KC0
 CwtQBi783BRc6iAhHOAqJ3bWnMsn4hakLfR0b+m3cutFFHVxT3owcqcZX5xjUaAXnN2CX9KSN4o
 C+6GDi2fhkdElS8KUhHZeirkeBxqihRRecgwergmFyz4hboBiptA3zPOc9rTsPC74s3V4OazRpQ
 PTk7m0IO+JfiukR1hWZ8m6XX5TZTpxTQf9SYXTjjrDFsfboMzqGz7Trr2l/wzuJbs2RJZxoWvUC
 OOJ6bGqmjm2ebKiAsk7TwPuUqjs7hx2i2xnkzgqKTMDC6iMmhwzdHFaHdvjZIDQIf+oiJCSemoZ
 cGGOVGyfW+3kiEwlcMLpmw4UyVZwvrSCZrSnfqQkBOsUwNsN+cpxBQPl9BSFMPkqz7Au8xn19Qr
 JADc3BDrnVXE3wcdfTOaXF6OKLqAIbjMMk3OcxnbODngJmvr1r5/TkjSZq8aoirvTZlFc7qOwhX
 j+0LJh33SQBqTbk2n9Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

Context banks are programmed with SCTLR.CFCFG, which selects the stall
model: rather than terminating, a faulting transaction is held pending a
write to CB_RESUME. Held transactions stop the micro-MMU draining, and
anything that waits for the front-end to quiesce - the halt handshake, and
TLBSYNC - waits on exactly that.

Not every instance wants the stall model, and some cannot tolerate it.
Add a per-instance no_stall flag that clears CFCFG so faults terminate
instead. CFRE and CFIE are untouched, so faults are still reported
through the existing interrupt handler; only the stall goes away.
Writing CB_RESUME without a stalled transaction is not allowed, so make
the handler write it only if FSR.SS reports one.

No instance sets the flag yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index af4159ff0d99..011d9ce408aa 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -61,6 +61,8 @@ struct qcom_iommu_cfg {
 	bool				 ctx_restore;
 	/* the micro-MMU must be halted while its registers are programmed */
 	bool				 halt;
+	/* faulting transactions must terminate rather than stall */
+	bool				 no_stall;
 };
 
 struct qcom_iommu_dev {
@@ -252,7 +254,8 @@ static irqreturn_t qcom_iommu_handle_fault(struct qcom_iommu_ctx *ctx)
 	}
 
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
-	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
+	if (fsr & ARM_SMMU_CB_FSR_SS)
+		iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
 	return IRQ_HANDLED;
 }
@@ -447,6 +450,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
 			reg &= ~ARM_SMMU_SCTLR_AFE;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_stall)
+			reg &= ~ARM_SMMU_SCTLR_CFCFG;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

