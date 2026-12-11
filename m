Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986470;
	b=JD4Lnl8LKY2mPteh7asOfs7ckMJysOFqQHhNmgDHMjYT/ZPoU3dwZULYPb4us1g3Hahj
	 6rHHEHWACpf3mYojab3JZe0IH9VYf1si06yenJbUioWvhHA7jrAbrp4upQZE1C7shcMZe
	 5Ys5isn7WENyQR/PpmyPtJVSSoqHAOZuHWmKhR+je8fUjUiFiqijns47xtKkF4WtpmFOx
	 zmsUAKw2jq8EPwbpelbUGHY+jjmK1Gj7nAeonyEc29DDYC+DRqEhyu3SZiB8M/zYiQruf
	 mc0oYuTp2vXBwq87LW3cx+MHjOeZIrFgX7UYsNysa3zWdOmso80o/oisuf/mGclcseQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
	b=sn0DDmJB7DeOkg8ilYzI8CswoA3lktU4eRduvSZBvj7jETxQGuxTYrmTsN981kvpTtyC
	 GgEjJdyfDy41UBu9A0tgilqbyjwt3nxww3YNyc9QlfA4QVeMgZUREYDSogotwfN61LHnk
	 uZ5cpGvUMNh9FFKcd7GkC5WCTABjeDqmuTc90dVv8ATYGhGvInWa6QU44Q+4GIIAAnzmr
	 Oo7Z5Hw4kr5QzAJqpXj76ipC0peFJXXq38XnD6yY6cEV4An6QuOy5xCYkl7skFmVpdDBQ
	 YhlzPknzMSGlVPNOkxx9Zk0ccs/+aE6ZIqgpJfngzwb3DAn7/StmZ/Qk0YEV5HUnYVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XblhKLnR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRFcwnJh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD9C606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CD9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XblhKLnR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XRFcwnJh
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVWm3513026
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=; b=XblhKLnR5F6J36g4
	yD/17u1ptuNOivGfpbCAALiLVbRpRPoroDXmTLKwjiWAQg+/Hop5Voh/Vixna/Bw
	8YWuUhCLhK1OrHClcNqhltiU7k45Z9kGpw6IbXnNHtphljRtmXUY0Y1sNr/w+hC5
	ppFQULbakayvwzNqU8fY+jl8DA99QlQMBqzvgXYL5nMEl/utyNFltrbi/db9dWir
	J7DuARLRnFYWSx8vYERnLqhxLgH5P14IXujHyXRsxElY33ffEBmzZu/ImdJVa3sQ
	lfbxnZHJUocyIE9DikFrCrNgH9Ih5jHzS0EY2dHAlCJGN1ZKYCz6RA0av3LiSGXa
	jp1zIw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdaxw0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:54:28 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b45655b428so930152a91.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986468; x=1797591268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
        b=XRFcwnJhI8keP6oCqBfGCqqq2Fed7N2EkjyJ+18lzoZdvlouNR8cBy22wTiKx6NeRS
         pfauGQWUbVX1xfvc3RjGKu68mAI5RXXxJYeRZkCtxms7rMPQmtOf2cXN4pGcI5UKih9n
         3hos5B4o69474l7v9+rOyhp0sPRBwdbUYrzRAscenu7c9gPwEIWEDO3tz4CCAD3UUkLP
         Pd1Y6wl5ltJ/lP3snn3RjAZ32p7EuIsgf4JDCzYnU0BLRmELV7GoDPUJ/4m+RXjBlBP+
         mEHBuGF0mZOf5Yv+sa0/Ed0aECMRxGV43ZR420x0GzMNc4F4b4cJClYY+x7khEcjkq5s
         3S/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986468; x=1797591268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
        b=HDdfc/rtnLFBleowfRvaERIjSg1Le6WaOxyZkP5vp34JpX7pvWYwW/71CEC45agqp/
         0Mf6gx29T4oEI/ksd6i8CBbn71sCP0Yzjh+BwZPovroeXWUo3775V7E2rYCVK6ZI0BMA
         /2kQPtu7i9ZLGHcrzXDXydBKxxMPcQtuWhwP972bgQUCibqvtz3Yrq6vzq4WwNh/YbWT
         D5qlVuaD1BYeQEdeyxfNcb0A8gVAX+jSWj1zPsEKYV295Hwcl4AmyQZm+YIMeZmsOmd5
         Jm39ImxJR+TBv8pZpjFap6gTLth7jzsi8VTu47D7vwkAuhy3pCTt0RYosvhCCxBP2Ucz
         fufw==
X-Forwarded-Encrypted: i=1; AL+hErHeo7bEtLoL9024HaLQNhXw+kxLk9AHf0++zAvhEuqFanz6ZqdyHMJRu14RjAgAGlcOgSZYm3KqGfj8PNYf@vger.kernel.org
X-Gm-Message-State: AB4q+uG6IKjzBv8gygIznooi+UK8iwOD+7QpNqK4xxA28ykziVlLHuYg
	TfplZ8c/qM2cgNJI/wn70b06gUW1akhXN04XauqDCVWTmtV8mn91qDk1a3/VSxCwtLCvfSyplw9
	ja+1Vyiupt5NlS+5F3WwZMPCdwT9ZmOM/vqtdBYAjiV1wW8FlGpCN8sxvbDZd6QJnuCs+
X-Gm-Gg: AZFdTZeOypjIrueyBmT/7yKYG+RKz80xpwkcVltY4cZPI78jnSYL+Clp6Nx4FRs/yUz
	IlkDI2//TK0EWi6XM7DTf0Bbln9o4k2LaL3P2Wg3JLXqr/nttypYqMNIHAd5iiTYzFSfOVFqFMQ
	WqVAKSkD4hiiaXKuHtUkVW5P1M9FNswMNSLsp0I66Hk/nqONXNqDiM0vIKpSn9XXxwKziXJtmKK
	XIcki4DbHyfMThOWcO4qpdIRpOF4OGc4SQr6fZ6XZwDON4+NksrZiz12eQ9UUv4+xZa5Fk770X1
	d+EaN9h7dDjwnwH4MbUCi+zkC3rNnAkEWwB1hYTXqFDNEGkSWUDBj5GN2ZRjDVxgjgT3zfyWRDR
	UmQkYDCjcg3mH5QlIQsZz8Okah11N9mDI226yDftbwr8Wq1qAn+eWHXE2D8Vgo/PyDFfOeeafLl
	s=
X-Received: by 2002:a17:90b:4d0a:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b8ba8281f0mr1773796a91.44.1796986467634;
        Fri, 11 Dec 2026 02:54:27 -0800 (PST)
X-Received: by 2002:a17:90b:4d0a:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b8ba8281f0mr1773754a91.44.1796986467151;
        Fri, 11 Dec 2026 02:54:27 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:26 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:47 +0530
Subject: [PATCH v5 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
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
Message-Id: <20261211-nord-drv-dt-v5-3-e33a86730caa@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1032;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=eO/TJnZ2SIk/YJneXgxGAEfprr0DLuOEP6u+lHuvGFU=;
 b=OlX3DaQkR7kRGIUmvsO4COe8A6tjCgLpPxs+nbJqvU2NFBwbe70NiR3pwBlOcfW0jLiUxVhJy
 smy2jqy2JjjC3mVwX8+xEAlhHmcti6SQL6oUj3LqIoiehmpipnJFUFl
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: y5lGg8Mpdf60HJaWrSZYEUk90lTqK89Q
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd664 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: y5lGg8Mpdf60HJaWrSZYEUk90lTqK89Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX+MKDpHL2OY3D
 8MRlu4ibNENtf9J+3WLdohSpnIdLUXd4dWeWiorHjLvk1dl73//RtboAdKp3cWmLHPEqBYu+ldU
 S0Tfr3oY6V1Hx/nOAacodkkpKCZrb/6R76a+2rBZW5TAnkySdqvjC6Jjg5ji9hGigv8+9a5HfNx
 5s1jD/ricYsw7OCZWJZ/ioIKUhFBRIXpRXcnHJpJUhrisFQGhCr7ZkABebD72HsZ5sJdTu7zY0L
 h3BC4o7IjWnwyFEASIryctnLxc3FL0RpSTeMNk34oPwq1axXFwhBL9p6dBSeXOlMLTiCqmddoi3
 w+5GoWTfO8VDmGXw6DRFvsUoR/Fozskz+0BEz1ohPq75xrNo+vd0tFivTnP2l9EKE2udZq8/FpI
 c1Yyx/7IdYG+/5yzWLBYgV8NAjIICtH1+lxxrRXLY4b24QXOAAAjYwsPlhJ85sPc60UC0IZBrN9
 uOpWVwZ7RDLc2qdQaWw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX5N5C7aJoBWCY
 TatUwr44FRXvhiWY1k1VI9/efbU3qmP5igCWFA7opeLa8sqJfnBZMW6LYPQsboF2xiWrOJyLZD3
 ZYfgsftEV2E2g3gKG5MhXsNH3M18o10=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INF_5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index aa0cf0ec5b93..430fa02d18a7 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1

