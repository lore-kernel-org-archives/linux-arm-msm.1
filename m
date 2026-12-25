Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216144;
	b=24opk9OST6xuZnQls/3k1VRPJDmjRwuHEKR2pyHiKcs4Ik5VRW6tu21CQ6FNiSULPf7Q
	 kN2AuYvxfpcha0/7s4ICm1VbSi0M0maXmH2eT02pvy03rRgkV0TDN9o7WlR0vSH7vzwo3
	 XkXsrMO9ShXezFC2A+DEf1rMmFyRONQZl8EHwQ9uocM9uSbfMu5d1bE6i+NvZoEUTX7XG
	 m5zRhi9XG7XOHhLdQk9N63iIUygv9dLAWj7H+p3WtsepLqUXAHZCxPPar9R4x0O3Kh5Ly
	 jTECXgj9RNv48h5LBQlqsLE6Kmg7WD6GShsuac7WeKM/IKrSPkCHSZyIGlZWrVds5cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216144;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ijkkvX2mhB4+8m7BZqcl/VBd2vDi4nqw5s4F8/qRqoQ=;
	b=VQyngTWNq+1P+duupVRrP0YfKROf2B0/+xsKsnjfNZ6oIx3eVof1dJZjWsu1Aude5rZf
	 WFx9XmNRwEqeh6KOHT6g6P2AtVKcUYYse5esQJeJhz2/KEU8U6A1Eb2fq7FemdPCAUTDi
	 SJ18qT2g2L1bbMrUvLnHsaaVlH/AsnBJKsy6b0EotZ3B1NGgLZTW3TwSbPDmQy4YzACw8
	 Xz9i7217EtipRkka8rakzO/DfXp7OCbA5DOBODfhM95lVPIVQS6y8T8KOhqmoor7NFX8f
	 FMnVidTjQUh6LTihVSZb662y7A4Ge7NOh6m6Vpr4XykFYU2So/yYzvszOivuWjcQe1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a23hvIld;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HOg5PlPC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E004606A33A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:29:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E004606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a23hvIld;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HOg5PlPC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1BKi1736432
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:29:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ijkkvX2mhB4+8m7BZqcl/VBd2vDi4nqw5s4F8/qRqoQ=; b=a23hvIld44Sja0uS
	OVJ/B/jxVbEoUXClzjACq8mQ72gSUVFSheXrXsw3M7CFoVeU8sZ/Sh9Vke1Lhq0Q
	6SLfWm3w18z7ickfakH0sTN41Ns+GlRe0CC1goIcT5x/dmGsbTGMgxRdFNN7cU/W
	jVAE1f5J10Of/b5xvszZRlajRVa3GkLgP/jTbnd9UEk1g8TL3xSss7F+98b8mO5Y
	aV2gDVLeaiOfPs1yrRta0X4oKAD6De1oudAFoo4mlplgmO+M4Ny/79yUPvNO+TWN
	JvJyldZpwYv0qTLWt8uuLc8V0LDcb0r3fvjJcrFJy8PIciDPVoKF91hI3T477TtB
	rMGzIw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wh45u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 16:29:03 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b620482f57so3903005c88.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 08:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216143; x=1798820943; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ijkkvX2mhB4+8m7BZqcl/VBd2vDi4nqw5s4F8/qRqoQ=;
        b=HOg5PlPCS68JVi2Up4xbvIOPWbcptJ1PdMq9c2uS7P0QhtP6Y3d3pSiLcUoIMWNaZf
         3DbnLb0feBrW6CD3dbg0xFxnGJ82iN1SGqREq3zfpfYqdJlNK8qT8J/R5u9xcIWo6MzZ
         at8/P0ecWi6qkUdwVrn+Y3vsGyfywglga6laG42CNYQlla1sHPnQE/SNvJjuX+M6JDK2
         UVj96v4tCRuz9x5Nol24G5iCt/CapVDsqh3BCuQXX5wU7K/jFHfv2Wj935c/v4ahPFgA
         6MINCMqwOMXcQSKpiEu1kWaPR3AASJmX52ZV9946X02Nxm1v78lxEv2WxolzlZpwvT3u
         /W4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216143; x=1798820943;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ijkkvX2mhB4+8m7BZqcl/VBd2vDi4nqw5s4F8/qRqoQ=;
        b=LEKHYDpuH4TbiF9mDCM9l6S8a+iLZIRK+soYk0BLqMavnUUekPTVCjmNwH5S/0WoI9
         qaKDivXq9vi/Ue9jROHotcuVXD7LelyAKGnIoudBsjlNIZS/5A5gx06jzNgZReCN4Z/g
         oPmvqN8qipOsw0/Nl0nevypAPgMG8CbEl0IVoKPM7tuCs4cxHPTTrQQ8pp1fpc4+7XRl
         RZG5w2EsxdAj36Lw8+8tg/hv17y8UA+uGtSPpi8DRTe071+UGRo9Ca5miCLpMi31BV3l
         BaRuiagSZik7gkiQ0ZVqvqSDCQWbivk9iDPEVvThsP7SLUG0jcP4si1SfPXeDHzwCHeJ
         5TGQ==
X-Forwarded-Encrypted: i=1; AL+hErFek3UThyU3tWdvsVh7a2Dl5LHvh6FKqGBEZ7MyXWMkQFuLJHUdidwLlqZJM3RonBCZABg2SbWZ9ecizLq5@vger.kernel.org
X-Gm-Message-State: AB4q+uE506Sl52gBoVJwjfwZHwWVoj57v6GQVFVlqGjAI6rPw/x2wqX/
	oRByaJcHSLWEOgZDdPpFHonoaHmFVf/r2vyMHfebXPaf97MnBuz8XD/8QOVBev3YQ8Qi2vq7hOC
	6aOSlgCJB9NEHzqQPnGp2W3qXuQPX0TyK+yR3d55NI8uY7ARAdx4p9fhasEZbUfxU5grQ
X-Gm-Gg: AZFdTZeXshd7whIda3OS4mIOB1m23oL2YyyepgmQ1gWdKuVmYHTLBUUGCh77F1Dg86q
	7QCLZT0ldKxlttPEJMgU7Jps2WgiH2teEcroBP5Rty2U8tYLbFsdEO7CVwqPglus5sUoCCf7VwR
	BD2qERWcOhds77ejveuXwjP7nSSfuPdv3jpPbkO7iJSaZZdJXrKuXKwVse7QwI+YsyZ42qr+VNH
	1+AgfWW4P+bOocZf5rkRaUKX3PJpotL9k2i1xZbVfflLBqDljb+dmpnyMGhBxlk1fpR2TunqOoY
	DQd5UL0kfI7Obq6yh1XZODr0OKCo4Ov5H84z14BBG4tasG/jalKbOP2aA59YuGR1Q9iKhKrNIYS
	jKguPf7MIwhPcWJLPvqmrtOPLT0436OFZsDX+rD63h67FgJ1VljI22DahX4crlvpdDm+QunJN5t
	iZk/5/QVM1cdbfb/A=
X-Received: by 2002:a05:701a:cb92:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c9b60ceeadmr10667174c88.10.1798216142802;
        Fri, 25 Dec 2026 08:29:02 -0800 (PST)
X-Received: by 2002:a05:701a:cb92:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c9b60ceeadmr10667137c88.10.1798216142219;
        Fri, 25 Dec 2026 08:29:02 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:29:01 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:45 +0530
Subject: [PATCH v2 09/11] clk: qcom: dispcc-sm8750: Add support to control
 MDP clocks using CESTA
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-9-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: HHvRH31cz9pAYk71R6sIPwTJDvnB4BP9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX9e/BBvOTAQ4Q
 yBTB1+oOKj25os2GgoaGBumuiEWQenz/nArBf+Zj9CumoThdWyn7EqyvHGeeMUivrG0DYhd4+o9
 ve6mNcLwXwam5uMCXNdJcYd6pf6LDbwVmc5kM919QGzUbFnot4cysSysdYC4+YiXpDoKLNwHqjQ
 L5/Ae8imRvwtLMYfKA8/PRInZjs+23SLcGm4mFvsIjxfLu7mKSl8GAQs/Jggul9izb6mxi9P8PK
 GIEsvON7D5cpSVu+Z2IoISn6GAIpNQNCNoISN2GfsSIKKMM8siVi1brfzx0RiBgAInon5YbIXtN
 Yb0oYZsTRRqLUDcLVkiRDtM1pgGo9/cegM/9J+QN3xcyd1AAXg51LR9V/vuV1kKWI9Bk4lpICti
 Eo992OXAelXFZb1MWK1S1Ye8SIfQLqq1uoCZfs3IAGWL3TTaZnfleKy/WbeuBR22yM8ptEG7uj6
 GqB3VhXbkLAkh9GmO4Q==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e99cf cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=XjfBnMjlHn5Gu7V44uUA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-ORIG-GUID: HHvRH31cz9pAYk71R6sIPwTJDvnB4BP9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX5SLSymxQ4Eyb
 tczx24UXEfSIdMIsuHFB6YFpo1xB5ZNjEBwyASMfvcpVofH5jI30GyzEkVmdthIMSnkhjpFtqs0
 M6dTsuzmmXWOXZE+uYMNWnlcReb/6tk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

Add support to control the DISPCC MDSS MDP RCG and its associated
display PLL0 through CESTA hardware on SM8750. When display CRM is
enabled, the common code updates the clock ops before registration to
use CRM-specific ops, allowing these clocks to be controlled through
display CRM hardware.

Also add CLK_GET_RATE_NOCACHE for display PLL0, as CESTA can change its
rate outside the PLL callbacks when the RCG requests a performance level
through CRM. This ensures that PLL rate queries reflect the rate
configured by CESTA.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/dispcc-sm8750.c | 79 +++++++++++++++++++++++-----------------
 1 file changed, 46 insertions(+), 33 deletions(-)

diff --git a/drivers/clk/qcom/dispcc-sm8750.c b/drivers/clk/qcom/dispcc-sm8750.c
index 3205ce5c1ad9e00c2aa92f1c54866254cd777541..14ead1422e6666e615de4fe55ac4a0dab0d0892d 100644
--- a/drivers/clk/qcom/dispcc-sm8750.c
+++ b/drivers/clk/qcom/dispcc-sm8750.c
@@ -70,6 +70,10 @@ enum {
 	P_SLEEP_CLK,
 };
 
+static struct clk_crm disp_crm = {
+	.max_perf_ol = 10,
+};
+
 static const struct pll_vco pongo_elu_vco[] = {
 	{ 38400000, 38400000, 0 },
 };
@@ -88,21 +92,22 @@ static struct alpha_pll_config disp_cc_pll0_config = {
 	.user_ctl_hi_val = 0x00000002,
 };
 
+static struct clk_init_data disp_cc_pll0_init = {
+	.name = "disp_cc_pll0",
+	.parent_data = &(const struct clk_parent_data) {
+		.index = DT_BI_TCXO,
+	},
+	.num_parents = 1,
+	.flags = CLK_GET_RATE_NOCACHE,
+	.ops = &clk_alpha_pll_taycan_elu_ops,
+};
+
 static struct clk_alpha_pll disp_cc_pll0 = {
 	.offset = 0x0,
 	.vco_table = taycan_elu_vco,
 	.num_vco = ARRAY_SIZE(taycan_elu_vco),
 	.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_TAYCAN_ELU],
-	.clkr = {
-		.hw.init = &(const struct clk_init_data) {
-			.name = "disp_cc_pll0",
-			.parent_data = &(const struct clk_parent_data) {
-				.index = DT_BI_TCXO,
-			},
-			.num_parents = 1,
-			.ops = &clk_alpha_pll_taycan_elu_ops,
-		},
-	},
+	.clkr.hw.init = &disp_cc_pll0_init,
 };
 
 static struct alpha_pll_config disp_cc_pll1_config = {
@@ -680,25 +685,25 @@ static const struct freq_tbl ftbl_disp_cc_mdss_mdp_clk_src[] = {
 	{ }
 };
 
-static struct clk_rcg2 disp_cc_mdss_mdp_clk_src = {
-	.cmd_rcgr = 0x8150,
-	.mnd_width = 0,
-	.hid_width = 5,
-	.parent_map = disp_cc_parent_map_9,
-	.freq_tbl = ftbl_disp_cc_mdss_mdp_clk_src,
-	.clkr.hw.init = &(const struct clk_init_data) {
-		.name = "disp_cc_mdss_mdp_clk_src",
-		.parent_data = disp_cc_parent_data_9,
-		.num_parents = ARRAY_SIZE(disp_cc_parent_data_9),
-		.flags = CLK_SET_RATE_PARENT,
-		/*
-		 * TODO: Downstream does not manage the clock directly, but
-		 * places votes via new hardware block called "cesta".
-		 * It is not clear whether such approach should be taken instead
-		 * of manual control.
-		 */
-		.ops = &clk_rcg2_shared_ops,
+static struct clk_init_data disp_cc_mdss_mdp_clk_src_init = {
+	.name = "disp_cc_mdss_mdp_clk_src",
+	.parent_data = disp_cc_parent_data_9,
+	.num_parents = ARRAY_SIZE(disp_cc_parent_data_9),
+	.flags = CLK_SET_RATE_PARENT,
+	.ops = &clk_rcg2_shared_ops,
+};
+
+static struct clk_rcg2_crm disp_cc_mdss_mdp_clk_src = {
+	.rcg = {
+		.cmd_rcgr = 0x8150,
+		.mnd_width = 0,
+		.hid_width = 5,
+		.parent_map = disp_cc_parent_map_9,
+		.freq_tbl = ftbl_disp_cc_mdss_mdp_clk_src,
+		.clkr.hw.init = &disp_cc_mdss_mdp_clk_src_init,
 	},
+	.crm_vcd = 1,
+	.crm = &disp_crm,
 };
 
 static struct clk_rcg2 disp_cc_mdss_pclk0_clk_src = {
@@ -1561,7 +1566,7 @@ static struct clk_branch disp_cc_mdss_mdp1_clk = {
 		.hw.init = &(const struct clk_init_data) {
 			.name = "disp_cc_mdss_mdp1_clk",
 			.parent_hws = (const struct clk_hw*[]) {
-				&disp_cc_mdss_mdp_clk_src.clkr.hw,
+				&disp_cc_mdss_mdp_clk_src.rcg.clkr.hw,
 			},
 			.num_parents = 1,
 			.flags = CLK_SET_RATE_PARENT,
@@ -1579,7 +1584,7 @@ static struct clk_branch disp_cc_mdss_mdp_clk = {
 		.hw.init = &(const struct clk_init_data) {
 			.name = "disp_cc_mdss_mdp_clk",
 			.parent_hws = (const struct clk_hw*[]) {
-				&disp_cc_mdss_mdp_clk_src.clkr.hw,
+				&disp_cc_mdss_mdp_clk_src.rcg.clkr.hw,
 			},
 			.num_parents = 1,
 			.flags = CLK_SET_RATE_PARENT,
@@ -1597,7 +1602,7 @@ static struct clk_branch disp_cc_mdss_mdp_lut1_clk = {
 		.hw.init = &(const struct clk_init_data) {
 			.name = "disp_cc_mdss_mdp_lut1_clk",
 			.parent_hws = (const struct clk_hw*[]) {
-				&disp_cc_mdss_mdp_clk_src.clkr.hw,
+				&disp_cc_mdss_mdp_clk_src.rcg.clkr.hw,
 			},
 			.num_parents = 1,
 			.flags = CLK_SET_RATE_PARENT,
@@ -1615,7 +1620,7 @@ static struct clk_branch disp_cc_mdss_mdp_lut_clk = {
 		.hw.init = &(const struct clk_init_data) {
 			.name = "disp_cc_mdss_mdp_lut_clk",
 			.parent_hws = (const struct clk_hw*[]) {
-				&disp_cc_mdss_mdp_clk_src.clkr.hw,
+				&disp_cc_mdss_mdp_clk_src.rcg.clkr.hw,
 			},
 			.num_parents = 1,
 			.flags = CLK_SET_RATE_PARENT,
@@ -1843,7 +1848,7 @@ static struct clk_regmap *disp_cc_sm8750_clocks[] = {
 	[DISP_CC_MDSS_ESC1_CLK_SRC] = &disp_cc_mdss_esc1_clk_src.clkr,
 	[DISP_CC_MDSS_MDP1_CLK] = &disp_cc_mdss_mdp1_clk.clkr,
 	[DISP_CC_MDSS_MDP_CLK] = &disp_cc_mdss_mdp_clk.clkr,
-	[DISP_CC_MDSS_MDP_CLK_SRC] = &disp_cc_mdss_mdp_clk_src.clkr,
+	[DISP_CC_MDSS_MDP_CLK_SRC] = &disp_cc_mdss_mdp_clk_src.rcg.clkr,
 	[DISP_CC_MDSS_MDP_LUT1_CLK] = &disp_cc_mdss_mdp_lut1_clk.clkr,
 	[DISP_CC_MDSS_MDP_LUT_CLK] = &disp_cc_mdss_mdp_lut_clk.clkr,
 	[DISP_CC_MDSS_NON_GDSC_AHB_CLK] = &disp_cc_mdss_non_gdsc_ahb_clk.clkr,
@@ -1865,6 +1870,11 @@ static struct clk_regmap *disp_cc_sm8750_clocks[] = {
 	[DISP_CC_XO_CLK_SRC] = &disp_cc_xo_clk_src.clkr,
 };
 
+static const struct crm_clk_data disp_cc_sm8750_crm_clks[] = {
+	CRM_CLK_PLL(disp_cc_pll0),
+	CRM_CLK_RCG_CRMB(disp_cc_mdss_mdp_clk_src),
+};
+
 static const struct qcom_reset_map disp_cc_sm8750_resets[] = {
 	[DISP_CC_MDSS_CORE_BCR] = { 0x8000 },
 	[DISP_CC_MDSS_CORE_INT2_BCR] = { 0xa000 },
@@ -1892,6 +1902,9 @@ static const u32 disp_cc_sm8750_critical_cbcrs[] = {
 };
 
 static const struct qcom_cc_driver_data disp_cc_sm8750_driver_data = {
+	.crm = &disp_crm,
+	.crm_clks = disp_cc_sm8750_crm_clks,
+	.num_crm_clks = ARRAY_SIZE(disp_cc_sm8750_crm_clks),
 	.clk_cbcrs = disp_cc_sm8750_critical_cbcrs,
 	.num_clk_cbcrs = ARRAY_SIZE(disp_cc_sm8750_critical_cbcrs),
 };

-- 
2.56.1

