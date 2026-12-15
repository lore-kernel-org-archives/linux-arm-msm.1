Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354895;
	b=eounQxvtCn6ERMx0IYyw79VIOhjvySRPHADn5a1MCdGoKtK6tFHudpr5+uIZWglmSwBg
	 fth59yEW/N3U+AvvAlGzXKHrZq6LV7FKB8PRg4erOahmu2yLM9kYJ9cVBRt6HEpKHFEgH
	 8h5FjhGvP2KJMiuMfn6kttscgutpg8x+VU5yo08t1hInHs1J5LoH5UnvmLDBVHIHLGtN6
	 4ae/hTwEVuLmVMkJwUvLCyrYIVUi7kN2ArbSESgE5mQ1f3lCOGgHhfnyQiRtO59CD//Tq
	 Rg4n9HcZCZPFnBNlfW2cZpQV8QAj2l015h55Ia341Hr4XOjiLLWJqcp6ZHf5Hl7jCxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3T6YGtxNC73jkp0+bWBV3GVU7FxPSVCgxwfo+Uw31Q4=;
	b=AtM/rmZXeWl2ZCnhPZBnJFOgspHZsUFnyq2wWBTFotB3R6y7JQNBz3Ix/dJMK0xwcwsT
	 FIP2ek2Tq/jTErZOXYKrlKKr1XHRo76krqRfFGQD261BO0vBdr150rSP+rjX5llKT23M+
	 yaM/8hX5iLOrAhqWK78GpHHekHQ/AYoGAh3jON5qHckU+TMS8APzye/hRP5t9W+2tysb/
	 nA1VWoM5g8c6Am+anRrQ23Db8rkDXPYniX3vHkz/7uQeFfDntljxpIfYZ1qAHnSSIqHtT
	 x15rJSiIwIBAYodlIpleqL1512pzmTYZIilRh3nlbalIe97nrPolMqso/OBV93Qfrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DwOLxR4d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M8wwohuo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A1A5606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A1A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DwOLxR4d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M8wwohuo
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwopZ1802387
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3T6YGtxNC73jkp0+bWBV3G
	VU7FxPSVCgxwfo+Uw31Q4=; b=DwOLxR4dAj2ba5eAxwWsRds39A8jsy2HD8cWgb
	HTeZNbrGPtedZ6qm6DCvpe/aFXZUmmKbGxCayCAs2lJ/vvU/aD3MUJPiEBDtOLtv
	C4HhZEibdN/7ZEHLlvyoqO8QDdd+TA7oeUbl8IzgFP9c0KJKg7S4mwYSEU7NYFcA
	Ae/GcdNFVZ7r47qxelRKRM/i59qajav4au3nFvrcF9IuLam86/U97wi/om8ikJSZ
	5OQxPFYYm7BekCI3lOzggJSz/CSKCLR4lzqA28vT5+c2hTGva0K8gSMon3HIWgb3
	eMg55HFDqR+/+z9aHFdn2KGvbnqLu5EEi+UwXzGn/QO2dpOA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40m8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:14:53 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so145594137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354892; x=1797959692; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3T6YGtxNC73jkp0+bWBV3GVU7FxPSVCgxwfo+Uw31Q4=;
        b=M8wwohuoSTB4iidDNeGHXveI9yRsNQXJMeJ9TXVum/A0paWBCbO9LALK0Pu0db7D2g
         tjjQsDSE5/QdFCQLzLRWwyxU5C2AZbSLS3K8WQ8uESCuWgx78K0wUyfQXrWTcPTrDni8
         l0kMK6T9OGajLEMflxQbUdeZhGxtwCUsF6tbeiUfl3ikX720kyRUTMx7frgOnkWMxRay
         nUukBG5NgBmuKxe/wwccb123v6dQS9vmpp1/cJ2h4bxCYnLNiRzMdbRlqEhHPl2G0J34
         33vWoVzkdbFh1x2xA7A4GLq2fxL5nqHgjCWRGdADue34BKqSBcJA/xvcFxuj9HNL/yBg
         ZF0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354892; x=1797959692;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3T6YGtxNC73jkp0+bWBV3GVU7FxPSVCgxwfo+Uw31Q4=;
        b=Ay4kh8x26+aNwDJkPHhectLhdRW7yO0kk+CxYh7R4o5Zh6htCstN9JOelikXIhj5qi
         55fkfu+dnzIkvx2jsqwFBrR8e8++EEf5GBvZVtIb/KPo82evVbqtTs+ppT9IXbYY0NxG
         DnGurpZoYSN7fvcYPgM8lNT5Ma/MsJ+X5odVBq9+64+aZgIkIGhKGZJf985I9BVfpkve
         P0e9zxz+xtgPYEimKKWbWRAZ34Jp2qTvO/cFVg81hlPpKtK/KGVDKIYyq2SGik38LD6W
         +Qhl5//7HZ/0OPHEvwE9xayOWSinWed/ybG17qg7oUZH2bT5XxH8QmU22vn7s3FdFVn7
         Yt0Q==
X-Gm-Message-State: AB4q+uGcQTPZdvDQWdWmQ0twa6U+ztETZnsPWNkGz0DyoIyEZ9bzkLRp
	x5f+vfU6Qd5k26IZog9JkjcMCiGxG2iA6MyF+MtJXzsHkofTARONKzl2B8f2jMR9NQ3nTtsAFP5
	kVszeDu+d+pMDoiY3K/W8ZoZspqiqVrOhSBylV5ILyx3BAEsSnU9Arv6csPRqsM+ea54/
X-Gm-Gg: AZFdTZffuAANTeL3JmjI31DKVe/Tt+cWUraE0qHxTshEgWBKW1bICcBwVn0Z6g9eMWe
	jJQkrIW2zq9nuQlTqu9K2aapYgQPmHUTLEEXkMxrFew1Q+asu5Li3RcW+TBjZdFAhH2KiR80NQA
	7258ObvlwwiTgpGVNK0yqhF0fEL76TTgG+BlNyf5stSRAg6qjVIhl4XNwRXTvyfW6RXdgFZ91CJ
	sUmR2msLZj8C9W/C0xGyR+8g/rqXK/q95CkLByYyPbtbuehsxO+WHxnT0ZcODs2/IbDUaNWahpO
	1GwsTtw8nXGibgnroULIOaiWCCRO0TCxxS97OPvGcsW7AojOkyDpVu4nNV93MjRriNYa7ryFM0y
	JIGyOmxojJqhrtBlGy25+Mi/2uuLYqBM4mEBgdoQyiQg817atM7eAToTprgxXaMFMxtQPkJo6hk
	AHF4wPSMoSzrkYtxqPy8TYeoh7c9ihtdqsTp83oBfjgJzRCZn8PR4JQmLcOdoAE6Z3ZFdjDW6o
X-Received: by 2002:a05:6102:809f:b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7dbd0391d49mr64834137.17.1797354892276;
        Tue, 15 Dec 2026 09:14:52 -0800 (PST)
X-Received: by 2002:a05:6102:809f:b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7dbd0391d49mr64812137.17.1797354891731;
        Tue, 15 Dec 2026 09:14:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 00/14] ARM: qcom: enable USB3 (DWC3) controller on
 MSM8974 platform
Date: Tue, 15 Dec 2026 19:14:38 +0200
Message-Id: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH51IWsC/3WOwQ6CMBBEf4X0bEm3UGk9+R+GA+AqNUKlS4mG8
 O8WNPHkZZI3mZ3ZmRF6i8QOycw8Tpas6yPIXcKatuqvyO05MpNC7oUGwTvqtClyHqjOuFYGMqO
 0gdqwePLweLHPre5UfphCfcNmXDu+CY9DiDvjL9ZaGp1/bU9MsLp/9ibggkOVFwiglZL50RGlQ
 6jujeu6NAorl2V5A0AJPIjWAAAA
X-Change-ID: 20260810-msm8974-usb3-8591395891b9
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2986;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xtphT9ZJ7OOWBW3JH05ayxewYQj1psZMQMcBBuruk5o=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiaQNToSx35MLQ4PIrbuVPPS6vVY9jOFnt98pTsO5N0
 vrdQo86GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjAR/xb2/z5Js5Ub9R9dbd7P
 oig0Yd5j8YZjNaUPNd8XsCV/us0a8uDFHwcheb3T30Wi1LeeWXBexkRlFnOtCEejvXBZUJG2pfT
 8h3qh86Lf+H/LCjJ4ZBi/PuuVpuwFY+lXKyo9q53239Fa9kp+2wWhFOsv9R/nX2Pi/JeTJ/3TXW
 tHlXadYQxLe8o2XakVU3ZETos5qFbfMjfWo+Ma3y/1JykeotdKF87ILZRt1z5wyfPvpYuSmmtnt
 J9oYPXbs13t/azWtH5L1ktaIT5KQIcef/TjuCq/9PuF2qZHr/919g+83CRbLXhRpJKJfXKNuGff
 iROnuye03ru7kPkwY9UtlV2vZ883Z/576mp6WmIlszAA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21758d cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=BZTAo4Ok7zK7zmiXgmoA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: T2zhs2FZaOiUozO7izKctDL1PAhc6bY0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX+1Um86jPt317
 7ZIrEfyHxzWZyGmBNviyUnE6MHbKE2xHA4rzcdGqZZLA8flp3NGwQzzXSpbG+csmVvq358gDf3n
 zCx8bDc/f6mGFFiahzHL5t4Ku+aAljxGtMt3Wy5NCdiRVFyFrt5JMQJHHLcTq7iTQnpNvTHkeoQ
 cABJezA3aq87JR+3XUpJt7zZ/xCIUwMl1JE+FQNl7PrS8o6fNklT1nZfv1hGmQgYq0AM0nba/ob
 5/4NLM1bEV61BKqjHi1WLwYVfJVgbCYPRUSKZMPIrHg80o5f7exgiw8EYq4HODXdLXGvWPUAUXx
 tr2HHeZKu2OTCCQ2YPk+sWygUI9PyAUYiOtvQoOZBW6AY1IBTt6fdZr2lRZUYLMHxpf0VQukSph
 ETV/WRjku2l5P64Is9aZV3RJpnQz/7jAVUOBRLCZT/ezBWihD+Xhojd3T65UAET29uVOjwIA8lc
 hKscetcBoM9DBKj1wmg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXzlgCU5apccVY
 gHVWh3NcJ6eyK2eN2k2zZN+g17t3UZAuOaaJsTk4HA1LF2HdOo/Rt42g27n8K4VIpkNOVwQin2y
 mSSEfN5gITIN+FJi1U1hC/o3WdUWjG0=
X-Proofpoint-ORIG-GUID: T2zhs2FZaOiUozO7izKctDL1PAhc6bY0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068

MSM8974 platform uses three different USB hosts: SS DWC3 and two HS
ChipIdea (normal and HSIC). Enhance qcom-ipq806x-usb driver to support
HS and SS PHYs used for the DWC3 controller and enable USB 3.0 host on
the MSM8974 platform.

Several fixes in the series change the values programmed into the PHYs
on IPQ806x as well. They were tested on the APQ8074 DragonBoard only,
testing on IPQ806x devices would be appreciated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Rebased on next, dropped the applied DWC3 binding patch
- Used enum for the SS PHY compatibles (Rob's bot)
- Added separate MSM8974 HS PHY init instead of changing the IPQ806x one (Konrad)
- Dropped duplicate define and forward declaration, used GENMASK (Konrad)
- Stopped writing LOS_BIAS on IPQ806x (Konrad)
- Programmed only the PARAM_CTRL1 fields set by the vendor kernel on MSM8974
- Kept parsing the old tx-deamp_3_5db spelling, updated ipq8064-v2.0.dtsi (Sashiko)
- Added fixes for TEST_POWERDOWN, lane override masks, clock leak and XO deferral (Sashiko)
- Added CX power domain and required-opps to the DWC3 node (Konrad)
- Listed one item per line, added blank lines before status (Konrad)
- Dropped review tags from reworked patches
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb3-v1-0-1a47e1185524@oss.qualcomm.com

---
Dmitry Baryshkov (14):
      dt-bindings: phy: qcom,ipq806x-usb-phy-hs: document the MSM8974 HS PHY
      dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add MSM8974 SS PHY
      phy: qcom-ipq806x-usb: fix the SS PHY TEST_POWERDOWN bit
      phy: qcom-ipq806x-usb: power down the SS PHY on exit
      phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1 field masks
      phy: qcom-ipq806x-usb: fix the SS PHY lane override field masks
      phy: qcom-ipq806x-usb: disable the clocks if SS PHY init fails
      phy: qcom-ipq806x-usb: don't ignore errors getting the XO clock
      phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db property as documented
      ARM: dts: qcom: ipq8064-v2.0: use the documented tx-deamp-3_5db name
      phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
      phy: qcom-ipq806x-usb: support the MSM8974 SS PHY parameters
      ARM: dts: qcom: msm8974: add the USB3 controller and its PHYs
      ARM: dts: qcom: apq8074-dragonboard: enable the USB3 host

 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      |   6 +-
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml      |   4 +-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts |  61 ++++++++
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi      |   4 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  65 +++++++++
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c        | 155 +++++++++++++++------
 6 files changed, 246 insertions(+), 49 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260810-msm8974-usb3-8591395891b9

Best regards,
--  
With best wishes
Dmitry

