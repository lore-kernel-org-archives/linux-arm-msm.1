Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985074;
	b=SivMZxtMAHM7NhwsU4FrFetCRARc125mu5UeetMwliC24Buva5RW1EAUWDailDQVA055
	 1QA0Iw87Ud0FVx6goSrzXkDAgqy8GiMrypD6NDHLCTtmd3vdETVJglT+WUmxRLaXNuepJ
	 YJViCNEWVxCzAoA5kFuT4mV2CNijTiBQb5Z1uxFqXpLI2Birp9ivEISB/H5TQu/gNYY1E
	 BWx/8eDq3o9JPxbwJrRjj4MuCM+L849jsOLetdI1f+AacL5CP070oX42kfwlwfJ1k+c+j
	 qocjgTs6p9vu3daoAQXM118yiwyt+NWfM08Q1Z8djkcVWqUl7nMsS0Ejp9cAIfEMiUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=;
	b=a6rAh6m1Q3xNwelnegp4D+YpQ3GBGVHtSlHpAUkI9EivuNilB02gHlCORycH4I3Z/E36
	 Hi5I04lFdFTuoKIxK9gbmSOj39zeTsoN/SlrZRA8FJXLun0wexdKFn5JuVPStLouGZvXa
	 DEfJg/ZXwU0TBUhq7ezPkuWWUkU0Qc7C2yg+aR/BoBivn8NcqQj2ziD4fJqK6gX5bph60
	 U11pEGDrGLP0/ta11WH+rk+YG0k3dN/Y1TAf8FfFc9etb3env1MeB/qmwm0ZhmnOZ65qq
	 TW+GFbAc1wKzyeXMDp5K/Az731mS+AQzLIKXcFlyiVRK5jKh7dw3nvMyRXtjaAFog/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A8yT5vXy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XexCqfrA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B399606A337
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B399606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A8yT5vXy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XexCqfrA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa5Xo665895
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=; b=A8yT5vXy9muXmVKg
	ypOaHB+3yFiutTI3UPaUV5YVAaElubKH4w8EA/Qvrzlq6H8yXebMzhfVb/Q1zUig
	Mo5E9RRom5m+lJRvzteAW9aJxXhiZSfhA4/9+iusUHWxINcw6AG1x0xBN/62wlk5
	wq/bWToYxj3A5FkkzBRsvBM2UzFCgnKhpPVDA2ruceppTafSZ548WGr3x1O4w3uH
	sZDn97PpsRWejg4xUMWcPARmfS7mOkK0Ca6d2atf3Kqz1FYZ9wTH9RxFkGfrz4sy
	rbQwhJmHCatWlp0otCHGLSah/bZnCZWuXphGqT8iPqp8HWOLohjcdfgUrN7t4Aoz
	MjH2qg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2re1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:17:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9541f7a9888so194700485a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:17:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985072; x=1798589872; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=;
        b=XexCqfrA0QoxF3zx2HgQMgMmJIiZ2j1Y8nI1l2+UeY4ET96mpTW31AxkhoOMLCPds/
         lpLKQGuSB6OEP2hCmUUywfyYqD1fA1G0g9oevsTQKYbwpNXUp4WN7Yam66PB728dpxQm
         PzqMBuxPcPUYQt7YxIJaX3M0gx2FvGGPjIz6z4Q8T3N/y7A2e4ioAC2ojA7lXCp8XnNv
         FFmgTWFXQQJjmDkJ8T7wsqmWPF5zCRw0zD3pq59KIYa+Xpp7NhU5TSasS3eX5/LXRnms
         lOAey1JeraetfRqzUpCHmNg8TRK/5RZSjyoFeMPxphRj/qvckeTvlLu4bmpzw3iCb1ET
         6dyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985072; x=1798589872;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QFHM5dwc3RfYhm0uUjZmIpxVBu1hWxfDiD/cfFhCYGU=;
        b=2VJqlZ1k6rJYo0UMXEB1+6aw+S4paFzq5pGPopGBhR6mhUC+Ic4aBEgoFi1UEbnJbv
         g1LtNgSb1fiiWf/Hocku9x+oYfMkJUGC2ODe0bfOI0bx9JkTSkecVUgDFpTVFEsnhVCg
         AU4od8kYZ1fpsOGiMxbb+o/XhHJBQO+MhA7Pn0BucLpYAD/y98qAox6a0iOwZSheW9mP
         WBO0kbC0IxXy0U+vnoK0PXcN2UoUk0sSMCNr8ormt8QVsZhPXA2PraQQwtpyKUQh0UcU
         GKxvKSC5wckVaJlvHSsIoBSlHtqp7Bh25E+6aRaJnnGRWg8tXgacS086WgNoiXJEzyws
         evEg==
X-Forwarded-Encrypted: i=1; AL+hErGYxhYC8oaZtLDjbcN8nnPqQahqnr3qVRyFkZ7/GRG3Lvm1zp8lD5U78vjyaxHPPu2pk3/0RR+Hr86MFUTx@vger.kernel.org
X-Gm-Message-State: AB4q+uGDzBAhT2oe+1B8+DQqzQfvM2X8A0aAatYEYZ75xgBNDNJc61ke
	LyUoszF/iejaHSnG5dNApKbJbZ+LkLQOwfwMEn9p5xXtx9tBRuxjR6GHU9XNKLrwX4o43ifnPIE
	/aPpoUhySCGkUASptQY4ATPX+IR7LWkkUJ1bRx9r4aCPRlWoxCxzDELe96VEWiMp7pXMP
X-Gm-Gg: AZFdTZfVojCTbeKipqESNGwy4yNhhNDG9mqBYC9aYILUK/PPFDlt9yHlxVkA+hIXrcC
	D1Pp4i1JHNA7KYjaOz1vz0DTPItqFutBmuay4ie4sw3vgf3riAaPKIML4jW4xLwA+WMR+HhDVqx
	o5KC/g9OqYNcjiBZRIciRQFQQLZTdPsaDd50xBA4Slqw4UvHKDRyCpVEicjgksg9V9JQB+V9W9L
	9tf7OKy+wPqYGHbhcod0cU4ubSmmYTIVh906DxogvUz6X4NSaVhz5i0ItSG/n40lqSTgm0xA3TV
	68h8fqgfd3DMA4hALE/qdpLUSQKXOXT7VzpFFhqgkvo6jLsM1daVHeem3AxkLmX9DCmKymw5eUz
	x6UfgmHEcMddljY23FHfaX7U7U/NixLCnPFJf6mx/xIpk+yUiecfcQgEutNmYHIFDJPnAD8EFLk
	/vmN4l6FHadeRLJpKjJcUiKI3yUbI9OAr1sA/sZjljBTcWYhohBMuQPYsnutf7IEwm10E64yqA
X-Received: by 2002:a05:620a:44ca:b0:955:4181:f2d1 with SMTP id af79cd13be357-9562e0f65b2mr642285185a.51.1797985071351;
        Tue, 22 Dec 2026 16:17:51 -0800 (PST)
X-Received: by 2002:a05:620a:44ca:b0:955:4181:f2d1 with SMTP id af79cd13be357-9562e0f65b2mr642278985a.51.1797985070794;
        Tue, 22 Dec 2026 16:17:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:02 +0200
Subject: [PATCH v3 08/19] iommu/qcom: extract context bank programming into
 a helper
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-8-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4311;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MtwGIErnaMcN2DjHLxs79noRCoyd3Ilg4u642lqYiM4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMAufQ4LOz7rDhATJ5pFlaR5oVy8cHzCQHoo
 4Z00pi5hEaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAAAKCRCLPIo+Aiko
 1anMB/42O8HHSraLRoGMAW9jpxGbac45MYRYmvO+VaMd4JlzlXCZhts4+T7OCYtqK1f4xp/n2Yf
 q1dx4iFl8jjl4O0rQxoiHhtMbSjLjACGyOyFbOChlhhLYek+Ho+EDLu2WRCM+Nipz7pDS/MDXD+
 jpT3bjpVDLOx0+NQXLrxAFoWi11SAlM/zsqDvYwfEuCavpoO1Ew1s5CmxiHk6SVBzQSe60t0i8K
 xrcm9dOXMUjhODukyu9KVAjMudKYCWlprMlmhzhWSdK0Bs3hu9X3EwxgiYdSzd8MdLXaEtlgiVh
 /8PnbuDC7RC0C3WNh05/ZcufJu50JEOlI9VHmElrFS2MnONH
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b1330 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=MSEd98K6oq7_lMZkQTgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: ewtNjmrliPXMEpoVwdSU3bk2vxCFWjzF
X-Proofpoint-ORIG-GUID: ewtNjmrliPXMEpoVwdSU3bk2vxCFWjzF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxmnh3n3l4xPk
 olxXQP/FlUxsD6t14jnFfPzWTOlejbNLhD7PKKh+fDXMhQQzWoPz3+NtJXiXGNDLSSzFZW9fuHG
 guUybm6ExgrafI6VPf3mU5e70074lZ4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX1/oPt0SvUyj5
 Hm2PjDA8pTefvXGW1Uk3svc/YytSWeWXJxhljyXIdGVaXFHmTFDkXWWgXocXg/hkSkRnDf8x9kG
 1fT6AkwQulma6KtM0QClTHpPBZ9W1nOq6Y8ZwjdukseqMzN3QFtQOrvjDcnhvc2QiP1/e++JjSK
 gHe5QJPUu4LQmyX/dWliC9+axYLvTVe8+mzV2EgnDFi5VTydalhNRx6kHWRqPHhL91se9XlESJy
 yaPs4Hp68z5iY2GXe9XYMsqw8qCZ1NWlgBmX9tEt3OBx36/+TT/yl4FAHaKwAMp3ooHo96o4KT8
 EVmNno8R5eIVs/zE7gmrwExMNH/xDdQ9lRf5V6OFE+DhE6hC0iOg4ua6xTAuRLSkEdP52C03JQi
 U8N+mSIqQqFKxD1Gn973w/j6IontRuWO43k7lYQnk92rkdJfAF+Ra/CLhnVWVcs7SFkTwt548+X
 c1n7Du7QgUWzKsPtHkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

qcom_iommu_init_domain() programs the context bank registers inline,
with values computed on the spot, so no record of the programmed state
is kept. The MSM8974 QSMMU instances about to be supported sit in MMSS
GDSCs and lose the context bank state whenever the power domain
collapses, which requires the driver to reprogram the banks at runtime
resume.

Stash the computed register values in struct qcom_iommu_ctx and move
the programming sequence into a new qcom_iommu_program_ctx() helper
that can later be replayed from the resume path. No functional change.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 66 ++++++++++++++++++++-------------
 1 file changed, 40 insertions(+), 26 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 841d09838c97..571e92f5de83 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -66,6 +66,11 @@ struct qcom_iommu_ctx {
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	int			 irq;
 	struct iommu_domain	*domain;
+	/* programmed context bank state */
+	u64			 ttbr0;
+	u32			 tcr[2];
+	u32			 mair[2];
+	u32			 sctlr;
 };
 
 struct qcom_iommu_domain {
@@ -234,6 +239,32 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
+				   struct qcom_iommu_ctx *ctx)
+{
+	/* Disable context bank before programming */
+	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+
+	/* Clear context bank fault address fault status registers */
+	iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
+	iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
+
+	/* TTBRs */
+	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
+	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
+
+	/* TCR */
+	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
+
+	/* MAIRs (stage-1 only) */
+	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0, ctx->mair[0]);
+	iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1, ctx->mair[1]);
+
+	/* SCTLR */
+	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
+}
+
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
 				  struct qcom_iommu_dev *qcom_iommu,
 				  struct device *dev)
@@ -293,32 +324,13 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			continue;
 		}
 
-		/* Disable context bank before programming */
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->ttbr0 = pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
+			     FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid);
+		ctx->tcr[0] = arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE;
+		ctx->tcr[1] = arm_smmu_lpae_tcr2(&pgtbl_cfg);
+		ctx->mair[0] = pgtbl_cfg.arm_lpae_s1_cfg.mair;
+		ctx->mair[1] = pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32;
 
-		/* Clear context bank fault address fault status registers */
-		iommu_writel(ctx, ARM_SMMU_CB_FAR, 0);
-		iommu_writel(ctx, ARM_SMMU_CB_FSR, ARM_SMMU_CB_FSR_FAULT);
-
-		/* TTBRs */
-		iommu_writeq(ctx, ARM_SMMU_CB_TTBR0,
-				pgtbl_cfg.arm_lpae_s1_cfg.ttbr |
-				FIELD_PREP(ARM_SMMU_TTBRn_ASID, ctx->asid));
-		iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
-
-		/* TCR */
-		iommu_writel(ctx, ARM_SMMU_CB_TCR2,
-				arm_smmu_lpae_tcr2(&pgtbl_cfg));
-		iommu_writel(ctx, ARM_SMMU_CB_TCR,
-			     arm_smmu_lpae_tcr(&pgtbl_cfg) | ARM_SMMU_TCR_EAE);
-
-		/* MAIRs (stage-1 only) */
-		iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR0,
-				pgtbl_cfg.arm_lpae_s1_cfg.mair);
-		iommu_writel(ctx, ARM_SMMU_CB_S1_MAIR1,
-				pgtbl_cfg.arm_lpae_s1_cfg.mair >> 32);
-
-		/* SCTLR */
 		reg = ARM_SMMU_SCTLR_CFIE | ARM_SMMU_SCTLR_CFRE |
 		      ARM_SMMU_SCTLR_AFE | ARM_SMMU_SCTLR_TRE |
 		      ARM_SMMU_SCTLR_M | ARM_SMMU_SCTLR_S1_ASIDPNE |
@@ -327,7 +339,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
+		ctx->sctlr = reg;
+
+		qcom_iommu_program_ctx(qcom_iommu, ctx);
 
 		WRITE_ONCE(ctx->domain, domain);
 	}

-- 
2.47.3

