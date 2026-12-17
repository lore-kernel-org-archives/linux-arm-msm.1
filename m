Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489452;
	b=O1bYjyQY+Je/SG7kVL9B+UantnapN/WtVtfgo9sENOQvcHs6bIn/xInLZBJ8Z9fyxUJj
	 +QLfiA5EtuY9bmd/IJBKYpWYyje1yvTU6vy8MvaUN6rThVaD6FjkanpWPVH7Mh95DGaUf
	 upW04l/8KniYlC3sJjsY6HaOneK7bqAmdDzPnAtFoZUGKOW6uK0kx/RlELZTARDhU3lWT
	 b7yyhJi8sSFuF7660lWyKXorHG/nTWfWdkllbtRd69P3Js4zfkEwS4awAbNiyOc7ohP0y
	 ienMOwfewfHb4NKhrdKiJl/7geScPBYf4o13BTsMvS8/MkS0BawnIML5RRczfIJQeZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489452;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sAFHK0Xct4qEx5Bkc61cS/Uw+VAwDH7dfn2nPwfh2mk=;
	b=muw3DsVvgJ0y7Vdq6x5AbJrNc41C+ZawMaVD1tL69hj8Pu3NdnFOQdj72FS00bD1Wwn1
	 Pn/Xm5XpNDnuw/M8PP3kvH5jAeNzTwjv8ktLvQsLt8KRP4p5J7a/A9qgG1O++QyyGkZmb
	 g2A8JY8i6aHFABhJRqEJEBytRVkrDBjAGtpBnTQtYkYo6shC7z7Jvcg4w05vE0kGZFUby
	 kkwbhESJu3vOZ9/DOOAjlRkOdV6c6hymS25hv9IqdU1Tna2JJMb5CD1NF7G6CplyBL5r6
	 TkG1xhWXYlowXui9J59KzGntcMFYaf6HuVRivOOCXqQzpHgBLAQOK93BIveKoS5wzLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvyVkTcF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LtL6Hhsz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54583606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54583606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvyVkTcF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LtL6Hhsz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bRi52402209
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sAFHK0Xct4qEx5Bkc61cS/Uw+VAwDH7dfn2nPwfh2mk=; b=lvyVkTcFY/YWsvon
	cWu+hMzI+lQZQq08BSQ9oiYkUhJQ+O5J4/CqHcWzCpFFMLsuS2GiAZNYmv0BJorK
	7w0z/p1ExYSsvVQcPEGb3y3IovInAEhxzPJae3U3iHoT+i6cRrzPoVpuXc9l9kKp
	yNBSEuo1nsTRwo+Zimv6YaBV+co8Ianpqgo1XouGQ+M+XQNijEXDcaQd9el+sGJb
	7pw3PpeC38gG27wEjIZQV/b3LmAt8bXbuSuivAXXg9sj6oTp9vWn6qDrQykDKg6X
	p8yw/itFBLW0vrNz8xTLX00RLnElEBY/4Vbrn7SplCY8IK2j5/XmZs1/JA7MSxFL
	aKBRbQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hggrcb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:30 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f040c6e0ceso5047705ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489450; x=1798094250; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sAFHK0Xct4qEx5Bkc61cS/Uw+VAwDH7dfn2nPwfh2mk=;
        b=LtL6Hhszc/71GpPbeQABPi0rOxqSAZCwx+f3mnVL21KQ66afngYist2+HADxu2F85N
         cazCTxJyFBCxRCQ9hlHx3SXO38pvDE39zgIdTIC5KeObQahPWplvxUaa2cOjs0dYPg61
         cKqGNS9ZIjP7zZm+6JZy3YAA6Qtpq54RvhAJfiu3VWV9jtYBcItfXHJQ9prUYj6J3s0u
         MuUFlPjQ5MjiuGf6y0/HtxfuHo3nhqERlTnFKxhmwk2JZbzMc1BDlH9WGkzMqehFKulE
         VPHEK8ZMckWnnSQgNrxHIoKEOgoBHkoUubMlPJn31TPmyYl1kAQc7OqEsOdzcGqHFBbm
         /I4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489450; x=1798094250;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sAFHK0Xct4qEx5Bkc61cS/Uw+VAwDH7dfn2nPwfh2mk=;
        b=OWgVHY27qsWXdlO68Urp87UeaR4GvgZcJwVgTnFC071cDt/eb0SAcBpTATZIcOzLHn
         MCaLHBWF1mfaWl9XNMinh/KOLoY11a7IaBSXQaaZwAeOggE+9XCmq0DPwa0oK3fsOPxh
         B0glL8IECzmd/3b9u7VHLfVnRxpqyENZuMew8U8WIRlNpNrA5T1vUmyS2JogTOu+q+A3
         Mclb06iCLYUuzTPFefRVsFZgyuUjZ9xeEDo+zA+mQWZ+N3v7i76ikD753SB+YKfQqkrl
         GI4SdsOfLaG7yGoUZj+RBUFfCF56lWk52G1MBSZdhZuTQesTR/6/sJa6gvlC0RZkZJJS
         8kmg==
X-Gm-Message-State: AB4q+uFfA7+jpkoJ28Cx54b164a5I6fJAkpkRt/5LyPQkutJFDhgfuuz
	RiOByRigzBCvKAN5iaxmmrgLfsEIYqeWJzHkpUb+5OGSri2UaS+RBEdIAtsEadiuz7psW8k79l+
	op4E63Zlp9a6sWdGLoC0Fp1KD4jOsC6t4oCzPF8kiqNIY2NNAvml+C/mJVR8z/iHKtYY6
X-Gm-Gg: AZFdTZfG3ki+m/sRht7YnSJEWiEceewXA6HYYJJ0Rs/3J51VcW5707vdwuVYw0My93X
	oPz8tKLLtaPh2uPf3CGR6Jsjqm3hv3fkNZlZx6Se2Pnd/BGqqDM/MyzkX1ksHi5+QK2PSxuD53y
	l4aigq5mDzHwpAD0MZ2k+SL4A0d93yAT7m8MFUXQ5yvK8UzHHHi+98nqznt0QjnlQc0LJMWeZ1I
	bmwEewKzSyjaxmeMjIovEkxGLeBIDZtSSUxLLn/6QhsgV3bR8kJnCLaO4iBuEBBXlIqDIHwcaN4
	yFFMBnOwo7BylQti3cIl1mcLJos5T2o2WphcJS6Iwnd2bKZqyyxN7q6i1lTL15lKoYd+85b7pQr
	QfhAVuqkN/ApHQtCGTV30fVAEaau3ymYOiVSI45ZHbCWaoa8oHXxjcc8zJ9L8LsMx0W0h/jeQIU
	RRo3hOYaaPcP4=
X-Received: by 2002:a17:903:2389:b0:2f0:7254:f400 with SMTP id d9443c01a7336-2f548ede82emr8412065ad.67.1797489449812;
        Wed, 16 Dec 2026 22:37:29 -0800 (PST)
X-Received: by 2002:a17:903:2389:b0:2f0:7254:f400 with SMTP id d9443c01a7336-2f548ede82emr8411905ad.67.1797489449367;
        Wed, 16 Dec 2026 22:37:29 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:29 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:26 +0530
Subject: [PATCH v8 10/10] phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY
 init and configure sequences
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
Message-Id: <20261217-glymur-phy-v3-v8-10-404b959b4d03@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=5411;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=OLOu6WbLMq1SM8deLcasQopOKOrk7UUd9i9uwAhWKCc=;
 b=hks0AW5/o0b4A7fgnERJLS1X9AHqaN66vcyRe957S9el0g8ryqB7j5CWa2Oy6q5rQ3h6Z6Pdz
 w9lwG/ApIWdAvDcs9ZlbLUMGi1qwrbtUFt4rQlHy0+2JUi9iFishoiV
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: aHTUTgnZ4yo4OW82PHgcJjOBKI_0DhJL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX1lOqyIAwn+oG
 vrlfU7LMOzMqmj1B18YXPp5+CcEgiYs3yEykVckEeOjbH8BaR+MCQxb5mSMmcUqq1xvrhK4QPje
 f272kuzvlYm29JB4cfjxUB7KLcdjp62/8y39NFBIoM3UWkRL+XXWvogtj6bUIe2fonbT6brlil2
 YiHPk5r99HqMQkfFK7cCljqTZEuqVAX2HKn6FfNP+VH95ma6nsIk8uSew8GHU8mJtvNDgeCCBrw
 krzIm9FlBBtGrJIugy4Iu/1V6svA/uDk+seCQJKUFv3/GalHAIpqeRTNSGpcittjfO1kn/G8TeU
 EzPB+81a4llW0jAzQZVyH3C7zg2qslhe+evMC9BrJjWKkMtq1ELdTSpeGzWu0dlaShyNnfPJELw
 xqkZXvxrxgqBGVjdQvLxZNQCcZJfOBSavwXHARqaJzRNBpIKE9tNne5Qe2yWpBHp+q5veO0nja5
 DXN+FtRheCfzwxEGm9g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXy3bhzt1xSRTB
 +ZxsN7lNRCZ0+2wnbljsbNgkSu4ET0wCBPjTEiVpHueXA5WDDkDdueNaaISIPQXxl/TVJobWSqg
 YTytkjkxLvk6ckFikFgvVF581+cO0Gk=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23832a cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ShocUR_Qg8epsXyAbykA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: aHTUTgnZ4yo4OW82PHgcJjOBKI_0DhJL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update qmp_v8_dp_aux_init():
- Add CLK_FWD_CONFIG_1 initialization (0x3f) before power-down control
- Replace PSR_PWRDN with LANE_0_1_PWRDN and LANE_2_3_PWRDN in PD_CTL
  to correctly power down the data lanes
- Correct BIAS_EN_CLKBUFLR_EN value from 0x1c to 0x17

Update qmp_v8_configure_dp_phy():
- Correct 2-lane and 4-lane driver enable values to 0x30 (was 0x10/0x34)
- Add CLKBUF_ENABLE 0x8f and 0x87 programming for TX and TX2 lanes
  before driver enable writes
- Add TSYNC_OVRD sequence (0x03 -> 0x23 -> 0x22 -> 0x3e) and
  LALB_RESET_TSYNC_EN_CTRL (0x0a) programming for proper TSYNC handling
- Fix QPHY_DP_PHY_STATUS poll to check BIT(0) instead of BIT(1)
- Remove post-lock TX_DRV_LVL/TX_EMP writes; add one COM_CMN_STATUS
  poll on BIT(0) to properly verify PLL lock completion

without this fixes following can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
mode entry/exit

[   34.109482] [drm:msm_dp_ctrl_link_train_1_2 [msm]] *ERROR* link training #2 on phy 1 failed. ret=-110
[   34.111460] [drm:msm_dp_ctrl_setup_main_link [msm]] *ERROR* link training of LTTPR(s) failed. ret=-110
[   34.118118] [drm:msm_dp_display_atomic_enable [msm]] *ERROR* Failed link training (rc=-104)
[   34.118156] [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ 0x01000000 when not busy

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 50 ++++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 17 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 2c5c94a1b54c..91b2242b1590 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3889,12 +3889,15 @@ static void qmp_v8_dp_aux_init(struct qmp_combo *qmp)
 {
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
-	writel(DP_PHY_PD_CTL_PWRDN | DP_PHY_PD_CTL_PSR_PWRDN | DP_PHY_PD_CTL_AUX_PWRDN |
-	       DP_PHY_PD_CTL_PLL_PWRDN | DP_PHY_PD_CTL_DP_CLAMP_EN,
-	       qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
+	writel(0x3f, qmp->dp_serdes + QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1);
+
+	writel(DP_PHY_PD_CTL_PWRDN | DP_PHY_PD_CTL_AUX_PWRDN |
+			DP_PHY_PD_CTL_LANE_0_1_PWRDN | DP_PHY_PD_CTL_LANE_2_3_PWRDN |
+			DP_PHY_PD_CTL_PLL_PWRDN | DP_PHY_PD_CTL_DP_CLAMP_EN,
+			qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
 
 	/* Turn on BIAS current for PHY/PLL */
-	writel(0x1c, qmp->dp_serdes + cfg->regs[QPHY_COM_BIAS_EN_CLKBUFLR_EN]);
+	writel(0x17, qmp->dp_serdes + cfg->regs[QPHY_COM_BIAS_EN_CLKBUFLR_EN]);
 
 	writel(0x00, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG0);
 	writel(0x13, qmp->dp_dp_phy + QSERDES_DP_PHY_AUX_CFG1);
@@ -4151,39 +4154,52 @@ static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp)
 	} else if (dp_opts->lanes == 2) {
 		bias0_en = reverse ? 0x3f : 0x15;
 		bias1_en = reverse ? 0x15 : 0x3f;
-		drvr0_en = 0x10;
-		drvr1_en = 0x10;
+		drvr0_en = reverse ? 0x30 : 0x10;
+		drvr1_en = reverse ? 0x10 : 0x30;
 	} else {
 		bias0_en = 0x3f;
 		bias1_en = 0x3f;
-		drvr0_en = 0x34;
-		drvr1_en = 0x34;
+		drvr0_en = 0x30;
+		drvr1_en = 0x30;
 	}
 
+	writel(0x8f, qmp->dp_tx + QSERDES_V8_LALB_CLKBUF_ENABLE);
+	writel(0x87, qmp->dp_tx2 + QSERDES_V8_LALB_CLKBUF_ENABLE);
 	writel(drvr0_en, qmp->dp_tx + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
 	writel(bias0_en, qmp->dp_tx + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
 	writel(drvr1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_HIGHZ_DRVR_EN]);
 	writel(bias1_en, qmp->dp_tx2 + cfg->regs[QPHY_TX_TRANSCEIVER_BIAS_EN]);
 
+	writel(0x03, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+	writel(0x23, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+	writel(0x22, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+
+	writel(0x0a, qmp->dp_tx + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+	writel(0x0a, qmp->dp_tx2 + QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL);
+
+	writel(0x3e, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
+
 	writel(0x08, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 	udelay(100);
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 	udelay(500);
 
-	if (readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
+	ret = readl_poll_timeout(qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_STATUS],
 			status,
-			((status & BIT(1)) > 0),
+			((status & BIT(0)) > 0),
 			500,
-			10000))
-		return -ETIMEDOUT;
+			10000);
+	if (ret)
+		return ret;
 
-	writel(0x00, qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
-	writel(0x00, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
 
-	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
-	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	ret = readl_poll_timeout(qmp->dp_serdes + cfg->regs[QPHY_COM_CMN_STATUS],
+			status,
+			((status & BIT(0)) > 0),
+			500,
+			10000);
 
-	return 0;
+	return ret;
 }
 
 static int qmp_combo_dp_configure(struct phy *phy, union phy_configure_opts *opts)

-- 
2.34.1

