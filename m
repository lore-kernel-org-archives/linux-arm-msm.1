Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528656;
	b=sjY1L2HLpg/OmUprlx3xhdA0wYS6OO49gk0tIizSjFRafkpyu3skIcS72laLT3MZU9PP
	 iD5Bvx/vGyKTXmDdQGM905ZbfFyEWIHRhrewRCbqLoDyjyiTLF14gFet9TNj5DaH/WREH
	 nk3T+8b7paQ3reSK0X3VIWt1q3ejvnx9K8fuiT5hzyvs/MZA9X3Vr6z7tAbRjUkwbz83Z
	 BfQxoJooOMVs1jRQyW4YFDaseVul51DovgEw6Jk6JSaGUDzf3kS+ZGzYS392TcN4ur60x
	 mEaiNHfnljQwUyOWPFOBQZW2Kq8Mw5DUKwIzu/xF3nDrBgAqjlbgYRkjx0dZY7tf80w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
	b=PxeLIL1S6zDaKlZjPRT8aU8glmhPpGvvchIgdumyE2SVyZdohikcOKaYnxf/wCpGtFWF
	 qjpZNvdbO6xTkwxjVWnO29K1Zb4U7Wc98NWXLcioOEioquicdXctt2oCwnAut2NsrGBuL
	 xg4oygJMORFME7yItGkcZmIrt+xBYES22TYjGMEjsG6tLTDtEZaHqhKq2/FlGe30Qfz4T
	 aHSZi0L9ekr3A6Fj1++W9/F5XLYdm7O5wzeW21d+8qYwUh6hYinzpWCZvay2CXX9jkMm1
	 eIaiJTJ1sVUJsxCApEkQHPMWNBNpyDJqvCCkgpCNemKPtbDrvulQNlLMKjS/xUEAK4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb097LAR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNkmYWqZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5700A606A6A4
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5700A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb097LAR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNkmYWqZ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8WrR4068220
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=; b=Sb097LARdUuF2oqN
	Mu4DECd63sesNRVtZMDcwRoJ3KTW5VAtSlwHQHBi42JsYY0zo3GJeB1R/Pl+zdhN
	7nYdVxkxRKTC5Xrl1cYpy4hrPugSKrN3Lc0d5EJl3wm6fBXsHmVo2P49bXB81aTE
	gnZr7ZB8Xhlwza7+Y/r0jg6RwHAjcKYq3iYDvElSomgnUqIXHjufit+i7u9OcUEg
	YZClYbQyXIXy0NlZ0B2RXzq3TWZOVovSG+OECWeD/rOaxjihCw1+xM+flUBxzdjy
	v67OZqZdfGEEXS2czqXCmuOkcGHeTpCrPlzETfxQWGGPYDU6+5JR4vliGCwnOwP8
	Zxd/lA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yjfrc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921d44e2cebso12736996d6.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528652; x=1798133452; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
        b=DNkmYWqZkgIAx5pRWIeY30DqRrurtlUrZ+xyXfd3DzUHEhP6ZH5M2gta7R7zFGi+gN
         HXtV3ygk5q/oK7BFF+Mj28sokh9bE7XCv2K+A+Lch9WbFCQMclDocNNWZQnwrtts697K
         YKbaGWuS/ToZZlWm96OXcdY0uUsLij1vbX4d2vMqwGsC+Jce/rDGRTT5lo+ZRGmvZqYe
         3C6+r3g2G60uk24RC8Tulo3NejkXhFT5QUizbNaKQ7C9Ymsn7Ql2YByY696aJLhSrdrf
         Q0iroPSnPJBS/9mnF0n/0uf8HTUad1Qw/cY/ULGApnJhSNLO3plFwlBzKJsN8ZvM1bNx
         eiLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528652; x=1798133452;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
        b=DMBgMsb5PZGwN/nA9qN0Z86hyKXWcPy4Py02Ej2O7g+gFDk+zfwo1CfTxE+y9yzKpL
         RwTN7Ffg0FPO7G3U0lLdsZAxMhKz4M7cJeV2eaw7jFxwUIScXhjWjQCGT4OkcOTFVRHb
         LI/a5Wq4ufscwwbbZYmmiVEapYuETy2mI3wk/RLSl7Mh+PhRTVpL/Ji6cKzj+UxPJV+l
         gl3GbiUX9DtrEjDG28iku/Ryc+D1cxmRliSbapWVz0c7ubSDBd9Cv3niVvr2w64V6FO1
         UAtnHXrbzgr/yTyYtty6jpbCBLy8gvdR3H7PR88mXYZbpjqquoRF6zbw74OBRr+JtOeX
         wy6w==
X-Gm-Message-State: AB4q+uGYUZg5iW3w/bVs7cqGMmNn57G2KOhrgqZt+D05zvzCzH+Fqsg+
	CJKNTShYdRLtdVeXub7iXrbc0/klJ1+2CvRnjz6ILuRQ+aongjvFMPYTJjLmCHWQ0u9bP0Y7xMx
	ArEHynwoZlEdbNmOC5vQhsKsyDIAFaRJd/YwluiSLBkryuFVHyTBKv0k39nWpK/P6YJYV
X-Gm-Gg: AZFdTZfSPfU2gtUEPFhjLDImlqDLgH4m7W+GLZTNj0D5yfgLaJekBorEWlUYXQtsLyU
	8XlLkkrSNjkyRDR7AvDjYR900N3KU4ZE4vQLDVyGKoV/oACYlSBWmi2900jEWNdGnzLaVOITPGr
	yr9kXKJdeNRLnzjCIlAMBTp+bTFp/iCCjlaREMIjuafjjPaMNPsMOxHljHJ+ozJ3i/HQo1Hpgei
	sqarIMOgCDC/8f7el2Gs0nDNZnkzTzdXWg8qsJIdLDtkQr02utYXZ/1+NrIbijlZWWo4gUdW1nb
	qhhs1hXTUw52EUrAYda6h4ZujtjP8zPBGFfQFRIRIyPqUeePEM6HPfSickDpLNs24hp7HfHYJEr
	x4/507TFbjKoAy418DUzFO+k9sehw6NHf6uwNDeuar+jK3d/2qQ7J2N8Qzl5SkWB95sX6ynOBH1
	XLnL34DJMIfa3v7CBXQ9YgLkvVEoPIdLM72OUVSJWCg2a30ZP7oT+6V/zBz0SH4bv5oP1IfOm0
X-Received: by 2002:a05:620a:f04:b0:94b:735:c04d with SMTP id af79cd13be357-94f123dde28mr397721985a.56.1797528651529;
        Thu, 17 Dec 2026 09:30:51 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:94b:735:c04d with SMTP id af79cd13be357-94f123dde28mr397712285a.56.1797528650807;
        Thu, 17 Dec 2026 09:30:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:12 +0200
Subject: [PATCH v3 3/4] arm64: dts: qcom: shikra: Add the uart2 sleep state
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
Message-Id: <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2054;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IM/ZrGrZe4Qc9STs0G+9XHjNyE2o5KaxNO0BNiLrscg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw+TyeqWA9QqXrKdm7sEodg60h4GDHyb2nse
 268wz0WoeCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPgAKCRCLPIo+Aiko
 1YFSB/9fvf1iX7snwtbErFyXa8zjMu9UT8VSD18wH5/8YHQENcKSoAcPnAirIj6ssSNGSSuhpAd
 AYDdisn2LMiox86bHRdS4nY3S19Ma82qQUVIDPVrw1PPtDk0l7udG1wJqAF4Kj4GxJKzgMsqXJ6
 2ufGEsPGa6ZwWq72XVWX29zsCDkeA+OutQcIesm0CdS/+FzpYSMvQ2KqAsu28/YHgYQejGaESI0
 LHYTXY6tW2t+KnIhHEAYpsmVRQ0+u8Y7ugLe7sTg9W3oaC61uBWW02Jei6f6qLwql8gZPp/VpOU
 ZSapjn1CKCuhSLLpbjdceh3gEIOsCC4f8uCe/7hWQ1sQAwGM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b241c4c cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=gW_0erXYIfWoxU0kQ88A:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX5lWPVtpwCcrR
 bOLNPcwXPjEvkMA9+mQUpN8+lsN++zDNasFAKvq6YFRAn0cV3PBi4nZF+8Ceu9UflR/VXMBqHWh
 Y86WsCnc4d84bx37IkS6UE7jrbx4z8s=
X-Proofpoint-ORIG-GUID: -jAfjYY7SIBJpDQFqgSRWrPPDrjA1Lh7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfXzH555WjdCiHT
 vfV6l7rc+DNzxm9As6vtz0VGJVHFTY1O4A+ategmbgt+9VRy6HcWLPNFpZKhCxzj6nGf7taHbxB
 cM0gsmkR9o5Fn0HojACI+h3bRj3o54OWBJGpMYpcs67mk+0Xj1pxlgE7CIZW+JH63ztoqb+t6LR
 DEKV7xrvCKL3wqc6kSov2VvDYlGw4G1LKSQ6fiv6UOPvWIwhmLPNvkSOcLK++hY54aNFPGQvoM8
 0BK1eMzJ789SJJwtVuv6goxmbwoUeA9ICOiKnj5lZ9hl/HNBKndLCp0fvQSosIjcjTi85cha50o
 5NTMckjARHjdfn0XNhollyVBQtFktL2AYL8m+2qVJQmo8nUcSQWG8JS7UxOqRNQusJ8oQQ029ME
 kXWOktnJTskWM0YXLwLQWNjoycxjxQ81BYF1uzsS2PVIDT2DZox3oXkilS3pWniBYSGSQt39O5S
 76j15tobvvAnGkI7hVg==
X-Proofpoint-GUID: -jAfjYY7SIBJpDQFqgSRWrPPDrjA1Lh7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

uart2 has a wakeup IRQ on its RX pin, but no sleep pinctrl state.
Requesting the wakeup IRQ muxes RX to GPIO behind pinctrl's back, so once
the port is enabled it would stop receiving, as happened on RB2. The GENI
driver now skips the wakeup IRQ in this case instead.

Add a sleep state with all the UART pins muxed to GPIO, matching the
Agatti and SM6115 boards, so that the GENI driver can switch RX between
the UART and the wakeup IRQ.

Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..96bde9296bdb 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -761,6 +761,36 @@ qup_uart2_cts_rts: qup-uart2-cts-rts-state {
 				bias-pull-down;
 			};
 
+			qup_uart2_sleep: qup-uart2-sleep-state {
+				cts-pins {
+					pins = "gpio6";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-bus-hold;
+				};
+
+				rts-pins {
+					pins = "gpio7";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				tx-pins {
+					pins = "gpio8";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				rx-pins {
+					pins = "gpio9";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
 			qup_uart3_default: qup-uart3-default-state {
 				pins = "gpio10", "gpio11";
 				function = "qup0_se3_23";
@@ -1714,7 +1744,8 @@ &clk_virt SLAVE_QUP_CORE_0 RPM_ALWAYS_TAG>,
 						     "qup-config";
 
 				pinctrl-0 = <&qup_uart2_default>, <&qup_uart2_cts_rts>;
-				pinctrl-names = "default";
+				pinctrl-1 = <&qup_uart2_sleep>;
+				pinctrl-names = "default", "sleep";
 
 				status = "disabled";
 			};

-- 
2.47.3

