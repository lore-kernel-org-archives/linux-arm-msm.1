Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139154;
	b=W/sDMMvzw1bKJuC60T650enmiuo8TzIeF2YBE9yOSKAR6Z6CQWCl88mLJboiBOHSkI3h
	 d7RThoLKA8aFBSecFJ64DclcvZCADKIXN5uJ5vc0enrn6CUl4v/d/8VfUFCZMg/1SG0JB
	 9LqhhouwT5oABvyadIkXqN38milVbIpD0P4CaeP5D1rmDcWQiuJB3pveSIs+VdyfSHi1q
	 P3ZO1UjVJvIqvIccoxx8z9l48rbdW0+xfW5tuHdA1MoEfV7JSgfElowXI/ob+RPMW2mn0
	 SrfHPVsL42Ri10TMAqyQpAMUtocCMR8v+wrviBJH4IHu1nm1dfZU4qHUjjF242g+kXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
	b=qM+5EUdnpjmZf38CthT30kl2TtVgZCdmgKuzMJNsGA2xbn+3faDPkAM+Ma76qqK7xxVS
	 PMS/z6JzIP41dIiVK1U5JgyO7M9/a5QiO0NXA+xGPSqx5rAEY8jjR3oK43PJEEvBQo1Kv
	 ibzm/8IMVpzRTMP7YzISJmYO564kFu8PPYz11sJ5DxiHWPKSoho3B4obqNv3hOvYSL42/
	 CQL3fjcjz0S6u3inf4pM/X73bHFA4mgqPFigp28yDFYyvO52vTtq9NDlhw5tD3xn7/4UC
	 X9PVznSgT1hddiRKBwDGxJOtz8ip1IYx8ln7YYFuaKyLrn+UMbAZ0/jTpV2fT35+OyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKQFD6Ee;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTpTEitD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BB0606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1BB0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mKQFD6Ee;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTpTEitD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7S5W2750190
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:32:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=; b=mKQFD6EePPC5QlTp
	q/+pbTkYUpeJs+Gn5bsybVtehiYVTj+Bxx3c94qrf7o7t0b+MOM5FRP86WAe0k8h
	wykIy3qkFhVTvhJ70eQ/XslZ9Awj14qB7h4jUwoUU/dmNsGU8Olxs95GzezuNOlP
	X0lhiDzbPOUCzw0tixDEBYQE0FKjX/NMfeLmPSTP4Ze5DushjPWVpYRkLOBCiPxH
	gwMYVPipJxTNJXtNttxmtbaYLaWXq6QqJFIusXNQZQf6B1om6Vsp3yeqx51vcLHN
	AdsrqlmvMMfS8RdAlsOgzf+FA+57am0erDaJNCsnjmcQQD0/JWN+aC/CUezgjIG7
	JlMn4A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33ek3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:32:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3846d5f54c1so12916233eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:32:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139152; x=1796743952; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
        b=KTpTEitDREzwrbuAXZeQlFDQEoLU/8XpwRssgANMndB7JT7w41BpqlAlPle8RyDpGH
         zD9Hbuir3DJsj7Gir5fG3ejhlzwg4UwhLOv9Mc6lHUR2RIlLMUnrG3IXOizfggrJNOA4
         UVjSIL329W5QUu1EMJM06qozwJdYzieHxqKJMMHSw41eDL7K3DftIdQTepe+Soq8tzLp
         YCM2HiLH7e4rXKk5+5cwdj/+K645avgyYrutZqw9s6ejdMHE5EgDi8ILHt357lXB6whj
         tml0d1yqXOmNzGIOMBMfoPUGgALnpoBz+9o9KiwhjHCnpvk7H9O0VNSo5lkc/lOYiFM+
         1GlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139152; x=1796743952;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gTJJ34PBRpGuJqn3dIfr6XSgt68wKUb5i48fpMe8jdI=;
        b=xX2tDUFq/RRWMYNb2gYVIfgAcTIuIfQ5FRWcHBBblDHR++yRSKpwVg/vKff0aaw6Xs
         wRScelybPN5lBOcuTYTzYas3WbDT7Mtbw+BV7m1eDPK3lc4coG5+oIS7NfdweMBLIIqE
         KnvALG//Gjkg70zzhjk5+kIj4BYTHqbZLB4Tywp8gKqGE5IF185+j6nHTmFQS2ir35s5
         w5sj9ZVPJKthDbjhQGrOzWcng/H+HYGot9B2d9RFAHKNEJpC4YQ+IhBIG0RmZrll23BH
         Udef9kRuhHUmnrMMWmzOI+HzgBUhaHKTe5Y/gZe5/ByAe0jl3QVZ5OX74fcJghBNqoPj
         XyJQ==
X-Forwarded-Encrypted: i=1; AL+hErHVmsKcrFRe6qjxEZVHO6Uq+FxoLEtkOA16eVbiMMYo3wO+16E64tyXLgVh9iz2Wxhg6CZPIUdKBJPCT/y8@vger.kernel.org
X-Gm-Message-State: APuU4Z8uOoI4J4pOIxbeIBxPsUuCrsSE1sKZLqWWVHXH2vJ67Z/vZsLv
	Vc4Yut//Hhl/ZPrw+u97kZ8+AUkTbPz+J9A/lZYhCf4jOdfbk7fvxf2NpW5qUM2REDR16KBYKS2
	TAvmXBFQUPiH37MEL+KYsmzzbM4wzkuqz2zp7T1BubiLZdtudiDvTCWMdQnC2IOh40DLp
X-Gm-Gg: AZFdTZcXAYtgsRoxkIuN3MmADdZDsUbTNapl9nnU3RaTqQN+lQf09LvOgLY0LRp23oB
	P0ofhNZSU4w23rN8C9E3VdhIPD2RIStsvpF6US4ES2uAehDNmAWCXBNblqu3IL1L1Jz8/CPas/e
	0/eqc9nizt8S3SWckoHeBZwu9FAXTl/czIOMVSJaWLbcnRKfUoy1K3uKMxKOOD5dMB7zePSMEl/
	eZCeTVp6XOL3inSYdysnpYHVp/N/RR7HzOixZLRp9o8ZdV5OV1iwgi8CERuAbsfFGoBDqwEbxQD
	C6kBHtIJkp6ZBp0L2NO+Kb/DEWfWBdmP2/fveAWUIQXrCaE8m/Uy1ZbXePECyGQo8WRHttuz3yR
	bX24ONy0SguK7OkWg30yEGp+kMyBJSMHUJTr4Vm3nQyZ/xzCX41ias09BX0xiyL1WHgmI544QM3
	1PJ6qQ
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr28678681eec.11.1796139151618;
        Tue, 01 Dec 2026 07:32:31 -0800 (PST)
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr28678607eec.11.1796139150561;
        Tue, 01 Dec 2026 07:32:30 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:29 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:35 +0530
Subject: [PATCH v5 05/21] arm64: dts: qcom: monaco: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-5-4d22c4b85e30@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1132;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=3LI0tNgS2HRpXGaYqI5/XtulUI7reck8jxOfAKcEdvQ=;
 b=f1URGPe/tAeEPTHFg6VqR3DofIYe/YR7Iql7n9xKYVLAi4odHfDFu7WYEK/K5KSQ4QMK+jxAI
 yeK3gA1rMIXB5Oa5Ro6F1clMdPsaCT+oV1OLAdKpSYJoWj/ssTgELpa
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: 3ovk1AMjbwcNByna4L0bdV-Ii_EPJDwn
X-Proofpoint-GUID: 3ovk1AMjbwcNByna4L0bdV-Ii_EPJDwn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzVcH3tULDt+Z
 O5+vLW0zXAxP1YDl06hyUgNV73aS7Y8Q5PwEPdY+b54fQJikDXk03tCEeKFXBCSU0BpuBEVoxcn
 Q1abBhumuQ5feQ1ZEap3TvIIeMWC7aVQJHkXHT+Huk1aAgmAe1JblgLEUn23rHfVjCqjgU+MEX5
 X7RGe5dr5uWpyV3UsklcQBYFUr47ohJ6r0qdSmCOUuuUn7SIQnRBL53lgMuj8jJxsSQUkHM9oVT
 8LHvLqaH9km2ZLRKVlPUQwXrA3ZjeqpMxrh49XbFysXrbFN/G3dtvp1aG/xl/kHMbEd0lqCfggn
 aNeHVeGrr77c0faR8YJhbtKgKRUxqj2xzCwzJOWsZ1fOYVJvG4al+HyJwbGlppuVAwMIFFnoFrA
 +wmwHaFn1OnErtAR0CZRwlpOe9q4XQccS5sAIs1zv9DsqqxR9zxudZO8M/Gmvsmo7qcdTKGOh6r
 Uujmk6q8VLnN+lPwXUg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXyElcrMZ6VTJb
 67q91IEzvuKLfAUej4IVb2DbQrJ7v5WthHlP83bXwGIHhn1qsivn5IFhpozua11bkNcV6NeKenE
 ZNfnxU87rfTMyOFa+z8nNZBaaFThXQc=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ee890 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=EzTgQT2ADBj4VUy-sZYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Monaco platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index 3541313a79bf..13214aa77279 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -5113,6 +5113,8 @@ adreno_smmu: iommu@3da0000 {
 				      "gpu_cc_hub_aon_clk";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		pmu@9091000 {

-- 
2.34.1

