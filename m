Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354914;
	b=YUkzxWuwo6oA/+nduVtgCTRwPhq1qXya5rIpdCdDrmu0ZDz/J10sjosjXMNq/bcUX41H
	 6NTwHfSjHAbDPFqnTemQYjksnZ6/EfZ2U7l0BTsW6fvnVB4eO4F0r/HmNs1jlvFav/gi3
	 z6lGx9uXsGmFycpQ8jEtUo+Y0E7pKEFd8W7Ap/CSknScg5MjMGETEYSFbbKIjZi+ubeQY
	 p4OvRBLggiTNup45usf0AO3MR8ncfqo6RgRNVPfhYyNTwzgvkEkXLSn6kKqAkTJcGrVx6
	 wBJfkfSmu82c9l6/c9Zoyj/Dc7WbR9ESbgASGKWMr7kZ+IQ8gnBpUZjjieZ25gLpNLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354914;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
	b=EOBI7k27B6JVQpcPiXiZM7gzj5R+Qz0Bp7UzRwgZcWJSJUlBdfpUybVQmDiznNTWhiIQ
	 FT90SimQUrkknyvtqJLz7zFtl4cmvQ7SEh5YP5klJ1iYJYF1V8ig1nsOzuC89t95uCCFs
	 D+a1NdkQ1BABqrlVmpkrGhzAejXADEpO7Ul/B0TpDIbXZQOIpk1mP+/0ZKfVi0vIZOlJx
	 iaAnCPpsMO8Sh6iIvvE82o+GFDmguh4hvDp18hB2vy4H/QSo/xMCdea4Md5UtF4hQRUnC
	 oB1jdnfT5ptRF+r0rP6YL9YkAh87ILMsldtAPEsRueA731e5tWV1tupDPTYeyjYWHdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fFJbu6oO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YHjDXQUd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AF8C606A329
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AF8C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fFJbu6oO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YHjDXQUd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwK2T1406954
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=; b=fFJbu6oOWffMoxDf
	NHC3pwrjGObRlirSEz23C8kIWKCuSxpvEBCQH/XZ7Hw0MvJxJYWdovU5HwIilRTt
	2bGon7gHPExSaY/E4VVJybdMv+vTJSn5ZhzzhCgXbxunZo7G1Zbgw7KT3BOozBJg
	PLoe1DKDvRQAMt/bKWnM3CSwTnoCHfPz3j8rYvmj+OO0+IH0GolqkLM6szrB5Zr8
	wbbKB75rFJQYEXgYiJlMoLMfPp7uNBNYdAQjdvrz5fcn5XP20q9OQRzP7ofw0sr+
	5MSQZ51rlkWVMPQAT6G8w9eHX2mdOnqhW8GKJ3z0G9DMUaslUah8bmQvjfkqMRQY
	+UyHaQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0b1sh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 17:15:13 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7db2b6d1803so668312137.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:15:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354912; x=1797959712; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=YHjDXQUd1shA/pmJk5y/CSEE4mXYc4XVNs6ZH6cQz32L+CbnRtMnH587bjy3vLICPh
         2Dwz0VLVabAWF19lXs6cMiPukzKjE81Cs4RtOoZi4j96Mo9Ly7K+LG71hNyWKBEW7c/8
         5wSFW9AS0fffJ9zic3OWYZcXrEHgCZ9B8xpjSTcbMhQz1wh+ueM+eMch7hLdaosWeBxV
         V8JEvbq3QzdLWXnFUzCcVcLPD0Sp/4L0A1ScrxEul0kmU7oyf6sjyUdq3sGJgzLYLDuN
         xt+OvTVreFXIO9xnVClwE7idiemAzgPduIZ8f93lYlQLJlbY+0rWVE7lFZlNFmfCsEaH
         OCdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354912; x=1797959712;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=idcPlOOx1zkubm9m9SkgO7/8KO4VBnPm0cyRE9Ej43SiOcHyLN7DXQaeKkheFUDdri
         9g+VS1sWLEKejGWDhBl+E2wsx7TxI/IGb4T1vo2qdKArEd/25OuKTIThzian3YzP7pcr
         Nrc1WFm4Xzomhe9tXVuj2vbklPcs5RyexSe0yfx9fj/TNYBy186XbJWMxwMjByuRmm+W
         eBdypZzhiRY4tQCARYveQhukW062xs1XC1EIrVI67hyb7cVMzOJ800QZgsDv1kyLzFK0
         go2XE8jmroH0bnRtVwJzwvnjHkAlqXJKtt2W+w7CzQ2wkHpzGpSTSFPYwdw7GxEBuzDT
         +0xA==
X-Gm-Message-State: AB4q+uGo587PyovbVblSOAYt8eGdYEaIugX9zi8AC3PCb7s1vM4D0VWz
	rlETIRvQuKJ0PIkBg4fLre8ZrS9uiIO/P3m7I6NzH2hf9yb3wtEc7JEBSiaO46G6uzn4uel2Wd2
	C43sE3q8Bv9q9hWLbVwQul/+LFAyvvNfyi8U605xdybShjx/GfsF+L1Y2sXf5PntUqJlI
X-Gm-Gg: AZFdTZeD9E9gbwM4d7gnpiEgwUZBCJclP0RGlIur7xOxc6wiJjh5ZSgv9pjm0vz9tfV
	II5Lt+QZ1QC17H3x7dKXLl2OYOo0Kip66LXcgazj0VFXsmEi6JLIdKOaHfffWpWm4CG4HJbUW2X
	am4hhDMWUETwcHy/LhkY45JVski6UYCnbuDY4Yo/9pSi/Z4GZOQeMMVZ7LzEIu+ZdL0lv4i9J78
	csbaxlySlNO1HmeYLbyBI2Ntpyst2uMeuGIFpVq68hp7771fEGYdkbKK0LT9tK6n59DhzeQaibC
	OaWPMqJQu2vS/bdDZfAyrpADxeztVWRMQnWxIxqM1NGU67HRafJFsy+ZfilIfFFRW9M7khGN7o7
	eCP9SIAERfzkp9XA9+oYprwvFCO202DTihLIVqOL/uYp/M3/nnU6T/idRFDGRed1WvV+SIc/6fA
	+Z0OdOU+vX3iXD6t0VuzqX+LsPPtkp7gUTVW09xuZXaxM3AduLeCBtiPABiHkgtCrFmS3M7H76
X-Received: by 2002:a05:6102:3710:b0:7db:1828:d61d with SMTP id ada2fe7eead31-7dbd027bfdbmr89050137.8.1797354912120;
        Tue, 15 Dec 2026 09:15:12 -0800 (PST)
X-Received: by 2002:a05:6102:3710:b0:7db:1828:d61d with SMTP id ada2fe7eead31-7dbd027bfdbmr88983137.8.1797354911559;
        Tue, 15 Dec 2026 09:15:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:10 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:48 +0200
Subject: [PATCH v2 10/14] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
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
Message-Id: <20261215-msm8974-usb3-v2-10-355309fd8af2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=985;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lyC/RhXq90tuneKyFvDopgAsaWNG76MGyNpf7nniC5g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWHaonWE+E/XdX45I83QNaCV3Foo4gqDzm1d
 PRgxAfZaKqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hwAKCRCLPIo+Aiko
 1aTKCACLMyZO4gRAPTIkznKj5tUkrmwXTprcyFUS0s7bzWYkvbSKu+hRci9kOEo+ZSAhEs/7Ga1
 WYxnyT2yjGAeSGZI9IM53iCvWL8M9EvtTwMEiG82hPtw6tAWisGBVJ/XFH8zwqN2Yg+ZL/ggoG8
 FrJkVQQcrYl+YeTBqAEUH2CPrGR/yRSh9MdBTklwj6EeJvpvafDUyK8fgz1oCYWxhPUgXmyIO7J
 vyV3wazv6tnwt5jA2OAgksAqFXcRISFsVx4MzsguHW4dJNNNejppX5jS7JBJ3E2cJ06RwfuFXJZ
 pfyC6GtXal7jXz9Q2OG9+Bw0eZUfMN0BOamUeJGIe1smpzSU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX3xfAX5Jdez+9
 TXSf2DFRhvOEW14lA6rs/2AckYPx7g1nixBMIQY5hBBhEKKB291z5dilJZxx/snQp4+Lk3gRKwY
 UpuovO2+AlrrbPcIaWYEvRT8/u0Rvt0Emc55ChE6fsogW2CdWT4hF1el7v1KC+Rv6OBsu7lF1su
 4JWg4wF0JqmPrBuf2aKjMLNaJbnfUwIghnW7aEB+w8w0m0Qk4sQIS0DAfkBmnsySyznpBITHb5A
 uqoYDVkAutRmjHTNZdODdqs0ipXiYlsXfVoTriWuMLBbIs82U6dwZL9ju+/RBknh06+lrFls2EF
 hmL5bypVW/PBx/uYNDTG6F2fyaZXBpM932tHyd20ZGVu3pmFG4ZR55ElzSfwwGhhtQpIk1ascLd
 ywWKjNz43deKLfdfOmZyCeZ4WAhqOtiZmGO6A9yUN2o0ELpBtUIVt2oY9KJxjcIJc2rlqoEUdJ9
 BBAdJaRlrDI0HsmuHHA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2175a1 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=aV1aGLs9sWuR2ZrsAnUA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX0NdhhGQzPcWr
 6Z7sqZNp4tfThx1nkqzLbI/4DwCbAHOk8epmRVXchffn8nzWItc6FFwR0qFYUgZX86Dxx99yeGh
 cFDFWmbyvskv0WydE44hwyV41EG1VWQ=
X-Proofpoint-ORIG-GUID: worcF5TyDen7v4bnEqRdhWUFTUMmlZ7v
X-Proofpoint-GUID: worcF5TyDen7v4bnEqRdhWUFTUMmlZ7v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068

The SS PHY nodes set the transmit de-emphasis override using the
undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
allow. The driver now parses the documented qcom,tx-deamp-3_5db name.

Switch to the documented property name.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
index deece92f610f..a937271e71d2 100644
--- a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
@@ -59,12 +59,12 @@ &sata {
 
 &ss_phy_0 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };
 
 &ss_phy_1 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };

-- 
2.47.3

