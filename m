Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512269;
	b=L/pMm/qGuuZDNKRaG5v87wfmaYoIyeKQdDenJuca3gBTaSQ68er1l/edvWp8Tj+ek8Ri
	 9ZE/j6Cp11Zqd2Z6opHuTgJfQfoV7axUTW9Xverto/Gkl2si/bI5dXtWEl80zS/znpOND
	 w2Wp/Yw4UX65uJqxEaZ7F5kHigr4CYuIi8adZ78PFLLGpfh+mNyXSlB1VZ/WPDyThbgUb
	 PvcE2maICgWGKAroD456TfWblN6H7HhmyuQiOTADQxUcsygFXOmwAzEouV08ubLAMMcYh
	 Vi/E2e2uZIQkBDZuZdBs/H6u2hi+VN6VsW5dZ5Akhn75YYe8UxijqP5+rHgArRf5qag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
	b=V311uXC9KMSWE9W8CcRFMfHBQvBlbcyXKjZjdF9juFYBr5nUdXLswDRWOhpRB+7kEGZh
	 uxcyDyBsc9zoMpxWPgTh2OZaL4vC6+yRHp+uR9wkXmGXW41FNIzPaZBCPNpv0mZ1dmcEh
	 yuTwaqweYreDPCsIH3rgkrsQQCLK2dGiz/Ya0OFsY3FaMp8gPgqYjE267ZJ7J+C/dHo8+
	 Z13YZDxyRXKWnKUlizofje4zhrgElWqbdc94CuZ6Kau3h1kpKckxTwbJXu5jSnCAygsSJ
	 0m2j+nKeZui5y+DjyH3pp1TZvWGn4AG430hUxNyWEsRIEqLa5khYiiaF8YPdgYa9CGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hj+By/Uw";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TQcL79pT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 525D2606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 525D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hj+By/Uw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TQcL79pT
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVdX392394
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=; b=hj+By/Uwl5KDY+Nq
	xg80eGbmRUweSW3S74i2UacDQfw7rFJPSJm2J/4B9A2WfpL6nvLWSg1j2jT3814W
	AbPvf2jbUm0imsYjwoEBgbQBfyZ6yQd7+tfScrsvfCp3P/EMFiYgRQCz3E8ask4o
	fvCpn26h7+AwF4PqR6r7Wznp9/h4tNG7ZmrVum6/w5xsDP9pkxWG139eOM949T1u
	pL1CsEOZW8j5znHAVLqnSsEfUW9OWu8oBWlvkmZbOGOiBgc15oG7Ij4ayZdJBjNA
	ovVhM4b0g2g8G/r3S8pOyfcAxU7jJcmcF01soIv57CQY24aI/nvEESAd56THM1wn
	TnGktg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrhch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:57:48 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so601971a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512268; x=1798117068; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
        b=TQcL79pTTIfPhQfptIcMpFO3AqogmRzvPq2cGqkeXjRp/lzt91xtv2YTDKZZgF72e8
         JRuakH3/yeba3oVOZwkjORZcoxQiHhiND2g+RZyJQ9CnNLZq+AezUZs7O2Df77Lr3oml
         FXkYPobfquCDJ8fsW/2lwq9bpUNvyD4pMFgsQqzUwhKRFA0B0NWaC9aOo7whyv+zpuMD
         iv28LbS80tFtjPLLa3sLXxZG6/Xwy0POQ3aHfdbAsYM0p+LcoPaKStVhS+Yz/n7UnUSm
         PG5y0hNbRnXCrPw9AUbXdMofy+PlbRKnTHp76Ow3vVbf5pFwSlFZwwnj8OF661cHc8KD
         GW6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512268; x=1798117068;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
        b=zf1uBLTEo/QcntTikmuDyRRkPRHsKxnAEu6/E6SH4XQMYLkXOgvXiQtEhJCmkDuH98
         5/o7vbTb0CY4W0uRHZ5gtL8ywPahcc6+D3MJjfYICCXQZ+8zNiR/5p0IFJVD4NUnVbPP
         6nJ6399n065JxuTafhVYfWqBJgl5H0kPCBmSBKn0kOtGBUvmPbE7+e//KnaPdS/5kztP
         BnUyugx4l5ytjbSh9/ImkKJawEFnDoF7H9XxE1K9y07iTPUe79gHAjnBGHe+LVUnn/Vq
         Z2LGzQpxpM9bipw+W0FGavjVmfZL9tfr2e3VZ4b8uALDRdHQuztaq6sarOnThD8GRiDD
         Yexw==
X-Gm-Message-State: AB4q+uEjPBDvJPSZfcm5UTUfTYxetfnLMGH3c4+93CPXtJLsjj/DhXp5
	v6c00qeCOzSszyFRWtFvyoAJamATxvayvneI+Urw5Uyfu7Tyk2jHAd8gAF+2TrQ1ODDiICby9yu
	jYfAGxxF2c3NECun0zfoeZ3dTN2ynTENwMVbl3LeOIfF6z0+vhXIqIqxwP71YBxQY+KIC
X-Gm-Gg: AZFdTZfH/j8RtGl8RgFfedLv5IKQ5M/2LdYqIMEXxUT7xTZRoh6kAbg38rC4t4k13fA
	qC7wUFfnYDToCb1fN9UBNiO7VwIfn8dP5jli529fEZfPW7Rwpc3Ku9GGE3gwu5Ryb5sESzk849h
	6lIdg7heBGwunhnie5otcCoxFIovoDnRYX/+UpYDtR5eqbHyhgqDNlWVcFL8er/Fw89AYQB0h/D
	CluCMnb+Q37jq7UDGifJ2dfmb36Tm6yV/XbP4fUO2aZKOTh1ErQXB2CfDEQSg64D0GkXX+N83C7
	XQdC+wmZt4YQU7PnVY/U1MOBY5FwBvgEpG0When9+OK9LLGPngXhktiWBmXzTp3jOfoJ00NmX02
	yyQaj6obDuv1aOFHp16QFv21yRtTxwLoNMSaubC1DcYkWCzKmdKcdljtMJDIQLzc8ubg7Hwk5V/
	u3tSKfXY2gcIc=
X-Received: by 2002:a05:6a20:734b:b0:426:6a79:e66c with SMTP id adf61e73a8af0-429eaca4f90mr2018244637.73.1797512268061;
        Thu, 17 Dec 2026 04:57:48 -0800 (PST)
X-Received: by 2002:a05:6a20:734b:b0:426:6a79:e66c with SMTP id adf61e73a8af0-429eaca4f90mr2018211637.73.1797512267474;
        Thu, 17 Dec 2026 04:57:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:47 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:07 +0530
Subject: [PATCH v9 04/10] phy: qualcomm: qmp-combo: Ignore Type-C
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
Message-Id: <20261217-glymur-phy-v3-v9-4-d3562462dfc1@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=2527;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=7KJulz2p/JqCOtwpDpVUAq+rwYAPQMh4IuAgsxDCUV0=;
 b=I3pWzvqKgWCQKApzdl1QEKLAbmcK7qWrd4LGgtN4apvNPZ78jIMwHcQiKWCF5fuZe+gW1qcJS
 uoO3zgxchDpADpO7MkNEJkPksqb63Wyrmndz+0qKo4DIoGS5JOCzK7w
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXwwjIyNMGve+0
 lzYRr/AswRQysZoxX9ZY/Ug/BQ6WJVL4R+dDA1N67ne+ks2Epcn3mwiFinheQ6VEjYt4YKhqMNy
 6e4rTcoKhP+6fsE6fj1OVolraHxeb1I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX014cd0WcFDXL
 b9zSIzfzeEdxPYBfrybEv0ymhbF9EjFmW3VgNmMq39HqivHNHl31AcGbh2Lh09u8MyH3J9OLRS4
 Pl/XyyjUtZ++bUJmk7g3xp3/fFis3kZIu/BvdTyKSt6JebcSYBLc1Gyh1FBWPiCmqn1+/FwqPCv
 HqMAGTA4Fva226yQVyAQJ6uED/WYI1gjar8m+3JPcK9Di4eJFIfkxJM8hBJNzE9oQ2qSBNVrm/S
 wkfhFK8yq/4gHC9UyCmVLbZG/2/c9SBRcINMN8Owp8UlclnAFqIX14EH58gqm9OXEBbueXn9x30
 sv4VwVTxdmwJGfMXsaYIERNTo8bNB52VM98TFDRdTuQex3dUHMTxHhQxuhaO7Fh+dkjN1Mwclje
 HAj4qfWVy+uS4W2btkHW6QCcqwsmkk+CnGuv5I8x9C+u8qlSdpmp5TEJJo0TZr0UIxOPhuWRGtP
 Xs+1s66SBEpftElvzyA==
X-Proofpoint-GUID: oC6ItlxH8RFp2Cjs1j2TgoK9jXFOGkKR
X-Proofpoint-ORIG-GUID: oC6ItlxH8RFp2Cjs1j2TgoK9jXFOGkKR
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23dc4c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=I9iHhWb_IStLGF-kurEA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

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

