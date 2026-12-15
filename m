Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348489;
	b=llUoD3sh2wv6KxfrCSLnF8gEW3KmSDfoFngiOwgW14gB2dsm9cq5AJLZRkg9H94NtjxL
	 m1IchsDMgu4c8xfKyDKwa/WfIoq9gmxDw/2Yut6oLs3yQKgKX4PekXWl+KBvslBS/wn7O
	 gt6hjeTK7NOVI359xthNsAuWA9CKCbPIBHGxrOXR4rzY5vj78cHeB9TyIBTskRMpJVlfR
	 9OsuQM2JFkfJDUQAUok2V0rZrx3VgmgiW/HjpXhKBKxA6HE3cGSJsUUz4rn0iX6B7wwuV
	 6B8NP7YT6Nd5SvnidzBSoosAOYdeyXusgLtDASwCLe+GsM8RW5rcYEtiEhyao5mCv/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sf4lVg7QS90U4tbIH/fupu7nf1ayQj/brH80jWKLbws=;
	b=eU5zNkHBllpHDO08ZbI9xnx93swG/R62PYTJ5flyZakAXakrNhnlT3epu5CxhHd4whPt
	 80P3sUgjRrJllNGgxzRlVmIxRIzcm0cj+9vQ+l1iSqRFqG2UeMsXAlq8irrEGzciRyfki
	 L/l2aj7HoiHKaHXvJA0WpiUTBk7VJF/v/M5c1ycHuRQU8O6z0pnv7jPZu/uYRZrEFGo3K
	 0esUbPyjO1i+IcXQZZHgpVFhqukUpW2Bs876X8CspIyVrVVSGjpSTOMmyT1nMV3xUlqW/
	 u1TpcpogHRz3QCwv8oaZf/o/Bu1L5fi2G9K4SZzhgjXHTQJagu7PVSXcaZcO4idWnyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l+fR+jzg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZPbL/eOG";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4348606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4348606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l+fR+jzg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPbL/eOG
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFF6DW2175525
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:28:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sf4lVg7QS90U4tbIH/fupu7nf1ayQj/brH80jWKLbws=; b=l+fR+jzgmz9KawOP
	gdP005tmUTrcPPyaXJJ9JwngB4OHfMF1wGC1QVxzat06Ptmep4uzyZunr7Ct+A1H
	vg96YAOJZ1lG5pgp/HiWmxtzpfdYu8GN852yb2v1EnPNQoRl0KnAkjqFM1DOFIFX
	uOJBWJxq/q3aWF/pz2dToLUaPy8cw3Qjjv6ogHJyR7alrcSwU0q3lEUlCcM4q1Qk
	aqj+NRdRL0TCaxG4Smk0MnMX7HQHZTUDUtwQkiM9e00TsUTCHCqaCHcDJJD744n2
	Fp1VCsbFjsKMXkp2r+XPfQsBjCrr2oOXas3M80KBZmpBpIhib1PJ/+ADw6wP+C8t
	i8c2BQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8r35u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:28:07 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a103a1c95eso39913241.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:28:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348487; x=1797953287; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sf4lVg7QS90U4tbIH/fupu7nf1ayQj/brH80jWKLbws=;
        b=ZPbL/eOGx8CSwcvtA7dplVnPiwR83TLkaVE6xCgqBWbwR/zYOsmjtBRkjOmUCquq+l
         +TAfDNAO8X2gblWlz081z+RK4G4jgIKiJk9KSc54cJpdAWqC4UC0E5Qxmc8r6J3HOLue
         wwVveEor0pvM5Yu+nHJpv5lUkvZgDQ2xcIlHARIbUX/ADg/I6AETQErMV5QzKntfxx1h
         bsDVPNzyzcIWUGvT6B17AlLy2As5UJ0pGeO4BGPiGQhxIvk9favXSNgy16i0wBddfzOJ
         wB2RkjCP1GQt1RDXotRyncbLiGB5RbLOUDOWOQPwEbbWAL/nmABflYspLsfJNaJQdvzq
         fumA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348487; x=1797953287;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sf4lVg7QS90U4tbIH/fupu7nf1ayQj/brH80jWKLbws=;
        b=Kws2QuSCi+0xg64Jc+px0BhkUKYCocXkMcw6gZnXoVDJGh7xeYYhJnEAO2l8G0w+a3
         PYzppNd3AzQkGe+LZQrlJpN3/a7l6EUnfSvTwhruz1fmotBZ4Drf0aG3CzbrXMmsff/k
         FUoUmMdB3PM4JIVq7uCBNinSiGdPyUEXKOw46urSN9JE5Jrqtyix0+9cNJcDtxjt9xyC
         iWXBLXBOjFUcUKRaBHMeR0f0QE6L5BYjZrWQJaxE3gHr4kCx56bD1oK/cffRIPmPYQ5m
         87vEjOrYrvncuRUiTxYRhnu7imSqxr1u2qo7aBheJVwSnwhVhWElZj0fCAX9qNqJNuYw
         8UxQ==
X-Gm-Message-State: AB4q+uEC6QIEyq65qVMehQ8hWpUHEzua/hGwbjy7op23SA4OcATc9OzN
	D0FjEDfx0YPJUT8XFvanq/3xtCuqx+GQ00/gPb461Zk9+iIWmYhQWSyfR+mizqekT+zCtpOl7No
	UQUGTLpfHTg/ukWJkFDG+65VC2HDZMu2ntGCoxtWDJWNEAQlPZyG0xFBNWEAhlN08oA25
X-Gm-Gg: AZFdTZda++9upDjRL/8/dFeFEGfE18+3OKSTKv7jd2TsXq3TtapfnrOk8Enz6lagVc2
	iroI4tr7NHpROHIekg9a5bUoU0u+Qyyd4tAgXTyz1aF0U/QYngzudfaaMPKdTX7fHGRKcbwRj+Q
	gL1eAl7mR8qxzIrbs47uny9T55EB43fCMucg33liOKsmEXUxWe5TZ00vZY4DXpPp2H6K2zMnyKQ
	34DpNDyUxfHW25ZnT+ZqtSYGVUswLd3TdWwS5zxZJ7pQAeGU3+rO8QpvldxamfkwUcA9D26T2eE
	vJyseCoyeKOOXJdAH1f07CGFP+8tIXFCahL2esz2PLbV24tlJ57qQgBb5TUQAxdsRj+g7xX5NFD
	E9egjZ9mfHMtU7/Is++YcedTH0H3J5nSG0oFKDzVeYYyjKMpFM21DNRB2QFf3lKJD9KRp/s4Xkz
	oh3TVf4DfCXJSzWzv3xWW0QjBmGh3Y7OhZiyM1DxO6jIzkDotZXBHTN2UzxTnUVRUQcorVvYFk
X-Received: by 2002:a05:6102:5490:b0:7db:28b6:e59d with SMTP id ada2fe7eead31-7db8df40845mr3773178137.18.1797348487260;
        Tue, 15 Dec 2026 07:28:07 -0800 (PST)
X-Received: by 2002:a05:6102:5490:b0:7db:28b6:e59d with SMTP id ada2fe7eead31-7db8df40845mr3773164137.18.1797348486627;
        Tue, 15 Dec 2026 07:28:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm540778e87.38.2026.12.15.07.28.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:28:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:27:57 +0200
Subject: [PATCH 2/2] soc: qcom: pmic_glink_altmode: set mux_ctrl for
 SC8180X notifications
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
Message-Id: <20261215-sc8180-pmic-glink-v1-2-09b35217f99d@oss.qualcomm.com>
References: <20261215-sc8180-pmic-glink-v1-0-09b35217f99d@oss.qualcomm.com>
In-Reply-To: <20261215-sc8180-pmic-glink-v1-0-09b35217f99d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jack Pham <jack.pham@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1896;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HohEBE1Al6oY2gMWec6IyEJ9mvMXODgzvR60fsNoY1o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIVyB6x/vP64BWFmHmw10K8Ma2ZmidOvmQM50r
 O+o05CVFmyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFcgQAKCRCLPIo+Aiko
 1eqXB/9sbS131ZcFuedW/vg39gDmPkfS6k6DA4vwx7HGt3qWX9vU12vHIUCYVPCmTojBSeOuqIz
 2oRXGcNJ/cDnUUdKTHrMrf891CTuwJFHccfTv/E7UoAdEHzY42biG/Uhhl+HEyPQVmL8EPcjOJd
 l5yfQH/EMRS/j7a6xFMrSrR2c15hiVs65Ms3ZH5MP1HuUz2cV/Fj92KuAUq9oq83+Z2hc9d336K
 ImmBCsyupGiXxtvvEECGv/yKyeoPvgmziUUUysTXnLIN8Zh2mAL/Gal39yt4ZWKC4hejQdvRNgP
 sXzn7LgdhlaTQMPX46r3uyBbXUbS2Y268oT4QeecgnhH8iw1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b215c87 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=xgxDKQhXRUNkOUo2SRQA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: RL_lzBn8GaSdw48C84x5nmnCVZWwsbuf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX5NYTG5oBq86w
 3gKJDwip3Q79o16Sv124wiEeR4ciyFZTCVvSil9kS+j0XJwpq2xLsUYIebpPY1KgujU5/Q8kI7O
 G42xhKhIzU1ueuQNGea87txlnms1O84=
X-Proofpoint-ORIG-GUID: RL_lzBn8GaSdw48C84x5nmnCVZWwsbuf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX6WuigyApZKC5
 56fQj+w10J+leRA7OrIPp97zneZB/E5hxvIsb02kQWBPFmJ7LnWI4rKS98pVEyW+huT7yQfRocF
 OiGmAVhnrkPOP9MrId2izQ4c5VEYTMowLORp0siXnooKgTF5Z5kmx0BJfu2UP4WAyKv6mCJEI4n
 56i63C90CyOnY9qZN9CCMLaTmXb2krHZUKheBiiBcb7dQWQ7NeTCepJz7c4JlsWt/B62YEpk9qs
 hVeQPXgW+N/4kntsPJco0jSC/PKEuRmSWOA9G59crIccsY/18JmqZRi+S/tlx06qUZWHN5PWS7l
 U1Jb1f/H80od5Sg45oKp/ZBkmlnzQqMeC2R3obW9nrZc999odAFhmD/bACiN5pMq/txjVcG+B/X
 VbNpcN7LG/j/NSBTgaZjRiQZwkvmWYBKJLgBoUPrSx2dfqhx+3lx10jrpCDrEdInt4FN/u/Hf3I
 3jbOcKtviak4Qc1YUAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150061

Since the altmode worker started to dispatch on mux_ctrl, every SC8180X
notification ends up in the safe mode: the SC8180X handler never sets
mux_ctrl, leaving it at MUX_CTRL_STATE_NO_CONN. USB3 doesn't work and
DisplayPort only gets the HPD notification.

The mux byte of the SC8180X notification uses the same values as
mux_ctrl, so store it. Also handle USB3+DP (mux 3) as DisplayPort,
the firmware reports it for 2-lane pin assignments.

Fixes: 0539c5a6fdef ("soc: qcom: pmic_glink_altmode: Consume TBT3/USB4 mode notifications")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/pmic_glink_altmode.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/pmic_glink_altmode.c b/drivers/soc/qcom/pmic_glink_altmode.c
index f4098b986c1a..b62583d5f7d5 100644
--- a/drivers/soc/qcom/pmic_glink_altmode.c
+++ b/drivers/soc/qcom/pmic_glink_altmode.c
@@ -444,7 +444,10 @@ static void pmic_glink_altmode_sc8180xp_notify(struct pmic_glink_altmode *altmod
 	hpd_state = FIELD_GET(SC8180X_HPD_STATE_MASK, notification);
 	hpd_irq = FIELD_GET(SC8180X_HPD_IRQ_MASK, notification);
 
-	svid = mux == 2 ? USB_TYPEC_DP_SID : 0;
+	if (mux == MUX_CTRL_STATE_DP4LN || mux == MUX_CTRL_STATE_USB3_DP)
+		svid = USB_TYPEC_DP_SID;
+	else
+		svid = 0;
 
 	if (port >= ARRAY_SIZE(altmode->ports) || !altmode->ports[port].altmode) {
 		dev_dbg(altmode->dev, "notification on undefined port %d\n", port);
@@ -453,6 +456,7 @@ static void pmic_glink_altmode_sc8180xp_notify(struct pmic_glink_altmode *altmod
 
 	alt_port = &altmode->ports[port];
 	alt_port->orientation = pmic_glink_altmode_orientation(orientation);
+	alt_port->mux_ctrl = mux;
 	alt_port->svid = svid;
 	alt_port->mode = mode;
 	alt_port->hpd_state = hpd_state;

-- 
2.47.3

