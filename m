Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512292;
	b=YKTZNg9iefkWJLcvYALFp7qrZSOhYSGUg0zg0X0xjryQtKmRajx5Yb3RTUFyTp5BUTfI
	 CygRPG1lHmAE3x4DVALCD9r9vErNO4y9uJzpyQaNXKHm1gooduqZwrNZd5VWDmkCNmLch
	 HrVoikyZnGa4WibhV84B3K1HsvD8oGXJrSXgE95QsbqKEF/BhU3B8RthU15VMWZo6Xoq9
	 EGK9SxZZTlxef85ga2dExIH+giEuVV76ilWrJrtdLJHdKFdPJbsU5IGveACRL+3C9AA3h
	 kd3Do0oOoThc0gfQAn6Wv1dW3QSytgi3XeY+nXQmyCJe2B64mwWOOnoAruvkHrY/8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512292;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
	b=dLaGvAHdQhb52lFtUSZ6SpDLiiSLFv6CvScePS89gq/AdK8nTElRbYJKhzu818efiKmF
	 QbDT/VrvQxvHHCZAOCd17whNuww6t8xUQqo55aZIKDXudvKCZ0F4+lXzTn8MpHdyd0f6q
	 rJKFghvq57l/sSXYqBmmUOEPCh0dXT2DBmjfAv9QgfMG2ObLb8eBB8ptkD8Eq+rExNPe8
	 IuZBtCdD/o9RY8D9yiTULjWQ6IVl+M593VB0SLvhTvOFpnikE4MPAw1hxn2HB13UNwMpT
	 GvudtWOWr8f9zjNNGJWsmEJUm/6i8gVafY5IEOst3cdb6Kk+5TuDANg7tdWN40qpyTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IT22n+Nd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hlaqO1EL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B40606A332
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B40606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IT22n+Nd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hlaqO1EL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQeDu3295510
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:58:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=; b=IT22n+NdGPNXOkeQ
	BSUEzvUCrVmA1BbuSjA2ZE+CJl0W7+0AWbzAJhKlGcfeQhQrlo+yuJVyobcj5r/t
	navjP5cFn5Qc/RL+jIqzerWUfDtSDTZKLLBtBiRaXE/CJbUhQXCIeFyVm5Y2G57p
	gZc/P69HOO0xf2gWKkrur08lm5kRS8mPbzwKlOvtBPQOgtlEjbMQ/1VD6UcyagRr
	sxF/cvmoaTe/Z4e61CQfzEHtl52x1p5Z9wx2QZmIXC1t43aZqeE6l4meRE+gpzE9
	DCilBlYyJtOscCWVmkvAF48U6sZsed/K2arH+Bry7/h8YWoPXdf5X/21inVx3lna
	lI5Z4Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3ym1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 12:58:10 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce3e6d577ffso758610a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512289; x=1798117089; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=hlaqO1ELMQl085d87GFyertv7UEN/EKgSwb1x5oPIeE4u/qNgR+hQt9a64LUii58Wn
         oVv1xjzdgJzxgZcyg6rbCwYJ+/yF5fmV33BPgTRQQHjpBzcRQ6msUwbYGE5TTHhmTIHH
         QbqYTYOvw4XFaztpaRkJPzwSfvPQmeITCq7F9vUBt0wg4LuNzgfVM25GOPV27JgBANKT
         PtyZLG/5OeIEQdy+V3kq04NSA98sQz8pZ+TcDCTOiVCqmvkGYPiRk1gyman+IqVmPREc
         Omy48sathYAGq+XZDfdft4kx0NHBU/tHb+6KsAGOfd1un2jvaUwwfQySDt+9BY0FdRr0
         SYQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512289; x=1798117089;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qwG6MQdW0C+jSSrKno5GXTjhkxe0xnm9WVF+CoeM/tc=;
        b=Y6WygwNl02kTg1anmUrHDSUGLOvIUJjD30G4DgsHbw9DG1pNa+5HsWvxCzLa5PYFl/
         zJhUvJJl1qmep9AbXT2xADlWr6ZJyPcllWq0O7MUkgZqKHFflvPK6n2l4+sRe/El7aFO
         RX2svahIXiONeGHuQTtsT7aAnQxAAppr3pGIUxXjrEfBKRt/XMoADF5A/ToC1/1pXQ1A
         Rz5Ehrv7WjKAxuwvOX/RJYzWWunOlv8Hwk9dnw1AOoBAOLMVgLnGi9BfHvF92I7EEX47
         sYU/hD3LvNAhOuwZXwuym8bEegl4vmCTx2f+fNyrc79Dw1bJBiQS8Oc4BjwSGU/4tnQw
         vf9Q==
X-Gm-Message-State: AB4q+uHt0AA8UetBs7DpBzLwKdVIbopfsvFL2lHPQJa67MEdN1oXi4fZ
	zPFcLD42oOCtLozBoNLhTOFZ4oLlQdohYnhbnNo/FAontV03up++r5CeM2BtbzsTG122tcUqXvZ
	DMG2otYl3lLS3KsfTOqj9kpLLBVLJ+FXeTKQPCHCU5VpamCpR8hGa8hk9ZHvZCewz/tVk
X-Gm-Gg: AZFdTZcI0y6/XJoyflDBUgOJakWOoIcd/+YicjHMwXz7phGjlBe7LjjiyuDLpgkTf1s
	LCNTDtCPHMzlA6AMeg753uPkFQZ17dJwxcXYkqMUSTpU8Lk0WXXjN1CNUENEHQA5vO76uzer+AY
	p6ninC3BKVDNvpXBB1nRK4BPFdFXIDduMobh8qfg5HZ5irf7VXwW/ISq25Fk77GduYZwfsg1JsW
	DPFUJ52eqAP1gHyzH4Vron//E5+6pQ09RAOG72J9PzL/jqC9JX5YeJCQ/jK2dwplliaM1Lz5VRb
	vjkr3MMtKVdm1S2TFxs6iaLzKsIMGPb3q7muMSNnN70zC2Y91us7xYYsHWB9+bIwjPpY4+Gozxx
	HUAAYcbh6V1/lFVXWuX2d6ti0J8WxmZ0isj9e/S2zQeHMIe//VbLAwzOhbexG4gODn0M7O6u6C4
	jrs8AXF9gDMyQ=
X-Received: by 2002:a05:6a21:4e02:b0:424:fe1e:ed18 with SMTP id adf61e73a8af0-4295ee89406mr2551434637.15.1797512288619;
        Thu, 17 Dec 2026 04:58:08 -0800 (PST)
X-Received: by 2002:a05:6a21:4e02:b0:424:fe1e:ed18 with SMTP id adf61e73a8af0-4295ee89406mr2551405637.15.1797512288119;
        Thu, 17 Dec 2026 04:58:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:07 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:11 +0530
Subject: [PATCH v9 08/10] phy: qualcomm: qmp-combo: Remove VCO_DIV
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
Message-Id: <20261217-glymur-phy-v3-v9-8-d3562462dfc1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=1791;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=Jm082EUGxjb35Mi2C4/Ug1uiqIQrn2mXhESQU2+GZBA=;
 b=R52Phgjz/hTbQey43EBdAS7O92+Q6+5KANCksOL30v7+wCIJhav3ttK6LtiNHQlulNzApdEyc
 GJ5l5vjM+OzBkX+TxxY6WZPLsVNbgqLQSv+1tqozeEIJqODwMZ14904
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23dc62 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=VniZYPIeq2n4UU9-3AgA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: skiH75nqQNd19H7w-W76xTrdxBhhdA4D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXz/+eBEsnpfqK
 1S8cJpg3AhdnaN16xFvEVlJmNNOVHPLY8pt88PiMYmwId30+W9VWdy7A1A9HCutRG8P2hKLagUg
 dvR3P/iOxUCIwr76ZNp4C0LYe/kZ9sA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX0h9TjNIHJBC/
 VVJPax2l9GZ5Lnm863bqT/vBMKo6/p18BOSI3SLGWW+ygrokO2PQemdixg+k5GvZcDKtccAbfaG
 oWEFimL+ZZOt33LMXUwoSAmRW3iaDjTCbWjv8rmaaKxJk1VeDbhHSvyQSP+G+Y0AjDCZXW20UqY
 h52Y6oC7NASYjjS+h/VzTRu4ijvDWleHZuMHjaoZ0AZ+smQExAHl3lapM5jtTBqogCYsmNNi7bs
 I2oiNmzYYhJGsIQnWa8akOMwIIb4E1fJwLXDA5e7B8gZYZz8l08cspoKRPYOaolndo1d+YJzVEa
 HbAfY/XrqD5navM7VO0PXaqV5v3J1Yxghf28RxfBIEa7Jo7dzSYikvn/kcyvE+tD6molzmqlfLC
 1O2Cbr+XBTmmKZtVE8bBAOpuVdelPwKZU/27Y8Ndakvn46zuEmAstbDVBgsn3W9RopAU4HoMhyC
 VMnyIZDB/KCwsRrBpqQ==
X-Proofpoint-ORIG-GUID: skiH75nqQNd19H7w-W76xTrdxBhhdA4D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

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

