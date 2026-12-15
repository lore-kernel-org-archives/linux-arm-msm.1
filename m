Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360722;
	b=gqQICiNYWU8OLyAddHqIIAKJnACF+xTBu9MDufX9YLbUx5O7TS/0goy5FPeQxiU4Obxm
	 jhte8nhDrFrXU3F/z/+lm5Cn/I6gP1IVQBff/G/u8G5eQmpulYvblzoJCCoU5yScqcJy8
	 1zZKBI9SPMQ45lC7k5ZLrbLDbAPZ2ZdCzS3mJH75eMuzvgVN0mGqVzxjkm+oIc1cYiEn2
	 /RLyg9p0fMAzOxS/pai9ZB2y6sbnGYIyCXnU8gx83bOcGZVWgDgItJ/GN/nGDYdrezVXX
	 O2E81TIaI8BFaZ3M6AyLYDN6PgnMt4vi0v6osgMDxT55zPEVTGETYOGpnG5bW8JNKOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=;
	b=th6lI2HgYW3y6QfOZziFJ1DA4oODJSQrGHCAbFvgycxqBiWBF4DWc4oZVbp7DNSh2mwX
	 7pYUlNZwGeSTlgjNfqeD6Fmr5VYMFDbqLpW4kAKG5IYSxTCwwaA+bp9Q9ldGgbPMzic9U
	 2xtG1oPVkTDXBhbCVR9PX6s7QIbOeMaK4v8+QhU142DO59B3T+UzlyqypeFtHL/68i/D7
	 cDV0eLRP3lyTj1vU3tZtJO2QS2hUpER8rTAkXx0XUWG07KytwcIU5jUCNm61V+KdyFJKw
	 XORoKxL1ohIgPChXFJMCWJJUqLWe4QRLliM2Uu+a2LfYnHFjlr/Wr808dzB4z+u+tyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeuI6Ukd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="XSkR6Y/F";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B70606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:52:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B70606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeuI6Ukd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XSkR6Y/F
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwNm14031818
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:52:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=; b=DeuI6UkdhqsxbyQ2
	pBDIdJhKy1FHniCCZR+gGZjbabV5LLF5PejGd1vfmbLDnkGiTOpFdVAxjvWZ7hPv
	I+g8aBX8+eViRIIN19QqY8EacGs8QfFvjH1jLbHeP2KpE0tkBRF8TAVeuDrUBCI+
	sGjGw+wWbxc6MUm8ZqRIvQgn8lrnlmkEMCROA+AS9ypFz02li688yaPgWEHqu/Fz
	ckR3xHYWbhxKIlrSpl+VxNXASEJltTEepl1sx2xTFaNtnkhCqb+0JhLFpaN2HZff
	JekopIZEaCzzHa/0t5V4ptx0ZoZ+w176s1Ce1PMT9h8O9040oMeZ38/Wlypl3w4w
	0EEPGA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjac0d5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:52:00 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602c9d9e1aso15847831cf.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360720; x=1797965520; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=;
        b=XSkR6Y/F9qSmPRCKUyoNqxkTDvdh3ZuFyQFdXtrmQPQXROhqDUfbJE9xbFXM+tmbwY
         ZcaX8QAsVSWb/4tqiH9E7B+qyn38fh5A6LiZGv+zaF/JpsIT11Bc/8zA15k34VAAViaj
         lDJbaYTR9LEwByhUiSX1aNREEwtKTqPBEhpVwbmOTIllur3cAQDk7vT0fNXO/dS5eH2+
         YiAQsJPdpYrzJx7g4rOHxXTSeqTeOX/NnqhWgmgtA15XtEUWWBq6LHfcssFL0sDZuHDU
         Ca292hMD0ElFVf8D1N3f42MLIoC0VxFseG7Lfln4tEkD4rmm3B7zCbOm6hQkL+Hjx6BK
         mYXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360720; x=1797965520;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=;
        b=n1j3/r8T0q5oAVKHGZhjPa1Vasar1LN80hS5rWeEhirQ0+0TKYxq8lvc26vmHMFEED
         pxV73h/u6+Nyu8FFS8Rlb7kjZ59ozthwD11JPAXoVtaRsPFSMJTr4W5oiTTmvWsdNZ7G
         SmaWmkrwtCq26Tn/n4Pua93DXr/7EyglR3p78CTtunXXQ6ZZPfm3WzioRsM4FCkaRr/f
         KkbEPbiXQUca5OXT6OQvsSiI55O24584nEpXDwBXJIeDqD3pv5ezXSV5hNm+YTESW5+Y
         kjb36i4Rsn5Fj1CvzC8rZImC8onnZNj1EwSlk4mYi6qCvmxT9y1wDf3hl3x8JgtAfzvH
         n8bg==
X-Forwarded-Encrypted: i=1; AL+hErHiKyS63WyOFh+5se5gJ5TaF3bCNBU4WmeDZKYc+ClKK3izwYdsDIghHkccq8ly1NP3miXdzhMyvKxZpoTK@vger.kernel.org
X-Gm-Message-State: AB4q+uFES5SnL9ahxKsnw3y/bj84l4lKnSzeYNNOby0t9/8FAu/fpusQ
	QWcoLQ1YcG9d2951KZwvpz/bZlIEChrun9Pj+7kV/jzaTeshljK0mnTK95CW7FOdy6r+QCreGiF
	G5kS4H+BHCvnxYpippvgrYOLQzAE69WZancrbobPYhtqP8iKlujKxQJFh5kX8BznBgKSk
X-Gm-Gg: AZFdTZe+gwbOffng+JUZLAVDT62MMsEiGxG6QEnptvYFoFqphQ1exoC3jbCVkueEjZ3
	+UP7aFEwTRpG/zuI4fz0OVZTy3LMfIPPRvUBZrRnl1y6sqNx5TlwWoP3kZSF8HhOfsC/GqLnjgw
	pgrhejsmQljda0E4I5hJaEjn1Mlqjd38Yxgk4kgqd5BHK46lPAskQfNvah79p5l1b4cJVbg+3CI
	uxk6LSCOGj1iTTysyO/aEJZc4G0Vh0b72bvlm38briy20G68RvLQ1sgv3u8YB5f8932P1GThh97
	lXXEoTXmFhglYQEgBUSzr/A4aSbFeqkMtSGh0uRoI7JWPRbTPQJQQJTDLifEEPN4uj4F/1tNlyb
	dlUSalYYyp7hSa4cYBlqHgmTsX1OiRWp7bJln6SOOBeLidFd+GHgmKnn+DSSmD5R6ql3OlYpyyI
	qHT3cnvWTEp105N0y+xrlkaXN0yEuM6g42iAW0cn5Ts9eddh5SvIbgq/FbadtH24NJok8CVmdQ
X-Received: by 2002:ac8:7646:0:b0:560:2144:8d5c with SMTP id d75a77b69052e-5603dd2a4a9mr3980121cf.71.1797360719687;
        Tue, 15 Dec 2026 10:51:59 -0800 (PST)
X-Received: by 2002:ac8:7646:0:b0:560:2144:8d5c with SMTP id d75a77b69052e-5603dd2a4a9mr3979831cf.71.1797360719193;
        Tue, 15 Dec 2026 10:51:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:44 +0200
Subject: [PATCH v2 7/8] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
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
Message-Id: <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3343;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MZjPOCH1WK7uz4ZHwyK5vabvVESnMhNHdS8z8qMJAdc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw+LOnHoNsmgCrgD8qm8iZ1La7Q7D3I8ukup
 nkNIuLfAU2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPgAKCRCLPIo+Aiko
 1bmOB/9kt/vsOJUZWYVZoeG9QmdKj2GN5xr1D7JaYzsWlW+ADuW2MOay328Vde6NV0MtceC0nHb
 T5ILFILohMmPBmU1Hqpl8qgohMVyrtIfTPxnrych6Jzik9H95NNTPPF9IcgDX/KqP+l0snKhLLK
 Ri+jgb3LXFPdeJoe3j8vhhXUovW6VuGRAZIg4JAPQQc+fjREzi5DiS+FKb9fHDpMT+s01kaiTl7
 nMrQ3gZRq4vJH2KPdKhY0LL0Fv8y+iO7A0RniBmdz2la4G0HO0m/HxtKlg/d5JU0rpMxXk7QoBx
 RMsT1wcDAF22TksUu1ZQttLUuA27QF92+qJ9mjnYZSdD2zNq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX/LgAXif4Y3pQ
 +uu0gjWFTSiXKjuPK9VIvv+fA7u8AZZN9/9H+5F6FK1yRHeRhhC9M1rWaopEWNU10YrBKA6f9aA
 Dl/1+lMmPXpygxIuIPi3YOL8VEzPTy8=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b218c50 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=5Fa8TnEhGjnZuDuQp3UA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: _lrlpQotS_QRwpr2IdRvuyU_C_w6fUE2
X-Proofpoint-GUID: _lrlpQotS_QRwpr2IdRvuyU_C_w6fUE2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX7LB7RW30o3dQ
 bGqwHEZQarNlbHFqqw84c5qIi6mxnzktOfcbaYwQ7mgqWacWQKMBd6cMOBH9TtkOMLLxpoxPw0u
 LS7LIokRkbOElAEcVYn+vQv9z3QvSymWBkAfNT7Ht7hgqYPmKhTiGQ6bWFGqq4MnX6zm++tbz9J
 lCXD+5umNcQjZIdvE8Dw9pLcpGLsN8NINLlHYKxx2X27DHVoAG53S9pKzDn/g/l0454ora5jpkV
 UxfmcEqtrgsSMOSAWLVlI19nM1wv1VeF4MN/cQybsNLQgPbchwsfLNBJnYjsK5rwDKlHJGSSh8A
 Da/XZDYnUcpbbUi6WnBKqzGaOD/ZxpcwvCA36DfslRF6842M0YNCXXZbICtkHJyjYxNvJuZCNiz
 JseNtXuk31kWuxr0Ik1F3+sTKi7gYYhh8ZuBfhed6moc7mHCknF0NRlBMU1QSDCwavO4ilEBMjE
 XEjcR93v+kzDFZQtP3A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The MSM8974 HSIC USB host - a third Chipidea controller with a
dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
described, leaving boards with HSIC-attached hubs or modems without
upstream support.

Add the controller and PHY nodes. The PHY is a ULPI bus driver present
inside the ulpi subnode. The controller requires the VDDCX corner at
nominal or above while operating, as voted by the vendor HSIC host
driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
up to the CX rail.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index 4c7a46e92d13..6cdfb92ca729 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -779,6 +779,50 @@ usb3_ss_phy: phy@f92f8830 {
 			status = "disabled";
 		};
 
+		usb_hsic: usb@f9a00000 {
+			compatible = "qcom,ci-hdrc";
+			reg = <0xf9a00000 0x200>,
+			      <0xf9a00200 0x200>;
+			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 148 IRQ_TYPE_EDGE_RISING>;
+			assigned-clocks = <&gcc GCC_USB_HSIC_SYSTEM_CLK>,
+					  <&gcc GCC_USB_HSIC_CLK>,
+					  <&gcc GCC_USB_HSIC_IO_CAL_CLK>;
+			assigned-clock-rates = <75000000>,
+					       <480000000>,
+					       <9600000>;
+			clocks = <&gcc GCC_USB_HSIC_AHB_CLK>,
+				 <&gcc GCC_USB_HSIC_SYSTEM_CLK>;
+			clock-names = "iface", "core";
+			resets = <&gcc GCC_USB_HS_HSIC_BCR>;
+			reset-names = "core";
+			power-domains = <&gcc USB_HS_HSIC_GDSC>;
+			required-opps = <&rpmpd_opp_nom>;
+			phys = <&usb_hsic_phy>;
+			phy-names = "usb-phy";
+			phy_type = "ulpi";
+			dr_mode = "host";
+			ahb-burst-config = <0>;
+
+			status = "disabled";
+
+			ulpi {
+				usb_hsic_phy: phy {
+					compatible = "qcom,usb-hsic-phy-msm8974",
+						     "qcom,usb-hsic-phy";
+					clocks = <&gcc GCC_USB_HSIC_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_SLEEP_CLK>;
+					clock-names = "phy", "cal", "cal_sleep";
+					#phy-cells = <0>;
+
+					pinctrl-names = "init", "default";
+					pinctrl-0 = <&hsic_gpio_state>;
+					pinctrl-1 = <&hsic_state>;
+				};
+			};
+		};
+
 		usb: usb@f9a55000 {
 			compatible = "qcom,ci-hdrc";
 			reg = <0xf9a55000 0x200>,
@@ -1701,6 +1745,34 @@ tlmm: pinctrl@fd510000 {
 			#interrupt-cells = <2>;
 			interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
 
+			hsic_gpio_state: hsic-gpio-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "gpio";
+				};
+			};
+
+			hsic_state: hsic-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "hsic";
+					drive-strength = <12>;
+					bias-disable;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "hsic_ctl";
+				};
+			};
+
 			sdc1_off: sdc1-off-state {
 				clk-pins {
 					pins = "sdc1_clk";

-- 
2.47.3

