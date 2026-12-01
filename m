Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139203;
	b=X0QW0Cx5tftrPNdtO2ffM+t/KMH6XBkhwHM7RgKZZqyYod3irompvavicSDFpz4JVJ9/
	 bqQOhuKue8nLdf3g1bTukIOL+/pFg6SVCAj8NFYvzVHDlPAFrIkt4RnsRnWr76lJIs9Zy
	 ViH/VFh0GhtCf37THqo0NXHkjHGPbzOV6t/EUTILfu+zgOdhN5FHD/cloxqU2GswUCCqF
	 4NSaepXbYQyv64vyz/8fIWtDv/kxss00o5hpKJZdxt3UE6hKhUd8FCCoD3RRCRI5dDtET
	 jLEkkVPpSCYA4/0kEao64rfZhDyjDkOcuWlHmivgkqP5d+jJrasirRSvXphODLqgMpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139203;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
	b=zy7mHnUeGzzRdlK0ONBX2P3otTF/JztXfxlnLIoLPZjknGblvTTdn6FjAahM6jZX19EI
	 S49EI0TKPbUT5LIaRVNp90O6cUzLLOCmEOJYZ2wpiVUN0c3tWiu8xe6KPEPvvnALq6XPQ
	 6HJUZHD6MCx6rEt4ZaKIMR1iKHUaihT49zvu0oFoYsINz1Ia0OD0rrQtWXDoUmqQK0mIj
	 qg5tOvXfOdW5T6MZ1x7DjaYJzxJFFa03APQbDuGeYeBSD47w9hfwif9cIz298faxCPz1l
	 jLi9VNWwBByETShVcxh3Yb38XmU2glijzMxcjSIlhR1+cIO/bGMGxP24bpOPi0uvKuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yt6uAlfB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BepuuCsc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58684606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58684606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yt6uAlfB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BepuuCsc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6lPA1996731
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:33:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=; b=Yt6uAlfBbclejbaD
	5U5qJI4wgWiDiIOSm154UaRdp4WX7dL7YcIGeW+1c9cy0VFj8ti+Md5ZuY9xwi/X
	3bHU1Z+NNzWVMwIHsFAJdJ/hjU9WanwZOQC9Nw3tWzk4xaVCy//+X9BghsGeg6HM
	/mnL30rU+yVw5suvNCKNiF+GwKqG2n7tdpVCzxGBcCJ73+tCUCmsy9v65cJXXqEG
	v8eJMwxCVSKkcP0jrDwH8iAl9acgnLf3Y6qZD/hmHnmBU/sVDHecp91zm7RkXM91
	maLoJxEOhWA87VCZYxFH4mf4ULqVAjtr+ZoYLipSI7sfQ0auFWwXNfYiTZ84kZqP
	cUtGsw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm05d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:33:21 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso13882982eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139201; x=1796744001; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
        b=BepuuCscvIa/Dg9uS7hyhuYcv4GMRVtmmSmXBJgJAb2jUsIBmegvKByqQI0m2kqHvi
         H6deLxVlVmH+cw8Uppbv2N0PLf4TMz5Ng/9LXObP6Oc8HIX4W6oO4+3XRyB+bSBzMjy5
         9uled8b446OejxxmWKwOdI7AGIPJHqdbItvOrc7vDl4HmnkMxUMzr7byGk7j7wYC0xvi
         lzWCLpschVuGn4Ebdk9hDcj6IVuPspupVRcV11GhpFBJEPVN4quHyPeIgaW/yyZfB10s
         /T7MYHO/cLBuYbGbg2ZNTt3lT1g0N7DJLEm3Cu7swUYhR59Na1foKcutK1VeNqEj6fFP
         ITVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139201; x=1796744001;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+08biIobzjL5O7gy++ggj3egS0WWjhzu9EmpfzwblKo=;
        b=QpRMAXrj4LrDrGmIhE6BmsjspleQ1vqlrZbDhR5zm7s5+tVx0UzRktlhdiHNP5uNab
         xW10QjMRZ5fa89YLRMjm7a1xaKWHyrNS7KwNR6bi8t+3Mxx1iQZroffNhnCexbVg+7b1
         baxOZQjngaEFh0gEpQoC7xy35E3oUeKJkZL4uufHZ3jUpGe0O7Ul0dtoVwgw3pDlbxBx
         Vr0dDybCYnINgBUUBtDvJcVGU3mBwp6AE4E/9KIWxfnu2p7YQUqik3xaC9EIGwnI1f4K
         2EzZVWyNsHOn8sv+mcIilg6+ICdexlu1l+jzcuwqS0W3qjCtzvIMZqKrMBPArHG6yWuO
         KtxQ==
X-Forwarded-Encrypted: i=1; AL+hErGCfB4JbRTeO5FuLFkpq9vYZMxCRWBepXV1R2kxkXFqlXkRGd11U5A8Usx22uozOPoREit1TsWyiRH511iN@vger.kernel.org
X-Gm-Message-State: APuU4Z9hnv4CNfxphuQuHINmNMCNiiSzxR5niCq8+6r08vEA1sh5x4m3
	hAhJgLALcQItGeTRKbVpQoM0HdHmukb34Lqj5BGThcra7IoKDG+q21gG5aqm0Otkzs5/FdKbjmS
	AzfX3Y0LfADxouPvfxIU1p0M0mWMwq0p9V9A6lfRsSTzEygxuZeocKe1NYb738ZRI3aWr
X-Gm-Gg: AZFdTZekK2o2mRM9cSeK22izAsSsanIzng6SF4KUZ/IBHC717qmmtK1/9rfgkCfwBDf
	lWw7iSsgvn4U7LyWDePagTcwfzjEL7QUZawHRYDA9KaJ1urxpKVXzW2i9OpVlPGR0wEok5V3UDz
	H8NA0WMerSq9OhcyZK/zoX3wBuLVcI0HGseKNTiuEy8gzwzctNZF9liLsxjDkct0kQCB/TUYM75
	Oyqh6yNYgR8yiJnb06fmNK2bvXq73tGrmovUNcg/ruQxSc9xtRJz34aWWTyiYi26hBIUedp7/8l
	kv4S6VTw/AXhI+oDFGGeDvqZAmcucx611xWjTKNk60Ej5ZndhbDKU5ucWJb2+ktJYeax9dYtvRY
	/vGfZbPXdXYlI5YgqBd+vj+KlZHNe2Gos/h7fNktzNHafkdaLIRmpwbANNp53f6z5uzCKE7NQHx
	p2IcYs
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id 5a478bee46e88-3856fb6a672mr41528886eec.14.1796139200774;
        Tue, 01 Dec 2026 07:33:20 -0800 (PST)
X-Received: by 2002:a05:7301:391c:b0:384:df31:69fd with SMTP id 5a478bee46e88-3856fb6a672mr41528859eec.14.1796139200170;
        Tue, 01 Dec 2026 07:33:20 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:19 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:42 +0530
Subject: [PATCH v5 12/21] arm64: dts: qcom: sm8450: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-12-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1160;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=+WRYxc+6EkGOgAYxMa4V8qcIFDHlHQNmK3ntCNNeI9U=;
 b=GA4Nl8++lUGz0+ECswr5WDxHvxhI58RaN9zVnGc9+tpnXxduBdcQ+oKPDtKPNTUiZyII0iYpG
 vEaLL+kh2amCRJMPEcByJxm72ORREgKEnTfOphAXGfXQ87CpWGTyOy3
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ee8c1 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=fzENmhSgVi5qTvzIpAsA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX8CAe9nTPfTYR
 ba/SkWLlmWNZysCwutV9DfqVeC5DWla6bx517gv7bTExEg4NPygLOGmy5mUPBK8CYECm3aJsx1c
 RCdzQUxNJbUBqiQHEwaRT+FjymRCDUQ=
X-Proofpoint-GUID: Lez1A1i8F7Ggs9rp1FrinIEVO_zZUPql
X-Proofpoint-ORIG-GUID: Lez1A1i8F7Ggs9rp1FrinIEVO_zZUPql
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX1v/GX6TLpATG
 ieTky/tyJ8v+5aV/swmhf69bJ9+daPTht5Kz912Gyseli7+fSP+32+6Bct5Y2s8h2U88FDunjds
 CylLi9ky4UdhD899K3D37lsANUPMGWkl8LzWM477qhOCIrE1WGcinCmc+xqjgqJffEgDBBvjZk9
 94qToFX82c/+D2LJmtkIhZNtMwBJFqP0IFD7/IG3vW6i6s7Eai6zhnrmZuHwSURTXGWIPkF0XT2
 fM1HfkHyag4gFYUrDbSiEUKHsZUnrPkQBHSSsKBb5uSqubSrt4Ekc0KyQ3gnl7MwEfSEpkLG+eU
 yKcms9PXCHMiAQDL5MMN4alKuGjWmj/JcEyRTf+1oOOy4BqAh4ytvi7v8LDODp/cvAIo3bwjnsa
 dmZSM85m+4KkFhXS1vbyQ0Ym3GwtPGCEEltmZqPYR1xx0yLZm4n4iPflqG4mFgQAzajbZ3pGUUr
 KE+2j5Mxk1ZJmiPPu6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SM8450 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8450.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8450.dtsi b/arch/arm64/boot/dts/qcom/sm8450.dtsi
index 8f84668169fd..f7dab346cc70 100644
--- a/arch/arm64/boot/dts/qcom/sm8450.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8450.dtsi
@@ -2619,6 +2619,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		usb_1_hsphy: phy@88e3000 {

-- 
2.34.1

