Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360716;
	b=REV3OhB74GmETH88ehsncZYjWMtgiyrOWNyjTJpeMKoWxu5Xhqq/SwvFkIoHiFebDn99
	 /jYSm4KYErtCC7KE+oM+mN8orho+HhBLbi68pQzgkKzqVW0aLLcWswKROLBc9wdYlVuZ1
	 9BiRwx2w4gwrTmeaF5LfOJPqun+cf4U2zMXT2gViPHIFhqQX2TcI4BGXQNMcElOO49BmB
	 T0FAGJNWV1XfZrBhpURE/hGAbyiptihZWKxpn201+Tq1pN7uAfl3hq4xBpAq63W3bhnX1
	 RxIgLUFOQROfE/IXDxU3w0VUWeFK38S5xEnvKE9cvVy9d2da0lH6kpuNV3lbeMw8V4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=;
	b=3Yld4YQLtJO1zkXpJSBbmOGVXAKqNg1uCyE22oyTNxYB8hwNBPZAc8Q7vW+T1H/EvlmT
	 rgNa423fKdcrp1FKsycMn6r5QkfvnKfP/CUiytVtlo/DjkLdmpWpD+MKpR1py/WjDhDwa
	 KUUdgvATPTKArvnbXMeZsg430TQ/Wpcs4TPCno5nRt4PF2la1f/iAqIWA5xfrTZEUSknS
	 07IIC6IFEhetyC86+OKKc7Wl2ACkKgLlnZMEysOHedkUPx6qwSDO1Ew6RXPTkoPymZmxs
	 Z9zR8TDM43tBnY1PNx/14M/NoWU3/GWJmXQDoOHS5c4GTWZ5i3SW5rgIi6PA4t9vKiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mwoAo77G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgzbd2Z1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7751606A329
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7751606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mwoAo77G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgzbd2Z1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxdao3730662
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=; b=mwoAo77G24+Ll1Rr
	PxaLhg6k4H790zmv9z63Gzj0Q9oCPgMKgCr+aSyN9PIO6riKpj9j5qhgmAZ/0Dyq
	E5eGlv+y/NKMmLnMO+guUspK1szhfzILLDl76VA1fnAjv1jf+QeX44+9VyVPhF7c
	P0YetYLOwkQvwUb8ZncRpVEBYq196Z5HT936xXVFgmNgcPGzClbh7djadGIL0fed
	SZaaDOevg5bCTKC0sNdrWCGqlbKOklAQVhVXWCZXjpaJY/RTfKuDYf8n+hiUw9yh
	Te5mIgUkQeo0/k3Fat0XWx8oRYz+TTnJo8SBTD5wSA1bJtddxhBvFvYFO2/kBacc
	We33ww==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2xct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:51:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-53639e47be2so16411961cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360714; x=1797965514; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=;
        b=bgzbd2Z1RKB5JccDJrqux9QJzQw9mmPdrAClscvLgmVpB2Mxmx9+KFJFmSaRL/R2Dc
         Naj1ubrGJaN4XrRKmUKC4YrJTSFXSxGwnmC+fzyim0ELbzgLIfWmUrAp3trn0kjPnFv7
         d21mMuElJKkPLurnHBzi7g+U/Q9ZNN1w3eEdAqio0uLeDQY8XNlh0COWwKFgYt8cVu51
         0l3pYUmtUsySZMOlUsCtaWJ83mTpjuqepXdDWiq0Mz7RTqmMaRVUJXJurzXEwu8JelcM
         HvzYXVwVDDqKTDKr6GBGAngXHUJm/ORw2ssHDcoDHAlQHD93aD72zfF8jYukneCOm7IW
         TCNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360714; x=1797965514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=;
        b=tMw68XqZGlnqC4ctRALw41dfs8jcHo4D1aytedbB3SrQLFPbcs7JamKkCK9djveDuA
         WD9gmxwpvIrwyvENkSWIxUtFRs3rNX5WYd8WuJsZpgnZTt9s/2Gz76J5gypTjvfa/4p5
         HjW4gQdNj5Vx3XEXWmdMkX+4mp7OZDEh/GdXtIdlzFctziU87iKl192itWMr4CapkJK1
         mJ+RnVljhlHYTpTNUNOdcn+wHB8HgXWqUnng0oCdBKglprwqy46KhiC1jXjp+DgjZB1/
         oz3hXO2XlYkALLEqD9wMTB7i4iwRmBT06wiTwRMOJgDiS8l1/P5CF4RyRYk+Fvl3w1ff
         pccQ==
X-Forwarded-Encrypted: i=1; AL+hErGJns07D4MY/wYK3kAvpgYv0as/cv1EpalWG83VdkrrnKdVemiLBmqJyADdFtaxyE81PHRpAHeHbohFTePo@vger.kernel.org
X-Gm-Message-State: AB4q+uHelqGJb5vMGZt8O72+hFbC8SDl2aMobgwctmbkshAuMQ/ZhLse
	EKjDdisCF2olwGYxoMtLsHiN6FTldgyvbKWa/2uGOAhzKlqSTngidg7BBcKnRIjjAw+qBu8GLPY
	pq+OmywxsLiecq+bhoGKxsM2qvg2GAs2XCYE0L/QPRpCU/05wkiVZo58urjL6QTqwYK+7
X-Gm-Gg: AZFdTZek+MOYoVqHAO1DLmSB5L2DapFeIFotuVuTq/ExfUURBWAO5iXKENfMs7XS+cw
	DKHVO9kZ+OgoPLtWDRHTgmzCPL5PZv1mICBTWuH70HUsMqwlclCrXB7UOgRjh91UbdzEvdcEmMp
	R8FiFtT/Z1x1s5qTt7ZPuTUV5qvcmchjlDMQxIc1l+4zxckY2BHHNpywsMshaFXVZ2txfHSabgV
	2+ZyKProzAnxttpHDtCKZPzO353grgyMJaHkLYYvggEriif8834Mb2HvvwGUH/M+C71Z/VIZlcl
	iPsBn3aZD37vmNQ+o3r/3iS+sga34+BWzmJ0d3FHphyPaJzbgJjHRsYxFkn1IBmUOw6Xyzx+XLW
	IsETzT6Mji0tQB0JOAuujG02CukvGViOd4eGuupn3wzpjQEYxsgmfb58/kMNOReeCyU8ZYhCOE/
	7VmJ1deX/xedUkcrQ/QpDe8E41vUwgfOlYKTK1weJ1/2eUNdyFDr62XHxejkTG93BSDLIk173S
X-Received: by 2002:a05:622a:30c:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-5603da94f5amr6379571cf.4.1797360713933;
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
X-Received: by 2002:a05:622a:30c:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-5603da94f5amr6378951cf.4.1797360713264;
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:41 +0200
Subject: [PATCH v2 4/8] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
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
Message-Id: <20261215-msm8974-usb-hsic-v2-4-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3103;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=TwP9ecNru2zXPsHMK6o2mjAltAxVedPWG2VC0+hd1Jk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw9VP9cpKIJnACXP9gqEVfRkYteWo8kz3zzA
 6huSDwVNJ2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPQAKCRCLPIo+Aiko
 1ZzoB/9v5g5uZNYmbEF4QK120u/2CGY8VZcGR4KrMrZPdR6VzFczEg1Yk00FTsMBp6+nmgfiEl+
 w+7NgNBkmrkE4zZbxXthIrNIxA9GokplAxHlvh3TxOBqN1ugJ031YmYKNWNF9qPEpu8z3Kkqf77
 6aE2TwZSGG+/136Rm6iQUom4INYdUviTMMoFoUV/qxU2vLKP4uYBnvP/6/78CNzF5uPMXBsAtgm
 VSR6DzhTPzpDPjv0FMRRo19CB2cBwuPLm6X624lImeCin/g2G8TSzAciZCJw/UqMOC4kLaz+4x8
 7QQZrVujf2t+ch0jarFbVcCQSQQ7Vxf12awM0V9+vWbBRGA9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX/Fb00qtEwQby
 Cdu7urYZsNHRnyxiPWbQPCFs5gfFrLStHafzw2KvhgLkjilEHn/5CIteUDTrl8mfQ3pUyJ7JUif
 gUCR+g7Q7ebeOGGgasgPB2SwHdOWRUk=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b218c4b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=sLAUd6rJZ43N6hTgV8wA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 1V-1FD7QuEklV-H-FZ4qZdNHZNjmvBQx
X-Proofpoint-GUID: 1V-1FD7QuEklV-H-FZ4qZdNHZNjmvBQx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX/XgkArWQgep2
 I7qbOw3tRPEPE8/H2sjbXwlZUy2fjudvMR9yCIlHA+tjmgapYgnJAGyDP28Gfj7mv7pYC2sjuAm
 tOircJO1tJjteVy9/Yb+gag/vohpZw3Lt0jNWyDPOGlG61RLFUcVp/3l1IDWjOXT2sXisBwCV1W
 fjCq+uDsEt4aN9c4yfy/ppTz1RGwpYhh+ixNfJyrfN2lITG4Ua/T8UbBrhVPRKmRpyU1glqOnCV
 dPF1XkJoC++ZRngG5hR3fw7u5lv7tqte6LUlFTlAlOZT5773DCeB9rRNvvVBFUI+goeYLRLNu3W
 3KA1pM5yIC/GQsrbn44QdFj7PVwh5rNOjA/REngrrVOBKRMRscsi3Z4r4eBkNLchPbz9lbdV7kF
 bDpCdskLn1YymQXMyKOJ2kXg8ohE8XG0+ETw1pNvdbqXnCG8tEzvxRb0ByDwl+uzJgZX/SbeRAQ
 OK8T9uJZfWvdjQwTirA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

With the cal_sleep (32 kHz IO calibration sleep) clock running, the
HSIC PHY engages its sleep calibration: the strobe/data pad
calibration converges to different values than with the active
calibration alone, HSIC_CFG reports the sleep calibration state, and
the port no longer detects a device connect - an onboard HSIC hub
signalling its attach after reset is never seen (observed on the
APQ8074 Dragonboard against its USB4604 hub, by comparing the ULPI
register state against the vendor kernel, which never enables this
clock: with cal_sleep enabled ULPI HSIC_CFG reads 0xab and the pad
registers 0x0f/0x0d, without it 0xa9 and 0x10/0x10, matching the
working vendor configuration).

Stop requesting and enabling the cal_sleep clock.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
index 492559c5aa01..46f3a64f728b 100644
--- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
+++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
@@ -20,7 +20,6 @@ struct qcom_usb_hsic_phy {
 	struct pinctrl *pctl;
 	struct clk *phy_clk;
 	struct clk *cal_clk;
-	struct clk *cal_sleep_clk;
 };
 
 static int qcom_usb_hsic_phy_power_on(struct phy *phy)
@@ -38,9 +37,13 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	if (ret)
 		goto err_cal;
 
-	ret = clk_prepare_enable(uphy->cal_sleep_clk);
-	if (ret)
-		goto err_sleep;
+	/*
+	 * The sleep calibration clock must not run: with it enabled the PHY
+	 * engages sleep calibration (the strobe/data pad calibration
+	 * converges to different values and HSIC_CFG reports the sleep
+	 * calibration state), and the port does not detect a device connect.
+	 * The vendor driver never enables this clock.
+	 */
 
 	/* Set periodic calibration interval to ~2.048sec in HSIC_IO_CAL_REG */
 	ret = ulpi_write(ulpi, ULPI_HSIC_IO_CAL, 0xff);
@@ -76,8 +79,6 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 
 	return ret;
 err_ulpi:
-	clk_disable_unprepare(uphy->cal_sleep_clk);
-err_sleep:
 	clk_disable_unprepare(uphy->cal_clk);
 err_cal:
 	clk_disable_unprepare(uphy->phy_clk);
@@ -88,7 +89,6 @@ static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 {
 	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
 
-	clk_disable_unprepare(uphy->cal_sleep_clk);
 	clk_disable_unprepare(uphy->cal_clk);
 	clk_disable_unprepare(uphy->phy_clk);
 
@@ -125,10 +125,6 @@ static int qcom_usb_hsic_phy_probe(struct ulpi *ulpi)
 	if (IS_ERR(clk))
 		return PTR_ERR(clk);
 
-	uphy->cal_sleep_clk = clk = devm_clk_get(&ulpi->dev, "cal_sleep");
-	if (IS_ERR(clk))
-		return PTR_ERR(clk);
-
 	uphy->phy = devm_phy_create(&ulpi->dev, ulpi->dev.of_node,
 				    &qcom_usb_hsic_phy_ops);
 	if (IS_ERR(uphy->phy))

-- 
2.47.3

