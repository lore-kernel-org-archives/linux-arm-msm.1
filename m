Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205693;
	b=pUoPnb+9iFy0QxcBfZ6R2oxmHmz13l+A1FJO3tsRPiqtYCMuSnfqNaDQQMbhvYlF4eSk
	 tRejWVaTxnQe8Tr8bSbmUblEwb6YAjT9ZMu5O7MwXZjBSxA+jlMarAWNiTmr+00ao5fhN
	 7oQkeBnFGx1DdoBACDb0/ez8o/G8KIBjmqGAOcCC4JLf6WruDDmHIWVUIDJDWuYdyuB8C
	 Wt2S0bGL9sgF/fBZAFfFIdDuE3qK0cHOc8GWKUxwrqv1qTh2CtPrtHF6Z/1OggtCd74mD
	 TaWq1oUZbYFThYuLoLRrbtTtJ3yGD0WfB+ull0qfJELVVppMD5b25BqsQLf8LbpRq8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RQsc2gjOvGVsQJ1QskOJg07UZlYuYkA5E6LV9TjFMq0=;
	b=l2Q61AEc1HnqKafgB7F4wj3hOGqEFPgjRktVrvnO79srkxlhKv0Tkv5mdjSkE4iHT2ku
	 WLhAIqBqGzQ//cgbDy0tU4MynyWmVBsbN4cYfmjkyKRKXqlsS1WWr8XsCpYkjVLr6b+R8
	 frK9zH5fWC4exAQNBtPpmJ18u2JCaZvtfCfqkxNSAWD2UMYB0vtPO+XwC1XUVA1nud7X0
	 rwnazqvW4sWev56LJG4bEkTrvh6effwPxBzqvzKVVHBa0znQRAY7dGWEzjfn+Z2I+8x/J
	 7of6FqMwyccQfNeZdI2g+saSRAETMdjWPp5Fcdujbn9xFrN0uVG4qZVPWAm2DKp30Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d522LxtW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFzsdDic;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B9CA606A32A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B9CA606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d522LxtW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CFzsdDic
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8Tj3684733
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:01:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RQsc2gjOvGVsQJ1QskOJg07UZlYuYkA5E6LV9TjFMq0=; b=d522LxtWJqGFqaPV
	BoGSS4Yu30RFdSXzc+SDUMxu2Rqv647YEBDeq3MVQuZIXGzXyYtqzKG7EVb9GKZ1
	MyRugaDpeEKJaHRMAseK/5DGflh2lFOMNQVi1KFxJXjVSZKOjXJAQ+YZRUO8Ad/m
	VYKbCRcemSIvJqAD+WWwv3kFCx+PFlYt0X8ekqbYaTb37DRwn5bgPe1ZKNDPhm5v
	trGSsvn26kk8VnzRAIsADCmfpWnJZb8c8imi9qu/+mNGpoEjE1rvPxwtR52l+xPu
	M2+sJrV/U+9Qc8J1PwbooCuxk2WFKq4LYZQq23wOf0CS0y9Idg8UHqZpJa2ffR8i
	fyUj+A==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b0cv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:01:30 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92179251e32so133607846d6.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:01:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205690; x=1796810490; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RQsc2gjOvGVsQJ1QskOJg07UZlYuYkA5E6LV9TjFMq0=;
        b=CFzsdDicc31Iwd0bFaySOGIRJQLNK+YybnSTITIlg6KXFat4IUmnbejvnSYcP9kzTh
         rGrNg6pnk15WSafuJ+s05yPPUNjneoN09eMRP0t8Xz+3LCEEBlQcqKjdjvs5SCBH+5Vl
         rXM635Thwu1b43EdBLnj3LrR6QUTjogIoScNgBRAfGLu7HPXEgvbu8nrqLQUsZFJ0wfH
         omenFqGBIn1vigzY7N3r4pHccGNI0fkS8j3uDbiCLKaz//7BsFgPPBBUJK3Ae667eF7m
         iqmUqL9l5/nhbaBesrKON4QRtqn1XwKxNSU3Haej6NkYXoS3biPD/xEHJSPOXV2ynX/5
         +h1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205690; x=1796810490;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQsc2gjOvGVsQJ1QskOJg07UZlYuYkA5E6LV9TjFMq0=;
        b=i7s5HQUuQv+fbVag0Znm1UlljBZqd8unuQJlck7qmv7PppYcsR417GFs3qMYUKaNeo
         gmc6KPBp3a9UteIASH9OJUDLCWvEv0+15N46HF9A0LdzLDq4zKvIFWEDDxo5GMCkmAcH
         Js5iPS6TeX3dsViFVShY7b6uLiZYOpdGqbojMZde2NULyEG6a62ig/oaY/Hv1uri0F4s
         AAp2/1pI0rymabnhHXqEo52zjVzYfBfibkrtsXMJnFlnr+bSrdyA0BZSdqR6dDR8Hqiu
         BxSphwi4erxgDOPwuGs3jBExWQ2kTNg44CH6BmEF9uTFFReikMsfDSjsec9Se9U2Q5LV
         MlBg==
X-Forwarded-Encrypted: i=1; AL+hErHOzGpL/bgKVU2GnqodeCPkP2AH12aYGIX5qZOtytiswUXL35+SLsL5fVhoBMci7UCbB6fH33PUcjEjbtu7@vger.kernel.org
X-Gm-Message-State: APuU4Z9LQfXB0tpmPuzYnCAeWF1YXis+yFuP7uWD/ZWQgnXnQxskpfrM
	8dYZ2Nj3puEYtZCSh7mnN6m5BSO18wIsQtcfyRPD/i7AAjvcuciFE6yHcW1Sqi6mLi7oYYlL5TV
	/o9G3v4NbIXB9vapDNy1EIo46ae6uGPdELdi/sE7N5yMsArdj5yCm9CArYciZHS8+934J
X-Gm-Gg: AZFdTZd2s1gza8NnzX+mknG/qpic5u4ccmpBBuLiFyHhKSHriStpMAnmFrqrDSOUEfR
	gqHCB6b/pXy7h2rg+hlO6+V272ewdKGufTI059yr3ssYH9+8Tl2YGL1r3ppKmoyjAIQhMV7uT1y
	9mitAK7v/vUEwI38bLPDzzmjIZe4UbdcgwTMmCiy9ds0yI/v4mSoKY9J8GKDtw4suyTAhiegrqE
	L4lRDsTXC7M4IwSN+/xmNE2/lVYk5axMsDuyvzGGrFJLhyr0CJLoUvsx6ch3c4xPBSKQs45tg54
	pFAnBP87U4QysHdwtBVx3O6Lpyn6nTVgq+wPjOubIgweBjT/VPtRES89OEk/0nzB/qLk1Oar5wu
	AEocM7XAiF0m9Zhai/ejYoPTIwKlpvxWKPye3twAB/CpTYZGTPqzQ9o+faJJiLrDZ9dgdATbxBB
	b88+Zn8K3a4tq5Ly0CjEyUvU12FtHnVEXD1wP+Y+vI3w==
X-Received: by 2002:a05:6214:5243:b0:921:98:ab59 with SMTP id 6a1803df08f44-92134b28bf7mr766047506d6.48.1796205690181;
        Wed, 02 Dec 2026 02:01:30 -0800 (PST)
X-Received: by 2002:a05:6214:5243:b0:921:98:ab59 with SMTP id 6a1803df08f44-92134b28bf7mr766046896d6.48.1796205689585;
        Wed, 02 Dec 2026 02:01:29 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.01.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:01:29 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:43 +0800
Subject: [PATCH v8 11/23] media: qcom: camss: Add TPG support for SM8750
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-11-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=3077;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=4hamhGtl1Y0kpbdW0e28RhZagW4jo463f3zeVQGGznw=;
 b=fdAwI9nq6BBWvuB92pkvR7XadlXtlmpqE8S8K24WDGErM0o6UnOZMDLRbh8dZBi6IAF5AVHUC
 vd0X5Yy/2CoD9hLIe2wdllchnliqCV7CbJScMzhtW7fWNHZnKOV0HVW
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: oeAqXbXxjrKp5sdDCbdFDOXf4NCLDcPf
X-Proofpoint-ORIG-GUID: oeAqXbXxjrKp5sdDCbdFDOXf4NCLDcPf
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0fec7a cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VtpX1Wfq1oSUGpXdhv4A:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX5myj4SKtMKYj
 v3hrjNRx6twbfTX575eMhfAzIl14myZDZyU/G36Tmkl5EhVDaygubOUM0ZqtULq/iJWbOYekhWE
 UXAi29ohhc95gisD2U3dYlG8H4PYdYTUlb3PHAVXezudqzV1NhCYeEjlwGQBtHoo3szD6WD3M+v
 4gAGPSogn+fGrk2JyzfMU/IbxM39wEs7VNKb/gG4EYsLmpIluJnMaDdt3lg/oFkJx5GHWWU5Aj/
 yGdx9Vu+EZteBptayXNnaeioywo199KFAJRS4PQBMK2vrqlyp1WjJM/Pj+oK56QRf2kk2dxMuSP
 3G/N5djFAD2dP269w2yGHs0e1lwnEEnTIXjR7MQzYjIibLHEV739DJKmTEx/AngfHHO22Oqx+lu
 +6I7U86biMIWV/zDJb4QQS2tVzoJ4cjX+HkGvraJelZolkx8zowu6RL04EtdW+eUk8JwZIUK8PH
 NJJkq3RRSf3ePperhGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX0p2l2CtrRR23
 kuiMik3hTIHcT8wUQWkTw2uft+hxAaduxbrry7Rir4Re9P426pRL+bp1CpYAmoax8uYQZhxvfWa
 Eysc8LKhEcsHmK3H+xCoISdcBOZk7W4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

SM8750 TPG is hardware version 2.3.0, which the TPG gen1 driver already
supports. Reuse the SA8775P TPG resources for SM8750 and add the TPG mux
selection to the CSID 980 RX configuration.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-980.c | 16 ++++++++++++++--
 drivers/media/platform/qcom/camss/camss.c          |  2 ++
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-980.c b/drivers/media/platform/qcom/camss/camss-csid-980.c
index d7e1c72ff41ca7bbb4c4010f9f2f9a3c24777532..3228f76baedba2972402ec38febfb80dde8bd9fe 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-980.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-980.c
@@ -6,6 +6,7 @@
  *
  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
  */
+#include <linux/bitfield.h>
 #include <linux/completion.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
@@ -67,6 +68,8 @@
 #define		CSI2_RX_CFG0_NUM_ACTIVE_LANES		0
 #define		CSI2_RX_CFG0_DL0_INPUT_SEL		4
 #define		CSI2_RX_CFG0_PHY_NUM_SEL		20
+#define		CSI2_RX_CFG0_TPG_MUX_EN			BIT(27)
+#define		CSI2_RX_CFG0_TPG_MUX_SEL		GENMASK(29, 28)
 #define		CSI2_RX_CFG0_PHY_SEL_BASE_IDX		1
 #define CSID_CSI2_RX_CFG1			(csid_is_lite(csid) ? 0x204 : 0x404)
 #define		CSI2_RX_CFG1_ECC_CORRECTION_EN		BIT(0)
@@ -195,12 +198,21 @@ static void __csid_reg_update_clear(struct csid_device *csid, int port_id)
 static void __csid_configure_rx(struct csid_device *csid,
 				struct csid_phy_config *phy)
 {
+	struct camss *camss = csid->camss;
 	int val;
 
 	val = (phy->lane_cnt - 1) << CSI2_RX_CFG0_NUM_ACTIVE_LANES;
 	val |= phy->lane_assign << CSI2_RX_CFG0_DL0_INPUT_SEL;
-	val |= (phy->csiphy_id + CSI2_RX_CFG0_PHY_SEL_BASE_IDX)
-	       << CSI2_RX_CFG0_PHY_NUM_SEL;
+
+	if (camss->tpg && csid->tpg_linked &&
+	    camss->tpg[phy->csiphy_id].testgen.mode != TPG_PAYLOAD_MODE_DISABLED) {
+		val |= FIELD_PREP(CSI2_RX_CFG0_TPG_MUX_SEL, phy->csiphy_id + 1);
+		val |= CSI2_RX_CFG0_TPG_MUX_EN;
+	} else {
+		val |= (phy->csiphy_id + CSI2_RX_CFG0_PHY_SEL_BASE_IDX)
+			<< CSI2_RX_CFG0_PHY_NUM_SEL;
+	}
+
 	writel(val, csid->base + CSID_CSI2_RX_CFG0);
 
 	val = CSI2_RX_CFG1_ECC_CORRECTION_EN;
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 5d1ec9ff8010ebb07c7a5af9e1b4abad7b274865..92793863fac09cb6b402da4b5aaa7fe7062ec439 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -6612,8 +6612,10 @@ static const struct camss_resources sm8750_resources = {
 	.csid_res = csid_res_sm8750,
 	.vfe_res = vfe_res_sm8750,
 	.icc_res = icc_res_sm8750,
+	.tpg_res = tpg_res_8775p,
 	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
 	.csiphy_num = 6,
+	.tpg_num = ARRAY_SIZE(tpg_res_8775p),
 	.csid_num = ARRAY_SIZE(csid_res_sm8750),
 	.vfe_num = ARRAY_SIZE(vfe_res_sm8750),
 };

-- 
2.34.1

