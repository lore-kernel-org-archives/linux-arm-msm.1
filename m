Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597413;
	b=tWd9jfRXvayhpcCdVzd1SgPe1SJfBXwMyKus2hpI+2XmQXmm/F65NWV7Kqj+1QacF9XH
	 jCtzY1JfvrKqGWI6GLka/22nxlErxbIT3deVq0E1+5+asUC/XRI565ZBK2SR842QwznvH
	 KS66HzQq/T/LN6WVYmnB4ktSTM7h8t4ru/N+HjaMFqeDzc/Mi+uMDuy/EhStO4nLbJ15V
	 97uL0g+rx6WGtGL9OSDILaPzUvN7r88/MOlxihEMa44wU3XkAtba5UUhxUzArJL6u0IJL
	 oM4RD7pBMZirZoDSbVHw73KPQoASFMsVeE7YtuqbGl7vS1IhwTeKx3JlWO7WsxZNt3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
	b=pHa6kDurcuJanIsuqEfc2ZWebnYlvvuqsFhxKgSGwPwSthvckTPDQMxzKGyCsOrohcoa
	 pSgw+j0v9OAbJoAG3k9BN/3Rn2FU1I3xy5zRQexJUOcloxVDYiyuHChBDrgd8qOyW+fv6
	 Ln3fOHFgrYizF50jvFWFOONVfzKx3KaBUsHlRLiqzj07FIVUtoTuZlowhRrraacKZm+/4
	 U6O2tBfhoLmD4TnU8+3b+LO48CNi/qNYwbh3oLq//2PaBv1SrtGOCtcJhB76W2JOgZ1fs
	 qNaohoq8InIVDdbGH5UEcM/4hXUE3qVPjP7PFELOfJtBa7l1TdayKt2SVQqV540Y78w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WcIgQJIe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YO0SIx0l;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BA8606A691
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BA8606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WcIgQJIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YO0SIx0l
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2bQ3795603
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:36:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=; b=WcIgQJIekjo8WEGB
	wg8OAQguBNhiTTuxKY2Byyc11AmUzIxpczLueOCC/Lzy/gLvFMcDtaHEvnTcXwFw
	DH07kzk5H9pWk0Q0q1Z3VIwOE8ePNpjZ0wBiQaAcCi04u4NP5GafFJQ3KM9wEtWt
	VmbKAC9HYCzyBqI6FQ5bZuuRp/nT0KgDWUzrenjXYA+mDCqGDc6avPRBhOZrBjOd
	8WqhG6Q3VOWsHVswsazV2iSJQHsV7/YNobSl+lH2GTgYsaTzQ3jjLWESU74lse8p
	XwzfAmh2UgcY5vzy9KL1Qlo+yKNbvqLDxo4booWn0uiwj8G+9HnTGsovVxD9oLV7
	GQgmlw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm31491b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 12:36:50 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1407955a12.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597410; x=1798202210; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=YO0SIx0l9z1XHqYd91s4+2V8mS1h+5Q0rvHuKtlS2sm0y7PiP1Y6jkF9hyjXyaCl2q
         kP1aR4n0igJ9ql71iZWjwFGNi+3gHoqoqOB3Kf1hZLYDQFkgPNsEKSRz8ZyUugX4GMIT
         7JsnKTPTcGIO0hbPM5S7jqpoanIvQlB0o0nlnn8KKZhG/cXU79LXb3I/u/IhKzpAL4vp
         147jCmqQSQ96RLg7gpsuVU6Hf3f9WsZ2J5x7r62LuJC25xeXo95sOAcgdeW5dhAD2qBp
         wQRnkJUvU1SMQnVmvz5biNPYNF7+/G+B8LTkH7zNprAqf96MQNAQkIW11NTECOxT2v/B
         kenQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597410; x=1798202210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=NgJqNorMhhU97rZK8+lVeiRKjlwFnlwjrk97Bragdgy+/z7dErpKHar3JwUxzwKonc
         kUbHN93ubZlUTR1b0f0EaSrZc4c4dAraHZ4yICBn4RgVEr/apcKcfe3ElrSRNi1VzXiR
         Kl/MN3St1U7oAL36+zLk2o9MRvdbEerqNy0uvKgCIX+4DecdhzXS0ZV16tUoAS8DZXx7
         /6dzK0p7ChDhKwp16D20/Gl7JUrhjUecskmcend4RJ/pgUVs+/6n/rncTB4jfiUSCzji
         PbgW80PzgfLQ7vgpu7KSHmZZE/jiUxNGV7ZkvTHBZj4NdznB//uEewSpD48Pzbgwc60w
         HnMg==
X-Forwarded-Encrypted: i=1; AL+hErFi5tG/ic/FdKV+BbD3AJBb6/+j64/AXIVe8OticEhgby5Jx992yKwE9+ubvon2hDsyIXMFdl9GOStusPyf@vger.kernel.org
X-Gm-Message-State: AB4q+uEaW+ZB+FPhj/rNzUMC5/s3hANc4GABc1Brb1KY/jBdF5w1le+T
	xTshM52VA19MBgtN8hDsjh01RLb+sNN/YyaTkKYvCc29IzJ6ge4/Wwj0TYr78isdrFr6tbouRCW
	c9qrJ5xFOwjYb63YeXs43CXnKI4PvvEx4la33Dn4tM5ChNxpo4Np3AbK8OwIbz6ERNARG
X-Gm-Gg: AZFdTZdkMjLfZPaV7kKLfvJTJNjvLGEpJMKjEpXMhMvPf3zzFIpe8ul7JMFysEjtUzx
	7o3/cTXHm3TE+gTmF33CPnv2vUZwWUne1QPoZMouPm0T5DLm3CVqGeUB9oOjEVg/1PVgkfwUXfM
	yAr9yA/h8/geuh604BiuoGXDSVBQms4GbUwaRaJ7BgYPOhtQ8vvoy0gsz+iVHcPbhjfA2y3/4tF
	LruwbaM+7+o1Gl41f4EsOeQc4p9pYrSoo3G0cmtqsVABZp2kgiRQsmt65SMCMHYtSTfxmFixrtn
	EmJ1CnyC9P5NXWth3Dw7mT+ebbcicC74UO9x1kXRYfDGt1yypTsHOFgFbP2uvPS1t41Fsp8hay/
	uoMaEFZYTzwbsSjhn/Zeyh65e/NLhlmrGLxTKKPi8qc+Xhe0gWz61WlTuX8A6tNUqAwafUg/kR/
	NjTrpke+ex5CY=
X-Received: by 2002:a17:90b:2e41:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b970235c68mr4563108a91.24.1797597409726;
        Fri, 18 Dec 2026 04:36:49 -0800 (PST)
X-Received: by 2002:a17:90b:2e41:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b970235c68mr4563053a91.24.1797597409242;
        Fri, 18 Dec 2026 04:36:49 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:48 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:42 +0530
Subject: [PATCH v6 07/10] drm/msm: mdss: Add support for MDSS on Nord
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
Message-Id: <20261218-nord-drv-dt-v6-7-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=S2IQev/pwLj8ujwj5XozVkaYXQb5Pez+20V6ymVyKiY=;
 b=hoDINEdUJczjnDhJejAS/xBTyLxtb3K1XP7mkHxWp76iBIip2ije9scBcCMR1uZQolo40NHz3
 0GM86hQnP59A1xXtsuHAIKXIiIO/kEmhkUrCIyI25p7aKyxT8VaN3Eo
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX074EsWsww774
 1iYQKZ2NlwQH1cKHoq1jWPV+TfWHMF6eTFE0oqgUDYTKjEX3H+flfsDPqawpZpSjQiUK2aN9mPf
 B/qJUOKFtcPnTAnTjSVgH7n/DcnMok8=
X-Proofpoint-GUID: RYuaCD_ix4v7pkJAfQdxWvN9zIo455la
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2528e2 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX2neiImSdEbw3
 QbFhDS1x4DyeVRsbrGNwtFXgnzo2sFewPQ9gFDx8D0NV5rvwpSK+Xe7VqfjuCs/LQMigJUjVLcj
 SEcizDTma28ZNEGlFqVD++ctdaQiCAdrxWKtnZsSsq2lJJfi9ozSZR7hNsuPhttVRpKX2VTCxFd
 WfXWKP18JV61hmYnrzaCDJXd2UZvsgkTgvmvVc6w51l4Fjz2NbF17KakMEH7SSqIAMyzJnSqnEA
 fou3/esrmkz8EMlXxDVWwGC2wl5qAbyprOTSDP7vQzY1bCfFgDN0U3NvcYfFSE5sA1GGCOf9gPV
 RaKKyzcFxR4vW4Ho7v72auO1134xuEQbWpeID2EjTXNrthKgLkhCBHkUfRS7AHSW5Dat5iovEQg
 t+2jaHf8bjRXsN2smJH2BPFSJ9HzIJh+ANxuNOlf7EAD8C01xGzc1FX1e7D3BYpVXiJ/n9+iI/G
 QChryED6GuUcnfqjeOw==
X-Proofpoint-ORIG-GUID: RYuaCD_ix4v7pkJAfQdxWvN9zIo455la
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 8097e8f9144e..9d8a274f7556 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -547,6 +547,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1

