Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796806844;
	b=iTNOZBSs4CJr0WD/PL/YPb+35K9a+5Tt1+IdUzkK9GNnBH9j/zNNd3U0InU0ZfIE/8RB
	 flTdIkibFzAI7v78aFgy5NcvIeSmBkQ6L+HsLy/9jHg13IHxLwLzlQe5WZA0QuCzqMJn8
	 Sv9+lo6aOuwZl//O+6j05Bajs0BVbw7vqSkUCYDQtHP5xysFX8MOyECmbo3gKDgMy1viy
	 vq3usKaSMVmyqwUL2JwsP5IgcvlTt0PkBOEubHFqNy7MQVugKyzwO8nsiDvH7cOyp2XuD
	 Whn54DeTL/+Yo4yi8eYG3Mt+vSEd+5x7PloMxMYzPGOqJsxHE7zmB3UtTbLrI7N5Lqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FDdjrzrBQCnu7E3nOE4jrMbV3E61QJOwnUcByHIxZoQ=;
	b=o4T/1VzNGIgXE33zfhDmg1t+/f48T06wq2rjqDMJP9+4nJRRsHuMyHv/ianJkqCpA2jd
	 3wjtVWXBgPZkntfCKaAhcUSgLpbpm5hUcFu2+Ln7MQXrEL8NIOcVcAjEJxtgZPSWLAVii
	 yyWCGtJsqDA+a5jFci/U0R7Luweigi4EDGpAXFhIOXcfV+VJBOxT4bvUqLCuyTk79nugc
	 jVzxN18xtdem8rl8dwSnPbdOm25YWclo6yg85eWCewsZbb64A2CtWfHtuhO+icPO5vW6Y
	 ZheMiMX/aGd/qEVEdpT/LWcmD/OII6VVFAdcI36i8q9AWlMeY4DFma4A634Ja4uWZbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz0svx0j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Tl7qR4p/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683C5606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:00:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683C5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz0svx0j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tl7qR4p/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Zmbd1928934
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 09:00:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FDdjrzrBQCnu7E3nOE4jrMbV3E61QJOwnUcByHIxZoQ=; b=nz0svx0jCriMTo5E
	FsWVVHW6eLpuJ8luIEX/fVFxFR9B3D8lLifs2VM/Qt7jlcgUEbpQLAO6bEfp/aV5
	WCXi/O90ayUZi7hHT5dFWO/7GDgKFVI8sfX1+ZzBUpceJDP7N7fJb9Be1d0okcGv
	/+EkVH6GM4DajMgdjaWX0xX8BwWrd0Yt/K469XAxDXDDdhe6WQZ8yPlXX/E9TjFl
	NTOiK5ONZZ4IRg2/I8D8BSx8UJlXWSwILWazVYnnTLWx2iIYPbAVwLzK2hcp++pP
	gITZ55T1JBaT4atNT3gQAxQBb3nlgzClH5bAIlFjs4+W/x/pQUW3rK7GNifYDtQk
	LOBUYA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgdf6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:00:43 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f033dc37cfso7658565ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806843; x=1797411643; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FDdjrzrBQCnu7E3nOE4jrMbV3E61QJOwnUcByHIxZoQ=;
        b=Tl7qR4p/UD7zbTGljsedXUJNLIngA+ZOvjWQ6Yq6XVljW608QLUVgAECHKfz8G2Tdl
         zbQw03A1khZeUJg6LeCK+pvnc2WIgJ7HopdSbnClsoa935bE6Nif3WJMuy9RwSI8R4Fg
         h4TuKJMIeIGNBdBtFtz4byQKS5ZCnCiwZStXrptXAaEi7dR4gTKcqD67X07x3lgdDDGl
         YRstKF/dRi4lDzVF1Higlh4PBPk5zkEWwjww/k3llKsebVK2ildPG3kkVCBF1civIfIi
         qXwAHIhT/65b1vlcBj/afjirkYfRy4caVt9Xwtkh8gh7oympv/1p6T7PaOCJsucXISeE
         1bcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806843; x=1797411643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FDdjrzrBQCnu7E3nOE4jrMbV3E61QJOwnUcByHIxZoQ=;
        b=V+u2axXskuKzSrjGzk42u/lT8CSL1f54Nnzob7mirSTa+SZUPw/tfaSLgHau9m/vX9
         r2+dcjyodYHks9h6wgw3vw8zOdrU2023sqwP1c5iyyOppi9WQMyAO3OdBv78emY0lKfZ
         +lDh2HytKxfB65cFWjg00nn2jUIFZaL/NF6zuSgZ/ys6lh52/A5k+KtoUPbLJPEJLjsY
         YuoWvAhUZ4EKHIWnRWRKKBmvWtxWYgJj3xVjFNgPhYosh26PVUY8nqRpHcFuoEBk5uYu
         T1Ch2bwYFVkV1X3s4oJbbbrO9JqQgWJhCkx4ENSXXWy+g2YaesmzRZHBnjky2nV5R/7M
         hw5g==
X-Gm-Message-State: AB4q+uF8jQnbGYWjDbN77ffye0TAhwMARD6vFuqu+ZhdJasezgBNrHMh
	gWwjWZ2RqG94IZP+bgatAs/dk7jMVUJB7206XIqgFtKIeUkaOQZg6WU4yhtzitC0OXOlq1/72yv
	BLDzmgU20iUx5+7cbMqNs3UXreUyDkB7OIkjNaDK08oNGSTZwn2imBBO5WLfHV4np/vkY
X-Gm-Gg: AZFdTZfGpmTCAxRdWPtg5jup+itCxBeFf/1juoqF/k6ZujmtU8fPCmcsgzQjMgiqZ4u
	63urXqXqECLMMWN0pwd8wupIv6bWAaUeubkye2r5i8Jn81IEVyZrSwDbAJA3VgC+xjvY0dudyKZ
	n/ddSyOj981tKJrRgPbHpIvi93wpiR7exuodUYDAhdv4dyZOThKcIrQU3AN/EBjXZZx3/qzJUcS
	AiXasL9dKudkifZtrxVW4tST4d+X62zGjhZPFrp2H+L6azjhQFT2vMEdAHu5vwqPFTJPPZWWSKO
	N3bT1KxpIYFhsjKlRu29PtRv+qSzqU+fhsmJgnyz9cEfEnA5QALtgvK6SEtco/d6KCc7B9ospt2
	9DuIVIKWBhh8gO30/er00qYhizbnhn7P/G9LG6baa2eo67E0ax9WNQiezBRAj1Iupo0zfWToKqa
	m1
X-Received: by 2002:a17:903:b8b:b0:2ed:2176:2455 with SMTP id d9443c01a7336-2f42c42ad29mr21068665ad.38.1796806842726;
        Wed, 09 Dec 2026 01:00:42 -0800 (PST)
X-Received: by 2002:a17:903:b8b:b0:2ed:2176:2455 with SMTP id d9443c01a7336-2f42c42ad29mr21068145ad.38.1796806842216;
        Wed, 09 Dec 2026 01:00:42 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:41 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:31 +0530
Subject: [PATCH v7 08/11] phy: qualcomm: qmp-combo: Remove VCO_DIV
 programming from qmp_v8_configure_dp_clocks()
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
Message-Id: <20261209-glymur-phy-v3-v7-8-f4fbde8755a0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=1790;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=NQhpiacik4Nc/2mvPPY+jXWoP+uz0mYVuTKLUZXwM9g=;
 b=aOjCYnXQaLIBaoxCpk9C+Aq5oAQYTlzA+x7pZ3RQdd3hjV/yxGQ7v7Mq1xblDBF5umNynTAX/
 +JXkA4lOIxHAY64P3aowjyzjyoCeboiSgxSYmR/LnLmhRc7T3CbP62h
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: yhIIM7hVY828EKyM5b15fostDruYnKf_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXygcKtI4U/us0
 GPKgZnwRmKoj8pGQDddL+jYYckGbJYBouXQsRed9qR0xpYrerFOlACY+fYczR+XqUVO2yHONkar
 edvhx4u6fmg9sQGAuiqe6f4hT0NDIbkGgjTczu2BeR2OoF+VWFFJdsHFyIpYrtM9JQMIjS+F1cS
 w6jkgvn2S5DNN0La6EHhJa6YywKNRrpwibmhg2R5+L53zx2NQrw4ZM0oI6nT0/g7f4cqGojvTfm
 IL+LFhXnFilCFICp4USMUzZb+6XmFUYazzKgQQBvmyDz0I2VBFSpXgTsCiWzDEBUgSCrKte1Mqp
 G7qBabEyADulvgMFQascX19hv28W1FOdkafuFjOXOUUYtZ3m0FML142/8J06ftlYYDyM/Tq3fdN
 9hpQVCoTP1yYr/2ihtsLnAR7NpAXA+8k1hcDtXbolZaBDnSzv8MPpA3Wv0LmDAAv1LFzFuqvEdV
 S0Bd58EN98vmWOHJPSQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b1918bb cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=VniZYPIeq2n4UU9-3AgA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: yhIIM7hVY828EKyM5b15fostDruYnKf_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfXx2vMIMxUb9tx
 4qygQWOU7OM+/+K/BzA8mIhw5tUhrJ9fx/azhMm19niQHaskoFrIOZPEXowDgXBdqMZg6+ZpwyI
 uHb8iriXtxm41O53FSaLRRuMJAVlahY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

QPHY_DP_PHY_VCO_DIV register does not participate in the
divider of vco_divided_clk, it can be left as it is- No impact

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 8d6d1f6a1440..ae671b2981af 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3950,32 +3950,26 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
-	u32 phy_vco_div;
 	unsigned long pixel_freq;
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	switch (dp_opts->link_rate) {
 	case 1620:
-		phy_vco_div = 0x4;
 		pixel_freq = 1620000000UL / 2;
 		break;
 	case 2700:
-		phy_vco_div = 0x2;
 		pixel_freq = 2700000000UL / 2;
 		break;
 	case 5400:
-		phy_vco_div = 0x4;
 		pixel_freq = 5400000000UL / 4;
 		break;
 	case 8100:
-		phy_vco_div = 0x3;
 		pixel_freq = 8100000000UL / 6;
 		break;
 	default:
 		/* Other link rates aren't supported */
 		return -EINVAL;
 	}
-	writel(phy_vco_div, qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_VCO_DIV]);
 
 	/* disable core reset tsync */
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);

-- 
2.34.1

