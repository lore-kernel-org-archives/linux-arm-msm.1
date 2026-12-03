Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294261;
	b=I5KSb5arRiPv2IYTEns3aVZPe4W+bHHjXvkipxN4pVKf6JIOl3gIfEFupaoITbX6udBt
	 eZDLEPaYchzlU/savR5fU6Q8raOzXakEinB/80w2GZ7KOizbeSm5bEDjX3VFQn+WC+Zlp
	 5cFD2ubSjaUDtdsDQdMVMOKgh75GZL/yTbmw/U50Jt1PZ/d7qBjaiij5r/5nlyBZ/Ciy0
	 W4ZW8ew5hwzNc8LNy3a6VOIgOo21d5eZQQw6KflwYFM3FTaTkpgtmqu1qj+p8BXHcPpcn
	 izEetv8k8UiiGZfBN8sby1c5pDJWM/tbYnLrFLbyA3/0w1Yn25L+pgAQmtHmmHmhncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=;
	b=gKWeSZOBcJ9RkBQRuw4KHFd+CQHQyQzAVa2HBYyzfNuNj0zDg0YTyti4ujufdnMc/+3l
	 tJgMAQwAuuiYsTMtgErYpDFAMkgs5IZLwQul+T0Yqhj6exc7iB+GGAZnfMrEjXuMvSrBn
	 OdNPm0rQlWWMk43bS/qKiJ8GUvPLaHsD9NoVMJj/MMzNQszWExv4u+cKE0DA+hVxFksJp
	 jrJf4d3GuZByLq8FSTfI33UCyQ2MP3gJMp2f2gkEl9oTYOyD8cfQvBF/zHdEqkLRgs0WN
	 CkwJDCj1OGGWO10oiHgJgGdCFSQmWza02LTZ6zo4mBu3jW7pNSR1AkAdtOl/KuNpJOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwiKMoHR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cwt6lJMK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94013606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94013606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwiKMoHR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cwt6lJMK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AFx6t3603310
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:37:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=; b=BwiKMoHR6Gw09zrw
	qM60vFB48z2INA9+N4NSIBfoFZiDX+J1VC0WRdfiCkIQray9wHN6Yda1/SuTmaev
	2YXSfAUs4pbB06FGG+mVAUwVJTHurPIExI+JT53YWFV6bEZKddWBpCSolW1SYkCW
	Koy1bJP/XH1HgvJacr8Af5kOQaI3ZuQiXXxnkGO948xdRwTyiXr7Da1fDxMeGCvm
	KEPv1V1kGq6cyUrDirC70TQPHDJ0oGfDbZZv7f0bBFGfK6pNn9ZgdJ4XyDwIDMLq
	Dj+HRMUCUHW9kizBwv2GQRD9XLMX9eEVbqBnx+9lgoSQsheeYZRQ5XG9yZgv697a
	gHmazA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c98rm7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:37:39 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cddc4bde4adso8418054a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294259; x=1796899059; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=;
        b=Cwt6lJMKp0XrtX3J0Gy7lS0BJ2mZHaNhBEfYW+QaPEKoRTkqDhdBWrPuMEcSzXYgp/
         lugBx2D6iIg1ENlNCoHZBZoz26YxIl3wxvoWekCEeuOk7bRc8SpE9tLTIBGZDtfECtsc
         jh1IVBOqnDgywDimWfkp39tA1U2hedEBna471msx0LRgcUG5aJwpjDo2zj7quqgcStE6
         3egsnj1PkzmiIzaAc8Xj2I/X55+h4jfg1XK8V+CchZTA9Nc/qt3G63vN1sDxRVVnyvh5
         jvoxmSdYB7TSHJrhMSvm6kUB29dly6IhDBZebvReQ0E8XAr1W5ySSOFAzywa4+ctFLDN
         KfCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294259; x=1796899059;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=;
        b=TlBfUA48lNzxLAOoZ+QHTvF56emYkgtxvEIlZ2uA60qoGMMpgjc4EarAe4KFP086/+
         v1lQJpvg/f5RJAip+R+IP2kzj3QwbRlKRWV1b990mQululocw+jIvVg0JjTHvkAUQqob
         w8dBi99R/XMj7SF2NA/x+r+C3KzmtemdBonN6WbzrnW5ghLPKOvS7Rg30oYeA2Wh8GMW
         9ragATC4c5xj6p8qF2nTOGjqjiC0GSQy5tUR4ITfV/4yop9Q8xaQo9ofAPtWAburcWuN
         upvxj53q7W1g0HVzgIEwgrzBtXrgrGtKYlC53mvnjEldluWTjWcEnZg7g7eGvpbZpvL9
         N0wA==
X-Forwarded-Encrypted: i=1; AL+hErHGtZrR00WKwhNyZI1B7GeySbPZ7RldzfkCPVP4bIMYvf4SnqC8Q9mVlWQBNHmbCTtyPU6TjJjq/p1i9Jth@vger.kernel.org
X-Gm-Message-State: APuU4Z/tFHPn2/yHvC169IxEl0+j4jWftNihl0NBtX//T+D93LO6dT1E
	S3ciwMkhKj2fVe6Yo7R6l/2IiOAonnH8jQ2IRijzcDTOTGP2hSgyRLL7fyNWVlFs5QFKlFIf5YZ
	f5Vs/F/IaBTRaR4PKUISq7ALOU+LXCsLaYkI8+bNIsJfBgFgXNiSbWRCzAQA0G9XEO52s
X-Gm-Gg: AZFdTZdYCyqRxszFSvI+A28zPV542e4wwJMmBL52JJ31t8MlDTqsGU/aBdcTy70Ias0
	fDqw+MreLoGQXFKAvXUQ9Jj+DqscviWLamfY81YO7Ys+ptP77u0UaLDK7n4S3p4RCcBXX6qw0vc
	eEBViHMjkThcXUpc/Nn6F5hKmzWPd1zJS4SeRlmU7T/OGwVuDVu48/VlK6GiGM7ZwZLQBTVkzvS
	8x9igIpr4zoUdogR2UYlCfp8v9J9iTo6EpXpFQpARhdo+m0Hs82KqykPDqjAFhRVj9DjTDNfUTw
	Or+XpJcO5bEM4z5XYirUhz9uFzzEOdYLLjZ/MZEsVWObKCsoSoOHdFctukmPQL/wjVPo6T/NL2m
	YKF/sZQEeHvOQLZbNNwwvBuXIvXU5B600W2ly/+hAYkN3YIFzOCkvf+kDs2EFsdBo71mr2aah9Z
	US
X-Received: by 2002:a05:6a20:6a08:b0:3f9:3f64:9b9f with SMTP id adf61e73a8af0-4014d2549c0mr51207307637.25.1796294259261;
        Thu, 03 Dec 2026 02:37:39 -0800 (PST)
X-Received: by 2002:a05:6a20:6a08:b0:3f9:3f64:9b9f with SMTP id adf61e73a8af0-4014d2549c0mr51207273637.25.1796294258765;
        Thu, 03 Dec 2026 02:37:38 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:38 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:17 +0530
Subject: [PATCH v4 07/10] drm/msm: mdss: Add support for MDSS on Nord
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
Message-Id: <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=978;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=cUv9ygkqVGKsKi0AqbVOUesQJiSTwCdwgeTcXPt+zc0=;
 b=NQHFvP1IG1bFL0Vvtib/Hu8YSzOKENdvRKzrL+EiVtZj18pcHaMi82ycIvTfqbKfkczC6nND/
 KOiJcNn4qJiAYydK24cxL4zjbOqvpYVPGAXhfSIUz+Zirf79bXXxmg7
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b114673 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: Wvd_0PwRyE2iR6h4ObFWSHHzW6v0bOxm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX1BXrXxEPChS6
 sgBrfjQr6ywI+anSP6AX16TQ217zaS0it8WNLc+NdRVKFAPrMnqewZfBGXtXj87jQsU4YEw0O09
 O8jjlrbSjQwpMwklyVWegD+4zIvzjYoCY8LJ5Jkr83mIX4Yas/UpNsTrk5EVxAdHQtpJJNNP1/h
 FKKX4pRXTq7wasM/14mh5cTT11IdRQP9pf5daJOvQLfescxTYUtsTaRyoNr5UDaSyvnuGoTPPdB
 ez6qO2zSU/0OOOP9ThNV/0rEDPR7XaCxr9Z3CutV1tZ9ssI/tF3Bfg5OZ7DggbORUxvycJtOZyr
 OHkTtjcIhY5cfS/LLkm2pe66URTh0j5Rlwcp9tbqHkx6C9iMjoIszc5AReWxodTNYsl+ScDrTwd
 uaUm2rTtf8DojiBAcAyqzhnO5cmdKTINvOajs+Gmo0vuPK8T6IE1yPCdDE5YcXZIrta1CcUVlys
 RVaQZjY8KmBmkFD03AA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX2/93Gr5VUT40
 rAfr2XBZBcECbR7twZ7bY7ei87KQZfV5KjwIbukxNm+MvSkcpfiETBKzatgNqG/usb4SYFxI3ku
 MVWZYzSI7OynDFvcAVZxENn8zwnguD0=
X-Proofpoint-GUID: Wvd_0PwRyE2iR6h4ObFWSHHzW6v0bOxm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 9087c4b290db..90bcc8c28dc2 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -531,6 +531,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1

