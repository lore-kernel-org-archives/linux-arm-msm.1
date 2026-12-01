Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139180;
	b=ACS90mS7nim54gGJcpl53rmEPLAXxonXPqgTB/OT2OurggoCLByYiUzGYwrz3dGYAv4Y
	 TyO16zJJbdBxDPyEbYObjOOCHUFWuzV9ojUIqLR/wFdqY/xBCrwuCKUlATzHdMxOU8mRR
	 q8LgtWUNhhZnVq4un7NZatlf/Jjil7JapZp8/7AGtAEYkquVOi+7eDCbeAVx2EE0ICS9f
	 OFPWARq1xRnSoz6mJqfsGbeIlV5E7NMb/3dnz4Lb+sW99gqtM76mCodrCIWbSh6Dr3x0b
	 wy6Crx5eMr6YyKckk031ZRq6oDBN+6X0SuRFE6WeZ89E2vJa/wDAgmdHO6HzBigAI9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
	b=oQl0PGTBXKnttqo5QmQcWI9697UlWJz9azL29GhDW/+N46FiKDBobIQOtXcmlAJC00za
	 chBBDStgy370/7+o69r+JD+u8b87i5/7+it8UMLIn8kmwG5NR7rr30UgRWesFo9ERJMgN
	 gcaTCeVrZqb02yY0Li+5N7n6+x3jcwvaA2r/P7oQb8XY9jMmMJa2WFn2XIo59oqN+5vVC
	 vpaUsWXRNHYDlyerSYVkcyaLPyrdNO+/SDip94bj2uXsD2vSDXh3sP7zVLEfKVmx+VR9+
	 gsf15oXIn2sxuLEo4QLYymi5tE2piv5XIOW5jIHNRLWEh6j6ew48AX0hk7+j4FQeI8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNM1dPl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WLn0fHOd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAC8606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:32:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABAC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKNM1dPl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WLn0fHOd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6pKq1079492
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:32:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=; b=YKNM1dPlTtyxHj/F
	bJ4IAPlkaNWjkP4UAcW4q+KeDAFwnY5bgmhzz3mAtVX8d9NNZMVjYCTY7/UGDV7B
	m0ObREG90ArFrOjUd8AkKy9VNNUpGeYBO+MuFxmRNpZgOh+Xz1WV37sTBziG7WNf
	cd29GKROgRpXHyqgYEbCCu81AIPmWv7hs6OFE3UieRW9iR3LDdSlfEDmQ5aXZ+Od
	rdGl9frayyyBqrjCWQyB3jS7uRXBi0fjE+lSqMQFp3Y7KGoRbe7BBpchWZByckhT
	6ZTzWpaMR49yT6r9+BLitLJV6RKRPqzjx6XRMhpB5Pyi3dYr+VnZuCtJTkwljCY8
	IMSqbA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2gs3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:32:59 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386177b0516so4262761eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139178; x=1796743978; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
        b=WLn0fHOd3xpOBtApoRrqF3Vy+i+uZ7lVqKkmRt51BAFZg2C2U6Fo0Nk17Cz4qNUaeD
         yn9JMQsbCJt1oWuYxTJNStLRfO8J2TvEF025fP3VfqHl0I3zPbPSyhDdbZcXytfchnyD
         dSZh3Gyv/sB6kWzs45BXOzGwqRLiLJItlcWQTcMeQFYMa8s3pLsMsbdBPQGCN04e7Ev6
         6rBffyY5mHARuDIKr4E899Zjr10jZSi8PpT71F3uFQXaDfq58yMR2i6dgepP24Obd741
         6ksSE14PIqO6JgKXiVsd5EAzR9ixvn6fDXdQJGn+HTWaWRJbVfbA5xj6RhsgVhcTInGT
         Wlww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139178; x=1796743978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S+Q7VFzyy36sudvNNZ4rTNcoOwPM69FcZIuPkSmaSlI=;
        b=kUTNXLC+0RIc+th53sRzoVQ9CE19zKDV6nEbq5RqDuREw2xtHAC+6J+VPy3X/KDVe2
         KajUXdjiY966UBTMk7SYjJVzADhBqIsTbrK5nAH2afixjEduyIZSaUuoDGSNncZaiHmP
         oi1ZK5LCl1R0A6/DdKymyw3VoEqyAsFNuN2zeWfo0/SeoHwrq52i7JqKj6bNai/C3BXu
         vQPYlIthZb0hfM9hIMbAv3X02Dxaa9+Rz30hHUuEWqdlpK7O1wVBqZnigrDpcsg5fujF
         SQoTg9Vm1WLRaxbJJb4xbxLU4NhGdKoYRI71MPUV2fYKnByqXvZAAnkJsMNQKDQjqtt7
         Z+UQ==
X-Forwarded-Encrypted: i=1; AL+hErFl7+oHJc4uRF7EgnoOWd4QOxtOykscIvml8UI8GFCrRu8mrQBSseNUfVwXR5g1MgnE4pBms2TwBToe2dMq@vger.kernel.org
X-Gm-Message-State: APuU4Z+aegdguOSLUHqxi4u/lhadDY0c7OQ0FpCIyzvWWNN9HPbU0Uru
	YLjsVQ04ZzKUl0viVj4UmOU0dXuOPikbI40CjQYDtNMY0KR9eG8D10UsX0kOAyX0F8EtoamW48i
	jqDTf6c0VssYc8wC2RRmgb8JqWqkSelHT3TY9PScJ14vqfulvxMec8QuYxsa/mx7kdoSN
X-Gm-Gg: AZFdTZcwcBFic9nLEso2YuR/XfqJ8wZ8DraAu2gknD+nskxuFa9C9xHv6mOzGzU++bF
	DamLYMo2+/EdmFEQhezLTom9JwW6ket8rHBRmk7Eh9jmxjYU9b0bPKQlf4abTGHXJFK0DajaxGF
	DHxFzX1RFXMtpo9n0mk5i0DheUZ1yT2SFp8oIrbUubiCAfJUrVoccN66JZ6SIaG793Jy6mP7GvS
	AYIoyaB/znj/vh6cq/gB56HFqE23g9TKlMnTr3BlYTEy9Dc7wOgIeQCfBfK2OUFq4CPopqVIzIE
	dZ8dDSa6DelL17jxeqsNnVNCXFMCOn5oEdTRVGDmDGG5SkukCLKYgG3/6xyZFYef+YmvRcZy54t
	t6585DiDdBwp+FfIo8NRxz18w2Dued5aSSnneQZ9Udh6mA2OQ6kn9Yo+IOC0ET8XPMELUqTulnV
	H/NnK7
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr38520822eec.6.1796139178185;
        Tue, 01 Dec 2026 07:32:58 -0800 (PST)
X-Received: by 2002:a05:7300:ce11:b0:385:774:fb23 with SMTP id 5a478bee46e88-3856e63b5cdmr38520788eec.6.1796139177556;
        Tue, 01 Dec 2026 07:32:57 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:57 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:39 +0530
Subject: [PATCH v5 09/21] arm64: dts: qcom: sm8350: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-9-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1154;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=NiURCZ8454KXc2nKDjvK6T3N9nTd/a9jlqXXlGdIBb4=;
 b=ZjhTU+e6gYUxktf2fF/tSzfmsLMesdVvFiwh66GC6qkOyauHS4KlWdg5JZwtBXEctNgsbgPCO
 HPcFPS+ZZTEAYuv+QKJrlLO7cEqmkhH8XWlgTKc9677X1xMD3ogFC+4
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: GK39qVTQStZvvrY3PvUZWDbdPW93PQtg
X-Proofpoint-GUID: GK39qVTQStZvvrY3PvUZWDbdPW93PQtg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7KpnFdGifFpL
 UfPhgWIAy2V2oqcn/EUBoWQEx101+MR5Ly6N3udjX9hgesmUrvf9bgeWg7L1nXNlGkacs3tUc7M
 6o3rrLotzoGHXMrXTPfSkoCeshJ6psc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzWeZBMv6ZiAQ
 4YIW9tj2cEH4m554mQ2cP0RKiu46LJYLqbw5Vu2ebgBNVtyv+jBj6qmgjlgVJISd0y8nYrC6gb3
 MW3+Z+DD7kIp1bOtqCTpcJrFyCGkIgcANwXXRtcKZnblw7QbfyVFbAT89q2FiNiOiL1Uvt/pbP0
 VCNeWzZG0OR/wqLmNqcgLbSpEFmhjBk3tfhJG/s3t4cefb9JIACOepTPI47tYVLVUqam85sQSwP
 4S+4zdm+cmfCh327skOCNYJ+TGY68V7Vq7TsAdLcj30G1vmciEg4AKj+XwcUk7NDul8s6vHzHXS
 L8sPUsqt0texYQIewRSC8FCP9GY78KxK7tXzJY8BWoRKwzdg8L7nEE1+ZHbhTsPQn8ZoqwrsRwp
 ggaVU/t5IhG7bNCzdVGfJJINJsQbmiB1ZWEfYYNcs0VvzsUC3jKuniSuXuR9kCCEZxMuigZfoJG
 gXoHkSIYEGWxe/e5dBw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee8ab cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=tc1TWAvYerzeY2VvnAsA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SM8350 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8350.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/qcom/sm8350.dtsi
index 7b9966e8fd4d..4edcb06dbae8 100644
--- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi
@@ -2566,6 +2566,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		lpass_ag_noc: interconnect@3c40000 {

-- 
2.34.1

