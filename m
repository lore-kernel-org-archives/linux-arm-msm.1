Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380805;
	b=HD7s9hatwbskhC6BV1uJy0JQJUrtN18NYhV/B/5QEAJb6VszItl1G/6hwS2x0uznIVYJ
	 0Q7eNuqrhsLjJwSI473daSN2Vgok5oa7hczUQNsV4KmcsyX36yfCXuAFGju7oenF/qf5K
	 yewM9fOi5lwOvX6hD5DufG8+Ev2wnMh2d0F7BTX1bUhk2gLxl/Iw+BMn5bjXShlMM6aq9
	 yERkIa40CSIyUPr1qzAcb/xQEJiqmryzOvLR8fodD7va+HCbcf7OBbwohE9VwfOv+qVpC
	 TuXTOUaZh7Z+nfBKT8zBSVzGWym6skDgrIB+Wu/lmrLKH7mKnKI/KGhrRl7DBRcaN1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v/hjE04syX+7TjDYFn2aq8ASTBVcmsDn1m4A0Nk2N5c=;
	b=pqvSC5vSAk0o6eG8j2qOn6xDqXK5n4A9WsTD9AtvdBQcqHR5Atnr71ZC06xrjSCT4Rye
	 yH81cJQ1ZacBsLbC6COo1LyjjpntXjyenVZ/wwBmeaSEDBnFTkLJLIdPyVEviLOyTqWqC
	 IHqcFbK9WzkPr9kW36QDLyec8BqwKz2BEQkdghZLSKy55j/Mxs6ItQpp2K22iNmlrnZC4
	 SUkCrFR3TgZYfgnH7E3kdg52Jk2mGdQKsblyMwFLoDU5HO+yMBjed3K3sAYeux9591S0l
	 mGDlbceaCTJpuTQxppT57YRbT4CmdHp782bc00qWDgxnwESJLFvSjItQNs6BMRQaHSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BjipcYWl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eHTa1hYq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D01606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D01606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BjipcYWl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eHTa1hYq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGrUu2376149
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v/hjE04syX+7TjDYFn2aq8ASTBVcmsDn1m4A0Nk2N5c=; b=BjipcYWlOroOltDr
	nWxUMkyPa/OQPFLfncXimtvwh9/bYX6lnowkALmbnI/w5cXK4QK4WYbrY4/V6rRs
	SDIlMRYMebYwiwnU2cmQ/0mNyPZcvZ6NE1LKZLt2z6TeKBIxFq5x8osVkaW2ccUj
	PiVowSCSbmDGATE4aq6j5xjFmkp+pGBSjUIEbfVX0Caoijtnnxy8B855MPqFNWts
	e2jET/x2tBzO3JguIkU3JbCbhbgZDFAE/987JkJSFrpmC0AYqg9eu9gShybeS41b
	RYBJRuPnYShOfHZww76b10YRl22PA3mTFJvv+hlkySJUI7k+SaU9lSBJxuXhk7Sc
	+DCNrw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f12xh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:43 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eac9b7e31so17707921cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380803; x=1797985603; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/hjE04syX+7TjDYFn2aq8ASTBVcmsDn1m4A0Nk2N5c=;
        b=eHTa1hYqAeU51sAkztdi5hGhStm3GzbJa9bakDZh4u/7B9K/PTbQljvahhY+zEW2c0
         cSTGm15axxFPUa4XRaapnSzhq39YHdticL1p+isZ7aWlKHzPox4I2VZZ/qZnWoUMsFQz
         jJ5/iZjw3MKFinu39BXfqiBl9u1+mcpFIPOg9ssPO0JRTDzyymSo1Q8NibYCvv7E3kcc
         VqN2ufSYccsT1ui1qIbWAriBts9Cw23nEtj+hW7hLcvMgdQchuCaZFY1GL0H3TZzcqWo
         70RUCm2qSEgzTMKN7E99bbmQb2RnQe/cpUrQn+ZY03VOggrwXBIVB/OLBmE9ne4tH6By
         W4tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380803; x=1797985603;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v/hjE04syX+7TjDYFn2aq8ASTBVcmsDn1m4A0Nk2N5c=;
        b=GBdYkKe3BHP0fBwHWkdbRwUbA4xQ9TowEa3Y0dQ0ZPsWpzu6r9ch0hkrH4HPVplgi6
         p4Z8DeNkGjO2svrOFpwNXhJN629oHaP27klaAImkm1yufcVhpO1lft8xV4JZ8Nms4Eyw
         psCa7dKGG97zM2pFckExw7GV0GaaUsN+2rMPCqhkWQH5bUio9NjOF2UpADllUwMn7UDj
         m2c/C4Txa6h60GGcw3Mm32VziRnTx16fu57J/kGBkVTp61uOaj42XlVXpy5SvtO2vAv9
         h2/0SMRzwMkG6TrvKkgrsxLAb9hLG12TT40SrTZOhZjOUA9PihmEHCXbRoNWMJ1BYfJU
         bG+w==
X-Gm-Message-State: AB4q+uGL/Xnm1bpibtv8B4ZiHe5DkNnSzIgiWM6umqmfdCNqEp2QFpGz
	0yIuADQTL/ykLMC/CJ/n/ZhGmR5aRosoK//CtMUYxRNgwncN8+jZ1dwv3IpuGsy6JtOO5bYEUi7
	l4uxBwChPsKsSH0UOtl775bmwHaDq1Cae4d+hnCLWgly9hNl4pkdFfvBJExtj6GaQE6Bu
X-Gm-Gg: AZFdTZeQxvSimpkWyt04Gxc8p++ubGIE7ppjDyYYqsI09KV+aVFg/NSevZsyENALFia
	5RgU0xretnqn+3X36QP0ILtyFtWUpk8DrMmDO5elDTRcn3VUJOAhqHc2PxiIMUMyBlIB8TmjT7e
	CA5bjFRSFTcVOj15mLVbpNnPcunglDl8SzMiqRIWxTkC55bSBTw0A9csljwFBpAmU00AS9K8kbY
	4GSws8FTe1DPFG/PPkLbUGncToM0zS9KTHKFpGKwAwGLp4BlY8ztTYCnbvLTpo6a3GDDHmqgXhY
	FZ1j6A96ys8MJMRc953NeUgcfw24tiGaqhQvIsGzfVcpVK7SYq1xMyywXJC7fyUPwRfMdIiOZg5
	hj7SP12piVf5xU+foGe12I3IhCX78amANuhDWx1djACjcH5KO8j9Zoo36/6yuqMNqm8MlqFLGqS
	Gsmm+EOARZVWFJMQWC77EHeALuYLYqI7n74t1LmBaboKu3eYi8ypfUlpPki7/WT9agQ+ELke3t
X-Received: by 2002:ac8:7390:0:b0:55f:47c7:67d2 with SMTP id d75a77b69052e-5603dd34453mr14633801cf.47.1797380802954;
        Tue, 15 Dec 2026 16:26:42 -0800 (PST)
X-Received: by 2002:ac8:7390:0:b0:55f:47c7:67d2 with SMTP id d75a77b69052e-5603dd34453mr14633291cf.47.1797380802344;
        Tue, 15 Dec 2026 16:26:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:17 +0200
Subject: [PATCH v3 10/18] phy: qcom-ipq806x-usb: don't ignore errors
 getting the XO clock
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
Message-Id: <20261216-msm8974-usb3-v3-10-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1581;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Scnok06KCuIC02Mh1tvKX8UOo3K6zqmSq5JeK07jgV4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqq0aiz2kME9KPuSkfmFsJOYkT6chf04URuB
 6FM+bXFGh+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqgAKCRCLPIo+Aiko
 1euyB/9icde68K3mg3DsR8SBjs+BNBhaltbVN4TwfgRtm9NO1ox1Zm3865arfKvbNh5EoApELh6
 loElxFisyyj4QuKO40N1oOXgUdez9NAUIIfUAc/mGNRlmfg0QZFlrGcEmvJp9btL7P/ZkIFfyu8
 v7X5jTvGCMgk/CFJYQ9BLEBNswtajicJbaUjwkEG25fjY6HDOAN6IUuIFBRByUXpJd/xQJfNR//
 42pQRjVppAvLDuKu6onPpnCEFIbqrA6eiiWdmVEafwjuqwJgEz1P3RexHnrO9VDL9yNrDUJ3/ql
 cva8Hlsi90JfmVXE/PfbRpfj+UHaTTOUf2vCvgZgNhX6UmDX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: bs0wAcSLnZzPzgRSA7-B1rJWe_Bk57rG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX8s4v5J6I2QCP
 6WFEtjkTnHTPg80/p2zHhwNcLHB/+Rmv0vcFj1DOYNCBi6rqe2US410r4AAxm29jhRbZqaCJJKN
 z7uPZgAf6JPvADguEKj6yLEacTAE5EM7eOT7bt8GWhcp7lnrwg8AyiPf5zXnhlM454/7MYT0+w+
 dB2z6R3JQr9daTjbRGXjg6TFtMmGuQoC/MWjZ/TfVY27JwsbmqC76iI8ub8Bz41+YCUTsU83b0r
 erchw/gW5u3Zme9X/YX1UYvB8U3CM/ATrQruuwvPuHXAqOu9RhvlS2T866BofWn/Ww7nIb3+bhB
 InKmwvtDpNxP6osR/NIjlNlYo5BqnW0VcAGgUZ8p8Mdoxms71c0Q7p/zfswfE1TSz0hFAyU1IDy
 uLPO5qb2WzJZ0bW9eG0EhBO0C7KZ+saYOCRotL1ukGbEVCem7VCzM/w93Xw1dBOafNugO7sX5+B
 H6SXBdJHpTC+Rlc7zeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX14gvwiiFKk0j
 c5zcJnr3w061+9G23JmZu7vmuc3S4tRZnW7OyrZxbpqPn4+Pr1I43JY6y88ZHUgPJMbvHCioEJm
 HVpYsf7hX0DlZFTgcjDEMSLwkKwkAM4=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dac3 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=S4aZKQHIhP_xWOeTRIcA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: bs0wAcSLnZzPzgRSA7-B1rJWe_Bk57rG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The XO clock is optional, but any error getting it is treated as its
absence, including -EPROBE_DEFER. If the clock provider probes after
the PHY, the PHY silently falls back to the configuration without the
external reference: the HS PHY switches to the core clock, the SS PHY
stops using the reference from the pads and fails to initialize.

Use devm_clk_get_optional() and fail the probe on errors.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index a228be0d5977..3d8c6c1ec7fd 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -516,11 +516,10 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 
 	clk_set_rate(phy_dwc3->ref_clk, data->clk_rate);
 
-	phy_dwc3->xo_clk = devm_clk_get(phy_dwc3->dev, "xo");
-	if (IS_ERR(phy_dwc3->xo_clk)) {
-		dev_dbg(phy_dwc3->dev, "cannot get TCXO clock\n");
-		phy_dwc3->xo_clk = NULL;
-	}
+	phy_dwc3->xo_clk = devm_clk_get_optional(phy_dwc3->dev, "xo");
+	if (IS_ERR(phy_dwc3->xo_clk))
+		return dev_err_probe(phy_dwc3->dev, PTR_ERR(phy_dwc3->xo_clk),
+				     "cannot get TCXO clock\n");
 
 	/* Parse device node to probe HSIO settings */
 	if (device_property_read_u32(&pdev->dev, "qcom,rx-eq",

-- 
2.47.3

