Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477224;
	b=jBPqmWcWD3OIB5I+UyaYLBsY702RrkDVM1QjGOvPBmJCctlMEXI7S3dyLsvdmrtejXQ+
	 FqjiLl5zbypIUnDPTeeeBCwbFSDKQWh5WpM2aOft3Sa9NwzBek56oM9aGp76R0LdWYdvD
	 hP7y9gismOegbz4oBEcKFTLfhaEWmD7eiqZ09B9UOCmiZlfRw1krjqNspGx14JPHsiZWp
	 SQfBoZ5E6VFCwUoaW7+GkUlkWAzeCUqycax2pfGsKb8DqP7I6+80oO45LVHDXqcZj/Ub7
	 OB1hsLzbJBV/8cfS5wAWX4Wsx0LfQuBP1ip1Ls3LI6A8tSUdWWe3SH+neZy5oZAt/6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477224;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
	b=BRlu2DWkU2kX7Biea+/bpqLisdzfXvcblqrfG7bA6ExegYSCZD0VqRou9qSK5QIJms1o
	 LAF04fz8+if9/1Jiwo8IEbBmm0luA/CuwBFJnO+Yj/b3Ptkfb3lUHwb1x1xE2dqn673J4
	 lXH55LSs5JYnmXufsyEfMNmNtAKVELSzsmT7STbnaItdipnqOBFh+wslyNLPwed/ZZcNk
	 I3epXSYLDaNFGQPpH61awBxZ2UgglmiJqX1U+q9+oaaqKRkouVATuSeOoOAD0p41OA1Ex
	 LTnJnkmsfuMfpBEcrP1xJasCECU+jXM6OIKDAKH9zKyGFtsEWS0bMGkMGJH0vVxJY9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tj+OiAFx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlRIFh7E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BD6606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29BD6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tj+OiAFx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BlRIFh7E
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNtwH33043786
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=; b=Tj+OiAFxPy1Q3g09
	MeViIK5vjNuojOqAEzlFOMSffnikpnlx+huS2e1GacILIyaHes3lbob+LwY2guJ6
	7DQ7wFhSXYEj8Fh2WG/MT4KrJH2xMQjOqtlGMioYtUhoB7jYzt7rwnfTLjM0v6uw
	UJHgrNnm9Ga+pBmaK6WjOoFcJvHuqoaPaBlm2vAP76HJUDFA4xtjENETexrpE4xj
	bnbwOU9BBqULnPslAlsm+AlRR7cVDkHSw25DpmltKo2hBy1YJnbP98xNj8Sw8C1C
	nTxtFDOHGul7ZROF1LABwwi7tr8mhSE4XjSDK1EiEVo0j1OgkYQ4+BSJwW3M35Yf
	QzfESg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h2xdq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:13:43 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f33438950so76052385a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477222; x=1798082022; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=BlRIFh7E5oZuvf1yekzt7/3sJnxBPZFdWxkuqQF5iEdNr34MG8kToJ+v2MsUSQ/iPt
         WoY967/BxxGrwuBdbnTLUg25jrhbgZPBBInc4xTCErLpb9tk9xaOe8Vuvjw+X5AEmEG3
         5lq4Pj6ScJ/poWiHwsVg7yyWYv63AwIgWcYAeR8J7CJ/IH/uau8fViYFCT/NYPgSPknn
         gshnFRLcrSevQUjCAY5aN7q6Tk1neb1CzxYC/bJvQZ5dcyaeheXcyb4vKv4hpqsaTm4l
         QDQ9r5ayb38VUoR059hSUCRHCox7r0cj1HzlF7ZuXTTKnQFxmvFPUxKhRqGJPW+up8pg
         Ejqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477222; x=1798082022;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lQeuanu/SX7/B4mtpWlDz2v1LVXKmIuNwTXYiH1rfkQ=;
        b=bq9rxewDwlOc34VivXedskPOoffrre1Mrjug9Emr9mCt4n3DwpbHa4nNeg9V1rZ5b0
         AjT3/HnBHFTSUtVEJxXs4hwbXLRxwCMTbBgS4uNVrveHiawh1qCzevyMPexixRMS03xN
         6r+ueJjCYhg5ckH5Xd/HxaDJBiID9p/TbwKlJzFKPFwdGf/kXOBVVM+Ypd0LYUEpLoUk
         oW2788BHPX/hDy24p62bUufpC3nnH2kCYbpr3e6a9TLkfs3ebJ6n4SX7lerkNowqRO02
         No2xG3VN+rRLMzPBMqsUJG1v8ihZdEhP9iWyelKYLkFg5TlNpBebzHrZdA4jvfK/pT92
         LL2A==
X-Gm-Message-State: AB4q+uHXOeTkZRkoKMG2f5BCvoTwzeha4+ue2LUxHN5zO/LUFv5xRCkz
	K/ppXoUPmRfwGE9ahkGRISpAjUJCsnlzwPgYN2Dc/2xSoYN0qtcWxZpt/WGNlkZ2umlVk739HQJ
	9e477JjNLDjttxQXY/g5DwT6Jx6R3crNCZBD1iUg3dEFjItFRK1O384n6IAdqThhetgCV
X-Gm-Gg: AZFdTZeKZVvgC6HwTAKwM94OpbtZvJtOyyg6N9tYDBkaI42qxwhaWdeiXSprXwHR0jy
	JtnWfLw8/l/igYgKPqcjSFsEolAHjk++LAsRG5kC0gt3kmCu2CXaq3wzBH163DMjdjQmrXt7Jv2
	HOUgFQYQY1IQyTlASlE5v45TS6243y++dXMsxcMwUFIFR/IXbZx4AnFXTkMEB60+fD0yZfah2Nm
	8sngvH1PIpcZ9DC3RS5CzqWCV0e25k3cNfpyOZXguLiWgVLcflPF8IzzZeQM4wFFxcU6SupccdN
	lfNOcEgCjF5o1Ufr6mjcZdarcw6IwAEuCk7lTvAwHjuPXyF8TUkOY6g0iAo6U4YBFjQS5OpA0WP
	g/elPgeUKVM8bXjbRNXVz5tpSSeFKO/e9/C+COU7Rt4gET7+bDidCmT5U2xKr0VPYw7eGo1a4wi
	KE8pV6sZp5XzMPrAnipw3Rdrbv6AWJTlC1kWPwcO9ox1BGCEhH1UgtRYGhHhqorI2W4OXcVaeM
X-Received: by 2002:a05:620a:29cf:b0:945:f099:8776 with SMTP id af79cd13be357-94f0e97915cmr76285085a.4.1797477222378;
        Wed, 16 Dec 2026 19:13:42 -0800 (PST)
X-Received: by 2002:a05:620a:29cf:b0:945:f099:8776 with SMTP id af79cd13be357-94f0e97915cmr76280985a.4.1797477221867;
        Wed, 16 Dec 2026 19:13:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dddbddfasm9815621fa.10.2026.12.16.19.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:13:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 05:13:27 +0200
Subject: [PATCH v2 2/6] interconnect: qcom: icc-rpm: depopulate SMD RPM
 child NoCs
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
Message-Id: <20261217-msm8998-icc-v2-2-b1179274bd6c@oss.qualcomm.com>
References: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
In-Reply-To: <20261217-msm8998-icc-v2-0-b1179274bd6c@oss.qualcomm.com>
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2196;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Xh72lNqYplYKcJYE7R0i/iKu7/QRhdm8ZKGDpnSua0Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI1NXqjfut0YgnATs2t56Y8en8H8NEqgL3TL5S
 gTKeFZHVuOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayNTVwAKCRCLPIo+Aiko
 1UwqB/97yMCEcL2FanVFPdeoNIA1T0TzMrTi697/oG4eNuZd9CePRkJBAO6rTyI843wWxCDAsmQ
 CuNbLVJq2uR2jruTIAmm1/MBQKRBNzcYA5rXENYMqXdxZUbZ0tx8k6Yso9CDcOhbWdVNAAeGfQK
 MENObn0qknmaEnSzFQIlfPPy54jkagwjRRdKVhToT7Xjk5seKhwV2TuR8d/oqLf4tLgyznV2Sqb
 2YPBp30EuYSuGgDyHH+seSXuHrEEsqmU/dBmMF+TwGKkV1SB1Yya80cValdz/LqQv5jq1DQTThy
 1l8MQ9KNs+cV3QudYrKzdNPpXf823N20HLCjy1Qta6uafoKv
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX3wvRKuIMR1xE
 6kmqStXfsjAA8h7SNuf38TR0Yx/YAeErWm3tB2GotYlTfJnwqb06+PvWYclnpXjtF2G5qhzxxgA
 VbjN7eplQ7tzFh55zrUArl9ZTgLYeJ5mlJ6uwL7FIx9kmRMomHgxEVHotnukAFNHPJTBtaA+Rze
 P8p5+uVuDoYRkuauFUIdfqC9J+jzo9LI8359bB1MaBLcEYbdDnt2oHatAIWs/qyjU3hHW1vud2F
 uV46hzvvl4sxZkkBjKr1wSG8C6wildPrWumLkhtLrZEI1r8hFslDKAJAvgwP2YSpWWKKcmb/kvQ
 L7lzXN1tGr7OQTE6BcABfJk1WAHEVZkXd3CXxED5/cr5C3XgLnM1eR7NRtLQRlo7by0jvuDbgXu
 0kLRTdSvxhOKDuYriPnbZdZIelI9x6NuaCZESBNB1QfJmmTeiLvLNELnwgKzeuuY9RmBlTqRBBN
 T6na9vto2YaLIDM41RA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX2n9+T3AYv772
 1BLwSmi1sQDzJ5eDa3blw/XDGN9TO2MPU3OPcu+FehQwFu5bc0c2SQ+mnYftKBr5ac4PvMml9Xw
 /U02REp47veorLvxBErAppPHVc+EYUU=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b235367 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=pGLkceISAAAA:8 a=e1y0tE9BwqTnTAXGza4A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: btx55zD6Foonl4LYqKRkwUNg54s2uP9g
X-Proofpoint-GUID: btx55zD6Foonl4LYqKRkwUNg54s2uP9g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170012

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

qnoc_probe() creates the child NoC devices (the QCM2290 and SM6115
virtual NoCs, the MSM8939 SNoC MM and the MSM8998 MMSS AHB NoC) with
of_platform_populate(), but nothing ever removes them. Unbinding the
parent NoC therefore leaves the children bound, although they live in
the parent's register space and use the parent's regmap, which devres
frees together with the parent. Binding the parent again does not
recreate them either, as their DT nodes are still marked as populated,
so they keep running with the state of the previous parent instance.

Depopulate them at the start of qnoc_remove(), so that they go away
before the provider they depend on, and on the probe error path, as a
failing of_platform_populate() leaves the children it already created.

Fixes: e39bf2972c6e ("interconnect: icc-rpm: Support child NoC device probe")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
[db: use of_platform_depopulate(), also on the probe error path]
Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/interconnect/qcom/icc-rpm.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/interconnect/qcom/icc-rpm.c b/drivers/interconnect/qcom/icc-rpm.c
index a533f0f15fbd..f2ed7b852289 100644
--- a/drivers/interconnect/qcom/icc-rpm.c
+++ b/drivers/interconnect/qcom/icc-rpm.c
@@ -677,12 +677,13 @@ int qnoc_probe(struct platform_device *pdev)
 	if (of_get_child_count(dev->of_node) > 0) {
 		ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
 		if (ret)
-			goto err_deregister_provider;
+			goto err_depopulate;
 	}
 
 	return 0;
 
-err_deregister_provider:
+err_depopulate:
+	of_platform_depopulate(dev);
 	icc_provider_deregister(provider);
 err_remove_nodes:
 	icc_nodes_remove(provider);
@@ -697,6 +698,7 @@ void qnoc_remove(struct platform_device *pdev)
 {
 	struct qcom_icc_provider *qp = platform_get_drvdata(pdev);
 
+	of_platform_depopulate(&pdev->dev);
 	icc_provider_deregister(&qp->provider);
 	icc_nodes_remove(&qp->provider);
 	clk_disable_unprepare(qp->bus_clk);

-- 
2.47.3

