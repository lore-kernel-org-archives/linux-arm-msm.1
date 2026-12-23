Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985088;
	b=U6BBMpuIuKt3iPMScO9mYbgJ1mziF9EpiJvxqaPL/bVKELe9Vy6zQnXanSI15UPDmMum
	 +7DRzbfY0G2Ai1rDiY9XAQzctKpBW6ySIXXoIcMkaZyMdJLYKnxYhwqheW5YSBrG/+duY
	 uxJTJFyxfh+zxhzZ9tbeBnUI88md8UantMSM/ljdSr6E7kzDcCX4jRKxFH/2viLUjqYUm
	 qDhqZH0Tw9JZwgcJsNa3xcT59CwFRtoZ+puY+fddyPaFmwKeMUHoafeNj4kkD4F+Gj43a
	 8HzJLpTslxEzwpHs2pwbKToLcPZC232DfPbHhIJcynDtnq9O5FoH9lqUurDIL73X/RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=;
	b=2qJavmm/TW2qnlaZx9S9fNriuUO+SF43G9okNiNG76c9hAfS/I/r+8BqDvpUM+rPW2W4
	 FBnzjLFCQwzgxG3Ft0401sZ1iqWr2P3xuv3pt/ElBL+nIoVljF5sNXIrKqefjVDsdj5ZE
	 m4vaoWu5NwS5exXxuUnK8FLhGr90n/IKMe2z1/omiTi2DDsVlp40zrSfZiiYXdZ9ABiI/
	 cnl7GC0uRJRR5sW+dCE6bjrZ06RRbYNcTy8GUrQ+klgu0McOjzGeb5Xx2BtRPdpC2Khvb
	 rxOS5QCQisEclG8M7Xi1HRYjOlk5PbnQn7W75n16s66iBicnbDflGMsBLUZVRutbUrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXJUD+zC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q6w0JaDN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49592606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49592606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXJUD+zC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q6w0JaDN
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKaB5w3718323
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=; b=SXJUD+zCpUcQaW8o
	7iAOC4AK4S6dNCmZJZ62gpSFEQeQIYadJDxxjtEaXyieyO1LvPEMku9bnxEirdp0
	EXun5OL4BVxOYop6qLy96OZlRDoQb4dJIn3VSjzgqhkvLFFaQXTCbp/mAv6Z1fR8
	eT+9ByxbIGMXqNCHyH6P7OQH7QxrY5L1p14CCnKkUaPPlH4yYNn3m/MldneP8WMw
	tS9n0rIU3Nu0a/4Kh+q4nBxNJtsAaZhg8L+UbavjQ0/n5znakPXBWyq5bKezdLrG
	l5ImkFhJo70yepNP47RSP8QUsN5GQ8JMDTGlXqjQbpTRA6BS3k5gXLi56dGEr+vH
	FriGHA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc42tmj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 00:18:07 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94e82c0d587so192779185a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 16:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985087; x=1798589887; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=;
        b=Q6w0JaDN6orkDmilEuqxATHBz2ARfHJ2q8KJPEMZ8o7uvpvxBRaDxgYoYnWSMejdR9
         GfwY1g/65durUcOXVSa02fqLI9hGp8YJL62/0MWOymuMLeiYXIR224hmjRWCVIdU+Pv+
         sGrb2RSL1pYIO+JIFjbnphj01Mlil7gf+Lkd+VS/NmM2NsAl6+qqdheqqHjyOT9rei8t
         lP94Pgi++SSNMAthw42Rrr7URpw6AH3XnvDDuc14xWTWGSG1Lt3yp7bHvGEhH1t0aXxA
         RMoFauO08KuvrxWuJwsS3qVMNefXYSiWStU8CddzZ1x3eDqoPd8hLrCV42o53VDKRNKl
         FUgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985087; x=1798589887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iCrMMBxBcL1P1pQSG6SJaZo8D6q+rZqqMeOQPBA1ok4=;
        b=wWLbWtXPrfr1J5Nmewt1UP0NLGFaipNlRptBmRLcXdnW/9vnTo0ezFA92ozrL14mVQ
         GERFItwHJLFGtoU7sSbh6xJnhko6oyQdXFx1u4RBiobxV5bZS28e1IhIY7kxm0fmmwe+
         yKIZbI2L2pJ5L+PioTlVj4sgFO4yKIsP9QYT/O8KLAlqRyKKToQ4JoHDxx40dOLx45yZ
         /L94KKSyLfFJOGwxdar2QPexNbSvAjRxEtwiqN8Gldwz3U5ZTCz8X1A+wf/SzobQIGhx
         EfYUQ3xz/8yZNvjnhbPujKf4CPbTgjrAtSgL14Ib5/JGMzQNJXWYNl64aB0h7g9ZqdW0
         wbtA==
X-Forwarded-Encrypted: i=1; AL+hErEwyjrU+kbvn1LtimWEzyFqD/WimqZQBGqMtmS+RPWyCYDdVa3wAGggiM+5EizIvIdvF/EcN8wGnFc49dCH@vger.kernel.org
X-Gm-Message-State: AB4q+uEpXadFQJBbgV9sxlAJWvclvEDCQ5V2bfpUGFuLWzc8nel2EyD4
	5DuKriSbKaf2I+rOE01bdSCniEJIukS+Lb6VOAXHPmk1xqFC/OANkF7g+l3YDpoq/PEKi76RCyn
	3zuxvVMsHcil+mOZe/BvqrJIPTt+ZrirEUTsoyeVIv120/0DnYw/ImLe4owEfIxeV8F5l
X-Gm-Gg: AZFdTZdbQE7s7K55mkAIZJVZLLeFljlDjQs2lMILdAbCgAQUMqcmnLBB/B9cOcoTpgT
	jgzi8mPFHa/lBSVOqZUmIVGgZKp5uUgLdc5/wC8e/KW/Jj6WXGqhdwbE/22Zbe3wNyzXCEn27lC
	ux4thgr8askCgtsqhjcLLiKerDNGmNkBC71d0Oi8Ph6nYbRi65Qi62jssQxLFs+HYvoUWx9kdu/
	PcQEEggr4iarbwKFDES7kjwvYQt+FfuCkIxPA3dxsArEfhFpbeeh7OB/d/jME+Ct5IyB8a+SscM
	9kKKuvRJjXE+h/fUukDEvTKR/O65szn4Fr5Y9kcLR7EoM9zav4oTtXU2c/0QLpWZr2TbielctHI
	bEZRLuuS2lz2abdqm26hMOSynv4438YFa5YcReZywaR9YfvLHa4pNQAU3CqeVZVe2i/u+VveZu7
	8yUw6S19Jd4OfPk8RCWPUujZqw5twvb8jvUL64cYQfwN14rhDYCUss0r4N2lMUgPahE9utGo2U
X-Received: by 2002:a05:620a:454f:b0:953:2649:e4b2 with SMTP id af79cd13be357-9562c6c762dmr681496185a.32.1797985086478;
        Tue, 22 Dec 2026 16:18:06 -0800 (PST)
X-Received: by 2002:a05:620a:454f:b0:953:2649:e4b2 with SMTP id af79cd13be357-9562c6c762dmr681491085a.32.1797985085982;
        Tue, 22 Dec 2026 16:18:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:07 +0200
Subject: [PATCH v3 13/19] iommu/qcom: halt the micro-MMU while programming
 context banks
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-13-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4591;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Km6Nar7eM+GrB84KSGFD6AIgVfpiYz0I+adKcwhtl2A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMD6701BTqePlWYKxGkp7IkoqXI5Z54QdHCg
 EKccyBBRHGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAwAKCRCLPIo+Aiko
 1b2vB/4xIk8jS06VUvRi3KTHQ6WFClWIZ+YQ1pWyaJP/11nIDtkLvzpPY/GvtlZOZohu7Jt6G9O
 08o0uMtf/eDoQqrVACQPy4E9s4kcylBFs0ExJd7hz4uuGCeMJwGekXZSLGyMPS4OjmIJ/YHZTFi
 BgnszByCZRqvg127LIuZIBwmtHwW0mY4UOHlB8uNzU/QlMHVISUtjiEO1qzZvMmWoSV+gYq36O0
 UqpjnkMj177X7sUUi2rUsN7LYHjsBfqkvltA0R8+p7Se21hTS6jqEUNergZjukyVjlyCGJ7P/Z4
 WGvQm8+OiIif/+SjQmR25kijrR1qlkp/lmKzfhoWpiFO8naT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: n-pSEfS02Fifyt2L7Vg9XdxVxMBK2akY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxdwIt9UIdNGS
 drBGhfCkYbFjA1C41NjAKZbv8dsEgYWNORpmYCXSDRlhDJUsH7pBbGg+p/Afj9xGRbWVsGq5pMX
 3KKeEv616ISXOzYIi12LNO5hzh3DwkmsrBo1OorMjcMbDIAfUHDLHL/Rzxj/zR9+Iwds7WsIzpO
 7lfT1FxN/zOfKgTXEVSFHu3TnW2CJVDiZMa6PgVsX+9mofyB8KnV943WLpDeNZ8Sb3+WsuRWAl8
 2QzRQQONkjfZq4oc/LUnGHxmLJ0LsrDqCsU1BErSRxm0UE6RzLTnJ4nqccG1zRmcWMJ8MODIyyp
 0+muvfe7ym+V70v2xMokv1zUKwwUJyXjz90F4QwoTImwKm9IFGZ5qRDM910TuOYYRepI3yRKnCI
 Orxy7auI3rHI6WvhD4xXJdmQoSUfUIjiG93B6FRzxe0erTMOlIbbjvCFQ7L8VyCk682OSFurS72
 jUeR3uFNYlwd2znfaYw==
X-Proofpoint-ORIG-GUID: n-pSEfS02Fifyt2L7Vg9XdxVxMBK2akY
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2b133f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=3K1L26fHcIV91VHLagoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX2tctTtpcnVtG
 yOivoq7Yo8EQopj1Vah06KKvv09pvD7lMzFkUGJJFD3EOGekL8Jmgyfd1UacrZY44LhUVjjG/ug
 yMzsTRgYBHY/wiUf0ZBCvI4ungq7y2g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The context bank registers are reprogrammed underneath a live translation
front-end. This happens at attach time, again on every runtime resume
for instances that have to replay their context bank state after power
collapse, and SCTLR is cleared again at detach time. Rewriting SCTLR,
TTBR0, TCR and the MAIRs while the micro-MMU keeps accepting client
transactions races the in-flight traffic against the new configuration.

The hardware provides a handshake for exactly this: setting HALT_REQ in
MICRO_MMU_CTRL, at the start of the implementation-defined register
space, stops new transactions from being accepted and reports IDLE once
the outstanding ones have retired. Downstream drives it through a
qcom,iommu-enable-halt property.

Add the handshake, under a per-instance flag as the handshake is not
wanted on every instance, and bound the wait rather than spinning
forever, so that an unresponsive front-end degrades to a diagnostic
instead of a hang. MICRO_MMU_CTRL is shared by all context banks of the
instance; the context bank programming is already serialised, so take
the handshake under the same lock.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 52 +++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2bcb5fb8839e..af4159ff0d99 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -35,6 +35,14 @@
 
 #define SMMU_INTR_SEL_NS     0x2000
 
+/* The implementation-defined space sits two 4K pages above GR0 */
+#define QCOM_IOMMU_IMPL_DEF		0x2000
+
+/* Micro-MMU control, at the start of the implementation-defined space */
+#define QCOM_IOMMU_MICRO_MMU_CTRL	(QCOM_IOMMU_IMPL_DEF + 0x000)
+#define MICRO_MMU_CTRL_HALT_REQ		BIT(2)
+#define MICRO_MMU_CTRL_IDLE		BIT(3)
+
 enum qcom_iommu_clk {
 	CLK_IFACE,
 	CLK_BUS,
@@ -51,6 +59,8 @@ struct qcom_iommu_cfg {
 	bool				 no_afe;
 	/* context banks lose their state over GDSC power collapse */
 	bool				 ctx_restore;
+	/* the micro-MMU must be halted while its registers are programmed */
+	bool				 halt;
 };
 
 struct qcom_iommu_dev {
@@ -261,11 +271,49 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+/*
+ * Halting the micro-MMU quiesces the translation front-end: it stops new
+ * client transactions being accepted and waits for the outstanding ones to
+ * retire, so that the context bank registers can be reprogrammed without
+ * in-flight traffic racing the change.
+ */
+static void qcom_iommu_halt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg;
+	u32 val;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	lockdep_assert_held(&qcom_iommu->cb_lock);
+
+	reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+
+	writel_relaxed(readl_relaxed(reg) | MICRO_MMU_CTRL_HALT_REQ, reg);
+
+	if (readl_poll_timeout(reg, val, val & MICRO_MMU_CTRL_IDLE, 10, 100000))
+		dev_err(qcom_iommu->dev, "timeout waiting for micro-MMU halt\n");
+}
+
+static void qcom_iommu_unhalt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+
+	writel_relaxed(readl_relaxed(reg) & ~MICRO_MMU_CTRL_HALT_REQ, reg);
+}
+
 static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 				   struct qcom_iommu_ctx *ctx)
 {
 	lockdep_assert_held(&qcom_iommu->cb_lock);
 
+	qcom_iommu_halt(qcom_iommu);
+
 	/* Disable context bank before programming */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
@@ -304,6 +352,8 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
 	/* Translation has to be enabled before the master resumes */
 	mb();
+
+	qcom_iommu_unhalt(qcom_iommu);
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
@@ -510,7 +560,9 @@ static int qcom_iommu_identity_attach(struct iommu_domain *identity_domain,
 
 		/* Disable the context bank: */
 		mutex_lock(&qcom_iommu->cb_lock);
+		qcom_iommu_halt(qcom_iommu);
 		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		qcom_iommu_unhalt(qcom_iommu);
 		WRITE_ONCE(ctx->domain, NULL);
 		mutex_unlock(&qcom_iommu->cb_lock);
 

-- 
2.47.3

