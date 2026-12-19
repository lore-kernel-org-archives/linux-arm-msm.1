Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680978;
	b=mjAAGC1Pt8tIJy7sMg7ZFZs86szbKGWDKCQ6P/0gLaxinnxWhuxzvV0CfgE6JFtG/pSp
	 QUBjq2taO4qLBTw3H7hWa8O5V67l9lhEKg/nLQUGYVyMfbDUentb4JUkMGMb4pG7Dc+7g
	 KkoTAwYVyN5tof0fkng/RnBZWgqwItQDadJifA/TRXSiTkmn19NTrgJIyQoDgDEMLPS5c
	 H9Hx6qciVf+qi0VwhUXCfUwaLbnTk9AbV9/EYPveQLnJcznXWnZZWlIGf8vPG03w6eXjU
	 yWplV2IC3Kj3By9giqFAeNda0KXHajQ7xL+Tid0KWLKBWmOVRh9C5Pc/4GzSsvuNZsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=;
	b=I3924ZgeB+H/TXt0Estt0G6iW1aRSzgdom8qz8CvajypEER1t9W13zEy6120Ia8qXEZW
	 77tR+MQQsWBPMyIXgx4HBiS38Z/GZTZBCvKisSQATZX+cOnzqoJaSBP3a7WTlU4mfmYK2
	 n/dkpPhZ2jyxQNeUlzsrdosbJG5nw/QuQaDLM0H5CFQ8dgY7U/h6h0yFM2zgwvOvyVD9I
	 yS3SwcY7ifVjU12WkHcw6orp6/ISKFzOPkdiHsc5QHgb0Ek3J/45BprTGMbShRGWM/rxK
	 XkZV/nW/xBdGGozVT+PwVSXZq1iDOrm+gCxFdpksp70dPIxK8r/XpM9sKH5W0j3OSSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yw3TZTE6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMJzd07V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5079B606A33B
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5079B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yw3TZTE6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMJzd07V
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uVqo4065236
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=; b=Yw3TZTE6ITLBDlb0
	iRpBws3I2cux2OnJXbuUdjCq+gnycnGcc485FzfrRvCOG8kyExFj3Ezpj8feXJd1
	+TSukYYDEa1MBVlqm2yaIGPRYguQ87uVi6q4KthueNA+yryEcYSLO9lRg1M1Zk4D
	BBY6zLzbmqlyXX0GZ3eGcM21sBIGDOBr49i+C/Cx9JShK/rOdHgElHWdUolxxJre
	RIoYLX6UxdbQrGbRGoocgG8T+phg7Agp5javIg3LzRem2roV6424Bg1kod2zwZvX
	pwniPJ7Px/dcoVyP7i9+57H7nzhZe2QcqxTBdyFQp3NkI8DrqNZJrrinLYF9irpt
	B48C4g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t2x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:36 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-948d83322f6so504445385a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680976; x=1798285776; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=;
        b=BMJzd07VmJ3hHzB5lapb59p6TjNMDStlREQjyj7jVJPcOgL6yhtERHZ6eGkDHVHzFB
         kCjIC6c5108ykc6zUhsJPNjomS2UvtZyPRr1pErusYNJUoQlkN4WfLU8rPsIdCdWUg7+
         FiKmqvzCm97Zk5IVNxNLeXWSJqRTmX5WAY1fiqMlJt06QsAMAmqybn8dzLvIkQ0AsU6Q
         AA1oeIG36YDyl4yvjkNM2VrcM4Hw/TXbIt/ZoKXoCSbGIaye0QflgKnq5WmPTnDFVSDi
         dHl4xYexfZti0WcIqUSPup5JRYuVHK/ylS7xN3Lwvpb252kSfBLY83UrqitnSTFRrm4O
         eycA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680976; x=1798285776;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcgMPFW+ibDq3+xOl1BRYv9IeQPwmRl8NAJE2c/63yQ=;
        b=RqPgvNjGVlKjoHHfq5RIk++UtJkYZUObOIW/friemBmQmqoq/cwoQIUYExi1WlYVVZ
         3DuE7jAV3gKCK0LU6Og9MTOeNtJ7HJ0VmEyuShATtmyJwjnYwhya65qS/KpzNEyisTQE
         RdF4HYECZ6KCXCwaeHzdwXSOmYAN/lJYDR0M3I5khdLbkc4QD2WJ8xTQWADu1HL1xRAU
         vi3PwWeOoPRa0hn0jCheeteQIlL+AHHLb46iltXrugzrqUGugmzz60eduQJ7bLvl+R1b
         RiSruv9YKHleUB1/XD1xMrgV+WsM3jcwoz1zB/+/AZt1FpB74GJRzeh4Ya8ei4xee0P6
         OBig==
X-Forwarded-Encrypted: i=1; AL+hErErr7R/7X03lhLioo56FGgVdipOf/l5HapuUcustWYPVaKGtb0gB7eQrP9SNRZ4hvKpNTiOTZkU/L+fF9Pq@vger.kernel.org
X-Gm-Message-State: AB4q+uELZF1/tyhprbF1Thjz8PrPlVtpziEXk7TqQdT950yRtIC5OaaJ
	s6AR03NeRdyj2LtCGLfkU3B8tWg3iQqVP5EM2dj2BHxHxAnnVjQg/4OBPX8PYg08D+bjNGk6Ln0
	hrHPukMpUZEGErlPtj073E1aBsUUw1Cu3Dbm+/E4GvFEAiA1WGXlxLR04u+D6Y3Ut37RU
X-Gm-Gg: AZFdTZeaOlwiSlAZ1Qp9sg3JWDHFRa3dziFMf7wL6yS6e8R731aFGDUC8yUhrBxlVxE
	vM+g8nJ2nCrXO4Zd7DB++zdksvwEKazPMyganuSOaj8Le7MfKnxfRzl9/4tKNgcgz/xcSpRDJs7
	ay1ER4wNkdcNZayOFx7YyG//gOCt+Nwo8plHSXxwBAnqMxyv+PygQoYCiciTW8YjHRh9VEMsIHX
	K5FXPmApXW1IhBdGCCz0NbcAEnlFUwIgGDDGWihA3ku1MUiR5sTwvyeoTjfABRYlHIYHzOFOP4Q
	VIPmWNdNJMvMgElrzZeZjzPv1r0b8jYGai+eJZQgEOf3kxVz9sNaO2HsG93uip29z5MncXw4ka7
	/bw1XJXDlVRttQc95exXQCtGsPgIEXBbsveOwS015eNC2TQ+UfKwwdWr0o6JB2ieOPY2BJI6ASU
	HatNtWIiQ3pIxFGCet2e6lpaGARTmtmiSCzTYf5mEnTkjrTgZo1E44k6que79N/9eZ4stecdF5
X-Received: by 2002:a05:620a:28c7:b0:94c:9c7b:914 with SMTP id af79cd13be357-951dd4c0f95mr255752985a.13.1797680975609;
        Sat, 19 Dec 2026 03:49:35 -0800 (PST)
X-Received: by 2002:a05:620a:28c7:b0:94c:9c7b:914 with SMTP id af79cd13be357-951dd4c0f95mr255749885a.13.1797680975132;
        Sat, 19 Dec 2026 03:49:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:49:00 +0200
Subject: [PATCH v2 13/18] iommu/qcom: allow faulting transactions to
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-13-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2237;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=WfwAxu6+2TT5RP+7H/cA1YgGzY+nZqjWrzSNAXXRL/E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8tTyNwNCV/Ra7v0VkptZhU2gz3GHNH3/J3V
 tO0HcuUsbOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLQAKCRCLPIo+Aiko
 1YZRCACkGbFzxxxrzxEWSIR/ZVruSgn+7ySE/l2fccfsdVKxpXdZ4KBCpf4heYD3/lx4vOGDYjZ
 vJocoLn9dfe9Mayx3qybo0eohpo9e8PRYxJKnU6Skh5rHTpHaRsE7QTsOkmOPfcXO3pi8eCbAd1
 J6PnyT/IyV+Qott2Zwl6MhFocXNRNmF1EwA5A3WYs7YynfwXf+QxgoXDtJFCJOvx2efCl3IN3L6
 dJLR47i7qOMaSclxXPpK3uK51o70suecpRq2i2btpzdYDF3dHVswySZSO/wgFxylGMsJMRzhx6g
 mDkJdcy3VITFrDabl9gTBJ+RcGak88dUL4ernEbjxpJNt6+2
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXxBlNTbnuFEXM
 H7kVhFoQrJR7GWg4dUl4Zus/45bP0WeAkv7bv9mA1OqYURsqujrCdRBYdYU/xfhWt2HEBLoD1YY
 /e9ycYUEwoD7BjOAz3+h02MzHWv49rsqRCdXSlfNNsKMnpIDdVyG/tFqIGLRNSA1TgR1KKjvUUd
 Egx8oT7Po00jXaXdjk36cSzy+90CK6B9mCTvlv28bPg4UuJ5g3ImEQhBsF+tTTfnsyMBP9EQ9nV
 jzOTFTTUCFuDlOPL+JJdn8T4mZt2Ok8U2EJPqhoCAaZvKOKJR54YFDuRXJ4VosiT1TXW+ZCyhGB
 /OVim0pRd4V5nOCNWtWs0SE8JBFoAOa7r8nXXYYOWy2D1dpYuTppMd837a4U+fR53xRj6TcxVw0
 fOmArLJ0mm+mNfS+sxdjNfTQFjveEGxQIwZR2VfV1fn9P5NR8kvVm8ZzSCpk1NxuWhdsypjeSTO
 XLrNq48QwuuWWj/Qwzw==
X-Proofpoint-ORIG-GUID: 7WW4qxXmpwiuJXdabOz5amY-mgnCLeuq
X-Proofpoint-GUID: 7WW4qxXmpwiuJXdabOz5amY-mgnCLeuq
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f50 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=HrhGixQSWnQlPW_KxSEA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX7jWO5PyR+gKP
 mTfNv+HIoSWcUF7sU0IB0qPGldfgM4VotQhX9eX2phv8DucV6JDH+JLH/AwMReIibuxPp+qfRB4
 U2h8yq5MWvd+lNdxD/EhW5SRmRAHvYc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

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
index 2b0c53d73d8b..5000899053d3 100644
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
@@ -250,7 +252,8 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	}
 
 	iommu_writel(ctx, ARM_SMMU_CB_FSR, fsr);
-	iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
+	if (fsr & ARM_SMMU_CB_FSR_SS)
+		iommu_writel(ctx, ARM_SMMU_CB_RESUME, ARM_SMMU_RESUME_TERMINATE);
 
 	ret = IRQ_HANDLED;
 
@@ -412,6 +415,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
 			reg &= ~ARM_SMMU_SCTLR_AFE;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_stall)
+			reg &= ~ARM_SMMU_SCTLR_CFCFG;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

