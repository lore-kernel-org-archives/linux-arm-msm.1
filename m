Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621807;
	b=z17BS5ON3qzFdAoqfrABrdgI6iz8J0Zoz6PxRoIPPL1j0dbL4nN33c8k+/6rj6ObWaRo
	 1FlSkO28nsUx3PH72ohkMNn2+uk1y93cwNFRN7EbdIxLM0NiDDgb3eFdMdB4QKGlqPyRL
	 qqvtqvtzVVjqG1BnbY/maWmjWgr1tBdsjvpNpnLR+UbOsvlTR9UpWdI+RTXVi429+5ULx
	 nN7vgD4VcMDGiiRsE0DdBz+zZQtfjKo/WqKYM8sYPD5IE9f/ogxSYZH+wVvmBB5a8bsh3
	 ZPX8g2a1/NlhR7TNk8gThzob5YK0wMFp2tEg+o8A5zzyWarDF1RR+Qjcxm5IX1oYgEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621807;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=n2asrn7Uo01t2xWJ8p+QteAWRJRyYfrGvTxfl5PIzcx+fBq++XsuhNdwFoBZsUfFnoZo
	 pVzosuLUWG5VA2hvYP34ltb5f3CTssfUP+9KudMfRkKUqLVOT2dpjpBJsi12p28ZLyRPJ
	 I4OCJHp/fGcM5zyKSWKQk5vrZpDL5q5KHcKho3mk8cqKZJ4nwo36ja6VwyIBxuqM1hrG8
	 oYlsX2rqzbCOtKln8Cid1Rxg5GsSuGtWyl5lXx3WP8rY7+MJoWUvMd9hL11Mfj8mxl4Ao
	 N3j7WIdZc7r6njfEErCBF26gZsJJmkbeCua/Jx64vvNSz6yHP+UCkf6IvlJmvfEaxTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Juhxnlrz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjbxpP9K;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E0D8606A68C
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E0D8606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Juhxnlrz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LjbxpP9K
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6ajj63308051
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=JuhxnlrzGu0VCidx
	ZbxhmzF7CaF+ksP5Pv2kOKjXjVUFjVOD2lkeaGXEQ1XWL9O7tbu9F2vDaNU1Glbe
	gq48OwCVBTD9OjXzi7S8FtgqZJT0tA4IaQEV9I0K9PHDgL8hM9AGULaObi8TTVht
	L5YH8Rp2uoU1EXKwmFW+mOT9viudGLDZb6g4E/txzrsMLC6LLfDmJZHvsuRgDYXo
	yFbtjAtUxoWqdescKNrLMFqHPM7Id/e8fmniShnqA1skvHKhf2PYi5jy8TKmwoRC
	uZoYZE9ryq7drAsjrbGwlpq/2urKmqxzKW1r7oJgU8FhagbVCqYtFsmcYNv3B97D
	amZgmw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevt61x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 09:10:05 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f775b08b46so52553125ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 01:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621805; x=1799226605; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=LjbxpP9K9mTuWhYLsEDfyGKdHcLOQRVZaeAagn5Qt6VAP6pOxVSzaxxL6hIFZZERYK
         JME8klzmyqKpvGc3f2ttWNDYWzc7LzWlNnIaUk/QTWSP/RTLkz68m4q6HQrO+LBi1enE
         GKp4PeLg8KmBngAYbryUr1YTkzjF5UgDvuhtTHKK4JrkTsGC3YX8aWPoNmsZ4svIJw5r
         PvUhCZ8tQwLacoP/Iojc+csszQdOts9a0kNLpfgpeze5lAxgS+ZVBh+LaHlmRCnPX1+T
         0ApISI+R/EcdB72SPEDmv+mzv/gm4KZC2av4u9QNXEesSjR3RfmbI4VhA0Biso554A0v
         iBqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621805; x=1799226605;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=eb4DPSBzT107LKd2yVCDRTw1zVZz5ozgcRoG8lamDMRvjnhA9p16Cebw74vb3s59nq
         LgvvsrGVQnBUfffWqbFQDJkSSf7xBZITaH3FEEdGB5VxaH/63ltioxDCC7iPfQwl2/pK
         1zaOPrSVWUQ/KZt5GgPRAOakpBXJc4smZG347dS/NmL+qDJDMFA1EaSIRc+0uNe76n2r
         94eh3b7czsXyiX2XxF7OEIkSgOMUP4EevVZPWtwYRosRrvZ4boTEINLTLONqPzvUp9hu
         hVDwdwffr68WCkgRf0sJzP5C7UEZ7Mh6XxFACb5XoyuhiNgYaJL9StfT58OtTaHesqHn
         QiYg==
X-Forwarded-Encrypted: i=1; AL+hErEaDkJhI0HFVTaktEKvEsMb77gU2BxIa6sM/lZUqtahyJUiq5AjLLDl4xv5aUFBkGiIDdOzr+5JA3bGT1pO@vger.kernel.org
X-Gm-Message-State: AB4q+uHzpOuvSOyZE5RD8WnSi4O3Rekbhrmmf8TVQjqNlzsEWUNLqgdV
	i/VC2HG+pw70w5dKLXaHKGgpgtAkDWUzP3/PWW9NjdxcCC/ii020OmvqvUnElq9j22fS3jZGeKy
	xEjR7t3N7oRByqYTAV/MAU7dEz4e7bQdrVxktE4csR1KUgNcGtd7IMjTc+DvCTTVENo88
X-Gm-Gg: AZFdTZcQ37rfSQx5PsZi8zRWM5rdKOkNfnjyqMZDW2Wueo4cX1kLAJuD6LIG2Pgdgcb
	chw7avrx3HB8iB1hlaE737STKI71G+j0vbaU0Rf+Ci2J7Ez97cX74a5ABw6amzxgO6rHk/tzdMW
	bcrXUK1lCCqxGCdW0Gt+Zb62W0sWZLG3UItHxMS6NDZWNKgUKHVd9tIp5PBalb96qm70tiZ2znE
	lrBqCxVwgpn4UBOms3nIJ9beTyYd+h2Shf3R7sUJQgNugCPm3eWSHEhrJ0zlPqrNBxg3zKl8IPq
	GiCld1GylyPKjri7eX3OeYejeLglRIn3zre02kwfIFrLWl4UvZuu2+FtgrvKQdQLVtv6ucQUEE8
	le3roCSwXRuqyi+uIhDokKonPPBSfy/BcZxnQx7jz7gha7cfcxf+I5nMF6KazEPWnqSDsy5Wgc2
	9+x/T/I0sAn+vfrA==
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr244088465ad.39.1798621805168;
        Wed, 30 Dec 2026 01:10:05 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f7:66f9:c653 with SMTP id d9443c01a7336-2f7722ea32emr244088255ad.39.1798621804689;
        Wed, 30 Dec 2026 01:10:04 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:04 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:43 +0530
Subject: [PATCH v11 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261230-pm8010_i2c_support-v11-1-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=YrJIBA8QotytY7Bv6n4TLdHazjzaIyAGelHpUyeDH/vjvpX7KUdm+37xetEcv6K5THnZgqebv
 CHKYjYWjRvPAfHAjnM9rJziSf73lelZfXjofG1IYeufUA4N/c6BU7+N
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX47iXImy0wVoE
 x9cinWIoi5dHzhls/SEOsnMDYSMe3nAAsJ0aA33+QyqXe1ZfMtSWVot0L9TJgY8B77j3psI4K9L
 9LJ3oPpUDrjnScGe9zslK0x788kfQ0g=
X-Proofpoint-ORIG-GUID: 4lihO1xeBOMiA1U80v2s7rK_eTPn4yQe
X-Proofpoint-GUID: 4lihO1xeBOMiA1U80v2s7rK_eTPn4yQe
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34ca6d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX+HMd80OKXnkl
 j3tMlbN2BidBc6x90vHbQVl/Mnl3ckdmwbH3qymHTVEslkR7zDsw/YH5aOVwVnLU3A2JoqpPsB2
 gK7yALaKOa8RKV/aOoz73ToSzAPqqrKXGA0tcBkdxqFPFZu9vS+w+DGs0g/0za1c5uYvgfTuDDn
 vR/YJ/rfv4FXqTYrlE7DanYdcPzEzvKWAqp/1lAb7/gPlzq5XIXmjveiR8QQ50pBIbTUo0VXoR5
 lFyFWhYsFyUE5Qv6Xm2AtkD2LyYpEWzfZLVbbzfTdc9ZJuOo6yF8CXbvqaLJ5RtpN4//KfnUcbI
 3j/Zf3RxCMmfHnd6fZKjqec2pTM/vhCPKUUiHl4rO9VzxOVTJKXMteddHM1Lrk8Kdsg9C3MDLQ5
 j6Q1boqGKsoRbiDXsJJap1XH5zFDmJrdbsogC3IM+oZkAlHOhURGdNZCAydB+WDvdYWH62M+Jwd
 RpwjqJtRGOZWXTQEi/g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

