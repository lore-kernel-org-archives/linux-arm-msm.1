Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139139;
	b=PKnyccLZibwNRHrTMHoac7kKGeW49z4iGRP4Roq9uhosK4Xx9w9m81297DN1u6lKMTJD
	 HoZJ1aY1dhT52bHuUF6Gstok1abMdeFvt687CnecxR26SlP413ROEnJnNQJoKs8Gr2ozl
	 UE9wUR8IAt2bZRLMYPI9JWj24+0VPe9XKjszRBnXs33EuYfhQznonE1AJAmxFzptfFnWj
	 Ic+N+L9Mv96/bkE5/7IZ432ISe95+wMgtxyctO1I+e5gqH9BWFgOeaiaWu3JDkIPRh2Ef
	 VWtig70VgaXqe8qJ1fDPK/ZnZCNh6BF5iXTtY+xT5XL0iLxdgPGXnzOsxW1rLiDOP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139139;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
	b=RgPWRXTeB2CYbpHca/CpUVNk7Ng7Q9YUElLPDX6+z68LRyPjse1CJvCzQqKFoaRKkUwU
	 KQR/l0bTsnWRuzwNq8aJzkJIKuafC110zMWttiswjvrVCpKKk2WtF3b/deVCwGlXVbxrq
	 o48xMPEakyiMlBKFcdpYE5Wr8CP4qZXHx//HDeLD/tttvJn6vsameBKcRSIKsWtBGLL0K
	 poUw5xDYGRMDNhQXnVENFPA0ciqJNKIKJuyv0xP0X9OfXgWGZWxqFeean+A9IrNNUCXdL
	 whFM8HcgHbCex96lgk/wRs1zQvdBA1kdYxb0oVCax6NcCRHZF0vVkJi7pl0Y3z16D0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckRaHDu8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jhqzb+bn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 629C0606A322
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 629C0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ckRaHDu8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jhqzb+bn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7FD22931603
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:32:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=; b=ckRaHDu8Sd8fjWQU
	7VCpv6Fy4xmjRTuRuYWi3NvQNaH2m0ZukHjff5pwr2l/pHoE/HWEjJXE9q7GtCSf
	L63bAgzv/u5HKgPfnLmXu+ad9cy9b7NSwJ3H0UFVxEXAB+WXoixJ55+KrPVFeS+0
	q6TcIdA7ANBJNt1+Q3U553CgN2wewWuQTnTajaYDZZW5OQnF2NpQxkKKMniLj5oJ
	yq3CKmDYapY8+AfyrZB+ShwRv7TAg1hBMtyOreQP2/nk0Y7jhGZiwMJyIEZI2sqz
	1djHEW/vKkIwf0Xu2h0cRpBmpB5OWREp35aOsZ0eJtTZtahBP/pczbREownQ8FdZ
	1yQDAg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb631ae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:32:18 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869accaac2so7694694eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:32:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139138; x=1796743938; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
        b=Jhqzb+bn+Ri3MKz/C8v/E+XctFomDRhbcIz9R8Ru0HpqYTwKASEKYWTL/+N8EXu1hp
         B7DqTxnu1JGFdy/3AbZhuaaxLtv5tMggiwl/WejRbj9oXlw823Mrxi+hR9j3Ue6zE205
         RKYbJ55BxGia8HJ3nQ7xVjHUhURCooe/gE9AdgSMyUUJHaDhAvfsPEqXOpUdlvfvnZ5S
         Px9WhYoaiUt34DjUdpQhiUKP2zkyGaV2JUuFdKosSfzDiPz/nG9cpVbLHlyg2dNKFTct
         rZ1x7YYYJEKUNZgfy1A5mPrVP2Fg/DW9DWvcfJPcG59q2H+GjJqdLOE+lTlw1LvgfN3m
         BZJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139138; x=1796743938;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hxwWdgt9JZNUwZni46IwD/WXXxMr62+0SpaXaBfGuVA=;
        b=pfhcCH4kSIyrbUm55DARGeWRjB6PlBVKsmtKZfW5zdaBMGj9KoCZhDT8QkH3Vr/f0i
         TGYWzoOIVYd2uMp5xJkfHHhUfZ3hFP/jrszEUJRm9tTBHSgWry74bDdKWA9tuQAY/FzF
         1TfcxZUPIWD+fYElDD7gf3fSJn+GuXwDpmitzJTHgr+N1ynvosx44VpUNils0pnNqvKw
         7RsQSxldnEGCyAEFR/pcezwliiZmz8UZN4EcqYN+upvybMYqY9Mwfh7t5wTGMs2j7bv9
         Ow5voEZwe+2biYG3KYrdsq5kTRaF/YlnPQjfL3VIeuweH2nHfuAC9qBVkbMcT8UADqAK
         0c1A==
X-Forwarded-Encrypted: i=1; AL+hErFYb1t1VebG8YR0yZ+MbHsodyj5m1tIJv8vuxSUqlrwqsWqT88vf56q0cv/+zDk8iOsJbTGR7oMzOiAvzHi@vger.kernel.org
X-Gm-Message-State: APuU4Z82bE72+EgjSvR7JBeE4Q+VX44tAw/ZxAdDfL4U3X6L4yyZwkgq
	dB0HfFzU+ZOgR2lhSw/WoflV8xOttETPv872LIhTX5PIoRNAv7lX1oeic45zb9pxVws0JV9moZW
	kKzeilQ3X1kDylkBlRkIUc6UQAHnKqnQnNwr6ld9+OhaI+mWDxXVnV2MCG0b6wBioquch
X-Gm-Gg: AZFdTZfur1q1v1tyfsEsJlRxY/FOmuAPsxhNvcMCMMY2cmMG3uwppctDQ9oSGbX0D5O
	JH5/EymILAZMJjMB9xpKQjFCf5dzqAgTPB8WMsLAo/i5GtNcujwEhZelL/bor4fK6tc8OjTcBo4
	Fg39C0Y3y7uXtGclPMXWPuAiGecNh9o4KDtC1MB+5xTW7oYOkBBHkVIB0ZDwRnLEnOJRDBZCgnf
	OwbCYxPuqngIOblvYjgwmEQh8igS4GmcAEWw/wYfV/HGiSWxcCUngQO2z5YrmLWyMktZwi6aG3V
	P0af4OuSfrvN2zFEqvjjY06yR4DC/LXp5L95g4lXcIZIssSzSjz/1gSwORPmriPHU8WnKSLKxqZ
	MmoMqTVglnLUQaklNwwBuKVCIUDOYkYxEzzo0/aj8JrKYdtTwY0/CKfPqFZsdq2DtAUCVwqpNwu
	nyRv+8
X-Received: by 2002:a05:7300:d58c:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38715876cb7mr4353915eec.7.1796139137218;
        Tue, 01 Dec 2026 07:32:17 -0800 (PST)
X-Received: by 2002:a05:7300:d58c:b0:387:1587:67c3 with SMTP id 5a478bee46e88-38715876cb7mr4353882eec.7.1796139136484;
        Tue, 01 Dec 2026 07:32:16 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.32.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:32:16 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:33 +0530
Subject: [PATCH v5 03/21] arm64: dts: qcom: kodiak: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-3-4d22c4b85e30@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>, Val Packett <val@packett.cool>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1179;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=FKUHukCpObT0gY+pOR42ZSULE/0KsOTRS/Z8Ul+SS7Y=;
 b=GqAdpTDUxVc+fLTYBPhXfOju2xcVyhvRbp5gzLU5eHB4zJaISAX5LQylp7FYN+umeaVb3YAhh
 h//hGziI+WBAAgrUOWWJRAX8C37RHdDrydvXjNpCmiwK1mSFi5Kzj2i
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX+bhp7uuGsuLD
 lZmkAZeIN0z2RidVct4EYPbEQa2ZbEJiMmoPZvthEkA5luUD8KMZnOI76f0Hi7esU5BB+gUP468
 ZSXT/aZPNfGeKmqLC5qbSmjTMOMZ/qo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX1RDrEhKfzvFj
 4Sj3azV/QQHlRKCR8AQsBEJRFEFOs8zaAv985FapFJNSSfKdqT4IU09rUW1rdH0eC+4cj7RKmRu
 8p1NR2e51ekm7ewTW468b6vwZ2zy+jbOtXD5mG5GXY5KI/i11/q0D8rOfeCYH853hWFKtwGFvme
 SYUMa1AdgYyjgH3R8LO9pepV52CORlwJsHd+Kuvfi4z7R3yxtEoKE83T/7hgJp/CEsyG+ONefs0
 EIULBqT6jltxSmDPSSdmALzv+sfrSDN8IHzITMWiXvwWJR4+4j7SoXxU91GjMKaKvwi7ggXEZzO
 R3srPwA155iOV8WUq4t83J1QsGjOU8r6xVqKCjKzt9a7ZRFSyduriB5Nddq9Rz8q9l9XH44OjC5
 5T8cTbCurLxjZNxwMNmHqbjpg4qT+4ewNxttxEgzpTlc+2MZ8tevJhwz8gpMf6L11sHM3RKqSr/
 DRJvgAJqxFJv2JcfXew==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ee882 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=wmxX9RSyIuGEu2EnybwA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: Ul1zaelljiXJfmfPvmx4uO7lgtrO5AOf
X-Proofpoint-GUID: Ul1zaelljiXJfmfPvmx4uO7lgtrO5AOf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Kodiak platforms, the Adreno SMMU requires a bandwidth vote on
the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
are accessible. Without this vote, the SMMU may become unreachable,
leading to intermittent probe failures and runtime issues.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Tested-by: Val Packett <val@packett.cool> # sm7325-motorola-dubai
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..c142c7cb509f 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -3413,6 +3413,8 @@ adreno_smmu: iommu@3da0000 {
 
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		gfx_0_tbu: tbu@3dd9000 {

-- 
2.34.1

