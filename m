Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798730442;
	b=IGCEJ0Tor6HV/ZRbE9LcbrY4xp07+sfBnY6L9mDMgqz+WXTcxqbq2LzKNfrMqU7XDQE2
	 Y3UXw5jNJ9IUpYRkIytPpb/Tc8j3IfwUIlHWDG3nDxY8/ZBSYfKoJL7gzpdKavb9V9qVE
	 9qpeac+wgk34K/ga6M59CUuIiz1LlUxj1RGb+TMbjlXoJZD4HaCvbI1vNrb91Y46LeRIM
	 xChyqOOEFHsMl7T0+PHZF9WoPHJFmLgc1PIWvQwWRwaogVrHY6jcpVNZSOtzGGMe1QoZQ
	 2rN5fefB+jNcINsSMtwwpPira5OZ982Av63q80QrHoCoge+H5Fh8Z49CwTN1fGR/qZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798730442;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SDEQQQfmAsl0rGxOY66XNrJVlIcaopMDu7yscuhXUms=;
	b=z+3W9fluc6Sr/IW4u5jmyppX2nvif1anKvsmEYhaO/KHMJHMW8YVsESgLy4/6cCkKfTw
	 5UnVrkYS6FY6Tb9CPvYjXPULwFBy15vmjJ7xRVtDj81BBjWpm3vh3xy1SblTL3jLa4tvI
	 vg07YudFmQOhkwEpbS08A/zC6uaxU2FKjWoWFNpzcOJq//Q2OVH4oKLMRqswseus7sriL
	 F1hA1MRmw8tfCe9Ts0EJSO+yenDcJrxvOkKUo1+d4dSXbbiNcRVupar1OfvMKfTfShfx6
	 KAzCbH3ZRR7EX4U5rTEVu7+fRhassX/cSyhnkqj2au4wj4bG9JPHkh2fDXBMpQBTz3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DuXPipiR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYmNYlPU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3671606A68A
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3671606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DuXPipiR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AYmNYlPU
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCgfwV2174461
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SDEQQQfmAsl0rGxOY66XNrJVlIcaopMDu7yscuhXUms=; b=DuXPipiR5YK1sV4M
	FUfdA9EvH8bcTfu8X6I5WaMJjc7UIY5DuEhhBQMTiE4uOfo94Tg7POo9f+mvsw0P
	8SOxD+wU5djwmOO8N9fOnOUodoxi6qUUpAz0PH6MV6XfIcymiTRjdBVDRclbjaS0
	XckKp6b3SVJaYANj2S1gUHCFJEG+jETiii3aCwnP1Ypl5smgb1MiaRTjdV4mtt0g
	y/lHwH7o4KxavvjSCaR3kuF/sLg2dKtYYwkjV6lbfFHZp/F2O4GbkeAEuavlJCpS
	0HBa/ImK8hm+WQfC5lDuctPWV46TnXISSqLIAt8yrTzV2ZU37WzNrbAuDfgdMSkf
	Dkqq/w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfhuhr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 15:20:41 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9538d0fc59aso1604652885a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730440; x=1799335240; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDEQQQfmAsl0rGxOY66XNrJVlIcaopMDu7yscuhXUms=;
        b=AYmNYlPU5NpQt2mRZVSklpPjktf1SSNfjUKhg9dzlf87yjwzhyIMwmIh6QXgY6Preb
         SaPlXJEgbxn+vKBhelDQgYrj17sO1E4VSYkPoDJZTBydqG7ZIMYAyqwEHujsuvp2xIxH
         K/3gq8eeWGKPVC0WcBy+JUoHg9zvUGZDuntmU9tZQQxnr+dMuXsPh/npWardGw4s+nLj
         172aCcVkPPjXWtbVnsd7W5BpocR5inrgHUAcg08842J4yUZQei2DXwxvOdT03W4rQ0qI
         HFqvUiQQdD0ErLibHh/Y7LKvW9IoG4/IBsSBFM3et9BceeRYYV+dhRzuh3GYiXwI4Ezo
         rp0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730440; x=1799335240;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDEQQQfmAsl0rGxOY66XNrJVlIcaopMDu7yscuhXUms=;
        b=0BbpojEMypGKNE+DR0bjTLbz17lqbOKrH+mRWTU0e3jCQGiuhFmErAn+iUKn9uSzSp
         mGveo/wXG8kw/RGEUJfQf9euxFW8hDp4gsov+U9pw8dossBEBx7ULYIUxuebJnTl1klD
         GgOWewvL7mKUQtMUJnGNj1n7n+Z39DzIj00yDsjb0I2BWejtMd4S31whgbBYQeVDN/cE
         1xbB5R+L8t9ZzUoDPsOxK/4e7A26B8u5cB5BJG+VDqFFKImWuFelOrGVyF4Df9QOcraH
         pZQxxygztcvBJ0ytE+f7WDZiC3VV/thWLEhfgZsv6aWv4FUkQFCaB3V5g97Ygo4CcVI2
         yKow==
X-Forwarded-Encrypted: i=1; AL+hErFKA7Ndzb4597vn0p3ceBcIW9ZyGDADn6oD87r5vwdE5fn+MK9ieGcg9aPm6xHfsNPVZKJX8gg5L0NORqDt@vger.kernel.org
X-Gm-Message-State: AB4q+uFcavqhoiccge0HIs3c0gVp8rN1rASe/EWtkOyDm5N7RQTf8Sey
	nW8p4aMP/eAzkh5nHkAwvZ1ADkg0KUD70r8RViGwp3Qzkz3ZInTjTFGD+ZNzhTCoZqFOk5WgxJ8
	VN/UNbCGa9e0GRfhwtOHQjZkkeNQCwF+z3SHo5KPNOWCYAi66OYkwFrNb0TSdjQJadAgc
X-Gm-Gg: AZFdTZd6W0OnCgIshP1LQrAnrXDrTk/e87qt+jA/AblExGVTFbSfJtn08eD+ie/sZ1l
	Y1EdfKLRCAqEVyXQ3t/7KdgvQPkYL4bV9/Q5BS1B/GYBPLE0LHQS205cJgMY5hvLJmfMw3QJFPt
	dCBIhcseUJUpScV2I6aZkm8sn2/JdpZEw3AOtPpP0XsYHdk7mAsm63j1Gb2sKFl4cKTXyp6kJX7
	l+KqDvOi6LlkvOS3+/z44hUjDltATiNy2jqk3FkIIMSkm+GGW3AABCHLjkncZ6AyDi8IKySvKCf
	mE+XDfaqi0LChAN0mEk48RCyWV3KgghwaZgSjz7bpTl6Gwkmwf7i21o+uSH/s/evdLXHRVIvp6F
	H4eBrvmHipQxJt0G9LZ8LSTJEyEfe80iUL3ctwK1+CA63mZCBFAHEUXS6PuJisPG5lwetwMAFud
	gX3a3JgSS2cX5SEw0JLC2Cqctkhdm09E078+Q788TfG8Et2txxu6LK0jvzLmjWby+Hx8jJ0Rar
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr5369671885a.18.1798730439932;
        Thu, 31 Dec 2026 07:20:39 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr5369662685a.18.1798730439183;
        Thu, 31 Dec 2026 07:20:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:16 +0200
Subject: [PATCH v3 3/7] phy: qcom-usb-hsic: do not run the sleep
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
Message-Id: <20261231-msm8974-usb-hsic-v3-3-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3173;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/2SsIxhL+lKsb2y+Za8FdGjZkX8W0UDdgCVMzBvBKwE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK6ygJLVE+eOnODtoSMmuto+Ao5rnRdP58Eh
 giFZf0ga+iJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyugAKCRCLPIo+Aiko
 1XDBB/4tXMJ/h15f/qdbB7M3Qi1swCwIihUYJuinWkAVqFu+mbH+8aeIxWoMTPRZF2td9fiM5HD
 6W9yw9KFGYb2zvtJvpYAp2ZN2CSWxizUmefmGOOBMegK9herPe5r+jDtQ1PPC5cGCPsocJbA8Bv
 TioWxnW25Sg+CxmzIM/aPQqStUU+2ihZiYf8RiGR3XVHMI7RPx2MxGLk/xUpZtL0XQ5dQ8hWCjL
 jgCv0QRsOIJCPx+sTiUP8TYe31E+piQkpCkm0jyADJ91HjAncoS5Crv9g87NVJXlK1dxdlHqJFg
 9EgB0pEYvIVwKK7HkZYHCofC11lZKERiIg2lETow06Nq36Pn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: fgtq6jXc9QA9k8aHy6bK6LVsqgTnOZVV
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b3672c9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=sLAUd6rJZ43N6hTgV8wA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX98pE9wea/wma
 KVb2DkBk3xL7gPPf2bsx6xUJ4gP0gZVSz7Gv8wylW/sG8GxPRUrChS8vE9LyH8wIOcrZLZi+z4W
 M5+90z2+TdnoM+QieDPDeTS+clA68O8=
X-Proofpoint-ORIG-GUID: fgtq6jXc9QA9k8aHy6bK6LVsqgTnOZVV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MCBTYWx0ZWRfX9s5waf65BRK1
 SbfiXaCBszPSQadk8fJaKyh7UOYvbyjHRkKni/nBu3U5zt6nSmfWhDPWe22A59Znbfedbzz3mft
 rsbvDCpNaugjg6VCaHNyELqVXEglO1A7G7mtvPGh1SPBvaGmd55sMVyn6ATzpcWyXSVWalNEuk1
 Qm5MV8T7JWHH9QdHDAHGL7O/v4IQlyVWMMVHyk6e9czaitKiZ7QjVldIDjzftPWgkD8b0DYrEHW
 uiwdKM045pDs9KP8luLgpeXZB6hbkdejmbXHhnZVOjeJcpbXznE4hAcYePmm9q0BFbAFXYBtGui
 2TFJIK28Gj/P4vwiTI0zqEAUj8c8d0QoH9Wn0dh1tP6eRbJUH9v4T4PNLIFdQcsTzPIZ0902Pp5
 wFenEOItsh2v3qPVg7VqXv2MCCTXLjiHnkQkWwfLD+cJWaAOIgxNnOXp4//K2kwyWIpHovEXDbx
 KCde0cX+8WL91A/eU4A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310060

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

Fixes: 605b8652f7f0 ("phy: Add support for Qualcomm's USB HSIC phy")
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

