Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289173;
	b=b+Z9TtKpXGuNiLIAmjeYK0pQ6Ux9GEqYSXqRUn6B13iAChnuFWXhusxrsJPHcdUtBvpM
	 yyToJsTIsiWs+MTgScVQd/m6mJe6KJqg294Q19FQtsCXmvXO1CVDjXkqRBfpm7eeQbxEY
	 9gli5PyDFZBrzIWQFHoM5TuZc8qzaDVAArf3UjLyGmpWDeQcSA75Dr8bjp0k+89iL4fV/
	 ZK8zJ6QVrkPOCwJm21JNHZG61sfLi1lowzuxCiVB2LJ4K8S7IJjwJzMcQx69Qnff3mJnX
	 eVJBJ0qeMdwjqUY8ciDKfFGFr6kiobpkjxpMb8Tjoi4r1UdsNmABWErgZ7a+ZrFqcrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289173;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=;
	b=0NrzhcW7eoIT4rlZldIfHy33GXmykjKotBIPbC6OA0fuSWsMtPPtN+BC3pf/Wh+PRufq
	 7wvZbSHnvgZTTrKrzkGXNMal/sfdDeT0OqV4sJxlNN0CwEfHUc1BsALNXhZYOpypuxcDs
	 KL0dvk2cH8+Unx5st31/3mld+93ILR0IUIR3efWS7SJ5P5KKxFk5vP5AknrQ7N0HOXlk+
	 X3Lv+/6Lr0ivwSx1O8XIK4dIKneFy7MdnnuQVNfyNBQO4PTND4z6ZJO2dGqi8K3hkIEMz
	 de3GkJnsIEIjB9tAfvez/bqG1KeNkc7+aTzASmLEpPaDUqIPsMUP5pF1m9CiTd3fe3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JduLis4P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JsYnPa/W";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1991F606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 09:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1991F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JduLis4P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsYnPa/W
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k1SX3479537
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 09:12:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=; b=JduLis4PcRDDjUmR
	c2Pxs3GdNCTkSovu+vEngbY4LyzFXxMj21tWZSirEhhFFdauJgKUEDhE3sYiLJ0I
	Ihrampsn+rHT6YID10Gxd+KnrqK9FfM2uMvwgqzVaee/m/0++ko4x6xOWvakHvjw
	cDBlwZNxUJ86ojLWY5EELvZoC14k3cOlB0cr18wpFTqqYANJybWtcVQ2BDr/Zmdx
	WBSwrVdpBDKuPtJIhufQlwFql3IZ/1dYaPqjZkyQDktW3dZTt3ZZrhKbPfBF6/U1
	0n/JQRRxhZ6lG5bLU8DWUVjBcnqC7onwbpq/xNnuS3r3rncQMSZu/VRB5EZpy4ab
	2dfElQ==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395gn6e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 09:12:52 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so9360045241.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 01:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796289170; x=1796893970; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=;
        b=JsYnPa/WYI263nvwH2Hqf4Tekf21hkz0F1XLPFbi9sCvSur1ZXJ0nKXnQOUmL3ouHV
         kD5GFHMRCq7jnWs7A0jLS5VW/0XYUtKT/h8DkAnCu1PLwKezNnGk+uyshlpf1Igrozte
         WCin/nuqvsipW4p3AWteL46vsUfmQJC3McWQ9IfRWztpPfJf8MHp2vG9KJpaS+2Jt4u9
         swvhNiyyWobnBLhwt6uF5632aMgNN9GL+Sqlaq6LiwFZiGutV0ciBplxwbM2T0EdLXHA
         6ZaQlzJ0LzgjE1kmaYihqkUuCrr1KtTU6sW+75/WsCZpQv1m6JDHNmd+nbWf9PVaQ8pa
         tT9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289170; x=1796893970;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EXJTyC9DJ41IUOx6k9+mNGczBOiPcutOoz7ayN1rX7g=;
        b=SCdpkunTZyU3jxqq8yKTRXtumKgoKENf65pvusP9RiILg1hkzZXmIB2kQFTqKPNpBG
         9hDRU8Ea/Uy6aNWavV+RAedrZ49FDyGJWb+D7T8hBaV7d8o2+Ku45wicjLU5YMOau/51
         Tgd28ORz7MeICqDoUT3nbMUu2DfPLoxCZ0zYMoySvoPnSLTmCBcvRZuHMH2hxajn0Xs4
         ZScdVbzikm3JyfHFDEoUYRKhx7QTa14iliamvpY0K7oA4ZJDZP1rMQmAh/7K6tSclY22
         +VA+HEoHmmmxCEKs5w0aZmeXQ2VOxgREIa/erodgE5dKA/dRwPsqVEx4/iSYRWF6jPl0
         MNOQ==
X-Gm-Message-State: APuU4Z/YAsyFvVqM/NWtLeU3SB0YPFRPYomIK1XURGQBHpqcu+jfjuh8
	gpHfISI8ar3YAyON63hn495ZB5YuCAv4rZdE1XgNJpzYZ7xmWS17oRxWiPhK3YXkgkyi5y9KGAF
	SFhO7O4HCyuCVCpSBlTdcURKS+yG9reVwFvSqAN1/uIf2Ob5TwMU4jaBMD4Ui0jBAo33e
X-Gm-Gg: AZFdTZf0a7aOGPSTZjVxIhpab9tSQR4z2h4axfG2Te9LDxWTAPbUby51H9Vg6UfDxAY
	Ra8WTX2oG0HCsW67lT4hINCK7CrwdWCLQJLLPdke6vUk5SWOODKo8/XmcBnnZX0p9dEuu4o/wIq
	M5d6Gf3rptIjp122fZyo8VUS1qmjc7wdIwVkI6JGVuV9kbQKt07NSyFlQHRj72eqL/dzy32DIGj
	mDNwN+QQny3Cfi0If8AXmLUNETmYjz4gpyQAXNqF0Yi0CZ/7lDmdYJ7h711RWpwYUTjYkiIovnv
	Yswj1/P9Yym+hqJPWPnEDFZOUBjL67NCrCqWHHfwL409uSmpuEnDsnieO28Y+M2XeG9P8qqfI2i
	1no5zMymI5eqyLTBgERiSGcTH+QdQIvRxHws0iZQ06sL9/Y7EMHVfWfYsqIPSVezkoZdHfgGTmV
	iXKejtrAqgT2iTFjeq16Cids3Gp1j2iullKSoCX0Gv5g==
X-Received: by 2002:a05:6102:951:b0:7cc:1192:5636 with SMTP id ada2fe7eead31-7d73939011emr30487714137.12.1796289170301;
        Thu, 03 Dec 2026 01:12:50 -0800 (PST)
X-Received: by 2002:a05:620a:4403:b0:93c:7f48:8f46 with SMTP id af79cd13be357-949ba7e2b4dmr7925473185a.4.1796288658503;
        Thu, 03 Dec 2026 01:04:18 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0315f4sm3269588685a.3.2026.12.03.01.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:04:18 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:03:38 +0800
Subject: [PATCH v2 4/4] arm64: dts: qcom: eliza: Add interconnects to camcc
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
Message-Id: <20261203-camcc-fix-v2-4-9c7616480ce9@oss.qualcomm.com>
References: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
In-Reply-To: <20261203-camcc-fix-v2-0-9c7616480ce9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796288627; l=930;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=hw0zxzf/1xzDeDl5Y3u8agRf1bz2PCqEVVqN89mjp8I=;
 b=v2IYHIMxHg5t5/vz4T+kWLAmEOE55/pTbwaYfvneTyjNeHDYexQr1UvUGxBXqqYbr6dcFEQg+
 6++OQ2FIM9TD0qvBtXrG8seyYdyF4KauFg0fVWu318ZvOER0sHCWLC3
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b113294 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=uBU3Tko-eBge3TvO44AA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfXz+6uHUfy/ItQ
 J71S/OooILARztyK3KlksRPAItS5S2xDZB59vn0Vo8PKkXmMlrD8shBbmX7jMaacb95fO0uBC8i
 psBKEty7XaSB6P4xxjLnftR2k4dLNJY5K2SZNd+PRUL2x8hPPN8ylxogCaumAnkQSIHWryXpBDU
 Wft5k7goU5ClH4X7HCbQoDFb+ShMF1V5x279Oass4Nw7swF2bmgTWsoStyWFsDEf/K37nKkVYAu
 jVwmaNKm0Mz3Pmoux0evHakAMoXBgEOLwuknOxymRLk2OXQABDJeruLZVG1GRcrvmtZ+kH83G0/
 Xex5K6QhU4sXubgUzrAqjQAq4yIl6lRnyHw1THjnqjI19es6U7CHmPIQp/L1Jwf7cO3RfheOcJW
 45yi/v4rLHhRAG0SYHe2FEIeUDiZzgI1OWY6uCZKr59iya/dA2nRW4tyvJMphbsn0HhBF0pdDmJ
 8t7Z3IHEbtfZKRfb6sA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzNiBTYWx0ZWRfXzQ5UHOh7SuP+
 f8jjEYhC6Qj81mYnPRd0SFkzOTEMkO4aimgxPm7m7JkkGF9l8B3R7h6kDFeKM7h/v9PFyM8ldgt
 ktXrv+cQL7ALC5VoaQ3pLwklvsGUWP8=
X-Proofpoint-ORIG-GUID: 2rAZQFvB_LYTeo75U5g-iF9n6zy216z9
X-Proofpoint-GUID: 2rAZQFvB_LYTeo75U5g-iF9n6zy216z9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030036

Add the interconnect path for the camera clock controller, which is
needed to keep MMNOC voted for while the TITAN_TOP GDSC is on.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c025fe6ecdbf4d17a785d1532ba09e..9d0eacadee3fe72283219b630db751f27f61897c 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3456,6 +3456,9 @@ camcc: clock-controller@ade0000 {
 				 <&sleep_clk>,
 				 <&gcc GCC_CAMERA_AHB_CLK>;
 
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
+
 			power-domains = <&rpmhpd RPMHPD_CX>,
 					<&rpmhpd RPMHPD_MX>;
 			required-opps = <&rpmhpd_opp_low_svs>,

-- 
2.34.1

