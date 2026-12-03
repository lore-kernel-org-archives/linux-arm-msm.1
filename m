Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294269;
	b=yWoccBnesEh/NpKdUserVVpDwp2dhXMp/5it8qiZJ/IF4e3hkyAtEEK/wuxUDbtwSb8V
	 2pJg3WAI/EgB3QoLdGGK39A6TUEe4NG+pOBslV+3snmzeKfq95P1GPcWIr/lUQqiPnoG6
	 XyT8ZwAjxwAbxbBbj1XJDENBolnPZ8zvoS7gkRy6pJAb1OFYzMu4JPiqUBFKfX5Zd3j9H
	 opJNQnXCFCbc/ACerG7+069qwfaFZfeVGAHHXoCNOX2dI2e50TlP5QbOTvQoXRBo+HJpT
	 R1MUJL1Nwr6USQueUjE1xZbMXOaicl67R7uGcb/ZrueAQn5YKnCn6xNVruwUAHY2hGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=;
	b=BNsgvj6f95TGmN+6z5jXOt186bo515JOtK0KnEvG0CnJtPI/X4geHN3qyNNtF/xatwP3
	 C/FvEFVGavlX+mgPbSVDoIBhmACUIHCEUuS18yMRyJbH78BTFRDOeCsV4eM+ev8dF5YO9
	 fHlYcvrLhPWxgVQUiKp1FJzZFKx+70+nGWY9cgn9yRv7+oGO/7LXZ4wZju//JDccf6bKz
	 Om6jokb/20dPPpYw8WQOU1IQo2I0T6MA71V3XcYEAZcxpptIr6xcEQbMBnhCKrHfEsjUF
	 dSyWa6vcHuJDPL/TrxSBbVBMX85l2g7mHiIMZ4+H+JJEnUNF0eKKT6fV+GnueGIDOtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bTiLGfk5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQ0Jr91b;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF69606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EF69606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bTiLGfk5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQ0Jr91b
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGSb11874401
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=; b=bTiLGfk5iV3js8hL
	a2CWD2OTgQ0+idiIzqyv4kjbw4td2hzj+ME23LOmzlif8f24G5vb/LHUXzNmhR8N
	LVpuva7L9vwT11tauAvqdjFFOLtytTI4IcqfMcrUgPLLE9Ia/a1kkR67xTs/zfmF
	/5Xd6QWKrPRKxQJ8gEw62S0uNqGdHYD/MaP1HhE2QlnvyfRdk7Bj7dZdKPqodL2I
	70FNmiCzQVT1Q2hEzD6p5ALXOBVE77iXJVTKAENOr8TOcf5T3E5Z32BaobAspKwm
	rRmx1d2LZ4JCDLLJ9kVt3Bhs9CLoi1KXXlRxaAHZmGUnA6AiBc3lF6jCqXTwbhQy
	b2OyeQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f28yg1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:37:48 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so8728145a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294268; x=1796899068; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=;
        b=iQ0Jr91bQgZ49MipAVWNIAK6FIzE7kLzFjGXjLbeITrtLYxsHU+zCNOiVTjwQFOoW1
         gNb7zlfADHgxMe+aUGhvAc5iwcUJBJQFNiCEQzrd5fRpYwJK+UmVXvlUNNsFv932n+l1
         LSlq3/eZWKvMKgHJptanihZRpelXouYxChDTF0NV5kLwi4W9S24x/iSGVLwiMsS6iYGE
         9WfDnrMSEPYNo4iREix+37fj5me8DeuukNdTtHOn/ClSYiUKt/ml4E82gPmB2xMHRG/f
         TNNqNOAvQ7ctkKDQlQ4JCRUltPyxqXE3iLHNFtIILFZb87cNw1G+CZxNVmPFSKsT1M33
         W+xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294268; x=1796899068;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t2gbUgDpflbrc/m4hWyeER2/DcJMobhjIE5yYWx4KBs=;
        b=X3okIGquKjaOfNO4l07DyaBVlUqNW+kVB24tL0LTi/EUgGv8SDh75fn7RfcZA4mcCk
         o1eVhWLxzIStDpnuzbMcrpAOvw6skYH1n28FjHsXUca+ikkrapgw+mIqHMZczMT7qGeX
         qlAVaVeuVn8BhaIVpE6tnu6EumaFaRPVK17vu3lKT5od1alsr9YzDGhsJk6Pf9xLdnU4
         iRdtczQwFDpeNhlMH1SqRBV6+PupA1IGs5NQ8K4RmmaboXg+Wq2/6ovvNVdNrva5izMD
         2qLlksMumQyzj8c6hRE/NjNm/k5pv96UytS2hJJ27Iy+2uXZijN//A8B6PfkZ2NfHeUy
         3Dmw==
X-Forwarded-Encrypted: i=1; AL+hErEbXdlBig7TgwcYcGO7q0lh+D5UHxBaHqxgD6qpHgW8+IbRcqOX1e7GXvQKT39ERAs6CYIg2s5JtEA0AfXF@vger.kernel.org
X-Gm-Message-State: APuU4Z+gjv7bCs3a9wyD2WVch9IdfKMSJ69YPEvTbiObqxNSuDCvQPM8
	lVKB3xY0bYJgm3TQYjohsKwlyck5GLfe+rX2pcC1TftHGOAhhFPaLDzDnHMMLgPs1+zlSre/KqI
	3mD1wNUDCAab9NzgBuO+hTQ/X1UmDYhFCxMODKr6nrrXq4kY6PGrYvLpNoa4lfr9f84s4
X-Gm-Gg: AZFdTZcQ1N+Pz91MgIg3Ks/DMd0g1C2B0j66x0d2KB+eoSyFQgLNtUnANfom58ZY71o
	WCYpuVUVnHaAI1qu/BXqJCRwhl0wWoVYh7miAitkpykBfRh7KKLHzol+QLvsGCIN72fV6IlrSiG
	yuCNSWYgD+Ti8g27TU8mA310tfAyC5sMea9ZMdT1OX53BqWEUZEP2gC98ZFUjOvZJ2ePQuN3AR3
	asUTVStXrGf6OMRfVzqelzaaPpwb9kTZslinpGO6K7jm4ZoKFFjliaqLqbH/yjFPjXmwaVmHRws
	c1JVYrFvBf0JTyKlKesqhOSEY+goPMEEwgLDuiU51tdtz7qWFoJwcbB6AYJoPJ2sVqiUHm9BZJI
	mYhRtrkfdZ5mUkbhbKgf52TeaNvQm/jDF7Xdf4eJp6aOHwfw2ugkvy4ZFA5JIzGtu6oc0pIjkhD
	33
X-Received: by 2002:a05:6a00:2d28:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8c87d80b5f6mr40181941b3a.59.1796294267823;
        Thu, 03 Dec 2026 02:37:47 -0800 (PST)
X-Received: by 2002:a05:6a00:2d28:b0:880:5fe5:a818 with SMTP id d2e1a72fcca58-8c87d80b5f6mr40181920b3a.59.1796294267329;
        Thu, 03 Dec 2026 02:37:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:46 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:18 +0530
Subject: [PATCH v4 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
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
Message-Id: <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1225;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=XJxZ9JOwZTbboBKfrzjZDalKlNgV2kQ+8L218FILiig=;
 b=TWA0SI3tj2G2DXKoDxwQT8qWO+E0RLM0C31yXFIOU1HmIe8LmlEhfeYOGJYfxglypUjaQaMD6
 +C1LtfJWuMJDaPDo/x+drPxwXjmJQ4+velDZ5X3EQPLHQQmFu/1Jit6
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX1rKGPjugIvkJ
 XmVF8lXkE1pAVwiEXrTx/zVsx4MmBbch+YvIlSkwcHXb/5toqNtc5SyPEv7TL5zIF/5OX6ESV4s
 W7rb+G5CaPKUq7Uxexfo4UTZHl0J4/gHf0dAGt04kBUwSuAKok76kKXkA2xXg2TP3GaGtWo+PqA
 mDRdG+mqz1/8i5TzywseGpNkfALlOAdgegWASVDWJ4KYSxZtlRpOd+mk3tfAJv2zYxZ7ONXScw9
 ehq0h5ZymQIe/y68w27QDl2z9CaMd7PVa9rAvI5I/eJzW2tp18cssM3flsjUS/d5ip2CNu6qrEn
 jdryHUIvw2UMSSGdu1AJgl37oRi73mm7/BsWE41wVYnn2MpHlX0Uq/Tmynk0zpDQz/SzULpit5r
 w8qJTn/7aoCIBRrADNdhJKANw5Mkj4X2Y3t8YkJezEvQeiJ+kreWa9HjP6eFVJBKqa7HxR1Y+FU
 LB5Z5zvZcbXtfAE3DPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX/1i25n6tDao4
 fA2kNSeL8QRJUHaZ7COcD2mIEWqWOIloANgNnYBEQ8Y5Lo7Nczh2c4VjJXkSGaD9ciDW5IWmJ/X
 NkU/qr32lWg033hLmv/dM5oJSL0yrZo=
X-Proofpoint-ORIG-GUID: vAuy45H8CyGfqEqPXM8pyRscNiQGSIXu
X-Proofpoint-GUID: vAuy45H8CyGfqEqPXM8pyRscNiQGSIXu
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b11467c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bc646d172abe..8b1b01af11cf 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -108,6 +108,8 @@ static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x2215c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{}
 };
 

-- 
2.34.1

