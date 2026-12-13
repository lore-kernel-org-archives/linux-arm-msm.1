Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148514;
	b=Xdxd0wRmpZkZgkStZPz9aQs0UZ8++bU8zT0FdeQfAUQjODItoiXbl5k9QVHVfG/ZL5Or
	 53A7GZFG1Rnl2rdxmKdhNxi3ifMcvczKd3Z5col0eNpvXaOK6XBIntS+c4uYfS9bPjM4H
	 2ONICdFPgY2irKDhIysuR1MJoMF8iN+u275Z/EPKpTP0tq4HT2+A7vukiSP+JoqSzTzNC
	 pXHkPQzjGoeDh0Xzcbk3f7Scmu5eyOdrS3LPYZ20JQVV1XML/qQU/vMK4QiBrXV62wLmi
	 Ao5bYrKh/7cmgUXVywMzOW/SXxxqDYn/axigwc+49TgYq6SUt9UARPg5wqf44bg8ovg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
	b=P9HYQyBV2w1ulvCWZNMMXFymbQO//SCYxY3+vZuzRNGk+B/555gbP5o3Foyuk8amabzB
	 byx4WDocDZtwqGxdAU62RC0OMxfSbsq2VnM6lGE/TJn/NDyH4KfflskuYqkiFmK5pDWWq
	 DgPdEup+BxTLonZuua/7eObq5FE89Ghb+9BsAzKl4cVkkF6XEBSbYWHQrhGmVN8zevHyS
	 fJ5I/NxVb44JQdwkhMogiNMqfeqSSLuzANVfIWfQGiPG+6MBbD6Mo7r9XefjPJTmTQ1+c
	 srdoq7goe8xw96qa70SWtgRSuxJ2oOU/h7SV9oZZsXEf/UNvNC11pSKsIKiVSxhq2eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XJL+Oomg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsHdgWs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332D6606A32F
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XJL+Oomg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=czsHdgWs
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaE0R3100509
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=N/Yclf98wz8
	1d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=; b=XJL+OomgEa5imPd994mF+h0qnhF
	uEXBPKhnRWemfHddMxFdksIoc9YvXu0wqbFNTVjFA8orAc6REkdde+NCTkHKzdQw
	erIQUfkDezXLD4AjxR3Jr2oWrBkpgn5WIwGkTDYg12pzoZXYViK64M/TdKjH8wJ5
	GGRAHTuI5Q4nOQrz8Fa/F5MVQygYcm8TiMyHE0719CMxzlnD1IL0XxrHiGB3Jjtv
	vVJa9KT4fVKQiVip8jhF4FUe9dZ79u44dkCxAnXXjnEz31UoXZyGud9KN7OtRWG7
	O3qSXCZJRwwe5aUZaXwMzaU5cUO44wNu9IORy+6B5P4nk93qz+HjSAtWMdA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnt8tj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 07:55:13 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so5444238eec.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797148513; x=1797753313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
        b=czsHdgWsLFe+tN2lSVf0Nn/m9KcThBmKOwh9eS/rEnpvakcU717tuTHMFQT1SrA15D
         rGYt/Jw+fV95RPAxunrEYUHnpIqZVHyD6uGv/MjFP90lmyNUwOxcgxuc884qMZ9Mgbo+
         gUPRHHsnADR96YfZwBtLcea3z7xw8vQguuHWh6x6q5HKFfgsmGa74XOuWplEMtF9X97C
         mu01vUnmMZ6RlyCGyt+lL3S3beMo/FrnBtlVO9cfSKbcaZj75Iz3DvaZy0tWrzgIC8YS
         jwSvsoM7J2YR4SQ57iv87ffp/AEMMFJ3zhAUD38KIR3pxT0iS33CQJS0WVfos87YvW2z
         fRcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797148513; x=1797753313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N/Yclf98wz81d72aTVc9bLi7tZABV/qA5OAGmXMYLzs=;
        b=Dl2y3BfSYfpoUp0uQX6/uXjJYl11RRffigGm3ANNnIvxgP7/KoSRubFtmfw1Zk+m/y
         kWtv8z18PRvQltj5oFNKk4mFIeP75BNCuxHsVqhN4x1T869oLUdxJKNpyKpxScANcKyn
         eTjtvw9r62S4ebPnczlBboF/x3s9E9dpbSUCqA76/ebKuLOBmUgTtiQbJi9anbTSjZwi
         Zk7b0UTglasr5dtxsaZfAl5Gj1v6TTD9U7NvFU0NGHMUl57Meb9SXT2rO/HUWPqamKTq
         tuV3cvjgXut9m385zsBfrkO/bR3uMZa7jCUQJxkcBvIlbkLWLGyTxd0g+LqX7vSdT4T1
         CpWw==
X-Forwarded-Encrypted: i=1; AL+hErExGWXoS9c56LPPQUoDxxYGPhjyqFeFQWI+Mdm6gyqHQlrYt6q0bGnpSWdeXDl/9Ki8hD/H7PPsO1ailtE0@vger.kernel.org
X-Gm-Message-State: AB4q+uED3e9iFyV0KXmQyt80ryZM60G88RxWdv3A2ry/7FqUOQELfGew
	oaJpzVX493qjyY007LiN5RjwagYP4MU7Gn18rOPzoCLbq4+N9U0B0JcUwU6qHlUfbEffK/rveYj
	CDV24lxhzc8Fxzv8ZMgdiJxsNrgaDYDlL84eODf3UXLrPL7lB/j7reh3OoPAbre5NuuE9
X-Gm-Gg: AZFdTZd99lipp2/L0aGrH8D20eM09ksU+6RTFRyiwew9g3y97BIniyS62FSoDlab/qz
	JQE7/TTDIiF4AoiOtCDmei+u6QwxfEVCZMfAAGXovAVFKMEIS6Ct0Q4rd0zgzbFEzxZpBUk96zu
	4QwZS+d63N+9mDh7Fm0UtcKP5b0GwPYACxkSUJ1CBv/6p2JHFviXrLM1QIMEhs2yj5KVfq61Q1s
	XbE3LodFNGMnDc1V29NovsKs0V354bjf0aQHfl52qClgSaMMu8VWKGNA0F9jjjb/V9vn9RrbqWG
	s/qGoyz//Si8OkGaf+Tb+A4mlinHo5/NgXMEIwt4rJlQcP7K6W6Qw/tTdedMDZhJat7RK350Y/8
	qoDV3Fa4yvLmlBVd6lr0JSxrpx/uRTdcCySDI+eFTWHA5KFxsdxjnxcuLe4zhrdk0cmdnHw0nbp
	oPAzFBxaHIuIMT5GEKRn6eNp3fYO9boKv2LL/RvobtX5k=
X-Received: by 2002:a05:7300:2d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389fc9487bbmr3545978eec.15.1797148512688;
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
X-Received: by 2002:a05:7300:2d07:b0:387:db0:ed7d with SMTP id 5a478bee46e88-389fc9487bbmr3545952eec.15.1797148512224;
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76abdf4sm27465322eec.14.2026.12.12.23.55.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:55:12 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>, stable@vger.kernel.org
Subject: [PATCH 02/14] arm64: dts: qcom: hamoa: Fix fastrpc compute-cb reg values for cdsp
Date: Sun, 13 Dec 2026 15:54:29 +0800
Message-ID: <20261213075441.37369-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX43mpaXsdxnrQ
 W+whR6hOytjTjJIrdh5n6KoTnnv95YsqYN+NgoVJJl+blCK7cgUnmYxVik+l6nYeJRPmHkAUEKw
 pS3vUyGqDBgKCD5ux10y4gYnzN3Ok20POYoO95JOonG9sIT/FsYTjPfp0XRv6Y74Z2fHzIzCfMh
 vAt+2hVqvxqhPSEQu/B/DFEFq8TxutfjfgUu0RYk/0nM6dy6OLqW5FXwg4KTYB/EltwZ7gUUAy0
 tMXpVzU6/FaKA3pPpVSkENVbXYjMuv1LAbyoO41y6QDD8dgQtmDhPy38sg0oLTziYJTTyepYYoF
 XSySWBYPlxRu7em1Q9pMMtL0anSnCy9t4HgrFZEbfQqKtO9Yvfjk8BM1MyEMLB4NJHacknzLknt
 NQpegMKGVtF17Xk2iaY6TFOPF0MzH28HttFqRtyd2pjak5LoCHrDxnZ+sj4L6Nj951FMXyzOZR3
 ocBBqmuGDWKi6W/pizg==
X-Proofpoint-GUID: B2zwS1nW1Sc4QhUG4L3NuswSi9dhfb1v
X-Proofpoint-ORIG-GUID: B2zwS1nW1Sc4QhUG4L3NuswSi9dhfb1v
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1e4f61 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=y7_o24euCNJqdBkyqwIA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzMSBTYWx0ZWRfX5UjAJ0Iqzv6i
 SwaAUpn5RmQU6xoh4mnl2vJCR4MNF8mrUfO7Yg5gzScie1jszmN1Ez78Rzun3t/gyZHZzHEuY5s
 k633BCukQoBt/YRdEHh92GDohGCBIq4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130031

The reg value of a compute-cb node is used by the fastrpc driver as the
session SID and must match the context bank (the lower nibble of the
IOMMU stream ID) it is associated with. In the cdsp fastrpc node,
compute-cb@10 to compute-cb@13 were given reg values of 10 to 13, while
their stream IDs 0x0c0c to 0x0c0f belong to context banks 0xc to 0xf.

Fix the reg values to match the context banks and rename the nodes
accordingly.

Fixes: 653f0a1e7d61 ("arm64: dts: qcom: x1e80100: Add fastrpc nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 7d540e839452..c8b754831f56 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -9292,30 +9292,30 @@ compute-cb@8 {
 
 					/* note: compute-cb@9 is secure */
 
-					compute-cb@10 {
+					compute-cb@c {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <10>;
+						reg = <0xc>;
 						iommus = <&apps_smmu 0x0c0c 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@11 {
+					compute-cb@d {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <11>;
+						reg = <0xd>;
 						iommus = <&apps_smmu 0x0c0d 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@12 {
+					compute-cb@e {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
+						reg = <0xe>;
 						iommus = <&apps_smmu 0x0c0e 0x20>;
 						dma-coherent;
 					};
 
-					compute-cb@13 {
+					compute-cb@f {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
+						reg = <0xf>;
 						iommus = <&apps_smmu 0x0c0f 0x20>;
 						dma-coherent;
 					};
-- 
2.43.0

