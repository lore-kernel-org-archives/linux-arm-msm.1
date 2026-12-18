Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574187;
	b=4FV/e40oyLhp8uVkxBAhLkBoCgM+m0BJKyuCH2WCJG/oWTgwh1vNL59CwHzLa0RLyCOS
	 O3Lvpxbdvq6ZRVsF8hIO/LotEJZJhgvhZaTWmfUTyX11ZWCpIMoOty+MkUv6M3aiR8dA7
	 gR+hwU3LLvejZ/4WQcFvLluBO5jKq5vTjqqA8kZQYzT4YnBfFO2RKzneSqxjAwrRdsihQ
	 O+kTX2T+ExkqwxFb0dxAXCi2djHDEhSBih0JAWefQlCcFksnmUuzTdYADso4Y4KCm3dfw
	 4nol6m3rvX14zYWtxq0RTDS9oAvuk0JokzW0i21sHR4jbtrxJu9dGPEnDnHNHp35qrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=M8BY41HYiooUgUrNJehCCyk/LFaGjI1TC84zeMgD+UY=;
	b=LGldG27+PdaQglPlm6d7zCeGGoW17IBW0ckO/yL2+nz1adQfqg8tKzQ2wrjCrp1GCzQF
	 NzgX54QZwnf/MfKJ3LuaF69EdH750eyiO8r7hcMyB/VVCf74c840oxhniY5ih/NwG/6dS
	 JKpWnlMLEdnUaPRFvD7W3yBwtWG/0REJWyA56HPAxWZdjsaxziNsc4Grzj8EbqfISLP9v
	 9zmMOQ3JAtKDKtG2+/zjsoMwODYI5xjD/RyidxsId0mgTxslgj7G+l7wW7xD9mcdUeRdZ
	 3KLToZuuunAp01ksHLN9kHZRzuZ7ZBq8DAJjTqm516u8Jfoikh6y+GY1bux0aTFOFyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jos9MAR1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtqbB7Uy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979F4606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 979F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jos9MAR1;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtqbB7Uy
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bedX3234207
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=M8BY41HYiooUgUrNJehCCy
	k/LFaGjI1TC84zeMgD+UY=; b=Jos9MAR1NLTsU8mk7/5cVmul53Lyc/1rCKIIGx
	+ahYyMvkVkXbj8sQTsm1Nmb6QT7kqMoSihz/fwnawUxI8+0qOItOyWPVxDcxh6b2
	bXciim6JQDsvdtXCJgL1M6wLEHK4Rwv+VkFeOJVzof1K3EDUnb2MV/o43kmxo8i0
	/xmoRN3TdrXgc2MMP5yiX7KBQa/d+2dHRnXr2yun5CAiPtYx+aFD9rwPoZQWvFPy
	aHdtht90Pd8xkoYBY4nScbLh1dM8UvLeOK3QYyNQlxQvruDTMxRXfFJHL300AqD+
	vPOW6Oawqr8mh63G0sapdkSpxrKIBVmPsfsK0LkzjWufqBMA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90u93c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:45 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d32919a3so42364896d6.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574184; x=1798178984; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M8BY41HYiooUgUrNJehCCyk/LFaGjI1TC84zeMgD+UY=;
        b=RtqbB7UyANJYR9tjoaVqzYKfvpjgUsx1cphvXnZOBUCaJx34UEG2rpOEQmOkxy9sK+
         v0MGBdSNwZa2RZxeKch/ly9tkJCKGlCl+7a8ltOIrLitsHrKN8khDJIvc3YlhsRnNXtQ
         MBY7B5bnDLui8XVh5y+NtJFMtmfS3Jb1AM1EGulL6TJUSZfOmW8Lc9BY/8X3DFilHCeD
         UUyZz5RIncKNqG04Z+cIMt8Z0Y99jrUjkJEmEaPkyhIfBPM87D8PN4AUVs5+kLzhnSq3
         Bgi6snnwgNxQNndL5NIFrKpegelJX68MlYG/Pdxn0KOFPoYzVg1mbj2gte5TawDTOCwd
         9GRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574184; x=1798178984;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M8BY41HYiooUgUrNJehCCyk/LFaGjI1TC84zeMgD+UY=;
        b=wBveGXSo6gRDfwzdcQuq8CtgUxmXPDRt1479nqeYOx1MrxLSYzZb+JA+O7lWWActPf
         bwu1+HjqzB8nIcFTHdiDce/b48NmQM93pNn17wSDr7SRdnqOuCXgpw/QZZT/a1DfPBcQ
         MNpw4zSuDrdCVPdK8MJtb3gFLWs/xOxxovxZD0RMNmbKk7aoig3ZonqplcIkZBhJzk3s
         XWIQSLGfClZbuvrqiS4MRivFsKt7T/WPo6KawwIEoAg5R/sYclBVd9VZpT+sjT7yecyb
         3Mbn8hRp0ejWeuEXJcMCvKp3BBDY6nXbTF1mqlwhC6CZn0qUGxUIUdz/KtB6xsmDxqIr
         MNkA==
X-Gm-Message-State: AB4q+uEnEsaVYM8gbxrUoNNKKPKkNmILOjW4NqOZgaj2hBfF/R9m8U7o
	aDtJCg59556M40wCah6+q7OSzpVg6pdr8NNgiO4FRxILj9Av4c4QSYQymUrMRmomLBoyJfYjxCF
	kuvv6Rm+I06MuyItVs2fFtV/t7T4vZqLdEPu4QCao4nILB4c4h5to2xgCL7NLee6Q+QLn
X-Gm-Gg: AZFdTZfMSVMAockyWsCbnVoZKhsiY5cdmi051cK6vSPAKCugNhemjKq6HGiQ7pEhZZG
	evh6X81U1l0KecxbVrvgUjlv9XgHqmMv/NI5KKYvcFee88j7Dm+QbPb99ovjZy64t9+3Yfrsd3W
	awZ5ov77EITzYOEoztK2flkzHaQd5VOMxM7xmtPtk6dFPYy9hv6NUa9ReU0DnvtqxnYGDMg7Kie
	AXsLxspVpkOhA5qfVC4NOLvokRujq1trYUfwugSxX6ybWbGkRdyRm6Aa9lkNXjtnqV5QgAtiFhJ
	hzbcbnwrgs5ys//OL+RCpYMHn9s7Hwp6LO7f3ENWftzx/Qt6g9JbPzUSjpC6lyfyNXHr4tsZNTa
	ZrSF7gCtF/KEKbvLOaO21LOJwb/ssicJOqPSeaq5sLj6PyZ4aM3y8ve8wf3VTqOVS9o3BRrtRa3
	2HMj4+hqdEgXGLDORyFll+rTsDoPr3AvKDJSWKiR+2pdItIe+/YGbyrblFshrfT+9CBvvbm34W
X-Received: by 2002:a05:6214:1945:b0:91f:2208:b68d with SMTP id 6a1803df08f44-9245336fd80mr90524596d6.28.1797574184357;
        Thu, 17 Dec 2026 22:09:44 -0800 (PST)
X-Received: by 2002:a05:6214:1945:b0:91f:2208:b68d with SMTP id 6a1803df08f44-9245336fd80mr90524316d6.28.1797574183871;
        Thu, 17 Dec 2026 22:09:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v4 00/17] ARM: qcom: enable USB3 (DWC3) controller on
 MSM8974 platform
Date: Fri, 18 Dec 2026 08:09:21 +0200
Message-Id: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABHOJGsC/3XOwQrCMAwG4FeRnq00aaOtJ99DPGyz04pz2mxDk
 b27nYqK6CXwh+RLroJ9DJ7FfHQV0XeBQ31IwYxHothmh42XYZ2yQIVTZUHJiivrZka2nGtpyYF
 2ZB3kTqSVY/RlON+55eqRuc13vmgG4zkR/alNd5r32DZwU8fL/YkOhu6fex1IJSEzMw9gidAsa
 ubJqc32RV1Vk1TE4HX4MgCBvgxMhibSypVrm5X4x9CfxvTL0MlALA0aICrI/jD6vr8BIMrw414
 BAAA=
X-Change-ID: 20260810-msm8974-usb3-8591395891b9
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4596;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=c8ad0yyqO544jheXTJFrvkdD6D3nuLSc33b2wj2DCZA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4Yl6W1DJrF4oVPNse5cGeo88PGIaLuMebKV
 29GADvLhmWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOGAAKCRCLPIo+Aiko
 1ZpqB/wMi9GgM0ccu9OTi3L00tqv4EOhO1S6IFZDQLW5mN/rWG/7vs5ZMG5G/pOTandt1b1qXzU
 lD7ECf4CiwAtYLfaNdE7fzj85alDk8ZzHOaHaZmj/cbvDSTB3iz4pIazbXBx4V2u9R7jNMVURyg
 iKxiY8SzDucj8ubZdH1DPKkeJOVxzSFDVwsZ8r3COLAByeBATtFXhNn4Z/Gyrb1ewHZLn3Piv9y
 7H/CuIKwhLQ3KIRfGGP+RRtE0IHwUGDRsAKUR9Y47aWYbgWWRodjY15S5sP3nPM492vrerC3vB6
 g50+dBN3pseR2NroyvQXMpyhJuzhWv6+ee3HnVgUlisW2Ju+
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: MGO9NA1XdvLeg8EusKbKaAO_-ndv4RQ6
X-Proofpoint-GUID: MGO9NA1XdvLeg8EusKbKaAO_-ndv4RQ6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX5eztPMhykfjk
 AyBoEjMhn4Ry4hnR49Ujd7D92kYBEittt1zv9CxW0uViESAPPkz8d/V0s+GiiBKixpD5HJB47b1
 6cKCz/got3uRBZeCfXG3W0K3VxG+35zYnzvELfNOH4c2w8Bvr6qT9Qjxq8s8LGFtDWtdAJh5bmD
 Xbisi+Vcq6Zr5yfqAbw38mR4t1r/zqgMEoIZ9oJEvA1MUIbuva+lHGCzfQzj8x4sQ6mGbDbHiVV
 kZwvjsCLfXRlyHPVKBF/UDlduZkRtWhoEo+9pqiVWeCP0DzZtJBWUbV0fXYZFTtxSeHbH2Rqodg
 PAN8Gmlwqthd4HzHhFaxJBbAxWDS0EtaLuBV+Ex1TcBoZTtQhrH4qkP8reiAkN7R0QVUdelxrvp
 8XS4l0msHAmptLlCA67ir819yE2r4v7QsPZo9ry3ypgupGK/NY3yHfmUZFrx5rPrH7Nk9nuEvSr
 eZ1IZlz3cg1S7Mk3x1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX1+H4BQ/30hBX
 UtNZ3O4A7x6Q16JGo5e7Ji0xGJ4xPDrnsrQv6aDDT+I5VxJCSV/ydpqLpCqLLorQLyoTmcXN2LU
 uA5w0WcO9aNp9Q8VccgtizJ0K3CCaF8=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ce29 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=N0B8I9yPEnN452NmqRYA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180024

MSM8974 platform uses three different USB hosts: SS DWC3 and two HS
ChipIdea (normal and HSIC). Enhance qcom-ipq806x-usb driver to support
HS and SS PHYs used for the DWC3 controller and enable USB 3.0 host on
the MSM8974 platform.

Several fixes in the series change the values programmed into the PHYs
on IPQ806x as well. They were tested on the APQ8074 DragonBoard only,
testing on IPQ806x devices would be appreciated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v4:
- Squashed the supplies and reset into the binding patches adding the
  compatibles, dropped Krzysztof's tags as they changed (Krzysztof)
- Added VDD_CX power domain and performance state to both PHYs (Konrad)
- Allowed the PHY reset on IPQ806x (Sashiko)
- Described the MSM8974 PHY clocks as the QSCRATCH register clock and
  the real reference (CXO for HS, diff_clk for SS), dropped Konrad's R-b
  from the HS and SS PHY driver patches as they changed (Konrad)
- Added a patch enabling the QSCRATCH register clock around the PHY
  register accesses
- Allowed load setting on the L6 and L24 regulators (Sashiko)
- Configured the PMIC reset GPIOs of the USB3 devices (Sashiko)
- Did not pick up Abel's v2 tags on the SS PHY init error path and the
  SoC USB3 patches, both changed since
- Link to v3: https://patch.msgid.link/20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com

Changes in v3:
- Described and enabled the MSM8974 PHY supplies
- Added the GCC_USB3_PHY_BCR reset to the MSM8974 SS PHY
- Powered the SS PHY down on the init error path
- Sorted the USB3 nodes by the unit address
- Moved the PL2775 and AX88179 nodes under the SuperSpeed hub
- Described the Dragonboard Type-A connectors
- Dropped Konrad's R-b from the Dragonboard patch, it changed significantly
- Link to v2: https://patch.msgid.link/20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com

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
Dmitry Baryshkov (17):
      dt-bindings: phy: qcom,ipq806x-usb-phy-hs: document the MSM8974 HS PHY
      dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add MSM8974 SS PHY
      phy: qcom-ipq806x-usb: fix the SS PHY TEST_POWERDOWN bit
      phy: qcom-ipq806x-usb: power down the SS PHY on exit
      phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1 field masks
      phy: qcom-ipq806x-usb: fix the SS PHY lane override field masks
      phy: qcom-ipq806x-usb: power the SS PHY down if init fails
      phy: qcom-ipq806x-usb: don't ignore errors getting the XO clock
      phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db property as documented
      ARM: dts: qcom: ipq8064-v2.0: use the documented tx-deamp-3_5db name
      phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
      phy: qcom-ipq806x-usb: support the MSM8974 SS PHY parameters
      phy: qcom-ipq806x-usb: enable the MSM8974 PHY supplies
      phy: qcom-ipq806x-usb: reset the MSM8974 SS PHY block
      phy: qcom-ipq806x-usb: enable the MSM8974 PHY register clock
      ARM: dts: qcom: msm8974: add the USB3 controller and its PHYs
      ARM: dts: qcom: apq8074-dragonboard: enable the USB3 host

 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      |  54 +++-
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml      |  51 +++-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 172 +++++++++++
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi      |   4 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  73 +++++
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c        | 322 ++++++++++++++++-----
 6 files changed, 590 insertions(+), 86 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260810-msm8974-usb3-8591395891b9

Best regards,
--  
With best wishes
Dmitry

