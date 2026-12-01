Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139168;
	b=mNZSmBKVLWeJG7RcE31VvA5Vkmnt6P1yqcW4+qADLh7NxeD1Eh8/7qAj7d7X+U1EOkfD
	 wxbBGKvuLT8bHhLVK46kIZvgSaJFeJcpyebkBsnAfIiPnam0xCqoZYvwX48N7xlKSn1Co
	 2kUIq7FE7GbpYHla20CsBco44+hoysWK2ms6Es/zRhhGVhTrZy4340Cw9hYbcwzExaJJ3
	 7LR6HjK4GkFjkp5IFWEU2AkuagjtJFkFSvOPlNqqpSqvjOdRtTj4PDaI7uPpTyKxiS/NM
	 W2urntJWkGgigUBtGJAQHT7lQ+bASMifeJSt5OI3jdajqttEwsn4WqBQFcVv+lF/Sxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
	b=zW7H9fEEvg4RxSK0gudB+f1EFJp73ay1j3R52k3bCcYCrwPzuHtGv7SRmY3xUUed5JGL
	 l9o7W7t9pugfrFA8UNstV10g/XEh5JMlhHICAR3i4dTZgdRa0PZjX72+Un/4FA5der8vF
	 jkE51qaEf6dGUDUTR/omNWh7UvCnciczkpcVgXsR5BqjhkZCyA9zDRnxzTEpYDaOGPRgF
	 0RBSGmDfWCv6FRzuyenkwca7/k6A2lhq76VoYlxLfVRVWzj+wHFVvT3fF/BYAKJ3P6kPk
	 An9FKMb3MENjYBw6ncQEDfJnU64WOEiE+JwCZcpu/OG/80XjbDRWzzdaFRN0t9YEfnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtLm8mmd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4fnlC0c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79F3606A33A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79F3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtLm8mmd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4fnlC0c
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6uO82101045
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:32:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=; b=VtLm8mmd/yZXl8xW
	l+vIXQd1mQl/m7ziMc3VA8ZXv8IjzvOt0K3Dtzm1wltjxa9939AHYtwQJMIoc3ns
	xLbujzZdpSb7vFGfzzmB2DXjBypQKUu02aUEW9PiceeKbilvlG/xWE3TPUJpzxXr
	DrrS84npmm81LtNqiTWl4IJa3wk3Tq34BUgs7ABNY0Xd5MSloYsPIsfokkS0hZpy
	pgmnsecgG5UPv9Fq0XnPlDHWJVOcmdBMmONqBJi/OVrl1aI4gQ++0M3GTWUkPAiL
	WSV9dp4TMu/qMC/O47PgsmvvbKhdTB990a/TYwfJTzUpH3J9n3giqrpOtaKQJ6ce
	yoXRtA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tht0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:32:46 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so17342844eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139166; x=1796743966; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
        b=J4fnlC0c+EG7c0jDg+jukQBkNhPYnoRraGiVy+OsIa/8Xxq1/G/vvdXp3JvELY821R
         XuOxvRgIXDAi7M+F+o6WT6TctdyFxCsivzbW/UWE72stfwWG2pqCJdXNqWwsfIGEOYkk
         0tBPRAq/CbN28DYg2TaAx2qZ+zGh7j4qHiKynU6BdRbDANwS4H6TaGFh2fZ1g4LObiBb
         5gmUGU6vpWJMLUVexv8sSXk55xmuke3Lxawgs0GNCAF/s5lbFHvdpbEUSbW9i+P+PDlY
         0QTPH1ebgEbjccfSsTj8QuFZEJeIuIgaVjqEkrOl//pdnQkcuDG7NkDptWtMNU25s2yJ
         X7Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139166; x=1796743966;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thraGU+7EiwsHeiSt0Puz7hXWAQGczu1N7k2JNiWnAI=;
        b=F0YnwkzHHkX1mZapbL5YMnRzMwkMAOfWs0JhXjQeSBk+o5zvpjZscD2V9e1XUqAlKz
         Xuu4fYeg8jxLbxMEtWPnQHUzF+0D6onQ2DE0iVlBYGOYXJHlRchvPzQahdRdh+kpFiSM
         F5APlt9DsXrwHqKrGEB2pysftUeP16PHudtNNDhkru1Pa1fwAuYxprABK+f/bvU5vOmQ
         IJjJIqLSOxuii283dlUnrJ7OttiNygp/LSb0WQ9NZ8NHbHTES/Cj8SqsaisnsxuYVqTf
         oAjrR0HhTcVsXdUdQvpAAsIo1fv2Y+CpyFaQjx25HjQme1FDrOjKgIwQoGgJ2NVcRxyg
         8PMw==
X-Forwarded-Encrypted: i=1; AL+hErFKzqZ7LOVkTDD8AUcEGSKMyAK2wrjZOdwB9x/O3CyLHG9tkCnDiC4NAK19hCXS1kYXvofYM3L3bWf9pe8W@vger.kernel.org
X-Gm-Message-State: APuU4Z9FHldUeIRAebLvrIbfSog3WJQRw996DhgnnXoPrrxTfaikERkD
	a6WqcSP0uKGSrp/VpaKwY1Hm5DfZaVWfi9S1CPp3JsruRbcM5OVBD4+ZRbSSkUyAAOaNFlnC/5H
	PGG7wRs4lf1sW8ktqxBWxZwgh3CVIfbToufOLoexq8bd7IuTvRPAnWb7EaVD5yDUbdC3Y
X-Gm-Gg: AZFdTZeamRBP+LUuiFQv1YqWoBKqhH1ZghnkUkmnvEVg90LrJjADEpWiyF2gI/JeKmV
	nSRvzw8CU1pSrfIsTGWzLKZ/6gHo00kFqvg8FZQV1JTg1674bEhaLJFWpZCw59Nq0BX4GBDYrMp
	7fi6vd75wCSNKhmNoTeTNGbM4j+/69yzI6V2H/Dc9d09bfxV+bTchBHOMTeO9KjoLZLrQQA5BFv
	7SMWzzmqWgM9XR1EUwpmvnwK4EM3cZhMW0FLkGDluWElPQdCR1T6JKZFuylmjH2Crfls8NnF0J0
	sDoPOnTaPiBurPFaJ2mV/TMrhY/816miypRPYz/Y6fZ9rWjv1622EZ27hlDGdesBySwU03JyWHZ
	sHfA92z2XEyYH5kWlQS5evnA+E67OAT6fgvtjmTCRxHVGeZy/znxW9vsv01OaakFZhXRd6UiQqL
	kk5HGQ
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr24609967eec.5.1796139158098;
        Tue, 01 Dec 2026 07:32:38 -0800 (PST)
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr24609921eec.5.1796139157305;
        Tue, 01 Dec 2026 07:32:37 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:36 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:36 +0530
Subject: [PATCH v5 06/21] arm64: dts: qcom: talos: Add GEM_NOC interconnect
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
Message-Id: <20261201-smmu_interconnect_addition-v5-6-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1106;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=HByyKfcaaRXBSAVBtt2SOKU60GUFkd8eClhCxo7H5eU=;
 b=gPA1BWGMZu/jYVVr2zFLmsMNj7d3OYmM27nXVf6RocvR2XN1MkTZ82ojtfTzyFDox3mft8pcq
 SA0gX9g9KdwAY+vzj18scRVpE6pVGerhvaaAUpyS+6HAFwle4+37DCo
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXyjotKzjGIxC5
 qAuuKkOoNrrRyH4/UiCS/wMKPsFYm3YoXNYFi3ueeyVtsmrZY2G+XSZ7RVsYq1i6+t0i7aqw2Js
 cfzzd+wEZ1s9oscIBU3RJKQuntgAGWL6rE4WdfrR7ekLMuTPzcs/zqpqkOe4g1525Su4Dl+tmQT
 vAQ0NvXvaxhW1J9YxZbLn2syxKwgYb7skDO1B0jSjQEU1lYxgiNfV3yCseeqtm219KcxsLty1dT
 LDyKVqlQDC1gXQpg55gzyyxw/XkFmB9sa/4ONrqdGt5dE8JSaNaGoWNivx+/4g2bw/vSepGky/I
 TEzd6Ry6KgtsVReiLtYQ7f3jqLsVK5iobQr410Yoehrt9fBnfje+RlH4xtiNc4LEli08UfUflVo
 QLYWPuB8DFF3Fiiue5eT6p0Ng5LCyI3WkFKI5Jlli/WqaGz5+sNceWIR8X8X9vNW2PS0Ezv/7ln
 dOi27KL17W7xbYcU/Vw==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee89e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=55tFDwK73Rs-p4iooc0A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX6F58TyvbFVMp
 8EZeiYpgve5SIpeZ/zjNZOX7kiPoQWHNaQsh+2nakpNvJR69tG1Y3/gL6ypTbruoww9K7v7p4Bl
 poyU/aypjrJSWUjTQILc6kn3VkCkUms=
X-Proofpoint-GUID: YOOWgiyWahmYMa_TuzEvnyD28EPaIhyz
X-Proofpoint-ORIG-GUID: YOOWgiyWahmYMa_TuzEvnyD28EPaIhyz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On Talos platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..f022a44ae5c8 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -2102,6 +2102,8 @@ adreno_smmu: iommu@50a0000 {
 				      "iface";
 			power-domains = <&gpucc CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		stm@6002000 {

-- 
2.34.1

