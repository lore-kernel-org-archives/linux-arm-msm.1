Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139230;
	b=V+PZ8jlYW2cOcSQDyya4UPtr2qSKwPPl9Lsuut5V7ITqrtrGtv8mAJnq+nbN4KBWRTBX
	 r4YCiS3m0RNjVE4yrvrFG8Tzb4Vlyt7jhpr2Rb6lJ07b2HUIY6Nqxs8A6zXQvVhOfhyga
	 JT+zTpOkInEblVC3ZOOmTwyx0uZ3OnkhWroFdNcGcYabIIpjd6z1xZQq9PKzZG+YyuUkW
	 xdlBkjkdEHYqvtDaPsZk3f6ZLeThfmrqQqMvJigSLa5s95IIB4HlEY0eMt4ml1T9nkNnC
	 79aS8tUZdr7gS+0Yn7ascXLHnl6IkE0pE+Ep5C8aCIUSrAJ2zisuWEd9K7veWlsFWoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139230;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
	b=mAAvxK3epyNhj8GAU6W1gbc7YFBwO83oWQpXCpzd9ZEHsXUo0vfTqTxJH+wxI3qxg//i
	 oEQLIKgLypZmHofoEhhatj07FMT9vh/CwCDYauRuJYqDyob3psrrM1Qa5ppafnpuXNfQa
	 HY4jeoBu3eWYKNA8t22D9rINuI2Wf5qJWOib5O/LJ4HSAR3QeCiYgPXHI1DeryztsKX/9
	 bHJ41s1nJwR9DMQsuPPfnZ+1jAjb1j3C5qpuVSp9I5+nnmRsuqfWFeirjvB90yJkTeRSQ
	 OBIdZKHScFnvSJCacc5Eq2CivVXu7ODQI72NE+XDoB4aQEEsvaOtv8wR86hzewbr3DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU0r9RA+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU9v1Y8V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF9F9606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF9F9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NU0r9RA+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU9v1Y8V
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6on21575286
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:33:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=; b=NU0r9RA+KS8MuYVc
	LVvx9ffRNpd2ii/aF32NZX35QvC11tLhbJY4jpHrQ5m9XwgyUkAhhlLofDx6/s2x
	PydRGzW7qf4ozMLt4aPz+C8QWnqf6+yZXd+QTL9M8PQCQB+08LZGdV6NWiOTEbNT
	/lGZRBUdr6fNHSeJ/kKfx5QtCT6WfsNA2bNDDLKUPns1zQcbkN3QMFUY6CLe80G5
	S8TFZnL9tqDCDuzhajPgeeVfdd9LtaHqWV8xcF20zWWb/TaiWW70ViKe0frS9eLH
	J7jEKJxbz3Skbl+Wu7Eix3p+f9zsDrQ5aCUqTGYaWaNypgBkD4qmh5XEddu5Vm5Q
	ogXjhQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa224ar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:33:47 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so7284361eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:33:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139227; x=1796744027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
        b=RU9v1Y8VZmLmGINDewQxeSqMgcvNmRu+A194oSOZtTEWGMJPglw0VwLF9Iv+Z5XSXS
         is8byH8kxuR6WEyoX3O4KpDNEEsErpmRF2nZFGMg4Bo70WzI1OT6qaGbSFL5Hur/127/
         IIzbZB8D9jySvq5QQDY4ZOn33obUGdlpMPmKaCTXsWeufaHcJfw9H48YddFIF4SzcZKh
         qjdn3nJUpdfZB83vPVH/OvOBtCVituEeDEh0L5jLXujkwPjzM+sHNSXC6yECsWfHNQvJ
         zfVFY2+Ftr+J6oSUdr82/utG0xvnuBJzuM/+FzlZkD8Q7D0l+n9KPJjS4TZy6uCEaoKN
         WSgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139227; x=1796744027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mBCUSG03g463OXKdRssUBpJvZg+B9YpjnYuFrd0inYU=;
        b=D6tLR1h7r3sB8Ke16Am+O0RGXAVd6VDUwwreyWMvKgLMvjwNW3hLtyvIkLFY66dPzZ
         xgGfNb9hJF3awNbWwu7Mlk6w59rLGPUayQaLqL1pPeYK9yv41D8FcL7m8YqN7aetjGwe
         q/ZNFb1c0hWWuVejP7rvd6Fz7jqjaRGqTUQNhEtwnOK9F4/rE6j35s7igfW218/msRsM
         1mNa3kIq0FGrDvOeckEzNnQOWd0PCisSY4OLpUi+D+QBphbJRDyWNMRUxvpvsvmHrqTq
         1Qy8Yg39SZs2hsOk9ne0yz1pY/LFam0wphoBVpE5kCYoZpCtbIChG3E2fwQAyA8o2BcY
         c9fQ==
X-Forwarded-Encrypted: i=1; AL+hErGVt6ARKH1DCwQJDm+crIeLty0QWupI90GQ5Bvq+D//D0Ixc4hotYqM+NnYZmO0sNKZqBoY5OBf5PcsiIW4@vger.kernel.org
X-Gm-Message-State: APuU4Z9V7yhRZOTxNLYc3d0GQb9qk6l9yfKhEKTzisVejkvDmeedGXPZ
	O6m3+IgSb9/aMNvOPPaSETqj/OkXHfJrop84LwQoXDX9wu/CdprNusWnE7xT6BvyJ5JxMTVzvjt
	Lou1/sz8ml4RIFWT72z+g37sN94WpQQ6BR913xvLAGZjHncuT2+goJaYiRfmss9cXJLaG
X-Gm-Gg: AZFdTZdcfT0ElUWdr5jndIz12hyNuiPRv0+lhqtGhI8yT1lGlQR/BvlorODsSe75zQk
	Jadl76CxoTfDejvRnp2ZE0S1vjaOh1miG2UJspr2YQRN6BZWPqVf38eodSKcZImlXjcdzMd7Byg
	ubg/Ht/pj/rpsnC+u94eXZ1ND7rX4SDb3+mPLOLs88ATRUaN9ibVO7s1hs3MgQ5MVcHpJsImyba
	b5OxXLwy/3fBi3kpk88vlQYDK96ckJHJMz+WV4DRNw1AKAf8xjP1pM/IJBGTGwlAzXVc+2WNLno
	3/Hj/n+oo4YFvHRh94ZeZYnyIs0k6Pf7g+irjeYRtEn4MF0EH+1LoRUIDEtqPptQ3vCY3YF0/gj
	IOLN0hMn7ElY1Am4EO0IwaCEVoyP/BPsHRLvFJHNlFmBgsXo6gosCCKzKbECT9aUjl9qLO7Ycgb
	sq3apY
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr29862635eec.37.1796139226735;
        Tue, 01 Dec 2026 07:33:46 -0800 (PST)
X-Received: by 2002:a05:7301:df48:b0:386:a5d0:15d9 with SMTP id 5a478bee46e88-386a5d018c8mr29862590eec.37.1796139226171;
        Tue, 01 Dec 2026 07:33:46 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.33.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:33:45 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:46 +0530
Subject: [PATCH v5 16/21] arm64: dts: qcom: kaanapali: Add GEM_NOC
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
Message-Id: <20261201-smmu_interconnect_addition-v5-16-4d22c4b85e30@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1200;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=jNVcJkR2usr8FPA9I+RxLzPLOvphenty9BLbgp1mGVA=;
 b=xP+AtDtJsHoeD9yAM95+L0hsEk4iTT+Vvy87pweocMiV+6iVJBorAnx6CYSq48r8+5jaYVqTS
 3+vnKWa7G4+AUh/eNLWS1D/1T/kvSiYo7j/qkPzhBAzhXtKtVD9U08J
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0ee8db cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=iVAGZxyPhfMzDMBdamgA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 5x2ne_wlvF6rmbIv_vZ0sSvNd-06kE4c
X-Proofpoint-ORIG-GUID: 5x2ne_wlvF6rmbIv_vZ0sSvNd-06kE4c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX49l/iFvmWfid
 PicMUDw4jghrqsXUkCJ1OCbs7b2IwWS2eNzid9E+zxKDReXMiJWs68BvOO6SPkAxyZGKa19Dtlk
 I9eBHSHhAtxnm8kgvyPw1W1a31HWBN0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfXzFY48ZtN007b
 svMbpJ0jNV7Q3m6EmnKa5GaTHnQYzyzslGbGZG6g9oEabdpBj7u6edtR/LcdjX583WreP7kFlT0
 T7725BojNzak0g7S2jywsL5k6j1Wgo8IQn37IMeH4XxjFHrw4tHKTo3mLHEVbbbKVTMKX6wUSkl
 EVysQu4oB1Or6wQQ/K/bPTeMosEdr2fMl1zPB/I+1KskbcbY7ANCIOICu962UYGMg7cqXCLkGa1
 Yi93MWX5psbeDGIxFQKb/hhvCMWl5j3/zEXzJcMQcOMQhsFzYgR9A8Y5V9rfxXp4M8mhGAIwDWJ
 PyaIWn18M6bXt863zSqqlhK8EtHOP31fcFzTuVDrZS/CPRJrA65psTXwBBO2jY3uc/xT3FsnN1w
 Ej2Im2TjBNnkIYp/r7x5b/XZdiWjfaZCzXVl26+ScssUzfKXk0Qb4/3HXZA59AiU9r9tK4khLPR
 X+uvBv+gLnlrMjwdFOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On Kaanapali the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 132577d540bf..994be9006c13 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -2997,6 +2997,8 @@ adreno_smmu: iommu@3da0000 {
 			clock-names = "hlos";
 			power-domains = <&gpucc GPU_CC_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		remoteproc_adsp: remoteproc@6800000 {

-- 
2.34.1

