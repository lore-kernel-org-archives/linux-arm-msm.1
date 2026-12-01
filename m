Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139125;
	b=yeKH3LXZYIYoqZire1ih9fWYP8MBoQzLgEdI94fc5Y2O2E7BhQKW5N+k89c06aHK+g3M
	 igdHMwRf07lvk0wbP6k/i4LshEIVamqDG7XZKlDe67CBg/mD9DDBbxbpDHfSDA18+T2J0
	 fpGuljR5kRrMsPnOaXLVDo+tt5Ose5eJUd1PPKVKLcUvAEDxYf9w53XP6Y9q/lg28FEbu
	 uCKkl8PyWi6ecdK0faqMB1them7Nq0Cf3lbATmGh5yAxHkKKSALiGXc3V1q1Gtw1YQgeK
	 UuPv6dVw6Pa8S/IKIXvrkPVKSkIq1fnWmPvH/RXJnA1rmRrTQkPjbIP+8UFglfDUXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=;
	b=XJnH2WDmSrbrmQv7y7aXelHFqOgZ36SoyzOk6KSGU5luntxwzwE/mFpTS717nBuSXoFk
	 WtWwZRhJKRhdM/seANsFM+bF1LzAOrSIYNv5UxOmw2kwotHQGeLTFaHMFmNbzFx4sJqjo
	 CUuZN5KDODm2BZNqgNQ43f5cfMDjSnpHBkHT3Pax6S3dhKKM8qG1rzJQbxweDiDQpfxti
	 dsoghe4XLnMq6i/22UwyjqfMxoS8DnVgM69NaYN8YALHk2DUpkU4ZGTZ6p7xRb643doJR
	 XwAFeWGq5My+NRG7Iq0A+7Uf1XbrI2Orz6X5nrna5ROi3jkJdOs+I4B+ZT7xkDIexEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JaY6iba8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FtY7UDRp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B23FD606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B23FD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JaY6iba8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FtY7UDRp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7wMA2102907
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:32:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=; b=JaY6iba8pqjdwTC3
	DwQh2MP185u77mdvZ6E7em2ECJaVjF2504ue5TE3cjEsLb3qSQwPkCIvZuRPeQQn
	4RvIdjHhmwwGoaRoHgRilYahitYsTbmPA/cM3QR+/muzA7FXyC4mm/b/TC+hF8rT
	NdbF+0wDQ3m6D3mO818bWy/xY82dvjvIu6aaY9S44vC3wJFgjKGXnT4TPqOPdluC
	gIgi0W3yEBSnE6sZJoCmfQ+z71fg5D50ad1ckWU7orA3VlyrwdeeIMAF0hcXVH7K
	vwaw5qsPAqkqbtK0cgLwz7yVaKDd58U9PLJ91U6RmBHR3TP6nTOXRRnLaxoXaXPJ
	I/J7hA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4thmt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:32:03 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so3879036eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139123; x=1796743923; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=;
        b=FtY7UDRp5OEXR00YnoMEegEd3D/l4U+bLFNSeq7Hhr+V//e4eLP+12cCqtILfqp/se
         3C1evzAuQk8lUnMSYrV8M2hzdmzNgNqD/GpgJPxJW5zQ0WS1SCRXdDD7UeZX4/hQatk2
         DEaLSOvC9+oGiF/dwPmqux5NiJrn7k1buW0yrBEw2UIijWv6Mnmo/cfuhcwPyTvvoiYn
         9/vBSlr+3dNuTurYu5sIe9zlFJawfOWpPD/WadQiVxewZp0/Qki/hIw/q4hB7CG2onK9
         R+HVahyLeMiHej3Z3Dog1d8VYYO81bFWlY1AMX5b9t5+t+aV9lKbWt1sJOZ17eSJq2G2
         P9eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139123; x=1796743923;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hz2XdZj1N82zwwGf5rQXwFrF2Tz/A+hhelwd2ljU2qQ=;
        b=0foyg3ZZppNOcP/PtMnNtOrG8KHqJ1wlRLPqxZBxbpXh6GZMZy/6Z4USaoqdnU12W5
         LLmLe2pKboBadB94pT/jFN15sHLRZHSenyVk1BxW/rD6+g0Xu2oxOQkqe8LsJd94LzDM
         3+0OkoAW7uM8wTKOH7RH6h0lQYTfOLGA/+EFr4ckmx4+00WPtu6gTb3Wj2e1iaoXT+Iv
         Iri+ndsPDJwzlL/31W0z1bEk7NxjRdcJlp9+Ofu+pC8GDDtX+7pUkqbGAhM1AikmWcn8
         iXtjz/X4vr4/ov3ME26WRqBBPIaYhUFknw3OXzMJYr2etEA3c0zciMOIKSINS4nRNDmE
         retQ==
X-Forwarded-Encrypted: i=1; AL+hErG9exg4BPX1kVFiXKgR7k0lL7w7AF0dHtz9bv/N2EkpgulaGaQFTVpCzC72Ff6bzvFY1zqYNBpSb++2GTIX@vger.kernel.org
X-Gm-Message-State: APuU4Z+fe78Mt1o0n4JvQzlyxsQmDDOnIOfcm7xIxxe3Oh0iTMnd8+UK
	BhEH2W9HKfz22fCyCN3IuMxy3DjEE1pHszno2RkAFWZn0MxsgbpGl6GqpN11eTxL77GCbPqhI5H
	PealX9MdnV9m6LpsfRVZlV6r+cxIWRtaWUKzCCkad4BbPDE1M337XEZu4RdrBAlIF/YO3
X-Gm-Gg: AZFdTZeHDcEW0aJEDIVQMfGrlfculaq3VZ48SILDdO5rc48ergHObgmRgWSZRy0CDt0
	etduE4R70+YYZkbs5/N7AnIXZsiTORApkFASPuht4vfx9iOn5hIC7FcOhnNNoET4AFbpctgsQ0q
	hjvYYZI+23SmMMjlcQwPSqFLcFMrImsIz/HauU6IS/bnedQ/MWID0oMYHqNT9sqDuZQCZRg0FZp
	TrN4UpP3cUCh3Mqv49iHsrswm+4HzyS/04y1ofqjzHWgLcBYbHFTvG2xwniAh4OXeGHFEBe8oz9
	5JtZPW6j8LBPXvVt6vr168TWGPV1AD9mm+ir0NFGP176iQbvBg9amNHhlxu8b7mA41mJqGIihbJ
	qBPXJmyDkNhHXK6TRLVh7Z9wAxcCGkujlZ45gzTZwAG3GeZdtFmz073WayVDuiLJqAIeClcEqLk
	/skjKf
X-Received: by 2002:a05:7301:e0c1:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-3856c0d076cmr40580998eec.5.1796139122498;
        Tue, 01 Dec 2026 07:32:02 -0800 (PST)
X-Received: by 2002:a05:7301:e0c1:b0:380:c3d7:c263 with SMTP id 5a478bee46e88-3856c0d076cmr40580962eec.5.1796139121889;
        Tue, 01 Dec 2026 07:32:01 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.31.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:01 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:31 +0530
Subject: [PATCH v5 01/21] dt-bindings: iommu: arm,smmu: Document
 interconnects property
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
Message-Id: <20261201-smmu_interconnect_addition-v5-1-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=2417;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=L9ZDNV193MgcYYJuTHrN/Rk+LSdrA3XbSL8eIPKsLAM=;
 b=ZqnYqDwiR7PmypYG7ZJAv8eFPq+XnMj3FHWEFlpmpqoWtEZjujRYpkaGmHHF4NS5wtLsZekCH
 t8X/Lhum52gAI5h5KOqLDsGTPeivgZ1F+JbTm80oqtibQvMAvmbd7uU
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwgBe9/rmHbx0
 mYnxoVWH3z8YKvAdFdXi4VOlJpYwq6JKx2Mb7p1Qu36P5pFhh4EApyySTcRiVyggaRZAm2drdW4
 rQWyvGUdSNhbbqkD5A5AD3JcBStj42y6wVnh35Lp7ZtCBXqNB7jRJeSuaUFffsOWFuyg72nFj0R
 gvMCVzAWFIsQyeirUs/Z5+a2unkYVYrR3XtsqVoO2bfrQK3k+UVK/nnF5534Qs1M4iRe83A5irg
 JaffLWKFF43kBEbhOxEnsiKAQx/C3SH1NF6uvWcQ04QhfXtWvvB6tUn7zuO7HHO5pk2nUTBTwNo
 EGKmsDceCrn6LkjgQj18Lrbd7a8o6u4Q0enXY7cJj6udm9GA9TmhxrrEgFgDi67msKLTmiRmPwG
 gSb1fJXC0OPlUjnhSFYet6k3KZACJTNZn9+aXLiJRXmDC48/qCjsIcoegevELFkIZOfn9qxHYaB
 tpwtTO1YKO199vzXLJw==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee873 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=LIGS1bie0qojq0S7pNEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX9vf7k+k2bml8
 mCa5faSWjFVsyJqL3wSiOmDHhzZCGqcw9wh3RP+q6wH/K2W79HOs3SOpFmsu9LNnk9mjVIzccuP
 XVn7nz240GU65nmVqhYDHB7Qlw23FV0=
X-Proofpoint-GUID: evWh0BiH7LavHf3F7ugFaxO0cmWBsqiC
X-Proofpoint-ORIG-GUID: evWh0BiH7LavHf3F7ugFaxO0cmWBsqiC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On Qualcomm platforms using the ARM MMU-500 (qcom,smmu-500) as the
adreno SMMU, starting from SM8150 (Snapdragon 855), an active
bandwidth vote is required on the interconnect path before the SMMU
register space is accessible.

On these platforms the GPU TCU is a separate hardware block with its
own AXI master port (alm_gpu_tcu) on GEM_NOC, independent of the GPU
rendering data ports. This means the TCU can be active during wakeup
while the GPU data path is idle, leaving GEM_NOC without any other
voter and causing intermittent SMMU register access failures.

On earlier platforms using QSMMU (SMMU-v2) the TCU is integrated
inside the SMMU block and shares the GPU data AXI port, so no
independent vote is required.

Add the optional 'interconnects' property and allow it for all
qcom,smmu-500 + qcom,adreno-smmu combinations.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 .../devicetree/bindings/iommu/arm,smmu.yaml        | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
index 6748351c7812..ec0fc5f7d4fd 100644
--- a/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
+++ b/Documentation/devicetree/bindings/iommu/arm,smmu.yaml
@@ -252,6 +252,13 @@ properties:
     minItems: 1
     maxItems: 3
 
+  interconnects:
+    maxItems: 1
+    description:
+      Interconnect path to the SMMU register space. Required on SoCs
+      where the SMMU registers are only accessible after a bandwidth
+      vote has been placed on the interconnect fabric.
+
   nvidia,memory-controller:
     description: |
       A phandle to the memory controller on NVIDIA Tegra186 and later SoCs.
@@ -656,6 +663,24 @@ allOf:
         clock-names: false
         clocks: false
 
+  - if:
+      allOf:
+        - properties:
+            compatible:
+              contains:
+                const: qcom,smmu-500
+        - properties:
+            compatible:
+              contains:
+                const: qcom,adreno-smmu
+    then:
+      properties:
+        interconnects:
+          maxItems: 1
+    else:
+      properties:
+        interconnects: false
+
   - if:
       properties:
         compatible:

-- 
2.34.1

