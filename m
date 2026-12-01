Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139210;
	b=dRLzt0xe2bzVwTA8wCSDyPjmMxMo4sSNaEKeRmn9ZvOV8tT6TceV7bCfQ1bv76Sye72d
	 a/tc4SENng9PBiydF7FdKCVQ23SDwwA7fvacmvGTuyueR1wM6Q0IWbAllZZAO3dnrz3br
	 MvOivsqrPH6RNMog/me8BVFnly7hdVA1QW4gmBMYFDOdWH1Em9fY2H4eYqgqhvqo4U19O
	 VRn/zEWONB+moyRQz2Pq/NWRx9t5IkhdDqMSn8CJf/XWQUNnpZG48nHsK2ZKFeuqnDIDJ
	 PSr0EgCthAlyHtULUmTZF1dF0QTUxmUr9QlR4odipgBwb0U5MJk5pkohvR8wEBn1nDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
	b=tDl+SwPCY0S28432X92Tdtda09lPOKUfoRM0fnU0oJbb/T7UY9Ba1pE4Fwcq/XMXDsqw
	 oUMqoysQMAzIWTieogXxe982Km7Ku1ZK8HJx+tkeIC+6b/8+bq39RxKtIkEPM9BmRVNK5
	 4Ao30G11qC91uc02bQ+3qcZxWY+KkZyryhuH1dxDvqm2R9UVZV87xBR3+sYOidtuYeXlF
	 LFjqt/6pNTcoMREr16ouNyV3izldhczpYCaeSTMDzz/9PzjNqPoHPgNy+nWgj3m85HvDk
	 w2ERqHudk2Ww8Uetf6L5EuM7fhEJfwyVUbv4Bz5YGxdhrrNOfCDSZaw7cyLQJGwhUUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqV06y6C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLK6lK9w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 090FA606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 090FA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nqV06y6C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLK6lK9w
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6oC41079481
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:33:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=; b=nqV06y6CbphY3Nl5
	cwyrD0mhF32cMGVycoR769uM8QwrmEBXcVSuPB29ZfRPG77L9u6nzpVPAelAXGHm
	JRvlNVcf1O4uPMLy+6fIMlnEjRaewHL4SBSelLABBgTY4NQnaKljXnOoySMKjV3I
	DPfXKmzYhG2vX0OlbvA/A9a3otxurKg0DpDdsPCbfhva3e/Svqd2gL/LthPKYkqV
	clsq+vu3kq8oYJVKAcGUlHE/49Y+9JYTpLlthFh+RU+Wrt3+OHhJt13jk/NlOrnb
	OFvf1RC8EZxzsc3NFmanXuc5lDHNrAc8rclEEkKI2lbxJ4AeSEgKmOumqbnAB5y1
	Y8N1ow==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth2gvs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:33:28 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386ad819860so7563826eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139208; x=1796744008; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
        b=OLK6lK9wcYzkjgnkwTQmUGTQT+HfaNINNgYnQN89G5kVj7UMH68YqiMkVRqzKpOIlE
         vz9Q1OEu0a59XicF4c723lVe58Yj0Wo7/lLNwkIYVl381xYZjnQ2lmPhrMskI/DujXOn
         gp4hEwOM+mYoepEshF2XTgJv/R3MLEi+IpsDhlVsNUdNIHsJtNx9YWwpE6YwrjHBWcBj
         8lny+94PpA9cmNB4p+292xjjN27WwwHULA9oqCzZJGBw32em3j/Lcyvqnjz+M/2tW1w2
         0+VUM3zXsxZxdvvXf0M7BfZHKswVxQwIMDsr20tLBQ7UlS56dIPkvb+NHjTKklWIFQXT
         7rkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139208; x=1796744008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r1Od72dbCAzeGhKJB4sQ4o6/ntYIeXrq1O/haMqhIGk=;
        b=BJr1/D8MUTEsDkJnbJ0qn+7FjWmRFIE9P5OGjHNf+Jjy8wQn0GXhW/jU52Y96zrkmG
         b9cZbwmhh1WYg52fAnsoiJSaF1KBHibYTP4JXdoRZH5rAFIPoj2dgXLI5I4OyGrjTV4w
         OEfNnEb8X7daRG65MjYEoIgdgx1pqBxwRcscfq+CxF9keWeZLJI6QzhwGqlJ3RmXR15n
         bsn8dsVVv6nwlZ1kEbvW2XsohphkHDR4p44h2kq0uhiDdxyeESUMd1YITIbVXzRpKkQu
         o44C/tPCxM98P8a6i7iysCpXEIO8RTnYMzL4+0ImmPf9bVDkIObcowKY1O9TJO+fYhv1
         ySkA==
X-Forwarded-Encrypted: i=1; AL+hErEufw0Jh/DSVH6/+y7UWcacBdzykdEcdntDCERrE4nU+0Yh55UpQUdFgx8z1y+L6BCrUBAQELjKsIpnaVyQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+lk7IT8U+EyjYK4kJ9yx6qMRUkm85MYdMvBz9RAe++LNaOhOxb
	WMQpbTp+ULd2mdt8iimoKfX6XdwUgZFAZcrvZQdflp6K6duPQRxvhQ38lNalD4ozZHuelCiwMJd
	qxjU/pUjZmZ1Q5c1Soa21lJm5f+tvonepmLtSh64Zxo6UB7MxUzeCunNKTPk5EHUgB+XUZ9Rakn
	kl
X-Gm-Gg: AZFdTZdeDrepYMTzuBruCi3pc2/UnQAkf/X5AG8iDD5s4qvZbcEXCN28xzhbyKRSRgs
	Q5JmtiyrLodOAnVKC3xJ69U5nELbiLQUaISLv2iekthKw0QsvuopECTNyB/Hqy//zYyysmrB599
	Bq19sBs/5AsFY/rH1DLvl8ZgS0uDAZ/gomiedGibIKM2PQbsHZdvw6gLK1p+zFAhI2WstpCj77p
	ke5zuwuNNJ8xc2dtAv/riKp7XCHqoytijPojJkJ3ykqijvBr61xHiZkj9c2wix3jBl62rZ92qp9
	ybaDmHP9wZyFf/aQdBxKse1Eg8RIslG2lggsdIBaMnUiJgm9yyn91tFJ6DruIRLQKST9Qy1ekz7
	hNbdo/I2sFTy6PCUUORfmHxUTIY+nqtZffNElXka/fjZFjW+s/itoI/5//qVzvWzogR8C2zht54
	Jdd8Yt
X-Received: by 2002:a05:693c:8859:b0:386:b826:3f9 with SMTP id 5a478bee46e88-386b82605b9mr25810283eec.7.1796139207258;
        Tue, 01 Dec 2026 07:33:27 -0800 (PST)
X-Received: by 2002:a05:693c:8859:b0:386:b826:3f9 with SMTP id 5a478bee46e88-386b82605b9mr25810245eec.7.1796139206620;
        Tue, 01 Dec 2026 07:33:26 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:26 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:43 +0530
Subject: [PATCH v5 13/21] arm64: dts: qcom: sm8550: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-13-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1155;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=fW1xWJ4X6yPDFZqXWkIcoQtyceU7eS8fGCbg0j1UR4A=;
 b=L5SR48oMOnxRA7m5AZLmRPjHjzmQkuwIgKhTP/FAv89zmZ6sLy4qtpbIxfLCyrRm88yY6znkv
 ltopNyadausCKeNwJfGq2eSUA4rltKm4tRZeUBjR6i9loWdinwrAn+H
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: wrLLZQsgcgB9xlOGZOH2MNk8LGicVeBX
X-Proofpoint-GUID: wrLLZQsgcgB9xlOGZOH2MNk8LGicVeBX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzx26QsJ7W2ME
 F/CGy5AxfLRTlA+PJ2/jzjYshVZR7uVArppJwCa9+Kxbn8ouEUHAIjR8HdlZCnMF3xKwcM3SMR7
 ZLqmnnxTDnEs6FVMChuxoU+MpBgHD7k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX3Eg6EaUWdjJt
 Ge7x96daqIFsehJ6XlZucqx86hzsT1VBiemI76W8EeMMFQimYRoj853r/05ditVRRf3684q9CxA
 JntitR7cdED0mJ1DqXl9+45VZ2Trh6TziGAQVdjiRTUvRAh2mH0HJtOZtQaqMaqIYtZHxvHj0Vs
 DNfbZJ/U/am8dUsfSSc4/4RySGA6IWUee8C6dputuz7ELXsSRSh352N98oru0613Tk4fjjzWrc9
 VLiAL70Sxf5CGu91lEFkHzTIL5OvbahkWp613kY6M4LTZjrOP1f3kCTonW8Yrj483HwlJeKIBZh
 CKmKikNVdgS5KLERdli6GbyKamTEvVWq5Adu/8zp/IBzj8Nv/LfsDb7jHzQS6tmDMAI0nNGOgFT
 Bk/GqZQRP6Zhhz03YryMmPF7QN7m50o0JeJOXSkIpO6XpEVelE+tUi9ZVWM5fX8SMe99WL5s2xg
 gr/kEZMJaiWm7sIQTAw==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ee8c8 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=JoDS-ckYLr40ggPBIxEA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010061

On SM8550 the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8550.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8550.dtsi b/arch/arm64/boot/dts/qcom/sm8550.dtsi
index 98deb7198ff8..88175f084598 100644
--- a/arch/arm64/boot/dts/qcom/sm8550.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8550.dtsi
@@ -3073,6 +3073,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		ipa: ipa@3f40000 {

-- 
2.34.1

