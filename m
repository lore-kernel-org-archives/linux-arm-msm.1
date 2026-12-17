Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489404;
	b=oEs65AYlmytD3ZXAGtCo9Xk7nc7+z6mbHyR59ZCT2+BDZoCHwfdOqiRb0sHDyjjTTN9K
	 TFMlgUIKaQZ0DhO4+IuLzM5KWApnD6JXFsVVsZlrYRWx7IMevXgTxL93mh6OY8Xfkuh1o
	 wCRx2yWDSbp5mkzT8vKvK8ox4fUqbvNSBPFhW0RTg87InCXQz/9/F2kAS3cNHFRbCFhlK
	 TgQF6O9VbnvhG2HJw34DYzSw5Bi891VP/9qbjKw7uan648FlVG+XnJm/goUWXIPaswAC3
	 YpoWtw92MaBLA/6IbyXZr668kCRK8nXoyO2zNSL8ROycOewIt9rXV72Ifvv5VT0ZadQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489404;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
	b=JVRsi5HbOfNwHxU/81QPKzZiK7JxXxQXz89fm68Ao9j5fCKh+YXpoV0koSUp0GE17hzu
	 USauZgDuDkH+YMSBVZjh4ZHWjpCDJPG5uqyvW4rjyf6YZYrp86hKc7yHnrGXV2dI5EfcB
	 8wmrzjV1ffrzkg0UEckJe1h6lbLED9h9O6iDU88FotrxOQWN3i9Karzo9n9bNJBH/+py0
	 7bZ4qC1OtPsAGkpI47lR6DgJ35cI8EnCeAKEdYdFaEkIh1LVcOzrbcWSLhiUIYNzekQ6M
	 cwqBYk/3+kj67ImqpYodoX7jcqUEgLBUHU9ZZjcZxGRgOvVVbZrLlkUE2xYesvDU9nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BjpkTqny;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e8Gr6Igp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573FA606A32A
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 573FA606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BjpkTqny;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e8Gr6Igp
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b63D3584216
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=; b=BjpkTqnyrnnAg1cO
	8WSrqrUyXycEPSVtAGLSxdZmpcX5Pee7eM7AY+xpIfAZn/BacloqhaDvYVsXB5dA
	sjtN/64D9vWC7pH+UCoXHB+KJzpYRS4PHF1eZhdTcC6d5KzwGMmUoqNwkChQJDv1
	CWBOiMBmUeVpVeaBq8mPR/+ZkmJvp1wKSd9x4fijNhLd3bWJMpYicX5EME6dKJZ1
	nYo3STGEy3xxv7AYsE0Urypg1L4HdsQFYyW0TAa+gv6to1/cmCtP2sWhb8Glqayh
	lzfrcbMAWv9DyMo1PeFyTLKCuRZWLPvfoAhwpd533stB9OjFDr8dbzaXI6MSMf6T
	Dz9GXA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse74bum-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:43 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f540ba08b3so4524535ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489402; x=1798094202; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=e8Gr6Igpv7cc6yQhHLw6uuQQTP6Jgio1pOLAVB08QaSoxpUMNMoKPi6RjnqF8zQtXT
         6lCjb7rZmJzXoeDkAHgRlhm2PQftcsLNjD1bWJSJ2FauXTu2uPYAEa+vIGJZH1rjSOfq
         E2oHeZtpKURCvoVqTXZEJf6BBK3mmfh59OnC3twi26daHYbtbmLVJ6aBy7mQL70o3uu2
         POKexILjmaSKF0Q3Ak16D9MaHrPea9RmjhlXqUXFy/vLK8itkVdofztj0dFEWrG6K3QA
         Xotg9pMPVswPzX1rab7Rv4oTt1ABTcANoI23RAFt+0P1uQl79x7jc0MI1GDZpyE25ur6
         9qBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489402; x=1798094202;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IYSLNTyJJttJBwvYE7xY5KqG7OCbwprORvx4irgB69M=;
        b=KWBmxhU9Ookn+xQBwhiHBoTh1a637wqpO4wEY3rV3R1tYKDx9WrlDPtpFAwBzlATDM
         u+k5NdT08ny4xurBP5FMPBFDu16ImXTNmJC9E3QOv7FSznPGOe87bTXyhGwCuHzIFAfx
         82sg7Bmh8f4S4C+/3mkIMhNAmoecNezBSmH4/ImEHCDvvyoWj3ViGX3e5bM2wLvA6YqZ
         9cq9Ot0vSJaOHV6Q7SrTQ3cBS7GmABkKPe+sy1lxIzyFsogEsu03YVaV5nc0725L/eox
         ft1f9plLg3YEqqq0SrDSxhHcvHpGk8dPUfPVV4Bj3pa8a3neP3AWcKDi3Ysg6zBYkVm4
         29MQ==
X-Gm-Message-State: AB4q+uGhxSkOKPHbYCcfUVDP4NUA9ind/CcvQhTRlDNzgVoCjCnZDnaH
	mFvGP3/84+WdMpc89iNc8V6RjePCKimElrJKr9/HsPZO8xw8SlgvfIXgL3HgMqNaJ9zJmxdFj0A
	h7EL2llNtobelNBZpuW/47f18Wg0pKIA4woPsndF6dEs+k3P2aROpLo/wllUN3cA0FnET
X-Gm-Gg: AZFdTZeWhwcnfil7B8j6D9fxxWCLpwUlJzILJqfq5e+D2ezfWXZ4mckZ4wFHKkGY5xj
	M7dtdGFjauzMH89MgU0zfb4KrpONppG4QienpqwGbdncoXHviqHmqhiMeG5duLJSxhVUW1GFsMi
	gFnecIfvvexCmdfQwquYM1un8DN/C85e4U2m72F+aPH/877ELe+OwcxNsRyGBUky7Or3+XltuNW
	96x79Pbv79Zhdco+ckqxuhWm3bLEExAhovdMsfhur5zYitdokTznJqazJN0Wzv8bHsao6QvPhOu
	C8jSGjZTKwB9SdHRpJasNfRiIHduvO96wWpvzwA0hD5w4kK/wuwNdUU7d2h2TzyOJqhH6ZOPPsk
	2vt/Ex/fiFwiW7rbOuJpqwqOA6cJmE1ln5zyO4+os0z3s2BOPvxdr+4Aobw4ez2v4q5tKP+n2uT
	Qr1oYQD2aoG2M=
X-Received: by 2002:a17:903:198b:b0:2ef:e044:290c with SMTP id d9443c01a7336-2f548fe73bfmr8663555ad.25.1797489401862;
        Wed, 16 Dec 2026 22:36:41 -0800 (PST)
X-Received: by 2002:a17:903:198b:b0:2ef:e044:290c with SMTP id d9443c01a7336-2f548fe73bfmr8663305ad.25.1797489401372;
        Wed, 16 Dec 2026 22:36:41 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:41 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:17 +0530
Subject: [PATCH v8 01/10] phy: qualcomm: qmp-combo: Add DP COM v8 header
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
Message-Id: <20261217-glymur-phy-v3-v8-1-404b959b4d03@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=1983;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=c9//bfZr9Uow0a9Q0D7ijfwg9PxRpKF/OsD8HQahXZs=;
 b=4QDz13WJxpV4hYqNOvmrfV6vMDc1yrU7r32/bRlqBP4XvXZPmhLFnqD2EJstcFyJ3CDIl6pcr
 jgaJJ1FS+AlAmXze/k6noIC0EEjh34bK7ERhFXsSd8cQn+r5tUvTn2Y
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX1vOP3Ikt3v8c
 hkQDbpj7JPovY1hylA/dsxma/QIDr6ZHXRIwMsBPF6s+W5fznRE3LHk/RqRz+2dGN0Srct2ebGZ
 mIHOknNdJPtC15UraJU3MPSnzK2VOxY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXxpNOmjSoRulH
 hkuogJkG6ToIjWXWrIy5klHzd1kYgTEwBPAGf4gkyZJaVEXUoSSvIxf1d1OFOMJDMCD1JQuHNIr
 mmLgtpF7rwNjXO6XZP6/MTWdvnnISLNsj46Uy55j3RnjKTp0qX4IDQ5Bj26sqXNE5qMJ5dGLbgH
 4dOMEU18wgwmf77hKeDnL7zqxGijzwYdqfn//gq7A9Zgphp+AEPw2JQVv8uINq/JtLdFZUVlCZr
 M2FZa2M4e38WfGZvOFU2mzLHYPGnf1e0Q6MieITWFpdUSLlKKBmbl4jTwgGeW1zu6iMzoPtSlIG
 VhzLjmpXXBKJM4V7aaqahN584PBR4c/He/+eO2tFn+iCombKMtrGdPeBUv5QjzewZjoSyqzNtO2
 pM2M6eFV6w2q2bZLKckWR4KOH2GvpcB4o6Cgpj6myGejzY4I3bx5BKIXNZsTr6i7ugcXKDBoUfq
 dJodHTLsRFkm3KNjynQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b2382fb cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=uxOsGGhB1PPybffeXOwA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: Pd21fySzkE8nBpcD2UBZigYhjOToaG0D
X-Proofpoint-GUID: Pd21fySzkE8nBpcD2UBZigYhjOToaG0D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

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

