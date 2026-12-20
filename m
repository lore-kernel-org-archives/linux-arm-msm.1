Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741533;
	b=XF1IHM9jqUVubiyU/hJBa1C359rFdWfYgEiroESGaay2HGd3ICy3gIXqLAYYCqEDamhU
	 KNuXNksHqGTn/qaOUIRrWP2rm7B3kJ0JMwRxj5Ouk1dsCNDyp1hsybsIUOIghE9j5aROu
	 5e+xh57qo7bpNUBs3zQ6Wmr0MNoT3ORshbfFW8BJzR/8+ms9oFqQppyUawkYbkTyI+uYq
	 lWHxTAiV7FDfcYYHWAtFiTerC4QrNe/6m3+KjJAOo7CIf2mhuhROWgONZBA0T0j68O/G+
	 Z/0W5H6xveRimz2Tqj8bQnKygP5BibIn6UnVD8s1twJHOgShh5EpsLUWTkDgA1O06qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:To:Cc:Date:Message-ID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ta3iFroA9jbelk42Bt/TdcRspgt6AJoPoNpe9pCSomk=;
	b=MOS7KwV5cTvnHNNukzTajHbLjRJDH7G1FuqJar9S8YksopLdUXZHQW7FIIdi5ZxsEot0
	 4RXkPiSSx7567/88iBvV9Mi3kMQmg+nuDNoF9ay0cFlOQEmUq9f90YGOXaiL8G08Vww9b
	 nXOVU8UxVJqnIf29TkEVQw10Njx+XhwhyNzNGx4Nb9aJzkO9K22JiFX/vFPH0U5UFlWir
	 j7Qsmtw0SonKC6G8wmCgE3J2ysmqiqvLZHk3QrfmzYS1/Eyb90oKWV4OAQYxuJ6iubGdv
	 +m+VsFlzZwU4VOAZJTHIlzfaXjVKppsFOfr438uHQr+LEaxyhu5nmwoymnh74Abodew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2Er0cF5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ViYP+pT5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D47606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 04:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2Er0cF5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ViYP+pT5
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK2kkP11303116
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 04:38:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:message-id:subject:to; s=qcppdkim1; bh=Ta3iFroA9jbe
	lk42Bt/TdcRspgt6AJoPoNpe9pCSomk=; b=d2Er0cF5UuO/8TtXA/gHJ+YNxIKR
	2rJuK4t1C0492jIsGqU2JlfLCvcu6gRJGnGCm3dT26GO39yX1seZLI/2hHkugj4P
	56zg+O9J9ynW87YS4gvsGZd9TfhpDKlFiphEhM+iRdwYhUnw0tlhN57Qven5/VX0
	gkQYj5cDc1c/HSHahBIBfVw5T6aq1NnQggy7DTSG4d2LK7qaE+HHD9YxXJOvamnI
	ttKUoMknFTsu1+rBwjC82QNeRsJ7/ukKVP6OtSKWRvepw3K9LKl3k/3AKL/PRjCh
	fuM9MD3KK/tRZA6S5pjQ/Q06U1jNrC/8aBPW5lNXs7st5NEk9n1tr+eS8w==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79t900-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 04:38:51 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b0d978e4faso22951907b3.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 20:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797741531; x=1798346331; darn=vger.kernel.org;
        h=message-id:date:cc:to:subject:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ta3iFroA9jbelk42Bt/TdcRspgt6AJoPoNpe9pCSomk=;
        b=ViYP+pT5HNfmNCt+koIahrQANXtVlULhjwtQMbOrVv8KKm5iHFHxhF4oltNzc6GUKw
         ccT+wfh4sMA3KziLo2tz5md3AG16vlJ17bW+yLX7VvkaHevEl37e968QRi15LHOXn0fe
         IG9XarwQHGKurH1wnPebQs0Fhdqu/0SwO/DW4mzcu7CMsSpYDRdMDHBku7TUVM1Pt1x5
         5BZlMOwS9dX9IND2kdMtAKG9wciPVnNfM3H6vkV7yRO+IRcq3v/SGEiT9NNTW9Bj5Mhg
         x2AJFm8SErFpaJUkjgAyk+l8ou8yIiEDsyBM8BRD9KXyDHY9icJi2BIgRKR9qLkgeyNu
         uDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797741531; x=1798346331;
        h=message-id:date:cc:to:subject:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ta3iFroA9jbelk42Bt/TdcRspgt6AJoPoNpe9pCSomk=;
        b=jv3LxQhFz5LWMzRaVYrmR/tCefDrG4bpjmDfR79tkbLEmp0A8yFdTSeukMPZTtlyuj
         NfN3UYDkvb1YoLZhnv1hV2EZPaSJwEAexDWswJMftUvX0pJaMH9+fvyiZGoHGp30UBXT
         B08WrOMXOKy7vH10pp1W9eoMTaMNQe3IaaeEK81hoxFvbADYCrFXCdLDm7fEDccM3cjh
         HdxpKU3Sch0/dwpRi7XLiak086NXySndR5CSmHHHzXWnLJvmsDChMDefB0UkqpMZoWYd
         14+GBt14U1v86pvGi+LtCXKWYCfcG1bYyf78UbqusFz/xwoimxlrrwZUwtGGx8fMe54j
         Jnlg==
X-Forwarded-Encrypted: i=1; AL+hErENyuaQT8maJ5Fv2Dzb8LmxAn5XEun7CPNRaWZ79k86qdjHpN3np/9lkEdzRIkpnL8ixpPeApgw7D2kNLMZ@vger.kernel.org
X-Gm-Message-State: AB4q+uGzwowvxsWHemWTA/9uZUZuFWErn0oU9lZ22cDiwW4WH7ShD/km
	AEWI7lpdk4gUNVvL1EPwAsqYBms+etHNoikdHt/FlYiTV63ZxFdUxHrRo50DrZI667m/FGwxQxn
	fk7c+IP614LdW2W9Bz3Ld3bjiNGEk+cpGc93TgjWC6PPxJT1rnrV9RmFHp9NZWt37BM+z
X-Gm-Gg: AZFdTZdd/Kxg088AxE6rYvxfcrc2T0uvtJ5SIsKd8s3XqGSyotzUudNXUCbOunAwpGA
	sqDMc0EDi8ej+wOKzjSVhE4b7MSLQVI/gYYHSJfMC1xuJ37W8pEwm/vMDP2vlquYcTX/VnnmFvt
	JTnUQgklojFwPdiFC9Jwbv7zbJS/zKePHro8tkuOa2LYSn6TVXiBT0cxitr272MOH9gJcjxJJH5
	bDY7CfJm+S+PyIwn1k69WkxZBj95Rbw3WFDXBjBcnN0cMFTjOBpHQgTu38FTKlZN6CwMIeTaACX
	HQpoUoz7tAGApP467W8rhIleuTCy+wDL9hZIkr2Y/pBP8yUsJur7O80OQGj4v0p3nhEqWT8a9vs
	APaIScf05Y+v65OhG8Nn5gspTaX/l7BB2TNN7iUxiXqoaIPOLQIp/l7BXoLwxU9aqyER6iOJ/cS
	Jk9nhqQnKISj8OkzPpz1wwxf9ItUkF6EvtPFtkPEebEUg5ocPGGrolBZE=
X-Received: by 2002:a05:690c:e3ec:b0:8b7:f0ef:5be0 with SMTP id 00721157ae682-8b8e4dca5d0mr12058147b3.28.1797741530944;
        Sat, 19 Dec 2026 20:38:50 -0800 (PST)
X-Received: by 2002:a05:690c:e3ec:b0:8b7:f0ef:5be0 with SMTP id 00721157ae682-8b8e4dca5d0mr12058077b3.28.1797741530426;
        Sat, 19 Dec 2026 20:38:50 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fd4asm16681427b3.5.2026.12.19.20.38.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:38:49 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 04:38:47 -0000
Message-ID: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAxNyBTYWx0ZWRfX8r2jnoAZWMe4
 pyG3k1qY0oOdCF9x7ug0QFYw2I9MFkyRd2nv3pJVG5lEMCimCD6DKlBlrMaW0ndT0JZs0aatG7T
 y0CUFaaws/vLQjs7lBUbz4DIBy8HHE4=
X-Proofpoint-GUID: ushgCvoiEk7qCJvexdCgXArfc2aa53xB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAxNyBTYWx0ZWRfX3CmDDS1zQiib
 6HW007GujkQFSfww21w5ttDeoSabmyF7ul0AAE94TaOLXk+Po2OM+CTlTctcbqTdL/2fsti2gv5
 ZXm5YTs5t9o8155XPHctwlw1g22QXnhrE8Y3jNhaZRcrbQU7qc/ykA8rJTti/DH9ABVCoHHpweg
 mc7P1Ypj/Rj59GFN8ou5uFyqKxDJsL+KMdb2jnfwnK0sn1yqXKsLJGHX4jTjWO6Oyxva7Oos/7L
 hTCK8wvntSq4zSuk32N9P2e5jO+m1NIDoY8kQUG9Bkex6b6yipQ2hz1vEs+YTZYWd/VSpwsg/5L
 fdvK9kBx/+f7VPj70WMG8LFC3SR5q89ouvEtC/ZME2fRaVEEf1wOnWYYo+nnqK6EIAtQDQ4lNN3
 3NGd61lIZAsQ3Okub2R9vD2BY28amvsKzWB+jzdMTF5cnz4TDYrssZBb2mhPZx+2rrWWuRX891m
 /Om5SMf+C9DJvVk5HjQ==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b275bdc cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=L6gP8EPq5Kji612S18UA:9 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-ORIG-GUID: ushgCvoiEk7qCJvexdCgXArfc2aa53xB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200017
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

The CRYPTO0 BAM on Nord fetches its descriptors on SMMU stream 0x1689
while the engine moves request data on 0x1681. The crypto and cryptobam
nodes only list 0x1689, so the first request pushed through the engine
resets the SoC.

List both streams on both nodes, as on other Qualcomm SoCs, so the
engine and its BAM share one IOMMU domain.

Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
Reported-by: Bartosz Golaszewski <brgl@kernel.org>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc4961..fc4814f6325f4 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2183,7 +2183,8 @@
 			reg = <0x0 0x01dc4000 0x0 0x28000>;
 			interrupts = <GIC_SPI 272 IRQ_TYPE_LEVEL_HIGH>;
 			#dma-cells = <1>;
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 			qcom,ee = <0>;
 			qcom,num-ees = <4>;
 			num-channels = <20>;
@@ -2195,7 +2196,8 @@
 			reg = <0x0 0x01dfa000 0x0 0x6000>;
 			dmas = <&cryptobam 4>, <&cryptobam 5>;
 			dma-names = "rx", "tx";
-			iommus = <&apps_smmu_0 0x1689 0>;
+			iommus = <&apps_smmu_0 0x1681 0>,
+				 <&apps_smmu_0 0x1689 0>;
 
 			/* It stops nord-gearvm variant from booting to console */
 			status = "disabled";

base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.47.3

