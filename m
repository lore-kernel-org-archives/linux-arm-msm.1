Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139167;
	b=csFX6YqkhMqzwKQ6kNUC+zDhPnukQBs9H2Sf1w5o5DYivluxcceQPnK6QvxrWk1MN4YQ
	 JeMDtiI65lJvpbnBv5eMimJ7g79eevnGlt2JuYC0zRJb1gn8OvHXqwQBZKsYSt0l0V63z
	 Z4ohfh0sDyXfSNJcZasR8ZNiRQHBVCB3LQhUB8nUiwZNV6T5DTVNtE4xeNL/6f/EKN8Y2
	 80nAxgpISVvvwBKLZLHonWn12mlsL3cvfx2T3zb38dBSTK73YVTnEQauzHuK/A8Xv0QzK
	 yPhluEL7IWHi78KF30w1aozF7+jwM3HLpOXlzVBqnNkhvsp0XCa+V29jBY+2rJbmkzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=;
	b=PvpwxbMvHNedZAp302G+feYewZNXgzr4U3cGy9wiFUhWeZiEAk6lOPDAwxsJKc8qWmCJ
	 OhWSN2ulJPlPfCdvuroseam1tNVnY1iTCfAfbvumIrqt2v23MenL11G6oGYOQhFlUR5/H
	 s6Q2ITeEGYSBTOgKxlDqrvFwWNOye2v3Dq9dCEHMEI2VqhV88loiNvVHM+HFy8ocZxOW1
	 Fx+LkBRMDW3AGarOLVGgkNHDhvBuHG/qJIp/GZI/1PodcDtgOJf7VZIHwGb8oAum3Q2PV
	 Ao1mE3VOSjIJuf6ESyNcfMwz+TPbhoLU09VvZic5p1UQs8lExIaar3gYusMSvxNrDsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQ0AOCy5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W4/qHVCZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA30606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFA30606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cQ0AOCy5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W4/qHVCZ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F75bk1451740
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:32:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=; b=cQ0AOCy5nj412Qh6
	R4XZdduuWYUJLiVa5IBcOOPIFOFJy2p99qc3OOtPHZ6eJhSWgZ8MAxev9GbBP9Ty
	wsm2MvdQavOdg718xZ88Wb03i8IL1Y/slLKpsBwf7wA3eaLjyozzbELloo4XfwH5
	huSCPC8nYJoKQi6z1I7YQOWxMnCGFGPow1uqTOvgZsfey64AUs500PeSYOyTCkc6
	AF3XUg74XXat0Tcosx2wUqbr/eulp9ghmVE82R4yzJZHbHGL4iMnOSP8VsdoiVBr
	ox6ftYm0UicDr3DE71j9TsbLMDhQHVJIeZjRHSJcW4uLAfhpr6O4HgJJB6zltxDs
	DFpVZQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2q57-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:32:46 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so17342823eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139165; x=1796743965; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=;
        b=W4/qHVCZLgrQ8m1K+Na9dkrxHLufefGFGz95lNAoRwzTSyZbZ4KhgvHsFLWcFlBgvp
         NJYjzpY8Tec5lhXq6EBkR8lOypmqLJJSfmVLsBxSb1ccq/ONg3N3vkPxOzxEk4wO5xQp
         KXw0npIpn0qMO0BnUPDH3C4y70/vUsBw77A4sUPy7YRZst8HEkC3mqwSmU6qL9XWElmX
         Vprac9MCoGhryj60TXy+6MgLdUb/LMrG4wFgj1GVGQQQNYf1he4y+gcRzCIvRIbxCj5s
         ISMLoV4B7AScxxrBje9UJCMiOdCPw6uS+zhTz1KUrllowtbJI+nHVPrhdUAVs0bMqsJs
         ERqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139165; x=1796743965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r4FAFnZIK8QMNMbifeAHXKvY6a5VafCRGsJsJHnqNUw=;
        b=QCE0IU3pWGyYyE0um5qPgZmfhjqwqKYDi4urZZkY+XiSFEtw/45Avf7l2sS97rc94g
         lz6keramz9r61I+wYI6Z/TCYqO4shJgzyWsDxX2AMr21zErAsLFymYzoINxrqOCPo+fD
         mfnpdt7SPDGOEjwaPo51O+RRrejLpzLANy5a2Y2jcX+KGqPQHeMJgQmszFXur8TodF7V
         DQPfT5lnBgzBeurm8cao+BUpOctCg/5+OKgmcdGJBy/kg7jK9sTdDAgx8mdskTq7sFGE
         otKKeBKa2rDE/LJlP5mYcUQvhsrPfO0s7yUw/9miMjzBfceGcfivKiOOFKc/SNgyEb3H
         crLw==
X-Forwarded-Encrypted: i=1; AL+hErGsS7U7pmKoTM89pSA8hfB6f0chAV1RX0oZFy3FQ97iVj4dHV1NxAYikxEcuYe8l0xXxmYbx6CuQtol+xZk@vger.kernel.org
X-Gm-Message-State: APuU4Z8gPQ5ApN8dvnsoZb+778Je/kfulHqKiHj/R9w9mQlJBwLnMOx6
	Xz10qYboJqG3b0ms99HxfI4FKs9zD0DVOtPlFh+0OL+Wz4p67mUAiScWQ80wWOxjRmO3C340aPb
	7EJAZDjrZOUGFDQKOP+oPxOZZfHsh91ihhnKfT29pBuLs+oeZHD6PRjaTS83n5iRXtliY
X-Gm-Gg: AZFdTZfV0v1i+mhw1X2GfkdVhYyn7qHEN7OyfyXANjWQghFOv/52+dkBB8AhpHQfRNd
	bzzPkGn01MPPXwYpXZ2/aE0NUrn8LNJC8unV46OZf/Ih/070BxRQSWYE/Zy9syi8ntC0VUczbWz
	11H8yDQwJwGLinf4DNaSvjYxLTTGJ7fIjOmlQE0hCJ7fW8gMCcbHqeFYStRQww8L0ANTvlKubtu
	fu+QA/JEyCDbzuML0/Y9AgCqmYdWFaeGE7SBCOto7LwaQhwMSRlf1Wudc1Lv1JXDG86Bkh8ddMi
	4qHtLnnEeujs6fk5PmdEUWw/5WK07zGbKzKybT+7C40mv0W8kbpx74iaicdqebw2uGe8dPelgsI
	AM67OJLFGzH67RVRgK+DlRFh0w0F7hi0Lv2caDplHP1kFLqruCrl2L4LYmIQQYNIK2yLyO5m8ZY
	0cZsbA
X-Received: by 2002:a05:7301:6184:10b0:386:a9d3:6ce8 with SMTP id 5a478bee46e88-386a9d36dafmr28134570eec.7.1796139165029;
        Tue, 01 Dec 2026 07:32:45 -0800 (PST)
X-Received: by 2002:a05:7301:6184:10b0:386:a9d3:6ce8 with SMTP id 5a478bee46e88-386a9d36dafmr28134531eec.7.1796139164262;
        Tue, 01 Dec 2026 07:32:44 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:43 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:37 +0530
Subject: [PATCH v5 07/21] arm64: dts: qcom: sm8150: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-7-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1167;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=w77IgbTiw6OORp2Ed9Lik8l7Q71GzmoIkItp1EOPtYg=;
 b=mabNM39gMjwO+6O7SWSsSg14Hi3Ek+c8heD7y/+7UMCoLe0rmj54Gd0CrK700fEw/3Jepojvx
 fiGw8RCoBGBCwjPPO9thJFhQR8NuMk6hnaRXk7g+JF6G9/gu+xDIRJ0
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXwxyPoLqNPkXI
 ZswRU0hiR2rZxdvS35qY30KQHZuMx9lKAL/KZGLoiAH5numhC1SoUhYOR+Q+tr+hXIjPkra58ae
 VYzwE/kFBMJb02nv0iIUKgPsmnuWF0YhHhNy2p2CgIBpwc49d0VoVq/35Llpb+jnIRIFz2F3RJA
 ZcBHCkaDXMSLjXZ50f4ZxKXu7w7PeUlP6TWN1nH8Ycqk4ipktWtxDzdzzuzUTxhylSPzWbY+94d
 qprvcqj/hebFC0TWiD0RiAtmAyKQBbwejy+EtMOKt+fjVvQt2dXZVJRL4/09penbhHzCV+3ebUO
 eYpLIakjtIlUzenntMULA0zmCO1PcYK5US6VQWrIZejO61SEfVm7xQXZoyip9vb4DczFnkPmpB2
 tlFf8OP3NhBHfOBJy00U+sHRfifXW9WXkHiqMLkI4ZrivDTQPYyfWNbj/EvZfEsVRdtHpruIbp+
 utJzrsRPhgnBgzWNo5A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX2mIR5tEdLg38
 yr3FMG0zMz0NBO/CwPSvSdUi3bd4Qts2+F8TIu8rE6OVAUPrCtyGpdk1WzKGq+4yYrmM/4sXdGg
 DzXWyq7nojIYTekAxUgoDwPjAnLEXsA=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ee89e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2mEde68aHbpXMYUSS8oA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: 75qhAqAnd2kLHk2HUCTNz_564XBgqK4r
X-Proofpoint-GUID: 75qhAqAnd2kLHk2HUCTNz_564XBgqK4r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SM8150 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8150.dtsi b/arch/arm64/boot/dts/qcom/sm8150.dtsi
index b9846b424a93..4b2ff316db72 100644
--- a/arch/arm64/boot/dts/qcom/sm8150.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8150.dtsi
@@ -2396,6 +2396,8 @@ adreno_smmu: iommu@2ca0000 {
 			clock-names = "ahb", "bus", "iface";
 
 			power-domains = <&gpucc GPU_CX_GDSC>;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI_CH0 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		tlmm: pinctrl@3100000 {

-- 
2.34.1

