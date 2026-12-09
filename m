Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815728;
	b=qQSRGXmWHP+cpPdosh4wRFaN1xK3CS4J5deZg0K/ZgnSAXzn8uzBGbS3gWf1qe6kq+Lm
	 B6nX3NOGJFxIA0VqAM39LIWS7T7pwf+SXXhOh/Jdb8Q2vlhvUnfWz60vQvnWkfdGQBncs
	 viafTnMQRpeH6kn3PFvAoWUAqChfrHRej1taU7Feov+cgNGmLsIKzfq7HN9TijiBBSDWl
	 2yuVv5GNnkjhX7T1EAFguJWObQ0KxGegUK1IoxSnGuqV+hlmbdnf6ksHt0mZek3raIBFl
	 1d3DoUXZ3ZPXos8a91GFUabrYRdB86yoPtIiBus3x9dGg68MafRdWVOMzP4j8aCelog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815728;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=;
	b=VTbZMRO4IMNxN4+UzmiDPaJFHBmpLe62UshwM6StGkfX73x+TCO77vlxnIbDSkv0RC4a
	 rK9RpGh1PWWzETg8Ru0n1qcUZOoH+88YBYGy+L2nPtnE7yLlhqMHkWCw3qfQvk6M28d2I
	 ibMoef7SE6jWypFR5RVJAjSsa3VSTBVWyMgm4TbRpvGU+R0xTMlMaZCVAtRLoMBpfKEUt
	 TpUoUrbl8R25uvMWc4/OyytDQSw3wt6I9wGQr97fqO1XUMmQq+COIqaW+RNsqO+gXAARa
	 Iv2cS8dPQUFIHioijEMAXMrS6z+BSY0/dG3ySsc//mV3Yd5SWHlUUYHkL7VsCVpMcdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h1tE3Xtu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUHMpLuy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32564606A696
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32564606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h1tE3Xtu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUHMpLuy
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASGca1863747
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:28:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=; b=h1tE3XtuOdehxsV7
	GWmwgEn9nLNjt+iP5Bm2AgvVUHMN5/8W6Uzsnr1aPtDZ4fYt9ihU7ellAPZUeqBQ
	W8wq8XoMGZ1IbzobL1HOrQPvkl+hJWJBXBNwKizZAGzFLiQRXET13+lonm7+QfwG
	ODHmKslddplVY7Eza2IheI3eH+iRhc1gnyj+G7Dy/384MTVCfo8sBe9CNtS5vRU0
	7iomG83hliJe3c780LfygMz9Fe5ebcIClNz6IHgYulkmFnIxXvx4bfAfLFFVGaq/
	e+hP1nPivTa8+J0ShlFfLgt/9dKJA7GpsQT4wXaSLo6NUEbDGyXENF+J5ukEAI7P
	1CL8EA==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererb7ga-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:28:47 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4db3db8687fso926136b6e.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815727; x=1797420527; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=;
        b=ZUHMpLuy766uR0GHbmuqMW2ZsP+xsJBMLAABV4uXrcO9wk+bD6S4vo6AvFIGG8q0xt
         1bk8z1Gw1Oeskb1IRQ4chsdboQT2LUzgwOwd5C/uJLhOmuRSTpQ1OS8rVpSSpT/UcaKl
         CY/tad8TrSxWia7vF8I6IYxRRzGTtWISnJIvE32YU27CY3v/BlKgVIIEAk/ABXbLdOyp
         uWJRr09jUud8GGqAnNUVxb9m69tPIBNoHmj4KLeDOfT7Tg4MlsXvYJwiPiUH73Yr/t4X
         Gmd26v8PjGvAtElHl0ilDOm2tFLnjEmscpq8CDIcQ79hsLCf+FUIjF43GI2tNxXhhaej
         1rvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815727; x=1797420527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=;
        b=orTZSgaRi1/N4QDVNqVz+jKvf4vMES9KEnQ3kj6gACapzu5Cu4dOe5DJYi622Q2K/W
         swKapAB6rCJ7mAQfQUL0CADmQjhAAR96ge47o83k+f8MjPG9DOJFKgU25Vapdhb/UnGG
         nC7oS6PfhCddrDX2ahgszrGCDhsBoouOuhpWds67NAWn4OtJ29biaaLiSJbC2TeaYK3S
         R835lJzzQpP17MiNZ5itT6vL/MveikAY8LQPrEdvk9D2v8VNmN/x9dpzJvAljYxhq/Yc
         bPMprmYDNNlJLVg2jvwfnKysfeXLP4gpQXmKYRlvN70NcybRKnG7ZLXTjN72iGULfV7I
         4FXg==
X-Forwarded-Encrypted: i=1; AL+hErHVrYHl6IcLbX8P8VLmFBdSuXwgjzxGuUMNQt2hA84Ef4P2IzwHcEj/1LqSqjNUATN6+IgendgpBL7zXOwU@vger.kernel.org
X-Gm-Message-State: APuU4Z8k2Z12MhPXCullNEAK7/QlvDfZY1iaWzTZ0pIXrcmBjZE9jLV4
	6/cmfJSHgb/Q/mKaMKEDKnR6wW+HaZ4PJuHKt8mSt1UoMnZ0iaKV5TyeLngn7p+Dt75wOK1FwAq
	dHhDTebjbclr0qQnC7C8tFQyixCV2Pkphkwnv+xdjh+l70H9wxl10xRALw16rMgPuRC2i
X-Gm-Gg: AZFdTZfygNd6ZRUvbqEBMyPLJu/Mj9EjWgItVB9H4oU6sRTYiGu+Ri6oadHXNhXoIN5
	w9nTntVxtJljrqsAUppXTCekzBdknyBSZ+JTBtp+oEQdVZGOvuLVM97lG9ZZNzVlbed9QkbMp3Z
	8W/TvmCQeooPwELKAf2kBh4Auoe3C8+jWE4djPyL3iAk/s7OFWFyUuUQHwV+lHZHxvt7vzkBKS6
	n9snpx0hiLFvg+mSaKOdzP4ZUvzeJF+MtOPIeTmTkCXERA7wc0Be6i3hjNuLevpYxbOJ138rCXP
	GxeD/W/Tqdurvo3yAhTLxTgZdcf2oZ7yjp3soLk+N1wfqs2m4YK8OCnor4QrlrX2uppJDoCOVJQ
	8W3wuvUMj3SQA8gSc0M/AUtRJszMOAK92aBEecB7M5zbOb4Dbz1O1c0vogRUyZHtjlFpsfR4Xvc
	DIc4Ct4j0sl1nMLT3q0TiR
X-Received: by 2002:a05:6808:4f09:b0:574:524d:f242 with SMTP id 5614622812f47-57f93eb0600mr1548787b6e.26.1796815726926;
        Wed, 09 Dec 2026 03:28:46 -0800 (PST)
X-Received: by 2002:a05:6808:4f09:b0:574:524d:f242 with SMTP id 5614622812f47-57f93eb0600mr1548755b6e.26.1796815726324;
        Wed, 09 Dec 2026 03:28:46 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:46 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:35 -0800
Subject: [PATCH v3 2/5] phy: qcom: qmp-pcie: Add qref and refgen regulator
 vote for QCS8300 and SA8775p PHY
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
Message-Id: <20261209-8300_8775_refgen_1208-v3-2-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=3951;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=Q/ee8sqbswNbHuTDt2l0AlUcY+T3GuhnOs26W6J1Y5U=;
 b=/S7NhpAh9kKpKaYtMUf2Uo95KtemGSuIlL2o+CZoPyz+xSoyE/V/H6QXdjk5uTZbi961D3YJR
 AVfGaJUfl0nBgkTtqDb8T9YJm8fHtZT5A/QVGkNcufXjkjtuqRUAQtm
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXwajcOh/KoPFP
 zRk8UO/a9A6niyVuu3R6xuDNhHgGvEA7uroxOrGAl26lsSBGcU41CM7Akxrsi7UewFNllf6w3nP
 9hLSJvaAkL9oxWrTfwhEcDx6buj4UNTV7THN+9uillOIz+H35XESro3m19ILjVzCECYkyBvOMjg
 s5FpAMNGfQCCMLpv5V2mJcgT0bvFqrcL506HZdiYgrjv79qLMx8OqkDrUt9iWefhCItZx7KGU2f
 ouhz69tQlgHWicyjNoG7UYNSRISYw7E/pCoCCllUyJsFP5NidZQN1rTHqpX4h1F17ayjUSeJULu
 xYNazhfCDsx/XsELww+mQ6Ku1qzqkVU/tzxKWAtE8PjR291GnJ9zewt46jtqqGzJL7/KsRYeFCk
 WF/N2ZdjGSwkjFkUPH8zbQgtqaVd+KvzdC67ioFeAIlJL009C6hrcXVU9CwycDRQqDt5dJW/e8c
 24+H1A53czHlVA6juMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX4duJQsmznUY7
 JPteQ1IdICeug9SPLZIsEHE3sk3jLkaJFhnoAxCsQNfEUNapoLiOZgsZE0+OZPaX4gUEzEFnP8T
 zxaCfcZvvHmUeXfXNVVYNohZ6gePVAY=
X-Proofpoint-ORIG-GUID: BHsxTarTK_-0GwT6MbFp0BYR75Ppyhr1
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b193b6f cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YIk--k_AxM7rg4eFQkcA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-GUID: BHsxTarTK_-0GwT6MbFp0BYR75Ppyhr1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

Add the vdda-refgen0p9, vdda-refgen1p2 and refgen supplies to
sm8550_qmp_phy_vreg_l, and use this list for the QCS8300 and SA8775p
PCIe PHY configurations. SM8550 and SM8650 share the same list but do
not describe the new supplies in DT, where they resolve to dummy
regulators and keep working as before.

These supplies were missing from the original driver, which was found
to be the root cause of occasional system crashes observed on QCS8300
and SA8775p platforms. Without voting for these supplies, the PCIe PHY
lacks stable reference clock and voltage, so the PHY never becomes
ready and initialization times out:

  [    7.303119] qcom-qmp-pcie-phy 1c04000.phy: phy initialization timed-out
  [    7.309948] phy phy-1c04000.phy.0: phy poweron failed --> -110

Note that due to a hardware issue, QREF actually depends on refgen3
rather than refgen2 as documented; refgen3 is therefore voted manually
via the refgen supply as a workaround.

Fixes: a05b6d5135ec ("phy: qcom-qmp-pcie: add support for sa8775p")
Fixes: ebf198f17b5a ("phy: qcom-qmp-pcie: add dual lane PHY support for QCS8300")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
This patch depends on
[PATCH v3 3/6] phy: qcom: qmp-pcie: Add endpoint PHY configuration for QCS8300
https://lore.kernel.org/all/20261114-monaco_ep-v3-3-7fe227cdfac0@oss.qualcomm.com/
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
index b712164982c1..110ae782b249 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
@@ -4155,7 +4155,7 @@ static const char * const ipq9650_qmp_phy_vreg_l[] = {
 };
 
 static const char * const sm8550_qmp_phy_vreg_l[] = {
-	"vdda-phy", "vdda-pll", "vdda-qref",
+	"vdda-phy", "vdda-pll", "vdda-qref", "vdda-refgen0p9", "vdda-refgen1p2", "refgen",
 };
 
 /* list of resets */
@@ -4658,8 +4658,8 @@ static const struct qmp_phy_cfg qcs8300_qmp_gen4x2_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -4699,8 +4699,8 @@ static const struct qmp_phy_cfg qcs8300_qmp_gen4x4_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -5464,8 +5464,8 @@ static const struct qmp_phy_cfg sa8775p_qmp_gen4x2_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -5505,8 +5505,8 @@ static const struct qmp_phy_cfg sa8775p_qmp_gen4x4_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,

-- 
2.34.1

