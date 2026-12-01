Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139224;
	b=g4IvEa5Qmg6898GxFFJ2KI9UP9Ybx0URfAeYSMl8+rkI7lLtR5w8NQrps1TzbodC5EX+
	 LLJsUj+TnSJiQOV6dG/2SreWkYqdU1xpGS1T0Fks5jYkE+VKj0TYtTWFmtPDEZGbjcLe7
	 cgPoPogiINjQ3OKm3r7EmgI/z+FspKAC6xd+ATIjUmiO6HGjUv5BkBxRvZjyopk2eci7w
	 wlos0x7zALN0pg8XnjCaCUaki9Yyswb6728viIP/XADKBK5O17XIB3r0KAo33dDNn3f6q
	 ++rSu0IGSOoQvjBp/bVr1q/TVt6PbWtW4nDOcvKSX3UjyYSxlANYyHOmQx7tmvH93oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
	b=cJ0Ex6rVW3K6Y7jwN8Tg+6tkIIBtTwRB7HHcEKkAEExQ5kZuc+4J/NuUlabY0NJpCAbb
	 5m+czSw2alVyVSuhW02/kLi3M9X8DOy8sX4WgAH+FtrFlIIdO7VukwqOSPxxlFr/6dnaB
	 DmO9sA4mylCYFAjAKED+F4hgv1ExTx2H4OyA0qSsossc859kUVo+hFxW3oVaTaqA/UTZQ
	 oFeiHJsuG4QTMC7fzLgmXPIkawgKHuVJKgJ9xvPpFNidNOuI6bKc8RIumBZpyexfvwhKV
	 haWa/9mTtW93xjdnKK3T7s5pqCZVnOhB4P1EJZzTcXVtnXs/YSBZAGAL+nkcNK+LBow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Me9wcm7z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHkrm0wv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F56606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F56606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Me9wcm7z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LHkrm0wv
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ukj2101041
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:33:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=; b=Me9wcm7zzAFMbV+D
	NRIVpfVx24FEzn9X9Z9VTGXnGG1hZwWm747fqhYwsf6yIiyFmc9z9JDujwSx7fcb
	KwraPvMyZSseNLOX0Qd+Pd69pX9xLncIBr+ZsY/bbrmCg+TbBM0Ocv9SZIeEbRxC
	j+323Zk0tvB5cRd8N/m4sghwD306ylDT0JCJjZ7O+NeYYT7sKqJPBUPkg1+nrFlh
	xpo4WXvv+B3MfmnZiquROvTepcfUj96KjBhsa/tKFy2u51cZBGh0bOlJ1cqAg9jA
	J0pSn92qZ4YmVEY9+wOoMpUcynMdTWKpzBUvyz2ZjCDQeyC2ziyK5SZVC1Lqz8ad
	zpo6sw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tj08-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:33:42 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a65fca25so11470149eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:33:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139221; x=1796744021; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
        b=LHkrm0wvf1dV4+ZBblHsYq3s8foJ+WKujHtwrb/0MFfEth2ydIjSkZZ2VHt2LUkFtY
         syCyeqLJJE+icqRjGqpnNkQUMOhuOsWgz//a1llX3GdjpMZmlyzip9hbDWMqFjQIJMvJ
         R+FSFNcT+tpwB2e7GZbyaquHysl4HnOcuy/KUx0D6xcRwYZUskST7G69kpJJnv8hZDb/
         8DcvGprPC+55j9oryPCiBeR4O5sTRW/zCBKKNQLYQXr3VqauZlBFOV5dpFkLxLJe2CUM
         o+mAALz+dKV6pE4FoshfVw0fHrU+ptTwrPt7eRgZJYHsVDZQa2rkaBBFu280tnaC1LMh
         rRPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139221; x=1796744021;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S8zPOKW6X5fGUe/pgh/KUzBo9h1BDtUoe/SgZ5e7pxA=;
        b=ijA/O2dZ2X22QIyJjRgYjTORvKQYhHgFgh8mgUJjWppfbf3TvWfq1A2r9u58Yoa9bH
         zGWKABs/bG7/xvlQQE6QoM8zNZYc3B9WbxM1rwfiRC5WKibQlMvRK7UmxjVrg/spIAL9
         EoS6y43XaZoaOyky5B1HgXGgY4d9x21xRi7KvFt1tFHWMJbCYnri2PRZUHMIXf1FQi46
         mJ5x6OaGowSVfykeLQ8eElkJOkYhyd325rP1D8CTG5FvZiCfrNJzihaOoswKPCIADNDA
         DAaF4aze+0/0MOAAdByKjkgDdLwIwjjA5mPmrM7A6ryW573UY/ErxGqfQ+PE3tr9cdLv
         T/jw==
X-Forwarded-Encrypted: i=1; AL+hErEMG6bwo+2tAED6WUf41E1YbVglopuZ6MqCSPf7UpFRazWsLqcO+x811S7/9VmBqA7vXMMgdA7FqSoaVmTo@vger.kernel.org
X-Gm-Message-State: APuU4Z8RtyWIWu1aRBktwm+/NzRRI/FXchxyupHFjk79SbR+y6TidUov
	/m7/En7BG4olLnVdZksVKINmB+HG3gE9g+yKm3jXE2dtfqvPbTK3wgLTBoDgNL2lkR4B1S2JMlC
	RGfbUuTeQ479ZtsYDN0iYqgmCR1BCVvq9dRBcR41Qp/rRg+wz3/+et5k1cl3ZiK+1nn65yg4MXl
	G7
X-Gm-Gg: AZFdTZc2yVEzmdCT8nQ4kPAH+DWMpYhL1sn5sj5a2+KiZgIInG6Fftsw8YUgzECV/PH
	TLDgANXT/O6gi+B8gk11xGc2OSxl97XkF+bOYSq/u/nU15mrE1qVi1IhcuSVhBxKvvUQFLTrtNM
	ttwXRwvTNdLxbrpVH8Ze+ZAwoIyeGkDh7P7sVsZkp3t8ITOirV5LgrSxmNRz/xZ6H2snSF05jtm
	142VhMPae1INyJrPy8FSWPV/s3bxAbo7R8NgQm4UEuCsRkW7UiG+gIfbbZQ/fcRoU3VAjPwdEuy
	MjpjCDgO11MYLfdKr99NzOgRULPoQ+38wTel9TBq5gK5FAzgxV2XKIcBi82yq8FDg8lTSNq7Y3u
	Jc1JlR4LGkzXvNg/v9OLa/b7pp/1Y61secpQU23lapOgoapJ7NzeXViRjfkFfuuxwJi4AmFnHnb
	5zbRe5
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr46616287eec.35.1796139221105;
        Tue, 01 Dec 2026 07:33:41 -0800 (PST)
X-Received: by 2002:a05:7301:6083:b0:386:a01f:a36b with SMTP id 5a478bee46e88-386a01fa8d8mr46616174eec.35.1796139219531;
        Tue, 01 Dec 2026 07:33:39 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:39 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:45 +0530
Subject: [PATCH v5 15/21] arm64: dts: qcom: hamoa: Add GEM_NOC interconnect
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
Message-Id: <20261201-smmu_interconnect_addition-v5-15-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1163;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=VIQW3PJe2+yQkwjAtWtzgm0NEMFUtYJKB2rrTARAoPs=;
 b=8V7hK21Hlp3R6cC4eM/AD8Z5r143tPJSPoht0U5BzCnAUAsYxqL+296H7JvjK1BzKByzS1nKu
 toeGIyr23HUBEhJv/D4XxxmbIG4kJj1ypJQI1P6Z7NGjEwMsewz0PXd
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX2e3PSeRMFwnq
 MBJJjADH9qSLI6S81fr1Dm0q6sM4TBQLwYBvDV9oZzqJSd4WCikPhoOQxaRUxKTtbL5elBjmQwn
 4rArnVGYce7feRhxVu+aiW4hzq9m90cr6D3Tr6Mkr2YKhR+I7Z0tcg2IMGojYS9fAPFbmPyqQwK
 eOD4cBhIQo3N33fxIlR8m++V+4mS9Li4aPkyGlSs7zaUdxhOlJbJ9ubt0W2f/JZ6cTB0YPb6CZF
 UJo8XN9NWgdPisPYLFvBkfrf5aLf7CRmcWD1o8BpYl6FGTtc+2UpOZmN/qRpQMqbToIbLeVtrBy
 7HoIcx1TFF4zZ1ZbCyUy6K8B7AnD+6EMrHf/xAcCNpn3+TpRpqUWtA8WHNrTLfCRAn1euXf2yub
 4OWF+jDhrot3k8pYFEpT4+Hv/j30B2fpbGrj7MQssPa6xTRm3QVFkp43KOugKeR+RgeWlT2hod8
 VqbPM/902bE5ix7tGlQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ee8d6 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=WAcSZy-hVgrt5OVmuNwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX/mRtIAzST0de
 hldRCO+3/kVxgCEKan3IFfVdnkTeA2k8aLKXtzUKF8Vw1efSW1c5DiuRGGeOEz9Iyg38eKTter7
 xfXUEjNANICHgIVBXSHYoDo+eHBehIo=
X-Proofpoint-GUID: 6499pN5Z-gGncdTano7do9mhSd3TK959
X-Proofpoint-ORIG-GUID: 6499pN5Z-gGncdTano7do9mhSd3TK959
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On X1E80100 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..f5b720d73a4e 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -4289,6 +4289,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gem_noc: interconnect@26400000 {

-- 
2.34.1

