Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512253;
	b=CoXPlfYtje0RTHKJlj0NUjFUDHD0TSqbtDYfZMhAYPrmpER/wZdHhBqV2gMtdQbMg0HZ
	 QtS3eB8ygVScrd2hSwZO5ak0ASUltT4V3e5DoyRa5HUj8EPAbqgUhvEBYgxIEnxTp9RhC
	 lstwRwJh0IEMMCij3VzAGms27AI99lOsg3seCx/Wb6Z0CE61YoWnnku1dSdup/Ndja/dY
	 4oxpHexZ+Xg4jzoO76wuLCHs2YMzfZobLGTfU/vPmfJPyKj6fSXvjjx0VPebM65RnoBp1
	 EEvLl4aenAfbZ1lQG+DWTRGH/iVNDTfrvx4KlA6t7f+zTkLvjJYaBjgAM6vlQcYWkgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512253;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
	b=Fd1XFJBQ5igjD2VBiFxHWycrmm1k2wUfymX3DEGMI8/mbfX41Cs5BpCZeK1sxFXjL5Y4
	 TKy8cQGGMV8swo8wJXcKuWY4OXKTAc9X95zqpX2FLMLDT9+iUlaMl377md7vPQ3dPfOMV
	 tMv8xrDW9VzkIuuF7q6sMHohVm6FG30g3TKfOFwXy0iJISZYm581S5J/DsFZqjeqVBDqq
	 oSvka+qDB+QaZEqUoKppBJqmVMGvf2XmQOPeu8ehbwqdffFXX3bQRF7VT29Gpvx+3TrWx
	 GFDZDaqM1ijFECP4abAC3AbB+hIytlH4qftc8HXGEpXP9Q6AGq96yFbQYeIjXXGx6AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ioU+0V/l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gZzh/PX4";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE577606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE577606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ioU+0V/l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZzh/PX4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQP9n2912881
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=; b=ioU+0V/l3bAQ75fL
	gGkjRTssMqT3xGowOGUwZ4dkgrGmhEJBznvUbh/gX+4v/TZbOQ+HYFZ95zZNmvpT
	d+ExdmDvf9wAvqTfuc2iktsoZDosHOJHBk6PLAB4y+60dFzBN03JlHlKhwROq2iC
	DnatULgIZh8kYwcRwy0p6Y65Cz1RkPSqPa/8I7r7OTD+inBQCnjCezzJNFFbmRUr
	OhLNH4RFnxZPL58zCwgBX1HSaplLQCOLmgEyL1Ki9s8xTHYT/oKmVapVwLbhHl5F
	FiSewIvOZtdo4uEwfdVr4Hvjbc4IaO6p52AMyk/tKU56twLhFYwp1Nejq424haye
	4rs8Fg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxmame-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:32 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce19537cccdso395032a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512251; x=1798117051; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=gZzh/PX45+YAl9k/jrdDKHED5yyT+SVM9jfnUi+kYOh1KoZkWSyZd3byTWc4pnRQz9
         NqbdDbvrg97a1tBKWDsW3KLNzmGRlrPSH64696UiOJ9qCJcehM61IBKMi0+317FvBV0a
         cpF3+W5efSXnoq1qi7xyqvs32CEXjN+DHmVrOzb8PhHLd0tlcP5MFrF+thl89QtVE82z
         10F2+shTVXSNhNz4R1acApwHuyjieDOjG2wIabDczcA61H7EQoiv/3HQ1GprGPVZZJbB
         xNeXT8gyX0Jk5yS0g2nSEpQasUalFRmgrYFIaN+fLGdJDIWufJVMOgt2VVgbIC0GOFmk
         ukjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512251; x=1798117051;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=ueK/ZfdjVjQKkebbRFZ7xTnk1nn8qBESrW3kD0Va24vIwm9a4KHW3azgGfcRUTXplh
         ujcthHK3KK+GMDz5uFpuw1uOknc8fx4R4MhxaBc70NtkZRQDA52IcTm/YK0iq1sDJ8sw
         0hztblJWj2/hvfmdnSl/PnG2M/XtycpAVlzV7guAOKSlq7ba2BuTRoErXMsry66mlhld
         ntf4OISsTwmUFhPje/c+gdSDRP/jY9HOYfC+VZnqaOmrXh3ig1zau8dLPmvd9xPZkH64
         tosRo66EMZXvMnlYz+yg8Yk9ixwsn1hSy+4eTcpU+IHANfNOxT+eOMPMyzm+G52bSRg9
         1wvw==
X-Gm-Message-State: AB4q+uEx4uMI0sh03pj+8d+XRU1JWpmthkden7yaxCE5O5OxsnU7lUNa
	7sh1L5kjDe1lea0cN9nhbqufD5Hv+zZhWP49zWO7mwG9n1cPqf4I/3/wl0iEbZpYu9ArYh8fgTl
	oFOwpvo57ykCpEoztJlFGXgvxWPs+IWF//SDiGyhxE4TFrwrznLfdg5ERxp1nGAd+on4vRJ0mRH
	qs
X-Gm-Gg: AZFdTZdVDQ74dbk682ITKEUnwyDBAkJeQ5B5fTkg0rUPttiCIcyMDlPBlzrCHe8mEld
	VC3bapN2NIR1ohnmf9aHzdsQaI9zBdfRoeb5wUNbYB4ZxA71sswiFjFbUdrFgV0gU43Y6MpBP55
	NG+SvTxgiETKwdZdiVX18e1JTnLU9XdWXR+vJgTnTBPXnd6+KJcHDiBY6gKroghvCAixbz/9Mnn
	nXlJeIPkmzftBffN0EYeViUJaV4T4pBOdwKhvCDCMLN4sf4FJICBx6M6HHxormHsATccFTKESN8
	5+CxTG2+qi6ghMAdSTNCKXtZGHojvrGxSK/v5iSyVljI5tIOXsR7VVoLhVqiAkxCoy6bewqZcZe
	G0DetTBK2aY81F3UbUSDn9eRo6rX8aBCA0aNBAsvA/npQM6wssfmsfzWeQxbgsc8RdKWJBr309+
	vW+fU0P2C8AAg=
X-Received: by 2002:a05:6a21:8a8a:b0:3e2:490d:5143 with SMTP id adf61e73a8af0-429e5fd5d70mr2031238637.10.1797512251033;
        Thu, 17 Dec 2026 04:57:31 -0800 (PST)
X-Received: by 2002:a05:6a21:8a8a:b0:3e2:490d:5143 with SMTP id adf61e73a8af0-429e5fd5d70mr2031205637.10.1797512250574;
        Thu, 17 Dec 2026 04:57:30 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:30 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:04 +0530
Subject: [PATCH v9 01/10] phy: qualcomm: qmp-combo: Add DP COM v8 header
 and fix register layout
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
Message-Id: <20261217-glymur-phy-v3-v9-1-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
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
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=1983;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=c9//bfZr9Uow0a9Q0D7ijfwg9PxRpKF/OsD8HQahXZs=;
 b=tEXz4AzvV3Y3fh4aw5LTn0QyszNSTbw811fYjDXcCrbPMUdKaqcHtrBN+zISk0eSqOWdkcG/Y
 GmOAP4pMy3RB44mZQ2bDVObFXZBnIk6thkYLk/6ax55LnTWSW2Lhqts
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: 8RnC6SGDCW2yjK4hMun_T8ynpGzveQV6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX78pfTwagaSxh
 bUk1I9GnQ3i8ampjJQXBvc5WrRW/BJws7PxiGy+0LNtG28ZRU/SzzV+AQ+Ri4upenKLRQU2b7CR
 YKjomK/8uUOw/euv7xbfoJ2jIcp8GUI=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23dc3c cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=uxOsGGhB1PPybffeXOwA:9
 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX7NvMW0B1eNZo
 LeOIP8bT216746ehTiWRnzJQuGkgkLIIoLgOiEFzlAcQpQMDzv97ymUI7PAdG1b5zsqz4aXLlHE
 O89T3zlNSo42gBMAyl8X2/3GnYe78u9KTkrCL4ROHaYe+lgzqRej0cbvsLSIDw7pKCMOScubo3H
 iY+zhpl4u7HnzN7yFWWIW8tO56Af+NY7c2o6TC3LzCEaaKQWNYGuVotzA03telaZOlKabjD8BHI
 7CNkWe/GzA1G3sS4MssMYEwecw5Cdl2LYLbXnDPnpHLCGcBHux6Rac8FuiCDDA352RzsRcC99TN
 EEs4kmmy62pUkeX4WS9OkruuYwUCWi9/iQabFgTr0HEMldgmz1u/uBqhxs/8wyZyL9bx3KdUiUa
 rfMLXPn7MO1ECRqGls1DXNyGXSZTgyCw2xqs/nIrNX8h8NAG5fVLIIPJlFYPjRo3ig5sjGv1iab
 yQaNOZObkJkwV0L/iqg==
X-Proofpoint-ORIG-GUID: 8RnC6SGDCW2yjK4hMun_T8ynpGzveQV6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add the new DP-specific QSERDES COM v8 header file and update the
register layout to use DP-specific status register offsets for
C_READY_STATUS and CMN_STATUS registers.

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index cd3b30b99335..80a909fcef8e 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -52,6 +52,7 @@
 #include "phy-qcom-qmp-dp-phy-v5.h"
 #include "phy-qcom-qmp-dp-phy-v6.h"
 #include "phy-qcom-qmp-dp-phy-v8.h"
+#include "phy-qcom-qmp-qserdes-dp-com-v8.h"
 #include "phy-qcom-qmp-dp-phy-v10.h"
 
 #include "phy-qcom-qmp-usb43-pcs-v8.h"
@@ -328,8 +329,8 @@ static const unsigned int qmp_v8_n3_usb43dpphy_regs_layout[QPHY_LAYOUT_SIZE] = {
 	[QPHY_DP_AON_TOGGLE_ENABLE]		= QPHY_V8_PCS_AON_DP_AON_TOGGLE_ENABLE,
 
 	[QPHY_COM_RESETSM_CNTRL]		= QSERDES_V8_COM_RESETSM_CNTRL,
-	[QPHY_COM_C_READY_STATUS]		= QSERDES_V8_COM_C_READY_STATUS,
-	[QPHY_COM_CMN_STATUS]			= QSERDES_V8_COM_CMN_STATUS,
+	[QPHY_COM_C_READY_STATUS]		= DP_QSERDES_V8_COM_C_READY_STATUS,
+	[QPHY_COM_CMN_STATUS]			= DP_QSERDES_V8_COM_CMN_STATUS,
 	[QPHY_COM_BIAS_EN_CLKBUFLR_EN]	= QSERDES_V8_COM_BIAS_EN_CLKBUFLR_EN,
 
 	[QPHY_DP_PHY_STATUS]			= QSERDES_V8_DP_PHY_STATUS,

-- 
2.34.1

