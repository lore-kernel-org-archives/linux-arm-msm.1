Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986462;
	b=B+Wqk+ysbrxNfRQRl66f52ZHID2qNlMY9yz+NC8jpURKuDfqWYT5N9HZiGqlsjU8uVXn
	 VgTgwKaPHumUnSw0Pw/8wNqpcUFG1DzSZmu8x/mK4xL8L0ilJ+zyRqb/O9NO2Ut+lIh0L
	 YjYjvONc3IXsYJ7UCXv7uZdN07keUEKxZwBj1EAhWK/S+XN9ATrbBoR4iZ2Nh3tpsKsGr
	 QgYAhOTW1le9TULPa3i6EqJM1yhV/KWgFI3+lnBi+kgkeyLZmSzGayxRHZgh9Jn8h2tBV
	 jXsXMVLMq84rVuyNdUPQo1cJnDzxwaKV8Ygerx14B2fkOsB3+y3otDKbM9SHpNLagEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
	b=EAg/sGX2fNUlPQEiI7vPLxz3NaDDW8WOCJpYLll6OHRdVnmjglmWX6D29w2IXxrX3nek
	 CWRDpE9/ADpn61Iipg3gBwAyuCrtUj9RpVVmVw6gpALE6sDfTTi/AddOP/olezrkf1OBP
	 LRIzuWnab1GZhpf610H0/MWX6VXm9aod9SfUe2bT2aj1l0aavlLKeybM6BQiJNPmAHGIV
	 qjcWlPG2YTEuCiqehLYdnLekZowieEd6dIPtMyutYpxqfl/lxprZxhdewv18rFxwHICe9
	 sCiomu7fni1dt7wF0Y3i3q7US2pYOyG3xZmrrpcsnH+n7w+Sr2x63LAp4BwvnRh99fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvBUZDR6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G+wyULMq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 845B2606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 845B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvBUZDR6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G+wyULMq
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVWi3513026
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=; b=lvBUZDR6BsABdDcz
	J1SyYvX/PLvzVltTbMWPdQ9HX12Ksb5deQjC+f7iKi1vm+7k8ERKxycDlM8yZEws
	6hyssXkJjf0nuRhg2Ss5uVRYTyemhaJI0UlAfknp3w9ZMfaPbMJ78qxiMXamT8tQ
	nO1kzKsQDtB6BSjMdMZiwyreFn8R02Dnm0Ye1uDWVtEgFYDEFhTq+HkKRAhoCen0
	kv7pdeM0Sm7Wab1sFkNVQREdLB7u/h7anIW5pQWYBpaeSvqUz8P91zp9KZ1GUYDV
	3Jqq2kGBv+KqtiSsz9+WH9LlAXnbo/XqgVcDzvt1QiF/WVdMiU56DAQAi+UHCYdB
	D0Y2Fg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdaxva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so930064a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986459; x=1797591259; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
        b=G+wyULMqcdQvjkxVjnAZkxdV1fHUMqeqdncnxyTexf8QPK0p3Zuq4lI0pgVJEAD+rV
         TLRpk9PGyXxRSg0inG/LBfU+ZokgQmbeIEosC65gvQy16oixNr30o8O0xYg1YZ91Nx8/
         Cprmis1b+j50iPuo28NAPs3eP8/Ra7fJ69sjqEY90l3HTCqsItFbE5dKrxYwrmXktOi4
         FidNebsw2dAOSm2bq2HbPhTPc9oZhkANlSS7Ue/fJu/n4MCwkYFwGvzTjAampuh6UpQG
         p5r4uN2GzLeSzYMTcClZoxct06vkx6a4EAhYc41rGOpGfcpf6m5bcVxHzNvO9dPsGACg
         e1SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986459; x=1797591259;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
        b=Gdgj4ec+XzQe7ixNyPQfjs2/J7fmdpwOysv4hpQixu34fWUtvbevLYVkruWnyYl6Gf
         zCLxko2IOSDbX3NTtfiXTGQlwUewP+gNBHlfayL5FckhNSo3zkOqs2CFz6f46o/wgOq3
         9HHQkVLOmkuSfypagHxe+TyQxrwi1zqVNqW69KzlDp6v7gLTgcNvftTO6ZeqQKQUFhEj
         n8DMC69tlvpmcP1/hLKoI4IKgm0Pv+VJCnQPDnjhqjl76W3TkGTYo0SrAKPTskBkMSba
         8bkKStC5L3hMEyUYgGIxSPY1v6yaLwzzCarOHn6XE0E7Ay/twHiNrp9uogneTGODQgYC
         ZDxg==
X-Forwarded-Encrypted: i=1; AL+hErHfod4y6R3t6eIZ8PoHTiIZdWZH/CwEBSMSfjKsBJhyDGY4pRu78husVXa4RP1h+tuau7anpeP1NRQM1wqL@vger.kernel.org
X-Gm-Message-State: AB4q+uGDWKTSS5K7Nz9WKc4SlyERYd4Y2K0UPvVDKcblBZSlVqmpkIxV
	DekfcAYyo32mOy0HCTNmrtt14o8AeGcsZSQToHrpMhz9C5OP7gNp/BU15/BxzpGzriWIeeSzJN4
	bpTKnk0W45RkqMkf9RrEWJYKoQphM+rPKwPdwyF/o04uzVxNnGEezYW8WD8gdjXsAo/PR
X-Gm-Gg: AZFdTZdQ8brN9bnfQ2qxSouBzTNv9fBPdMusciAAvRFVjSg9W9CvAbIs/RBvDef+Fm0
	sIzT6hrpZLwDJMp+rOAT67q/O0RS8Y29N+5BalbGmp3SkGY/YsbEvVYlHJG9xUK7vwppugoZNHm
	JylBKesE2SWbQeN8IjTj3H5OxzJE+XwCAJa2mtfoV6MhcMsv/aQb9QUvgv/6P2e70H9F9JAaYqK
	CkdO583OP1XzgnoOqvIVds7saMEqbDzXQuWX8M6zdA+ho1xypAGz2YXfo8YVj0ouzuLBD9WJSjS
	fTayDUuoMEescZlORR2T5k0cOCrX5I5/01zEgmyeRr0oyqjMc8g4R9/tcJz3I+Prx65GaFZEe2U
	lq5CA+d4rNvEpPP8ZpR68B7T7NJJr1hzLyeI0AdCRjZjnpwmAj/enQombSpohU8RYa3HfFuEEyn
	4=
X-Received: by 2002:a17:90a:e7c2:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b8ba856d17mr2094647a91.49.1796986459482;
        Fri, 11 Dec 2026 02:54:19 -0800 (PST)
X-Received: by 2002:a17:90a:e7c2:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b8ba856d17mr2094614a91.49.1796986459035;
        Fri, 11 Dec 2026 02:54:19 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:18 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:46 +0530
Subject: [PATCH v5 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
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
Message-Id: <20261211-nord-drv-dt-v5-2-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=rP3NUFIqjFeO+Gf4WIzn9Gx0TXF3uLkB3pDS6a52/FY=;
 b=/Pz18z1Ea+nXMf2jrW3Wp5hKTP7yrTQLci6kgcPzmYpIm8Wa+t3c5Rfgcg1gZ2lJZiw+8NXyh
 sOeU2EZ8DVSDyAOmx4vzJisCOmjdbw/AlIZTGm4GMUrA0fRisThwNH+
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: S3hy9SVnl8MIbT4A113ze1DXfWS6RUd7
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd65c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: S3hy9SVnl8MIbT4A113ze1DXfWS6RUd7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXwX+aGlQUPJsh
 KBSLOlp2mnR5MKkjK7FkV1xG5yHyE5BnnI6EuVhUZ5ok6PcyZuuYokYTWpFDPnMXeCbH8I73wLZ
 pcsE1cDrgN5eLe+l6Q1RGfhIwSw6gLTvuUR6BA7HH4tmZxE8V0TF0iZBKY8LLnLekKByhUeqe0c
 rQOBqgDZEB1jZyGh8il4XIQnND6yUhdqd8b3k8RfQYHIBdpTUOkaRT3fjt7367z+68nn0ivs/DL
 pblUr14WdZvaDaDISHJLuUMJg99ksltDRif8H7LEbQF9vs4OqTbxpdhjY2QPY4IpiZRcEk7k1AL
 zLXf3n0zUR7PYoedXNSBIb5RqPGq6HGCDDxOyw0zFTPC7MS1hLge0L+tKylHV/oFbUPO/rRX4bD
 T8pAdb//b7VrQ13VWw2Vn3CQ/aQftM48TBXr0fOsWzHcUBjUD/A6Myo8DLwU8hO/Nvw6SJrJTFn
 EzMVffOCDYVuCOtZsqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX+AyT9sa3sZgV
 v7K8Z8imQkegDnDnLxGW6YoIXe7u6Cgso9i78Fto4o1gVAKXrQ7DjyDc/biJ5s86jRiGiWorkgd
 OCe2AVP1o16yOXp7ryvJ/SyTggYuNQ8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 094a6383bb77..703971a506be 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1

