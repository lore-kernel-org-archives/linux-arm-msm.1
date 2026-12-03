Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294243;
	b=W/EZJz9rDIqR71iBLqtR3HmRv8bQM3bvqnjUe/aDhDcI32pubGF0BPjXGggPO7CJwBMM
	 G2XqY2eEW1p6wrIEIgHCBrXmxS86Nmhm7skzrLuoug8li9Sn8TPQG+zZFdY6FRuWxlGpU
	 ce9y+5/IzPQDJNgulARbd61feX3NYKMAX+hBAjQn4PKtxDmdKFOgCy56NnY1h27x/9EIt
	 oAgKumgBb2Z1nnqPj1oR6HVCp2OSVWLYhjJMGUQE9dech05x5e11DjXgyguas5f5WEfS6
	 qy47+xw2RYFJ/L6lts1TE2yYQVzPRAs7HOBnS4w8bXgc1CEjVS16CiwPPOMD+/3RbvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294243;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=;
	b=lZnRODQqaGMmth7MAPsAF5KDJ4JiGm3iiSgQd6LHYtyermOYryvnliGNKN8N0GRcG50s
	 RNIh/5zlrQBinxbUZ3Zc/IH6tnYVkT4+52jtijkRyXk0Pio+ZvvknkkNq8jZERU5RdfFh
	 tZbIbfHw34HwVBdhhoYJjSR2KDZKtLJUX9eDrrRsgyPuBOSk6iNtRspGeVO0IZbiSP5vw
	 VM+qeFKwzT4gu8h795OkgbG4RrdxMXcJkyziYZb0fxWI+Kg9HLd+Hqg02XQZEosgUNRTk
	 ffh39u9khDsoF4OX/YS8S++oZej27UbMDeO+PTJx+XEz3BAPbhmghy1dBnK/fIjbRrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C++L2Uoq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6sQgzxK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 608F1606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 608F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C++L2Uoq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J6sQgzxK
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGCtg3965964
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:37:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=; b=C++L2UoqUDjIziyi
	9MmdcN/aUex6FDUNXSb1EEweRB34J5U93AxKF0t3ilaL+ywmRv0LgFLjZ71MHCVr
	Z9cPueTdDQyKwHm0IwBaRE8ZY20kLn5aX+I9Oqe+xPAZd8DfMaLSsEd9PGDzrlG4
	ZxSiTYlgTwvpX0/EVZ1y4nzr0kwepSqRUOYpR0OlKFTnDvCG0AGx0Vano3qtLzJ4
	t/dmg0NJs+mVgsvXf5OgmISUZE/Q55FAlNundSpU1bcXQkzasDQL4FooTIz8BoNJ
	kJo4mem9P5dMGNH1H22lvA54mvg4MVMPDDLrjibqvIq6sBRkbZTqAEH5P/y2+cl3
	vwmXyw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395h1ka-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:37:22 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a05b68f851so711525b3a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294242; x=1796899042; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=;
        b=J6sQgzxKq6rDNI8zXi4NEv14U6caM6vuakSGEFzx0sbhyO3NMkX1JnYNkyVZS79MFw
         In+fDkpvXMobNWZyhgnBW/GEvyP8cf88EUBwBbkQ0z6CYEbxUlcoGYIyCg+ikuBOITEs
         1X3EU8JdJj3q86FFPfKmMln/eKltYI0C0OubrfyzdF8kkjfw+oqhasa9Gar/DdMWQ7Bb
         oM+HzcNuVqBhbtea2Ro15sr6DN4Paqs08JIK5kKYOZhSou5sWe2w0u2AzwkmO1yT3YQg
         Kn/wBDjOW8XcLHabAku+ovdyEhLFPiywA3nzs0AdcApAoOuE1Zd5/sfGwuL6nyhEGXsU
         WfoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294242; x=1796899042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v7E6DqGo000I7uPq00z0emYDzpAMFMtfVm3oUlX4g4c=;
        b=F/07G449KTleMDOhm+a/ca/fiRbN+6ABhjYcvasj2MYDyCelhNEiCcS/6bzp5dATST
         OsB/ybSqY+mYzzzpnb96xiWy9SU/6p5DsbtZRgKDMwibix1eZNmyLm1v0gloYJs1sgNT
         /NgSqwcZd9YRyekHvyOe+F6baXUmxJKP/364LPVArziTPrDGV9+jKEPOHLV0oG7wWhx2
         HZcHD+Pf87vtbzqmUYYzdR0hI5boXhWQKA0TOB+ReVCL7Tu0lSUOuQqqWOyGdge9fTi+
         4LxxGn1RhhTGH2sQXyTyjU8dCOX4nlyGooCZlswlbuoYeP7F9nQgHLe+aC4etNNLMMPB
         S/Gg==
X-Forwarded-Encrypted: i=1; AL+hErFn7QlnpJsiJwMof/pD+TnvlI94ZaQOLED4ehxYURa740EU6HQDlBfG/kBqvIY/WTbhWmtVnNfLyBVppjrx@vger.kernel.org
X-Gm-Message-State: APuU4Z+kejx+dLvGTpzlM4xLIbEfAKlPhWDAwqjyNW6Kns44xkCj6pdz
	Ul1TqPlZcHVNEVbS1PXM7WFuXUi9TUS54RhDOxA2hKKv7L1LV5Tii8zgjAg0MSRHXh3toRpYTL6
	dxZwoCy622LBh8I/93VlpgpA/DMDtVq0ofnQMI0H+EncWLkGzaD3Blo2yXIdujB2Oas9z
X-Gm-Gg: AZFdTZee0lII/Z1DXxZnl6jybrDQU2q/JdL6ZewIDUCftHjacMDJ0q/R+/5vzPTr2qo
	OskQwQyEZ/2vUHrKsUcEgxFAuMpVXmERViHPdd55gRGF3PwkUS7+VS5DWUhWgd/dSF9GwPyH6nC
	o1xSL/6rnVqIY6gsGIYkpftjugkRJbLzM+RGgXI3rwCHO23TfQXr6e31Y7DCxuSOzKzyBSwib6h
	aX9N9SirJhv3xtPdbYBbgQPaPiRlactfGgu7x3For7CDdxkjO4mPxrea+n0SKFf/pzXXZuTA4tX
	wFFNEHLamoR1sP6EbkhFNQ0XeJQewiSkecfV6CMNBmxr9LLhnDQF0i5+qPzUgy98nKeX5Sh6y9C
	j9MDonLYu+DitPfKW6FWIOKfOQxckjPkXZv1o64inTGhOal2wGprGANjKFUuWOSubBObtVWqUmV
	t5
X-Received: by 2002:aa7:9062:0:b0:878:3704:e0f6 with SMTP id d2e1a72fcca58-8dccc21871emr1083019b3a.28.1796294241983;
        Thu, 03 Dec 2026 02:37:21 -0800 (PST)
X-Received: by 2002:aa7:9062:0:b0:878:3704:e0f6 with SMTP id d2e1a72fcca58-8dccc21871emr1082983b3a.28.1796294241484;
        Thu, 03 Dec 2026 02:37:21 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:21 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:15 +0530
Subject: [PATCH v4 05/10] drm/msm/dpu: Add missing INTF_9/INTF_10
 interrupts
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=3056;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=tNJZcT1SgyiVCTR5tI3Rgit0As7OaoMsLm8aGW6FkJY=;
 b=Taq31LEVnuMWz1Zdg5EfweO7kzePefDmR5XxjThVSfefaYdttdL+aIXKwA5jk+KkBrFzj7lt2
 CntNwwty/0LBW2tOm03bkI3l6NPOw0H9lm30BMLCe8WRC/YenzzhJaI
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b114662 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXw+wYuRhKvsGJ
 LU8WDoOMKCP5AK51Vcyct/mjSwAedS/1hA4iScR1vdxcff3oJhkzK5R6WcVz0WkrLfbIOaEISmo
 udNKWztdduovgg4xvE0dNgDKKRCWX8Bw/a5MHuR5BJts5mYMilFogjOEr7+CUNyh39LoW57FHXD
 XquMRBy6W3zpvtHbt2me66Jq80o9Alm275F5tUxKqdxwkSzcgqdfvqwJm0i6fg9eB6p17xu5flL
 lA1pWFXiIsEAGDVE7Wj79HkDHxKvnzY9cvVLXAsPJX64A9IH8HoN96t/y0GQBSQtjEYigbDoi6k
 iUFNB3pWFr6G07LpaFxIPiZUW6MHOqjnQDnxtEECsgoVXbgfN3AjBXJpm74xbk7/IFgr/hl20Ce
 qhUJ/ujHV2wKCBhrS46v/PyraNN/NKzOg5H4GzEhVKMPldnmr3WoZfarUAK4tKK1R7/J/M1s+NC
 58irX3rgRFh/Z1CbzSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX6oPxQ6lfAoc9
 qYXtHr6mSFbBNhhHbHVzMTlT22httF3fAmUb+ifBnTbYaUGTntxBsTheBHUUagt3f2X4ZxlP3C8
 gq5RtPnjFZsIJWXw7GRebRx7A2pWUMM=
X-Proofpoint-ORIG-GUID: 27cARyMXFJNSaOlEcQi9kl-mn476bWEM
X-Proofpoint-GUID: 27cARyMXFJNSaOlEcQi9kl-mn476bWEM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

Nord requires INTF_9 and INTF_10. However, enum dpu_hw_intr_reg relies
on all MDP_INTFn_INTR entries being sequential — MDP_INTFn_INTR() macro
computes the interrupt index as MDP_INTF0_INTR + (intf - INTF_0).
Appending INTF_9 and INTF_10 after the tear entries would break this
assumption, causing DSI tear interrupts on existing platforms to map to
wrong interrupt registers.

Fix this by inserting MDP_INTF9_INTR and MDP_INTF10_INTR before
MDP_INTF1_TEAR_INTR and MDP_INTF2_TEAR_INTR, keeping the sequential
block intact. Add the corresponding register entries to
dpu_intr_set_7xxx and dpu_intr_set_13xx.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
 3 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
index 5b7cd5241f45..c9c297ca080c 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
@@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
 		MDP_INTF_REV_7xxx_INTR_EN(8),
 		MDP_INTF_REV_7xxx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
+		MDP_INTF_REV_7xxx_INTR_EN(9),
+		MDP_INTF_REV_7xxx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
+		MDP_INTF_REV_7xxx_INTR_EN(10),
+		MDP_INTF_REV_7xxx_INTR_STATUS(10)
+	},
 };
 
 /*
@@ -282,6 +292,16 @@ static const struct dpu_intr_reg dpu_intr_set_13xx[] = {
 		MDP_INTF_REV_13xx_INTR_EN(8),
 		MDP_INTF_REV_13xx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(9),
+		MDP_INTF_REV_13xx_INTR_EN(9),
+		MDP_INTF_REV_13xx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(10),
+		MDP_INTF_REV_13xx_INTR_EN(10),
+		MDP_INTF_REV_13xx_INTR_STATUS(10)
+	},
 };
 
 #define DPU_IRQ_MASK(irq_idx)	(BIT(DPU_IRQ_BIT(irq_idx)))
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
index 142358a105c5..7b8a04f8d209 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
@@ -27,6 +27,8 @@ enum dpu_hw_intr_reg {
 	MDP_INTF6_INTR,
 	MDP_INTF7_INTR,
 	MDP_INTF8_INTR,
+	MDP_INTF9_INTR,
+	MDP_INTF10_INTR,
 	MDP_INTF1_TEAR_INTR,
 	MDP_INTF2_TEAR_INTR,
 	MDP_AD4_0_INTR,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
index 0e65bf5ddc4a..7eccb4d2c65e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
@@ -226,6 +226,8 @@ enum dpu_intf {
 	INTF_6,
 	INTF_7,
 	INTF_8,
+	INTF_9,
+	INTF_10,
 	INTF_MAX
 };
 

-- 
2.34.1

