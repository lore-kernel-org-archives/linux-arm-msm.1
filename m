Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489410;
	b=XCD/68qzeIzawgewuiGTr48PKBNk845y7m4+YSHA5lurP+3z+EAaQ9GEh/V03iT4iQvL
	 Md1XTYjsmxHP55CcT5I9xdMm4uG1xA/3sIii+ne0SxzTK+cu9ilt33aXkRFMhjOOrQUi8
	 qLZIkrOD4D3xzX7Yq1yHToQhP+dzOharkwC5c2nwGYTnRK9O0s2lxYNMWXUaptdCf2+Qd
	 7/mfIn5Bml5PioZsy7GNuFSAOl/zmZEoHd1B51+kUG4YRjV4nHVMcbUceceCA0ARCFUdh
	 KGqMBX2bGGsVPkTGdtrnYMRpJVi3y2TncpMaJLVFFSZreq+YBxwsQLDMd4KZtoz1lvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
	b=4i3GYCBARbFsrwH/GkwpRXL8tv5q/S8C8aJrQK720wwRyPMAp6R6h2qbaj6Ovh84/bDP
	 EC+N6hyJ6h3Pq1Ny7CvUq+eiPrXxBoFeMIilBkAW3c59gD6mR9ROhGd9XIl4G31+l5qJC
	 sUx4RsVbQLUCocsOOAXL/zBTSWcO67PLE37ep0xXPq0Me/GR8T92NEzUEuQA3vEYoaAfR
	 lp8z9fUOHieUohGpvyv91zmsIUY2M4Y0K40MUM1EcQuZ16LiCeIKOTygpN94USIc5t3r1
	 jpFI9xpvKnW8PHHBi1U7zwTw+ohBhnvK6u+vqFCHCIfPehRYUDbs5IT5XiLi02ElGlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GU3hbmRh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2nNUKGj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3433C606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3433C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GU3hbmRh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2nNUKGj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b1gu263688
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=; b=GU3hbmRhfbc9iPHS
	WLbYY7dTjXvuerJNkxVC5A77k3TNaL6HuRsKDT50rOGKaFVa75dBK8pywzHWquxt
	Y33/VgOL8MZjv7qcIlhpKLVM+EEMvwuLcatFAbD1B8Ipajb8SSdBdC519U2ZhwN1
	6zzSk8l/wp0jfzilbeW/yywkgmY1NpVsG+UuXuTOQGvyNn0D7BeNuhJ4Pd9uxI8t
	mWvsLZ+IOYUXEUOsZYc0YwDv7dpOcNTvd9Iqkf5rwM6vwqKjeXbM59prVKlV07BY
	rIMy06tCNVXi2F9sa0CfljhnmiFF8A6EJ6zgIV4710kNVr5dZFioAy/mvtF+sBsS
	h9tK5g==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cunrx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:48 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so6317075ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489408; x=1798094208; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=b2nNUKGjux9kFpl1m7v7vKUzBS5nka7xKBZd0pYSxbHcJvTXokdADN00p33Mqg6o80
         1Z60sB8yEE/BymOZBtWUk8K5OTaGNcYKaHPTKDvRY58sQELsSTaDjKQp/VZ2ZZMtJMhV
         zF2VISRjKr1ME7L6pktlCmtePSrOYVLHBGOPCcoxt6+u6sCR8UnQX9sP18qO/PDlB/GP
         3GNoQ0EnqL+/+XPJ+QMkFkW1Sd1doHMM65QXTsh8lGC8b/kcolQOfmYgHh/1KcdRPelX
         Mds4citTjaeyrO+1HRkDXY4ZUWG+TlghHzMqaZ9m0glmCJkyq0tGAeYUsaVcKr7YlRPv
         9Asg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489408; x=1798094208;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=PRIUnXR8cfZXW8Za5I+7pAk3v0zXQN2BPTwVW3XCS3UhWIaq8LAvBTDvWOQVh5+MQo
         0tLmz3tkl7TZRPDhJt7QwxaHUMAPiOouLYoSKg6jhxzjbcHb+kc9e55WbC3KV1b+Bmew
         mHV2oaCQY6pBtIEpnINMZoy6Z3icxc/y3qT8gFuisQIVoxNnGL0XlWl/2Xd2TZFuXSzD
         hfL2jHvcNW5SnXY3IXS9kc7QzsgaWxdh+Zneg4HiruQ9aH+jvYnN3RIVQP9bCbx7+sA3
         Yn6v71gK53TCuOXlwAbyyfspWphwNf/JNepa723LKqOGAK/l1DIoGQVRUORR6Sr6AKpe
         DqZw==
X-Gm-Message-State: AB4q+uEGpS2rYVbuvmTVbjuXLAn97i36CSUERUr8nC8zyuPxIor1FwIC
	yZURXJJRoqsdivHjWeiiXy5AlkUCE4tkAz63U9MT8jso62o8GkLz0yDZ89GpKLM+mi/vD0sfnoh
	rOA/WOHwWjLsavd43EDUwqBxzH3TipoguDQfmwi21cPJTeWF+TSv9O2O6LpNH16p+Fkwvm/Zufm
	C6
X-Gm-Gg: AZFdTZf+6uYYYsdD/3aFSGg/guAVuG+ukdu88/N96QUfNfcfJj8vBZaKdcnFQlGeXBF
	N0h0eaCrI1Ota0YPo9rqbwgYI9jDV3XwrISwMo1VcpZf4Wy3jQKtPiaTGrzC0abF63Pyt+IM6iW
	aL9tE8GZnfo69+aYZIMnafR23vBBnjtBS2HEEpQlkJqs0DwOMztVYctORV/EpWuo/D5e+geTjpc
	7/dgOqm8jjOoBNyt3OFSdU/8pXZCMoLIu3ddqC3xgzKEgNw6sqcRg6ntLNQ5399F18oqUoC6WyI
	H2GKUikRNkByY8mcPiKA1vP4gWPzx6w/hDcrDADp3z00QOjeznqFIIepFzOBZk2oBoVRb5ocxan
	8/dWcYlQNsNogiAVUdEsdNZCn/VpLYp16gXAqsgjoI4/NsuWUxamyy/2b5IXhT2qo9psYdfnNdA
	7A8OIhyw49iX4=
X-Received: by 2002:a17:903:2ca:b0:2ef:f4c2:d65f with SMTP id d9443c01a7336-2f548cabd15mr9340195ad.33.1797489407699;
        Wed, 16 Dec 2026 22:36:47 -0800 (PST)
X-Received: by 2002:a17:903:2ca:b0:2ef:f4c2:d65f with SMTP id d9443c01a7336-2f548cabd15mr9339935ad.33.1797489407201;
        Wed, 16 Dec 2026 22:36:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:46 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:18 +0530
Subject: [PATCH v8 02/10] phy: qualcomm: qmp-combo: Update DP PHY common
 init tables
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
Message-Id: <20261217-glymur-phy-v3-v8-2-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=5025;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=xYzEP7lrDkhKkySH+TmZBEI3lqMEMtKjXKsXYFc9al8=;
 b=X9Fq4xO2eI2NK/Aj+zjcpCRjxBMfog4LHlS7I/XCb2qHW6e0nBDCf93VSA6Jwe24/nixxXO+Y
 rlWYaLAPFxGDCcKgeyVUBmX7kIExh1ybxVuYqEPOtmdfyRA77geaYgv
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b238300 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=gdyAoERjSoe6FnXwYpwA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXwvW6N9XTX378
 ZtKz0SiD56dxfYlAHIBXkl0q+pTXm1uX2CXKHSauVMjW0Wdj3AogvVkmKpXplt04vvuBfoctbQn
 2yTX7rkQju/lsEHaUsLClRBlFSxbQX0=
X-Proofpoint-ORIG-GUID: ZiVvbadByuhyJ_-xSM9qR8DAi21o4vLd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX4gG6wCTWQWs7
 tEYL6F58wEe/r+V/ybdrFLOAr5C8cIkihV+t0rUQdsBszn+FnFYP06YO4kuZseRGMb78Ao6sBFZ
 7/SvgroJPz8F9Sokkz6vm/VfebeJOS8ZoeKu9SU2xAcm5FbHcqFeomeYQfwr48YIOXTNPQKkTyZ
 OH7NOOpbeae5D81FD1+mkr/174SZkEscB2Yd0ABO7u2aYftyBlr9EfMC4B6fzAUc6EIvEK4+En2
 hT7zZjGBorzDvP312FkqsHYHvedk6Ilt1rnOYwAzRddLLrnLIHxiEZjWM9uk+QbOICWYHsi/SZW
 jBtqXtMorh5OdZTFl71DND024OePRUltkc9Qkq7hR0MX8vMltPurDN0y6JAbIyN78Pubg2CMPF2
 pmpnSR+EQ/c5J/fh7HZgwoxW0ATENvp7kAf5o0o87IUr4D4pYxLIpzRjX50tWy3XY5aptJahbzn
 3mL10QTMubrykaVwflg==
X-Proofpoint-GUID: ZiVvbadByuhyJ_-xSM9qR8DAi21o4vLd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update common DP PHY serdes and TX initialization tables with
corrected PLL control values (MODE0 instead of MODE1), updated
SSC step size, reset control, and various TX lane configuration
parameters including emphasis levels and driver enable settings.

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 80a909fcef8e..e531d3dbf3a6 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -1504,10 +1504,10 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_serdes_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CP_CTRL_MODE0, 0x06),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE1, 0x10),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE1, 0x01),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE0, 0x16),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE0, 0x36),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORECLK_DIV_MODE0, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DIV_FRAC_START1_MODE0, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_INTEGLOOP_GAIN0_MODE0, 0x3f),
@@ -1522,12 +1522,13 @@ static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_BUF_ENABLE, 0x06),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x3b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_RESETSM_CNTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_EN, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_CTRL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_MAP, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_SELECT, 0x30),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORE_CLK_EN, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x56),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x16),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SVS_MODE_CLK_SEL, 0x15),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD1, 0x24),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DCC_CAL_1, 0x40),
@@ -1563,26 +1564,26 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_tx_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_n3p_dp_tx_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x3f),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x1a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_VMODE_CTRL1, 0x40),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT1, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT2, 0x18),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_PCS_INTERFACE_SELECT1, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_1, 0x0d),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x07),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0a),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x87),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_LVL_UPDATE_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRAN_DRVR_EMP_EN, 0x5f),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x20),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x20),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x2b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x2b),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_DRV_LVL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_DRV_LVL, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x30),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x3f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_2, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_3, 0x51),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x0c),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_CAL_CTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_RESTRIM_CAL_CTRL, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_POST_CAL_OFFSET, 0x10),

-- 
2.34.1

