Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815732;
	b=1Tpa0Q5ljVgJQxxWCS5OvARqXSPvZXs1eOz6jNrd0Z8hGFLx+o7v6bbJrVVZz/PC8+3J
	 NstDZUZYY74XFBOgb7wZxIVPlFXlGhurhNXUMescjS+h7xibr3MNxYR0wxTi2WUpHD9r7
	 R+WOkLL/4tbq1kitjtQuIYc+obC702af79jeS9kGDaLmC48V5uCTB/MPIUIqKNL009kDC
	 k+QyySZzRVo6Ne5UpYB92P9k/Ma2w8nORgTMbxPGlerQqzDfdBzc/N3n3BD9NdUCfFANj
	 e9hr+D5Rr2MoRD7kYbOMuUh8E6oOnt39qTLdt4OtlSmrGEZ0p9OfhfnAvHi+QEqh2OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=;
	b=r4j4S/J/8fJ58CDHug//g2dHO7GXwSAI2YjWJDZoIraUDUGuQsVJHXt39vdkSoGDMyBZ
	 nv5saBfKyFZzvDV4LpTymAUIcWUfqOF5vEc9lfzsIfzF2lnLjO5dt82yQnC/NcMn+qs7a
	 StZfARC+j1/5aakNrzg3MhC60orW4b1Lk0xaPaqwRirpxX5jXpouV8XC24SOeQ2hQJy1D
	 Il3PaqojkUTUYmitQXpyO3qwUjrWX9kwClAPMtN4RurAOg4jjXNf+tMvaS6ZiuLvE72KQ
	 0lSQ6mTycLe/Zs04aSYJrC4EaiSIA48HKOJdrkAGrM3BTej7MoRdniK/D/EpBdkF3aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V25VobEG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLVoOSYt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C826606A6B9
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C826606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V25VobEG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLVoOSYt
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATBs8010225
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:28:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=; b=V25VobEGIvIZMyd0
	biiFY3I+7nzkewXhb6KyluEpTP7UmtK8LzDHYtkKxyDNDasJT6TISr+xuwaq+N+8
	yHnuE6zBcc6klR7i3v6Oz+db1dj91XlQnnNapsbY+67ZKpU+mZX/cApWdv+ASnQh
	AwZNslk4kIOkTs9sO/JaIua/rynSEa0W8OIN3+D08DlgMPymnCK05OUy1pYk6fz4
	xVQrwapfnAxTf7ZxH4UvodRaQuKHJiyU71UHbYZd47M6HEauAQcPCLEYAvkyC6sI
	vv+maZP23I6xAkZciEE1XHOskJRXA4gsYdnaa+OVVJP6rkes6uHqCOGyBZ6Bl/fW
	+xzTHA==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf591879u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:28:50 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4eb0b989f0eso987477b6e.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815730; x=1797420530; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=;
        b=hLVoOSYt+qwNuzNUhLaGPZ0vxvWJq39cPT5M+b0Lt5RI7BsHDZzJOiPK8OItW/ndRB
         J5tZ0BuboEQyhsmlB7fb/FubBdY6ezS1XDEGTbjTtxtp9nICKdY6DxGX7/O+j1e6ogD8
         e4GAjGRtRKtajiUEIBJUakjrlSRzycsC1ARt91NFG+lNw/XQpiZtBuiW0CHXaU9ejmKp
         S0u7ccBOhGuEEUe/i9qdSsc1o9lRsHZwhnqvrOfuGaXERQKYtGjthH/2zAsgpNrJpMxw
         fRzF+iIy2fNJXWolGr8910lAH4r92tw8a/5gR8xaRQkMyjLGe4fmSqKNSaFW1LgEJh3/
         E06w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815730; x=1797420530;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlRfmKDGCPdVnHeJlo9LGjwffLTrF5EJzsHIIJWqiYc=;
        b=VOSyCDL16oxIwMqW60333wXdimwLayySABvHupe6udQlJzy3hnbBDMe5upaX5V0rNH
         ZLqHKGs66euX6bOgk3+63XyIBceXrcoj6UswoT9geGa7oGJ8bcGWQNuVHmXaRO2uuUfv
         bOWN+uu61W+wLNM6362hthp+iD5NzmJe0SSWd71uEmSLVwsRS5uLG38kZ5SoL10zlh8P
         K8IB6g1/Wpp0Ltpjn1O8kbSLffmmwFg4lZGKXg9LS/9SyLXUqWydKH8yJL/wNEbROKSe
         GmzT8GNOoZaCX3EJ0YuQICeyZfsRAwlk0plPmMa4HzlAOCRUqvcG1UKHPmRSXZ/SjSD4
         uAyA==
X-Forwarded-Encrypted: i=1; AL+hErGc1vtPrcAGOwWEY5wypnvhwTBDoBpbsfH7XxkeObhUe5ERgjJx+WpgRC8ajrLPP1ya7n2Zr/s8o1KPCDnK@vger.kernel.org
X-Gm-Message-State: APuU4Z9kjDA3MUJns8jMvI+o3C9ke6Dccj1blFeLUNnqXGt0x4EbpzlO
	AA2d5B6oFltad6B+TQjp+ElTlAnlEDNGBeG1a0BRAL8aGOhHfGgACHswGS2kKeMB80w7vc1H0Xe
	oGzNIk4JcqpF1LO8gQIbZUbPgm9perotFhpBQDiUJuAViR5ULP+1GL2invhHpa++zr9xP
X-Gm-Gg: AZFdTZeWfC1ZvDC0YsFi3Tj855/FVTLgckkS+3P5SESy1RvJwFNAQaXrB4ZqHjMHCqz
	fiuFO67ekI5p659XVc+QjmfmLe7uRofb9w9XyD/TUJfHHoHT/5U1P236vwGpZ7cTAZ1GxjWYL9/
	7U6CtzAEUCb+z+Y1gZGfUNP66Dn2gKNyZVN3oMs2zU7YhPVzpo3zGFVfRE6ntIUVhHddoEgaYgF
	hdhnD2uKOcxlIjoWBoppexDh5BI8eVXdGd9IVv/dCLAvyuFUoja7cNeAoiJooyQBfBWiq9bc3ZG
	xlvZz4PDwIUmkLoMGF2D7HDDp2bQ52/EJifMaA3dREZOOUlvJ9su19RU2RjyhLo+L/wxpXgu079
	f9J+gMT11ucrPfTGc4Kjs4In4KKDf5brTvnf8vdwKTY0HH4DmX2Ceao5ziqv2xEFS156MvjxKm6
	jQLZrvKpxxW/BDwZwz236C
X-Received: by 2002:a05:6808:11d0:b0:55b:fc1e:bcdd with SMTP id 5614622812f47-57f93f2e6bemr1265685b6e.14.1796815730024;
        Wed, 09 Dec 2026 03:28:50 -0800 (PST)
X-Received: by 2002:a05:6808:11d0:b0:55b:fc1e:bcdd with SMTP id 5614622812f47-57f93f2e6bemr1265678b6e.14.1796815729655;
        Wed, 09 Dec 2026 03:28:49 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:49 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:37 -0800
Subject: [PATCH v3 4/5] arm64: dts: qcom: monaco: Add vdda-qref and
 vdda-refgen* supplies for PCIe PHYs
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
Message-Id: <20261209-8300_8775_refgen_1208-v3-4-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=4109;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=97/IJWc27RWTUQb3ZSwUWdnAIw4F6xfEegxEXbQIhHs=;
 b=iQ3D8OrYTB8lScvA0rJqg0HkYxiki0beBQ1GW2QVCHm6CFPPFRgF28CUqfIT/mrRfh89BOV6u
 mN3CDdQ0ryfCBfRecV0X8UkEXXOMUWficgVrt8Ala0X8MFHx03n1NJs
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-GUID: s993t2Tr-sqFHLvyjOE7t_x4CbztFHg4
X-Proofpoint-ORIG-GUID: s993t2Tr-sqFHLvyjOE7t_x4CbztFHg4
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b193b72 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=tj1cTMSA02BOwUa1KLUA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX4xQbCRctMmyD
 Bkxr06aS+DUTgOe2pGZoN13MFzGr/b+lWHo5x0+vQMh9Y6GHYG9kUDscm9qrYGV0HGW9Ortt5td
 LvHZ9fiEzQ4sQfMUJU7Gr+M3NR1VFWo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX3n1fI+aW8wHl
 F4vCebBxmbHTsaUPGPXIQ9OP28GKcxP/dAtByIiNNEXxuZoGrWltc/AN9avRlMqHecT+tcpsHIN
 +MUfOeg4ZvK0Q8m7kQRCMozDZ7gpmpIqHCOUUKZD2T1dAN+N+cOQ+68rl5mfTFKLI+WKtnIjdk+
 yS/ASjssLJ01UQIR5GMxUfQCgm39nvzfyA01BV1KlcFn5zSdw2xggxo6xNuM9SyMUcEwLvP8x4b
 WCLQO9JUg8HKG/gzPcMrdl+H78cB5q9hgK88GfxCt/8SsYpdtZUBNxq7pydZvnyyYXBww5jAozQ
 iURv4MUC4t8GsfARoe+XuX2U83eAN1tKNE5wvxVdjTN5R08ZYI+JfGmDmdxUPA0RR034FHbCM76
 noA7SHLnSQ0f51XyfjlLI8cSJGw4MYGO5OjVx8AZwM6bLSeLkAeRwqAJZLEBCXZ9z9MtAoEE89I
 vwc4RuR1pYBIN/pfg9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090042

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

The QMP PCIe PHYs on Monaco require dedicated qref and refgen voltage
supplies for stable operation. Without these supplies, the system may
occasionally crash.

Add vdda-qref-supply and vdda-refgen*-supply in the board files
(QCS8300-RIDE, Monaco-EVK, Monaco-Monza-SoM and Monaco-ac EVK).

Fixes: 33967eadb215 ("arm64: dts: qcom: qcs8300-ride: enable pcie0 interface")
Fixes: cdb613a84527 ("arm64: dts: qcom: qcs8300-ride: enable pcie1 interface")
Fixes: 41e2424651f7 ("arm64: dts: qcom: monaco-evk: Enable PCIe0 and PCIe1.")
Fixes: 146c4c718620 ("arm64: dts: qcom: monaco: Add monaco-ac EVK board")
Fixes: 5238f4e7169f ("arm64: dts: qcom: Add Monaco Monza SoM")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 6 ++++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts        | 6 ++++++
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 6 ++++++
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 6 ++++++
 4 files changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
index 395489c65242..e048f90cafc3 100644
--- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
@@ -680,6 +680,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -694,6 +697,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/monaco-evk.dts b/arch/arm64/boot/dts/qcom/monaco-evk.dts
index 539c9c80a808..317b70706415 100644
--- a/arch/arm64/boot/dts/qcom/monaco-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-evk.dts
@@ -667,6 +667,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -681,6 +684,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
index dc2ef7e5b061..2460d4f89cb2 100644
--- a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
@@ -211,6 +211,9 @@ &pcie0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -223,6 +226,9 @@ &pcie1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
index be850a23472f..072b854e5a36 100644
--- a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
@@ -638,6 +638,9 @@ wifi@0 {
 &pcie0_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };
@@ -657,6 +660,9 @@ &pcieport1 {
 &pcie1_phy {
 	vdda-phy-supply = <&vreg_l6a>;
 	vdda-pll-supply = <&vreg_l5a>;
+	vdda-qref-supply = <&vreg_l4a>;
+	vdda-refgen0p9-supply = <&vreg_l7a>;
+	vdda-refgen1p2-supply = <&vreg_l5a>;
 
 	status = "okay";
 };

-- 
2.34.1

