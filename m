Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806833;
	b=z3Kjs3EgtriF1Pt45hHgkItBz/YCmaWzKS1b/w6itHyfwAxYQqSc3NwY4Z4cfEEXeVkf
	 basGo+F4rnMvhotfEpbbIHmY0rcP9QGC4hWJN1lLjr7oDiwYhWCNbRIYuUUHntjXhLrqf
	 DOG+GOTzLSbopDosZxVgUdvkP+hex7pe85hApItsrv1AozgmEC88JViE91VLnWflJNfPc
	 1OeY6tIUX717Pvz9yFNjROj7t8xw2oPepcYkP1CT53M2Rhbp22nRKRId/We4RBxh/l0OC
	 pQuTZ2tHzKziA2L8KY9JohrC0gCmsusUGnMSR2lL+VyxmPnscO0FbjexyTURC7yUaGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8ybMDGLRTkRcPPtuzt0aexIs89YxWslY2ZEqCCzy68w=;
	b=2XviBTwv88tKvH7jHvXSe88TjMmQuyVtOaXGYWO+Xnt0E8LvjUILXsyaCdAP9qYONJoz
	 4xqqmrRM3KsDmcSjYZnCOQEdqDw/83ohg5mXxIPTuDzOSwajLvVzXYTjkCDsdyVrVHkDT
	 gl/Vd7dfBKeKLSyQRoz1LZ7F3XPG/7QHe7jjOsZKvVE1UPXE43dorqeknyi8rsWB11ZLQ
	 Ql1/3aPzj64lqguOef3lAmh0W5+2IXplzNt0jml6pfv1wIHnOVD9JOr7v348LqJvYEtEJ
	 1dCEPChCbfcuQzU19bxJ6fSchrAmaukw5GtenYlZiL4Am+7EbweTI8qCTkX/HEWT52A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDgVQSka;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C1DOrKvp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A911606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A911606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lDgVQSka;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C1DOrKvp
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97a9pm502607
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 09:00:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ybMDGLRTkRcPPtuzt0aexIs89YxWslY2ZEqCCzy68w=; b=lDgVQSkaCSFig4FE
	vNImdSQhA7M3ZFJ7PaFcLPkLnugffenI6a4mOng97/mSjtKu/crDMprow2FsniAm
	ABydDi1RXxZ122H6D7oBmpUbv427JudGwOpnKAxm4izMbV1ad+V7dKQsTi26Mo2f
	vpLk/zWkBNcG3fFhcYVhwqx59rWJF1RwXfre2LIsO+/3rEanAwH9mW3XZv3qPwyT
	4MYrtjLND4tI6ZsaFEGvMs99FeDEGcD/RSOB8XYCVHMCXEXQJQhdWKIyCgbSxN0b
	EVOdz9Hp/buTiMPI0eGKhygqGB3MUBoz0BdW8EUfKowstrFajYiZUoqz9FbnC/3y
	5qx8TA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmscs7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:00:32 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1426c0ee8so7502985ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:00:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806832; x=1797411632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ybMDGLRTkRcPPtuzt0aexIs89YxWslY2ZEqCCzy68w=;
        b=C1DOrKvpzXHBmX4NmxLEJxa+2uCmFVz2lOmxr0+z8Ns5cAaNERD2AqbbrIQqO5lhYI
         x227bkTyR5R9Q+SzQ0fo/tXkee14Uu2xd3eusIcqqMvffw2S/o7E4Q6VTyUPR7gjJ6vt
         Igtk3tmNvwgHEweVaHzDIuDwGW4WmwlMU2XiUOk5E0xfaxUVz6+X/Y7iDm4zVgx2S830
         QWKEZbA7iozhHoKUrvI0Vq+jTf1fgQAWkWvXEr3eckv4GPltLPUoYx50PVdJbr2iOioZ
         blZvPwEBrk+k/J68FK6RGr0JIJnRX4NZVvPmeznvDpWyiVo/U4/PjKl6AKMQzwFZq9sn
         oLCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806832; x=1797411632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ybMDGLRTkRcPPtuzt0aexIs89YxWslY2ZEqCCzy68w=;
        b=06MSJfIa7XCPIkkUhKbNwlrA7ccEzb5Ph3wEJkik2N73peBYqslJ8BUVCQQf6U+/SZ
         NxUQe5Dv6Mmr9wdMyLotez8pH8QKRHVHo73y1YX6s+sSEH8eAEJpfK3h9kSw8fyUHtl6
         SOc67ntbonCTaGY98qQHZddNZKwBWothM9Co/8gE5jVFfbnhQ3y8nL6lrLFvlShVssyu
         8CoU1523Wje1fC2drMFg760OL34AeC51NDgpq9qRfwL3r83NB2X3DSbfV0HgAQ6z+w/Z
         SkQs4Iod9Yr+B1g+zhiY6OtSy3Nw6m6eI9ExBhuMBtqPCatErQqkbLEPHg/TxFHkzSNZ
         wZBA==
X-Gm-Message-State: AB4q+uFPiDIohHZhgJkGQHMyahODQY/R794OVgBG0e5ewnyD8Q2CuF/0
	1aldaTR0cgsRKTfaEXIkdDAWSHkpTuG+mZnxAVZq8p0YiTeCJPCv4oxfP0jIvZ/RH7mEiydK2v1
	pGxWluWtN6Qz9Hvi3EFOajS1fGkhBa5uGF7bHVREgeIgWUDiVGBAE7EP6ksG7+81LLie9
X-Gm-Gg: AZFdTZdDpdWM27zyvSbS6ASqbVZvV6+n73U6BUxMb8OuzRMH57oEyuYuL9qBipbPZh+
	KNk6R73eMR3EmrHY9X52MhCSn16XR+znLUCXpnUa+XhYy8PWxeJxVdLN3TugCH9ofCS4WqxE4j9
	voFsGwJT8S3eumFnVFQekk0hAF+5OJm0ma0wtTVzfC/pMlRA0VUejrm8VXmc2qCf2RSisRhaQ7l
	gXP8kOiwqppcVpZTaacdOwcGsbxPHbsx0VOoxcAyBqZprmF5XKA//Uj9j0M5x9xe3XUOqAVRnsd
	TPutL87CER6W7HWci4bf6f2T49ybxdBRHG2EWY7bbZF0DtaN7QYoQ9vZqAaK8agvgVH+n1m35qW
	w12pCNPruoHru+EE/2UXePSKJTALXRLpLACG6m+lIAy5rXnB8isrraqI73ZuL8IafLFuLp4PfTt
	pW
X-Received: by 2002:a17:902:ec8c:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f42c429de7mr20917915ad.38.1796806831859;
        Wed, 09 Dec 2026 01:00:31 -0800 (PST)
X-Received: by 2002:a17:902:ec8c:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f42c429de7mr20917385ad.38.1796806831337;
        Wed, 09 Dec 2026 01:00:31 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:30 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:29 +0530
Subject: [PATCH v7 06/11] phy: qualcomm: qmp-combo: Add v8 PCS-level drive
 level tables for Glymur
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
Message-Id: <20261209-glymur-phy-v3-v7-6-f4fbde8755a0@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=3473;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=j9IGVyreTY3ATUwsXGl7oNAytRCEogVI+U9YY/RSqRY=;
 b=aVmtnsp2grAeR7IHZGXOc9rcWjhARItpDePDRr97Vky3TjtuTgGr0OmCQOzLXjrpoCSJKF+on
 yOXtHI8IliCDZyALw1N2TLFPdRNgxC3DoNEryqL4kC6CE5sGhGEOrpm
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b1918b0 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=pJ9Jp-POzqCVGtXzzgwA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: VKTvvYJQsyLem55syIO_fuU91W7YdbVf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX3A8QDGikmcb/
 HoXVAPZXVLQATsDRfDV3QTCh6LuFbrJIW06UScyWyqnDcIInwNoAUd/OJayQnDMHruHLNNt195R
 jPkRzdbdkNX9vuYPlfPC6KKTXsmPv6k=
X-Proofpoint-GUID: VKTvvYJQsyLem55syIO_fuU91W7YdbVf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX4hi6pEUdU24T
 UvWjH2+Ojd/s1fEXngevwYoUT1KFXDYzPQK2OIqVIJCdEZps447SR9CEAVInNhHsZNV9ABLfQ3q
 Kx0w4dx+NQu5RHuXVM++hX7dJFGXVJj8koKj37gu5ooDorIrIMJitE/DeX6m39Pi//nofwfOZdj
 5NwixcxeA9tuJSXyXtoR+WGawKsuS+9baEx8s5+MDIxMNRy2s3rKOhg8Lx3C3S2pB4fX5Ufmwwj
 2WXa8OZqnQvGinis9JQb23zPZJkdFuU0InOrK1Wu3qYVKa7Gtx9Fei58R7X1YLmFCEHgKQRg6+V
 QQOJ2hfvDsp+Ls+3JB/6T9cr9IX0TeXH8J/Auw5+dKdllkVFyy3prCVNRj76LWaVUQgu6PPV91L
 dQYrXPFYt0W8ZNsmc89M3kO5Vpj2wzgGjAWdsvdGiiRA9/iP6D3Y+15U19HI3yZokU1UmBKPuUY
 UP/2poFuafq0ZcypjHA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add PCS-level drive level tables for the Glymur (V8) DP PHY:
- qmp_dp_v8_ln_drv_lvl_hbr3_hbr2: LN0/LN1_DRV_LVL settings for HBR3/HBR2
- qmp_dp_v8_ln_drv_lvl_hbr_rbr: LN0/LN1_DRV_LVL settings for HBR/RBR
- qmp_dp_v8_pre_emphasis_hbr_rbr: updated TX_EMP_POST1_LVL values for
 HBR/RBR

Add ln_drv_lvl_hbr_rbr and ln_drv_lvl_hbr3_hbr2 pointer fields to
qmp_phy_cfg to allow per-platform PCS drive level table selection.

Wire the new tables into glymur_usb3dpphy_cfg, replacing the previously
used qmp_dp_v6_pre_emphasis_hbr_rbr with the corrected v8 table.

without the correct v8 table following issue can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
mode entry/exit

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 56c5a7022bc0..2e109b59f009 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2481,6 +2481,27 @@ static const u8 qmp_dp_v6_pre_emphasis_hbr_rbr[4][4] = {
 	{ 0x22, 0xff, 0xff, 0xff }
 };
 
+static const u8 qmp_dp_v8_ln_drv_lvl_hbr3_hbr2[4][4] = {
+	{ 0x02, 0x12, 0x16, 0x1a },
+	{ 0x09, 0x19, 0x1f, 0xff },
+	{ 0x10, 0x1f, 0xff, 0xff },
+	{ 0x1f, 0xff, 0xff, 0xff }
+};
+
+static const u8 qmp_dp_v8_ln_drv_lvl_hbr_rbr[4][4] = {
+	{ 0x07, 0x0f, 0x16, 0x1f },
+	{ 0x11, 0x1e, 0x1f, 0xff },
+	{ 0x16, 0x1f, 0xff, 0xff },
+	{ 0x1f, 0xff, 0xff, 0xff }
+};
+
+static const u8 qmp_dp_v8_pre_emphasis_hbr_rbr[4][4] = {
+	{ 0x20, 0x2d, 0x34, 0x3b },
+	{ 0x20, 0x2e, 0x35, 0xff },
+	{ 0x20, 0x2e, 0xff, 0xff },
+	{ 0x22, 0xff, 0xff, 0xff }
+};
+
 struct qmp_combo_lane_mapping {
 	unsigned int lanes_count;
 	enum typec_orientation orientation;
@@ -2569,6 +2590,10 @@ struct qmp_phy_cfg {
 	const u8 (*pre_emphasis_hbr_rbr)[4][4];
 	const u8 (*pre_emphasis_hbr3_hbr2)[4][4];
 
+	/* PCS-level drive level tables (v8 / Glymur) */
+	const u8 (*ln_drv_lvl_hbr_rbr)[4][4];
+	const u8 (*ln_drv_lvl_hbr3_hbr2)[4][4];
+
 	/* DP PHY callbacks */
 	int (*configure_dp_clocks)(struct qmp_combo *qmp);
 	int (*configure_dp_phy)(struct qmp_combo *qmp);
@@ -3460,10 +3485,13 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.serdes_tbl_hbr3_num	= ARRAY_SIZE(qmp_v8_dp_serdes_tbl_hbr3),
 
 	.swing_hbr_rbr		= &qmp_dp_v6_voltage_swing_hbr_rbr,
-	.pre_emphasis_hbr_rbr	= &qmp_dp_v6_pre_emphasis_hbr_rbr,
+	.pre_emphasis_hbr_rbr	= &qmp_dp_v8_pre_emphasis_hbr_rbr,
 	.swing_hbr3_hbr2	= &qmp_dp_v5_voltage_swing_hbr3_hbr2,
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 
+	.ln_drv_lvl_hbr_rbr	= &qmp_dp_v8_ln_drv_lvl_hbr_rbr,
+	.ln_drv_lvl_hbr3_hbr2	= &qmp_dp_v8_ln_drv_lvl_hbr3_hbr2,
+
 	.dp_aux_init		= qmp_v8_dp_aux_init,
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,

-- 
2.34.1

