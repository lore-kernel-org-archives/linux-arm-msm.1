Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635264;
	b=y28Cx5EGxpZg7IjSMoXKPZeMSCv1rMoSe7tcG7o4QePzItS6gLT9AUjJJiFVJGIgwcot
	 DYnoodJz935tDThqHh/j3NJPQy4aRRjm4JmjBN+KmEW1CqaUt5vnwwQzdxzoztS1FBqLc
	 2XqD3zb48vXdsjMd7/2sKVeABDBbPX/CVrtTdhYaXQb/cUZ8mZXOEyPfCzCGVjE6CfHgC
	 ps+en5uITuafNol0UzfMLsXbiNipMj67xClgNlgDmOTSOxy0/taN3tlojfEOWS3qEcplN
	 kQyYkb18Qw7FguHfqD94uAYOXOtjXIllD1LCF8SYJ7kTCHS8tMJFxu+pCpBFdtcrWFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=;
	b=OpMW+b7Ot0QJDvZXnMNzxn6AqBbTVCsgdfpwTGhCKhK7unnMhCMag1YZesMK2yPz+0TN
	 Wyv9mY03a+Z18OL70a6dN7liHBZZZPuMHB9BPJX9orWb7+dgEYz+azcrtWbNDjtEpzX2d
	 7hQw+OtpGEsO9WPvudFKRMrvoFvok7psd4U/LqqnP4NcOOtFBR1vJ9k0G/15foblzuyJg
	 9OzX14vCzU+tBPXNp4cnruZFSU2PGB+VSPtO488kcLHwbSPSFmyFWdm0ntMWL1U6BLHPa
	 1/9J3tARCx9/9ZQtRJM7N7YyRiT8fB486AfL2V4yxwCtILEC553iOgB8UhvOxE20A4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="a8pL0d/W";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ct3mlIo+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A8F606A686
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A8F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a8pL0d/W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ct3mlIo+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJQhIE3679444
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=; b=a8pL0d/WLHg+YWaP
	icPc95EQdP6PY9+To9IURRnF9ApbT5N3wXCiJ1EUnrFNoQ4RIMyQFvTaoDQpRt9d
	NRyaMnEOKFwRfxaZEPLt5pAV88JlIWgkEusoobaFEy4QzTC6DuN/uEgqsCNzejNt
	vqumoEDykbWueDGRb1Qy69TxS0CQ4OKErBLPSPHKNBALmYn4cYZvVk0+Hq5gYH8q
	z61JB8Qp/P2oagvb6pGw86KM859Z0pWLmRb3aKLAkwN+qTiPkCb3CA8/FEDc6Qu5
	26K9caFMMiV0F2fwZNHOcwVRrAr/uxvbfFqbm0ixw2A4lM5wYPXw5dtr9BnlLnxW
	64XOaw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf18a1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 23:07:41 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so432077285a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635261; x=1798240061; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=;
        b=Ct3mlIo+QtU3JkmrNnrSyFOCcVkv7k8PthChzk4U+oMRYPWAdvQxmsJZ6bXXh3KIKq
         Edvirr5n9u+FRADtQlgNo0dSNZue//vElmgLCbNThfZdD0BDxiE4m3vQ+aYYOyCX9AqF
         eBqCUbf2cvDZXDS1TmWDqmg8r+irg4vXB5YLqAvy3U28M5f461ega1FFI5O81bBWUYFR
         yxCKZDV/OSKcAGzsQog14jguoq66XYhOwRD8HzJPgms1+Q27Y6/XMZnu5dZTBMtN4Y92
         0tXpbirlSvE81W9IZ9ikZ9QvUeyx7/qkGxSUDmbuy5TK5vdmjkSxZY9TVFqdIrsvkF2b
         VcPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635261; x=1798240061;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Is26AWKRB3/Ez9CM8ucoGNVUYNWurotDAomYhe8eqUU=;
        b=eQhE4/3HJhsHJEOOjq2Uehkgj9oQWtYqqwFzJ0VZmMGqlSeDS7mIpeEfOnXZVscoop
         qlGZEiXAw4idijIUDM9YSCeUmHAzMm9EPrcxZUuXik5GV16iJl6SeFwhsrmApr1AJ/Rs
         eGwmirZkZUrY47LPzFRfW1NL0FCFL1YOR/pfZlqJzsCEGcCIE+Iwz/fLGkKhmep348vW
         ekrn0Pux7OHsGVcpPqTshNdzRrAu6uv4BEXr0FTqdm05W9DUAMNQmO68Qcc1M2M7WQj6
         T8Low+gRFm0z/4TchtZuTLzDuZSoWkU1AoEQH4Clr0a5/ytRKyU00D5tM+Lg7SZmKP7W
         U6lA==
X-Gm-Message-State: AB4q+uEd6gF37+E428kB/UHhLaNA0fE251Do8Oaz4getX6mPMjQiIP2H
	xg38v0I3F3j/NAvDEemc+EpKs6h+3ca+tPXrZZf3VS89Npp+iGV97oSitAX/HpGDCD84It12ldM
	I/TgzKM3UDNR6do/HiupaQjE5BlC4zbHJCdqxdbVq+lxGNdFN7J4QL2kikJV4VDSROpT8
X-Gm-Gg: AZFdTZeW58hmu2ahT6AedEnkSaolbSVKNUCN9L0LKTa/QzkdjDYJ8DK/F/7DbjCregV
	79oIptr/7rHSkCygPpWy1zVPkoNqQLI8F/621DIP6Lpvz3QuxesQB1wEAxI15icZG+XGSh/PoS2
	RXQ7LovMYAqPdt/kF105WYTXXaAqr9vmBfHfuRnSqWp9iBb3yu3rwjO5do5WTeqeJJxGkSdrq3s
	aOwKFQdBnyN2v/kTYRPsd531fgQeHIyERs6r7dQWj05xp/YGwc+Y8duo44ReSpcjWFHZo6Hqb4f
	TOk+9ECQXdTv9jOBO7circGs2CFX4nU8qw7oDT7niaIW7jZabe1L7/9hP1mzR++Cy6D+4zruxPF
	NpaXxgl1/pma5zvA8BXprR0qjzYs+b5j0VVi6znPlFzS5wd5mqEnSj+bMJJFKZ91HJR+QxKVUP1
	h6rkJu3ohD9k2GB/RNF4if3RzYs3xJ6xyM6Dv1AroQSjAQNlJHpnlFkxxaMYpWpo4J6KLmwVB3
X-Received: by 2002:a05:620a:44d6:b0:94a:7baf:a2cd with SMTP id af79cd13be357-951d9cb373amr16816385a.8.1797635261364;
        Fri, 18 Dec 2026 15:07:41 -0800 (PST)
X-Received: by 2002:a05:620a:44d6:b0:94a:7baf:a2cd with SMTP id af79cd13be357-951d9cb373amr16811085a.8.1797635260793;
        Fri, 18 Dec 2026 15:07:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:07:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:22 +0200
Subject: [PATCH v16 38/70] pmdomain: qcom: cpr3-gfx: run the closed loop on
 MSM8996Pro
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
Message-Id: <20261219-cpr3-gfx-v16-38-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3729;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=DMrMUp73i5pIFzhargtk8Y8k8ZuG690CUKCLEq2C/hM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbwyGptLiEAMEVPQUkvAjpcCFf3QVSwql0Qe/
 qKk74j2UNqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8MgAKCRCLPIo+Aiko
 1SPjB/9y+2VKdyvHQ5QNBr7ax7090z4FRjLijuoQdqYr4K2voWF24pWSwHldlHflhM+/oM1rCwW
 YkJeeqpVbFoVrPZsuAG1KWV0OZ6XZUWDp6NS8PT8R+OwHaQhBxFfGt/7lnb4APA61qzLGiVT9v6
 3kLAoUIACb4N9/Poq0OsjGDjTqwVX6LuRcSgzHZPtbkTUMUk5NVcyrOBRrtnTxIAm/Ae4FwRAYa
 P/QXGRUt8c29RJSWXQpGmygpLdfsJhXQjbrSaKK/bOCWhNrChQnNzQi/dRjvlokCS6ROMLc3ypt
 /WGLeisR0HAQuTbsR/409JUlewM2OayQPMGaNFdljudqgp+U
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25bcbe cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=jPCs34KT9dQ0Sua5YO8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX15s5UrTj7YdR
 6nsjwf3qqkX6WbI86c98qw6/UwwApKEeESCueuNACy8qa5Ebpo/GAqTRrvSmnUZ/VKQCz+67fm2
 KBlb6tgzEIZGiBK29EJDe2t/sXvk1QI=
X-Proofpoint-ORIG-GUID: 92WJiCuR08YHIf_lrKuvsxsBMnWaElpz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX26HiRY6bae5E
 Ogkcu2G66wHJvFBscl+/UcK87EhVpTxhv4ypCoacqbbS7BUVablcA0BFp5HUlA2g038RLkU7clp
 AXKyniUZ+Rt7H+Hc8OruWmEYL0zTo1ACq7SGV1xVJvrSjF4BZ8wK3tF0uOR8gZp7D4c1VyJBuCk
 mGu3nLfPSEiOTHkV511JCrCvUHx3UMwdht4Ea2Zqd/n9nkR9YjB+WrDd7MlfyxinU7seFaNv6hw
 Ho6E9E4FVMdbCxhtu6XinIM36uhlOdtPJNPbMTKy/ZGfJCXxAnV2lktaIB+deAfprNPvJTjdzQ9
 xMnBw65QeDHwN5O2GB4bsDvPRUiWwz7hIJf3qjHMRZQvqN9ymFq98UCNcnultcyenhqpUbAkNNF
 L3kYldgKBw88MgBumTgogJxj719g5vnrc7iiwc90H/5n4IEeUsCyFL7FD82Kh9US45gsJChP2d/
 IZH3nLDl5/pXx6xCaLA==
X-Proofpoint-GUID: 92WJiCuR08YHIf_lrKuvsxsBMnWaElpz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

MSM8996Pro runs the GPU rail at its open-loop voltages because the
driver has no closed-loop data for it. The vendor driver runs the loop
there, with the MSM8996 target quotients plus one more corner for
652.8 MHz. Without the loop the aging sensor cannot be measured either,
so the part also carries the full aging margin.

The Pro data differs little from MSM8996. Every fusing revision uses
the adjustments MSM8996 applies from fusing revision 3 on, with -35 mV
at 652.8 MHz, and the fused SVS and Turbo offsets apply from revision 0.
Extend the MSM8996 tables with the 652.8 MHz corner, which MSM8996
never reaches, and describe the Pro loop with them.

On a db820c the MSM8996 tables were checked to produce the same
values. The Pro loop has not been tested on hardware yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/cpr3-gfx.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/qcom/cpr3-gfx.c b/drivers/pmdomain/qcom/cpr3-gfx.c
index 9fd7d2470e5d..6fb4435f3e64 100644
--- a/drivers/pmdomain/qcom/cpr3-gfx.c
+++ b/drivers/pmdomain/qcom/cpr3-gfx.c
@@ -855,6 +855,8 @@ static const struct cpr_cl_corner_data msm8996_gfx_cl_corners[] = {
 	{ { [6] = 669, [7] = 629, [8] = 886, [9] = 864, [10] = 924, [11] = 911 } },
 	/* 624 MHz */
 	{ { [6] = 771, [7] = 725, [8] = 984, [9] = 970, [10] = 1036, [11] = 1024 } },
+	/* 652.8 MHz, MSM8996Pro only */
+	{ { [6] = 908, [7] = 868, [8] = 1118, [9] = 1106, [10] = 1179, [11] = 1174 } },
 };
 
 static const int msm8996_gfx_cl_ro_scale[CPR3_RO_COUNT] = {
@@ -863,9 +865,9 @@ static const int msm8996_gfx_cl_ro_scale[CPR3_RO_COUNT] = {
 };
 
 static const int msm8996_gfx_cl_volt_adjust[] = {
-	45000, -5000, 20000, 20000, 30000, 10000, -5000,
-	30000, 60000, 40000, 40000, 45000, 25000, 35000,
-	    0, 30000, 10000, 10000, 45000, 25000, 25000,
+	45000, -5000, 20000, 20000, 30000, 10000, -5000, -35000,
+	30000, 60000, 40000, 40000, 45000, 25000, 35000, -35000,
+	    0, 30000, 10000, 10000, 45000, 25000, 25000, -35000,
 };
 
 static const u8 msm8996_gfx_cl_rev_group[CPR_GFX_NUM_FUSE_REVS] = {
@@ -873,11 +875,11 @@ static const u8 msm8996_gfx_cl_rev_group[CPR_GFX_NUM_FUSE_REVS] = {
 };
 
 static const int msm8996_gfx_cl_floor_range[] = {
-	70000, 70000, 75000, 80000, 90000, 95000, 100000,
+	70000, 70000, 75000, 80000, 90000, 95000, 100000, 100000,
 };
 
 static const u8 msm8996_gfx_cl_offset_map[] = {
-	2, 2, 2, 2, 0, 0, 4,
+	2, 2, 2, 2, 0, 0, 4, 4,
 };
 
 static const struct cpr3_loop_thread_desc cpr_gfx_cl_thread = {
@@ -914,6 +916,22 @@ static const struct cpr_cl_desc msm8996_gfx_cl_desc = {
 	.offset_min_rev = 4,
 };
 
+static const u8 msm8996pro_gfx_cl_rev_group[CPR_GFX_NUM_FUSE_REVS] = {
+	2, 2, 2, 2, 2, 2, 2, 2,
+};
+
+static const struct cpr_cl_desc msm8996pro_gfx_cl_desc = {
+	.loop = &msm8996_gfx_cl_loop,
+	.corners = msm8996_gfx_cl_corners,
+	.num_corners = ARRAY_SIZE(msm8996_gfx_cl_corners),
+	.ro_scale = msm8996_gfx_cl_ro_scale,
+	.volt_adjust = msm8996_gfx_cl_volt_adjust,
+	.rev_group = msm8996pro_gfx_cl_rev_group,
+	.floor_range = msm8996_gfx_cl_floor_range,
+	.offset_map = msm8996_gfx_cl_offset_map,
+	.offset_width = { 0, 3, 0, 4 },
+};
+
 static const struct cpr_desc msm8996_gfx_cpr_desc = {
 	.min_soc_version = SOCINFO_VERSION(3, 1),
 	.num_threads = 1,
@@ -1026,6 +1044,7 @@ static const struct cpr_desc msm8996pro_gfx_cpr_desc = {
 	.cpr_max_voltage = 1065000,
 	.vreg_step_fixed = 5000,
 	.oloop_adjust = msm8996pro_gfx_oloop_adjust,
+	.cl = &msm8996pro_gfx_cl_desc,
 	.aging = {
 		.sensor = {
 			.sensor = 29,

-- 
2.47.3

