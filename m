Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222553;
	b=Pu0SgEuQhuC+8EAFmeLLT2s90s21fIeVbAkPrCSdEliS9vgGv3VlZktqiWG0XfHVi9ck
	 b0NKiB5DnGD7EkPJbywwOg+8wyl7gZ6EO+xE7bB2blXqi9SvWH1qspBqJAsQhS+gsJZFM
	 drJsUKt3NfMxjipfjYKyHpT3tY4cQWO9XUFFuzKGjTvZmYlvmu1rxLeKyM1Tj1zslXow4
	 NYY9avrtehRxwdX8Z621V2OZLOnwdVW6wQJPYDepDhbTMwT3AYfIt93WnjQwKyHIIAKpU
	 J7XcJ9w4KKmOA5MMOJrViWv2FMBIVTGB9B97TaK5+qacROYl61maQd+1QKYRYYNC9Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222553;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=;
	b=rOEVlpSgb805LHBsOqFe21D7mET/DZIZO6Is6xqUE7Jyr3FSuKM/z5v7s0eN+a9nT4aL
	 9ImBsmeQAQtLmlnVb0GKrBnOXoBpkVIe32tqKbTP86S4GbMmCkVvAv2aIAx9s3bnok13P
	 Sa/Ki7mGvCEQlt5xULBBnRycdA547k+zrNoY1Er66vHcKMOEjmd6QnrOi5SHqB8M203+7
	 w3ZBuokgy9DU9n7xuKR3InCf0KIuyMv0ayYszIdBpSCg6aEf52CKBCnC1IQKEclP5F+Sz
	 a6dSQrOfDIQbXZ+8XtG2qnJEE6MTjZrJJ93JsLwVJks2HiAKkYYTGow/2P+oCK4ZqVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B58VC6cb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WL/DoY0b";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFDA5606A682
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 14:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFDA5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B58VC6cb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WL/DoY0b
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQ78X038431
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 14:42:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=; b=B58VC6cbIpK4G9Xu
	EoJkjBxcCbNMrmJlT3N69tE2Xtg6neQJB2ckr6hbw5zULsZYpd2aStlQx3M8Ge9Y
	cl1yBVxwGfj94n+cLA+0W9xTAP21BR9rYgg3IifaCBnCn6+nYCxlHRetrgmYkOCH
	58f4R0pawipR7DgjZCq24EpgLymC5ojNbHLS8pvp9/3HxblX2QxDmCUy9w/OdNTx
	sm+jO/zhwPIN77oJ1GkBl9cEt9Y3oQE2Y78aiW1xpV2fvThicbWAeOiLBSe3oG8E
	Aj3nS7xDPnD6lj3V5r/MwggfSJqsDMWQfiqzz8OUAASpUeJb9KMF4HWlueMJNZlu
	R6s/zA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx134m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 14:42:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso15428230eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 06:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222551; x=1796827351; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=;
        b=WL/DoY0bXesDIS9MQYJb2nXQ2uRss58ok61MSd2uK9zexDPQS0nFfzbwHqhbfe8l3h
         NTAnhLAYKFl+CyPwWGSjjTj2N2NcL1plqWBbd3B84yPtCsyvRhJKCED6J2Of5/I8ko/m
         hTG3exZz7tF5qmqoPI96fQf/lA4SbZBY4MxRheptQM88cpUgq9RDexRUEfDPsA0INwfZ
         VnkMXK68/2Bv89OnA+eY7Wi/nPcoSlKDMwesPUzSnIZxmuiRoB4lPl3GPMJNSdkWlb4v
         ZoBiRIvyvuHH2pqvYLfeqOpt8qEkjHKxZH58rYXS6lfDX1WlRwp65Jj8uQ7kMMfwAeIV
         Isgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222551; x=1796827351;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gY3iuEKGIt1bsvUfYLLEe4Hfq1K2z+JKjDhWhugZdPs=;
        b=OrQinZhMtb0ckooeVf7/cQUxr2353usQjZ5fgQqwzrKABpZxlgT/jySWyvpNIO3XsX
         i60fau5k3M9myg9qotGmHHN7OJU5XddvXPKiND87eBovIniQciezKYmPD2YBcMUU06fT
         3Y+rixT082PJcT0RqbJCtLv9GAfpPd6S5LizMWaukaV0h3D+ID6AwqWCbs9FMDI4Dkmv
         h4J1SJiXqIzZ7OHoRlYs9rk9cpSAQiR1idmqR5Dqr54m7Ak6qP/mjFCHtUzFZfhKENUH
         5IxucAZZJEPNhg8uS0vfbeBwESw2eig+9xxup4K1dEdn8kjSxCbuqleivqjv+WJoBWOU
         Sc7w==
X-Gm-Message-State: APuU4Z9I1PjD6CFvbkISwb8YZOe7WP5iZglmJO7nQWI1R9lDgQ7Vrapv
	eJyFeASsAMQ/drJD1D2Kx5B/89cFYO+owZQkhUWjfPrMtIAuPLb9ljCRGVzj4wyrZ/bnbuYRid+
	yynw0ELgZyUDYlDWdDZRcwUTftKaS7AY5vxXtSi+GEca4UNJGGOqK4GTOpeC7xbc91kiP
X-Gm-Gg: AZFdTZfu6bGiDH7BRMqfR9vtolkpbf0+FNyiFRQ9hEO2qaiA+0HN+l4079AL1iU1J0L
	k5iUQQI2AFUNireM1X2uKtBfOmtgFf6loJCd4o5R9ZJFPNQNjY0RuEgTuM/qGgJsDCjr1oR3HPu
	N3t4X2mGus5zWIZmDgWbaSiTy04aobL9jcqtZbJriPsuzIgt13OvnMTFE0L1N0yvtacF5Lne4q0
	wU62Ut5P5mNnRzNhs0StMhIhZe2DKYvQZOW9R14TaKcF2QcKswLobefhI6izIKh2KxRZyCnX1wD
	tZZBl5JuRj9vDwnFimp9VB/e4nvqWta6nK4aGxEW1lfftq+RgHsppPzP6Jt9AYQ+5x+NQAIKE5h
	HYX02z6CB3BIPMi7xk0vBlgaS7IoDTFyX2CUsefZeOxkISTBRqkUqB8JcG8Ff2xpzC924/vqFz1
	4QZYy8fuUbmY1D2yUq6zIUgN1SsVNM17z0iCvQmC8M7avtKkklHy2SfAWVo8w=
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr28221666eec.40.1796222551351;
        Wed, 02 Dec 2026 06:42:31 -0800 (PST)
X-Received: by 2002:a05:7301:182d:b0:386:b801:cd06 with SMTP id 5a478bee46e88-386b801cd3bmr28221626eec.40.1796222550610;
        Wed, 02 Dec 2026 06:42:30 -0800 (PST)
Received: from hu-hangxian-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd40c5sm147714345eec.10.2026.12.02.06.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:42:30 -0800 (PST)
From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 06:42:24 -0800
Subject: [PATCH v26 3/4] arm64: dts: qcom: kaanapali: Add camera MCLK
 pinctrl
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
Message-Id: <20261202-kaanapali-camss-v26-3-1b7285860a7d@oss.qualcomm.com>
References: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
In-Reply-To: <20261202-kaanapali-camss-v26-0-1b7285860a7d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        jeyaprakash.soundrapandian@oss.qualcomm.com,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
X-Mailer: b4 0.16.1-dev-17221
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b102e58 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=4Dwyees-64n8yO_2jeYA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: Ebtm8Apw-vjQ3ohc9GJnam3OqvV5cab2
X-Proofpoint-ORIG-GUID: Ebtm8Apw-vjQ3ohc9GJnam3OqvV5cab2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX5uRKnim+XH1V
 cjP7r6IL1ICINdi/QtCs23On8jzEcHlt5ZLanLMLZP/kR8fsNtsKWa/HM/vfLK0saHrPXlQ+5Gg
 niRtQJK5sCxtK32uNSI66SNHTuxYqD8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfXxsrNgdiq6S+P
 oBuHwcBcRnzUrowxulsWaMxdjIT1ztDKP7i7jjLX2OlPJBMxgkHzZsu7GfupVXfEycvwYIApMMD
 OY6PpB7Lo4JSsA0XquUC2D2+yaULQalKUKC9YJzjADcQZb1KGrd/6CnGiY8yS9h+G55irhFo4G3
 xWYdcbdKb37GPjiHBIdWBakqwJyYmUWq5Iv1rvtJFX+OW+keGAszl4O4BHW1u8MaLnCnUCEpiOQ
 /IazSI/rtI9oBREEuh6O4IC7on7CLLtIGOuNN/2PGD/E4rrHgUm2E9kFWPAL/S+ZWOGbm4Hg/5/
 un3YIG8nYI3RX6LKNN85j0ZFsB5cEBylsa/j2h5sVTZIcySUFWLyilt0o2xHIxz9GWLUo0czJZy
 HENDecDep0E4Jl3ja1t8l4rbLcgLfbxC5l5LHSrALVPH/niP9vpRRqJe0+KUYDuEnyj2r/uhFQX
 rf1LLksEP+jhcB3o/6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020058

Add TLMM pinctrl states for the camera master clock GPIOs on Kaanapali so
camera sensor nodes can select the proper MCLK pin functions when enabled.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kaanapali.dtsi | 56 +++++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kaanapali.dtsi b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
index 382939c33915..a9f63bf6ce42 100644
--- a/arch/arm64/boot/dts/qcom/kaanapali.dtsi
+++ b/arch/arm64/boot/dts/qcom/kaanapali.dtsi
@@ -4663,6 +4663,62 @@ tlmm: pinctrl@f100000 {
 			#interrupt-cells = <2>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio89";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio90";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio91";
+				function = "cam_asc_mclk2";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio92";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio93";
+				function = "cam_asc_mclk4";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk5_default: cam-mclk5-default-state {
+				pins = "gpio94";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk6_default: cam-mclk6-default-state {
+				pins = "gpio95";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
+			cam_mclk7_default: cam-mclk7-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <2>;
+				bias-disable;
+			};
+
 			cci0_i2c0_default: cci0-i2c0-default-state {
 				scl-pins {
 					pins = "gpio110";

-- 
2.34.1

