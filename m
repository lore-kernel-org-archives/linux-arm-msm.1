Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985084;
	b=vCbCK1IHOKDIB2mtoaT1e0fHIIb9FFty5ctuYKN7Rd0x0AMNOdPkfIGM9W+DoriLYJaj
	 MGuzpIyBWu79YdzLMDOdZJxf0mbqZPB+745WOelbo0q0mdrh8sfBMdfG3V2WPtX3b5IN4
	 E325dPnnnlO6Abu6i+jRMr4ki6gUZFEPXUlwuQmfkKjdfpTKpffjRkmv6hOY4YM4s91LB
	 KUoZ44gaAlEJBPZzDTjQFV7zLusRcCS/5xj8WwU/0ToNWD6QUQc6D6s0vNcMD8h2WgUv/
	 12cHRWz0wpYSdIOw9f8NStZHY4mYqn5DGPRaIyBtHIh6fIVc1r3NWRdh2cg12CG6JLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985084;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=;
	b=gRY7AApVj1C7AwaOUw5gjLT+k+tAW/7n+FkD47xwLsKTrIg9k2biySaBwAkZYvGsXIzX
	 FGpi4Tud17A+x+txgGeGpQ4hd5QE0Slisa3lDSlxrwmuV4qE6v5ZuVwMZVFqEeIHSgnOT
	 Ox5ynuKOFVTlYmFGJZbNxzntlB+lPDrHpQRRa+0SACKBoWr8R5nzEOz3Og5xhTr5drvBF
	 ldiwDCt6ZCOCMwU8wcC9+i2jUk/v15wnvCezI2ClMgmD99FF7o2CWOzmasTZXEmjI4bSV
	 GdvRe9/7syK+w8fIAZ95mfNVrn/b4hTzzWGulUcxQ+VaZX6Lf8r5CMOnNkDpF4iGryA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rd0dchnn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnoIJz1k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2314606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2314606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rd0dchnn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnoIJz1k
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKawOA667824
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=; b=Rd0dchnn9VftpT+3
	uPlM1saz9VowLI67CR2G3D4Gz8SdPt1eeCmbpNimuLp9KPstn39VewtOpnc4AYgS
	1eoLay7anMWVD7cdxMf8JENZQChKzTKXPXzw3v6FQd+M+dI75yqDlo+jhYrm6VHy
	15Hq0LtUqWeJnGxW+WZ1dvm8rmI9DmNlEDpjX8tQ3zGKdgJDbfCinXU+edBFFTFT
	UkC42AXACEfMiYRaNuHABsUBcwKxjpZdXpihzbPX0xFoVbWmklBeuNjJqUYXnwQZ
	wWBe128g7KR0QwJ/l93MHHk6mYyxvEPjwfR8rboF5CcSjx2i4y+8oqXK1fXbPvAW
	gzgK5Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww2rfb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:02 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9531f865af0so254673585a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985082; x=1798589882; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=;
        b=KnoIJz1k5CK0CoHl270yrCsOA1COl54Ehy5QHWH2FcepPnvDn+QbduKKBf9NpeT6OV
         GiVmcYoEdqefvtE0AGbjUDnmeybJU8O6C0Dmglt5eMh1BB4jqPWzjTVZjVcFT1xlCEPV
         95Y6AoCWU3SfgNX87h/4cUrdfjcfr6OH90MMW9195Z/3GNG/sj5MGSvWPPEMczz2Wq4s
         HX0tpby8Xv9GXKmTUK111NyiJ6G9eLW1JTjJuGj5F89ZeZ1XT4wRBiw+DTGGQ2ELJtzQ
         mK7hwgJzfLpddnFKYG5xW5M6TvzwaT3gnXJS0tFHWcnl4PAInz8wove/tNdVGDY0v2NO
         y4fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985082; x=1798589882;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeM3L1ZwQfTI0XcStZFRK5TFCiGUQxwB3pm9oK+cVnA=;
        b=f/b4vNLjwLUKysOrj/F/5mtGvrBKOtnlkap0TC00/Jz5ASkfY2xJgTkstFYVgfqTFJ
         UD7x1BFF+IUhnt/zG/pYU2HC64KG4PQxaq/odDQeSSEULUZpmOu45bLet8w2Q6x5Ou8k
         ac5NrOX5kz/aXXJ4satRc66DY/O2lJiwRgr+N5frGiLc3XROdZOpmB0KH9aul7C4b+z2
         VNEj7pop1gvNXEXFKNCV1ko0rc7iW9c1xquL8IpKkCO8ajOhidWmHtlwZGiNN7MLgkHw
         Q72/eNNXJ4ZXC8qVWauSnW+hHxabNrojxZL9uQRez1jjJS13PqcWvgSCgSR/cznvm1DZ
         z3SA==
X-Forwarded-Encrypted: i=1; AL+hErHg6MUw90VPJFfNm0xVb1xD3qyAJNkQ/qybiBs/O+ADhVF/QO/nlQi/MLNBHvC0iN/QRO09H0PEzmr83Gmn@vger.kernel.org
X-Gm-Message-State: AB4q+uGjbLDfYyRw4N9d2JdOQcda5iQLtTGzPDGbfaeD6hAxkgtMth4G
	Gw9s0shIfD9yxGpEJ8bsNlKYmCrhIIcfC0HZEPM1ua7LkHrJ6BtqRvA/muTnXKhZnkR+K5DRQGq
	ai+sMYYc+3VaJpVx6k5AM+bhCaegOQsq4mBXXVQZnIlmw1RszQIu3arr4+SAgDoVeLLM1
X-Gm-Gg: AZFdTZeS76PLtJ2JvIHZAqeMJqM2NIg99UBke1KLOLyocfDlKKvc5SqW85nm6S4KaOA
	5BTHWsyoMhU6WH3YfUm+4gqJkzEWR8IwyCSpj3LY10J+Mx15JGDI1MUqevDWwFwND7cQhRbdPjb
	DdP/pvZVcLsCKkNQzXZMw7F5KtcFj28vjvoV8sa4dPqAFEuo6hJjHSxo1BCjHPnmcNwNgIGrVh+
	+B0b80H9Eryp4xYDs69IkeC41q+LYP1fCaBkePM5xhU8VMxgbvtxuLzbywP2quGx1NWwaWQg5jv
	NZn7FXF+eJ8wGYP06TXpT2gJ/WuNN8x2FrXG0YzdHUpF18Byy4a+vfHo2a+gnUPqUxgt5voHc+J
	ODPPFLFMSHARKmBq1E3LuSh3AN4NTuJaQdB2bMERISBWOfX0/NKsLAOdWyR3UFrUB2sQ7aZOPzd
	ati1R5EPMox7c+2/wjF5Bmw0e7Xw+QHFprlnzHaZRT6BoTHftkVFXwPPOsA5ioDOy/SgQDXYGm
X-Received: by 2002:a05:620a:414f:b0:93f:2d10:ea49 with SMTP id af79cd13be357-9562af803c6mr705379785a.45.1797985082163;
        Tue, 22 Dec 2026 16:18:02 -0800 (PST)
X-Received: by 2002:a05:620a:414f:b0:93f:2d10:ea49 with SMTP id af79cd13be357-9562af803c6mr705375285a.45.1797985081684;
        Tue, 22 Dec 2026 16:18:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:05 +0200
Subject: [PATCH v3 11/19] iommu/qcom: handle the SMMU global register space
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-11-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3927;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=d3QKE0v46bpjXoRRWqIH7uRVHBdK0TT0Pm8AkUYCq7U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMCTsRMSR6LOFn8dB4miweApPCDq9R02S5ci
 3jysxTzdAaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAgAKCRCLPIo+Aiko
 1d/oB/4isCn41gLXuEeJBmTOco8S7wyKqIqRSy+yVjYtbRtVjtb/mYwYFTGkbUAjqZ0xZ4S2wSy
 IyKjlSzLa5LmZCNSmg9E/MZZRNdmsOe2pKczaAsvJ6R1O/htFCNiBB6HLKtlw/iPumTqFzP7x/S
 t1rY78bXchg/mNp4Kfw2COVt0Rx54cpy/7zU6Mv/TRS025yfa49nLEp8guI3LBXfdwh4P4mrXlR
 TUuF9s1mvdbCl9pGVLUQM0oog2aqg3R5P+RL+TJun4WMeCL1OZwjazKpzMSuidDkLhXNhmL6NFs
 rBacv69bdRBGTpII44CNNk9eelPY5tZBR/UpBQeVSod/jE4v
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b133a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=Ci0EviP5yyffGhYJtvMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: Nk2EnDdy0aRAB4bjJGxcIBz7iYUUib_x
X-Proofpoint-ORIG-GUID: Nk2EnDdy0aRAB4bjJGxcIBz7iYUUib_x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/J+k3ax4wXwD
 xeM65/IWDU/+5RuK7yrP6J1XRzaGd8iZhm7Jq+DMp58cBGVOTs68vtctGKPwyryKndP0NwO8vq0
 2stZx326Rp3i6bUB8Yrf9YCTSg4J6Wo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX3EjdrtJn8lN7
 BedOFK1yVNs7/UznD9zmHiHWevy8nzMwj3hzomUnvB7cW25o9qJdZrGaBx1bV97vlp57EspjvUp
 O6T4iri0mYGFyl3wwfQ6YEqEojrVDMBmPzTZ/TqV5/EJ8Ww07CUSVZ5rhT3W5th7Q4cXxOq2Ght
 fZzp7fytKUQ0grlVFxQRnlABiI4v9TwAAmMTcpZPp2mcqpEhE7jMoQQRjuZGwH/FZpOr1AzDL0W
 ImRZAJELSx/M8CzRDxUwGl+SpewdEuWNVdkjxXs2PJ6gKZfOo/uoe+PnFc87vM92pDD4XGZ6Awj
 hQf9qqgHg9faqS3hCIvMlGqznq9RdXxEF1vaX4OF5U+bWQoEcl++N2mum+aSx29Vf/pa+rbOkTc
 HjZPoyn4v3N/5J3dX33qw6MOIwRlC3zLj7e4HtOS9xeAhRPh3xbDHjDLOheVUrBqsKOfGbxCpnv
 +gS1woW8j83CXfYOMUA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

On msm8974 the OS has to access the SMMU global register space: even
the TZ-managed instances expose OS-writable implementation-defined
registers in it. The driver only knows about the msm8916-style "SMMU
local" region in resource 0.

For instances with a per-instance configuration, treat resource 0 as
the global register space and require it. Never perform the
SMMU_INTR_SEL_NS write on such instances - offset 0x2000 from the global
base is the implementation-defined MICRO_MMU_CTRL halt request register
on this IP, not the interrupt select of the separate msm8916-style local
region.

Do not clear the FSR of the context banks at probe time on such
instances either: they sit in MMSS power domains which may well be off
at that point, and an access to an unpowered register block stalls the
bus. Skipping the clear is safe and preferable to powering the domain up
for it. Safe, because a context bank only raises its fault interrupt
with translation and fault interrupts enabled in SCTLR, which the
bootloaders leave disabled on these instances, and programming the
context bank at attach time clears the FSR before it enables either.
Preferable, because taking a runtime PM reference just for the clear
would be a power cycle with no lasting effect (the cleared state is lost
again when the domain collapses after the put), and the get/put pair is
actively harmful for the MDP instance: at IOMMU probe time the display
is still scanning out from bootloader-configured state with no kernel
driver holding the MDSS GDSC, so the final put would power the scanout
domain off mid-boot. The same treatment already exists for the
TZ-secured contexts, which skip the clear for banks the OS cannot reach.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 22 +++++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 89a2c2b26f02..820051d6b6c7 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -58,6 +58,7 @@ struct qcom_iommu_dev {
 	const struct qcom_iommu_cfg *cfg;
 	struct clk_bulk_data clks[CLK_NUM];
 	void __iomem		*local_base;
+	void __iomem		*global_base;
 	u32			 sec_id;
 	/* protects powered against the shared fault IRQ */
 	spinlock_t		 pm_lock;
@@ -803,9 +804,11 @@ static int qcom_iommu_ctx_probe(struct platform_device *pdev)
 		ctx->secured_ctx = true;
 
 	/* clear IRQs before registering fault handler, just in case the
-	 * boot-loader left us a surprise:
+	 * boot-loader left us a surprise.  Instances with a power domain
+	 * may not be accessible yet; their FSR is cleared when the context
+	 * bank is programmed.
 	 */
-	if (!ctx->secured_ctx) {
+	if (!ctx->secured_ctx && !qcom_iommu->cfg) {
 		ret = pm_runtime_resume_and_get(dev->parent);
 		if (ret)
 			return ret;
@@ -899,9 +902,18 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {
-		qcom_iommu->local_base = devm_ioremap_resource(dev, res);
-		if (IS_ERR(qcom_iommu->local_base))
-			return PTR_ERR(qcom_iommu->local_base);
+		if (qcom_iommu->cfg) {
+			qcom_iommu->global_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(qcom_iommu->global_base))
+				return PTR_ERR(qcom_iommu->global_base);
+		} else {
+			qcom_iommu->local_base = devm_ioremap_resource(dev, res);
+			if (IS_ERR(qcom_iommu->local_base))
+				return PTR_ERR(qcom_iommu->local_base);
+		}
+	} else if (qcom_iommu->cfg) {
+		return dev_err_probe(dev, -EINVAL,
+				     "missing global register space\n");
 	}
 
 	clk = devm_clk_get(dev, "iface");

-- 
2.47.3

