Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985102;
	b=EWWQwuYuVAY1xZZx5r7Pcc9Ewog3oXumzyMVxZV3hIP/IMJ2WA3uLDdEEqmDxzA053D9
	 qMMGhy5z4+ulEqX2cyNOUTq7NwdAk6K7zi9BgEU0AsyrzxPtd1avq6PgDPA9NudkeR4XF
	 V5IfXqH1iCTxdw28oaL1RhTLQLj6sdlP3i2bVR6vSXbuAcMx/WnPHrrL45+pDeIfU16Yv
	 uLCXRkydz5i6w4PwV2t8a98LJkHEFVgOZY/7ENrlpAkT/feSRFVEaFWH3aZQA+cmg8R2b
	 YlAGENPEGm9pvJS294zLvm4iW3XSem53c2nSpQmW/u2OlXmuszDQaYyE/NnnqYx0pKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=;
	b=NNH/NOwLw7/df9adZbT+jUfbmeeK297zUJJaOyqSiaKhdlM7zeWAVrDbd30ISUTT71bh
	 k3h26JS7PMH1R6v9WojgKpEg0yy4Dj74EpTtdhbp33wkNpmUfsUSQ0EU3Vc2RspJCXhOa
	 o85HMosjLecWqbc2LjzCeBcZ+H1m2yZPfpMdZ4M/jsqv2KeIgznZbQ6kZZA2uEQpJl95c
	 QlBCrcRdJX6dlEVfwJb3LjiPVJPj6fv5aAnnoymaLZUUtD73RAYCQtdr2Y6rP0txZO194
	 k3ojekqB6fIFs+5M3+Kia1CM5JxQHppOWCo1c4pjoGlyAMCiSANurVvL4FQa9lrEAKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tap51SH9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkCLRoh6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2535606A336
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2535606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tap51SH9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkCLRoh6
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaIr91308951
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=; b=Tap51SH9aHgP/U7D
	f2If3oN8sTSAsNVOdgEoC2jYsK61o1qdcsuQtVbSVY3IC8xRZX3HzBT34eHxaAeP
	vz675u9OmEq/Y+jQYeh8q9WSJ3sWD9OL88ZUxJjfDKuY/FJyJ/Yvli61JJHLgtzP
	6uzoKJJBi01VAZMYg3Dz48x4hPsQ9u7D4z8sJdjaRzpaPdMlYQGKzrYA6NRsNiBI
	cLclrykK7yYSCZldoI5a6rjETqTcE4e/C6jb/qJUgUQTb61XIYnv928julYiiJpE
	/CORmCtoXHQ0L4oJHJb3eyPrG/SzjOKi6CqBc6t76taP5okXHSHZhmaet7oHoeie
	iy//EA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tkfkd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:20 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75f10so249333385a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985099; x=1798589899; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=;
        b=FkCLRoh6HiyYvZp5pz2L27Xo0NXCRa97W2V3s1Ok9oy78CZt83ZG+eo+/AzAMOsLuk
         s419UbDMrwnaB2bARHV67P/BoTlGEWdUoXuftQBMKmKBXRwKFpH7wEKei7MIGl8SzaOt
         J1d2C00BRUz9BEsZwVKscmg0aSK39J8EbIV11QrjEG2bHF1rIvzXm8D3Yt0w4TrruoBA
         QGpjKGtvhnHtpu2WCwPZHJKQNT+MFhhOBpjIDmVK9Et5zAZXQsmGfmXsD+KRyhvo8px3
         gJIcnw5aUeh3nMXZjY9WyG+tA07sdTXBxFOw2oFYy2Kpi6Uu2DZxiz0cKBVIWFwWLW3S
         0+ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985099; x=1798589899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptNhobUURb6xxGMCO7bnH4Ic3QwXdfbqAhZlXxYNDHQ=;
        b=fzI51q/Plg4ykymIOEWnCUunTi00EIWFIfDHVIwFPN2gpIXRPOXbS7Jf6MKBw7+yLS
         Ioeows+Lz4+iol3IY2YyzXzIFVjQ3W0kY9dxmXLmuBQR9TWbyZtJA1AjHdsRfRNBNQcu
         4D9VCVIx77ea7hR69tBUFebYpMGOqRciJx6dxHy4waFO0hmibE1gs0bG9pQlZNseN7Oa
         7AsLU9HWm0Y2A+8n2urCN+W1fiIIGomEXuMAIpKfczbo8yKUikgdoDUGbfjjxuYqwJNI
         aC8xNLGDPxN//vykVNCeTqy8pNBdBlrSyh8UBwsx9b8gpTBnXj97GsrbM6YevP4WQEH6
         fMXA==
X-Forwarded-Encrypted: i=1; AL+hErEZyTRKPBVauv09lxnyD/+c0lo2rs21N2ebdQx40mxdJEW9tK/I98ctsjQBbPWqD0JFJmS/0mWKur2VrR/U@vger.kernel.org
X-Gm-Message-State: AB4q+uF0vV3XUz6u8H8xd1vmwusUXLYSowX3KSU0gK92k92F9qRZnIRQ
	IwJLq3sl6BIxI9/OHFkAefuWFGsXCBFweEHb0wiYq6yCCwoo6ucVrTvGTeogGOmiOpkgctGyDfW
	dnT09fOEylL2zZ43nMWVK+DWNMwN1tq/IXeNy/TWLUL5KHX6Gzjkqx3vIaRla2HJELcRt
X-Gm-Gg: AZFdTZd6mWh5JG4nH+6dsnO4xJjXrN1H7KLQabb9KLcLlayUb2Lq7AaIeD3lJUWX0Vd
	frx0FJtGU8xX0//ztsCD3X3cSutZPX7/WSVQVr3yNub95ftLSNW4n8DnfKOa7jIG1utBDDcMdFj
	eV5/ZL1YEONYgC9KAf2n2MxpHbzxzyumQ8VARSRHCeQMEFRTwTn6no8CBn6/9uqWxxyoSEC25nV
	RU3K7B8TtdHtv1OBXzX87Il4OaC/8TXTgoRAJiCXO09CUdIHCio61chcUgVaCUPjVKTCO6NonTY
	OapDgzpSnKn1xvr3st3ABZ4F421Trftbct8wT+sG5OvAnDC8WjOSpXPXyuMzvlEvwsqLXhhHO2y
	5K+tcJK7ScTzzBkpBPV4S6hl3BvlmR0U3T/CWwWGpx4ujiSDzKR9qsIC5WlfLhGbdlU291Ym+ir
	ZF4k00D/TF1weBjf4xWerOQ00d0CGTHcJNzBuQ58NO1RF3j+Q4K0jgxjEZoO3oPXAkzP6lhDCZ
X-Received: by 2002:a05:620a:459e:b0:949:6e15:e1d4 with SMTP id af79cd13be357-9562cca570bmr703080385a.56.1797985098896;
        Tue, 22 Dec 2026 16:18:18 -0800 (PST)
X-Received: by 2002:a05:620a:459e:b0:949:6e15:e1d4 with SMTP id af79cd13be357-9562cca570bmr703072885a.56.1797985098168;
        Tue, 22 Dec 2026 16:18:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:15 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:10 +0200
Subject: [PATCH v3 16/19] iommu/qcom: add the MSM8974 instances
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-16-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3456;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=f6wRsAgOaokmuTKIPMnCA6Fr9g+CWLNemn4barWC+CI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMFznB0OieTK6DWEE2ZgrtBY/DLaJXkkxfql
 8YzZ+RY/CCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBQAKCRCLPIo+Aiko
 1XQzB/9hjP04+SJPoLzHBkFHZW02jCIip1rppjEpk9FXX2R+E4XBnOSD61/8jR8z+Jj5cMtU4/F
 1o21wfAw1kiLRXt8ec1J0wG7UuJA6ESLrkU31KWnohcGrnO3oEoLegS9S5PJc62QzJOP/fu4rz6
 1EnchkkvK6VeEwLfmS0eRTqqHsUuoJ0DH5bFtmbG9aEndKTU5hTXlZDohmYHoN/hA2Cnu3UQhlJ
 LoeMfXt51LrGXCy+EXLv05bptdSutsCuUndOIeaC6R1Ib3wnRoexobVEK1nkSfFfbHA5eMJJ5oD
 wtfUkMYcsK/q5x1FXUnFFgRSmyyqx6n3ZMPuQ+7DZ7bgTi8/
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6BFOe7iDcsPg
 rLSg5SQRyyGiTViNPQmgOq3eo68Myua00iWwKxbHvUnpwEhAAkyjAopv+TsYFEImVPHcjyIUcKv
 OD9ezaoWZaTcYqMc67YyljfdspJmeso=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxCxe/FukO4zj
 B6Jd0BXkyhullJ8Q8cCYrPesMvx4fqjPPe6THYNeslnPhQKeazPhK7M27wyEZ/QITy7Qly/pTYu
 dESmvoJddCH4IBxjB5BzVmPzh8komcTvhVegtHjQ8jYGWrlwpxzymm6Ct11Hz6A92ladgNkNvzH
 E+4HLArDWkvQyb2s1uvTxRSdwrTygrGfrw6FYV5jgI5MQHlyuddFuiOzPfk4ZmFeI5E1nwdXWip
 gCvWjCl1jbnAJ4W0fhpq2NKy4gbuJtpn6q9anpvCO23n+sZ20/vEh285j3NsAAthj3iO6o/a2hj
 umb7LsqgquZneh9jd3hLfNtE+0zw3mMoVSfbr0yLG80PCgiY868l6yYuRiRLAaxmgTFSQRkb+cQ
 2DSAEUjdmP9mR024E7xHalbx0OQFERkMEiE+rguCpuACc7RvkgvM/ANWpQSNFgHTNcf/GIhkfE1
 ZsEtfVK4g19Lrpo+FPQ==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2b134d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=GQMCkeVGtYzpGRvxMagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 7h4QkzfEgvsISo5DWavn-G7Yh54GP_vx
X-Proofpoint-ORIG-GUID: 7h4QkzfEgvsISo5DWavn-G7Yh54GP_vx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

All the infrastructure for driving the MSM8974 IOMMUs is in place, but
no instance uses it yet, so the display and video codec blocks still
cannot be put behind their IOMMUs.

Add the per-instance configurations for the display and Venus IOMMUs.
The camera (VFE) and JPEG instances are left out until their users can
be tested. MDP and Venus are TZ-secured (SCM secure IDs 1 and 0), so
only their context banks are programmed, like on MSM8916. Both use the
short-descriptor pagetable format with the AFE quirk, terminate faulting
transactions rather than stalling them and halt the micro-MMU while
their context banks are programmed, as downstream does on MSM8974 v2.

Verified on the APQ8074 dragonboard: MDP5 scanout works through the MDP
IOMMU.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 70 +++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 09742d3e3afc..c724262d769d 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -1175,9 +1175,79 @@ static const struct dev_pm_ops qcom_iommu_pm_ops = {
 				pm_runtime_force_resume)
 };
 
+static const struct qcom_iommu_bfb_reg msm8974_mdp_bfb[] = {
+	{ 0x04c, 0xffffffff },
+	{ 0x050, 0x00000000 },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000010 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00006800 },
+	{ 0x15c, 0x00006221 },
+	{ 0x20c, 0x00016231 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000034 },
+	{ 0x414, 0x00000074 },
+	{ 0x008, 0x00000000 },
+	{ 0x00c, 0x00000000 },
+	{ 0x010, 0x00000000 },
+	{ 0x014, 0x00000000 },
+	{ 0x018, 0x00000000 },
+	{ 0x01c, 0x00000000 },
+	{ 0x020, 0x00000000 },
+};
+
+static const struct qcom_iommu_cfg msm8974_mdp_cfg = {
+	.halt = true,
+	.no_stall = true,
+	.fmt = ARM_V7S,
+	.no_afe = true,
+	.ctx_restore = true,
+	.bfb = msm8974_mdp_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_mdp_bfb),
+};
+
+static const struct qcom_iommu_bfb_reg msm8974_venus_bfb[] = {
+	{ 0x04c, 0xffffffff },
+	{ 0x050, 0xffffffff },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000008 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00013205 },
+	{ 0x15c, 0x00004000 },
+	{ 0x20c, 0x00014020 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000094 },
+	{ 0x414, 0x00000114 },
+	{ 0x008, 0x00000000 },
+	{ 0x00c, 0x00000000 },
+	{ 0x010, 0x00000000 },
+	{ 0x014, 0x00000000 },
+	{ 0x018, 0x00000000 },
+	{ 0x01c, 0x00000000 },
+	{ 0x020, 0x00000000 },
+	{ 0x024, 0x00000000 },
+	{ 0x028, 0x00000000 },
+	{ 0x02c, 0x00000000 },
+	{ 0x030, 0x00000000 },
+	{ 0x034, 0x00000000 },
+	{ 0x038, 0x00000000 },
+};
+
+static const struct qcom_iommu_cfg msm8974_venus_cfg = {
+	.halt = true,
+	.no_stall = true,
+	.fmt = ARM_V7S,
+	.no_afe = true,
+	.ctx_restore = true,
+	.bfb = msm8974_venus_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_venus_bfb),
+};
+
 static const struct of_device_id qcom_iommu_of_match[] = {
 	{ .compatible = "qcom,msm-iommu-v1" },
 	{ .compatible = "qcom,msm-iommu-v2" },
+	{ .compatible = "qcom,msm8974-mdp-iommu", .data = &msm8974_mdp_cfg },
+	{ .compatible = "qcom,msm8974-venus-iommu", .data = &msm8974_venus_cfg },
 	{ /* sentinel */ }
 };
 

-- 
2.47.3

