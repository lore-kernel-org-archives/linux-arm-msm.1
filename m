Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380797;
	b=tQZpZNyvrqcfYYaYuvgBPLR24rYPRC4UFyKo5ejgfX5DXYGE50SjWRxRNdKOnROrd3+W
	 eLPQXeiW0p1gN6Th5o7TUEJfkdczs5tkyc+9UV10AC7GD07BDVsRdgVX0slXm69oRiMyT
	 oNUd7d6Lq/dLXxLWyGeHEFVwWZPJ9i/qwOwjGvvdf/96DQ4vAsBSkRUgEZMO8HTDugdf1
	 SvJYEdQ15eruQmKM5DdCHJ9ULBRvFUh9yVA7Cf3MAuDB5WtnjSC8DzPu8W63EhyLLG3wL
	 Gq/Hj7jNmd0tFDA2PqowwFQrWy+pAwg4i9iEN2OWUy03BPiSraZe63uTnM03KEUBJhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380797;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
	b=TbfQYx1z1JTNqEc2CiU7TBTrB6YyHayX/nIWYGv+o76+uCtIy/yQwqf9zXSuJJO4L8QF
	 IYtqKN792PfXyg2i1cCAMAZnVu9z8XiKp4iqe0HV1RaB/9GIQXT42vnb3Sg1kpQ8YtatJ
	 cZI6CXsd0qPHYk7oQHF5piHXwTjiv71iBr57u1jdSkx5JRzjnN3d1twz9tEyLOFycAxlu
	 o0gw0EIEKIz896KolL5zKAF37J8BkI48+EdNrF40cMf1LYDaQYaOAKgoKDD2PhI3XM/b9
	 eg23WpX3XU+C+Jxt2W5a4yX/ZFhfeXzLC62MJHNm+QZRcULBDAwQxDF9jzBNY8NyQ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cEGO4ddu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkWbvH5e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 153BD606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 153BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cEGO4ddu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KkWbvH5e
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGru41462202
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=; b=cEGO4ddu/Ym8fyxB
	Lv1CFmkm3w67jwzdDbBSCF2plgYgIWHfTrLE94pfKiSU9mBvg24ACcV3RW+cw3ht
	YCVQ42r9AsM3RzipkULN7pR5wcdAAgv4vTBPZRjaq4YLn1BKCSXAiAcAYcrfNaRY
	PtbuvtLJUpDBki4oCZCfbLOxrj+OeazoUHrAJzAEMceNXAXz2VuBoIO9UHA57LHN
	vfv87gCRYKpzAR9KkY8Qkm+Zoulnxhv6j5PZthYSULt3ku2oB+ATmvnPIWwqfgUx
	fsnXOh/M2a7WbARtXrRBngi3CLPRCizrv/5+1U+d/iDji69t4LTu35Fv6fIq6QLX
	Y+0EWQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m49qqa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 00:26:36 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53639e47be2so21241111cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380795; x=1797985595; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=KkWbvH5e46c6mHkuZJn8czPM+uKTmalcyfBUyONLPXbtwwd0C8W8Qd5vl1v/Eo2cnx
         JTnLXS8V/MMH2/ClU2Ipbe9/hPmHLQylLS15J0wlYsB6+miaVPpCSkAXy8h0qycIXowU
         d325UPgCrXJYKIbH7IfgG8bRKEUO6SnHggeYdZ1PkfFO4rJmMfat20RlZruag9gnf9Yb
         mjSDr6s28egm9MCroLLomFRJEfnqs3oAYKLR/EW+NJLSJrlB1JDF2tifePMHw26/u0wt
         jjjzQeMxRTALSUn+YpCZIcUQoiM0ecenJKNTPTx87Fhfw4vum7FtBzSQa+vUu8mnb5bq
         +DAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380795; x=1797985595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=2tMd+0pcYtM9BWGBlh3bAxdTTrmIsjKos+1vnhv1cKIaFh/5gojcsfpXTRWcPb05Yv
         KB/sno+V2su6fHAFFh0rJQQqyn3BYAF86jm9KTfT/Sp+a5MzrNXoJN7Oojh3CHqjPrPv
         ykJYnEpqE9l2oT7Shq0M1UmLdusGCUqx0o8uF0ztyN67exq8bFBp06FtkHL21MUtfDx9
         WtQnu2gJlTcxwzJAYKbRge6VghUe/5MW3nYcxOAs13Mh4CJ4zcpOji1E+NcE0+vOg3bR
         GQJuhQ5iS5jMr/5krv/pWAP2QsnxQ7PMaU56FIKbGBdn+BS6s6gseqwb7ITdjuNw5adm
         HZTA==
X-Gm-Message-State: AB4q+uGt0ERCU8IJeDzdhNjIK3fkqyxjIj2bcFxDZK+9jmMjueBxElUe
	quOY659csXcb2JC6q2ASOXjNg5w6lB8/8fJ4qgqo4ECG8Piu0yHY0WlSdfK2PLzLh+sZt95Ft4J
	heBpHuocmcOktfXzh1TQF+qQNZKRsgGU3GGG6CIeXS2VarlYAsAsi9fb1ywKbLgx7yHGx
X-Gm-Gg: AZFdTZc1snyhsL34Kj8whxUdfwRsQC2O/M06Q2KxNCGow7Qn9/nkHvhfcAFi+goJtpR
	9oG2MtB9488sBpZhqnBPU4tNAVbptZpTnwwGyW4NN+nACqI4Xpnrf8eFdQNT6lxCV6knrZiyvtI
	Z/PoqJn65g21jUYzIL3RcPYS0070buwljrKyfgdB9O3ds9EewVEPKRuBAHJdQbkkJzNQ88pa4XI
	cAUztJ+86W4B3auS9nWlQ9OU4TEQ+AdU9NNr5y4edZ5J+Nh6n0WtZq6LE4JgzZmFTZ37d7dq6qu
	BJ2q8YZ8ZYjKfdpufZHzFPCTbFgN3N47/HuzCsu8g0qMDCxS3r6D9lBUWigi/g6Ls4GbQuouJjC
	nKhTW3kv3EnkhAWWUxVDCDg2kriKTWlUFJv7bSR9kxQuHEh3BOBcOU+ugGh/tVnOYlOpKIJSLE3
	AN6eAf04UzNgkZnXmDzMLa4SHSEqBLe7+lfpyalCz7kcWAmtfyUhwgrMHisVn7H4syiSeMf/nh
X-Received: by 2002:a05:622a:1913:b0:54b:a422:59b6 with SMTP id d75a77b69052e-5603fd0a8e5mr6616641cf.7.1797380795439;
        Tue, 15 Dec 2026 16:26:35 -0800 (PST)
X-Received: by 2002:a05:622a:1913:b0:54b:a422:59b6 with SMTP id d75a77b69052e-5603fd0a8e5mr6616381cf.7.1797380795035;
        Tue, 15 Dec 2026 16:26:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:13 +0200
Subject: [PATCH v3 06/18] phy: qcom-ipq806x-usb: power down the SS PHY on
 exit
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
Message-Id: <20261216-msm8974-usb3-v3-6-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1580;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qeLFgPEL/ptmbNm6lI5mYgvKYDo1jdMqKGE4RnwR9Iw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqoqiD8/xFYSKYvZdz2losiOdppcArs5Go+b
 CZZvbC4xUeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqAAKCRCLPIo+Aiko
 1awSCACljEryZOILUrwqDhktiN581PPCawT2X7V5Xp7S6dzIiCYa4Y73NgwO1s4g5nWHrBSFcUz
 aDP7jLathA79A2hGw1ATdkC/u74IG1wtw/aR9SqDzP3fvPK5E4t51llhL+rhlol2CiXNMln3fu3
 1zc/9wRrddLnsxvHuJMHK4vTUzwutmWpzc9FwZYMW8A8en6EwgyNKnIi63oGCXJ13pfIHxWue12
 Dk6cHb7O8Ck7OsWe2HDFscUkLYwGCP/fAyRCX/DazDSEBAkrD7QzPAaASqavI41KqomwfDZJ+pX
 kUeltlTT6HKkmn1H217Yw/+Z2K66y+7RUTDYfwyyJ+gD9Kit
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX5a37/xZqIacR
 qqGzkrRkWDQAq+uLxnHAXs2JXc07rGS4chc6x8Tx6D32ECr3e6iB61TSe7tkj6xrD9Whi4s8Ykk
 y10BhLTgWOE3XOZOz/yQgIBjigkCKv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX8qpIjdtNBGj/
 CYVvWxoU1Dn5kbTuDPP9mpzHdKb9s0YE14ICLEtk8U9qSjAQN3znr0HzO/m8SBrkYkz0sfpORiV
 bJYltwuQ9sqXmIAdpvK40lyNy7UFg+VYg7vLEBD7uV9coMwCU4a06zpYCO9akcMeEQ3y+z93NMH
 nvxm5qSvsibglAwoQNHkSzjdI1Y5pwj352PSaeHBuZFhB6f6qNHQl9upgI/wolpZ8drIGgIO7ar
 TCSE3ANmIRcPsmaKudiyEzrLpULmcQIorlVoXoDA2Vxdju0a+b9Q9pTj6S+oBTO3Ukz5eyHsk41
 3jeOI6Co/uGlT7iFcbNVHvzaZ2gnO53iq+NFtZulQxs9C84M9Mzbi4Rdl6l9/2CznzGBXKUoV99
 tv3cX5Ceht27qy32SgQvPkjpPOZlkMNuE6DgWQ0yrlsQ8wGQbzG7LvIyjs/bWxS22xKVSRRMHD6
 HLp8hFD5GD8Z4eH4olg==
X-Proofpoint-ORIG-GUID: AIE9JtNL4hBkqxCYPbvn31_aWUKIE3by
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21dabc cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=uRVicNtDF_YUCSExWqoA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: AIE9JtNL4hBkqxCYPbvn31_aWUKIE3by
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001

The SS PHY exit sequence is meant to put the PHY into retention by
setting TEST_POWERDOWN in SS_PHY_CTRL, but it clears the bit instead,
leaving the PHY powered.

Set the bit on exit, as intended, and clear it again on init, so that
the PHY comes out of retention when it is initialized again.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c41c53828f51..d708f06d3a10 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -316,6 +316,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
+	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
 	writel(data | SSUSB_CTRL_SS_PHY_RESET,
 	       phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	usleep_range(2000, 2200);
@@ -443,7 +444,8 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
 			       SSUSB_CTRL_REF_USE_PAD, 0x0);
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_TEST_POWERDOWN, 0x0);
+			       SSUSB_CTRL_TEST_POWERDOWN,
+			       SSUSB_CTRL_TEST_POWERDOWN);
 
 	clk_disable_unprepare(phy_dwc3->ref_clk);
 	clk_disable_unprepare(phy_dwc3->xo_clk);

-- 
2.47.3

