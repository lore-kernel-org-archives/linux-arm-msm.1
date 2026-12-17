Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489420;
	b=Ock/Eypnp1oOAopJCnYG24jGhCrGkpeVR5y1O1q6ZCLc6YY0CspxMWovpCBMBC0/GTsZ
	 IApdJX3F/sDa33+NDBp1swg0ZsRHjcMz+ErCDqoP4AI79EQVpMkbAjG7WvCC1jI3HvN+t
	 Cl8JHJxZAvBiVnBXM/rVBYYcAh4tJilpGCpWKdUkPB6MAE9YlFUQ5NEyiA8dopEIOEWBc
	 aY7oG28N14yOIuyDWmXXJ1gFCgiXGHcsFX9ql3ovkwkmARpZvooMXiBr8oLVK+1pvY0G0
	 OXMVKExrxsKrsnreZQcpWJCzmJwnf0xc5bDkvzxU08kmb1AuDFDfO4DVZ8EQ4a1ogcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489420;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
	b=rfvxBpVlz5oOYm/Kx5ev0LXluEslaSBq14pE3W66fV95RNezigF7UBQcpTvlxxgd4Q3W
	 Aly5VKjt0YA88L6sfXuhDVSIhrC/dHi1hVwjKdj5V+nEuZQyCYAociRxY/ehELp9wN/Gh
	 gnaWOz1eOMrGQN7P7mA//c4NcXJ3tI2xRj8VW0tD2G+SkbVohywHShcayesvPYoUdGOfw
	 zZlvmmci0i05XnUAtPeommL+i07vU9KHgpALqaaiO/hN3ppvDv4NDnaj5WVWe/MEhpIWm
	 MxWxKuUCNyu5HaEL4J6UEojMsmxmGjPf33gqtRlYuN3DlyNUF0UhAlJOD7bgclaEWYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="W1I6Ser/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mh1v0hei;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D04606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W1I6Ser/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mh1v0hei
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b3Yv1317937
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=; b=W1I6Ser/mCJ7p0LE
	2gwcnIA0oX2wkHhdL3llgsuekAWnDSMdh2t+xCYA5d/8mZQLlHnK9cq1rUpwIEEU
	ImlwVY2kPASGu6iYRN+tPHPpDmj7e5f/l4tT/MIy3CqGlXensPwVSgSDjy52EofB
	Wm7VcA5B5ZvuPqs8cHCPOTfProRNjjyqvxq7XBkiZ3irJOkTMC0uu/aU/CQe2u95
	RfQrZdGcz1sYX0NFDyYO78paDl3tePmNcpnSSO1BNHmpCacmM2iVEJr62gQaGoN3
	DjiDvnsI8zcCfiik72Ye8dNwu2ST/Y3pyxATvB0Hte93Uo53rDMAjoIy1CpvxIUd
	y49jhQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cha35-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:36:59 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso5084615ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489419; x=1798094219; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
        b=Mh1v0heiwmKrHFRZBPwEelgJ4UU3iWtKN2+1a3CUvOUgOPXH/4axyKqpMl35o6I/ko
         +eFQEcjw/oDcw5jOoufF3yYat44k21kec1SPAcnkTWD8ZQe0B+oYvTYJPST8jwtA2/WE
         3KXCj/0GmVzZOCjdnT47LcV6LjOeJr/Js/tgOzoxLQEiXyOz1XRczbnjfgajFfQRTeko
         zGVaiFjtTohNdIxFxFvfTU0/rCKW79qSwB9exNk/rDGPrZQR6xXJE3Cgl4sgCu3Ja2Fa
         q0HhAnQyfySWHyBFYqSY4yQTOliWUcHMb3/Lo2rc1bh+s3L4PuQL+OG4auuGwYRCT6Cm
         qH7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489419; x=1798094219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
        b=A9Fj02bXM9be2W12BeCcnJdUI9D3NRSDWRGZI77TJKMFFMu60fWNNHywux0CAjjlG1
         meJT65tnkHF5KgKods3CBLRWZPx5DjIkozsIk+qrLrGJi1/vMJXPVw2bgpvLGgVMLrvb
         R28EL2QwISKADIa+M0M62xmz3gwfssl6lCd+/TXsJOK2XKoPQRh6Q+OTKVc9qADQ9xzh
         n4wIplwifA8P/LxlKQLYPMWyUyv6c3jUn68yHtxeNQGIvhldH4phBavNmqi8BXQCR6kD
         3Eco7n+m3yypJr17OSUHy8YQvkSF2+nZVelWiTtJR6Ah+jsE+s8qF7s//PO02QGJVJ69
         04aQ==
X-Gm-Message-State: AB4q+uEtj4XIZIRzdZw4XJtOuItXhmATU45ZszWCZ1ov+B/s2ucUylzV
	yvibgWZUzHy3NYf7MXM8n8DlIoaKnoXaw2Pld6j0nXzG1GzhHB/BC44AfsX5zGpy/bCnugNwJwG
	t3BR3M9wmE1m87oJSmuXubkpX2E7bsoKrfihMQDcW7p5oJoXPxaVNNWQ1TyvRgXwvIdop
X-Gm-Gg: AZFdTZdde2lVch/uAIDXhR51EeDZB3DpVMtX0TE/Ri8pOg7j8lWe6Bc7904niqNUokC
	pOS2xZcf8LNjEUTDuKtnwwho4aRH8ho9UWYoyPTU3obahppvgVqSx9Rn4dVdFo+ggJ5hBn7mgMF
	TZuZ9Ag9TmUeUYzLyONlQMPOoHbOPn5gzwfEXWa/YYFqRFeyVEv2vHfKsPzR0c/rVu3wms35lA0
	qLsfdmeMaNsolZVFbSNJrHrI10Jih4QD+3kgaTt/6qxaGgEsXaem/hq4NaDsgZokNC/uve+WxmD
	OAX1v/LkPNgDwgrEVvYewwtuFjow6gEM+mmbTbUcD/Clok31zKyPO7jqVcVR1qtNVAhhA4qfK5y
	t8LYfrfw0h58Rgh/edmEQ0MTLDb0MEktKp83iUgoG14HLWl+0dw+hvnZj+ONxCNZqFc2Zg6tgN8
	b1jHUt/KzoE6U=
X-Received: by 2002:a17:902:ea09:b0:2f1:8e40:72bd with SMTP id d9443c01a7336-2f54926b2c0mr10553255ad.53.1797489418871;
        Wed, 16 Dec 2026 22:36:58 -0800 (PST)
X-Received: by 2002:a17:902:ea09:b0:2f1:8e40:72bd with SMTP id d9443c01a7336-2f54926b2c0mr10552945ad.53.1797489418367;
        Wed, 16 Dec 2026 22:36:58 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:58 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:20 +0530
Subject: [PATCH v8 04/10] phy: qualcomm: qmp-combo: Ignore Type-C
 orientation for Glymur DP mode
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
Message-Id: <20261217-glymur-phy-v3-v8-4-404b959b4d03@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=2527;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=7KJulz2p/JqCOtwpDpVUAq+rwYAPQMh4IuAgsxDCUV0=;
 b=Y8ytyOpyXTlnvG0zwtbMTZr8fGFOBUfBT6qd1iXavQKE7HPRmxAqXi9cNmbWHXBu7yd15V70r
 rEiahMwqXrRCDNACwGjxg3rblHgdVqAzC6kSpRqqq+Y0kJfWoRWQ753
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX+f5Mq296VNl+
 ufKrrdKPxuFdBRWPivYI9GipBdVbdjjqjO0xDXeKPbWrSCvi1kIiyF7k9gAh4VOG201tbB7xUCt
 LjE0cbcRntJFCO0bUdchCJwBToAdEWw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX6m5F2i+By4TM
 johNZ96ny07gWHWeHzJrFBivBO3YRNMYDsOBMJipkN8OLoXlMLMGaqfKWAsNUr7BH95YVrEFjfy
 nYkZxTub+qq6etW4vwXYfvAXCjnSzQnWAMgNrWrrk2z+v7ScySZlojGEt/FjhTxf8S2oPKVR3uN
 JbEMAXhXdXwooCwayGw23ohKKcwdWw0A08T8qxoNBZ13ZmTF7Zl+Kiv+8h0NrN1Nith5GIEW1ts
 aRe3S3yUGOZDpXGuf1IE+UU3HU++LzwsLs4Sv+Q7EnbO43aOrPlTyj8z1Ez2w0j6DCAPaECwuDq
 LP/O/mjyblJIl8GrXJs2TCVjHj6JmdmoeNuZLePxYTiXcL64PxVRYZm3ROllsGRhxTIzw9zRUkJ
 mPcN9saja4srA/0zfQfZwu2xlLsFWZRv/bgNqmSChgwstvMOAe1I1s3xHhJo5F+zmSulplfFmUT
 jijBIQlGw1f1gEznrfA==
X-Proofpoint-ORIG-GUID: Eqhwc6myqNcHM2y89u6Hfll2SP0Vik-M
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23830b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=I9iHhWb_IStLGF-kurEA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: Eqhwc6myqNcHM2y89u6Hfll2SP0Vik-M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Glymur platforms use a fixed DP lane mapping and do not support DP PHY
mode reversal based on Type-C orientation. Add a configuration flag to
ignore reverse orientation during DP mode setup and enable it for Glymur,
ensuring that QSERDES_DP_PHY_MODE is always programmed with the
fix mode value (0x5c).

Fixes: d10736db98d2 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index a51e5d6fe832..916bf07e9aa8 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2568,6 +2568,9 @@ struct qmp_phy_cfg {
 	int (*calibrate_dp_phy)(struct qmp_combo *qmp);
 	void (*dp_aux_init)(struct qmp_combo *qmp);
 
+	/* Set if DP mode configuration should ignore TypeC orientation */
+	bool dp_mode_ignore_reverse;
+
 	/* USB4 specifics */
 	const struct qmp_phy_init_tbl *usb4_serdes_tbl;
 	int usb4_serdes_tbl_num;
@@ -3432,6 +3435,8 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 
+	.dp_mode_ignore_reverse	= true,
+
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3625,6 +3630,7 @@ static void qmp_v3_configure_dp_tx(struct qmp_combo *qmp)
 static bool qmp_combo_configure_dp_mode(struct qmp_combo *qmp)
 {
 	bool reverse = (qmp->orientation == TYPEC_ORIENTATION_REVERSE);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	u32 val;
 
@@ -3638,7 +3644,7 @@ static bool qmp_combo_configure_dp_mode(struct qmp_combo *qmp)
 
 	writel(val, qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
 
-	if (reverse)
+	if (reverse && !cfg->dp_mode_ignore_reverse)
 		writel(0x4c, qmp->dp_dp_phy + QSERDES_DP_PHY_MODE);
 	else
 		writel(0x5c, qmp->dp_dp_phy + QSERDES_DP_PHY_MODE);

-- 
2.34.1

