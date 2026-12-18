Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574197;
	b=UvVyX71EmLkJO7p1i6/OLFgjoYFO3lfc29XwfzgK2Oid0gb2FlXSxlkk1mv0pP7/H/tT
	 a8qqLL8nYeNjKCmHi8zO/F6WXKspZgIFn7LBk04MvdIwYdRy6Q30u/d8wMiDJz+gUwC0N
	 x+1aPOHpwFKouHRTFphBBQ7mTi/Y8xAjxHUYQ5JCs4tiopgD2EIGw7iEg4KeVdLJYzUyc
	 ofpyAdsb9NcqTBxgnx+daWnJqsTdoMMHoQpxfbw6YP640A4HvEJMQlnHe0/h2IPCV4xcx
	 IEB6YS/Xz8nbF6mOxLfFHTA02OiOT6+Ewm1t/D6kuHt0PxqofFxcqCoQE8SM6FzEV/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qBNJBD2K87xLMDXwvJEuCsqnlu1GwCvunY8IHBidHU0=;
	b=2/TP4b1UqOk51VvWo+8C0lFBq4k1JAKOwmG2RxmZ3eNyC2vih/bbp+N9jathSjgzk6Cv
	 oZisjXP5iZiv/VFgWL9sHizuDKnGCuhq8TX9ZuwDR1q6aKhA0iyPPC7w/xh5BvtoUI2CK
	 Ig/m8g+dKfXF2MAGlskz6KXSSdbg9ZLpjnlxFDxtRkTv1dVYWQqayYMO+np/SFhoSPOXJ
	 Mw3BbJPhItc/mZBVzwtkTychJ+rLChxq0KuPMZYkTi35ETMLGuwsPI77lMmHpQZJZBx48
	 N6VPNvXHMYmSeus4CetFU1qN8KHTHZ06KvQkRMHdchlzFqj5Oz2ZtRUbD7NXHjtXLww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BSMbe4+1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRzE+W8L;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 912F6606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 912F6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BSMbe4+1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BRzE+W8L
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A8mW3608818
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qBNJBD2K87xLMDXwvJEuCsqnlu1GwCvunY8IHBidHU0=; b=BSMbe4+14COKQaWL
	KSEsPz08DJIQdolXj5eo7J5IVXjkLSdLuSmQo3nE6Vwcg+xuuHYYeWYCM7tjP6ij
	uFIt8qLzMJ8IMOPW1w+QiGeqmX1SHmYkW+cut7e5nzd4BlvI4DoXqtInPXP5aS+k
	vsAuuN2y0qb2bofBCvcWM360hnIsPL+PPtqg5B5xapyTYQ2pPHCYOvWFmvv2xJQo
	zxhebFwMS+DQg321O5MEEmsGwXo0qkT/Jtk/+P9R2syEDmgVSTrgHC9uYf5iWpo6
	N7iFaAS8e/Vs+5TOt3ltSjm5GYavZwvc/eiAs6Nsx1u25MECVIoVcR+lbe6hwJva
	Yfhxgg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp8esv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:09:56 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37beso403768485a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574195; x=1798178995; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBNJBD2K87xLMDXwvJEuCsqnlu1GwCvunY8IHBidHU0=;
        b=BRzE+W8LF7hCBgVa8WvGiyQ3GmINL+QiH6XXlhWXwnT7jvuVH9VSQRrxhw1PRNV2qE
         EyEfGevmqT/rwhJnmIxpv+nQ0wwhW4wcGA0nSu05d9a2r2nJra6utbSx4SjghGZypKvV
         ERzOlR2Ic1tIXDtxzVJRvxbDnzZHI72P6SqqIAsisHYiIsc1pfjXuD8MDOAvXugRKRMH
         NGTEwtC0d4+9izOP/g4Ow6TusPNYuX1GrmZAKCEhd2qvHAGqxQgbvZFR3gWGmydF9XaI
         ekMTP9lcBUZp+k1TFHZHiXE/x9DBjvMqPf4v1FSe1xKQWbUG7ME844DUanFhdASt39+n
         fECQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574195; x=1798178995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBNJBD2K87xLMDXwvJEuCsqnlu1GwCvunY8IHBidHU0=;
        b=ypCAuW6oCkwk+n8rQihlY5CSpix7kW5JlhALtoLnUld7Bt5P8xN9c6hrNKnO8ndFut
         AoKVM6EpotO1jqkv6WRCdlSwZCAbNImTc2rd0xGQBS7ZFDME6miV44oVKsIT5jQa8VN9
         5lKTK6cHi/dvvS2tvcFTwTqqPyMImfdf3ipai/5T4lXNqsoFHOx0ZHF6jiVsFf0oRl/L
         fT8QaZfjz9Z9M2IobqXms1Ar7VxNBQQOnKPVTgzk7pptuPD8XWk/iFcIMJ8v0AdnVbZV
         6SAv/DP6rTkkdEGrENBCg9x2v0Q3ElWv3+dGCMRia3vXHEkSzmWVpX3gyzxoLc65EfvE
         GNsQ==
X-Gm-Message-State: AB4q+uHe2tA/BtaQ/iJV2Y5kgc9k52U3ce4m5g+K82Fv81duGaPlXgON
	bbgI9TF7CWmAQoZTHCAvwsFutkFIaU1vV6WPdOpyBnxxX2YjjpT4P9Ls90WqjhNank34v7IVBPJ
	Ran6buep0UNW2NLi9jCgktuRSq+xtwlG6O68arSnevk3rYz7U5w+WNyP9xX5CkICtGKFS
X-Gm-Gg: AZFdTZdmPvhSbrRxMq2SDZhro8Zh6uLIJQ3Wu2RC6qNqsYGNEO6u5P1r9qc8lnMAYjF
	xeotzRoH2dcUMdR24N9RQLs4k0FESRikcMiaNa/OEDvCYcaV8lbbk9NhsHcY6HxR+gNar58z+rS
	eO6oYVytThtrvqpZwP15Hm0653+FsPgOJNnPlLdx9WOPSazuPOLQjGDsP1Hn+fkLLdeewcvOWfo
	b1/GiZWOqKJV8EducnO5HbgNDM1NVn4Es5eMMr9NqVv9RFSzB2U+SF/8NYc6NTdG3nhyRS4tMEJ
	H5rEZFq+9Ue4Wz2a7DEnzNDkPzi8Wz9/VrcnTkukIfG3NO2zF+RG6FsKHKQdCvLTrw0c6i8kpRJ
	7jcFEcbriDdrGyWX3+pc3eART6aWPnyybrECaY+8AEYaPD2wWyTy0Bl1EQyIyKE/7+PLUYYBShe
	wP+WF3eRNALrsjZPlS7kObHnSK+MKOlF35oEwJ1klIoFlHLNvXWGdCpncb04KMHSBBrg2rbnjl
X-Received: by 2002:a05:620a:2941:b0:94b:939e:f7b6 with SMTP id af79cd13be357-9504d8f861amr248576085a.18.1797574194909;
        Thu, 17 Dec 2026 22:09:54 -0800 (PST)
X-Received: by 2002:a05:620a:2941:b0:94b:939e:f7b6 with SMTP id af79cd13be357-9504d8f861amr248572285a.18.1797574194383;
        Thu, 17 Dec 2026 22:09:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:27 +0200
Subject: [PATCH v4 06/17] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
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
Message-Id: <20261218-msm8974-usb3-v4-6-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2147;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AumQsUiLwdMjTH5/aI4sAzSRChMA+p64GPiW8D50LSk=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bKOTlGgV+hDitdOjfbmE33P/VnxkemO6f8OO9XfEng+
 BNeaZ3XyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJVEhxMPSsfp7RJ5Eg2sgp
 FjZhWdwahwK7wsB5XutOSvYI+1xKkPIKDTg9MeSpdf7hnz1Kl2NPRr/tOzGRZ+auDfdVfwr0z9f
 vKj/X4sXLepHH9Dpr5N/Kw7uTfgf73a1LYvzQuvuT5V6v/32vpxzqdvZhK1pxR3/qS4lHfAq7Po
 qoZGmlfShbaRDYWGV92LpYUkd62UnpLxN9NNUL5j490NcVd2izGuP0k1fLuSZP8LQOSWr1qpLwE
 PXOE1ELapX7vemxZ2+zjdd2cfWWJQJTFB5vcGPvkb/56XfMj21sM3PX2Mmf+1wlxL02PyPmnNV1
 a+2Posvmf+D+cNJGW7NC1/JX0VmnBS36Z76/nlvkYlMNAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX8Kq83VaVemqK
 5+P6t5x+DIuDz3jW3wk/ICi8tZuZzhQ6ABFqCTlQx0VeAjgcW7hSvM279UGoqydJYja8enx0Adt
 jO39ExHpFDTsB64AEpjdGdvMoi0/sr4=
X-Proofpoint-GUID: oj7-cGL4tOx69_ecaTsTCUG2RAhZ-Q3Q
X-Proofpoint-ORIG-GUID: oj7-cGL4tOx69_ecaTsTCUG2RAhZ-Q3Q
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24ce34 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=FVOrAvXCT-HG6WED1IUA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX+uyKg3AD4dzo
 LODQToGniqOLL7xWALj9QLFQB5SrraJgUoduEseaS7Gq9+rmiSCRxfGYbBXfdG8Ff+4GpqqqR2l
 aXjoG1ONxd79MJ2+/D2oUx1v6d0j3KjVpsEUecNg35YslbafcUaQcFtqO7R/v494GI5t9FbBIc5
 bhVKUcBd4pen0YYMOE3j/n1j2/U0D/D8mSa7mFd7lSo2xKnowMhW/WaJUbPzc1Zhxy/UHEZWaWc
 0Bp/pb6HnUvaquhEE+JBAsO21yupvf+tstyv0COjPYXkxNC0/TekqaTGkbq35uqX8TnJTa9rVhU
 cfRjKMDgV4uvq3f3dzK8Q+THWa+1w3zVOhcKXv4GJAvYlbzhzFWmTJpWonIs+SES8DptXgfARws
 OZCXUgkp2f/4wR+WWnFIjOuCS5uCXQhwgXCfmQicp89BYxbUru06DRT9iz1DqxGJ0ECxhee8kKW
 NVro/o68gypvvgzsn5w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024

RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
drops the override enable that was set just before it, and since the
switch to FIELD_PREP() the equalization value is also programmed one
bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
override disabled.

TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
for a field at [13:7]. It is harmless as the amplitude at [6:0] is
written afterwards, but fix it along with the RX_EQ one and use
FIELD_PREP() for both.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e3b1e7a1666f..ede53e1de00b 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -87,7 +87,7 @@
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
 #define RX_OVRD_IN_HI_RX_RX_RESET		BIT(12)
 #define RX_OVRD_IN_HI_RX_EQ_OVRD		BIT(11)
-#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 7)
+#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 8)
 #define RX_OVRD_IN_HI_RX_EQ(x)			FIELD_PREP(RX_OVRD_IN_HI_RX_EQ_MASK, (x))
 #define RX_OVRD_IN_HI_RX_EQ_EN_OVRD		BIT(7)
 #define RX_OVRD_IN_HI_RX_EQ_EN			BIT(6)
@@ -98,8 +98,8 @@
 
 /* TX OVRD DRV LO register bits */
 #define TX_OVRD_DRV_LO_AMPLITUDE_MASK		GENMASK(6, 0)
-#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 6)
-#define TX_OVRD_DRV_LO_PREEMPH(x)		((x) << 7)
+#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 7)
+#define TX_OVRD_DRV_LO_PREEMPH(x)		FIELD_PREP(TX_OVRD_DRV_LO_PREEMPH_MASK, (x))
 #define TX_OVRD_DRV_LO_EN			BIT(14)
 
 /* MPLL bits */

-- 
2.47.3

