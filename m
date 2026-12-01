Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139236;
	b=ZOw3GOql02S8u7mE1hOONWBoWaoyTbE3ZGqHTocVtZRJ0Uyt33neW9PFsDgh9Vbi8FFq
	 Tatb+BcXALYCxvxikfRUu68TR3ombXt0q+cK85RHpe/8sOkcQNoV2F5vQzUA8ADM9XhQz
	 VjfTamQkk/JqtMiHsUIuKZBw1VIqbuC992RzKrJkTinRhgif82QCebCqqWHC1209USfnq
	 xGiFwwzJSn9ECbUO3XnavoeiC4151i+ZsTZsK17HFVvvWLspwYUFhYOpNbG0KzHQYmwGP
	 j3kkIdTWNHnGcJu9MoZR/yr74i5GAPudXeC2hbG6WZQX6p8Z0Nwin3vH9SiaEk54Seg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
	b=5AELuKeSlYhKfArcCFcyLYPQd5bnAqCoP6ZzeOiCpiz5A35Pt5CueD3UFb1OevoYEe1U
	 KSSdnwf5x6WOdumaj2bwnPU79J5LOwrUeCvZ9BUqN1T3IIb9xbP77OkfF0zMwAwiH0qCf
	 CETthouDx20uEM5HEvskW4rmz6z0pPIS5soaQYP6RBFkRCsWP6G987QnbU6e7Ws6ocu58
	 i+GRv4vxhj10V/ZlPIPAToOX1JM5eqi65xgWZYGCgpBw1aNp4KnPC2pWG+/492+pZhtuM
	 uZ1g7sEGBks6DmvCTW7mzc8OrFZkxG/jeU50FaBjLGmuRO61TaZp/KEmzxuh5ZRFoBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UUIOb9PE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFBxsF+i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC6C606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC6C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UUIOb9PE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GFBxsF+i
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ulX2101060
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:33:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=; b=UUIOb9PEjBFR0Htt
	0QJ3a1Sz3lYw7rOaMO56KpIu+BzknDL+bG5nTDQsAyngmCTjM2wHnt22F7OzmPA/
	KKgcTQehBokZgwipVJCY9T9QMOZ2RKdQkR0cyPYN8qW0XkYAZ6Hhvfz1/xkjDOMb
	ibWNSyVw53jjiNHojYIy49u6WB0d28u9zj/Q9imE42wDc0S13c9Eccv81Wmiwn6/
	O9iYXtRLkGBWCXDgLbYG2Lwo78gpOh+ZvR90hdJlAVo9jLrpHMY/UEvJhZ0ssWlz
	H2SBY2KXyOh/YWa+9ban0HGbs2gHySlOLyIgo4PmigfP/myhgYITQ0xJAsTZvLah
	6V7J7g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tj24-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:33:54 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so13700041eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139233; x=1796744033; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
        b=GFBxsF+i8iUSEhVQF3qSwn4mn09dE0NGFQ/ZUh7jC3oUhss7bEQcm/1wSwZhPGUBoE
         Z5cUnOl6qGELDwuuVDB7Hv1D3dnEr9RtjiyLAO42xbXYM0QuCcnVrlHgx5QKkbxljNOI
         95Dxh0CPKkAGOvvpFw1phYtb/6d2MYgu8VAM4mupH3NbuySunw67g4cck/tQq+tOf3TE
         P6frvaRjpcBbxdR1ZPGjDH3fxHAteN9jBoC1kfvsu+EWXcPiiiy91XhWAugbD7CZUnbD
         UvzzSXFFEw+KdsVEVUer7MIFKpqwWZVeYEtgn9NC4cRBe5ZJdLEy0ERRvPiy3jpfHn0/
         rguw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139233; x=1796744033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFJJzUEQSxNWtafGtn/cDnNTY3KaCOUmSSXZ24XOS5M=;
        b=UP4S7p2CQhQVA3Ooq+eoKWKY0VBslwp5fB1WxCFKMjL2dZKwRxabC9HyKNzrHvnaT3
         J1m/c2Kty2NyNDvwR7B3wTGcnVXqCNi2/MAwq/4ogvF8WSfnlU6Hm6uGItzCKRCEb1TJ
         K/6FmJrSsjWO/wbe6iXO5I9IDIPm1ktbc5D3Zoq2i6TmwFi8NTVCvpGOBVhRAyS7L6G1
         YJ5CZEzQz0ifEZL2DLV5daEKSZbFsd8A/f5PH2zOsBz4fJzJGdG4bLIqmLIIN1lugiVZ
         6NuaNwT3EV+k84TV/0ftyz6yOq/HbAFzrnO0MYZa9WcIZYoXpp6xVhVozueiRn9REXg/
         tNOg==
X-Forwarded-Encrypted: i=1; AL+hErHwgjv2eUzioUy/5h0SI7XoRX7T86tRqR8muYhZRTyvjs0yvB8o0uKiJw9ysYtwGTUy+7IDI0VaqDJ0tFdX@vger.kernel.org
X-Gm-Message-State: APuU4Z/SgUOUwwTzn2LiavBplxU+dgng2wRNgOgo91fay2G/OYCFZU/F
	ZCI/qYE5DJnne/zMP0Hq1XJpiUXO8KZXdyDrf95aOWT/hXaXzbFPBd1/h3cKMwUhtq25yrYlOKc
	HCjeq/iplUIsbktZg0Djvi/aYgZ+3AECtIM2xzCEjRHhxxA+rWbGSm0FWrOQ9PoLbF7pv
X-Gm-Gg: AZFdTZdVDxHql9dRE/Tw2zbWHSXZjP3/KpbLG6kdslRYc1Nv6JpOhsX4YzH3aLo8LE2
	LCPLnBPY0xTX0ihKB+5J5frAV5wF879MBmRVsbGfQZKEFqwH/xS0W9x4CicBc34e/MdVjsvs0jZ
	NaUWa7qEuCDAGlIwXYGAJ6qtHbOc3gUxz197DLjTewutea8iFy9M7t5Jk4qaRV9KbQDcNGMVBYo
	/hWpuKzlmj7XFah/3Jypt7CLaCSFvyeXv5TzbGQQDbQ0gyAtIRTueOyCJddPwgkrvwLQ4b2ek6M
	8JeShZCJlW20widP9ok+aJum94ii6nJNVEywfK9WnfxpMeOLNGgPDZThgxgdc6NoHOL73NZumKg
	gxenbvPtlKUZMKLjmUU9Y6QfLkuAczJ+2T0Yi0124psGPMm0UVckENE8NhuTIluvktl80QJWcog
	nMzqjo
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr39102564eec.5.1796139233240;
        Tue, 01 Dec 2026 07:33:53 -0800 (PST)
X-Received: by 2002:a05:7300:c695:b0:37f:73f9:aee7 with SMTP id 5a478bee46e88-3856c9a6408mr39102519eec.5.1796139232574;
        Tue, 01 Dec 2026 07:33:52 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:52 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:47 +0530
Subject: [PATCH v5 17/21] arm64: dts: qcom: glymur: Add HSC_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-17-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1168;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=MH67vGYtZeDG4vbmozWQuzLgZKpDjlsggFoLfYwvIrM=;
 b=4khh46gv4+cAPCguP5E1f6V8IhBIenffTHQzt4XBFCPKnsfkPPt84G4LQ5Vp0Wa6mY/hPpwjM
 AX2Z0zTDPYhAVIt+BksK4zsHt3bvj3bl0Mf6OUVOiyD8L5n5bdZp1I/
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX4nBfK/6jpUeX
 DRl+fI1gO/ObayeK+uHlmbp7PDInA2T9GwvheYMdFDwe1y3LpArcJtp2YdbTlOSHuh26ohJGKZe
 zyfRgFgqGke8Ihg5dyL0e8/7Y8WZkROhb7V+S5gxdOObPzQjvJY4VfU/KsIdg0NEumbYRr/aot0
 TgjJ42ScIsFfcbWqw2rzZ5oLzpVTNeSNgwFqBV2L0o1Ty9EkbhcrtZDEZCqvJ/oaAX/LJcVlosB
 zWKO5HOXpeOq5mNTrUsrcais0vYNWsepRtzvvg11WKyRm06aBvuY2RUqPo5QMHxCZkawFoSgGAo
 8yMbYuzCIzmjEh0+UgYIwMwa8S3Dve/YeexptLXRqBE6EaALIIZgt7ZQy7AiPN+a43tlrYDAejW
 vhknxniGRie035PCPgwhZJcy4KUnjgTLooc5EFatIBAxAJLVNLuGGSZoHBJR6KcQBxuO+LJ2ca9
 FJnQi9U/s3s/d0m38kQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee8e2 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=a6KFA2mGowSrcUvabvcA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzALcjOS940q5
 ElWOK4HvSi47p5EpavEU9C7AQvloP51GEQi70DF5k7ZRVuL9+wGfwO0AJlkTTtHgjFV/jReZvS6
 0Me1WfVLFjFqO7YFdDca5VrQ8Op0R0M=
X-Proofpoint-GUID: L2AhVcxlQe1OYOJpP_k2J5UbZKs89PgB
X-Proofpoint-ORIG-GUID: L2AhVcxlQe1OYOJpP_k2J5UbZKs89PgB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On Glymur the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on HSC_NOC. Without an explicit
interconnect bandwidth vote, the HSC_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/qcom/glymur.dtsi
index 165dfa11f17f..eef46433f674 100644
--- a/arch/arm64/boot/dts/qcom/glymur.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
@@ -4497,6 +4497,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&hsc_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipcc: mailbox@3e04000 {

-- 
2.34.1

