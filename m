Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489399;
	b=J6pz7WX8tzxfjzDfW2qXRJdw+7Bk7FCX4wPC4o+wKRR7GpV7h069Jb4Y1WVGLfAuIIm5
	 WDcW4+2TtCVe7ztYkwqwwGAXIIX99dixa2FjVkcpLzZHXXoE538MD3emv57dfezbrZ8df
	 ytcfQyrA3kMQVNcrGpzDynigUUutLg9BXf9K1RloSEPMwWlHHYLNAad9a9f0t1VcEDGYu
	 deRVZJz1ZxDEA5CQFMf4dTBPDJnhL/ehzVaC3w4nb23AjgUGDJcVUjw7ozseut4FUtUzh
	 2dv5fL1D+WwOfhX76IS4cnzWHdRi3SjTfpXIvrp8ZNhWXdQM5X9haPmKqnzp0JBSfFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3cT1+nzNep6C2NbQTaubGhRklkyu+BpdzbknTDTIjmI=;
	b=3FAymtmYlaMARXuPXPrkIO1pVzj6FRe3+qR7n3a3XWiWlDuNb+k4H4OL0Pyf/dxUVh3S
	 fLoJ8CTN60rHJukbkg2KOqk4RKxHyvWzS9cTfs5BQXnCBwJ1Vppl/GjlWfb5+aXyD/h7Y
	 WldOE1+oRf7NogxWkc+OAoE4HGAON5X81gG2oBKTOd0EQEGy7R9aNkFK/pe1HaSker+fR
	 luX7bkRiuZ71TA88O7xGlln9/Kb7EPEAfsOEFfwL1nYmtdrHoCKAPLuYK1Ab1W6R3nxsr
	 KkRR7SeTzGw6Eka4mt+sA6MyU/cpk02Y9I4RT/aQLec+ctb/zRgMv7tk77cBH3NBySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuksOlDP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="E/AS/mRa";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9707A606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9707A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LuksOlDP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E/AS/mRa
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bMfq2230252
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3cT1+nzNep6C2NbQTaubGh
	Rklkyu+BpdzbknTDTIjmI=; b=LuksOlDPIW4x7XXH7/7YynfbX48Z/EKlQDxKyw
	LQsphCaGIYVtZk6QeRn07/Z0RTQi8PSPrJTusuu8P4jdVqbqpuVe898RfiBgWg6j
	6z2XwKA/rZtbUuB6/5xI+CNcV4LsCY31T9FlHaOqsh44MDyvF3ubps6tbihRawDT
	DaKow0ks2PAQD51TMYkWCQl9PcTpKYUD1/IbkqISuQW80QemsK4WOjLqCvY9fBxF
	PFssGKw+vkChyCp918gW6nGorn69e/q3wuf/HdCGI0sjXaAd8Wioj2k73IuSfHc7
	14H9ey9FUyxJAYuXSS1nS/ufqb+4hhu1aOxyMaf1NQ5Ju0Jw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e2har-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:37 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f540ba08b3so4523565ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:36:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489396; x=1798094196; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3cT1+nzNep6C2NbQTaubGhRklkyu+BpdzbknTDTIjmI=;
        b=E/AS/mRaidvIydbOr14xoKFIugEyRjbdQ9/uoh+6LZCqORnEviGZ6VBznV6ZKqzJ2O
         3OfWw2HzSIdOrB8M3a/56tqYN2CSm+d9tKB1x+VTmG1ggYtCUsfa+kJvfWw8mDcRj8KU
         2pMPCVMu/YekHnazAktlULVJileFLf/8MvWTNqLngmJFW+MVyZ2V42nQGelB72OIaFdb
         KyRjt7x/1UPlmSo7QOQ6H7xu1YyKQyIVui3hUoTFnHC/wZ5me0qx5REY8U2d7TIJDY3a
         Y3RLm0XRpPAVkGf54DGdPkgTvEGMIT5ts3ba0jBSsd4GXoBaw/9wXiab7uYyWUoY6tV+
         ysBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489396; x=1798094196;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3cT1+nzNep6C2NbQTaubGhRklkyu+BpdzbknTDTIjmI=;
        b=PmXpjeJB+9/MUrc1FbwZ+YfoFir6n3KAd9eEvadFoD65sYTzgoYjqqy4gwtq61dPTe
         BACNQrqtaRp50QvTQS4zX+7uWOBZfcgEPcObv6Ns54UMvZuU/zK5kCD1E0wfv1t/OAwG
         J7Nr06Fy9oYxlAFAr2hlaRA8570zNJj0LoBtTSYztIGtUw3Ofqrsin7tRTlx2BOTE2Nd
         IpKVGlEdkmP3BuOaef/TSmYzktRUzXk/kiZTR/r1MX4Rpt23ahkS7wz8/dNYjBhtDGvH
         4rn/NIb8t8xDmfxyXPksUYQi1q6Vj9mHPVQrBoff/J6rQlYCyqLwnDm2Fo8C5Ii3QwEw
         pLug==
X-Gm-Message-State: AB4q+uFgJc2WGRynhjNmmg+Xp6QOQb5XDJ3tFBVY/gjFAfOMXOzEF7a/
	qLAcZViYKFob5P6A/lZIydCmwcbU7AeZ/ptHWfYhoAoGrb6GzuIY5gAPM4s11uGxHMHNSnRD2w4
	t/Gewj9yaHWUDXgnqdBJ7RryszIPZ4ikGBu7Bf87RKy9hbZukJq6gezO9uMj+HZonBQjL
X-Gm-Gg: AZFdTZdXm5ligqVeJxcPUQInIPbEDND4QZWgfV5sTleq4HplqOMP3SjNWcVqoO3NqV/
	rO/rToX1nJj+PnfdXXt7Z19xq2EkDYOioC1RMR8uZTdn2DjTSjfB72MKqzeX74OTAMF9FvDWSrL
	QxxDB8U4LfxQF2RjxX8RG2FWqC21Y6MjkjkkIJZqLUYGR09IRhXyJlcX8h8QCDXYFtDX7qktg/C
	KsLDkSvPqhdTzGHFjJyAtlj44LQ6+wFywQOgqPGDNLHilpTKcDoeNlbGLfB0sRgRmV0VPtU+caI
	EJciV0H4wxwbWlu2qmMoK7k4HxF0rgGitEBhjOwYY4U/Jcg4nEZH5AXEfJxfz1UR2T447QKABAD
	EW6pEaZrhkRB8ocFTGffAYch6xDu5sf7UIpHWjtBi7x0COCvel18eqwonCLZtS5IkhbfvIX3lPi
	7tUfBPLR0ns9E=
X-Received: by 2002:a17:903:1a2e:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f54926b7c5mr8876795ad.54.1797489396076;
        Wed, 16 Dec 2026 22:36:36 -0800 (PST)
X-Received: by 2002:a17:903:1a2e:b0:2f0:6576:2817 with SMTP id d9443c01a7336-2f54926b7c5mr8876635ad.54.1797489395530;
        Wed, 16 Dec 2026 22:36:35 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:35 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Subject: [PATCH v8 00/10] phy: qualcomm: qmp-combo: update DP PHY PLL
 programming on Glymur
Date: Thu, 17 Dec 2026 12:06:16 +0530
Message-Id: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOGCI2sC/3XO3WrDIBTA8VcpXs/it2ZXe4+xi8QcG0cTO03CQ
 sm7Tzu2jGYFEQ4cf/6vKEH0kNDz4YoizD75MOTBPB2Q7erhBNi3eUaMMEUME/h0Xvop4ku34Jn
 jRmkrNGGtaxjKby4RnP+8ea9v33OamnewY0HKhouhx2MXod5czehf14bB4ZliirU1FamkZFbCS
 0jp+DHVZxv6/pivonU+jSEut/yZl19/Ss1daT4EG9DcQk5WXO29EjyLDanIDhEZcY4xkFQSyc0
 DRP0ilOxLVEaoo21WlKzVoxK9IYxU94guJcI1LRgtZU3+QdZ1/QISjnP04AEAAA==
X-Change-ID: 20260824-glymur-phy-v3-b67c4702dfb2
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=6404;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=ECc5tuIFs0LwWRDKGDqwDCiIVv/HALKF2T9z9+woea0=;
 b=qLtU+6VS7t8yB/THO/avPGbzNLCIsbPnnicBWZYM2ZRIjLb1J6Pyb/CFnzd9Muid1+Uz8kkSF
 B2G4XSeow3+DMkiDC3nIjUPwpdcS22/T9j9Lr8IJyGPaX8vNwpOrg1V
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b2382f5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=-x5z6KlyJpaf0giz2FsA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 36__FW4jLjXtlUEs3FiRUdbikdDL579-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX/DRES3SW/Gdn
 voksImxrk2VkcNtkrfYke31NCN9DmDtUHTvbVWZMpd83zo2Ib2uECmjAEhqE1ssoRrFVRXVDVcO
 kPuxzugSHqLYIVstXB0KTW0Yuv/9JcU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX4NISSn+J+GSG
 QOIZVn6YI174V2hKPe+U3GFoJAIsO2OTDZF8r4VigFta9pkWw449nZEaeVFi+isaRo+uxPnXW4r
 W1V1psafN3GSIKoZ2hie1hznapEcJTzGjLB9mxKB6UOGr7PWwyPvwTs1pm3YGh9U7o9ooMufX03
 ef0vWCe5ktG66w2YRO42xBFa/TZkZjLp4udSyo1p9/94pYxw8aMRZWp5xkgitJBPgAXj/MgYwkL
 2r9BO0Pe9jX+NeUeRh0AZmt3itNm4Bm9CySUW7CPRlbIrY6bLNZDkAXGrIobk5K2xqmSITqwTb0
 EsewuH2Fx4guqIdHsr5lqfGbwFIZqbeflw5NZaPVHJ9llZyF0DDrK3yD70wf4MlkA79m5XjnUYn
 KrUCUHgPBjBZawYgLxORyaVxNswiKI8XtPRgi1cszg3YWdGGlAEubhC5LC73gteH4LO5kwbTK26
 2vC7G8Dqu8QxJAdPREg==
X-Proofpoint-ORIG-GUID: 36__FW4jLjXtlUEs3FiRUdbikdDL579-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

The existing DP PHY PLL and AUX configuration for the Glymur platform
does not fully follow the Hardware Programming Guide requirements for
DP over Type-C, which results in DP link bring-up failures.

[   38.158644] [drm:msm_dp_ctrl_link_train_1_2 [msm]] *ERROR* link
training #2 on phy 1 failed. ret=-110
[   38.160656] [drm:msm_dp_ctrl_setup_main_link [msm]] *ERROR* link
training of LTTPR(s) failed. ret=-110
[   38.167330] [drm:msm_dp_aux_isr [msm]] *ERROR* Unexpected DP AUX IRQ
0x01000000 when not busy

Update the DP PHY programming sequence and PLL-related register
settings to align with the latest HPG recommendations. With this
change, DP link training completes successfully on Glymur-based
platforms.

Fixes: d10736db98d2 ("phy: qualcomm: qmp-combo: Add DP offsets and
settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>

Changes in v8:
- Addressed and fixed the correct sashiko comments.
- Sort the changelog in reverse chronological order.
- Drop the commit "phy: qualcomm: qmp-combo: Fix error propagation in qmp_combo_dp_power_on()".
This change requires further modifications and proper testing and will be submitted separately.
The remaining patches are independent of this change.
- Link to v7: https://patch.msgid.link/20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com

Changes in v7:
- Rebase on next-20261207. 
- Added dp_aux_cfg1 and dp_aux_cfg2 for nord_usb3dpphy_cfg
- Addressed the sashiko comments.
- Link to v6: https://patch.msgid.link/20261028-glymur-phy-v3-v6-0-1f1d2e565a66@oss.qualcomm.com

Changes in v6:
- Drop inline unncessary comments (konrad)
- Fix QSERDES_V8_LALB_CLKBUF_ENABLE value for dp_tx lane from 0x87 to
  0x8f in qmp_v8_configure_dp_phy(). (Konrad)
- Simplify qmp_v8_configure_dp_phy() poll sequence: drop the redundant
  intermediate error check and the second readl_poll_timeout() on
  QPHY_COM_CMN_STATUS; return the single poll result directly. (konrad)
- Replace mutex_lock/unlock pair in qmp_combo_dp_power_on() with
  guard(mutex) and drop the goto out_unlock label; use early return on
  configure_dp_phy() failure instead. (Konrad)
- Link to v5: https://lore.kernel.org/all/20261001-glymur-phy-v3-v5-0-3848c2615d5a@oss.qualcomm.com/

Changes in v5:
- split two patches into more logical chunks.(Mani)
- Add proper Fixes and improve the commit message with rational for
  the change.(Mani)
- Fix the 2-lane DP that was broken in v4.(Oleg)
- Link to v4:
  https://lore.kernel.org/all/20260908-glymur-phy-v3-v4-0-ff22e5150538@oss.qualcomm.com/

Changes in v4:
- Split patch 4 ("Rework DP PHY runtime configuration") into 4 separate
  patches to address review feedback (Mani)
- Add named constants QSERDES_DP_PHY_CFG1_V456 (0x0f) and
  QSERDES_DP_PHY_CFG1_V8 (0x2f) for the DP_PHY_CFG_1 magic values;
  use them via a new dp_phy_cfg1 field in qmp_phy_cfg (Mani)
- Set QSERDES_DP_PHY_CFG_1 to 0x2f on Glymur instead of 0x0f (Konrad)
- Update qmp_combo_configure_dp_mode() to ignore TypeC reverse state
  on Glymur via a new dp_mode_ignore_reverse flag in qmp_phy_cfg (Konrad)
- Fix ignored return value of cfg->configure_dp_phy() in
  qmp_combo_dp_power_on() (Konrad)
- Make AUXLESS_SETUP_CYC, AUXLESS_SILENCE_CYC and LFPS_PERIOD writes
  in qmp_v8_configure_dp_clocks() rate-dependent (Konrad)
- Remove duplicated LFPS_PERIOD write in qmp_v8_configure_dp_clocks()
  (Konrad)
- Make LN0/LN1_DRV_LVL writes swing/pre-emphasis level dependent via
  new qmp_dp_v8_ln_drv_lvl_hbr_rbr and qmp_dp_v8_ln_drv_lvl_hbr3_hbr2
  tables
- Make 2-lane drvr0_en/drvr1_en values in qmp_v8_configure_dp_phy()
  depend on the reverse state (Konrad)
- Patches 1-3 are unchanged from v3
- Link to v3:
  https://patch.msgid.link/20260828-glymur-phy-v3-v3-0-8e73ce7c4636@oss.qualcomm.com

Changes in v3:
- Split the monolithic patch into a logical 4-patch series (Dmitry):
  - Patch 1: Add DP COM v8 header and fix register layout
  - Patch 2: Update DP PHY common init tables
  - Patch 3: Update link rate specific DP PHY tables
  - Patch 4: Rework DP PHY runtime configuration
- Improved commit messages with detailed explanations for each change
- Better separation of concerns: header additions, table updates, and
  runtime logic changes are now in separate patches for easier review
- Link to v2:
  https://lore.kernel.org/all/20260721-glymur-phy-conf-v1-1-7c8909552c5e@oss.qualcomm.com/

Changes in v2:
- Use the DP-specific v8 COM status register definitions
  (DP_QSERDES_V8_COM_C_READY_STATUS and DP_QSERDES_V8_COM_CMN_STATUS)
  instead of adding new N3 USB/DP variants.(Konrad)
- Drop the qmp_v8_combo_configure_dp_mode() implementation and
  reuse the common qmp_combo_configure_dp_mode() helper, restoring
  orientation-specific DP_PHY_MODE programming (0x4c/0x5c) and addressing
  review comments regarding DP_PHY_MODE handling.
- Include phy-qcom-qmp-dp-qserdes-com-v8.h for the DP COM register
  definitions.
- Update patch author to Ritesh Kumar.(Konrad)
- Link to v1:
  https://lore.kernel.org/all/20260419-glymur_dp-v1-1-ad1067a8e8ae@oss.qualcomm.com/

---
Ritesh Kumar (10):
      phy: qualcomm: qmp-combo: Add DP COM v8 header and fix register layout
      phy: qualcomm: qmp-combo: Update DP PHY common init tables
      phy: qualcomm: qmp-combo: Update link rate specific DP PHY tables
      phy: qualcomm: qmp-combo: Ignore Type-C orientation for Glymur DP mode
      phy: qualcomm: qmp-combo: Add hardware-specific dp_aux_cfg2 and dp_phy_cfg1 fields
      phy: qualcomm: qmp-combo: Add v8 pre-emphasis table for Glymur
      phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
      phy: qualcomm: qmp-combo: Remove VCO_DIV programming from qmp_v8_configure_dp_clocks()
      phy: qualcomm: qmp-combo: Add per-link-rate auxless/LFPS and drive level for Glymur
      phy: qualcomm: qmp-combo: Fix Glymur v8 DP PHY init and configure sequences

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 361 +++++++++++++++++++++---------
 1 file changed, 255 insertions(+), 106 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20260824-glymur-phy-v3-b67c4702dfb2

Best regards,
--  
Nabige Aala <nabige.aala@oss.qualcomm.com>

