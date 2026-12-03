Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279851;
	b=LotnmM08lxu2uncOJGQnE3/GpNsBzbF2nWtXeRMTwohcQ3ZPgYk4ytPPfzyvfC+YBUd1
	 rDH407t03wrGoQCbUdn/mFLRS7DJLkZ60rsJuE89Iei99fE/hX3kJIpCo1m7MXO7rBPxZ
	 Dfd4p7huVnqxj4cc4JUQZwFfBD1zlymB8tqidobFByd2F6Iq7slRbyOGs89KG7jClTSY3
	 lEEzT76Mw9cHcNiJDxpIvuJKJHTQLVbWoVTJbnEWdLM8EFtHSZ2DEF4CRmGJI1t7kGsxI
	 yq77RZYIn5V0uG+QXnLogcm5YcDo+ppuC2xEJI1mZTJ6xPYeHNRCOOg9DHcuLlgP57g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279851;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q9zwdEkJfgrs9XGdBSf1RcXPC/KPjRdxxr6fOk7XPqQ=;
	b=ZIDqafaFJEk/ZKDYRvsR1Cl/q/ZQQrjKH6JSUNs/XgkqtfBnR/+qxu2uDfUYdvExxEio
	 dVULAxka9Hw3RdD1n4qZlwwUmva/wrFlismRJg8Ke1Hrh6ZNQSFB+bZIw0dIH1HJZTFFP
	 5Vw0QS/y+ZUSJmTB07XPbMt3iajDChUgOzmBu8GiDVGUUVgCcbBU33rAp4ktlFP03HvQS
	 FYSzTtFNdyFW6Q8qVoBTcthmhdIBmFFN5fQ71lfQ5d2PIDiKTfpKurujp/qQuRScJ2r5O
	 InHUGxLh7QMFiMnzVMiYaqoyv+KQ1e8vprErIhv7SFYXPnyhAB5V4VC2mycQ0RxTT0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvTr6bJC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QmrIMKLx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F2F606A682
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 06:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F2F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BvTr6bJC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QmrIMKLx
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336Jh5098613
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 06:37:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Q9zwdEkJfgrs9XGdBSf1Rc
	XPC/KPjRdxxr6fOk7XPqQ=; b=BvTr6bJCDpNFForaw0V9qhHROy22abMHeH3ybr
	koxAt46fcTxJVHqDcBqULJl5cYEjxDswlE7Yeg8EmsDFRAxClYgQt1Tq6LhC+9MI
	BXoSHNDAn8PDbkbgbESZJ17HiISmRSLz+FAQHiXpTs1xA1RvslD3q5QWkhf/xs4X
	dix7UANoIuiVhFo3sK6N/VJcnLi5zTE9rxls3v6JO6ggrwnG2nBKgNaH+q+phaqN
	FGpsQ//xl4U13NRUrZkqKHZrHNIwai9N0c8vzJyvOlnuVnb4+FHb7F+fldpZPdRx
	VWiiJQQo5ju6z6ZWIs1KjSz9T70bI+ElbU/EMC8a+9sp8Jng==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjds29g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:37:29 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3846d5f54c1so15244375eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 22:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796279848; x=1796884648; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q9zwdEkJfgrs9XGdBSf1RcXPC/KPjRdxxr6fOk7XPqQ=;
        b=QmrIMKLxiiMx7qtZDYShrXLFp8STNY92mLIRi3uE65Y1NqwgWjPmhgJ6dNYAyzFQY4
         WRou09M9M2fs8dmH2VnCBfjGOPNgmYKKw2NtCNd/DDNFbpvR9Vvm51WTE2xqdz2EX0Pj
         qzobx3OqVq4iIpWLezIBZHG7qXCJZK+gwiK841G4IruuTAUXnFHGX2KTn779ImbNiipv
         zI4T78bogtHmww+szBCk85H8ZsL0BBZO+pEaPfBEuklcfgByad0IYVDusLkD5uhxpfbk
         dtuQkpcOrdBcvWQ0FCtqagtT2VTw1rXL6ww/pSEclqUfPmKVlVl1UBd3Ak8rLTMmy2hF
         EJmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279848; x=1796884648;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q9zwdEkJfgrs9XGdBSf1RcXPC/KPjRdxxr6fOk7XPqQ=;
        b=G8GrMs8nphcRk3XHCkew+TeOPb/ZRDT3n1JfpDRmvYj0aCAaZRy9sbYd7lJqhQMSI2
         OzGxxgdCXz1aqfnUQLaTWTim0lcYGS3G9IlK19bBJaTRoTOp9XggWMN3fVtNGv3cORb+
         nX+UQ0+kYYoNLLuLDS0seNkbPLjXcyMCzfLuJOV3wf09b5qPzJm+JW/q/5Cvpm1Kt6en
         CMW6+saEunyi8I4qguThbaxBAtjwe3vsZMueTTrsvrQMLlgluo27amUHzDaWo2OnePE/
         r4i+xnaTSf+LYrBhGb5GEPddwEIyMN/HCwuLv8aTrTVGVJpHe+reb2AvlHjWaZ5YVM3y
         fgMw==
X-Gm-Message-State: APuU4Z/nWh2qTzY4lCLav7UHTC8BqcKKshHVk46cfFK1HtK0GyRbLUsH
	i/zY+z/3i9+f6JhDXQbvzsL4FH//XwzYtvAA/af8yZcrB0Y4Xoum5l1tvy0Nn8tP8wf3wptQILE
	b9m/g1bsejGwb8N8w3wE4ZhHRwucdEzIUt/CJHCVLIk5EhgvoV76/vwRl7TB6YFfYmGZP
X-Gm-Gg: AZFdTZcpzEqhbbW6i2AJOz03vjS6OWohBIMSi6q56jfaJPkxGKnm2PYPi4Yh+kFOoZA
	o7v9onDUqkrFArdf8Vq6twOHZ/N8rSk8m3bQ3TCEGRZuWLRPLCWRPq59txJqaorkMNGYrkS2dji
	CgzG6Q5Fq6OlxnwAPR12lBk0IKfj7fIQxzNQclDlgOhX58IqsjsikaLre/7OSY5k0JMs1I+rMxL
	C/q/dA/0D5pP3mBp2jFDfEB8Ns1daWlO2Ocfl91iEfpeSBbOyHmyRn9g4WMOgKSiboEAN0qPHbw
	upayQxWQoVWIQ2oa5fwr7G1fuNAxuCanaR/38v7yjwjrqAj0xxUL1gKkPaT9ttVk8aWgSoRTowM
	ghMBkF0Va0mFaKV4oVAX49ACfqPSB/jQhKKAJZbYlIekJZ/fRsFcDiyR4Sbebluyak4cAm8gXXj
	77qZsci7H70z8gd+tUufUoV3dmRKM13+yNdGovGC+PgdjsOFn6uYNv2AsnpikTru7rNPPSxd/67
	Xu2kfjLVMM9
X-Received: by 2002:a05:7300:fd0e:b0:387:422c:fe14 with SMTP id 5a478bee46e88-387422d0704mr2066808eec.40.1796279848337;
        Wed, 02 Dec 2026 22:37:28 -0800 (PST)
X-Received: by 2002:a05:7300:fd0e:b0:387:422c:fe14 with SMTP id 5a478bee46e88-387422d0704mr2066774eec.40.1796279847872;
        Wed, 02 Dec 2026 22:37:27 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm85547502eec.0.2026.12.02.22.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:37:26 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Subject: [PATCH 0/4] arm64: dts: qcom: add reset to SDHC on IPQ SoCs
Date: Thu, 03 Dec 2026 12:07:17 +0530
Message-Id: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAB0OEWsC/yXMQQqDMBBA0avIrBuYJFLEq0gRGyc6LqzOqBRC7
 t60Xb7F/wmUhEmhrRIIXaz8WgvsrYIwD+tEhsdicOju1qE3vO29jnPohZQOE7GxtUfEOnoo0SY
 U+f0bdo+/9XwuFI7vBXL+AN1NxWVyAAAA
X-Change-ID: 20261203-ipq_sdhc_reset-f081430004f3
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: wEWEqtXLI5Cuh37ClUCyf76c1uRsNA3M
X-Proofpoint-GUID: wEWEqtXLI5Cuh37ClUCyf76c1uRsNA3M
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b110e29 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=O7VBDSSIh8kuOgr9S_sA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX0Zl6Y74w1lsD
 7S2xfGk53EteC3BPkf5kXCiVrQR0WtKf7YQOBBI/2pH/rLOcNHLCKIar6dC+kXqPNBCImP3E0Dz
 xYz14VejLfHPvt6+ueV/UlzxfsPDK30=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfXw81Nt9o5bGyj
 0dO7U274JYqmonkS4HSRlmxZAjVCxPMIhG5GDnfnSvLQDaTBuXImMVkw1SIpmecidnnZco0l7HF
 2CzeV74tBej4ChKwcQm76rYGS3W1a53zKr/n+4dHbJUM15grBAyZDXa3MXqtAxnvqmGK8nG6cWf
 /ZdyuYWby6zn6hYHvfChYmR9UTJVBoWy5JfoKhCiJt70Lmv8wQ/vBB0PAo2Z9vasJ5yWSv57oWb
 F8VMynB0q2hObh75GtZZKaala6wHaMfwqhPmFvqFe7YYVMn9+RW0fSRev+Iy/6CMynZ68Pkr23M
 oOkXX4HH0bwGF+3B1bt+IyTfZZXzCiumGSqV+Ju6iEHYxM4nnhe+UsIl8w8qd+hJWAlLzBA6pDk
 bGkxQJMLMAnJt5QhNzWvg0wNeqjuOjb6G9llazCtbd3DPGGNUUNx6K5sIBMvIthxgMwsufyraz7
 k6Oq/1OoMi4SoYQ0Ptg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030026

Add the GCC SDCC block reset to the SDHCI controller node on IPQ5332,
IPQ5424, IPQ5210 and IPQ9650, so the controller can be reset to avoid
timeout issues caused by the configuration left behind by the
bootloader.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
Kathiravan Thirumoorthy (4):
      arm64: dts: qcom: ipq5332: add reset to SDHC
      arm64: dts: qcom: ipq5424: add reset to SDHC
      arm64: dts: qcom: ipq5210: add reset to SDHC
      arm64: dts: qcom: ipq9650: add reset to SDHC

 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 1 +
 arch/arm64/boot/dts/qcom/ipq5332.dtsi | 1 +
 arch/arm64/boot/dts/qcom/ipq5424.dtsi | 1 +
 arch/arm64/boot/dts/qcom/ipq9650.dtsi | 1 +
 4 files changed, 4 insertions(+)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261203-ipq_sdhc_reset-f081430004f3

Best regards,
--  
Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>

