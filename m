Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139249;
	b=uGW0GhEXW7ySoUjVXq4xAIq7YQBHsa+q97nUy+ct6i7TkLXB07onM5dtQvw4whESZLwd
	 nwNY8U3WisN/ttlvcsWm6obAqs6njEC/jmX14oORDd3mBm5Y9s7dM/CHSiLLxc6JfjuFp
	 kOtfOjnFpGuhHM2wtE3BtjUqlM3r7TA030mxYalbAW7x2NHsSbz5N/W1nU40Kzg1jXbky
	 x4wRNhMr7xC6+gtt+eve67Bvcna2wiLhXlNlpAkUNJcnZ4B4H2uglsZPTVXHIDuB9msJC
	 j+ac3HK+SthsMkuanlUkM1Du1aRka4mG36DQ6BXNfh7qC8cqEGmfAyPNAxXJosSlZ/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139249;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
	b=MSolVhr7t0KsIe1B4RJlWSgF7DrakYruVy0umvRgh3YMNKCs88zkxzetR9faSdmSJ+/B
	 gS8aDv/YO4kMOpwEdRHx+SNALzTt74ikmQ1yv+gUTVSb0RlbnUjLNE14umcPOwWwe/2CX
	 SwKi1eEofkHk2eEvSAV8FWksTpmGerOxjiKOjiey12it09XPuVe8Yie6c7v0m/0fHgleC
	 x381gyPFiWwK1/2U2NV9H4ZjEL2pLfSGR3u+3LBAbA+0c4c8OEnONtl1UwEVutOAY1EhR
	 NF9XEH72+LThXMOjMXEBYAT3P+p3jL5Rm0Tw+X82FTE6cI8yq+7MWHCzs3CPgEf5otA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MP7MInUg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ejqD3vGe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A822F606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A822F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MP7MInUg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ejqD3vGe
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ntj1575228
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:34:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=; b=MP7MInUgOwrYCV9T
	Dg8lmohkDBndHalJu/arsVHDMDEhH7rAbS5oxtiUisOdv8ElsbHk3xLbnEti6mmj
	8fTu1Y49EhsrxCtM9yoSdzvcszyiVQ3RfYg42VDsGk5qNVpJ59SYTpYdhb7R0SjO
	p20La4u+dNVBkkHoHJNtBCI8XKEuRBtX+3Oh2QLkR2jWRif6SkK6hGl+Ar6kMIKV
	g85KYdnmSorXJ0SBh6f/gdg2xVu/Nx0Rhjh+IGbTeYjsCc6yWuPWyp5y7npEv1G1
	qwKVPInLicbP3JpCwN0+fbK8CQOv24JDHWOdWUemGqxCazAz2rL7QsG+e2PTJMwz
	4gmFYA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa224cy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:34:07 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3846d5f54c1so12921837eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:34:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139246; x=1796744046; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
        b=ejqD3vGeRPTV/J8YQa56AoPYKyC8TMxDRsNryycgnK1veb3ewFBBhzsDcqpsJRpPmx
         /kN3wdDnzK6XdPAAHOhje2Lk+rckTbCsAr40ebS2mOw/+/oaAELaLOn4h99ewWSF//LG
         zigX0N8dpryJhZYD6862P0JeeTegVr/IaPQEiiE8DraX7I7renceelbv2jGydzv7piWS
         +0ekS8FN9jEYd5q2s3axI0k5QmJSKjjTy9LLTVag4XNpMIVeBMwwwyotBIP8z/DCE5Zf
         Ph/5L10VqsdbzKHWjYQqqzBYmNk310M3M91FFQTHFoeIt8cnRE6tGogBTUQRUhFWEzXD
         pflA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139246; x=1796744046;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGqH+RxlOkCKQvmaW6KI6EMnkUgKyR0RaYBdicdS01I=;
        b=IXfHh8uAHKGmKrMi6fzEDG1Wlx2klpZC/osQb0m/XOjcadVxvR7vRwFPrPsQcpNsQY
         7BzoKdR5OgbaeN0dYmpgPZYb/yNVLj3wcwLVEZ+rdh/Z3FQU9tn7Y5I2r9ZvE4r56n/g
         t8gaJ1Sgw5ktZVGRx/irFv08Uimo0KsrjhF1FhzNJ82yx2TRL2ByRY1syATgtjyvXuCZ
         AVzw3L6lOPbTyTxBZ3z9ThAq8byKqG12k83SB/UhJwgkHUDOvwKphy0xcctg6ii3+L5l
         tTz1Umu/7hYW9IYQ2j/Fq++kNcviCsgJe6B9B3GQ7OSsbFSezTBDRymI3u2Vqzb92rVe
         sETA==
X-Forwarded-Encrypted: i=1; AL+hErH3rsT9ctvEDCStR93Wp88331V2ueiA2KfY0FaHDRPaXHNSvXW7b6raPYfbluyBelz2d9kY1w0rsFZvtGZe@vger.kernel.org
X-Gm-Message-State: APuU4Z/IvQN7HLl2sK1mH3CWFNXZwqJiZpe2bKg9ws2WOfPfBp/JeKoV
	FrrAubzmzJ+Ca/emROXIYUs6kEAk55i6MTvB7YbQ/e+eTEzW8oHNLk8rHDSrcYISzJdt7gyTcNM
	U75zmPiN2SbVmw+s6H5kh80Sd3ke5V+DRl9kd8GMCm8LIkgF678CaFbmRE5Nae6c4V7BV
X-Gm-Gg: AZFdTZea4E39Fun4xl5RdOIUKZTDSRJDErEUSfcgB6BmWLU2VPFRvQ4BQIQnCXjQ231
	OpOqXPzOi07RlIzzRSwBK5Z6rSXjtu9KcAbMvCNur9TbzSKGDlgUmRTPpRPSJh+wsshn0foiIHo
	F07gFywVwzQZufbiNqhk6tsQqZc6Lzqi9GkD2ZLCbdQNy5RsALUO69N0AEfVF00bfafeK23ToB1
	15kx4L1JdklMVPJ9N/LGYDoXj9JncjbCc0RKVkbUOG8WPBC+Ap+UWNEfAOGfr7BOaAvw2KlIylt
	VaOIKALONsrccYDOf1YyLgvAR7fFJZ3iAVJJ77XN1u40Ss39aqNcc8UmXo8OHBsnl4NnHHflK8X
	I/tfntf3QXru1Ga71AnkTBNM2QBD1kDNtFCdWYCJWbMvqcRL9gfJ8UFXosvVY8sRmaUqgC+2bVs
	IRWVUr
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr34625093eec.24.1796139246290;
        Tue, 01 Dec 2026 07:34:06 -0800 (PST)
X-Received: by 2002:a05:7300:dd46:b0:385:7762:e1a3 with SMTP id 5a478bee46e88-3857762e729mr34625037eec.24.1796139245559;
        Tue, 01 Dec 2026 07:34:05 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:05 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:49 +0530
Subject: [PATCH v5 19/21] arm64: dts: qcom: hawi: Add GEM_NOC interconnect
 for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-19-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1170;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+3q0zpQCX0OCulygMnCjiAmA03HVgSonjDLXCxw0iOk=;
 b=OUk+XyYE0tJoiSoHcunPqH+2ZlWhZOWAYUABKjIUJKZWT+9uSX+K0bDpJKoMbBMQu3bbNjv5k
 VVtF+uItymUDO68KtCQeWLdVVT6qYxDJeMwWGPkscGZzXKUJQU1t9qa
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ee8ef cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=-u0lSa1b7RXV9CCC13MA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: 8qX_uecTYGcyHF5RuY9ymqPc1CFXjW-O
X-Proofpoint-ORIG-GUID: 8qX_uecTYGcyHF5RuY9ymqPc1CFXjW-O
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/eJseU+509yO
 cj3tbca8Jg67kc0H+NyFJxIApEUri8oieeb/g7QmWgw1lfoJCL2gWoVIwPObUOGzvu9/UMmnYZd
 uRxwslEk3vsVUAzk53JGJ0I1NOaUW9E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXyXKjNzl7RnSh
 mFOGernz+zgi5YRhR+XWmaTNAQzW9DVw8hDFrZOoi2GgJErWfu3mswaS6399Z/azE+14KSFat7W
 2rlqViAoC+ilNPBWQfrb+iHQyFFOL0Z1RydrIqJ4q4Ha1pvx2kFeQwy9DvsnGBh8/gLJCc2pDBo
 Byf5N8IY25dMYqz0SVSjx4Dqde6GvxkBMiHRy7zBHRhbTLXJJv5bqUAUv0HvNxXLyELQeri+Uy7
 pQOpXXLJQcenJLCquEPEDcCwZf+YgHYtzernmSnXmLGRLXlMR1t1wwse4ll0F0uMpWVoL7rfIy2
 WBWpBZ/XIn68EDDggXSsa44PMzZUITNeYXRStIo8g47352mFJl1Y585TSEm+Id7QaghU+8I80Tq
 2AjAjXaaq+Hf/+bV3JxVHeV1BLvAl3QuhUxY4hkwJWamaH7ghRDNsgAZtgMs1J/oVQbmBv36QEQ
 yFZWlzaZjV08p16E7/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..bb60ed9384c6 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -3685,6 +3685,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		remoteproc_mpss: remoteproc@4000000 {

-- 
2.34.1

