Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986503;
	b=ryVHF1AZTlTwj8L6y6tuJ3y/tjlQ22FAMI0NEzJi+UkxqlHamShzRQEuK1r8x3D9hPu6
	 UwG0N3A096Aq9CwXgs+wU2bqg6yywcrnIx4FlhzOVt4gynHNQszn6sE4qnLSBjYKpAxet
	 D9QW9K4NhtkNTH4c718WyPAJL48wYbnlAyY8lkKmjGzXWOgBIyDmdEiAmQa2j6ogODUb0
	 V+jFFAmxufwupGIbegHHIHxxvLljcvqQLzCHAACjWLOUQROqFPvFruygovFDakJLhBgcN
	 h0uxq1ZuMIez7/MgDqv6kR86Nnlf/uH9Ml6u6myBXGd23p7yK1FLey48aNxGGidfVKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986503;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
	b=W3opYpPdw5LKk++444/fKR8vu11jFJzC8YbO5W5EqQPJ2Zg+yohrBt9TgbweZ9dfq+X4
	 rRJaVBadr6MqZ4fBr6uq9+SozAtfBuJUBcUab/WsavZbVDqByPYZFC5Jy+zLoL0GX/yQm
	 hp5JEtOOVVSLQ/guJme1XBh6xHpjuksEyguuqEn5YCtEMgiiUC2WtcG6DudX1kaLSb4FJ
	 HxWeqDDaCLrbw9Ysr0Ujfu5jvkg5IaSwI4X9Yo6Hw6YG9JGYlAE93lnkoMTGP4VNYUrnl
	 p/UidjRuZcB1uLsGfbcCXtXB6Zmxwzf0ok4+Sgt7CmiIB6+O5bplUfy1Mile0QqF7HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xou5r6M2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kHSocVVI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D9C606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0D9C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xou5r6M2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kHSocVVI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qD7D3115250
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:55:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=; b=Xou5r6M2ZAonRIMU
	lL1H8u8RxEVdu2AdGVGJJ6ADkHPKdaJixcW4OQ5heG9bH6v9OAkM6uQZXKBt5T75
	N2bHSF1b4JxwS9FvcNRzs5OxW5GNoZMHYwUAhc3qaG/cXz+fCBTd85GHAnhW6tpg
	RDuxB91G0jLQAqJxxOdOrq40EaNuGllUDgAfAu3nNViY/oVUB66Hepn9453ShK8T
	odqhgsSh436hVADemN1AD/H+RClZ0qP3nr2hLwb3sVBzaU67L7dk7fMXlYuOHqg5
	Ve/XM6vPWOy4Ds37K0qWBqSPH9eMhyAJk1kR4SWu81+KqYthfdiKGSULNnXmJdlE
	bOSh8Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjpjd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 10:55:01 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso757240a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 02:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986501; x=1797591301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
        b=kHSocVVIn1kmSvqcEASj6IwJvLzJGpqddbUHqeBwVDNxXY+JdwXUZC6h6i65mnb+ZC
         SkMLsC1mXnU3oRTWlsJmYvMswGEUgIFy+Jwxkt6nmuWtnT8SGEvOe1Av+4GFS/5a9Zt7
         cRbs2fVhtSWGTBg8H8NboNIe1qys2qs2edq2got+L4hx+xi0GQHGPsRAzB+2nr0zJftK
         MeFOKo4yOuaMn4kvSD2y/MQzRFTAQHw7UjDkGqQ+BdimSQFt+TV8ShKfq6lu2sZAZbAb
         9MYPsXTsoVyXfK8d0e2u3ONLE+3I+6rB2V+32MdxkRRvdJJnnXQmrBO8yrHT49rO4UH/
         /iWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986501; x=1797591301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
        b=YHaCoY5IqAcsq4H5NhyRUnHUhuek5OVEqWKSZQHGs49B2Xn4/rsYKE5G8T/58Hzblp
         78aNTZ4Axa4NfJbat5t+xOP5VuUdH2W3M/tjC2cpmZYg3D3EL2zNbf+iOQ1ZC4K8uAFw
         hb7TeC6qLFQQlEPoFS5QD1+BsN2mOqwGzu46dvsV80OaG5LiBLqFdrUpD+LKKlupfN+y
         axdzE65NGl+s38cSptfVV341JKLS9hXvZRhamJ0/xiM80XKjBMZTfz5VBb2vYxgutFRp
         r7xaCMySL8Sr/GsNKyFJYKAknTIwWZgL8Pz7Sxwz4+qM7ytNw7pDD6o+h/sSv3L5CaJC
         E9fw==
X-Forwarded-Encrypted: i=1; AL+hErHpeSmYZHoiYumvWylzleyzOtnB5mrKoHGju0jcxHRTBQyUTa6QyEKbolXPXlfgy76Lwcp2uBrnC7ShCGNh@vger.kernel.org
X-Gm-Message-State: AB4q+uEkqd0477Y30+NpY7YTtU96NmZ2ESWGSC004Znn2giBqKdHqpkx
	+bMH66Qdsmh8fmPex7li1xkHCwecHJfIpHiBeRHja+yzSEZKxNVm3Afl0+86IH/WWwO2F4IQ/XI
	CxMHz2RFacoa2ixfVBt02/FFBPLCJkvY5w7x0Be/GelhOYyMslsFxdV+C8adfY0tVlsyg
X-Gm-Gg: AZFdTZdS+I7/rOkjAt+ORXnSlpnlAmA7xC1owxV8avuaPptCZq5O/O8AiqsVqZAPjLN
	izSVP+2umEKgTcB8r3dVJ6Ups+6upG9wEVpoesxbTc1ZxUezmmfNIp5ftyB1VG2DKF7WITV9SjF
	NYHl3B7LWs6P3Xx7o3TkPhdvdau+M+xgu4fLaraRgTl9y1zjQ3BY+n2xW847CTricAY9TQKauKy
	7KbMV6gpeXcLFRxCnMZcy4oVNTS+rsH1JNWZ5gOGePdIgwpSxeYCmk0zueHZhSxrF8qijGBbqgp
	0GESWeaOdDeYG6QI4hfIAz152Dy7ejUrCWzttVbovbE5cJE59tGawHXf02kNey1QytWxe291/CQ
	aXK85LnNCraiJ5aGPw1CIX8xWMBYVYvpg+KPAlcmyXZ4wOhUpU2mADILuNwt034Z7d8uzN7Mrkl
	A=
X-Received: by 2002:a17:90b:57eb:b0:3b1:ba59:56a1 with SMTP id 98e67ed59e1d1-3b8ba824e38mr1871549a91.39.1796986500486;
        Fri, 11 Dec 2026 02:55:00 -0800 (PST)
X-Received: by 2002:a17:90b:57eb:b0:3b1:ba59:56a1 with SMTP id 98e67ed59e1d1-3b8ba824e38mr1871525a91.39.1796986500053;
        Fri, 11 Dec 2026 02:55:00 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:59 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:51 +0530
Subject: [PATCH v5 07/10] drm/msm: mdss: Add support for MDSS on Nord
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
Message-Id: <20261211-nord-drv-dt-v5-7-e33a86730caa@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=TPerpE5ONNENjbD0VpPMST3VE3Vhdc5WPReM48stMG8=;
 b=eHxDFo5oKqZc0RxP698kwZsprmIshOLFdg51wXDz6RKCCpKiit6S+TZZy7dLBBHLrYkq2yBBm
 Wpu+EKvCsWLDnkwhc3XYJzGGfP3VuLRxE3hOWlyvc3yXl3UlK4gGIwB
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX9lta9wMZ0IN5
 sgdEgWaqFRTmCOb/onV4rEuZImRGyyYouvwllXmS0UInP/rXAnSP0UVFP2qfZo+LLrPEemu3VTy
 926bwgGgYlPaYG0Cmzs6ty4hW+G/9rHaRMHvRY1NP9IvPzXDkpPqf799ECDcSHV9cwHxICybkdY
 /ZvJpYMzzNV0G8iQO7Y3GHW9S2XK10fQMTObX6KI+j9HWhT2CvVs9muvGYBSU8wEZjGReOL76Ah
 i6AI/gUOwDqwUAsCgaIskT++gibyQxRE2yTcwVinUt+2ZX6/Tz0DI2wONfuvugOPLjFL3dzn3QK
 +JQ1SEejye2SwAGR7UkdQZrFYw3Eb4AbxJAvduhOP/ackgSCHvdUG3yNr8n5U5kYVXY19grxvFp
 t9NOo0RN8nZuK+91bhm1ILY0LQYw7j3m6JBXABW9b04kSzlzlhwxwZYARao8meUh7yj6lp9GpNV
 PS9wtjU+1z3gfPGa7IA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX7XSvJUErJND0
 T53uIrPXZctrEt9dQKUlEA+FH3eAA0uKkvvC97OjNkGGj1CrAr8O4Pyy6fHu56/k5OzBZCZycpX
 hoTD2mgiqdTK3eUZoOET4hcbjPHBnM4=
X-Proofpoint-ORIG-GUID: N_CEIkHBNuyvIz78lS6x6nqZ6nfCVKvi
X-Proofpoint-GUID: N_CEIkHBNuyvIz78lS6x6nqZ6nfCVKvi
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd685 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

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

