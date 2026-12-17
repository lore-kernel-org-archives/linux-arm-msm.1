Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512295;
	b=BZOAYS5cjxaAcsfhhBNpRbIWwfuVZb8R1npHZxqIzgWw9v+vxWQw/xqkDj9j5RlIZsSg
	 +ex1LLUqMFXWmWQMlCwXVl0IiCGQxHtPxPKyfNB9iSiSwaMpxoYA6UPeCXT0+PE3ZwpKM
	 ggu51q9oFOsgWPt2j7S8/cpdk2No/1NaqjV8I5DjHYO9c4rwuAMOCGjUn82nmG2VIu4sG
	 EjYIicj0k4LxrLBtg9F1Xgg/lrWhzd6XzKV1nn3FVnXTdvIhva42RlgBGrq2ZvlkjtKCM
	 JWcm3/rYGhPLJsnvWyHplcxc8rVzWwd/L9gjUtAuXPGLRxSQOK/0dDeV0D20wDKMc2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WNOOvklBXpKmYn88U7P21PrNF8yAc2rzeEbFzldHc1o=;
	b=ZLWn9qmqkkdn1eVHxajA8ovo7Oj9OWNu6vaS7RymAUp36sjUrhfEdt/TpOJYVWedTUUz
	 f8wDI1/F3hYMmfzOcLBUusRU23KQ/yuoBxenyI2w0hkN7h7aC5gLeb2Vhr5yTVrMat2my
	 Th16gzKN9W6XiEDHIsIBnaP7KHo4xEavJ1TLMNg05QzJLYtwLzTr/i6XlfRxZbeJxTyAG
	 +NaQpLafiuUza/MavuZdrZsinsmah1OjC/Jp7dQjVpIh/Lcc1e3UnrIyBjl3vTRF6Flxq
	 qnLtf3SgHeqTKZoDQRKFyjdLUPERae3Zqx1h7527aZVVvVc7HgmZJlD7T7ztZoCmnQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fPtKXbkI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Nm/apWh7";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D265606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D265606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fPtKXbkI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nm/apWh7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQq8b1023183
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:58:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WNOOvklBXpKmYn88U7P21PrNF8yAc2rzeEbFzldHc1o=; b=fPtKXbkIoHV6AOSW
	GtXKGEviSylWepyiwHej+pjgy6cOkXvYIKxxDlR41OD/6wjKyNca+dAPdk/LBExI
	EBtrfATtewRm1vZ7M1Wg/KejL1NNhIUECASMPYYKAXFPeFo0jGsIj+K7huAxA6Vx
	OActR1oYM/gKLyajLdWBEKRcFPtHeqQsU+BVglQ0wrD5GdM1zX96sB0ju/QaOHIo
	t3CQFJclz7OIO7B96+YmOZ0B9z6iFQiJK86mBBXHG99mXFg57zWi03j07cLlgkcA
	cvdSYBOLEkFhMCZxgy8YOFyLIdpAeOam/2KlpfVRPJjtPKohfoh6kIthE6Q6pipc
	BAKnKA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3mnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:58:14 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd66551e02cso891715a12.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512294; x=1798117094; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNOOvklBXpKmYn88U7P21PrNF8yAc2rzeEbFzldHc1o=;
        b=Nm/apWh7UHl9OgRaLguYJo13ZB1+wPIO8h5QiVdY1/aeA0I92AhGC/hbIbFr6uZ1xc
         IyztfR/eeBmEipyIPWn/2MO1jWH926A+GIy0bCt/mKbcyUgfuZyoaqkcDA+X5aUg/bIt
         vGTEirxgCta/kzQF2EcdjsHWRQY3hDC6w6q0bqJ46r0UIvvcfRSVQ/5IM3T+A+JhhvOh
         TxR96bpWfS05KnVAq48jzcLNg7yWffVnBxCnXQFZaPcTQNm4tgDHAyuYWQbYE44iimX3
         nbX+WPBNiSAdxF92yH7zbet59u9y2Y8XXwmlTcaJr3AVV3WuWukqKmhD52TF3g1P4wqa
         ZFvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512294; x=1798117094;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNOOvklBXpKmYn88U7P21PrNF8yAc2rzeEbFzldHc1o=;
        b=EmB+LLkTvvrAgmCd0zCX6OVr6Vlm7yj8ZNf0Hi0ULuPTWDfKSGkTsSJgx4es/M4Lm6
         r85Tg3YldRyNLo508idUCc8K0mDB/HFJB7/2BdiMRnMHYJ1o2A3bhkX6T6jlGbEB63Rb
         V7Gpmh3O978HzKW6AM4huOkMzW6KCjsxDSRfT2sK5Mb2K7YOwiMNcVb+8QZWBnyvEbmQ
         zlqKrwaW/+qOdxjW8o3BoI69CL3oG9bENop/mYpYHcx+ONxagiKAcwwt4o0DXbW81Iuj
         Gx/I9ocLvx3P9L0DBWo87L5NAmjw+jpnfZ8W+31Nnm+BLwSGLfJFAC5O0Rq1lT/VG4gl
         q+/A==
X-Gm-Message-State: AB4q+uF9QgrdUWHSGpk6wPGJVTqQmd0I/PE+6hfWyQUmjVsw78bcMsrz
	5xUH8WeNswCXte4FM4kq5VJzbFIWSdkEFp/r4OvhRPpJEoYLeG2YqwmYlpTSgsxY8pBhMVrc2wO
	KXxU642W3HgQtKFW32YgFGEntcnxMgTrn/2KnBhg+gF+KiWZpME8kP1vQqHQVka1mUHZd
X-Gm-Gg: AZFdTZcl218HSWG3YOs36wBEtxt3z0ypX6KSeWt3iRqG4R/x/+HEsMiSE4/ZmQo/cjd
	bH9TgK5/QqwRohyHRsqWNk+kvgLYMd8VVvhGkKKqxdU+zCRsxiL8aQa9HVvVbnyVp3TU0Tpr7YA
	Rnh6pwtOPr6lnhXZyGdD3LRMWAdVeDn4vHMvB4Vc5AjxC+Vn/R8NCe2t3HYsvFaVqXl+vbMpr5Q
	ncM9oHJusYHk2HZW9I1rQfYdqyFGUDprw4ddkgCDHhQK3qgWgetWp9Fi3NOR8k6l0WSSX6+wc4e
	Sh9larifKTgRFZ1u57UUZ0dh0gHWjU/akyIW3isUMTaYnOuE/m1JhyLHGFzRZxfGWPSUbdEFGVT
	65Lgjo8QsPrSsJvy2X6OKVTxAWgAFM9vfnoUFOQuLCEljBSVHIJK1aJOy6XV8LfKwn4FpmmHnmc
	6L/F9m6sqZCgY=
X-Received: by 2002:a05:6a20:7fa2:b0:41e:8ab5:9ae8 with SMTP id adf61e73a8af0-429e9a9e10fmr1991458637.57.1797512293695;
        Thu, 17 Dec 2026 04:58:13 -0800 (PST)
X-Received: by 2002:a05:6a20:7fa2:b0:41e:8ab5:9ae8 with SMTP id adf61e73a8af0-429e9a9e10fmr1991431637.57.1797512293193;
        Thu, 17 Dec 2026 04:58:13 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:12 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:12 +0530
Subject: [PATCH v9 09/10] phy: qualcomm: qmp-combo: Add per-link-rate
 auxless/LFPS and drive level for Glymur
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
Message-Id: <20261217-glymur-phy-v3-v9-9-d3562462dfc1@oss.qualcomm.com>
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
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=6213;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=l7iBfWQCkmDdw3qvLj/59xupC6Sl51VcthuqXgQE0qg=;
 b=shoWug91mV+xls6XiVwGxwzjLZ96oFsH9Iy9uMqx2SwYGfsiWOUuQBZSsUNCrM68A4aU+IDZf
 PzNaPuUVR39DJ8MX50fFIZi0HlCG82TnFPyAABwx30EnenYv4bBNs/6
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: 1_5jLSN7YmHkjb8UwtszbHn_-GRnscyV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX1+QOv6/TzYWy
 8hXBUu2XrefexVNoH7Q+LhWcYnTPXNDTR2ontORjMYkjb6ghhbtTpPTys1OoXTlBJkNE9qFHCtq
 5E8o3+0AgQW28Lxn8sTXgD3cYbEaejanmCKylCzPz7jx09L3+ZBuQgT6IyP3M4NPXXluoYHGJzQ
 hDZE95J4W1wx6bPAtFyCUHpueIBuF+wVsw8kL93ecZE7lrlzupILK6ZryaU88uot2xZn5VNQGUj
 UMFdjgnoAcLvDxjqR0vD9aH2Liwslx8RrtH4twH13NVduttpaHmdmT+KfSRD6ejc+99WKqR4NSV
 CVRII/FZwgv6HenvWOeX/MfCD8UYyv8qCT2Bcxl65uvPVljYb6dBGYgnyzqZ5pAy1mF4C+pMzLY
 Wwkh4f6Ull3BfPZATbkCZYVb85QbiateKoRsCy/3NLG0AA3BdhvhP9eGRjbuKnS1zuQLACb5puY
 L32GzUqNx6mtByMY7wA==
X-Proofpoint-GUID: 1_5jLSN7YmHkjb8UwtszbHn_-GRnscyV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX69UCNMceaEgW
 Urn7H0a0ukW1ReWxwEoswniQgdlNc33C2XxIn8UqB8O9J6MrgHiHPMf3NW0sMufbqfhDvBPyGIR
 GoyclEwwfPYkfpoK/MGwBJTkO1ITbNM=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23dc66 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=H8RBPz8ouLndZUhEoksA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add per-link-rate auxless setup/silence and LFPS period values instead
of fixed HBR constants, so RBR/HBR2/HBR3 get correct signaling timing.

Add qmp_v8_dp_drv_lvl() to look up LN0/LN1 drive level from the swing
table and validate against the 0xFF sentinel. Without the check, an
out-of-range v_level/p_level combination silently masks 0xFF to 0x1f
and writes a garbage value to hardware.

Add qmp_v8_configure_dp_tx() as the Glymur .configure_dp_tx callback.
It calls qmp_combo_configure_dp_swing() for uniform swing and
pre-emphasis across lanes, then writes LN0/1_DRV_LVL via
qmp_v8_dp_drv_lvl(). Previously glymur_usb3dpphy_cfg used
qmp_v4_configure_dp_tx() directly, so LN0/1_DRV_LVL were only written
once at phy_power_on() with a hardcoded value and never updated during
link training, causing link failures at non-zero voltage/pre-emphasis
levels.

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 75 ++++++++++++++++++++++++++++---
 1 file changed, 68 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index f7473765f016..f00ef2db2370 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2697,6 +2697,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp);
 static void qmp_v8_dp_aux_init(struct qmp_combo *qmp);
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp);
 static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp);
+static void qmp_v8_configure_dp_tx(struct qmp_combo *qmp);
 
 /* list of clocks required by phy */
 static const char * const qmp_combo_phy_clk_l[] = {
@@ -3472,7 +3473,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 
 	.dp_aux_init		= qmp_v8_dp_aux_init,
-	.configure_dp_tx	= qmp_v4_configure_dp_tx,
+	.configure_dp_tx	= qmp_v8_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V8,
@@ -3926,23 +3927,84 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 	qmp_combo_configure_dp_swing(qmp);
 }
 
+static int qmp_v8_dp_drv_lvl(struct qmp_combo *qmp, u8 *lvl)
+{
+	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	unsigned int v_level = 0, p_level = 0;
+	u8 ln_drv_lvl;
+	int i;
+
+	for (i = 0; i < dp_opts->lanes; i++) {
+		v_level = max(v_level, dp_opts->voltage[i]);
+		p_level = max(p_level, dp_opts->pre[i]);
+	}
+
+	if (dp_opts->link_rate <= 2700)
+		ln_drv_lvl = (*cfg->swing_hbr_rbr)[v_level][p_level];
+	else
+		ln_drv_lvl = (*cfg->swing_hbr3_hbr2)[v_level][p_level];
+
+	if (ln_drv_lvl == 0xFF)
+		return -EINVAL;
+
+	*lvl = ln_drv_lvl & DP_PHY_TXn_TX_DRV_LVL_MASK;
+	return 0;
+}
+
+static void qmp_v8_configure_dp_tx(struct qmp_combo *qmp)
+{
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	u8 ln_drv_lvl;
+
+	if (qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl))
+		return;
+
+	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+
+	qmp_combo_configure_dp_swing(qmp);
+
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
+}
+
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	unsigned long pixel_freq;
+	u32 auxless_setup, auxless_silence, lfps_period;
+	u8 ln_drv_lvl;
+	int ret;
+
+	ret = qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl);
+	if (ret)
+		return ret;
 
 	switch (dp_opts->link_rate) {
 	case 1620:
 		pixel_freq = 1620000000UL / 2;
+		auxless_setup = 0x03;
+		auxless_silence = 0x06;
+		lfps_period = 0x00;
 		break;
 	case 2700:
 		pixel_freq = 2700000000UL / 2;
+		auxless_setup = 0x04;
+		auxless_silence = 0x08;
+		lfps_period = 0x11;
 		break;
 	case 5400:
 		pixel_freq = 5400000000UL / 4;
+		auxless_setup = 0x09;
+		auxless_silence = 0x11;
+		lfps_period = 0x33;
 		break;
 	case 8100:
 		pixel_freq = 8100000000UL / 6;
+		auxless_setup = 0x0f;
+		auxless_silence = 0x1a;
+		lfps_period = 0x55;
 		break;
 	default:
 		/* Other link rates aren't supported */
@@ -3952,18 +4014,17 @@ static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 	/* disable core reset tsync */
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 
-	writel(0x04, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SETUP_CYC);
-	writel(0x08, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SILENCE_CYC);
+	writel(auxless_setup, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SETUP_CYC);
+	writel(auxless_silence, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SILENCE_CYC);
 	writel(0x08, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_CYC);
-	writel(0x11, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
+	writel(lfps_period, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
 
 	writel(0x3e, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 	writel(0x05, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TX2_TX3_LANE_CTL);
 	writel(0x05, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TX0_TX1_LANE_CTL);
 	writel(0x01, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_CFG1);
-	writel(0x11, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
-	writel(0x1f, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
-	writel(0x1f, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
 
 	clk_set_rate(qmp->dp_link_hw.clk, dp_opts->link_rate * 100000);
 	clk_set_rate(qmp->dp_pixel_hw.clk, pixel_freq);

-- 
2.34.1

