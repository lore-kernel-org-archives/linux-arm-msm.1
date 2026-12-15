Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354908;
	b=wbJbmMtoz7Y47hi47Uq+Sv8Q7T5EFR5Epmb9N0zCQ2XrzHWibLEeOy4dbYAGIy4ncZGM
	 mO1OyBpygxqX9tI71KbSuWWf5vCU9k2m4YZM8TLoYbkY3737QgBpiFqrjuecMqipI2PD+
	 1/c7fvOFpQuY6qJvFbNFlt2tSCxVXHi4PXtn89KmmhZHSYxU7OtZqC8vwk4BlZUsp8XXJ
	 ZmlkNXMReHzoP3aCenbjHUHRt0EsomGJd+dD897gxCby+QqH0A/FFlBV9SlrbWYpfkqs7
	 KCaiy3V15XEQDGar6S1SGRqHGGHx5SZGHYKp65wFdkx8qk+Lb3LOEl8EnTm2qbcnibQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SVQSylO4eJjdBE2LsWPdKC0PK7z3KWgbreKOrvlCXsw=;
	b=yiSZrWUgGyIOi60R5FsiwJGyp+WYihT2gXkav/O+V8SiZbyE36JXCG2306q7maVdid9n
	 i0q6wd9XR/BZkXh/jvMFXOwGZTSW6/9B9NxTD74egMxlygih99tXr8SG3jnE5FtQTZJYx
	 RFOHdbiLhCZcMOizUjs1wPM0mD1hkWN3+mxCHfUhmAWwjMUSz5hPNUhqPTMrvGOkt3g2x
	 dNNH87OnXrW6hbXuY9moyq48dHGboHGeFjzbYbNR652B0K0XBvxo/xMvpMGeYBo9yIV9y
	 cugNZ2LSAc7gNWOa6thmy9pfH8Fc2bBjVO6z94iBmG1NXS4DGAB5qRMv5ykcDJmZv4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E8P2eMW5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCgR08PC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70E2606A327
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A70E2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E8P2eMW5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NCgR08PC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwNO54031813
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVQSylO4eJjdBE2LsWPdKC0PK7z3KWgbreKOrvlCXsw=; b=E8P2eMW5UXNxxwoe
	JDL093mR6H3/x6my7jhtiezW/P4jgA6MIStC8pu5RFn94kwFCuaDF6w86SvHvOdW
	Q7sKxf7dGGnAT0f7kKzFGLhTGn7gTs9hnxAHJfVX5IicMJ2eu443z1JMPiQPgfCS
	5H4K5CDsNthuwNLHa436R9iLPpCaqJ3B7FdDv/jNaMaGBqJYfgSekaawnFKrahJQ
	PHO5FtFP4Wbnk8fDv/mFbgu1FGxg1v1RA07AAI3a1vt24/S6qXTDSO+NKtSzNmL/
	UnlNadSti9HEp3OuVL9lg58SQD2sgWijebT1LOkGnd2OUe+qoBydBJGvy/7QVVnW
	yzvMaw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabmax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:07 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99082f450bfso597072241.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354906; x=1797959706; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVQSylO4eJjdBE2LsWPdKC0PK7z3KWgbreKOrvlCXsw=;
        b=NCgR08PCmKs4zcIJi2enGofcK3EFkENDiPrmjTyyvnz1NdCfLCiEJsiFFu7rm/Ghdf
         t0KBrqOOK8Ok9iPG65cxK1VG92K2t+dHtQ3ty5ZVUcgulYoHZV1xZb8nerPwk4I0XY/4
         +t+YnQSHcKn5CiShXQMqTmX2FOTK3OfA6fzs4mL4atDMv6h7liDUb/HZkVwNf+6F+Yf6
         MyktztqXgbi0zYeslg7jltXvJgfNaVRqRLTC6VKuSNFqTIFCnfw2VfAbiiBLVCZe41jH
         oWRUbbmd/Blhqr473vrEBFMogdekG1wO4wmPYnW5x6xoL/oPu3DCO/XMoe9MaVLDN0XC
         qKSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354906; x=1797959706;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVQSylO4eJjdBE2LsWPdKC0PK7z3KWgbreKOrvlCXsw=;
        b=ScX87mfCAUIWRMO2ojyMQcjWaIlZh3nphVa1KzU2XCY4xg7Tw+EdVFcq+uxIxHFs5T
         tyNGH2aHrBl3F8gqKKzbqJhJStbgkrVwXt0ZmhZcR3RCREfyusFAMC5cBKpz0dMZZFrT
         KBosIW3qAlqG2fXofkYlwdEMVixQkBFa0FhJfzK+e1vmGY1+X1QPNxYwNBa7Ff8K/N+p
         BGwMOv1P0/PynpGHM3Rwqnbse2FwW9cf2VMU6grxrn08vT2aKkjKSE8kOWWK6X/2j0S7
         pdtQ89rwE7iKXcglyxLHWC1fAMHbaWeniJIm+4E5hc1evtGs7c2bCESAZW95ny24yBXx
         Ti3A==
X-Gm-Message-State: AB4q+uEtmtLTyQMtXKXcg7o4tQQchyb4+V/1WSET88WJfMplH0M6fpi9
	sOUDHDMyD79mp3rV3AGaGWbbqoK6Oc7fEEZ9eI/Fk1hNirjwvl/JlUaHE0mIFLoaTnF0H1s/8Yf
	16O9QMJ6rM9tMwoOC7f22iTy40aNue5ThWu6aDlpaE9ULuQ9RHXE8otvlisz40VBFOwcm
X-Gm-Gg: AZFdTZc500T8qU5ObsqyQt6hVfWk1PatnHKMua3nUpc5GhHn5KJY0jH6Q7V9rA71KSl
	jm+NEOUbKrqLQtNbCznAX2FeDp+q98XMrgkDbDnPmzPakKlC6MnN1t/UGdFZXd2sjNsXhylzQAC
	r8o5CmIpB0Xzrp7OFDeAE9A91wEmAVAPAE7UaWzqofLwpHqhTYynlraBxRijF6mwa9k5CZ9myDn
	d4QZ0qtIDj/CY+20ZlSWA1HwiIty2qeSjJbISNcvMVCAyyjf+VAymxde4t6JJ0Uu1lg249+5Z8h
	MkmzaONMn9acNA8AsKl2bfgUTq/4B6CQoHwbZulHkqMhDF9X+DFQvsMppTA1k6VWIArUVSGt7pA
	4dockOxCdR045KArJikPztoMec6HsnWfBHrKX77RdiNpDqfU5a9UCVOVJdGTpy2mrIk/kPEJJjw
	otFuik5BnnYBEUiYNzbL/JH/LLYahFmuLAo/PAm5lp3xH9Sd6sV6aiTo8efjHpR+uglUBc7lHw
X-Received: by 2002:a05:6102:f9b:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7dbd01e0bc0mr94464137.16.1797354906030;
        Tue, 15 Dec 2026 09:15:06 -0800 (PST)
X-Received: by 2002:a05:6102:f9b:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7dbd01e0bc0mr94432137.16.1797354905498;
        Tue, 15 Dec 2026 09:15:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:45 +0200
Subject: [PATCH v2 07/14] phy: qcom-ipq806x-usb: disable the clocks if SS
 PHY init fails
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
Message-Id: <20261215-msm8974-usb3-v2-7-355309fd8af2@oss.qualcomm.com>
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
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xqwui3Hv+0q9C+pICixwNPVjO+uc9vSK7GIr5Kr8iWg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWGdU94GKTZOtVluIxyg7YAUHDR9dqpOord7
 sEvvyh8xK+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hgAKCRCLPIo+Aiko
 1VFUB/987JYqHAlaC+MAcheIA8PKAZuckMGRESZiKYhyU2u2bF8rDW2q5wcurrsGxB7eTl5Ugr0
 Lwdk9ewmEke6wK1X9kHFOdlJ23f5dqtabUs5ZNeIrFqLKHALfz6v4N+9QI8iKV4u5jxTc9p5pIf
 B3UxqsZ7pj8x1kVa7a+EIcTDnJA9od+A8yVGgLToEHNOKGz5rB5528mT6c+5me7Go5qSs4jIWBh
 y3r11TVZRr36o5jE0k32LbJvlRAdSvC939kvFNlUOuDq6llpXl0pE0jH3ivv8NKfCNrxsHiK1M+
 /cD9lxnXM5vlG6svULsMsnsKYkpvVriT06aOEbVV7R6bj4gF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX8/jB5jJuUcGD
 wxPsc/ZAJQDsvuvVgGpdBomS2QTNgH/9753t/ybyFAPGSMDFfLeM8CqsxYFidluxmX4tqicowR4
 bxnFbsKK8nE2JwVVIEV+sIs9ZrjHyb8=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b21759b cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=7cdd_q9q9pyEBlx4mZsA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: aBOnmDpzNlQGV84M3pUwyrEWVnigyFMa
X-Proofpoint-GUID: aBOnmDpzNlQGV84M3pUwyrEWVnigyFMa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXxFSjOJsKKXPh
 jnI8JZPPQZdBDDpxug6E9xhlOyXqG1B0LBm7Od/q9bsb2SyKM+F5bOYTE/pE/csewbHlUVI4xVi
 IlxuMk7Q3hSh73TRtV58BorgUSf9zvm2Z+nFJ0TGFeRNghz6DOfLOZAgEGPSFDC41WR+2grFT64
 lp9bWVnBkXrNfbXyV0wUQlIlgkL7VxiJcaVRuJWYPp6nZ6CXPRAM5ntYOJmDgNs2ajopIAzw8bF
 aQGMR3OAbqFFYzboYdmVpmbVSkErA/J/k+YVs/Iu5L1uZtZUbel8nToRYf/LpDnu22ZsfQLLdgz
 qWNcS0DioF3iVhK8LQu730xqaQtLliExG2ZuTxHirkbuenNW2sZBOzlcKYckH+6ZZO0YFm+YkhE
 s6m+BoiZWUvIPzMuP7X2dHEXE7576jz/+twS7mKZLn6E1N2nT2s6dcLQ4LHOS6U3QRmcEpFRkgn
 bilkQ5u4HusJxfygEWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

When accessing the SS PHY control registers times out, the SS PHY init
returns the error with the reference and XO clocks still enabled. The
PHY core does not call phy_exit() after a failed phy_init(), so the
clocks are never disabled again.

Disable both clocks on the error path.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index ede53e1de00b..e90a1383d435 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -422,7 +422,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);
 
+	return 0;
+
 err_phy_trans:
+	clk_disable_unprepare(phy_dwc3->ref_clk);
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+
 	return ret;
 }
 

-- 
2.47.3

