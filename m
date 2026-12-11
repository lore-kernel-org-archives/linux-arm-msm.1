Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962359;
	b=5mQKyOYuDI+dDqTlUJ1dMRco0oq89Jm/Y+dJoX/fhYAL5N6A0vwzZXaQqasgjw7HkD14
	 244kZb2hGWSSXFMeDLXrfc00yCW8UXrdHurxtBFEzaPdW9FriWZW524nn/QzAHxpLqjJv
	 2WGA6tPtcxQa3kGAUsGmb+08AHJCygyn8ydqYtvvv2XJw72LjWlU1BSzfBAp/rksDqeib
	 4GEEZawWYzh3FzxM8MwrOGZyihoTMGQ8uvtDOoP25W9t2ULCwPH19Kyt6szEz7Ad+9f+t
	 czzd/Yvmt68/2Og10V4OoR0VoRVuIhM5OvG56edsDdYspSGzn2F3lS/ib3TTG0HAW+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
	b=q08P80SoJ1PlVYuMe12Lx8vO328LXymOa09SXajuEMUsLo7ixlJDWOLVAKSrDZnbULlU
	 7pWN8pMe1s3p4ESj1+cetcl8yMDOLUaettNztcNEWwvZPSUnH/pOm/WM4YFQeoxIh4XHn
	 M9HTwvWSb+YJJzbHbmBfETfEL2LwC/ka3+vTMCsZSHH12Qo/YXGRktn0GovTL3A0128gv
	 paS3Op7q1OmyLIwgThfI8IZY1rcFHEiKdsl2p30fMtc3HCqDzI9weyrP1CXxDWWVWLOfj
	 lFbas8N0I6mCh3WjlJc0HSwRt5gRKId/hC1AjXcbN30Xbg2yqIpVqYnH6PIVlmT5V3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H6LH/WPU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKn9FTog;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A76606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A76606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H6LH/WPU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EKn9FTog
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB2wl5b2164247
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:12:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=k6VnyTbD/yi
	L2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=; b=H6LH/WPUCi1Nn/LzanTDK7d5oB/
	i/Xo/+V5wqRFO0MKUvW+k/WzVepxfoZbytbhC9FVOyMf04kkU6LjUI+CwQ2utUJR
	E8/UOu7/8322av4J/H7QNRaUQ/gYG6ql0EolJYGatx6r74SS972LfhvMnKlwl/uD
	NFEn8OGVwVvbFKHs6v33TcpVWwPXtSI17cjH0zu/SRowyMivaUB9ZI4PemMACz5l
	x+IlUYFr8U255MIr+myoehOOeNZNrddNaNge4og2tC8OIqbaujp2NkcAyp3A15Or
	GQvuHmmAfqOlMTEuQY6mEHORg8CrRVqFtmyP+zMCtPb3wqvg6Fsa3S0G3qg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw18yc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:12:37 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so679368eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 20:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796962357; x=1797567157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=EKn9FTogLDvngKBEGnqmArIhd5agoaSkqRNjY8hDGRyuZq9q/xpei24TMaPwNe8Iw7
         +kZwlS1VHYt+oHDoElGlSAFboks8fTArj0yG0EcuU0j9hbnntc9pypzwoHR5qtIak9to
         n9J5ZE5kJxUvzy6EX3q8nS7vgzh9zCyxxf/yIG1uSUHuY8XaZO4uRhe3T4eV1vzJnU/8
         b3KNU88GQ2C3AZ1gLHQy6dumNAJNnxCAFzxJh4K+321EVCm2f9vL+6jY+c5lojgwywcx
         yDAe4+7pXLQsHUC9LIBPTrTPVtYiXrR0Spenp+CNBW7Fey4lGGyEhy1rynKHCzH7869Z
         IUCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962357; x=1797567157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k6VnyTbD/yiL2DBD+kHRnuIQXNKeJxunFe6GOLec2MU=;
        b=23K4BS9ZwY589EwobIhI3Yq4dZQvA2D3xSKa5h98OScbKs/pzF9u3Q3wQlA3isyNTE
         ZmiIwEWrJ2WGhesaOwyfSUt8GTWgpAScvGzX5Oi8X46sm54d0OnwGwAWHU7u5cpOkQrr
         z88wA3Iq+qU8lQmDhGO4zbtC8vEoS0sDmmsEMnXBJiYt+oMYOwLCbNazqVYyBh13m6L4
         w5hQToSbHCL6tcQ0HD7ji9eJzQRz+kTPM9A//Avep/AN/15hGmxHa1f9SXaIMItCb4zP
         rchgtznAF1q+VHAuyYb7MdxdTpKFEi64hHCzEUfVjIReKy9mG+1GmJtcDKU2SPjLrBac
         w52g==
X-Forwarded-Encrypted: i=1; AL+hErGHNlk9Vmhj/vj3VD6kpl+JgD1VawPkURT5llI1Uk+pnYULFUyLD+umqRbQY0M+WwIlgPfNs+oiUlGEWbEp@vger.kernel.org
X-Gm-Message-State: APuU4Z+dLn5KagAFwZ9K1oKu3d7h/JV2i80l+pPhPxYBplLvacxcizn1
	AY3NVIlAdQCYRaitI/ElLwbE34dKF6iVu2095LlZzex/dncOhkXAVx+zEND5y8E8SclMjneJwNf
	hyhdrx785CKpXapJ6OfMNyoYAMstE3n3y6y/RnInBVoWcF+vBdXeF7nhxd2pPZPOu3tuK
X-Gm-Gg: AZFdTZcCLr2MUKlhbp44AokGwaFBSMXM9gUE68aIoBDY1qQSIrsGzVgBtBdiGS45yo5
	xFDQT3g2z+gs/cwhOVYVzC+8vJlrecj1+7jQSxmKkIuNwc2Oltg0hH1zZFdMfnwVMr+8mTRhVLO
	dWgzQhYuIqt9NprQalH27Q/ZL1joHY9soyVigiRAjno/LmFp4uJoDtCKthRfRp8kcYmWjJTeI/f
	UjgwekbWwXfFslNEN3WpVGKNOcMfc/0ix61AISGO1SvSsZW072GEFW+SHhK19UFGQSQ8X3HWmDL
	3cRgu4CbKBO/dZHrjlVslr8xU/XVHXCaBKQ4hs/EbrtOv0/OGCLa6IjvMbioZcoxHKb1iu4dcRj
	YVhCdTq8EeTLvJb6Ems+ZTIAvWjHyky9j1wqE0qVM5bqX8jcT4qyYxsZ08fQp+yu7Q0hh03FGJM
	19HMVclxudIEY4LXNTQy10TsMQtZec/vEuIOGlSTfSbuI=
X-Received: by 2002:a05:7023:c9c3:10b0:156:6676:d0e2 with SMTP id a92af1059eb24-1b614dadcb4mr1275020c88.10.1796962356444;
        Thu, 10 Dec 2026 20:12:36 -0800 (PST)
X-Received: by 2002:a05:7023:c9c3:10b0:156:6676:d0e2 with SMTP id a92af1059eb24-1b614dadcb4mr1274995c88.10.1796962355849;
        Thu, 10 Dec 2026 20:12:35 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c54848sm1273485c88.15.2026.12.10.20.12.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:12:35 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v7 1/2] dt-bindings: arm: qcom,coresight-ctcu: add Nord
Date: Fri, 11 Dec 2026 12:12:01 +0800
Message-ID: <20261211041204.948381-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
References: <20261211041204.948381-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfX58FLs2O68Fgu
 qPB/RO2pVLup8vo2H4vHxauIE/U1Jf56m9FTGOkKN3IbuvGWbVLub/iSgYjTrj2yKgwfnABbM4Q
 ltvhm7xf+leIjkLhBst06M+A20nYIt5paldTwiOB+qO1UtMCkKeqpNCbYOGQfj3KUhd73t/R0Z/
 eSryeKxGY8X2h4zWg213gNjPkWY0duAdUE2eNBQVX692gAW62Ey45kX04vvb25R6FptAwT+eDAK
 PC94bQZ8KmPHlOEWDlr8BUJ/DPRdQjCcVtOmnQ/9xXPHO8DNkuPSgwJPcE81NklqWbZ0oOq3cX8
 fS2jIp8WRXM0qSINKwTSb+nMoVAaqq8V4gc6H3AvqB4r8HUsUalbmsdF7rdOyAOCbwJI9Vb20zs
 1Xy8GyDLaiATXjfskjdTUeQ2aXvEGcohY1CBs3kwysSriih1asH/Dah99/n4lOAMgUYL9ilkUV3
 aobgvtga4ZWlIdnaEOg==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1b7835 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=Pbp3yVwj6iIoPtAh08QA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: wwrnlRy9-5x2EXVa2quvgJbOjbTd6LV0
X-Proofpoint-GUID: wwrnlRy9-5x2EXVa2quvgJbOjbTd6LV0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAxNiBTYWx0ZWRfXxP9O9nmqxnVr
 pgK2Rb5ralgymfdZvAdde1AboZIvOChYKUjMw+zS8YlzwWWleWlamvq4or7LMS19ydDW5aiNYBS
 3G4f4RJ8Pdevy2MkNiPNm0/j0OEkmng=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110016

From: Jie Gan <jie.gan@oss.qualcomm.com>

The CTCU device for nord shares the same configurations as SA8775p. Add
a fallback to enable the CTCU for nord to utilize the compatible of the
SA8775p.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..1d5bf79f4984 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -31,6 +31,7 @@ properties:
           - enum:
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
+              - qcom,nord-ctcu
               - qcom,qcs8300-ctcu
               - qcom,shikra-ctcu
               - qcom,sm8750-ctcu
-- 
2.43.0

