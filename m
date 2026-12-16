Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424006;
	b=bCmGKBb7iKjsX9a6l83kfHUyu5JCDOvUZlNtc/lETr6+4QisPeKGb6mCvUAMyfPeeU14
	 U2dtpQJgV+uHuhx75YyxtV77icKhBtsiuIfY+YLTV6mEb3AvqA4qhmkuBZREPtUzzbKDg
	 OvOGdR7IoD4rKkRTdgqe6UXv+xkpWKvzdGtfuiobrJtAmTFa1aojOsmEa9OCZ/Vke+zEn
	 Fj9DkROBFkCaAk6wPbnQ9EK9c1lIWC1XEOZvz0GpP0mAYyTg8AuA+GQ0z0Lv5+2C7u6qJ
	 wggnW6MXU+Iva15LrH1zKDVQJf9YVCM8rpv6lSqZxjee1XK8X/n5TMmV+Ctxc2jnUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
	b=2/nddqAh33L1Zk9SP52Xl8M03h/XKj0wdN94H4M/KzCONF1v7cHJdtvrTKLx/EEI9XAw
	 mX8ep5L65CkmNMuMLr3KwE0y/TlmVLZojs5+7G1X2dn8CK8hkV1lAw0P1/Swu1qfl94gL
	 xCpD04yjTAJtCSSbg5r3Tx2/320b8IAssYyOjKqW/um5YRRGYW98bQnWIjyA46fbowFCj
	 4KIU1UljTfUN+3yY8mYl1ZAcuPKs8l5n6eOuWpxEwcNXw48e3kIrpbVWzo4435dNyT2XW
	 MDXOYYG30f321qM3lb/LvANqHVVS+2x27Qfl7q5Hobhs4d8cuJpiHBGI9WMRf+Du5iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF8q1Rhp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZSX3Ui+3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B37606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B37606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WF8q1Rhp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZSX3Ui+3
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEQf3506338
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=; b=WF8q1RhpbbaRKRaP
	BbC+3+86W5dgydmuvP93//f77cXY/Q6EBDwD88cuqyrWm02RkDBQ0Cvy44D6XVhg
	saCzjKp2NtnI8Zo6OXohzxXSJH5FdiixUpydmSUKkViNtxWuGaum97ZFz6PVEiOy
	fcYRZuPavKskf+yIJYNwXg+TRp19nHxAYMey/hi1bg0CkTzaCYMDhwVAjI+PY+oZ
	dUEbie2DQCwdbZjXl2JQkHyh/ZiATS+hmujtDWAodYI2nbWb1vPjZSPaphSuYK9P
	fC/vsgUjBz2isPUbgEjBT9OPRyQdWl4QU1a1zmJMjg5DS94TbYPx/b2UuMOMrkza
	td5khg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7twwa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:26:44 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so2135229a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797424003; x=1798028803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
        b=ZSX3Ui+3sn0EkRIL1qmc71PkQSip/Nl240PkO+ETVUxY5j/y9ODYhyU+xXvJ/rG3G+
         1ifOGEEHQXWtv7oUi+CJvtHTYjkQw2WC+z+arsa9ZXt7q1g+W9zidnCJV12VtNFd3J17
         dg+oLiS0eg60WWoHMXtW9yrOkt4i8UVOk+fciWfNdR4uoW8j7yEDmalz/eVvnzy8pAzj
         trsmwrmvU/bKEHOAAveGhiA59AP4SzeMN+8TrGgbAXK7m4JUHHqaraF6vAM4cAKTeWob
         lqS2GfkFlo75X8cLc+OEfZtoVc9lIAa4L6e0c22vEdLWkBprgYvP9/hHlw68JijvR2wF
         ZQcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424003; x=1798028803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ogdj9blKzIUlH+nFV4i6vk8lgyJG4w4yBj6Unsz0GT4=;
        b=TsJWS1lTLFNZti/6Zp06Mj46nSfiq+SlnEIM9XDrENVno1ASOWLKlHgih8NHVpx4pE
         T+y34PEyJgXQbG9XQH3cuMoAEO6H2XnGQ4V4QOX1r9HcdKRrv7nLUlahp3sBA0m6YpKN
         xiyajz9hq1mlZCzKbBQiNCkkWhjQBUvGhqPc56Dxxuz7DZHWRP2UULkhaRhU7gim7hi3
         64RpGIwL46b33wlb7m3Vuv+1JlFk8HauD+k7m/BhenLJ/a9QBAJJ5fa5oIjHCs6+DEo7
         cpJVnIC+H5Cl8i97PkYZtiKyy9Ik/Wijh6vQT02eeOD/auOA6OCBS5MZZgqxf1LldB2Y
         9TSA==
X-Forwarded-Encrypted: i=1; AL+hErH2wYVq+HMP/mm6AaqIfPWgm5KYijI32RYwaCPlwfmy7N/ftdY2sEu4qCltu3uoP9YvVVbR6hSp46bDs0w8@vger.kernel.org
X-Gm-Message-State: AB4q+uG/tA5+PHw7sMQf8/+lc148YUDVeSD+4cyf9GGFp0Qqe8D78lUh
	wse75fA+MPp1aMxqUOfSZEOxyjZpWdyAkCLJS0QiFSx3mc06sBuy80foUJGAVEOjkeOVygp1fFW
	BhJWhvVrBi4yRcUSKnCp0pBgofIyNnQpkhit0IK66fsKHwwj4gaiv50ysLY30Rsf5vHbF
X-Gm-Gg: AZFdTZcAOPIj1DMyPTC3e/2DtvHfK5mpZvU20YbhBfGeK/M9OHq5e5rmxev2AFKPZBX
	VKiiUMWAcThFBw50eHoJ21NzZMr3j+fz2qJd0rJVKBE8M3g1DNarjLb4bqwJJehpO2iqTHYzz3X
	0wsR9vsQnKdjyt+kN7fs5lPMoUN3kKPw5eU+QHV54SmPvAx/DvcisIm2wb55oeQXkH1SmIyoZj/
	T5QVxhfn8yDFBrHeOHScF8lHWnuCm7JQtpSRm+xUTCxx+BAa8kEE8bbGX4D2+YC5pR17EYkqs+h
	Hfdsgb20f0epSiSc6O7Cu4fj09Ay0xZhalWCJMJSNEYU+zWWl00IVeZjU6kk7Q6ESCs3xoEwFOY
	KNWoJDCRLC+eZtXjQj+O9aw9rMyPwIOg/NM2GWfw0yQhlFiaJbm1usm8sMXuZ5TbnB+9sNjgPzR
	elNiBVnUchd1s1vUY=
X-Received: by 2002:a17:90a:cf0a:b0:3b9:47eb:c158 with SMTP id 98e67ed59e1d1-3b947ebc250mr1638855a91.14.1797424003349;
        Wed, 16 Dec 2026 04:26:43 -0800 (PST)
X-Received: by 2002:a17:90a:cf0a:b0:3b9:47eb:c158 with SMTP id 98e67ed59e1d1-3b947ebc250mr1638834a91.14.1797424002876;
        Wed, 16 Dec 2026 04:26:42 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:42 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:44 +0530
Subject: [PATCH v3 09/10] arm64: dts: qcom: shikra: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-9-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX57z0WVVNnNl1
 zJhhZhWnefuR0D0GvY7lxAi3bq0Ud0+NrKfbhAmgRFa1yLG3Oc//PHGd+SJ6LeaqBWMXuMKrBfV
 azT3/id+Wz0j938oeiorse+9ZVntWpTPGINISBOSXOfCN94KBmZSDi2AFVwOv2XK4ucggcm3f0i
 cvKzKtnEGa6YzOKOdIQiNS6LGZMqEqcEn7/bnYXvxQ8YoXR7YUtoGuVYBiJK5GQckGow6r1dT9s
 ocIfb6HfLMN2V15DHokedjIbK7+1HDMLz3xAHnX7DxljqF1xWk36rMK4LEtUYoduXVb3MI6UkYd
 gDYoUJZizisF4ieVb/5bSCQ7TKUR4pcmG3Ht59gCpN/rK/HvCojqNl2szy2VEDrB7ciBAQtciEf
 tp6eAyee7CLlsKwmuNvSrkGx4FjOwxLO5WOUzlnQOT/874CneF2BTzCJDEhnvfLgqXspuDPQ694
 GER4JoGTqgXTo9Gw7jQ==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b228384 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=gfsEk818mMD8xhq9cSEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX7UJbePsGuLP6
 nywo8a2m5rACg59JlmaIC76QDYxhnvbo8cBiZvNBm9YHzhLWbWDOHnUmpCF3mAmdsE0zj31lfLH
 IwT3uB2vmg+sdsAmZnK+jObjRhNBQwo=
X-Proofpoint-ORIG-GUID: QfjvtmYipjHKTOUvmTPxWLKsI91MViMv
X-Proofpoint-GUID: QfjvtmYipjHKTOUvmTPxWLKsI91MViMv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Shikra
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..11c594ddb604 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -2488,6 +2488,19 @@ compute-cb@6 {
 			};
 		};
 
+		ptp@4b00000 {
+			compatible = "qcom,shikra-tscss", "qcom,nord-tscss";
+			reg = <0x0 0x04b00000 0x0 0x2000>,
+			      <0x0 0x04b10000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+			clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+				 <&gcc GCC_TSCSS_CNTR_CLK>,
+				 <&gcc GCC_TSCSS_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSCSS_CNTR_CLK>;
+			assigned-clock-rates = <250000000>;
+		};
+
 		usb_2: usb@4c00000 {
 			compatible = "qcom,shikra-dwc3", "qcom,snps-dwc3";
 			reg = <0x0 0x04c00000 0x0 0xfc100>;

-- 
2.34.1

