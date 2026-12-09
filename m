Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806811;
	b=p+2i/myLvllAjPfNiPW+AZSvKoFI5unYOyfHWAqiATmpMrrC4UcjnQ3PqzdI4wV8hBVJ
	 NOthw9X/a0dV3PDkpnuLzBm2Cw3dztbMMww6a7sL5Gf+YZMGBvH+M51GBKvd93PvDIaYw
	 HWIjQ3T0L8tJxrroWra8WuoRMZkI3kaEpOurlqpgEenppnWkrCYzlRSuDmigu8kR5lxFg
	 d184p6V/xF/wUHtYWstMZSN2QBWDd5FReIb+0SJiPnRLT+RZP6qZRHTUuCG/PsifppTws
	 GxhmF0DUCw71HhA0DzewygTQ3TRxCCiX8uA4ZmrB3AaiJreRSRO14ul2GsqikK79XCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
	b=WBpHksBAG+msO+f20Dx7zyBYnHqbbIzYhoDR4unHvOfGldkNbmBQXY7VipeH0vcrkV7w
	 DtHOqGbj67ElLYucTMIuYHn6ayDwpjFiAegLIYcfdZSnGqYG86TTla24ruR6ha2/5+45H
	 0i755lF10o7gDJbsrEzVEgabXz5ZqRuUDTrJnXHaRX/MvwlBGyH/3asDZsoQPlqZ1KRyX
	 J9BytaJnVpuapNSZsGiO/bfPIdOxGMLDfNZwDUKANfTAL/bP06yw8VbRY6mrTUPj1yKwS
	 yvUGg0Glvh3sytcwSZsWO8VDbMsYadSNnDMlsEj19rPuA9/40RSq8mFu1PW4t37naSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bRXHQqZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E8NBCwB6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C01F606A339
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C01F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bRXHQqZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E8NBCwB6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aRnB3334510
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 09:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=; b=bRXHQqZ7+/ZjYlC1
	dsXB6wTJy6jBrqSMlgojUhoYquHyQvrIrd7EMPwM6UG9kVkpZQGmRMgFMApLaxzn
	vEr83GadSm6KOYCEdgPBtkzB3cUql6EiZ5k1GSFqyYHub8bdKHdI9KudTuo3Zv4A
	4IcxWymsXKatKqF6KGpPYydCbjCZp99OxzI2hdNxNC2ONwk0tAEayrNAFywiAHu1
	nkXqK0faLcdI9hVLolU6Iul1D7gOMsYYaNIOYwCHy0il814fcydN/nVKnoCmh4n/
	29JYK/BHzw95t6g1l/4CftNcRUOXMp6KO3JgaXNts2x+xULGdAyegBGRVpCLkJsH
	GCGCbA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22h97-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:00:10 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so10519435ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806810; x=1797411610; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=E8NBCwB6YV08cxYKTSwxknsrC6H1TmhT9DNAVuKgKXJp/7REcE7xO0oIo/7jlupXWA
         jkU281x8W1KK3gxoEF4ULUY0ozjf6FASGnHf/F5df8sAjeDXxWe68mpaQ+xtF9ebhx8V
         17ghgtlv8pHApnoGCRfKPkntLA9wCVnv8hvT2aIwtt5TCRnc2ZztG9Lbp9xu09UakzmE
         I7U3jIRK6YrUZaI69Ag3UyVa6RjT4n2YjdEO4E1QQ4loGjx4qXl797V71Q6HSCmZ7X31
         hSgrAQvJfrDkdK/oIvdNxb8lGGe8GdK8lh9wRpx70QDwilHB/uykiMSQRjrASzla4ds/
         UAtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806810; x=1797411610;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=aJcKb74FxNIwTDucKwTqmisFa5fU29Phq11apUoenxCFkt24xcOob+U3JJ7YsSUudZ
         qGghC9wZJE/Ua5T/9V6IQrXsxrIIU+0IKGarUtOhTDbiBscnAm6N1ydUDOyy+onZdzhd
         VdSWnaI7yPVX+8d1XZQLmBtYzd5jiJmw6xDXMI2dLGr6/Nz0jZ1eTh/fC92dwGRhmfF2
         Y2yOXs5WtUZTdlbbOc23V7LOM69uPKrWBZvX0Ky0eW9+crc99AWRqJuxDA/k/wNZz8M0
         2wAIe95YfzgLi4uEUdoQjSeoQnRmGO2Pr9+WHveHIwKl5WAfN6HmZHDdBi73thuZZ5KO
         7Lwg==
X-Gm-Message-State: AB4q+uGBOI03DYc8gZITpfx+qVWLsHwL+Od5rEudaZyR/iwWstPiCHup
	Fe03o2vB0/e5xXH+As6F5OxRBo1GGlT7+d3v+aJPbN1qzGlsPkGZYtGlI7TgdCDe46Xo8uCrrLZ
	HmDcGLTesjhFYcbsUfK7dWOm6Ykp9j+Z5+FTZzlMWCpVdl6Uj2StNKBXCuLuhCdoKj2Zq
X-Gm-Gg: AZFdTZcTTeLp+YO3NtLnIb8sQv0VW0Z3YtROnqqB3jMQBT74iSPElCqxVGa6A5WDP+J
	t/YFCU7hGxAHxl5MHuy3d8ZYPJjVAy5YeESV0Bpj8J3eL8aA7H00Ldm6AKK+pRBZZzHMZ7jx6B2
	bovO1F/kaV4SPxxqIGDA0Ebf5RkRfYOqHHICveQhl14bhqE77hBfJoTkW24n8OochM/UP96W/sY
	aJQPqGPSWq0Spw9ZjxAXc0sCNS0UERIwWm+o6GvH6oO+nhHErqybAqL9oz0d8Q/7KA1NAgBrDDp
	1FSujxrThxReY+dUBWx8xsmxFWjpFVN0We9S98UUXv0IycRF0+kFKKcUuFlarFgzbWImdXTTj2I
	RwDZ3zNF7gBefOB7ZqP9neUdOS7ycMCjlkuLK/HaX63uzGRUN3HdCzxmfbXHuL+LNl2N4f1riLh
	R+
X-Received: by 2002:a17:903:19eb:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f42c5895b9mr20400435ad.61.1796806809437;
        Wed, 09 Dec 2026 01:00:09 -0800 (PST)
X-Received: by 2002:a17:903:19eb:b0:2f1:3a0e:e66a with SMTP id d9443c01a7336-2f42c5895b9mr20399965ad.61.1796806808936;
        Wed, 09 Dec 2026 01:00:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:08 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:25 +0530
Subject: [PATCH v7 02/11] phy: qualcomm: qmp-combo: Update DP PHY common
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
Message-Id: <20261209-glymur-phy-v3-v7-2-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806790; l=5025;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=xYzEP7lrDkhKkySH+TmZBEI3lqMEMtKjXKsXYFc9al8=;
 b=9f/D1YXtXHq72ZvnKnddXLbEyen5OptYKzTn0v9NXS/WFE+q+r48pnCuAM9nEtCCDsIfl4HIq
 2+TMu5N1sEkDe5aFuruUsNwYH+I0Pe+9pJUEhWWua3ZTJSpRcgloSU+
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: G9C6vNzZhzLGdj5F5xVsA2JmdZf6PpGz
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b19189a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=gdyAoERjSoe6FnXwYpwA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: G9C6vNzZhzLGdj5F5xVsA2JmdZf6PpGz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX4ot2RApeN1FG
 AflQuOspl4ibwter/sWeSwJ9FRfIq1GtJUXKnqKMszOZeg/RCM8CYAtpYTrU89b9EJbom7K6a6j
 vR85AmAEa4F6LWPtITT42wuzn6JJL91EzqGQrjyj/IZssjKfkGER2bl81DBsi3lXd3uUagSoLtt
 4upP7akf5bAKwuEmlxbEU/AdjKZDS+EDClLAaWFXPiGVJ0y7gp0jaJueRgumNhB6tA9UCgXngYH
 mjGiENTQqe8pe0qXRghDK3IZhY6CcujtATyZGCbxQRCpQEDygw7wflhqWD2o7GGKdVf9T8nmMiW
 3zhqibdyQQC/5Rb0RAdfRTqwB0Vm8JF9kgtTTjeBG13zWRmqGsAH1wOtYM/SV50kuUds2kErLJX
 LIXmQWgqG08Bu9z1kjbrxKpPaZsS+glO/L0lMDO9wJGphoBIgfsXltU6ODBqRqpX++Ky+bIPIAY
 qV0yykhlrP7w0/1hmSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXxRbgqz8vVsKi
 nmB8DqBJBBZsL3b2Z0z8Sfi/6HNejx0S4PlX2gs1kvvsen0s0BCTZFPPnTU8gCrUx9TE64X2EME
 KRGRm+SBqEDj53cd5y9pj6ThRxSNGk8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032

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

