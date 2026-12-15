Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343297;
	b=bksDS0vuttn4T6Ha6kTn2FqVeqTFTMkhU0og5euctF0cozisIGXw+xLafYo4j/snBu2r
	 LxN3ATM1TCSwHYhHw6C9CI8Fyzre7d1dNpS3cH1pM18T4FejzTio4bmfbM+f+hvny9x+J
	 nz+ntB6TcAVZrTDAgSBq9cyeWialbEVLc1vRgirL+DBkMlgpKOCX0JoAhx3QAkprWUIDT
	 28CZQead4hmASiwPaPS2b4UCvbSe1FY8slTyDVsc0z9Zqxp8SjgduenCZA47t4gfEDTo8
	 E/jqzZrye14wyqoJkm0An7OVuezdC1zvD6Wi+dMoUTGWC3Qux+2p5ntJdPee0xMJ8Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FA+cHCc3tGMIr38EZgVTZrzfi/l1wHBNm32Q3U/C2sQ=;
	b=CXYWwPGBYqiMFncMpEL0YiIMtZZvWDQFds0yDuUGGUGjvMKn8bnefvuLzM/WOhm2xtvL
	 2kUgp5Sd7P8Rj8vtT1Nyt+T3E8EGyDTHEElT712rhxjhGwjFEUnAEO42XYSevcpBKK3wx
	 PM3XBbpl14bFS1S9gLK9zVHwPY8AWEKb+KbDP1NlreorLDZyBJIMP2swnfvUUdJZok6GI
	 0b9n3xRV5TwrSKX022BLMAzbQ4gEADhSBgr09EJBuYRq6CWxXqebOO12ZgUFUifgH5tSw
	 4Y/TJs/XaXxU7RndJRHLzzjGVbFLLWWuU8v+tSHmfB6gm//eOdqOOsgXWbuk4qHirlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Po4lgN9D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZgzho8Z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9417D606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9417D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Po4lgN9D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZgzho8Z
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Xxo866911
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FA+cHCc3tGMIr38EZgVTZrzfi/l1wHBNm32Q3U/C2sQ=; b=Po4lgN9DvlZyTQBI
	SiIr89zQbgVUKx5yIUWhJTzhmI3PE1r4XXiXudJBjkRltQOg9iOFt8AgLzJwi98m
	lyYJsw4EN8Yy7XMcNSdJdZrj90EwaTKKZrEmKDo7RYC/rRvPj7uaZSOBGk1nBPh2
	HDmVQ2eVrP7WHd56ATv2LuBnNkRFRrtJJveN1JRR0+gOiYbODaOVXdvjvAsPmzdf
	SzAjXD68g8L646E8R/FAxm47fzQywKlPpacgPhGS3NJ9OoJWm2tqhmht3g6gB5sQ
	782Lu87j/PQX0sxbMVt62II1GeLDqtia+lhvHIq44oTsNRZbA9L3ceN6v/eLdy9z
	aAc+dA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a6ef-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 14:01:35 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db14716c4eso466758137.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 06:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343295; x=1797948095; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FA+cHCc3tGMIr38EZgVTZrzfi/l1wHBNm32Q3U/C2sQ=;
        b=YZgzho8ZzWq6dVgTed6VpRdq0NO+NuHH6/IzGefghtHUXm2Uso2qo+Hob5K/vrwEeQ
         gauj7nroQ7co0wwguiEccA3rVpOp+5/8HmAQoqFl4vLOkrAieJ76F6YslFtbF8ox6mXW
         hZ1z9daOWJdWXkFCalJ4kTyjfDIAZhzesjH2v1dLIEQONPER4TD3lgql6Wae/pbp6uaA
         ufeTzi1wWZXKhR15As5YkBGNDwpr8jB935wxPFb46bnxy+DSbdH4Yg4uEzP8B4dQhYkL
         Dhwg+yLwTZPCu0ETjRwjRwKwyUqkiwbZPzcR5jacwTRCLvliVHuudBDljsXK19BIdPTk
         5DYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343295; x=1797948095;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FA+cHCc3tGMIr38EZgVTZrzfi/l1wHBNm32Q3U/C2sQ=;
        b=jB/zJwSgW38BeijCNPUisBIWOh+qowMccfVpcU+xnoMtcHcv4YFGRzaBuoPjKzTCEL
         csvExDw20sFIqWU2nI1M25dnv9vM2MurdnjfDxHJysh6t/OfcS9SaPRXlZNtRGtNPnbd
         /r7F77zVWcm8TgLk+toyfzVeNCD+FIkwqHqR8ec7jg7LyrRVkC/Yw9SXfugIE8lEZ1u1
         K3PDL0PYyWJ8iOigfVwnuIZ/45qkPUDpG1S5bAk0u4py5whPoQKgM2+tvXbs2Hm6XiyK
         ZssaGyyzSMyx40T0LC65dlvEpuXrPES6B5csEGuIS++F+pfb8jiHynv4dmNpw6/o7nFm
         PMhg==
X-Forwarded-Encrypted: i=1; AL+hErGyCX7qgBE0SHDHoBon0Lkt5+uKsEYCjOYpm7/Ck7PNnrZh/6eQOEqfYEig569hef3wJSPEIZT7YofPMX7c@vger.kernel.org
X-Gm-Message-State: AB4q+uGHJZw4+o8GpxdpYiCb6gjsR1iS++M7eRNlWMNF0z96xm7mSPO0
	guhfdl/vQnPG9wwOZjweaxOnZ99i5F/auMHSkJeDt4SW2pGHB2lSXqlvEiLfmW0sIjmbrLjDgHZ
	J18dkNY8b8og6HPpUbnRFSPBNVNGg1iNQeW3QR4QD6iCu/XT8THXHd1z80xTPiv/kWj1z
X-Gm-Gg: AZFdTZdGZB2CMsv14m9yQLZHvNnzRe5J3niUdqMaF7rAvxqR1h/4IsChr53eUrCijTC
	q8+xs8oO7NsGoPWGxCM4/1wW02pEVu7CY9TFuIEIHahQId0oZIkNRJ2wZS74ytYBXeRXASvY0t9
	bpwsDvsiLDDTZl3fE2o+Kg9wSDN9h96VurgQHaONoZDjaK8WUcx6jFKNdkJ8KgYaku+KszMp60w
	ni7qzgy9ukmLP7HPTtq44s/PuX3dVyyelLqaH2c37oKQdS2kylAjr/WUq7kak5O3fsc5Ygzbcki
	V+7NbdY44AAhtFOCTAFhyXaEQ7n8G6lKXbMClBuVQG8rhJ6OSi2ua+jiuPaxKhU/5murGU9nMvp
	LpgduJPM2fGuA2o/xvWfRu/5aon2GIs0JxV/HVef8nvR9b220mf4zs9q/4iC9Is5ohMfVqJl7IP
	UxTumc3RxLwf+/2FOYWfiovz+Rm18vY4/liNYck+vPndrCSvzqsNo4urRI3ogWiVOyim5/047u
X-Received: by 2002:a05:6102:2b9c:b0:7db:383a:a9b5 with SMTP id ada2fe7eead31-7dbbd550868mr551424137.11.1797343294876;
        Tue, 15 Dec 2026 06:01:34 -0800 (PST)
X-Received: by 2002:a05:6102:2b9c:b0:7db:383a:a9b5 with SMTP id ada2fe7eead31-7dbbd550868mr551358137.11.1797343294107;
        Tue, 15 Dec 2026 06:01:34 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm492499e87.38.2026.12.15.06.01.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:01:19 +0200
Subject: [PATCH 3/3] arm64: dts: qcom: sdm845-db845c-navigation-mezzanine:
 add the OV7251 camera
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
Message-Id: <20261215-ov7251-fixes-v1-3-b7811cf701f2@oss.qualcomm.com>
References: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
In-Reply-To: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1944;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=FsYoiHBna69SXFZaBU/GyeHU7jg4c5/GBGubmXnxazQ=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7aih2l92/WgiIWH1l/s5rrY1tM86StfouzvCY11t85Wi
 n3v7mHsZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBEoqzY/wfP+XtLIuWs7pt9
 fVd9LxnxpKgX9WgxXIkp8juiOluC0y/zji132pqC1SH3nGJOaoZ7nXpTqrbWuCI+ybgtS2Ka+Qx
 H69w3bpHBiZ9z77CHqJlMPbhLduoZ4zdfN9y8OKPz5/rj3pmfhS0azy3xCLdY6xL7fF1XYtqCO4
 apOrsVZOUCW/Jju3al/NQ19flR9Fg1mF27PLVB9YRcpqdy01uVr7Offq6XiIzZ1HpBovDJqt8vZ
 7es+T+V5dc+lsVvcuJWHFY5vV7Nl79Px+LZuVWv9s00f/G25OqdMyUpdj5z/W+EiK1erjKzSict
 vn9Bl+xV0RRp2bJ0w4J9LnyG5hMuWUayzmtcy89XWrwPAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX62RqkVPPGK67
 PEyoZDNWh/C2ZXO4GLWPRVnECBb2NqgWd0zpHWQ4tOLbirsFPanDRkutbi+fwx5REQ/eYoGgod3
 KV5PCYGmbhulj+2q5JahhF6eD7MP1HPST81TicTed0bzZpy7hPaZg62DmRLoan4un1OEUGehid8
 FA7t1bXCYQoyk4qFScVngrlnppVGYVybAqo4v925tkvMvwPGoYojTaON1PIQgBOp/IbT4wPOGyv
 sC9s4khCHfNZL+eQvf823DyEZ+PVfb8om83lqzCajS7z09EUAuTHYgSsniD6az0Wga0WsRM7t6C
 4cE8jVdnQhBgu5SuuFoNPUuAtmlVRjM44rLtxVimlpJX8u0QwNM/wm1a9UoxOI0H65A4Zl2jhJA
 RZRW/euN1muRTw64cc2TVGo57qWzMCav3N28nOmZDMTaomVf++ZjT/5TieBNnUg6joapqxdvrry
 3gKIT7+HOZMe7FPoRuA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b214840 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=iTOT1lpNCEPZPS53HmgA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX7GaYUxW2+qY8
 KFCg71bjopId+FOoGoLkwBHuUTS4ll8xybvFrAeSx8Tttolf/zV9zBcy2uSNqFVzXrSMMamxGQv
 9ygR4NIUuoU3gYVEFpc8sxuLpnFiE7o=
X-Proofpoint-ORIG-GUID: n4xNqJYjQUbK8fKEnSveljiN-941kNt8
X-Proofpoint-GUID: n4xNqJYjQUbK8fKEnSveljiN-941kNt8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

The navigation mezzanine on Qualcomm RB3 has an OV7251 tracking camera,
connected to CCI I2C bus 1 and to CSIPHY3 with a single data lane.
Commit 80b47f14d543 ("arm64: dts: qcom:
sdm845-db845c-navigation-mezzanine: remove disabled ov7251 camera") has
dropped the description for the camera because it wasn't complete (it
lacked CSIPHY connection).

Describe the camera and its link to CSIPHY3.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
index 678a17c805f7..76d8d1ced3ec 100644
--- a/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
+++ b/arch/arm64/boot/dts/qcom/sdm845-db845c-navigation-mezzanine.dtso
@@ -27,6 +27,15 @@ csiphy0_ep: endpoint {
 				remote-endpoint = <&ov8856_ep>;
 			};
 		};
+
+		port@3 {
+			reg = <3>;
+
+			csiphy3_ep: endpoint {
+				data-lanes = <0>;
+				remote-endpoint = <&ov7251_ep>;
+			};
+		};
 	};
 };
 
@@ -74,3 +83,34 @@ ov8856_ep: endpoint {
 		};
 	};
 };
+
+&cci_i2c1 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@60 {
+		compatible = "ovti,ov7251";
+		reg = <0x60>;
+
+		/* CAM3_RST_N */
+		enable-gpios = <&tlmm 21 GPIO_ACTIVE_HIGH>;
+		pinctrl-names = "default";
+		pinctrl-0 = <&cam3_default>;
+
+		clocks = <&clock_camcc CAM_CC_MCLK3_CLK>;
+		clock-names = "xclk";
+		assigned-clocks = <&clock_camcc CAM_CC_MCLK3_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		vdddo-supply = <&vreg_lvs1a_1p8>;
+		vdda-supply = <&cam3_avdd_2v8>;
+
+		port {
+			ov7251_ep: endpoint {
+				data-lanes = <1>;
+				link-frequencies = /bits/ 64 <240000000>;
+				remote-endpoint = <&csiphy3_ep>;
+			};
+		};
+	};
+};

-- 
2.47.3

