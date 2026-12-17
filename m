Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479842;
	b=SLQtCzA8xjzecXbjzsxPMBbEF7mmAhMk27Ld8Sx+jKDVmspoS7BxybnsW0L9/BNEMKzP
	 ZqlhoNXad/z9fXO6Fd4Xq1sPpnZUtsr8LG66Z1QrpAvsPjeC8zG3+ljvvU3cHiTAuRH1B
	 yuOO4xVp96sgfUupLku33lUfTQpvMIAGXOFYzACox09LOuB/nrxMOYXvlot7oF8TQIOX/
	 P6HUrJ4WWqkEq/NnibfxLvzkGmdiz7oWr2iEQojSUIfGl8q0I/JA7fkChLuQAkEoYwQg9
	 PNwfIeIdWOcpA4xmcvEkao4MdT7IGYKcvFPzUzlk493Q9H1II6Y2OPy8niOPJhsDulw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479842;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WJnEWM/XeZzi28zIWBIggRMu03inpxtyiz3DDgBktFE=;
	b=iDUZOQXqIxljBYwjiNZp0LTEDiiirFHi72JpccGzLTtGXvde4WFho6tQYWaAmuPYDKAo
	 KtmlM2UX8+3q8f6h1aWKpQShKb5DD1HDoffBuyySC/vTfXpmypwM8SKMkCiSTvp8BcWjj
	 LHqZw0aYg4JDYbRh+4VXN2QdyekbcNS2N37Lz72AwWvEpeE0g1ICeuhfAEk4Xovvof8Na
	 YJIfqWT5HU/hfWAEofYB/wRSbCv1mw54QZgun0qA0+U3GcO40Z9T09Nmq8G5wCp8SVWGU
	 QVJJlDRuW7jKMzU/dN2gmpuClZuaBHg5laLzQc3MS1RxzMGwmwPvcUr4a0tH7zKM1Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQRgjYsT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHr6q9uT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C904A606A324
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:57:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C904A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QQRgjYsT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QHr6q9uT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bMwJ4158328
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:57:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WJnEWM/XeZzi28zIWBIggRMu03inpxtyiz3DDgBktFE=; b=QQRgjYsTzG8Nd+5/
	HazWcT6ea2rxsjys/x+qvkJGaU6gqixrCTJu9ZIxUoDqkVIm6rENHWfQVXbOeqol
	xr9OeO8bz2otbBjMbGUtS/Lk447bo46VAVKaDaPxYszcSlBdZSVb0o5wl9fg0B65
	lxgev9Yv2WC86CfkdGi3B5ZMeWqD/8cQC47faOxR8I9nde05iYh5DKmwLbfvPu3z
	BH4llHOuZQLzAJXxQtViI77P5E9dm0/Nlj2CW8hA4dmGsun+JdsvLHrqkj1SzzIu
	4EqzhlEgeMnJDFo2Z1Hl456UhDKiRi4cP0aP5pMii4vNOOXL9L7/2YnDKLKaOPVu
	/xD+4g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn1q8w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:57:21 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso316281a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479840; x=1798084640; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJnEWM/XeZzi28zIWBIggRMu03inpxtyiz3DDgBktFE=;
        b=QHr6q9uTzKzcTFdxBB+MM/twFNJ9nahE8TTRGiKQE4WYItXwF+LsYMJGIhhIMLiIK/
         Bd8qZPdLQmoMSqS0woDbp6phVb+2vyliw+/JfW9BCvfHmdmM5xVqiiKHEHYQoEthB3TE
         b6GaFgBkaIX9CzWWN9NE6/KEKMhzvDRPFbsvHlLUJwUYQfz/VR+gkBq/Z4ScFoJUBezJ
         aC12FZDud9y1r+Ghh7xid6c+Pw2hrXqq5DNNiq+lQNu775XeFi7m+12zP8HP6onokK/1
         O76dkkgg6juM0N0SpxUGkHm9gGr7g8c3HOYu0xPKC/5Tplthsk9tiHkeGHeJxm73O8yU
         81oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479840; x=1798084640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WJnEWM/XeZzi28zIWBIggRMu03inpxtyiz3DDgBktFE=;
        b=E54EwO90Eg+1Rv+7wjx3u/xl2zd8uMCbQ9SFGkZuYylEcRa5mrE5GwxFZrNhDNECnh
         TiVumqblbmyi7x8h+dj6h7xKESsYuLfhPOieOr8OVAy9S8v7ENiOVqF21pbsRZJWoBBA
         OzVYh7FfI9uEoqVKYouSqdgIUR8+ZCAIrwI9XpiIIOp0nrzKgLHsDU7mkw85UDMc/NJS
         dactJFEmZHbVCtQFT2DhSbMPKZLmVuQSwt6gaFL4FoKQns8kbbX1JykyY24KEGJJbYk+
         pvFAoHjyapHOOVV5rysGSIv904TqiDPRqa/CUmBCZiBfIWv/I5m8k8lziMh/32+bffAD
         BGdQ==
X-Forwarded-Encrypted: i=1; AL+hErGf8KU9sL+YHZX14xdASqlXl0qbQH/E2+qwnPAjWwR7ZchMUn0GKQkkn1BKgFsRFZ8dio6k1EvSRA8oSBtP@vger.kernel.org
X-Gm-Message-State: AB4q+uF6HP66dglNB8CmJz9VD440GDQ88aq2i2g+G3M5P/+muVclM5Sk
	KaF5WM94lzLZh0aWBf1MP4u0+GUR4RpRqgi4rKMbInKQDttcmhPk21FM/2Ahh7g/iv++2ckhS1p
	Xd2Jf8Cze8l/BdNe0eoVHeJ9kwXNVA1EoEA5Ne4rQPwcmsad+5hVW5l5N6SfeOrUgDlfa
X-Gm-Gg: AZFdTZdBMgejtU71P3OQzFjMVAgPkUzn1vR8NVEE/CGoioV6piHxOq5CqF8pj6EF9fN
	QBq4qBWyT63G6y6z5NZsKZ+qXJBk89jEZCoPCnDr13hLVwanZNxDhMaC9CIHc5uy6rY7eWhKVZo
	7e8gPYaG0Sq/0RoIEhFEeDvh7eILvG0Llqfmb94b7qV9B4bDeM9n8RWS1VD3XfoE8Kwm3vJO6wA
	haV5GFYzJQGoiXB13xmjgHoDMEizFPpH0ZLC1C7RhUaH3o2FaXlgLUaQrjNShUB7aIJUxPNOOfb
	aLJgGosz0GNAcqZXiD09OPHJuI/qrPhG8CXnE/OGyzK39a7fjXI0eALy5cxYJi20gPjYHwdnUiR
	lmfKUXUBvT2b4IHLB05d2CLJL9+LzoQwd3pJxj2eHfMBCh5TxilxRCGuugiK/p+AgYSOhYrKeRy
	4DXjZO4H7O
X-Received: by 2002:a17:90b:3b43:b0:3b9:55ca:d7e1 with SMTP id 98e67ed59e1d1-3b95e2e2ddfmr1257474a91.5.1797479840276;
        Wed, 16 Dec 2026 19:57:20 -0800 (PST)
X-Received: by 2002:a17:90b:3b43:b0:3b9:55ca:d7e1 with SMTP id 98e67ed59e1d1-3b95e2e2ddfmr1257434a91.5.1797479839466;
        Wed, 16 Dec 2026 19:57:19 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.57.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:57:19 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:12 +0530
Subject: [PATCH 10/12] clk: qcom: videocc-glymur: Add support for Seca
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
Message-Id: <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-ORIG-GUID: 0jGNUI7w1yqKUyBSu90XZYrhcoPU_RRT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX2wcfjuxCCTVl
 PcVcQvBFiGfN0q23HYFu8klZ5tz5rqFrpUl5IhOHfcDjdGYe7ZLD46CgMUmH4Vf2lRbxmVWgvBR
 7Vrclkvr6Tk3407aLNlkNViGjVxZes31TUSkwRvuOcugyHFqrH9ERMmaWhi+SRi2OJVGZvhYreF
 iOycT9k3UTN419DDtxnPmTEzg0fX+JzNxbgAVzHaDHd9kV7CKgJaLmrN3/riMDGjfNFBER+NyMa
 fpyLQr4jB6cnGQOTw1u3dR85Ye5MtRm6Dw8YFdKXwfT2Sr47572RB+3emto8uh3cRRbcXnEyKrV
 uLNDJQLos0IckGo1GP0xN0mjUXcqA7TJnm0ydzUHuCDUyAU6ydPaaYJOnL3G2m//i0Ni+s9zs3U
 DlbdHwQYNs1wx0pdHnG51SSp2WqVxi3wG+iJarHWAcowo4/GQe3O9IceCwPMD3uo0mLvRNORU0A
 cQsgJLgpNoOImbhFlYw==
X-Proofpoint-GUID: 0jGNUI7w1yqKUyBSu90XZYrhcoPU_RRT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX31ZYZ//6Cwoq
 OLZZrVrRlfxtVzKUCli2M6LgeV55bSvYArsh5lqNoxYFhrdxvZe0CM77+XLpmWHSQ8ajQqSExmE
 OYZ8t4oQcv74JFGhuelOnJUe4q3FaeU=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b235da1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=1Zvk9ZobB5JXWrxP0pQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The Qualcomm video clock controller on Seca shares the Glymur video clock
controller register layout but drops the MVS1 path and drives PLL0 as a
Lucid OLE PLL. Reuse the Glymur driver and apply the Seca differences at
probe time, selecting a dedicated descriptor.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig          | 11 -------
 drivers/clk/qcom/videocc-glymur.c | 60 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 59 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index b728ade0e3edbd65feb42d9c7bdc6a58dabd8c60..0db68115a9ff45f4818be10693f5d53a71363ffb 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -363,17 +363,6 @@ config CLK_SECA_TCSRCC
 	  eUSB2 PHYs and votes the QREF supplies of each path.
 	  Say Y or M if you want to use any of these PHYs.
 
-config CLK_SECA_VIDEOCC
-	tristate "Seca VIDEO Clock Controller"
-	depends on ARM64 || COMPILE_TEST
-	select CLK_GLYMUR_VIDEOCC
-	default m if ARCH_QCOM
-	help
-	  Support for the video clock controller on Qualcomm Seca
-	  devices.
-	  Say Y if you want to support video devices and functionality such as
-	  video encode/decode.
-
 config CLK_SHIKRA_GCC
 	tristate "Shikra Global Clock Controller"
 	depends on ARM64 || COMPILE_TEST
diff --git a/drivers/clk/qcom/videocc-glymur.c b/drivers/clk/qcom/videocc-glymur.c
index 2776140de3555d27b388d4235d0530523b8f8590..eecdef657ff9a86dafe93a6989fbd95e0661b929 100644
--- a/drivers/clk/qcom/videocc-glymur.c
+++ b/drivers/clk/qcom/videocc-glymur.c
@@ -534,16 +534,71 @@ static const struct qcom_cc_desc video_cc_glymur_desc = {
 	.driver_data = &video_cc_glymur_driver_data,
 };
 
+/* Seca drops the MVS1 path, so it uses a dedicated clock array and descriptor. */
+static struct clk_regmap *video_cc_seca_clocks[] = {
+	[VIDEO_CC_AHB_CLK_SRC] = &video_cc_ahb_clk_src.clkr,
+	[VIDEO_CC_MVS0_CLK] = &video_cc_mvs0_clk.clkr,
+	[VIDEO_CC_MVS0_CLK_SRC] = &video_cc_mvs0_clk_src.clkr,
+	[VIDEO_CC_MVS0_DIV_CLK_SRC] = &video_cc_mvs0_div_clk_src.clkr,
+	[VIDEO_CC_MVS0_FREERUN_CLK] = &video_cc_mvs0_freerun_clk.clkr,
+	[VIDEO_CC_MVS0_SHIFT_CLK] = &video_cc_mvs0_shift_clk.clkr,
+	[VIDEO_CC_MVS0C_CLK] = &video_cc_mvs0c_clk.clkr,
+	[VIDEO_CC_MVS0C_DIV2_DIV_CLK_SRC] = &video_cc_mvs0c_div2_div_clk_src.clkr,
+	[VIDEO_CC_MVS0C_FREERUN_CLK] = &video_cc_mvs0c_freerun_clk.clkr,
+	[VIDEO_CC_MVS0C_SHIFT_CLK] = &video_cc_mvs0c_shift_clk.clkr,
+	[VIDEO_CC_PLL0] = &video_cc_pll0.clkr,
+	[VIDEO_CC_SLEEP_CLK_SRC] = &video_cc_sleep_clk_src.clkr,
+	[VIDEO_CC_XO_CLK_SRC] = &video_cc_xo_clk_src.clkr,
+};
+
+static struct gdsc *video_cc_seca_gdscs[] = {
+	[VIDEO_CC_MVS0_GDSC] = &video_cc_mvs0_gdsc,
+	[VIDEO_CC_MVS0C_GDSC] = &video_cc_mvs0c_gdsc,
+};
+
+static const struct qcom_reset_map video_cc_seca_resets[] = {
+	[VIDEO_CC_INTERFACE_BCR] = { 0x80dc },
+	[VIDEO_CC_MVS0_BCR] = { 0x8064 },
+	[VIDEO_CC_MVS0C_CLK_ARES] = { 0x804c, 2 },
+	[VIDEO_CC_MVS0C_FREERUN_CLK_ARES] = { 0x805c, 2 },
+	[VIDEO_CC_MVS0C_BCR] = { 0x8030 },
+	[VIDEO_CC_MVS0_FREERUN_CLK_ARES] = { 0x808c, 2 },
+};
+
+static const struct regmap_config video_cc_seca_regmap_config = {
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = 0xa060,
+	.fast_io = true,
+};
+
+static const struct qcom_cc_desc video_cc_seca_desc = {
+	.config = &video_cc_seca_regmap_config,
+	.clks = video_cc_seca_clocks,
+	.num_clks = ARRAY_SIZE(video_cc_seca_clocks),
+	.resets = video_cc_seca_resets,
+	.num_resets = ARRAY_SIZE(video_cc_seca_resets),
+	.gdscs = video_cc_seca_gdscs,
+	.num_gdscs = ARRAY_SIZE(video_cc_seca_gdscs),
+	.use_rpm = true,
+	.driver_data = &video_cc_glymur_driver_data,
+};
+
 static const struct of_device_id video_cc_glymur_match_table[] = {
 	{ .compatible = "qcom,glymur-videocc" },
 	{ .compatible = "qcom,nord-videocc" },
+	{ .compatible = "qcom,seca-videocc" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, video_cc_glymur_match_table);
 
 static int video_cc_glymur_probe(struct platform_device *pdev)
 {
-	if (of_device_is_compatible(pdev->dev.of_node, "qcom,nord-videocc")) {
+	struct device_node *np = pdev->dev.of_node;
+
+	if (of_device_is_compatible(np, "qcom,nord-videocc") ||
+	    of_device_is_compatible(np, "qcom,seca-videocc")) {
 		video_cc_pll0.vco_table = lucid_ole_vco;
 		video_cc_pll0.num_vco = ARRAY_SIZE(lucid_ole_vco);
 		video_cc_pll0.regs = clk_alpha_pll_regs[CLK_ALPHA_PLL_TYPE_LUCID_OLE];
@@ -552,6 +607,9 @@ static int video_cc_glymur_probe(struct platform_device *pdev)
 		video_cc_mvs0_clk_src.freq_tbl = ftbl_video_cc_mvs0_clk_src_nord;
 	}
 
+	if (of_device_is_compatible(np, "qcom,seca-videocc"))
+		return qcom_cc_probe(pdev, &video_cc_seca_desc);
+
 	return qcom_cc_probe(pdev, &video_cc_glymur_desc);
 }
 

-- 
2.34.1

