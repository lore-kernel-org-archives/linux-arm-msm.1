Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574201;
	b=3BrotZHq5bWahSWchhOPpr/G6dT87iwqChpZI08R0Bw70sAWhOji0FmUi3sh2SgOPoBf
	 wbfdaYPoaEzJ77wSv7X91ishX4usFWzkYAdE+Y+faLfyVbc3FsizXy8u8NvgWYVJvII2l
	 w1N8tUgR17Li1WzDREsiG8h5Pdn3Zv/dchilZ6wX6vWYRP3w8xvf+k6VRVCY1JdePggW4
	 RouxHzqoqoT+GoqVUFK+ncx7mkdKVTbzSvshIscWPM6D71kJ2fH9ijH+unCGeSM86Jrv2
	 bkS7hUxgdGhm7Q5l3A3M194A7TFm+sbCCmnbTqarhhCgojfjl7C0MTddtk46aYqo7gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4yZJv2ZbjXCrwpGD0wSW9y/No7QnxULUR0hLxxEQi5Y=;
	b=A4lvimmwMIHRKGkK3E18a6Uepqx2Ao0tmmYDGmlTBS+VJcbAwDEAfuqTQ/3Ujsa4FzH2
	 jMGYbVU8fO5dRk+0WWwJrIqubuihsCbSahrhgnR1V5sPMQTThdge0L1Rk9bTlhX2VUIYu
	 hBPzg/M4xDgl+daaAefMdcOw3fp+qWzGofUom/uNheNCd8RTNp1AkIHaDh0z7ZcMlCXdX
	 x/eBATblbxK+jOqdvtTYNr9JKlCrX4dLp2nnAwvgKyDsxadoyQfVDVCH2Yr8K8KK42El8
	 055c4R9DVUoTQaQ+bvU33IdbA33nbXlubIBFkF9Ch8hv1V6s++9EXF+8yoZWlFdSoxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f298c/xl";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IuNdxddi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9058E606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9058E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f298c/xl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IuNdxddi
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bO6k2597910
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:10:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4yZJv2ZbjXCrwpGD0wSW9y/No7QnxULUR0hLxxEQi5Y=; b=f298c/xlHqeCoULs
	PBzt+S3I2zJymluLvFC7Y+Jq+ImteqmL2T77wvAwggcsNOU2zVfRc1LITTlSqxfU
	CmW7s8pxPH/nYqZvqeZOR/Tun2Q4iOYu5vy60geVr21nbVe3+bBvjOJLZfAp6KHM
	numzxlpaEW41IgUmsQfIzWBAFQHeNLp3Srs47j9bbtQLR30vs8HPcCv+/4dU3j/R
	PrpQmly475jqJ1MTJyttDxHV4DWo+pxXJurEsl5J/LV1nJLe3JVUQBvYIECFinSX
	V6WfMVshZPkW+y2ysjMTDrk17L4093f7qYM1WgYA5PAfUqrGhShczqfcTZ+6wzhb
	LM43oQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunvbxa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:59 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e82c0d587so288357985a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574199; x=1798178999; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4yZJv2ZbjXCrwpGD0wSW9y/No7QnxULUR0hLxxEQi5Y=;
        b=IuNdxddid5hOVffQn0uhx5nX3VWz4lHrAkIw+c8LJWHCVpfkxcveFWqElIbRAcpV5H
         Y1ce8XJruqO2h2PJxc2G3vdvIjP99LSrZFSPLGRlgfinOPKbk9wz6K1j6iB/+IF/v8Vg
         5Ox5EzcHSU99H818oFjLe5Cu4OUOanUG9cJE6TdaNBs7h+gJfHmJLS4983/3FTGdkiGU
         cXNGKvX8NszHSGqDtPvPa3Xri4fg/8QZYJPMA+rf1ey81wYT2Agij2mYHAU+mQNuu1tR
         /kYExLqpQLZMEWKTUoaYHcsVROPouI2G781mP9uFQky8Dr+KZUV7nAXoWo5n2DN9lOY+
         MHQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574199; x=1798178999;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4yZJv2ZbjXCrwpGD0wSW9y/No7QnxULUR0hLxxEQi5Y=;
        b=rsOigrBSjrMINQolTXX2uY/8D0/YSdhcJ2oFyQ7lybL+xljA4gyQNSL4N7PrJ9Eoo/
         vhieUbM+9dm7Pei62RhUN59syz++wvMf+QhL1YwDw0VZtAFTnjddhIFClx6XS3B88TuT
         uScsHtMj6kFRWum6tjUUYm8Xn7h3AIoVpOa8rlLfEnULMRYAHaiyxxtW08ipuxL8qIdF
         jCsdDnL+jNXvNg/6Lj66OCcB8+wQn5NsmWA0WdypyeDeGHbBRZNdnvPcGNNGgTSvXdVZ
         gp/j3wz2nGj57CkMiodZ9NSpv+FgHQMMVj4NqPRF/8//z24GBdmRlSf2GvnWPC+6qD1F
         7phA==
X-Gm-Message-State: AB4q+uFAkvufSjCjcgIFodIPDUP7mS3xWBtz4PUki6LlA0kQL+7zKfmC
	y8MAPj8aYdzL7fE4j+YxxM/TJlkkmd5MECApsnoROzg9OCgav0Jq59kyFPyHczc1KzkwPlRz+p2
	QwBj8rZ/EqCbFH3MsI2039U2lDOYrcBgYGOq1hECun01i6mbdicw70cBxTqhpb2xT2ymX
X-Gm-Gg: AZFdTZczMxaeTFkVEWWykPXYpKgbVUDF9krfxs2YbZMoUBW8mMOvtW+F488baEqEMnZ
	WcTP4gxpQiHqOiqt8fh8UynYo0nqiHr2VdGsTeWCHRe3nWe/fXr66ISnn9yftfcURZfWSGosEKH
	h/FeTnKxdlsP58moi6l2d1ium+Y4ffONHfcVsVm1crVs/PXVeRUXdklk6mUg3sX963GiAO5n3oh
	KyDLmzJoHYKZsNbC2mzzskbjNvNj027X+/NHYYtD9u2ggMbsmUKyTNtFHLtHsCNIUYl3YZZ+D96
	tjL2W964qZxkxG/4NNLKmdFk1JrRCQDRXkVdjrzB1uN7zIrS9APaRlkvW0uj/8O4tncqqYXCRGN
	bikZxc7R2ltN8xW8MACTdoj0BU4nNciJeGbiJxjgXFP8eIZVkzH77fngPsWErx64iK8+MzcFwmJ
	GNL6HOz2q3iCmhvoa8x5HeEWRzmF0Xzt4Q1t/LsW6GWIHChTQ+5y1yA+vHFuLG+/N4NU92rLjj
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr829664185a.8.1797574198982;
        Thu, 17 Dec 2026 22:09:58 -0800 (PST)
X-Received: by 2002:a05:620a:29ca:b0:94e:c429:1f0a with SMTP id af79cd13be357-94f0e884dcemr829659485a.8.1797574198462;
        Thu, 17 Dec 2026 22:09:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:29 +0200
Subject: [PATCH v4 08/17] phy: qcom-ipq806x-usb: don't ignore errors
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
Message-Id: <20261218-msm8974-usb3-v4-8-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1695;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=08v2tecaND7bSHwE5vvfP4tZMbt4nlGErXyBoWoxeio=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4fut4iKMiJU524TtKowAfgjXAMl6mx6I0nK
 9l/eJR+B+CJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHwAKCRCLPIo+Aiko
 1aaNCACAgZ1ZL1jsYpXFv+KPYpXYmhcgkL24uqs07ucfws6oiaQjWKXE2qELBKPoFOPMc7DN3tt
 MgwqcILf40EuhMyQTJnpQzI/4B9PXPBpNPMGsmXb4nLWzT4DUOxXt+6BBf9ABIRwxs+In8YY3DW
 IwNJKf9cUyMBC+k9fqfXf70s7IVZg2hzk1I8/s/UxXohLEWbec1m9xc7M6qYbNWJDed/l6x5Cti
 85p08199EyQQo4gjUR7wluBLOPBLBEFsr9qki9U/2iFprmiv22RmM5z/nGO4DAXbfgusBPz6rhx
 xCWVFgycLB4y/0AhnoAzR2vpw/gCeKsQdu+cfk0zeXfzEYPV
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX9DIWcbgH4vdI
 R/T37PwXcwdpSeIMO+6K9+qLXuL/HrHegZguC+NPJIcQZpCq3f48XDyrzbtE+OqJCRwRrYXrH1g
 XARALsp3/msvtsmuw+lHs/b38IV2yrQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX9e08XSqQudU5
 GqselTIJdM6HMzRMEQLbXxgyC0dZNqY1rt/uV9IIWU3LTfc5Bdmaivdfk23wrR5VHiLBGoicky8
 arju/gX5O3Es6SPBnWJqCViOpc50yWfZPk2Fg8KFVxJbqtYrDk5RwvdXcDAqwvo9gxRrjStJ0UJ
 O/2JtKeOIfsTxBS076AGA5lDMXVlAYJ4qm0tSD9CYo6/Slz+ZoABy2x3R/tksmgM/rb6ZouFz2q
 wU9vrmFjnSKb+Oc4GMND9D56Wo48+mHmboKgvswcmdckFUVp3GTNnvzQTc5El3acitAM4vhYo9g
 oc/UKoBsXOrhMNCXeociwBZ5zOzniqVcpXoNp7KSucKxI3R40OIxZljaNpe4cd5F9L86Uzs/CYk
 BpDWaaH1jUSopB8Z13gfYV54YGX4wth64Wafz4c/Ag1Fsq00D9XKg1lJQCQ8qAvA2DUAU1k4Mz7
 3TiiiRX/aaL4illCq3A==
X-Proofpoint-GUID: CAAkgvHc2WAuZ2XXZ1crc-gp_-iaQjT5
X-Proofpoint-ORIG-GUID: CAAkgvHc2WAuZ2XXZ1crc-gp_-iaQjT5
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b24ce38 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=S4aZKQHIhP_xWOeTRIcA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

The XO clock is optional, but any error getting it is treated as its
absence, including -EPROBE_DEFER. If the clock provider probes after
the PHY, the PHY silently falls back to the configuration without the
external reference: the HS PHY switches to the core clock, the SS PHY
stops using the reference from the pads and fails to initialize.

Use devm_clk_get_optional() and fail the probe on errors.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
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

