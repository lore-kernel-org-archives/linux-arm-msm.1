Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352246;
	b=ds8STsxQCaxL3Q4d97PA3CZ5FWTC/Ul6oNgNnoRGbU+91Ve0//OIjwLeME85MvFqm3gT
	 YKf0aCEL+kUNzRgcvf5QJ/KWRHH8H2oPZ36HBR7JzY/AzUmCvdpXnzZ2VK7JqSKbPF8hk
	 akSa/2BdayQ2bjVyy4I9tt4G5ZOv8UH3Hme0s9y6BHGFBSuRVLLkvbZfb7Dr4Tx4pmCVG
	 TsPRsg7QP6cY7J5Qw48+LQuPmBuYfG7EGJR0U6wqTndR4yxZg4Bcfcf6aUp9mIF8YC0eq
	 4YMkYzwlAyMTds+dULvE/CuqwiSrRaveKKtZWb5DruFLA6WDwMjONd1jmoLdkh+zqug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352246;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DQnDdgIKILtC2ovvvJaJFwlfBWAlkEhPtqaX4DOv/no=;
	b=jftmeNtpalt6kenGw2MQvI4+C+kpXDlvuNZI8VDIgIhp1n41oxHXkxukxuxqzMpT86QW
	 TuA312AULF/Znz15yErOrxHowDLTNekQwoyrFP7QCZULUg3FbzToZwAzc9r5uhnThy+xt
	 VhZ1Qs+LdzbFRMVSzvQ8xxkDDrVHj/+Q4lYaD0L9NdilY9Tf5DooxNGx8oklOmN4Rg2LI
	 2bkmjAR8NDzO7xYQr6YPsNX/Q+h/S+rgv/Lrn9LRBxo2XcqVUvDJoVoHBP99+16fdtkyb
	 tTeMITgjq5szGuJAb4iwruKvYXET4QHbNflhopN2MJcAhEfHnIS8Sf8ctwgXEJokkSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C8zoejWQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vh76w3OV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C48606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C48606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C8zoejWQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vh76w3OV
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1tdv3493826
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DQnDdgIKILtC2ovvvJaJFwlfBWAlkEhPtqaX4DOv/no=; b=C8zoejWQu3BZ/3JI
	fb72X87JBYS1EeAHNyzLpYEJe8gm+8o75Mg4fSJj3RAcnmqNmBJDQbnZTkB0XQsP
	hVyELeOeBZz3TJh6zeMr0eSEbrNcEKOb7zRuQRa1XLgGYuYkkoE4ZpTAgG9z/d++
	GuD1uHJZNs1rqiON/XTumE8zTmyiiE86+igNbzJnG2ki8XwgmQGgvVM7CZ+bEgV/
	U+ngGD/kAzzRsSCJThrUcbcSKWsvp0hUmc+NU4zSHX8RiArCUQKdmWLQMt8ghLdY
	pej7grC7kZTpTwuCGihgZ4PBmCwlYoUg81V2y+t4SCmfijrn7fNb0mIWXN3DpDoL
	0jgUlA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabe86-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:44 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc3a482af7so590224137.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352244; x=1797957044; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQnDdgIKILtC2ovvvJaJFwlfBWAlkEhPtqaX4DOv/no=;
        b=Vh76w3OVhzZDJC/s4ECjKFJM03LqiTh7dxH2fCxEEiRp2R0mOoEmuGhWRxC47gnB86
         2neEWfX/aMDzSW5F3wDP2JHKlVaqSwCLV+m+pHkQvsVoZmUUkuN08gpbw6irajXkx5SD
         qPa2b0dDdhlqc0x3Eroib2+9MqDAUhEaRiFZsllO4eTwhp3iwg+CIGbA5gpFjvzDmAtt
         TR6H4WJHXlx6lT0dGRygwPiCXhT2VgIyYRRuTCw0PhQzx7bCAe00q/Ew6g7TX2wuCgIz
         cnuToDdCCLyZbIljs2jl0slUeUA47+PjprLcoNjVy6mfWpX1Nqg3v6htH4XHZ8LrBL5E
         Aowg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352244; x=1797957044;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DQnDdgIKILtC2ovvvJaJFwlfBWAlkEhPtqaX4DOv/no=;
        b=zdZpUVKDQeo04fUftMrVRsrNFf5lu3K6TpkXA2mHTB2AxQ0lvnLtop4uwAqy664ZRK
         2I0yestsNNLB3FgAbihMjZGjAYXUlSQJEqa/Fo1hDvxfow4uBgTgUStSm9t4i0wZV/iv
         pNmMCdlXVvcCnk7+sceFHFyslgJd6ODbb3OKTxdon8/DssTGqgBB25qDu3oFOG//kf21
         rbZGpbFDqxLr1rfyqJsimu9JJhJf9Kuru+JJwVsOUQgLCVsP8/5kfqoN+gM53cCLYWVi
         4RBAVPKBUYhtle3s+8MxQr/G6Iy76Amxk2kB/akqGgIADeI8W/wRjVS7vAGfAgT6NjYX
         4EzA==
X-Gm-Message-State: AB4q+uFbw8cNI3lXnhjlKcZN+Oo7RabDtcmVyi2Wsz7rGBF4jsJUOAFG
	3uaCMZ19LmeUjOwNEqP3IWkxlF0+Sp4h8mYB3Rj316+fN5NM26cdHH5IO8V7bY+z63Gvba6J1Xf
	0Pf8i+W3aZmumNWTl6NFoSecGfb9MtLJPYLnG/j4HhlupyH3UG8ClwaofzLmuf53m+NpW
X-Gm-Gg: AZFdTZeul2/ZMW/MxOZr7fJVmL6RByIr+Ap1ocURwHLMzewypg1/C8DbJfza16CfDej
	nnmqsna+gkwYXo9l3+4dHSNvf1LN/gZ+CQmJG+8GJhoDPsrcTkEXuIHGsa7V3ze9BBeD4Md8/N8
	+hiIsdD1NIX0lW89zvxrc2zVpWWMYhfb/ZwReEyiluYfwArJnjZGAPYXedAI2CA90mCF2meIXjV
	dEmiEM003ZSBJi1p32Cw9lXpmsgp0PFhxzGPx9sbQQ9OMBh828hfknGF2HegkPmE50WvSnopTnZ
	Q3R6WXakAYi583+lTUV9y3Rj9uvYLavMaltR9ACIIHKrWi4iZPfhg7eA4c9GCkhTsew9EBOQ88v
	OxCCUQM2hP/6E+ZxzIwkWyzkPoMTAIiXWZIw17+3tsG1Koo7pTJpkuCD5YtmcR5ChzpSXRg07Fh
	oP6Wp4cpi3HX2sOztxz2a9SPWxQBoDvxVT0o/8oVV+ML6//hpJb8EeRVP17t/+bTEuueFGoLX+
X-Received: by 2002:a05:6102:3593:b0:7cc:26a8:e726 with SMTP id ada2fe7eead31-7db8e1906a5mr5227435137.26.1797352243620;
        Tue, 15 Dec 2026 08:30:43 -0800 (PST)
X-Received: by 2002:a05:6102:3593:b0:7cc:26a8:e726 with SMTP id ada2fe7eead31-7db8e1906a5mr5227406137.26.1797352243113;
        Tue, 15 Dec 2026 08:30:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d326sm570370e87.58.2026.12.15.08.30.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:30:19 +0200
Subject: [PATCH v4 3/3] phy: qcom-qusb2: describe autoresume bit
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
Message-Id: <20261215-fix-qusb2-v4-3-0cec74b14d48@oss.qualcomm.com>
References: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
In-Reply-To: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Baruch Siach <baruch@tkos.co.il>,
        Kathiravan T <quic_kathirav@quicinc.com>,
        Kishon Vijay Abraham I <kishon@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7114;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/6HGFQn0ixUH9D7pAVn/IF6RYAhWsdMPStjkCrSa47o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWsqynljoSh1dDQy6gccXr2rJbanugEquW+H7
 yP0uqh1tk2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFrKgAKCRCLPIo+Aiko
 1TM/CACjW5gUIaF2NwgSR5Y/fXadEG6RL8EYh6wWbTatcGqynDoW6emEjf3Fn4WXTMj6Mrs/uoY
 Q3d6L7+lbjmMXy+9kDj/iCjhyyeoam+1t60QwU6MfLjLkU5EJpRrJswYePD1ibULrgCXF2emms9
 fpDjdvkWa0sFv5mC8EDF9CFlxfTU8pN2LQ+SF/qtF06ef3z2vJjqH1kC7lNxzWo712cmTqz7c9l
 bU8BBveI//STeCaDwL8b0jqUXjEpPLA1KIDE2QSLlpWj142Md7QVHGy4whKwicFUubn36XS+IBw
 cidi5lGs15ZLYjFXyr+oEkxTDaHeJiNBHp/TiY8hJoN/mWV0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX5GDMFmx2vSB2
 TbM8St312SW6Utcn5X6O5GpQdwPuicC8AjLtN+S6ggrD2gxxfyCfxT+Vg/3X2h5Dw7AaxZlzjX9
 Bo/Tk89Io6iaGc7krt902naZw8FTSiE=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b216b34 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=L5Q2xXFK3JrXYAvVyFMA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: Tl1vDO9Yu7m4XT9py6hKAWssRgqrampg
X-Proofpoint-GUID: Tl1vDO9Yu7m4XT9py6hKAWssRgqrampg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX4Y0+8NH1MVaT
 JabFz4ywBW373LbAPQqDYVG9WOIa7XtuB37zelAvjmpER32OSDQM45btjsfEFbCvsvQxHg6+Rwh
 3UhZZasOpfBW2zbnR2elD1FZ16J+Os7SSSC6EKnATFD/jY9Zv+o8/J0uLqueuAQtziO3tPsZv+P
 V6em5e1T3q9npMwJEea5AZzmZSM8I0QgSw0XHkxRGjcGE+h3nHAtDGUSysKMlJ2fBxDhGjj1u++
 vCLQV9XyxOYesv4bl3ujhZ9E09fGwB/O3S0V5qscZdrCzPOVpmZKtvzSHp9L4MSH1mvxaQc/OlM
 Pp7FXr2KZ127MWURq01q10kBBQYYOnQWo0qYV6o74QnPuxYbIKP0KYkrorgqe/UckJWoBEsLyac
 x2aZkmiSh9C2f6aHtLreHakJ0Kdz9xaQTYiF3OvxyiGroiW0rqMedwj3bMTSAvKYJ5mAaRaoZZw
 d1hWtWrVUUfVUpkbDNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150065

There is a confusion regarding the autoresume bit. Some versions of the
QUSB2 PHY have it in the TEST1 register, while on the others it is a
part of the TEST_CTRL register. When adding support for autoresume bit,
the code attempted to simplify the handling of those registers, putting
both registers to the TEST1 layout entry. In the end,
ipq6018_regs_layout ended up correctly defining TEST1 register at 0x98
(because platforms using that layout didn't use autoresume), while
msm8996_regs_layout used TEST_CTRL offset (0xb8) for the TEST1
layout entry.

Update the platform data to specify the register to be used for
autoresume handling, define both TEST1 and TEST_CTRL registers and merge
ipq6018_regs_layout and msm8996_regs_layout which become identical
afterwards.

Shikra uses the MSM8996 layout, but never set autoresume_en, so its
autoresume writes were no-ops. It now gets autoresume enabled, like the
other platforms using that layout.

Fixes: 891a96f65ac3 ("phy: qcom-qusb2: Add support for runtime PM")
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qusb2.c | 48 +++++++++++++++--------------------
 1 file changed, 21 insertions(+), 27 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qusb2.c b/drivers/phy/qualcomm/phy-qcom-qusb2.c
index 23a8e64972e8..35c51423e5e5 100644
--- a/drivers/phy/qualcomm/phy-qcom-qusb2.c
+++ b/drivers/phy/qualcomm/phy-qcom-qusb2.c
@@ -126,8 +126,13 @@ enum qusb2phy_reg_layout {
 	QUSB2PHY_PORT_TUNE5,
 	QUSB2PHY_PORT_TEST1,
 	QUSB2PHY_PORT_TEST2,
+	QUSB2PHY_PORT_TEST_CTRL,
 	QUSB2PHY_PORT_POWERDOWN,
 	QUSB2PHY_INTR_CTRL,
+
+	/* layout of the autoresume bit */
+	QUSB2PHY_AUTORESUME_REG,
+	QUSB2PHY_AUTORESUME_BIT,
 };
 
 static const struct qusb2_phy_init_tbl ipq6018_init_tbl[] = {
@@ -159,19 +164,6 @@ static const struct qusb2_phy_init_tbl qcs615_init_tbl[] = {
 	QUSB2_PHY_INIT_CFG(QUSB2PHY_PLL_PWR_CTRL, 0x00),
 };
 
-static const unsigned int ipq6018_regs_layout[] = {
-	[QUSB2PHY_PLL_STATUS]              = 0x38,
-	[QUSB2PHY_PORT_TUNE1]              = 0x80,
-	[QUSB2PHY_PORT_TUNE2]              = 0x84,
-	[QUSB2PHY_PORT_TUNE3]              = 0x88,
-	[QUSB2PHY_PORT_TUNE4]              = 0x8C,
-	[QUSB2PHY_PORT_TUNE5]              = 0x90,
-	[QUSB2PHY_PORT_TEST1]              = 0x98,
-	[QUSB2PHY_PORT_TEST2]              = 0x9C,
-	[QUSB2PHY_PORT_POWERDOWN]          = 0xB4,
-	[QUSB2PHY_INTR_CTRL]               = 0xBC,
-};
-
 static const unsigned int msm8996_regs_layout[] = {
 	[QUSB2PHY_PLL_STATUS]		= 0x38,
 	[QUSB2PHY_PORT_TUNE1]		= 0x80,
@@ -179,10 +171,14 @@ static const unsigned int msm8996_regs_layout[] = {
 	[QUSB2PHY_PORT_TUNE3]		= 0x88,
 	[QUSB2PHY_PORT_TUNE4]		= 0x8c,
 	[QUSB2PHY_PORT_TUNE5]		= 0x90,
-	[QUSB2PHY_PORT_TEST1]		= 0xb8,
+	[QUSB2PHY_PORT_TEST1]		= 0x98,
 	[QUSB2PHY_PORT_TEST2]		= 0x9c,
+	[QUSB2PHY_PORT_TEST_CTRL]	= 0xb8,
 	[QUSB2PHY_PORT_POWERDOWN]	= 0xb4,
 	[QUSB2PHY_INTR_CTRL]		= 0xbc,
+
+	[QUSB2PHY_AUTORESUME_REG]	= 0xb8, /* TEST_CTRL */
+	[QUSB2PHY_AUTORESUME_BIT]	= BIT(3),
 };
 
 static const struct qusb2_phy_init_tbl msm8996_init_tbl[] = {
@@ -212,6 +208,9 @@ static const unsigned int msm8998_regs_layout[] = {
 	[QUSB2PHY_PORT_TEST2]              = 0x250,
 	[QUSB2PHY_PORT_POWERDOWN]          = 0x210,
 	[QUSB2PHY_INTR_CTRL]               = 0x22c,
+
+	[QUSB2PHY_AUTORESUME_REG]          = 0x24c, /* TEST1 */
+	[QUSB2PHY_AUTORESUME_BIT]          = BIT(0),
 };
 
 static const struct qusb2_phy_init_tbl msm8998_init_tbl[] = {
@@ -254,6 +253,9 @@ static const unsigned int qusb2_v2_regs_layout[] = {
 	[QUSB2PHY_PORT_TEST2]		= 0x258,
 	[QUSB2PHY_PORT_POWERDOWN]	= 0x210,
 	[QUSB2PHY_INTR_CTRL]		= 0x230,
+
+	[QUSB2PHY_AUTORESUME_REG]	= 0x254, /* TEST1 */
+	[QUSB2PHY_AUTORESUME_BIT]	= BIT(0),
 };
 
 static const struct qusb2_phy_init_tbl qusb2_v2_init_tbl[] = {
@@ -288,7 +290,6 @@ struct qusb2_phy_cfg {
 	const unsigned int *regs;
 	unsigned int mask_core_ready;
 	unsigned int disable_ctrl;
-	unsigned int autoresume_en;
 	bool autoresume_disable;
 
 	/* true if PHY has PLL_TEST register to select clk_scheme */
@@ -313,7 +314,6 @@ static const struct qusb2_phy_cfg msm8996_phy_cfg = {
 	.se_clk_scheme_default = true,
 	.disable_ctrl	= (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
 	.mask_core_ready = PLL_LOCKED,
-	.autoresume_en	 = BIT(3),
 };
 
 static const struct qusb2_phy_cfg msm8998_phy_cfg = {
@@ -325,20 +325,18 @@ static const struct qusb2_phy_cfg msm8998_phy_cfg = {
 	.mask_core_ready = CORE_READY_STATUS,
 	.has_pll_override = true,
 	.se_clk_scheme_default = true,
-	.autoresume_en   = BIT(0),
 	.update_tune1_with_efuse = true,
 };
 
 static const struct qusb2_phy_cfg ipq6018_phy_cfg = {
 	.tbl            = ipq6018_init_tbl,
 	.tbl_num        = ARRAY_SIZE(ipq6018_init_tbl),
-	.regs           = ipq6018_regs_layout,
+	.regs           = msm8996_regs_layout,
 
 	.disable_ctrl   = POWER_DOWN,
 	.mask_core_ready = PLL_LOCKED,
 	/* autoresume not used */
 	.autoresume_disable = true,
-	.autoresume_en   = BIT(0),
 };
 
 static const struct qusb2_phy_cfg qcs615_phy_cfg = {
@@ -348,7 +346,6 @@ static const struct qusb2_phy_cfg qcs615_phy_cfg = {
 
 	.disable_ctrl   = (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
 	.mask_core_ready = PLL_LOCKED,
-	.autoresume_en   = BIT(3),
 };
 
 static const struct qusb2_phy_cfg qusb2_v2_phy_cfg = {
@@ -361,7 +358,6 @@ static const struct qusb2_phy_cfg qusb2_v2_phy_cfg = {
 	.mask_core_ready = CORE_READY_STATUS,
 	.has_pll_override = true,
 	.se_clk_scheme_default = true,
-	.autoresume_en	  = BIT(0),
 	.update_tune1_with_efuse = true,
 };
 
@@ -374,7 +370,6 @@ static const struct qusb2_phy_cfg sdm660_phy_cfg = {
 	.se_clk_scheme_default = false,
 	.disable_ctrl	= (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
 	.mask_core_ready = PLL_LOCKED,
-	.autoresume_en	 = BIT(3),
 };
 
 static const struct qusb2_phy_cfg shikra_phy_cfg = {
@@ -397,7 +392,6 @@ static const struct qusb2_phy_cfg sm6115_phy_cfg = {
 	.se_clk_scheme_default = true,
 	.disable_ctrl	= (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
 	.mask_core_ready = PLL_LOCKED,
-	.autoresume_en	 = BIT(3),
 };
 
 static const char * const qusb2_phy_vreg_names[] = {
@@ -687,11 +681,11 @@ static int __maybe_unused qusb2_phy_runtime_suspend(struct device *dev)
 
 	/* enable phy auto-resume only if device is connected on bus */
 	if (qphy->mode != PHY_MODE_INVALID && !cfg->autoresume_disable) {
-		qusb2_setbits(qphy->base, cfg->regs[QUSB2PHY_PORT_TEST1],
-			      cfg->autoresume_en);
+		unsigned int reg = cfg->regs[QUSB2PHY_AUTORESUME_REG];
+
+		qusb2_setbits(qphy->base, reg, cfg->regs[QUSB2PHY_AUTORESUME_BIT]);
 		/* Autoresume bit has to be toggled in order to enable it */
-		qusb2_clrbits(qphy->base, cfg->regs[QUSB2PHY_PORT_TEST1],
-			      cfg->autoresume_en);
+		qusb2_clrbits(qphy->base, reg, cfg->regs[QUSB2PHY_AUTORESUME_BIT]);
 	}
 
 	if (!qphy->has_se_clk_scheme)

-- 
2.47.3

