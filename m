Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533438;
	b=vcJqfcie3nVYSxQOh1PDKQgBrIseoXl6MOyknwsWV+CwZSSawJL3KWzxuMMVdwyxIA6I
	 6/DL2bnNsWr+yqVKjqFLGI8o9Awmof8A2xJgmHukcaqwmV9FSrZ9TyWSlEbXNyqU0pOJl
	 orzX632cYIS2KYwYaid2NxjEBX4Nh+RIRPGS2x1Zf9v0jaGktnPkMhZXyXXhOrz8WxKye
	 VO25nTp4RloJmAMES8rNqmd1JuscWS1tlCE/qdoVIRjPXxP5AxB7SS4uKJgzPXdMzWDAn
	 Qvcjues1Jmm/adtMcB2af8HhR8CKUApwNQbTH8zkZo0tTYXGxlIBKRBIRBNFhGaPX5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
	b=ULFW6WGFRKgr9PFIsUcbCHd5in6bApyjstTHl/ZuMigVytXf2FrZCuij+hBQ1+qXXDB9
	 TywEDbukkdUt12p/t53np826EP9eI/y7sgcNUGEbBfLFuClU+G9CTOE2coNZA7IBNwSa5
	 YAgv3f/QoAtWL5UZd3c/Vm/3H7/GU0LJ/+u1u2Ecb19WIEF3MP2QpYX23Li5Z9mZbMi+/
	 VYWD4TDxk4DHUOU5lZBF7MxUhGpsZbp7nZtC9XZOseC6R3XxdBZKBxk6J/wcfS93RDxUH
	 FHLAh/KWwsZwC3+iFagx5SsDxBVNOa+tgHVO+/8z6NtUjaYLpRTcPl2wRMI3ZzJ5rQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HcgkGKtW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg99nWFL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287C9606C979
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287C9606C979
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HcgkGKtW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hg99nWFL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8kU7674024
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=XZQ/pFlOoz4
	1H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=; b=HcgkGKtWNdasPH9eaVnZAEvvkjI
	aI50B1DJvkVFcRU6E/D193mQaNfvUmneFWJzRdaKeBbr0iZUHpWlcnx0ek+ViPSy
	FCYmmK8V7nmG01eGWijgCG/+WELcAYfwLhAx1y1hPtvfAK2zXbzOxk7OAGDN7oEM
	qyVX2HzWbAYTVkCzDtMqLvV3ksW8R8vIGiUVKNDSsw0DGUeTB+I3HgxIjT2FpYCE
	ksnUWAqI2NEpY8gXhwVJpplPMT4SdeBXYNiKBA3lttC9u8bI1MmgtwQdwFtRHV+S
	/ZHCG5kBrGlHZWw9cXzc0a72vZs46NwWYc6pPmVg9lgP8J0dteoyxImS05Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdcea70x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:50:36 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f531930252so14181405ad.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797533435; x=1798138235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
        b=hg99nWFLX5gBq17kJt4YeWYwcMg792IFb+r2cGCNh7vNVosyfJoBNlKunFP5Z3mEAu
         nuT3hyfJQ/XbL6Rk+fvxXeVTK+DVW3hQ3UNWhLJlHmRpI/2t+nQ5S82TyYL22yZI2lcQ
         GcDj7bcP+UMGkcKZUaiM5V4g+9PKJfOVVDGnlKeudt/wIqaCIUrFXoA2mGug5MM5pRqa
         xjwXS47ZpojqvyuMXYfCL5VY6Ad986WG1Dh12lW6o7IlMKM93oYvCEGB6JzL3TGpJ52E
         vP7LDC7xvzTscACVJX4ltkzOgOFNt0/5i10/0P+pq9wuYbiWVc+OcMtPHLB36NBdyX31
         yeQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533435; x=1798138235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZQ/pFlOoz41H+7wFSQxV2g9PUlyw3/W9wb/TMUEDpI=;
        b=mgm+zNnlyj66QkZmzKG/tVUGlS4ekcm4PY9ziyUn7CHwyZYhL8yWzGcw0xjKNCTAJa
         3++QJ6P559cp7A0Qi8NW0jZiquAJGeMtVUWOYjTPz3+lKZpnjp90Uksh0lUHeNP87dPg
         /O8fIhoOGi6FzWOp8my/rC5zEUUSiHYnN3BDPrm4fKpJcMOZIcinQV6jSZNIfOpLDhaq
         ItcXCGlJMqoObjDc3NsNj/bc/+AMjPXpbpNqzKmASxPLm5Rvvs896BKWLdPgeNd9GcYC
         tZRLTuPsBkpMz6IVfiYmo7l/3BX1X0azyJ3FPH5D2jhaPm9416i4B00EgvVFKm36EBlJ
         iQRA==
X-Forwarded-Encrypted: i=1; AL+hErGiJgHxIZcBUa8LtipdEKwktLXU0qcsZimtA8m0jUW0zIK31RLixaj0nAJGtK/I4nenUMYOebWMQV7vdN5C@vger.kernel.org
X-Gm-Message-State: AB4q+uE/Ty8BbvqtWkhJBISOz63Jo1+K8/QUiKkqR6H822wyxHfgd8TU
	pE0AjurTxDKMSj2EZxmirFRY/PRs5p+KmgoH28g81iJah2u8hC0yrBaEEHeR8ohpehUcB04k+ck
	/ERLYLHIu8/aaZD0KUgqWmQGfQeGN+IkKYcQXdlNkbuEdNkbYxeXGPkU0q1KGebBonI9T
X-Gm-Gg: AZFdTZeehDhMcwtRmzjsQBrvKMjBZ85Pl5+gWeWd9eb1hnQv6JcjAiW6K3UeYE2H0s8
	HHA6bp/SPs6bZeanI9Z/X4hEuPY8UDqyspVo5WuvD6DV8E0czL5jRtuHArtqZiZHIu8by/uMTJQ
	iMACWlwFmdCb1Um6UKJJ1f09euCoSdYgc2o9qdrlMWGSVJHWgC4j72EwiMFQEbj5teBsq7jLH9y
	7MJ6ccdSG/lD3pBp5wZRmgo92tvA2Pbt0gqagCcxvW1l3byM5MA2B3KfdkxaPEgfJR6FzYLU4E9
	XP9+iIyrq0OXogozNY8UFXoA6C6MhBEXGRalKM92/1vH4R3Knh+kGLqKsb8L4iOEhddeJUEuGz+
	K9/YgsCkUu52Ucfp1ijCTGYLrYoM1sEYfk9OVeZbzgXupsEknVL/rrS4u9xcVgLHH+0Q+h9IPyE
	ogBplR8ENLTzSI
X-Received: by 2002:a17:902:e80b:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f548b62363mr26953755ad.18.1797533435108;
        Thu, 17 Dec 2026 10:50:35 -0800 (PST)
X-Received: by 2002:a17:902:e80b:b0:2d9:216a:cdd3 with SMTP id d9443c01a7336-2f548b62363mr26953595ad.18.1797533434665;
        Thu, 17 Dec 2026 10:50:34 -0800 (PST)
Received: from hu-diproy-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm83683545ad.7.2026.12.17.10.50.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:50:34 -0800 (PST)
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
To: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, vikash.garodia@oss.qualcomm.com,
        abelvesa@kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video encoder
Date: Fri, 18 Dec 2026 00:16:23 +0530
Message-ID: <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b242efc cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=XTR4Y7c5WuGyXsA2Id4A:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: swEZ_vsNmdLhXy-A8i3n6J6x1udEaAb3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX+b2X1NrFwCw4
 GDVW/R0Gv17BtcC593vXPJIUwa4DYDzg77RDI4nJ5gBJtS5MfXFRX2lWTymX+D3KxSTeNyVVfrj
 nkSGKjDbFU69JgRUWGvg5FwvZ6DiOic=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NCBTYWx0ZWRfX5vWNYpiLM2Nb
 +TBw9YgreOBuo0gU1JSINJ/NGBDytrArkzC1LGb+kc5TudX8pjkpznyLDgO59/HYL1tLbf3RVYS
 wseO/aLnnaLT7KFpKtNohFCIg+1OE+T46kGqdD6PmjUwAhuCjOqtWnWt3Pzz12/qyYsI9bRzwvB
 ++aBuY/tfCUKLOjhHrAsrPwzijnfh9dA+uuom3HYoQRWPe5rm6DXyWMYpdMSh9hs2aM9AgusN5F
 xqdRWPn3qNHiAmX6RcDkpKhSWwj70HTLsTevDewrgymeWpoTPdAlkj1zRNY8rOrNcJQpZW97F+F
 OXeEdnSRGw1tdmG9J2+Y3qc5WqxRHkkFzxo16jOkRm3LZvqgZBYGMnLIMwrfgcOBpRoXsptC3ma
 3kNR2e+zeARqtP70pBh79hVaen0cV94SZEz6H4sYiqGyTRAqsG43sdK6pMgRe6HNZG9uTsK+PmO
 Tb4zk7T5L2XJmVossUw==
X-Proofpoint-GUID: swEZ_vsNmdLhXy-A8i3n6J6x1udEaAb3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170074

Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.

Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index 58158b51fe29..7f15774f05c8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
 	};
 };
 
+&av1e {
+	firmware-name = "qcom/vpu/qcav1e8480.mbn";
+
+	status = "okay";
+};
+
 &i2c9 {
 	clock-frequency = <400000>;
 
-- 
2.43.0

