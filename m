Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352244;
	b=j0WFO1APSSJoJdGsDFNnF6bWy3YIyc3vPwcKKmx/BKfUcyWIVyy9PXDtUY7myBjEq3bd
	 lllhYrCzuz0fm0+bH4Qdp3d443GUzBJz4wQfofumZRJQzP1iLnFaB/0uxQd2jCSe47KV3
	 gEVyUd3PIjvDI630BeCnoeIASOeDUYDhRnYyV1m8pT0lUHBwr2ngDf8MbqlHHinqO2b3V
	 sIKrDNnZEx9HyzNsFmK3zRGLCo3T0ws57rUd/TiEKRk2JBEI+HBoWpMx9GEDYnQDUXwZB
	 O2B+ix/94f8/2hBtveYAqsHB5mxUwYIy2emfGWDc+ffxH5re1J7A4yGPKAQygsdpwJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352244;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NET8z7Eijj3/3fm3rERq86HhcbY1Mh59H1h4p1bKj/c=;
	b=Vsix5cLRMLzOKZ98dq6xUQXxblSJ/UN3CEAwxSJ+HAf46nABz3A6fym8MqoGMTZkKcIo
	 NtFUVkQRuqpjFyfnejPSd5U2gwh7VREAFm8mN6SQA/Kk9bvYXDObcCnnooKE+iEsJ1euu
	 c9ElBts65Sk9Diw2Hc95u3XtNLrYrr087FdRObaq/1WtrUZ74U4H8hXle6xmHTDYIimM9
	 Qt+HMwBcc0cQIjMYzDUSAJSmjMlsbiNi6mEo4+sbLsRDOcWBdZdtMjNA2jCrm0GIZ3jbL
	 l/ssDkHDnzP62WygSrTQkSCeKf28XWKVwLg2sCghpsSMls6DBpQcKptJRL9dgYkGTRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z1f0obdU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3IqdTLx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86513606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86513606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z1f0obdU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3IqdTLx
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFF6Di0175496
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NET8z7Eijj3/3fm3rERq86HhcbY1Mh59H1h4p1bKj/c=; b=Z1f0obdUzs1lMiPK
	0pAfNjT3iGi/Ysm6C4iXxARhLk5Z8J2qRpUty866emzH3WCLnDHj0HwmhkkMEihD
	44BUdHWfDYqHhF3L08jby5RH2NmBXwvNGrW3r2u9DLjW+TRNKV5gJyvfHExJw0b8
	vplQGKJLo/u8c7JTWvl8h3c2c60aQf2D0y9ChtS4WVW+oaBO3vr4oosMqiGsChBg
	m1J9V7Rgt1iLOMRBM3Jcnud76k4gAgPaPRNBK9QgOfadJYVwWJMq9lSimr5gWZWQ
	pJ4xR5QuEC4XjhN6wesUKkLUd4gkWVF9NF/9R3QWdOLqrtIbXP0xdZeBXZrqf27H
	eFXzBQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8rctn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:30:42 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso108584137.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352242; x=1797957042; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NET8z7Eijj3/3fm3rERq86HhcbY1Mh59H1h4p1bKj/c=;
        b=N3IqdTLxYSD4uTh3U4c7F9O0LqiK4AjZsfmiQw0d5KfjSawgiKYPABtAiZi5o2Yx77
         +KHFqRSDBsL94G8HfMiaGk3pArGbuxB0AMtcIyccTqjM54Q1VKELnUupLKk0JJNDjrhJ
         U9vrHvdGy6J+cqZ7lTepMV5rqiv2IXiti2nmZRfN/2dtg8tniw13pSGLBWqNd7Vjdxmk
         7srnU0c/68Diqcev54Nr/vzdGoFm+R7+URULV7rZrI+uou6aqrziZmixymQQzgtfSfE3
         MhTcBUsHrmPSRDj08/fkeBKS3OfiEEYRZOLZ4KDr8JFjpLk5FQKy3A5fxobHzR3UrBYk
         87NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352242; x=1797957042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NET8z7Eijj3/3fm3rERq86HhcbY1Mh59H1h4p1bKj/c=;
        b=qLnb+Z5Yb8yqM7+UvpUj1jDAlPGRb/26Pqn2KIDlHv3jEzIoF6SPLoYzw+D04Zwncw
         n2+PQfMVXqI23DNpSXxolZ4jFzWm7WKLo3fpYbYMtKe86qWvJglV5VDHnoH+noWWqJWB
         xBas9hE5MngnDPV3Qb+JTmNC7dqrr6Sy7cDe4qgnZUxtrcwpTCRx/W6SY92UDdrvLTHw
         Q01mmp50KyCsjHcXBTWEfriKWWRelJp9xE2dJa6FWKv84FFksWH+QjzBWXkK6CvthvBG
         HELdFSw+3Ctx23EgK8tabYI9ANw0CmabKy59aIZjNYGLTuzCFcSk+FbPJWxQ5N6jYJeU
         F7Aw==
X-Gm-Message-State: AB4q+uFcgPJNNRHKBtHEAh+I8Fj5t0muuwEzNlVPSSCyuh0aJEskEg2i
	rSZeOPRtFk3HkQ9u78inUDHt8IZvcf0sqcMJ+TJW+wgHhWHe6itUoMESGS1QJ6DNl19p5Cewii4
	AXvEuunwEOmGg08J9yrGqI61GX1b8ZGwGRp/t8Uo4kysYG/bXAbWztDcg+u2XWdIIjFkn
X-Gm-Gg: AZFdTZcJRB4kwePyiiByYt5mp/q5xdusVgmkHHT7yL5j0bsauxrau03Ey+LNn1qohfi
	ptLRGRlUgeZwdZFlXd0MimouF+woZV62t/edVhz9JK4rJg7dM2se27yNOlpT2MJ3SOpWtjFbRRz
	e0Zf6Dsz18bEgV/CMg5tM1IVFAAz4k/25/Xm8UD5m61WoAYwWqYJ6lPFEv1rPHVRk7DA1/WPImF
	pvvlZGrbiz5Ar1kpBKQOkjIDKm9EslvSQ+EeA3nauFG4sU707AzuA57CxhxAEnSJxmzfmDcPWFo
	vYbtq+aLcf5Q0k4WxfrhmiDv0fPZ96q1W0Jd+gtf9UVZ0YWgZSlvKEjHQPmXb7+EO6sw3mUr7rK
	k0KFE0PEY1RzfbPPv7xK4UtbdF3cS6liFsZaAHsnRnli/M7tqHpq/sP6dxPC61n1llyQROXq7MT
	rr38ibUj1gzDf07UsFM1OlljhStTy7Y0DD4ZP2OmxRPZbx6vKwKDR+CLS8sKqw+s81D+f0Qs5Y
X-Received: by 2002:a05:6102:2d09:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbbf4f716bmr1116956137.28.1797352241457;
        Tue, 15 Dec 2026 08:30:41 -0800 (PST)
X-Received: by 2002:a05:6102:2d09:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbbf4f716bmr1116909137.28.1797352240877;
        Tue, 15 Dec 2026 08:30:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d326sm570370e87.58.2026.12.15.08.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:30:18 +0200
Subject: [PATCH v4 2/3] phy: qcom-qusb2: correct PHY description for
 IPQ6018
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
Message-Id: <20261215-fix-qusb2-v4-2-0cec74b14d48@oss.qualcomm.com>
References: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
In-Reply-To: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Baruch Siach <baruch@tkos.co.il>,
        Kathiravan T <quic_kathirav@quicinc.com>,
        Kishon Vijay Abraham I <kishon@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1930;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=fxJgykaXnnt69wro0SmDzmkOEumCo2OyUi9QiUvqy8w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWsp7bMBd4bm9z9TQjSD5lTMw009x7teiIYth
 odwt4FpLqmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFrKQAKCRCLPIo+Aiko
 1cpqCACFqrL7Rnddd6SCg8++JSUpqpbqMWh5OMEOuDqRnuWcwiNRVxXHsC8nCjesz8smNbvOIRI
 Cftr2sTRbEQdHHw6kdX9WY2a4lZlA9EwKGS+m/Fu37T1iJrKRDyicc/e9ii8QNqP5ffULkybPzc
 mUEO6cPS7zutVakhqd0BonfznwD3QkeNj4UJgQopEhtKVcDg4J04ib/RrptCJ9feU/LdxqM+nCB
 H+J461Pci6tOticcsiEmWpnUTEaify4WPQPvz4Hjq4OohFooRPRAH66yJV5DRRnzhxNXmpqxMDH
 HvIQPkuMA7wbSfUgormxGTKbMEERnOGqJR5xL4oMMXPhcsWa
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b216b32 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=rLpG3bFX5iBGt7CpEVUA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: _4DKrB_oEwFINUyPJB0VF9ad6O20OAqR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfXwRKfnXGXqW1y
 tkbzlVvRykziQk8uoJHrIcTKxAIg/HRc6sO7DSvlpnpUa85/Xqz7x4IXLBD6RvLinBzn+Az0Ozw
 7H5xc5x0EFvqlu2dxqotsNcnLVNc8ak=
X-Proofpoint-ORIG-GUID: _4DKrB_oEwFINUyPJB0VF9ad6O20OAqR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX7pE9TR4w+XUh
 zqUQ/FMYhu9A8jEwq4VRdDaQterardiKsNQB/dupDq5nL0hnqGMk+P+n+qgPQbEMs7zN/unuPuD
 1RCE/i81QW/hCkTDosUkC/LqAI3cjFAq+uhlaXJ7AiKk8o4fLT/oo465XDLQoyyFrnFmyQ3S18A
 z6jNNndI5feAj/PZS5gj/d7N/bNuVBEmLh39E250tqjTRu9C8Gyomo6eqyfrMLat1tO6osEW3eA
 fOsSfT449CN6J+brLJ7FwnBWAYlgLCt3rRyHEydspu1b9nVt99JpK07mGzCrNsuIdLRGgjcuZuW
 dUqZoSeTSKjppyt4fwb/mFsnwUqa6+PR1VtcgLpGn+CW/10hKTp1pYl+xfAjhOnM9rhAbvhAAfD
 lA3MxsorE+9r3cu3mkGaiiDkq8SJQmr9t5RZYfgpGwRSvtlDohQi0Mlfzdr+V7HqJ6AC+d5YS7c
 7OO1QPPi6hBYdx4MYQg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150065

Qualcomm IPQ6018 doesn't need to reach power collapse or retention of
the USB voltage rails, so autoresume is not used on that platform.
Instead of programming a fake register bit (BIT(0) of TEST1, while the
QUSB2 platforms on that platform should use BIT(3) of TEST_CTRL),
explicitly disable autoresume programming on these devices via the flag
in the platform data.

Fixes: 2cfbe6765b7a ("phy: qcom-qusb2: add QUSB2 support for IPQ6018")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qusb2.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qusb2.c b/drivers/phy/qualcomm/phy-qcom-qusb2.c
index 25bf41d3428f..23a8e64972e8 100644
--- a/drivers/phy/qualcomm/phy-qcom-qusb2.c
+++ b/drivers/phy/qualcomm/phy-qcom-qusb2.c
@@ -289,6 +289,7 @@ struct qusb2_phy_cfg {
 	unsigned int mask_core_ready;
 	unsigned int disable_ctrl;
 	unsigned int autoresume_en;
+	bool autoresume_disable;
 
 	/* true if PHY has PLL_TEST register to select clk_scheme */
 	bool has_pll_test;
@@ -336,6 +337,7 @@ static const struct qusb2_phy_cfg ipq6018_phy_cfg = {
 	.disable_ctrl   = POWER_DOWN,
 	.mask_core_ready = PLL_LOCKED,
 	/* autoresume not used */
+	.autoresume_disable = true,
 	.autoresume_en   = BIT(0),
 };
 
@@ -684,7 +686,7 @@ static int __maybe_unused qusb2_phy_runtime_suspend(struct device *dev)
 	}
 
 	/* enable phy auto-resume only if device is connected on bus */
-	if (qphy->mode != PHY_MODE_INVALID) {
+	if (qphy->mode != PHY_MODE_INVALID && !cfg->autoresume_disable) {
 		qusb2_setbits(qphy->base, cfg->regs[QUSB2PHY_PORT_TEST1],
 			      cfg->autoresume_en);
 		/* Autoresume bit has to be toggled in order to enable it */

-- 
2.47.3

