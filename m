Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139215;
	b=yBrYdqB3qINdzDY8En+GhZj6ra37kCkM3c6204ly/hDkikzRipms2HUGVqpdrNhpbqJO
	 U34Ew+hR39CWr9tsaFcI7c80p69TT3RzRXLx0EDO4sTI3LCRus9+4DWZgWb8E7JsWIz7+
	 kz9Bl25gQUqHwRPXY0OMOFm7T/lzrGI1vozDVxBCYiRVAnjnrab/pXNnOwMn+xT2Anrfd
	 uTHLdrNLjhAXPf9qOr8+r9tCCwChVpY6NGV1nelkBt/rjrvKwnHctoiQIzb7DL0Qw/RKP
	 3J65HV9M6tsZTYtG3vGCojBPTYqi4UCULmIVhSaGJU6jS6PJo2SHmK1NQ22Aw4SU0MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
	b=3k2hmcxOZ/Wb+VpNCHl+fmqVJL/9w0j/Lx8FviQ0IotYyQnozfA4ypwc9a4izzUVbZ4C
	 xWtZu03FbTRu/CtsBAoy6fn39orxMOMSDowHMykrrDnn2BDRk94jKylnTtTykujhXHwEW
	 RUvg/AcYmyonU9b+VUsZ1+yOEKpBMtrM9zdfNZRqEBY/zThczVb/WNkscEvwRQALM4nRq
	 8spA8vnmZQvGtF92x94ae+9eDCe7qd25lXQmT/hsxiz5hQHWXFeLZ2vhU7+XNtVc1tSWr
	 sfFsm92dQzKQ92b3A7b9ddUhyNsvjH9iMnkBMwm78iIICDpxve5zD56q7laWPb/VXuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JzGBAQt+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FR9dYQvf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C3B606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C3B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JzGBAQt+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FR9dYQvf
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Hcj2931660
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:33:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=; b=JzGBAQt+lVFEUzQm
	IocVMNow5W3u+uqFt/KXi9jsRRN2Kw6hRxboZilSoiK+hbEafcu6zqmfU3nzvGei
	M/lFs/ybYG0ILvyaHKY3JOXKpw0lfj+P1wHJ98vhbT3r9Fy1XNWK5S2UCQaFkHlo
	8gsuywozVd+dl5ixxa4bv+bj59sW+spX/j0I670tG1hM+u/sIGJmrnKP8X8KjNnh
	Vk3NPbw2+Gil4LlH3SxZYUmCykUiVLNVZs+tJLB7pjdtssYGxIWQ+wPicybRvR5e
	dwh08q3g0nxbkOWV8C11tMKv3Bo/3dXxx849F8VE/3Idd51HIoH4/DnSNM0gTu5r
	l5MLNQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb631hx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:33:34 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so11284184eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139214; x=1796744014; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
        b=FR9dYQvfc3eAFkBa/Lhy7cGJOD4gEMiSb56kFQab7KRUWwhmf8KnesI09AMWuTsxTF
         1K68mSG7QFf+3XeXHzFN7lu65Ils3Wum5THPKVdQy15CJMAPr4i/nNCBkkgZDE0oAFE2
         XH1Z50DKCgyYxovOhtBhK2pxpeDjPxJ5QPAQ8jsMp8a+GuDpIGIwRV7pXSJYhcVPNJMi
         yFYn3hqd7/zXd4UvB0BFrxuOe0VW82drOROAOu6KtAelUzLmHvWVS+XsXZvnEtfv/aCd
         gi5WY0WAxjR+aYbnEX3X5wuSscxec+wf49jOVc6c50GFAQl9lmKfe4zomM/3aPS/FY0V
         YgLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139214; x=1796744014;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1H+FD5wey5LsiG/CtZNdBFHri8ommR3x+KCqtEGTwIo=;
        b=H24uuSzRDJjUXCNGra4A6RahKZX8d6EwlOzmWAr+J8YG5tPnsK6IX/gzJ4pk/MA0Js
         ARIkJPJVNFR60Iyx2fZSVpgFj6QEgrW3xC/gbBaTtHJiLdCXuiSx8nS/N26oucTO0uZ8
         WHDv976MgdzC9/wWPC9XdMoQd+MBuNq3mucnMU4dtb2SNCRX8BOTKeFd7z3umo0p4Dpf
         LMoS3D2/3ZbaUx3lmcMdjo6lJVzd+9nbKen7JEeo6ZL9kxSFMNDDW8S9iiS+DzMPEMG8
         Osxes2z/5D+4Iwzu/EUqxtM1Ui3DNfxWqkN+pVLeoqzs2wljRTifJPTkfueO3UE6q0Je
         yLhQ==
X-Forwarded-Encrypted: i=1; AL+hErE6cpUg35uvVC1wzZME5Yft4ossk2ZVX4PYjgS+GdljQkNf6URZV/TGoToF6DYhKnXkS0CTaCUlfTLfjkiD@vger.kernel.org
X-Gm-Message-State: APuU4Z9h4mSe3uzwshumn8GLbNhl1er6nf0c5OgP1UtKv/YfwGVeQxmc
	KLvs/DV0q7HBkHhDRumeAYxvnd+xlQa3rcdzLbfYOheBLr/FW01TJVE2l2YQAscD6rQUej7UaHP
	xt8GwJjZDM7MKmsQmNdYyeVgkYXDZ7vCFB280OQsfeRQL/mM5gcHRQsr34nd0MR7Jl0hF
X-Gm-Gg: AZFdTZeGKx8UVGi5hXAe6/duUD0hbF4Tr0y9kZNfHKvZZxr9pmJAciPNUpZnQgroDDs
	pVbG/NHShJdQIz4yPUQtEE58wEtdjTSGkHtpqFJZ2n7Xf3Zd+o/7aHDsFfId2F40uyawpUSh0Kv
	eA2Wma7+KUNtdDOfB2MJjfp9NB/8aGfnv3kDdKuaefJkwPpojE0T+2MNwwtg+bvdMHpoWoZwGKD
	AWir7LXAKIp58j978a/Jt7qPaRaKHcVZ3+uWn2ODs8jV9iioBKdx/4wb7KsmnCss2VdT/aOkNXr
	4869tGNOrGhXYljO5ca0HGeQXQosZMbVM8V0cpomVFSNCk5sigFXA84S762o5Z/4SgYCq03o853
	D1pEzHZIkqJBeNYp5ZXScqCp9vmd1th9QuTBt3wM7TbFe4KmTbtpomsKUu4jZKtHFiyU2299Qf5
	7kDCr2
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr52176272eec.5.1796139213826;
        Tue, 01 Dec 2026 07:33:33 -0800 (PST)
X-Received: by 2002:a05:7300:cd86:b0:36c:a3ae:936e with SMTP id 5a478bee46e88-384b398741bmr52176208eec.5.1796139213095;
        Tue, 01 Dec 2026 07:33:33 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:32 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:44 +0530
Subject: [PATCH v5 14/21] arm64: dts: qcom: sm8650: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-14-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1152;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=sdwPxWmUJeooZGoKjgEuXb+B6GU9FTvyWXYbHS7tH60=;
 b=rqGyDVin80T2xulMuOAKbPyniG19D5NmK7ZO6s/w2Mqum2GMrJl2NdYvdKXzUorApbZa6itVA
 sP2ynNdHDbhDZvbmKPI8SaIHk1J0SftkCDd7fHOUcjTJdHpjAQ17Pjk
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3lHTB4fDRs+2
 iC5greNAe4/mtNOnWxKU39pOOW7B2Fk8CKHY2YWl49eX8RrvRvJ/am9JtCEqh8lKfNkPjbUYzsO
 HIV45q/+pnT9ubcTuFm2cIrfTnMoc10=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0a5/aIyG/F/O
 HSFC4ATsHtgtMBX4w5FnKgEU5GLA/AUKZvHpm3T4FN2bR60kgmH3RsLNnFKlxf2MlsnAvLX8NaL
 Cg+IujjswT1pH7yonw3O36SA8FepmZlgcQmizj1X3t41vhc9txXNjjODkD2lmqotGVKCtH/J9I8
 A7i6A6CSj2iOqAs2wX+sYR9o5pTHPDyNN9M0tbmjuE4wwhqMGHA5SLs4PPMw82/UFKuXzRcirZ4
 A/c7RDaDbnG5j1YIHrJ8+mpDLaxpBf3wfv+o4gC3gmxAFZYGYmBWZBaEpWlbbuaeOCZ2ToOnT7q
 eBwZqZKMYLbZsgRis1eNnvbPD9uK1/30xC12l3e5xjGpkcQLtOWDJqVlRHJLgM7C5PBLMgIWE0w
 wTLrjtUzFuJ4VowOEp/9FEdrJ5fc5Fdb5+EPPGYpAOA3JkfYPa4iGbtk8fUolmloRJIUkVJ1CIE
 dnGdc9EDcQn623DZNHg==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ee8ce cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=LWIT_UWqXYlThNCXQxwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: Lpw7WzutAxqPabHbQIeecTIx52hE1jts
X-Proofpoint-GUID: Lpw7WzutAxqPabHbQIeecTIx52hE1jts
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8650 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index 5a030f9646c8..ecd051ecd680 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -4413,6 +4413,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1

