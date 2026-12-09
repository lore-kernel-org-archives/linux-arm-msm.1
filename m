Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806805;
	b=BwlRks58K3KQsngNdGzvGVYxlP0wNdZoxyo+amOumlmWHdCTsU7I5j6K3sUZw6kqrCKr
	 LytA2zOJFpwwfGYBNxOzUkRVeb0MnUlyO0hARk/QRcz29elRuz8KyGh8FHiEjStvXvdew
	 v6JWFzh7USIwL3gBgO0okjlrkKLWddrwqyA5uCfAvDU0fzVVT4EDkJgL7hWJYz277ouwa
	 V1iwwkT1j9FXzuDxz5YPL/ppd/FwFqoHxwwL1KjPxBbqGW15/9TZO9klhUGunF0qKr9pS
	 Nc5XGushKAMZAQIKoqFbhnNKwPc63Fpqo3QtDXr9+NKWr9z/mZp0scPVHOuOzOYfwvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
	b=22apwrIRoQr0WszKbAXdF0hAjYYyYJL/45Ca7KLm1WZd1PhjXWT77HLZD9LAxdso6CNx
	 jCcMIJLbbxVstld7W8JSWQJcgD+BhfCr+nkPhat5S+NHW91W4q6DzZluPWu5P7yJ0RtGO
	 kOH+p8oSTlN+jf/NIkdr0gC5KEjTwBQAvbk2PtQRB8gO2xWylxZpLQAit5NwRRQVrm+TR
	 ja/VfJ7Bhaib56zOlQDPw0nZJ9RpNFD8XsFQNlGPQ1o8wIIFGzJROt8WBlzhPaAvAafFW
	 uklpjM8COHtVxJt+iPZOGR7ATCNo+mpv28qVr4fwDzaCl1u50QERDFFqCDZpIKfnNgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMvrpoMG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cvyRrHyY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516D8606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 516D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMvrpoMG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cvyRrHyY
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97ZtqQ1929115
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 09:00:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=; b=BMvrpoMGyfOS6vgd
	adNAhm8n3xVzw0LG+I6w/Ai/PoSt+nl9Jk5S1j2/bRxjyKhwmMiWiryfwa32qmTo
	dOg0QMbLG4UyC6O7ViYt7ki+7N4XzHuLfu5xuXh6i/MDDlavJuBLLe4Ulsq3NZuD
	lcqPZaTLgjqa0HHsQWLmRpgOL/cLDf6EfL9yBfFK/SYqOGQcUvWB+YoXhhb7NYk6
	bKiQgs7n6E5LI/T1nAEpOAD/4PcPXEERbE1U5K0vYKKoMGZQnktmC9pT7lXiC+3W
	HcOzzK3pRilBxmVp1sagtmNCzZsJFrpOTjWkcFjqLeIN0x/kmDMEdHtJW6AF0jGY
	P+4Z/g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgdap-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:00:04 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f022026e60so7513415ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806804; x=1797411604; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=cvyRrHyY44DNcJqeyqJMWS35jf1k8HHnjHKT0UDCB5IfT85SmqJeWH1pAf6X+eUIlv
         neHO//pyIRphhub0kZ3wcdrVbAPdRssiUyzEMHpD9zit3VJUriR2mwoaxA/3wl2GUBjo
         DhgJDy+TU1RGW4pZxWb8xsVylnuOrqyoOwaIp8XkwDJqbMzaPDXzcBuUVLMiZMCp8Otd
         TwXPR3y+dcaM8ekrSxIOr663bexws70Dglz+t25wLSVM7Y7AhToddSMHCy8PIxkO0XGP
         1FvM2d1NKa4+o8SLlShERjG3mFZp7gpp2MK3yA0x52m74SkIYsIOK7ZwtxepWT95MFta
         +UoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806804; x=1797411604;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=qYqbF4Mg8EOrspMErmVD/jdXt/uMF3jWwQcGspWzFxOSD7VbbaPCU7tT7EH0PNaMY0
         sk0eJ5zpYZw2NOkgBBJTZHexhjFG4vQZ4ZQy4uL3+XcJCGyNz3yoJST9G7zS2d7bOGDi
         +GpMP0XzdG3iccE0OSiSCluC2uFti5jwXXvlL9xVjtH6QgbbD8qpYyq1+zExN5lAaUZX
         unIISZfgRJWYIvxK7WR4GbPgJ7aoOAo//oE9pBYhGCnIB5w2vBAyU8XleZS1UG6Szm2E
         G70k+MaShDhoCHkRZK6Irhd9MIOGQBI222HLpq+wM79U/RYMIuyzb/aHi8sL5TaPj/Ta
         z2pA==
X-Gm-Message-State: AB4q+uFYcZ4FpbYPHAe50I7SVggi3APA0O5CAQYsrGADIhRkk3ftfQVp
	7jygCW55xj67iYG8YwG0XivsbYafg9w8peAhMqS539wEd8ep14gi6zg+JHeaiQRUWn+3G39uybJ
	wPWWpO9wxDV9Yk7urDTRkWT3VZsYRWbYvZwbbkqS3xmrlmGgew7Dp5ZyQT3IvxQJn6YIE
X-Gm-Gg: AZFdTZcRvbr235C4jwkdypQh1KPOG+G1Lnux45CeGxn83sPLwGZvi1vqvpF0WsIcmhb
	0FLfHAvdhVvnhTQbt+ePp08CgjFPnoA6qCAijA5APtNqnBmr/Qj2dZrsbdkQD976rRgchkc2bUC
	aZlH/JSC3PGtAub53jzR6m6tkHou2RM69BvnesilHMuHgC3zJqrmGiNhXuTcVRES352jduoNt7K
	3LBvnuO2LMQCLVZCQ62V2rBpUZf1/oMb4Wuv9gOkSyjRHvHUZRvyD0TemjBE8hRlFxc4tKx5OOf
	NOktPfL1WoJbAfPGDlPHrdInm0S1iGkLJuEnaqTcmZtDvVDTkHQo9jcW8sZZyM+ivre0q9zM3Wd
	tVSVIX4Ehx2kaSo+A2HepuSXW7ODnDI6ULViXBnst9oU/YgBSfkRCOpMB7j/BxYd81uU/OOfLst
	Qd
X-Received: by 2002:a17:903:3c23:b0:2ea:10e9:7db6 with SMTP id d9443c01a7336-2f3fdf495a6mr40325475ad.3.1796806803526;
        Wed, 09 Dec 2026 01:00:03 -0800 (PST)
X-Received: by 2002:a17:903:3c23:b0:2ea:10e9:7db6 with SMTP id d9443c01a7336-2f3fdf495a6mr40325105ad.3.1796806803060;
        Wed, 09 Dec 2026 01:00:03 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.00.59.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:02 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:24 +0530
Subject: [PATCH v7 01/11] phy: qualcomm: qmp-combo: Add DP COM v8 header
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
Message-Id: <20261209-glymur-phy-v3-v7-1-f4fbde8755a0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806790; l=1983;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=c9//bfZr9Uow0a9Q0D7ijfwg9PxRpKF/OsD8HQahXZs=;
 b=5r7hDqOm623btC5PT9w14oWuBiq2DpoPYikDqNNPEpcI55nhICQ5SoTWC+0JpfUty3Rb/FKv2
 to8stT9GCgBCXrDLEuFZ531gTs6z9cLAWKaV0sCzwrHVDxqSvoeq22m
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: Q9oRLI0VE1p6URiRfV4PZIofWNZPmAF6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX5T2ADhSIavYE
 QF8anKoK5AGx03ruErixXeUA2k5Cv0w+aLwXRnXkwop0hD/UDE+0/wFmeYTD+Z/pmm8jSvKpZsZ
 Va1s1z3sdhos9mHqrdnP1e3gqeeWGR7uBr9NbPQ/ZdTTCncKPytuwX3J4EBagtFTqtRNGGkBp+T
 xyu5BGMWbjM3EQvU4pLT/jVOO9CD9WrHLqDvGbSzYjV6Fx0pObKwL18odrlZnCTbeSkUOlPaCOC
 1UwgywGKUG3KdNCj0ZGplSBBKbL5Y1era93BV4AI6rEAWs4eHHLSKHyqhilGfkJwn4TMSbWBuHl
 OyaINoOvax6ozAVBBPXD6kay3wiZ/aYY8tgZyGcrP1NTl24eXXTIyA4ahY642uSfwqqp81vVoH6
 LGqF7FNY2UlZJG5axQDCO/EZD8+CqkSaJoKc8xAOv/9y4scY9GDx6CEhqm2xvBKoKc+u6dY9Z2m
 H+ieajnwpJSO/ZE98Jw==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b191894 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=uxOsGGhB1PPybffeXOwA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: Q9oRLI0VE1p6URiRfV4PZIofWNZPmAF6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX1CgselxM6jTe
 Jb0FVEf2Dkv1P9vob2K3BGvRKPOJKrTiI4SK0n+FCfa1j6Rr2On4la0uKt5m1STfVeRRsQ5Y0zz
 8JYIXCvABriaAhx2xkziKARyFnrbNQo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032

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

