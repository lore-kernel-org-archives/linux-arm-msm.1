Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139189;
	b=xL8w24CEJP9bW+MXV6lwa8pWZLhMio03IA6UICaBimRfWt30OgKfRWV0JfI07qDnQZ4y
	 yC5u7Uw6bOkaKTA8eL0KVbbx8fbrnVAcM5GnxLP4FIpbXq6VuKbTqqV4gqX89d85Z5taf
	 LzT11N3PAyFpsiEilqFM/lA3fvfSAkEaQ/MRptrhLSPsdSbqMd2kb9Bj/a4KlLgeU5+rG
	 USUenfUP7xVyhVqelZWdJG80rKYvaF0Em628TTI7LbE2WTfZV6zUCpbe6VOmC/F7aPw7d
	 VmbCzlHchkQ+EmydcF+GKrGAWYxbYs4mxUUthoG+TOkkzZu3W2NKO57ftoYx8Bkk9Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
	b=084bvI/TXW1yJ9y8NfYxUSMEkHMxgaE2/UAdBgquPT2u+Wtg4XoKjbsMkP8cFBP8KyvW
	 gia8Kfi0x4dyWzC3efKCEXZHW6qefqVda3wgXkPImHeqGsCboeSbh7x8bYdZUgmXQfE7Q
	 nTV9pjram6N5bN3tsWdK3+83050Ly21LNUcdjnNUEiKxboiiTlycu8TOgfZ4sbJq9P/WI
	 Nplab3VUCsR5WfzaIH1NXyrKaVscTxxPBi2ttqxDaridxCTKi7DYwD1qhyEB3cnFPRSuz
	 +e8EJDi9bu07RXRS9/d2ARBSP2zGEeP9Y3S314mT0lPamFn8KV+0rHlE/dORUFSsFtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RGNB+EAI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fv3WAkhZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF6F606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF6F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RGNB+EAI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fv3WAkhZ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7WcI283850
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:33:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=; b=RGNB+EAIrRs3qkbq
	WSTC3vZFWKoln88MXTTqFhiJr6CHvK+8jxuJ+kbG/9tyQI/wqKvYNxp+0n4TlHAQ
	JS4DVgopFMFyavYuHWI2qx+eHGgChJJQWVamvX8jca+2EurLeXerMoQT8Fd7cmxj
	A04Xp7kvf4DglGMor/fAOkRiGAVjYEH8NGNqQZHdBPxTNvFvFS0oT5D/NrAs1Er3
	zLb859UHv7M4p5ymk3Xnu9irQDwprjNp/tvYKOv0kFF9Ptlkc0stQvCpsE8iMiAD
	gSFzr8Izkfc1cOZKtCGZ6FMfGsTaOTWo9bzlO9w0PnlWS/rLlGdzsExxXWpXTndG
	GnI8ww==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1teu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:33:08 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so9432965eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139188; x=1796743988; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
        b=Fv3WAkhZHfKOwo164giXfJtad2MZWCMKRtUrCIoMIcZqMx7Y5vRZAAxOurddGdbeRv
         IdN1JG1cvNvPIVcQsz6Nr/XG93jZTLVBa565xpHq+SFLugAEAOdRV8uFoLy3gy05hHnE
         yFOwesMLAEs9RGYsOXFp2SbkJyhRImw/OKp8CBmqJJfLj2YM2dtBAXWsWIxLIDWTko9P
         oVqjyj6vfgJSGheVMKANeCgYCNWEI4t9g5659kafBYWJb14AQBMDz1sHG3eiqd5Hwrhe
         mQ62yr02AyGZEUH1aT9AI838+AcmPJrx/uQOOhcaYP7I5MF6QBobeMND79POqfCXjUv1
         yOoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139188; x=1796743988;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7noYCFbKU5kDKXv7XwWLHN7smoSgmLj4T9ASD36ySWM=;
        b=hsgAxJJpzLo5IYBtx+j1+dJRk32KUAuB3Fub84Ww/pfI9Vdq9wNbRQDTi3vQjLLm0k
         e96xgu4bOCnWs2Y5w6Ndt3k6I5/yJslaLNbViLBGO0bUisc2fsYJh3Dzjcli/KXNl+Gu
         wHRygHtTLsq0C2Jb1cjo0jCRBRi9bXfXy4zz+m8B6zIswshhIysfVASygNBFG5rXIq54
         xIFg2f2dzesO2UxxQlLVRq8c/cxMsMlKYIuWDR3Z40q8SsrxdatCSIayBskRKtNihXWf
         Ayq1ulETQc2mAp7ueM+hwoq1chtYQc4L6mTtljV5ZKNOEVHOSHiYpupRGPdWhTocYIzu
         u5Tw==
X-Forwarded-Encrypted: i=1; AL+hErErPvEcsDNiImJTo4MmlfwvxFp4fBt3LhcDj67D5lx0QSYxlaE66OTD2w6hKOY2urm3nRDCLTEEnPLNC6wn@vger.kernel.org
X-Gm-Message-State: APuU4Z+jgd8g6zFeenuksQz7b+vwDyqCt3TFO/eFjK5os7F6IgajUdYv
	7BZAuVLpmwmla9fQYhsHK7+sJFy8fH07ZsputhOZskOYJiB1JjtaPkUTI/oN2YEgLWTi/ATmk6a
	DEL3gvPc2AocIq4MfRcsUzFIz5qJc8jg/T4c5hc9Kg9XNiClddBKGTlobbETWO5Knu+mP
X-Gm-Gg: AZFdTZe6bZ2aLaCU+8bqMnPqCuxXJg8w3aRNkgEkthPbk8ygPSwNaMJ3lBkZOGz5px4
	ln35urOguR+CTrJWt7jPMX+v1PMJoT4c8WvUWB491PkD60cckm95kn+ujcB2I+a57oLAldKjkqB
	lrIihToNFGvTicxMdgTecnQHw9b9Dj5j6q/Wv9r7WCd7LBpNgAxZoPuwJnIxfUQnxwdS4GDTf4Q
	Qcfw8vZ7mkj0dV+o2vQREj79B2wQD1H53RVf+1w84BTogSI7cF1LBhnQJ9yCRDeK3y7zBuUxdYu
	xgJC1mp/rQj7vRMaNy0uI/FafOHJ07BIwbBcvueNtLhmHcJGbl4RVeO/g2gHMwPMxgKCHG0fXPP
	ZR/G4K4icZ7nYTq+sjSzB7wN6Nx4d6vDp3oiOnUmYqoiA2dH5mAn9GKZr1s7VxcXX0luvKx8aw0
	YBuS1b
X-Received: by 2002:a05:7300:d08a:b0:386:240c:19dd with SMTP id 5a478bee46e88-386241b6dc4mr33029290eec.9.1796139187383;
        Tue, 01 Dec 2026 07:33:07 -0800 (PST)
X-Received: by 2002:a05:7300:d08a:b0:386:240c:19dd with SMTP id 5a478bee46e88-386241b6dc4mr33029256eec.9.1796139186728;
        Tue, 01 Dec 2026 07:33:06 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:03 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:40 +0530
Subject: [PATCH v5 10/21] arm64: dts: qcom: sc8180x: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-10-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1173;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=KCcMjr1u5LE3+jEq63xfrpSFdmElofczmGLFTFvjT8k=;
 b=vwFbzvNQAKWVRaaI9LG9n+K5iyD4Tj3dgIwt6yjrb+IiHF1zUCsXFsNjk2BdA10lzKKqx3cpJ
 iC/c0DWzM19BywDCnCPuQNbbjZh33oKmJQiZuNB3CibKE1GejAxD59U
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: _qrwFr_lW3MbXNligCqSs_QhJS80f5IR
X-Proofpoint-GUID: _qrwFr_lW3MbXNligCqSs_QhJS80f5IR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0Xwgnbz+Kiax
 PMojonpGFxiyX7H6yPjYgzWC0w6SBsd8twzyPBrXabwhA1QpTZ++sVmH5gAddVo31EqVJvyPEIR
 /+2dUY9yZHNmJA54kz569YKzhpLjjzW+IoYKIn9MX6ubwrgxD2zUp2iloNLiF856juQjwSazZ8r
 s39uvrxwAQfMbPLRzr5ei53pPuOE9/OsNrEwWyW/ICHtjhiZCJ6AD3yGYQYR/p6MXJcvuFDtvKz
 G27BruE4HgAzCT23jHfh96fb5tFVfg+M6A+iu7rYeM6uSt3HQovZ4lDRuCR/3sxHxx4D9BKTAJh
 Cm6M47T9ftYQetFwe0buORLXpqiM60FnAxdUH2iPZn+rKojbNpdk67rkgVWVqlrEUy87lOktFzN
 TBWWY3OdaA5Z0usvsPfQdBq7zSLNtlI4sjaoM5tLUr+gqKLdT5W6BPgIgOFFaLXgwzAw2oyNv58
 80zVT46ZFS0UsH5NC/Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXw7BH68Xg0tUm
 NUE0q/UXEEsG4TBJzp6qZlyN7dbQoYFSDoi/QCSinDrr75/J6zhfs5WodZMsA1CCA0EMV7v8JQw
 qjFmoUNSno9LkslPAMMMDuG+7BT9eBI=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ee8b4 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=THzGGTBd8XYxRjXI8TEA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SC8180x the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index be79608b7161..acd05eac700c 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2410,6 +2410,8 @@ adreno_smmu: iommu@2ca0000 {
 			clock-names = "ahb", "bus", "iface";
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		tlmm: pinctrl@3100000 {

-- 
2.34.1

