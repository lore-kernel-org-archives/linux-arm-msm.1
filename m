Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139197;
	b=dJGdw/Awlx/jh0oDXog/ireyn1ON9GpZwWQL+k82X11HXJ3/fhrHr3z+lGr6HGlmgLW6
	 JeWzrrE/shmWbUvkLp9qoIClPUxFeEnha6d0gouHh9FsvJZH5zz+Y4CSjGBWy/WXfMlK/
	 HdSf0TFLKY1d2MMoX6JpcH5INIzZlEqj7NEQDqt3e73NNH+a3KUsD5d9cXeAzhr5I4qk+
	 9wHfzt0+fWvS3rZh+EGFyHgmt5L4Sk1dEeEg1jJKHftBatW/tSsyP4XjiMJsdP6sc/euU
	 3wTW8rkf4NjgHronRJJ1w3QHzJBSn4a9O472A8axsLBgLdUPECLDCX4sa5KIQoMBz5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
	b=XO1d73x99DMqzn/B7weqAoM5hk50bEwI7A4oMeqggWxRcXqd8FSIkJh8fBx8nvAJwEQ/
	 iWQf7T4g6cPtZ2wtqLGsE/G9QWluqyATEAGh7aYxHXyXZNU7mjSm5exoNeuD9Ig8HGrh7
	 4H/e9qCbWKzMq3zPJQDncgst2QZA8o1wDn056DqvKi8Sv1DIg79IjdaKgkhvpk7Dxgzu8
	 hYDYOVvtE8T6kjHCg1zy8XaOz1ftRVJXYJyp8w1N/Nu72lY2uljXZoyHjXk9vO63UKKt4
	 hygqUXgodWODfWUx1S7L0HDzfSR2TwYlZ+MMV3iPql7F2BKxAeSvF8l13D296nI+KTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f9qaT1Nb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR8BoSLs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02F2606A331
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E02F2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f9qaT1Nb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aR8BoSLs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6iOm2347385
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:33:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=; b=f9qaT1NbMyUszmF7
	T69kxPzZPN+1WT4m2DQr3gfV5xFffD2Tr91/sW/x4fPbA/K3Og+VU31ibQIER6p5
	zIMpf2cGV80BlOS+SZcdfbBghczYp0k6MBHU3PoCPG0lS8Nwskocl9KffCq6SX+X
	FZpKYklvxJWIQyTHpiNGbpqdxWMwTkds1ClbkLMBLQH4QYWWTUjdDDgD4zAs4SeN
	EbATo/tbP0hhViUITiwNgBalgDIB+7B/3cwaVVpcHtBBSdo+9HT9u+5Yma66G+o3
	fEpA4lmjYCQGhHEPbojT94uI3lmWJOBLUj1+TwlCaaGSdPTSYePwWLJyRQmMtZO6
	lINQIQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadj4cv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:33:15 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so7282832eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139195; x=1796743995; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
        b=aR8BoSLsgHNsnO8pJbXwbkFvKLOkEL/rkQoq/rNS8AdE3uPSXALbuP0XjkAZk9crJ1
         JoFwAGLQa5hlbQzTAlx1iAaGc3rtQDwqLrKCIAL7APxmrSSZ5DCekn9eONxef17hST5k
         H7V5gLBnBbxTmH6R2s/I7Fhzdh8s0waq2viUIRAfwz7ONbCfWgJRrefcX8AMJUJmGXJz
         MB7tVVa1BSoIBqqjYJf6iDXs3Ga70S/nCJrNpbVHlcApYzd3NAgC/L0LN+IB9hFJNHmS
         KP0oKmLXcr5Mw6j+AMqFtAXvgNkPK2A3ikbm/r9w+iNRYJctJrIFsbVyn+TbrkrX6b21
         8H3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139195; x=1796743995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tv7GZYpN+ZP97QoA654XWsBTVneAjDaq5I3xA+AsA8E=;
        b=Hpo66KaRQHQ0OhLR8qERanuWIx7f1YzsEnq/dHZ+WzPlUKpWJlF3/nxs/hG3zhH56V
         IpfQXiC4kCzkieLI0BvnslNlZEHIhqcKachVvBNFhKqLQzqPAwkP5qZtEbsDW+wshpBE
         NAJ+TViGlVN1vTXPE1tjVBMavDL73IeKzeE1I0+kqEk6lCZd0lXyqfHE+qrZcovncO5W
         hOZCKxE9+P+7dNFGGFvZWKqXh9mMDCjlp5pzzyUni82NorL7UJ0j3m2BYG1mfQz2adwk
         03ta5lGlGUNRL7C9/gMi10lMhHaoNdXHiTuoWcTxM+dCyJIThSoPDlOiT48NAT4HwqOT
         w9tw==
X-Forwarded-Encrypted: i=1; AL+hErEDrLTduT8KB44TdNMDazL8O7TI+wvlMGKJV2H8ddHjmboWC4+//5/5AvM3p0L0r2ogauScyjeZ30wH8Dhk@vger.kernel.org
X-Gm-Message-State: APuU4Z9xzCr43ITnc/eDnSteI2pCjngkR/Q7uQsAnkREUz14+BY9ptig
	uNjwdpkEvr3biAKRrST7tBopMZJQaSibHhfnJehb4rRdyQwWvRz3Sxpqw2/jM40FfQZPNDThr4c
	AADeiuzK2MhvEn8AtSAQ4lgSDnOlfpjEm9O/bhgoUmyLyM7XEYF8URw7aJaT3kxGol6yT
X-Gm-Gg: AZFdTZfXKj2l+kXqYrCIw/xQyBT9qVCRdQF6GyKgyXwLfdYN2sr9MbENrWVrM1uDWKP
	kOHueSbPHAeeVtyFRdNhG/rkDYyb7pCbmWKlRgguMJujOzXLdIefVeCQjUj029SQh2iBn+CSY3v
	Fy9e2nWsOwLnRDZyxmBZE+fKoWhl0LSoTNFJFB91YMlvHNYe/xTuFBzrBopLF2xvoHcTzPh4zal
	1QtxlXcasJ1oqeneL8uj0rDPGyS+GCIRZuqujhFB/9M/ugE2XtOhHxsQLO+pyICoAV7KW7coMl9
	jd6vSExsMNJvWlkdSBlN+nHfOG16u9oJiVhRMirpmtzNef4BErveoIi9XlTcyJD5yqRSXn4UCjI
	SEoxXPXZ4icVuAPzEVx2I5WcLLHjowcapZMAf/6Sff5CKln3x09fOocMayUoql+nVb2iccpnTgo
	Imko6V
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr28884294eec.5.1796139194401;
        Tue, 01 Dec 2026 07:33:14 -0800 (PST)
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr28884243eec.5.1796139193693;
        Tue, 01 Dec 2026 07:33:13 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:13 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:41 +0530
Subject: [PATCH v5 11/21] arm64: dts: qcom: sc8280xp: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-11-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1149;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=0bx5H9jEw5Va8kQnIGRQh5k3xU3zKqE0kMtfKcSXGxo=;
 b=D2G1jXuU576NtZGpFVDs/kjpcDslZy5t3QL+I7oT/7VDffO5nW7QM5AH5xthSdEKcmF9n347i
 wX60rHAVT0jBaD6roATb+pERWdh2lso0AWuVRFSuMuZX21eUo2+CZs6
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-GUID: RA46QZmfIe57mgbQUYu05RX330ur7e23
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwSIG1lmDWMKk
 VWjAUb23vv3iLyZn8epKHn3SYpZjPFyOmprEZws41eXiMgB1w6MoOTTrwkxNsCiA4UC2Pa5bGld
 50Oo87eHnQ514suw3Lmv0wSFFOI6HMljjdXFmXLHZTVQ1Gkzf/V9ydo5+yP7TEH2rgSVSbbtmDb
 RnpoT8ZbPIkN86b8j7nvIFXGcJPOJ45rHqNHcGXJrHWeOdOItN4wdIlEOH7xyjjLdV62TDhleYL
 JQSTTHw14aWhdmEU/7Djj48jl+yJF6s18OAlbjhSr+dkb1ZYdyfkQ+RHf1UxdNig1glouswoBkw
 ZRI7bVThbPecU+VTofYhwuZJXmYfH49BQ4GTjFx+1ldw2h1quVf3fjV4OhsRckzXfmk3syEXOHh
 t8dvCUMYUKSy6BbIX1f8tjGFtGlbOWi4ia/IxqcfnKrVwianqZU4KPeOXz/7ZTfc1LBwFPX5rib
 bUJA0ModjINtmaHUCQA==
X-Proofpoint-ORIG-GUID: RA46QZmfIe57mgbQUYu05RX330ur7e23
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX0SeeCOtGchXO
 U2F5YUxVVJP/iiOdhjvZzugz8kgIRPuPqw91OdFwa/uc4M3zXsObD5xFxZMaJKr8n7ijTCAEIp5
 Mq6dIfcMpZDVfBRazo8jFcWJO9xk8HA=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0ee8bb cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=gJkqCKp5Tu2al1pXNpwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SC8280xp the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
index 703b4f4e2059..74c53e70f0ba 100644
--- a/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8280xp.dtsi
@@ -3564,6 +3564,8 @@ gpu_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		sdc2: mmc@8804000 {

-- 
2.34.1

