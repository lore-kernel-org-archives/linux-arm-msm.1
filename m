Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354900;
	b=TuEL5Dy6JgNF62fixOw15UANigJpthI3dzVyDc7OxfbfcWiF1BYxl24WPcA+uepmYmOA
	 OUcODczoraFTiVtyCCnY2ym4FEGF5uV6S4KWq7ejc6njJ8ASQxtT4ePE86schWy1LnPg2
	 C0LSuoOR30jZpAiGPpX6c6xxt7lFlvcZR3ccGLHF/3IiXjdukcWvpV7c/rL6NAbO449WE
	 MW/d5+oWBqMmXdi4Z77rEgwTXyHRs9m6opvmAnP/b4TWUiZuwb5nhOm+RJTsy5PSGuxsj
	 PtvNKrF58PKqtXd+H1tz2TmCPjmQ0FTcIVUSpfdKeBtP9km48+7kpoH5qfskT6uMZfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
	b=ci9uYrnus2/ekGELWwgQnEbvB215dNaecYjM98HPP54DNTk4DSoDP8Vl//pW0nQ8+AY/
	 1xRA2VyXLW3rZuPmxL6MUqk/RhlPPMFWtUOqzUWbDc0LOliAD8UzNhs3lvIHndrN3VKm6
	 v71Vzqz1AGhBmhTz+//jmr40vfI7qThgQTLbz5E4tUvnleneQUDa82XchCWA4Y2oZrfQf
	 5eQe88ajvdemv/ZF0+0LGyuVjNtQnKrSZF45R/x4uXdFp8LvZdMA9i19/+uKqg+lmh23l
	 IWmEuF42LJcaPHslL2rTm292qD9xHWa/5Qa6BMqcVTW3N0XQ2kMUCddgr+uQccvl52g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eIws0ogY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ml/E3LeD";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC650606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC650606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eIws0ogY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ml/E3LeD
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwleJ1802210
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=; b=eIws0ogYb+EOs5ds
	W9L1BZBOsc5PiZmmEo0K7ykLSHj49eUXBqkoks9cUnUkC83759ROdDaDBX7WVqDG
	r+u8f5oYgWd2DrrQKX+z1ZVghFqqKLs/Vg0Wks/FRSOgvk6e1tGQke1TX3kmQAGQ
	VtNs5MZ/NVLjkimzkygb4AHskBWNTccG/RQktjIxunj08pwe9MNSrtc/yNez/gkS
	LjHL9hQ10Ll5NLJh/NbT6kUqttvGgtnZgMSjDKOhHN66kEBT9PwHGpEDxK1vmnYF
	Tr0MJ68nHCrd4ch/z+ZOKN+mFmjrIAC66h7xD31uwkoQu497WZCejD+jjPOcVJn3
	HMElZg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40mv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:58 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso123629137.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354898; x=1797959698; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=Ml/E3LeDfeYPlwN9AQiyOLl59CsoRxZCFpsBNL/CXW7LWpDUL98ieKnt9ZLbAquyzd
         c/DQrTw6Yc9t6FOZlyJCY/oYVsAK4dkAqmlwYJFUEIVKRajdv2caKgiMf1Hu+xHJhN8a
         1V/ZFOqjrLN1vlho63X110UUFdd66yvprBbyXY2yeWcibhzA+Z4G0MnxcAdZtbOf3alR
         BeToG6sKUbNgRbXr4x+xR5CczEF49h5LxqmFo13R2+s17l7BCCM8XxA0lOKOZVeod4aw
         6w+rwf8d2VBuF76g/kWXpf0uCIPoCNWUiQC3ukbOPcm7wzaKiJrpRMRdYSkczzv4Ng2G
         J7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354898; x=1797959698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=lPE7HTQVm47D8R/mtYbUu1fa2iUvz1gQapzyOVAsX/WzKxCaiQyI4gcFLNPQ5nNxl+
         JTpYNC91RazgmboyfQILmXhW3c7qsDF4Y8pS9NIQhZAvCcLp4wYtMIjS2dchQ3gkqTjh
         MU/MXKLhi1gZf9NESa61uFtuA/Gkp4Vi1XU2Ie7Bt0xipOxf0YIWwe+/CqSF/JnSsHV4
         6HEenbh2Ph3qWlbfydehxW3qQLeU7nkuz6gui5GWGYMvo/8WAdjV34wU5TG44No22eqE
         qLV4qaeIUNsE+M2iAzVSzgHokGUT9NNuFp3cbqjm7JAeGJpFYoxtZhAKuI3T/wQHfFl+
         ga2g==
X-Gm-Message-State: AB4q+uEOxBVuZiotm/wp4ZcUW1C/EAn2KFjb+qagcWRaagnrPSTBCfLu
	t9sfOTWdMR6wuVPB6C2xfPnqjY+OaiSD/lXZ2xxJdkfPVF/IbAJVe1YOSiAH5s/cGNdrDbQTaA/
	vg4oH2fI25AQpCkQcORCj/IBr/5Y03GYgzioyTjgFxBz2PSA6W+eVt+447IRfSg1Cw77Y
X-Gm-Gg: AZFdTZdwkKVUxV2gEY31QACoHQn6psLl3WOihuo1G1ut6zkIa+6Ge6eCp+rv88lzCxp
	y///H4DJiaa4n4QtKN8wO6BDXIMf6Yf84+C5HI+TfG9xJSirrt/0yP2aTh+T6b29UJFF4zcLiP6
	/SrpzoYFg/e/15pVhUcMEzeYyiO15o06WPkCNNzss5pn3TlXLbDQf+59i97LkA1vl3xeKf87NrT
	scJqzS5pWfQymo0NQMg1EaIlhMjGcaxhxsmjcpMv2in+TNAcNBMbRBNXbXAk5f3PZNTDIcN1mrs
	TvzsWNfPIIUyZxjDEYZAP75CSJbJKoU2AYN0HKHHLn6ovIyK5xqp4LxgTJ3yRRXFxlm+gvZ9bEc
	k69lGe6amvYHoxIbYIEJoJPBUF9s9KQuehoGyGnRaYmtbzSJdiz+mPSdV/uQOT46J+nbuCxBgoq
	4mrWD0p+0Eom54PVeIcTFqNUTQr5TggRFqSTMXk3iKQ0+4lmxwjDAYAtZ4rK+P/Pbjnwv4tU/q
X-Received: by 2002:a05:6102:5123:b0:7d6:864a:5523 with SMTP id ada2fe7eead31-7dbd046341fmr5134137.27.1797354897882;
        Tue, 15 Dec 2026 09:14:57 -0800 (PST)
X-Received: by 2002:a05:6102:5123:b0:7d6:864a:5523 with SMTP id ada2fe7eead31-7dbd046341fmr5121137.27.1797354897416;
        Tue, 15 Dec 2026 09:14:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:41 +0200
Subject: [PATCH v2 03/14] phy: qcom-ipq806x-usb: fix the SS PHY
 TEST_POWERDOWN bit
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
Message-Id: <20261215-msm8974-usb3-v2-3-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dtQT7W6sXZEnLa011dBIa0Hd6meN2+dKj78WXfvw5GU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWDfZ15F3NCACNyBJGBBI+klcC9YNaDeuWrX
 QLN8YAmMUWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1gwAKCRCLPIo+Aiko
 1fntCACXxaeylkCJGsBrO0UurMvyvEedSeZCEMFKW2rDN+ddCvl0XWpMORrDjONNotj1K1aLQ2o
 sxZnd4lFelMxg9Xgv/0GpnRQNLeUkj8c79oR3SDH+WxIe3uxH1GO8PQF8f4sq8fWrV63CDLKgLU
 2zOAxtoXx6seMslEQCWidLi0vJkC9b17rJgunzFBAwO6FJTtEtqw97PVV/PbbHo6WzIpRcqQt32
 AdNwoo8zMzYXLR3QZJ4Cgwc3VMVJSYdPun7IK6jBIBC642WO2ykBvKFMpQKeStBJZo883AEHKqk
 wA/h68FAuXwZKk0eKUjS/dM2IRuRY1gU5vmckoP/yfXbUbr0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b217593 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=dvWP00IZLZjrm0WsKW4A:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: ip2sXUrVWPSooqbWwkkuqSpnbYFkIt8E
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX6ZBpHzVRyOnq
 RTD+oWQ02D4NoHO0Yv6tdXTkoXq5F1eRQUxR44+/iK3Xw6hXTs91JaIzqLucKdHxn8nu2FSyian
 DcJnsQgFgf180Gczxh9zsxdgZKkvKt/xlf30FM+n/EOUOz2qvxp9JReAHW285LnGIiqdlBQQDyg
 4FBgTrOGtnBgcEeVScKE4blNsrORz+wizZu6VhnNRqIDslTA/SEKT3Kiyc4WX2I3TqOXtWKnVCE
 KWALxvopGQ33C7XhXtVqK33zzc70K7lHXCWpGozjqmmNaCUdOwdqDy1vr0zLZ7mtddKm+3nxIJV
 7qLuuijVz11eeudEfJ6QLBtB0iCvIyRgWDvIINN/ZI3O1gNLShEmzSwfYseuDKlFnRyzDj6+wwS
 Wqxo5KvI5VE4yigyWXoXknXpHm/imxz00xLLWvETrSlhCTx2HcgYwM1QkuDgzt0a83PYxenQ7sr
 PMW3BH1z2kSPbWW+I3w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX4igr9essFO2t
 7RPSGBCWkyOcGJuFUqXOg2zrcFKW1uxWZ2TGeNYIIGNTE3II9O41Ir47JfwHNU/NOxmzwiHC/n2
 pbmPHwrHeLGu5TO7oKVFPcyQkFmXXCw=
X-Proofpoint-ORIG-GUID: ip2sXUrVWPSooqbWwkkuqSpnbYFkIt8E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068

The SS PHY exit sequence tries to put the PHY into retention via the
TEST_POWERDOWN bit of SS_PHY_CTRL, but defines that bit as BIT(27). In
the DWC3 QSCRATCH SS_PHY_CTRL register TEST_POWERDOWN is bit 26 (see
the downstream phy-msm-ssusb driver for the same IP generation), so the
sequence pokes an unrelated bit and the PHY is never powered down.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c7e726d00edc..c41c53828f51 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -46,7 +46,7 @@
 
 /* PHY_CTRL_REG */
 #define SSUSB_CTRL_REF_USE_PAD		BIT(28)
-#define SSUSB_CTRL_TEST_POWERDOWN	BIT(27)
+#define SSUSB_CTRL_TEST_POWERDOWN	BIT(26)
 #define SSUSB_CTRL_LANE0_PWR_PRESENT	BIT(24)
 #define SSUSB_CTRL_SS_PHY_EN		BIT(8)
 #define SSUSB_CTRL_SS_PHY_RESET		BIT(7)

-- 
2.47.3

