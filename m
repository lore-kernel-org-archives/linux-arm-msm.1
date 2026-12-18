Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635201;
	b=1BJzjTD2qzbkm77Riv8dtJM/nFYMUOXrJF5WNwrHRUGmgBU3Js1/eZBy5Njg2QktEl+9
	 KLcF6qc+j13SUpRh6f96uvu59CvhlpI/xkX1I0JefnfHxXd6OIc7ukvwTxe61e7ci/R7n
	 aqcccEdAcrwCJpDUkKyfZbXa69hHv5v9q/2mn0wyKGew3L5j1bG4QPn53M54/V0w5cqtv
	 23FcxzD4ICK3a6yzwrvok64SYTf5lJIVz5HdAdjsbmHNQijhUNVMuOzPMGBawh6a/MoMU
	 SXkpS/6NlXEbq3tEdSV8BKmXktfDEK0j0h3TxFSeQRccXJ9dVgwsRVZznfVZNiZGlQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635201;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RdCce6yqtNR1RHesTu/+H3bu7iIza39D0x/jkLAGPfE=;
	b=YMbuYvWm8wDOPGKv5qIHZkzlc5pC+lkRbm3F7Yzh6YWp/dIN32ehvWECBiVJTfbjx1rh
	 H5CxRQBhJy8f6+5CpSUm9NJUoNz76uZ1g5LodWPy+9C1CU3yUxjTORk5hsR+O/JsEUwMn
	 hzKjev/t8irRRr+ngdgnecots99YGOztV/rIo0k4wLhHdRk6oH081TmxVzq10CbZZE4aY
	 vltSVmLvJPEZLG7lyA0M+ZeDVBfk4xjrAyJJHXNzN5XUZp1X7bxleHnLpmR4nQ9t35muy
	 1Gmx0uyzTa5h5lNgkiDbTevygpW3eKkKbDdSqGAun924HJ+qKbJ5ouB2qjrumXPOPFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L4TDdETZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EkecbTrV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D45A606A693
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D45A606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L4TDdETZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EkecbTrV
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQfBG665666
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RdCce6yqtNR1RHesTu/+H3bu7iIza39D0x/jkLAGPfE=; b=L4TDdETZLyga7bNU
	619cxHXJeDfGRFUReIGrPshWjX7NK6nYB+eTQBdrlujwZlNNcqxjaBAvNVpshgv3
	Kwy/zgB4Rm4imNhCkq9BFdhE2sJOaafX6jVRjxuFQYi5UfrH3RqVKzskI3QDJxMp
	326ZqUGp2omK7hrs6+P6NHdHH/jOZZZVMmZzCFOlbZvVUgdbc2RKs68Yy2fN+L0J
	zU93OoDwoD6XzmGR1luIr3AsDknwEgVZ3bJ+x5OZodIKuSTG0MyZBDd1hpC4C7AF
	K9zQzXrdrkxs8nD1dUlKYyiM9DLyEcTHPzfug4g6sirovUOjNSvwudvjJbiwg/Hp
	UZTy1Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anj6qu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:39 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fbso388789785a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635199; x=1798239999; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RdCce6yqtNR1RHesTu/+H3bu7iIza39D0x/jkLAGPfE=;
        b=EkecbTrV5JqCtYdtWDO1iPuvFePiTL7xZjRih1/QiAyW4fVaswW2BW4tNYojQcEaxB
         Pwc/PQhWDSpRX8Ti/YPC4tM7Aw+qaFxQuiPp+XKxMJT0vm02MVCgmQNEon9RyJybkJGH
         hHsBR4ys87aq1nGiYyRfV7YM1ooqUnc0gdGRtk2dKTWfu5iJ39S3qvavbyduKzRzfdx6
         71v0XXgC33WXhqA3Gq9nJTBp4R2nCj7mVoayswITYC0Rxs1Rz3BIyRgz/j2rO1BdBDs1
         SxJ2goyluHTYExjeleqD0w4tobRKzLPBtqweFD8oEDwJtDvMJyjUe6JvMNHRCUOLg26R
         ZxXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635199; x=1798239999;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RdCce6yqtNR1RHesTu/+H3bu7iIza39D0x/jkLAGPfE=;
        b=FAuiVEKgE68rUSNfGZ05ZuWmGE4ryQ02loZz7RTUJdN6Yvie/x1xVkpLkRcmYTuLZ2
         60ZuBsF2Ru7w3qUcyofCLuUrsSFvLMkebPtDaHgw2Ri6Zpfu0lShZ30KRnbvxIRGvL2E
         hBSZCAtxXHej9Nss4A3IbN9YpTqh67ktY5CP0JbqnOG/i9yMynzAyKYYJZm94sYWtyaZ
         9iWDuMGvL4lygDr51i0yDdldSQT075VUQHgYLPgPg2dJxu6B4x8zirX3wvijpVE9WJCn
         0LJa7RnmYc2gki9Vsaf0guFNxs45KWm2/GFOX5nk/N2hpCOtwOJDYMbrGyGMf5qcXBXS
         rzpw==
X-Gm-Message-State: AB4q+uEszdamBwL0qIP/tZNxECnJR0SdMiOOrf8/AyBrIwj6uuEocQBJ
	u2Fh8PBf4+iymKMaAHtDlVnEo8OKzOCbEhhHTmlaPL0z/j0MNeP6xR91A/FBO7Qlj/dlCzrtoRI
	FkCaNiaQtll9TgXSTQyk2XIOfOvVHOW844nq8t9TKw9nNVrjLYaOE912YcfTnsCrIC+4Z
X-Gm-Gg: AZFdTZez8hQhiZF+J9hDSvoX+c4+dpLINqHVfmJLkMUIKkiCe5Y0YW9NL6VZzOKyA+8
	lCWTKYbjfWsVPJiqmVrHQMDXFNsU/5qEwF2mV0SihIJz8YFVOCrAnHOUH/kmhNxxcbxYzgCW4QK
	rNqtPk0BNtTM+PoG2Rvon8EkS/6452LeuYambAsXXlxyj/sUo6pNmsP3ImN4KbRk6p6AGL0RVpX
	Grvs7Ve3QM0x8LLJBN+X9QbGP9atiZC0FWOKPQuLYrZmKpHtjjk/Jc+snI7FL2cIHcoYfohRGR4
	DoYJVbcxqVA24VmVMnMVubXvVqQ0EsxrxQG57RyXjIG5hNOm2aNCgZq2BfD6JFPK+gETb29d/K9
	/XATxOv3xRwdKdnx6C9oy+ZYY6y8hnw3tsqdkfNvdQzR/L+CAD3U/GxpWocCNIto7gTCsN5xitG
	nkNOd3Hwt/rGQNnm4qD/yCujiMAg0lDA3v1f9UC/h0W4OGB76O0Zr1SyBy6BqHjAxZg2tpuuWC
X-Received: by 2002:a05:620a:458d:b0:947:832b:5527 with SMTP id af79cd13be357-951e03c0569mr5921885a.42.1797635198594;
        Fri, 18 Dec 2026 15:06:38 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:947:832b:5527 with SMTP id af79cd13be357-951e03c0569mr5912085a.42.1797635197939;
        Fri, 18 Dec 2026 15:06:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:06:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:59 +0200
Subject: [PATCH v16 15/70] dt-bindings: soc: qcom: cpr3: add the CPRh
 controllers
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
Message-Id: <20261219-cpr3-gfx-v16-15-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13905;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dUJ/PVJd1G1ZCOEJV4/0HFRJDarAw+9q+w3ofXf5llE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwlYfhIBiKYBzj44bUJ0p9rpUsCuIO0dP+SJ
 XL57PeVE4yJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8JQAKCRCLPIo+Aiko
 1bqMCACs016sdLhgAEtYAc3k/QBem5oYcjqLGpKVXorOVSuq5G2yVichtWbm7BDmeCP38qVMGsJ
 jLV+ah4KcRhVqqO+QEULMLRMD1Vo1vGYHUZLvv8FqPUk636Wf1EADFnTkYBEm+ejLWvnqXEQtjn
 uvH0Xw5f9Jm4z1NmbqiHgDUgbv6i/KhHYV88VYpijbY3bxB124y/M6F/899OTVPqhUWKHFXPlX2
 gtQ9fE60YlAP1eBZYkjzGppRNdn+SSnJYmReXvJ6+0rE5HE/ggoV6Lg6qAUVvj7SdE13Oi09I36
 R927C8cCgY7qajf5ir6zZ6WvVCLphAPmoLmXiEillHqVInD4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25bc7f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=gEfo2CItAAAA:8
 a=tVI0ZWmoAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=xfd6lCCTELonq6WQ9NcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=sptkURWiP4Gy88Gu7hUp:22 a=-BPWgnxRz2uhmvdm1NTO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5Ews7/5BWdA8
 7JzdRGvvxGqKbS6awQiNC4nFABLFF0c4hyjiVW6AHOX3AKZZ2cczsy43t/nRyV+dZkenA2+9Big
 HJqcq6oBGj13DfdhtagGHWzAtBtct9lGN9eFYMW7L6xoq1PtYPucZSaSPUX8HfuBeAbjUgqpHsR
 prDUCEh1ew+XijDcOvMuSNQxNrPXOquhMjem4SElpF3RBRTj/GulYiYtrkBUphOpdCfuszvv4wN
 a8N4zj2B9N9MWOJOzbe39p5NUdHUhxuOR0L2tZCZV7W8YE/xgSL4dF7CBwcqX7o1pJL0RkEICes
 h9ledVgxyxDhkkbvR9CxFLoVEMd09cTILFnjuPB2pFeMLndZUs8Mbl+Zc/PDxbatBzFwPr0GwfA
 lOoK731TcNG4BtYWmS/B2gnkG5ifBGn/0tsAw2KgqYGeh6Gft6tDQlMELt1/bZxomuUtM8rcuTV
 XaX+qHWHGTq0v/tuFUA==
X-Proofpoint-ORIG-GUID: 5vlmybwjWsjhZrNwDg2SE0gCsydsgVpU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX5SQIrZAQBReV
 k4nA+BgoRa0w60h4sqQvvgeUIQu9UNUAkmaToQJ+4AU7ntVmpgmOC3WzHthb8NHXUKRoqDl5S2v
 tAJvvCXUVnNZj0mOcoe2XmLRmA3/WPI=
X-Proofpoint-GUID: 5vlmybwjWsjhZrNwDg2SE0gCsydsgVpU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>

The CPU clusters of MSM8998, SDM630 and SDM660 are supplied through
CPR-Hardened (CPRh) controllers, which run the voltage closed loop in
hardware on behalf of the Operating State Manager. Nothing describes
them yet.

Add a schema for them, with the fuse cells of each SoC. It is named
after the CPR3 generation, so that the CPR3 and CPR4 controllers of
MSM8996, MSM8998 and SDM630 can join it.

Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
[Konrad: Make binding check pass, some other changes]
Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: CPRh SoC compatibles only, no qcom,cprh fallback, allow a child
 OPP table, add the SDM630 and SDM660 cells and the MSM8998
 force-highest-corner and split offset cells, drop the unused qcom,acc,
 drop qcom,opp-fuse-level from the example]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    | 375 +++++++++++++++++++++
 1 file changed, 375 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
new file mode 100644
index 000000000000..cc26bddd0b01
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,cpr3.yaml
@@ -0,0 +1,375 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/qcom/qcom,cpr3.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Core Power Reduction v3+
+
+description:
+  CPR (Core Power Reduction) is a technology to reduce core power of a CPU
+  (or another device). Each OPP of a device corresponds to a "corner" that
+  has a range of valid voltages for a particular frequency.
+  The CPR monitors dynamic factors such as temperature, etc. and suggests
+  or (in the CPR-hardened case) applies voltage adjustments to save power
+  and meet silicon characteristic requirements for a given chip unit.
+
+maintainers:
+  - Konrad Dybcio <konradybcio@kernel.org>
+
+properties:
+  compatible:
+    enum:
+      - qcom,msm8998-cprh
+      - qcom,sdm630-cprh
+      - qcom,sdm660-cprh
+
+  reg:
+    items:
+      - description: Register space of the CPR controller0
+      - description: Register space of the CPR controller1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: CPR reference clock
+
+  vdd-supply:
+    description: Autonomous Phase Control (APC) or other power supply
+
+  '#power-domain-cells':
+    const: 1
+
+  nvmem-cells:
+    description: Cells containing the fuse corners and revision data
+    minItems: 6
+    maxItems: 40
+
+  nvmem-cell-names:
+    minItems: 6
+    maxItems: 40
+
+  operating-points-v2: true
+
+  power-domains:
+    maxItems: 1
+
+patternProperties:
+  '^opp-table(-[a-z0-9]+)?$':
+    type: object
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - operating-points-v2
+  - "#power-domain-cells"
+  - nvmem-cells
+  - nvmem-cell-names
+
+additionalProperties: false
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,msm8998-cprh
+    then:
+      properties:
+        nvmem-cell-names:
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr_force_highest_corner
+            - const: cpr0_quotient1
+            - const: cpr0_quotient2
+            - const: cpr0_quotient3
+            - const: cpr0_quotient4
+            - const: cpr0_quotient_offset2
+            - const: cpr0_quotient_offset3
+            - const: cpr0_quotient_offset4
+            - const: cpr0_init_voltage1
+            - const: cpr0_init_voltage2
+            - const: cpr0_init_voltage3
+            - const: cpr0_init_voltage4
+            - const: cpr0_ring_osc1
+            - const: cpr0_ring_osc2
+            - const: cpr0_ring_osc3
+            - const: cpr0_ring_osc4
+            - const: cpr1_quotient1
+            - const: cpr1_quotient2
+            - const: cpr1_quotient3
+            - const: cpr1_quotient4
+            - const: cpr1_quotient_offset2
+            - const: cpr1_quotient_offset2_msb
+            - const: cpr1_quotient_offset3
+            - const: cpr1_quotient_offset4
+            - const: cpr1_init_voltage1
+            - const: cpr1_init_voltage2
+            - const: cpr1_init_voltage3
+            - const: cpr1_init_voltage4
+            - const: cpr1_ring_osc1
+            - const: cpr1_ring_osc2
+            - const: cpr1_ring_osc3
+            - const: cpr1_ring_osc4
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,sdm630-cprh
+    then:
+      properties:
+        nvmem-cell-names:
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr0_quotient1
+            - const: cpr0_quotient2
+            - const: cpr0_quotient3
+            - const: cpr0_quotient4
+            - const: cpr0_quotient5
+            - const: cpr0_quotient_offset2
+            - const: cpr0_quotient_offset3
+            - const: cpr0_quotient_offset4
+            - const: cpr0_quotient_offset5
+            - const: cpr0_init_voltage1
+            - const: cpr0_init_voltage2
+            - const: cpr0_init_voltage3
+            - const: cpr0_init_voltage4
+            - const: cpr0_init_voltage5
+            - const: cpr0_ring_osc1
+            - const: cpr0_ring_osc2
+            - const: cpr0_ring_osc3
+            - const: cpr0_ring_osc4
+            - const: cpr0_ring_osc5
+            - const: cpr1_quotient1
+            - const: cpr1_quotient2
+            - const: cpr1_quotient3
+            - const: cpr1_quotient_offset2
+            - const: cpr1_quotient_offset3
+            - const: cpr1_init_voltage1
+            - const: cpr1_init_voltage2
+            - const: cpr1_init_voltage3
+            - const: cpr1_ring_osc1
+            - const: cpr1_ring_osc2
+            - const: cpr1_ring_osc3
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,sdm660-cprh
+    then:
+      properties:
+        nvmem-cell-names:
+          items:
+            - const: cpr_speed_bin
+            - const: cpr_fuse_revision
+            - const: cpr0_quotient1
+            - const: cpr0_quotient2
+            - const: cpr0_quotient3
+            - const: cpr0_quotient4
+            - const: cpr0_quotient5
+            - const: cpr0_quotient_offset2
+            - const: cpr0_quotient_offset3
+            - const: cpr0_quotient_offset4
+            - const: cpr0_quotient_offset5
+            - const: cpr0_init_voltage1
+            - const: cpr0_init_voltage2
+            - const: cpr0_init_voltage3
+            - const: cpr0_init_voltage4
+            - const: cpr0_init_voltage5
+            - const: cpr0_ring_osc1
+            - const: cpr0_ring_osc2
+            - const: cpr0_ring_osc3
+            - const: cpr0_ring_osc4
+            - const: cpr0_ring_osc5
+            - const: cpr1_quotient1
+            - const: cpr1_quotient2
+            - const: cpr1_quotient3
+            - const: cpr1_quotient4
+            - const: cpr1_quotient5
+            - const: cpr1_quotient_offset2
+            - const: cpr1_quotient_offset3
+            - const: cpr1_quotient_offset4
+            - const: cpr1_quotient_offset5
+            - const: cpr1_init_voltage1
+            - const: cpr1_init_voltage2
+            - const: cpr1_init_voltage3
+            - const: cpr1_init_voltage4
+            - const: cpr1_init_voltage5
+            - const: cpr1_ring_osc1
+            - const: cpr1_ring_osc2
+            - const: cpr1_ring_osc3
+            - const: cpr1_ring_osc4
+            - const: cpr1_ring_osc5
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8998.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    cpus {
+        #address-cells = <2>;
+        #size-cells = <0>;
+
+        cpu@0 {
+            compatible = "qcom,kryo280";
+            device_type = "cpu";
+            reg = <0x0 0x0>;
+            operating-points-v2 = <&cpu0_opp_table>;
+            power-domains = <&apc_cprh 0>;
+            power-domain-names = "perf";
+        };
+
+        cpu@100 {
+            compatible = "qcom,kryo280";
+            device_type = "cpu";
+            reg = <0x0 0x100>;
+            operating-points-v2 = <&cpu4_opp_table>;
+            power-domains = <&apc_cprh 1>;
+            power-domain-names = "perf";
+        };
+    };
+
+    cpu0_opp_table: opp-table-cpu0 {
+        compatible = "operating-points-v2";
+        opp-shared;
+
+        opp-1843200000 {
+            opp-hz = /bits/ 64 <1843200000>;
+            required-opps = <&cprh_opp3>;
+        };
+
+        opp-1094400000 {
+            opp-hz = /bits/ 64 <1094400000>;
+            required-opps = <&cprh_opp2>;
+        };
+
+        opp-300000000 {
+            opp-hz = /bits/ 64 <300000000>;
+            required-opps = <&cprh_opp1>;
+        };
+    };
+
+    cpu4_opp_table: opp-table-cpu4 {
+        compatible = "operating-points-v2";
+        opp-shared;
+
+        opp-2208000000 {
+            opp-hz = /bits/ 64 <2208000000>;
+            required-opps = <&cprh_opp3>;
+        };
+
+        opp-1113600000 {
+            opp-hz = /bits/ 64 <1113600000>;
+            required-opps = <&cprh_opp2>;
+        };
+
+        opp-300000000 {
+            opp-hz = /bits/ 64 <300000000>;
+            required-opps = <&cprh_opp1>;
+        };
+    };
+
+    cprh_opp_table: opp-table-cprh {
+        compatible = "operating-points-v2";
+
+        cprh_opp1: opp-1 {
+            opp-level = <1>;
+        };
+
+        cprh_opp2: opp-2 {
+            opp-level = <2>;
+        };
+
+        cprh_opp3: opp-3 {
+            opp-level = <3>;
+        };
+    };
+
+    apc_cprh: power-controller@179c8000 {
+        compatible = "qcom,msm8998-cprh";
+        reg = <0x0179c8000 0x4000>, <0x0179c4000 0x4000>;
+        clocks = <&gcc GCC_HMSS_RBCPR_CLK>;
+
+        operating-points-v2 = <&cprh_opp_table>;
+        #power-domain-cells = <1>;
+
+        nvmem-cells = <&cpr_efuse_speedbin>,
+                      <&cpr_fuse_revision>,
+                      <&cpr_force_highest_corner>,
+                      <&cpr_quot0_pwrcl>,
+                      <&cpr_quot1_pwrcl>,
+                      <&cpr_quot2_pwrcl>,
+                      <&cpr_quot3_pwrcl>,
+                      <&cpr_quot_offset1_pwrcl>,
+                      <&cpr_quot_offset2_pwrcl>,
+                      <&cpr_quot_offset3_pwrcl>,
+                      <&cpr_init_voltage0_pwrcl>,
+                      <&cpr_init_voltage1_pwrcl>,
+                      <&cpr_init_voltage2_pwrcl>,
+                      <&cpr_init_voltage3_pwrcl>,
+                      <&cpr_ro_sel0_pwrcl>,
+                      <&cpr_ro_sel1_pwrcl>,
+                      <&cpr_ro_sel2_pwrcl>,
+                      <&cpr_ro_sel3_pwrcl>,
+                      <&cpr_quot0_perfcl>,
+                      <&cpr_quot1_perfcl>,
+                      <&cpr_quot2_perfcl>,
+                      <&cpr_quot3_perfcl>,
+                      <&cpr_quot_offset1_perfcl>,
+                      <&cpr_quot_offset1_perfcl_msb>,
+                      <&cpr_quot_offset2_perfcl>,
+                      <&cpr_quot_offset3_perfcl>,
+                      <&cpr_init_voltage0_perfcl>,
+                      <&cpr_init_voltage1_perfcl>,
+                      <&cpr_init_voltage2_perfcl>,
+                      <&cpr_init_voltage3_perfcl>,
+                      <&cpr_ro_sel0_perfcl>,
+                      <&cpr_ro_sel1_perfcl>,
+                      <&cpr_ro_sel2_perfcl>,
+                      <&cpr_ro_sel3_perfcl>;
+        nvmem-cell-names = "cpr_speed_bin",
+                           "cpr_fuse_revision",
+                           "cpr_force_highest_corner",
+                           "cpr0_quotient1",
+                           "cpr0_quotient2",
+                           "cpr0_quotient3",
+                           "cpr0_quotient4",
+                           "cpr0_quotient_offset2",
+                           "cpr0_quotient_offset3",
+                           "cpr0_quotient_offset4",
+                           "cpr0_init_voltage1",
+                           "cpr0_init_voltage2",
+                           "cpr0_init_voltage3",
+                           "cpr0_init_voltage4",
+                           "cpr0_ring_osc1",
+                           "cpr0_ring_osc2",
+                           "cpr0_ring_osc3",
+                           "cpr0_ring_osc4",
+                           "cpr1_quotient1",
+                           "cpr1_quotient2",
+                           "cpr1_quotient3",
+                           "cpr1_quotient4",
+                           "cpr1_quotient_offset2",
+                           "cpr1_quotient_offset2_msb",
+                           "cpr1_quotient_offset3",
+                           "cpr1_quotient_offset4",
+                           "cpr1_init_voltage1",
+                           "cpr1_init_voltage2",
+                           "cpr1_init_voltage3",
+                           "cpr1_init_voltage4",
+                           "cpr1_ring_osc1",
+                           "cpr1_ring_osc2",
+                           "cpr1_ring_osc3",
+                           "cpr1_ring_osc4";
+    };
+...

-- 
2.47.3

