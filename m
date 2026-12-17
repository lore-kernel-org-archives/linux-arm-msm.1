Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797489442;
	b=RyR9gmaQ6jHDUm/FHV3UfL9xdcfOa/3fmu3a69axBmMWcgKbAKfRpevAhClZMYdTKmf1
	 T+qkuGdzxdfC94YFJOlqYc8LH7mUxJrue6RHXwXMoslp1jPw8Y/RarXpXtuJ0ntzFBDVi
	 +diNatsXlrAAXP9+vh/m3w+cJFIlfsNmLzypxAv/hkEFOZ4mJVTar+k7lH9nxzmmoVj3f
	 +GwNN/LuUyIKKY0kuDAsDy5rjHVVaXjmaaYjquEVVkir/YLb+H5CvcyWo3FRqNVPKQgcU
	 E43zeq3fapd04s+QY+ZpkO4yBetsZ0FKQ2pUsksv5OTw7tRWahP7aA1SCTobvAysx8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
	b=CoCBsw0Vy5uErAznPYEIL13kgUJMjvsc4qYMncbap0/sennnUvYu5YTeNfZvgB1UpVx+
	 oAw9uJPhZqie8yV4i+9vuIUe3oQH9yrpDS97Z0wSLiDMM+dRQ+b+U9gIuwPt8pvmnHBlq
	 khr5gaMGVbpYXcytXoAVZpjVDa/P0xk89sx08lRWVPYHZYfHXhcwkQGBY7HmbvARnyqiz
	 oAsGGMLO9yEFneYqKTx52+izgyUbujhrn6YY1DRi/r70zdKRpP6VVs3Sv6D0uN2myeW4H
	 dpo42/GWDY8Tpqx+NxorgtL0ppT3Z1rkm1fjsiTfYOhM7PQNSQP3cVDjStxZZsAJR2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFMP1KiX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D6T4D/ln";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9275E606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9275E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RFMP1KiX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D6T4D/ln
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b55T3584183
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=; b=RFMP1KiXy9s5Wr6/
	cz/T9Ipgo1tuzWlodLgg4n+aVcvBgZ92YjhzTRSPooazFyLrcSiTpo4s5v/jFpIP
	k9sbQ+hSwZTbRj2YKwLY65gkprXMDVATCUvjtxs58pWXwJe1tsr86pNcOFmDK8TA
	qkD0WZDIzHfFDeM3I47e6Gieewbav9Eo/pxLel3uxZPalDomwY3qT9X9BMFT4dXh
	ndceyXXxabmDYPiePsYSivQH04RWfeQIx3JtltXEAF1WlZ2yup2a2oI0hLefen/8
	UXo1akq/OcCYtGXWm1RtvHUkzKuSYyyL6EYDtH1xGpd9eGHos1ocxihOhqrlaFwJ
	65O4Jg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse74by5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 06:37:20 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so4441735ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489439; x=1798094239; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=D6T4D/lnv/yBOUbvv9esEHFxPVTUv6JwBICrufOIIV24WvTOB6s2rbZlv0d+WvjmLX
         skRLs52nEBcnVXvj7NRwQhTxVzq3BAa8HyD34rh6QbonDPpa8wCw3B7fPlK+X2nLa7qx
         Sc0vE1CA/sQ7noV9vFJEbgNioNEtKeCSf33Yf/wDObGwdheYQbZFyIEfigw7FyB42jMA
         Bq/gnqjQV3SOAhc1JFzBTdNM2LGhmN0aT3Cj6GEChYQgcYBsxrXa4lk8vp8HjACDyNU8
         uwHp0c2gK6c4xbEiYlKlTgglmuD/mcGbl99NaKxAIcrlTj8JG5o1GYwKWkTlpmuC5bsM
         /tvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489439; x=1798094239;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=Nx9WAnEWd/QAoNJzWzUyfoBLfJqxEydKHvNP0n4t97Nz25Tu7s1AiPq+i4MauWh2OQ
         QgYgbRi41dxD3DGKkrcs/41CDp+h33gPuctQrfNW7jqI3Ejq9Nb24CbQH073Aq087d60
         67cBpbS6ygywYtLYpTa8w4ZI5ACstyk+qlHoZTH9pQsRdOTm0I/sb3L5z0CqK1v98mGN
         SuTXKTK6e3Z+hGNtPYsx0eC1x6xMvXs22a6sDxiwvow8hsDLTBRen03C9AgjkUu+na8/
         83SmBUan28QWnfM+cvaj7gtBuJ8dCKtXN5y32gJywMJmsY6Y/w8Y/sb6OsWB1XBBp/Dl
         gqGA==
X-Gm-Message-State: AB4q+uEXxlLfx28GsdtYiuwSBwA/CStaP4ZRAKPc9dy5CHDPN/Shudqf
	6mj51zZOei89L5hdHIOSaOLpDcBj3yUTli+4dLU7WOOf1FZIY3cYdA4nIo2l6MogLSxNdtwupmU
	0cjxDU2P88T6azOJd8/QfbsssPZhqpNBq2aHsZt+UoDSxfccWI8umQlQxcd7HooebEVc6
X-Gm-Gg: AZFdTZcuCu51++yV8QKjgrLTXN+PMERO8Kn/nNtubu4w3pf9j47kaa/DTdBUoVGbGB3
	/egsGWPRgRvxTmYPczOoyc0L6mOJOzY/5Zr7pH9nimAwL5OpGCbu/wtDt5NPcxgdWGTtn4ljIvu
	6WRfYDAmgMazhzpWsP7E42B2GvC37Ula/u9zhKLVTYw2STYbE8eoxZUdqMADXgm7o3GOrlUVLj4
	SBXqknyj2snZ6IAqoy0wwGm4s+cMaeAXPuYAuhQGHoGjOl6lo47HOGntlEngX54eOnR/otFM6pc
	oe7IGGcMZ6Qn0b6iMWbMRKL9pfJXl8BWULlpKAoXrVPjps5dQuhEJhz6OBuZgveG4WUAYdzC4B9
	fXA3/r7vJ9wkXAq+OomqOuo1Hw64dE02J2h8lSnWOXdOFiOt2sx2cKKIQba+abpR9tDFVvctlUJ
	iNL1YfCA0Uhck=
X-Received: by 2002:a17:902:d50b:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f548c9d747mr9066515ad.44.1797489439567;
        Wed, 16 Dec 2026 22:37:19 -0800 (PST)
X-Received: by 2002:a17:902:d50b:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f548c9d747mr9066275ad.44.1797489439094;
        Wed, 16 Dec 2026 22:37:19 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:18 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:24 +0530
Subject: [PATCH v8 08/10] phy: qualcomm: qmp-combo: Remove VCO_DIV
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
Message-Id: <20261217-glymur-phy-v3-v8-8-404b959b4d03@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=1791;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=Jm082EUGxjb35Mi2C4/Ug1uiqIQrn2mXhESQU2+GZBA=;
 b=Lk1aH/iosDcRtwldvmgVZuu6jFZ6Wky72Oggs9jlh0vQNHriMbAyG0yVrYGDzNWkuXDWG5g98
 rqM21fiA/2QCHVbxzWvykJOs8hVGiDyZji4FAdSImJV5VlMCwUeOyND
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX1+VLtdV6Z/qb
 eTEPB/bb91L/U56PR7gHY7g6ubp6SvPlKHICxVrI201OgRIiNJckNq66Xrn53+eJqwqQbXsOhH6
 Pj0JIFKWZ2jQdzZrSX9RtU5SQdlTNZI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX1LLl7Rl54o7y
 Zj3OJAZxlC9E3A5C3IjY4PkEEdZKSYRh7nrZemoS01vZVfzukcRE2mUOGRMGhAMyqDloDqqy+MB
 W0XFN/6sBDhMtLFfKQZPgBYz4dOria1CQClQ1YlRpRj2h1Mft9l0mP1aPVW9PJUYICiwXFEEcsv
 cexzq/FOd17E8ZifGPgsSF2CY5jkNmL1m7WSyDq9/F6/+9qbzgfoUtgWJSqTtd4dFqNF9hpK7Ez
 40g6pJRvk0PJaBvZXYWx498tvM2vOpKT6kqLdv0uoXhBGi3WuGk2yCRdJnCc3nKDvpdVdv0z4iE
 +AO7jU5FKz6ZAGoaFIKyDQpxv/emdDbIvU6NIW/j7CRNLPNvGiiJRvBpWwodNiDdaNJcHIs2y6S
 eP+JY81QuLB7MK/nQfwHUTPqIH+NR+lxvBvrNF5Fywp9ECRl5voosXnJm+bo4RVip4QOlM5A3Qe
 zvbOF7RxR0ll2kl9cYQ==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b238320 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=VniZYPIeq2n4UU9-3AgA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: nH7uSV5H5e63Bmapa--mFpcGS8PviJZp
X-Proofpoint-GUID: nH7uSV5H5e63Bmapa--mFpcGS8PviJZp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026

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
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 5604aba71144..f7473765f016 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3929,32 +3929,25 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
-	u32 phy_vco_div;
 	unsigned long pixel_freq;
-	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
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

