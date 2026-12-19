Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680967;
	b=GqGHU0te/9ZjBLnuRj4EkZDkGMh4LPWNVyPBsf4CqX2Zo8rjpBOoFXagQqBMAcJ5Ny5G
	 +XHk3Ci4vl6EYrhLrYsqI3pz2gH6STdzedzb2ozhBFgqMf5d2s0KgmZEAck7AsdeTF2go
	 dOf4Sd3sAaXS9s5Ls7O/FL5I9w6p4zMmEJr5z/qnyEdkYWxLaCg9ycyskcAOJ3Y1eyDDy
	 kw5WrrbNKJ+kpRm4ZhRFYFOFiIWwj5hdlOSNq2G1HDN3kDI3RrJtS19hrYuK8alWIIm4L
	 rgfEwL+8QU9V8PCGZcij8IwHcAA0BTzI80A4PDCkYDwiWFWt9IISp3tRo9LZCtC7T9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680967;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=;
	b=bZ2iYjBWz2Smvm5khQdWeOOqW1k/1weheUak/BMziV9iFrkC+LsWfqqs1Kg7RT1kKBI3
	 qbGfTWM48Pu2TdDRnP1hR4FNcGbf+jeCUU5lKhiLjYcirN0fjnGJT3ylzfNJ4sd82/SK7
	 q7e9TM6cDJiIbSfE7WaNDoQL7VhKzRSI8oU+gDxcrDUx8XKRbK/hlk/RySyqSXm0JCoWN
	 OpDNWx/moz2pV6OXVIcxpK4El9LILD6si81ZZXLUD099tj4v5pqjG4uDC2tXEUoGtYrph
	 0hWozIieZOxVM3DmkdHRhcRm/m8BIN579HoNgL0BGbi6OYutOIdA6wYPnlv6pYelSZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MUWTz3ps;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YsjDFzEC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C718E606A334
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C718E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MUWTz3ps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YsjDFzEC
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u6np427394
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=; b=MUWTz3psaFWEyGov
	VTGrmYOAUBHbRbPcI5t+tNTAxdnd/SuMbc8Vp1/s5Rs5KRK/UtokhthlXxWtDyns
	XV16T4e9/dTt7QW5DiuAG7g/rF9pvwn0Hi7a5PoRkZ6mXvbyc7t/Izc9xORDpuG1
	3TGCunl876M9liY2MG13TbgYmYqiYU6dZHKb/CNPVzeITRnI59BPABeKJGH0pM1p
	nA0wVNWee55+J/JKtGZgJ+8mJVj/xxmL8xzx5EO1QqTvCLSVZUcNZdGcqUcwqLXf
	TB/U3teRiYT8j/bpeC1O//fInNnhFbOz39UpluMSfuvRnrYhx/mX592ea4cW8GjU
	wJnvWw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrs0wy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:49:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e09c4d687so484604685a.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680965; x=1798285765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=;
        b=YsjDFzECp4x7pki0kbwfPHhrYxDWAFRDxGv0WTqXPZaxDyI4qllWxxlrka5KuOS/i4
         n8tGDURpglMurpbs/5FiAa6RXN7kdTSLk+z6A4xv60JjOdmc3jsRk8LCi1eLwq4b43SU
         dU0k/SlHAvcWiCJyHzl8E7jITemyQOJN1/3aHoZqFT0iezU9cFJQXSjNLqsMiaBlJ5Ei
         WGRcQYZW8qxRT7vF019M/l9y2VXXerF7R8GdQ9iIJ+vFh5RKvZTOuAuGpU0FBHB3CFXI
         JGeVmAMw7nb7Nhvae9qymYzIhqFLNngvdY9xHcS3qVsV+tO+Ye9kg/oTPbX+DVGeBl5r
         XCPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680965; x=1798285765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=civeNoxpsNCkajiVM7YJ3NVQqtODe9xnlMzDPdxmqFU=;
        b=cy2S2IgrCP3zV2Lww3tH83ASWGR1SHP5eOXReN4NzpUdDX5He5ukkc6JqdfH0slZzO
         EHL7VbgfizzM82A2V9BCIKOixagWkOqtQksjIJAEoPnVsc22da5e4MIK99oj6S45Io58
         ui6v0HtlIs6E37X4hG6yHfE9+L3VBOV5Ygnzkg5USkFYV+5PuCA7o9tGHZwSktTw9Tl+
         K2WTBR5k2xTtzT026be0JkvfivQktSABqpSE8rSfzrAWwIpEzdrw4s/JX8mHuPFSCDIc
         RDYVZdqNyQy6pge92Bf+kvjKIEeNK17t47tsjg2g2VcOXAEjOhcduafsINj6cGprNYrv
         1kuQ==
X-Forwarded-Encrypted: i=1; AL+hErGYKoc97k/inf/SaC13yxyYRLWFEpPcU1fNY5R+Iy8bWQRFb715PDG6Wxcb77wYou8yW777HdMVGlroi5Iu@vger.kernel.org
X-Gm-Message-State: AB4q+uGSZQR3ZBelxl8XMS+vSFO7i7U2fEqydsFsdI57hdJqDiXUgJGA
	FnLyj5BC0uo61F9k19Aa4d201jvhB9DYiI3gQDUaASgXu7Pb89UX3vwgj154CA5Q/i8XkW+vAVW
	S7wQA3E3Q8Nps/ihEFVPsxJQZpog+0+92DGQsgG2XP+gq/n3IBv7fnTPd/rtIojUAV6vK
X-Gm-Gg: AZFdTZeH4bSFzbBIP2ZR3Tlc75FO7ESmfnlmY+lvKP5+Jj+j8LPr6Z7EhgEdQIjh8Dc
	OPM/x2MYiu2jLtKbA22p35DWCPBCp38dxVBd1J9mnGATKz10QShmnpiTTC+V3zgwWYEHIrJlv/j
	NmaDnqV6O+6PY7eDJxcpfgqwzOVEfRSD768hAi04kf+negMzI6Nfku18rF48IkvclTQQ7mnQUSh
	LLdyddWWdvYl6x5ImNen8PjtbnqHWoLqqU8FwpULGVfuVysP26LN9jFughlYpAg9/quzDpnDgTC
	7gvzZIyQWQJGVgrpSKIXsTbfME3N+Rgq/BrGI4uBR1qI7n22aMrZNjrUiTg5uHB8PkQpo3KX9Yz
	wl9jcB4zqfxIrnH7iiQ99EH5TtqIm2zBLklWHhJ05ueEXJRkw57u0+9rVbz1DtOshsXYqPa8mXp
	1t2E32ywuyuNiA9ToHrbSUyUOD4BMdvJMSrtaJgnjffteWGyfnYyF56YcHCSG7J8idZ2XWOulT
X-Received: by 2002:a05:620a:458d:b0:949:7893:397d with SMTP id af79cd13be357-951dc6338c0mr270723485a.23.1797680965106;
        Sat, 19 Dec 2026 03:49:25 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:949:7893:397d with SMTP id af79cd13be357-951dc6338c0mr270719485a.23.1797680964608;
        Sat, 19 Dec 2026 03:49:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:55 +0200
Subject: [PATCH v2 08/18] iommu/qcom: support the short-descriptor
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-8-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6081;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=mYnXd8Rp4I4iqu3ZExAX+DzVE5FUSdaV4hp0e2OaYQM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8qIbs6P1nNKZlgdAx8CeAwuJkmvO+FVz3lg
 qiAyirg2IWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKgAKCRCLPIo+Aiko
 1ZbNB/9ziqQh/RMaP7w9NjagnU3FoZEkDINq3O9Dripm5oFp5hBq64eUSTa7lBR8sAw3dmRHLIS
 lEQS0Uh7kgSolPx0kdeDRVkW3HP/JjbmDvpgWh0yz2/8mT4lpiMpo+UwRWAFdBXMggkS1HwN3nV
 AUm0wPRnICy8HPhJ2x5aCixFm0WnzUerxhpAj6HFpC0BOSmdjXbc68mH6W5Oj1JEDpoKWB9GPKS
 AaD5auaVr4VAIvxilS7LWSTBVstvOBVJ0+ILERl0NusiEoPc8GolzyPWasXxsABJVpVQYbrmrcl
 49wDQ4nXDFhCoalO4938uOXOZ2N6pgTR6D9xBrzm9qd5fqOu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXxf4mqLxzI37H
 WzdjM/NHEKGvGuwrx0EA08Yjqf3AfkhQGRd2b4hEPg3f6P3qgd9dv9Mti+647Etvk0VW4+s74ph
 aVqbwVsqkBmbmz6LkwzukjHUzgy5P1nb5Q2JIoaUghyCc0no5QJQ8JdLedSOH8YbMDvM5yIiVGr
 MRuvknIu8FncJB7chd7chHMIQQmuoeO9ssxwh0vWYdh6S7qP1UntpmHIOtVYAfm5wZJWvCHhUOk
 THAnyoeoHNgWvygMwlvYW/RG5X0dARYXoTqV6nVFCa8K8iW4kze7UhXbxQuUEtGGL1aW+ugeqO+
 W03cueWHDctdKVK++y+f6+RV/OVp1pXjOgz3UiWmJUiyhjuNTRmf0HC06r9Sqq5YOmmbvIEF1oM
 atn5RvqAkAQYciY9N6oL0+EbGgqUYrEmxi3s8fVbGR0mqXtoIa26lOqfF2F/S2iCHzzvmd5lllz
 BwYcfU+oWfZWcFHIzaA==
X-Proofpoint-GUID: u6D8397GrW-CiOMLikLf5-cBvhtVg-73
X-Proofpoint-ORIG-GUID: u6D8397GrW-CiOMLikLf5-cBvhtVg-73
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX49XSBzRr39lj
 PvsmWPeVZAHooBzK2TKkGgPkvtGKJY23AJbOvpyvXKHvvamMvWnw8SJfXr0Cy3JElDbshc6QJAQ
 tiEQnpKzkMPSGTMBZCJezXFV8gS3dWw=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266f46 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=EFuMvbKUvVKM3XI4v2oA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. The
LPAE tables this driver hardcodes always have the access flag checked
(SCTLR.AFE has no effect with TTBCR.EAE set), so the display and GPU
instances on the APQ8074 dragonboard fault on their first fetch. Only
the short-descriptor format allows the check to be turned off. The
downstream kernel only ever used the short-descriptor format on
MSM8974; its LPAE support was reserved for the newer APQ8084 IP / TZ
revision.

Introduce a per-instance configuration structure, selected through
the of_device_id match data, carrying a pagetable format field. For the
ARM_V7S format, program the ASID through CONTEXTIDR instead of the
TTBR0 ASID field, reuse the MAIR register offsets for PRRR/NMRR and
restrict the output address size to 32 bits. No instance sets a
configuration yet.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/Kconfig               |  1 +
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 49 ++++++++++++++++++++++++++-------
 2 files changed, 40 insertions(+), 10 deletions(-)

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
index 2baca66ffc20..799a2c712d9d 100644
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
@@ -55,6 +61,11 @@ struct qcom_iommu_dev {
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
@@ -66,6 +77,7 @@ struct qcom_iommu_ctx {
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
+	u32			 contextidr;
 	u32			 sctlr;
 };
 
@@ -245,8 +257,11 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writeq(ctx, ARM_SMMU_CB_TTBR0, ctx->ttbr0);
 	iommu_writeq(ctx, ARM_SMMU_CB_TTBR1, 0);
 
-	/* TCR */
-	iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
+	/* TCR; the v7s ASID lives in CONTEXTIDR instead of TTBR0 */
+	if (qcom_iommu_pgtbl_fmt(qcom_iommu) == ARM_V7S)
+		iommu_writel(ctx, ARM_SMMU_CB_CONTEXTIDR, ctx->contextidr);
+	else
+		iommu_writel(ctx, ARM_SMMU_CB_TCR2, ctx->tcr[1]);
 	iommu_writel(ctx, ARM_SMMU_CB_TCR, ctx->tcr[0]);
 
 	/* MAIRs (stage-1 only) */
@@ -265,6 +280,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct io_pgtable_ops *pgtbl_ops;
 	struct io_pgtable_cfg pgtbl_cfg;
+	enum io_pgtable_fmt fmt;
 	int i, ret = 0;
 	u32 reg;
 
@@ -272,10 +288,12 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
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
@@ -283,7 +301,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	qcom_domain->iommu = qcom_iommu;
 	qcom_domain->fwspec = fwspec;
 
-	pgtbl_ops = alloc_io_pgtable_ops(ARM_32_LPAE_S1, &pgtbl_cfg, qcom_domain);
+	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, qcom_domain);
 	if (!pgtbl_ops) {
 		dev_err(qcom_iommu->dev, "failed to allocate pagetable ops\n");
 		ret = -ENOMEM;
@@ -311,12 +329,22 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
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
+			ctx->tcr[1] = 0;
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
@@ -851,6 +879,7 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	qcom_iommu->max_asid = max_asid;
 	qcom_iommu->dev = dev;
+	qcom_iommu->cfg = of_device_get_match_data(dev);
 
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {

-- 
2.47.3

