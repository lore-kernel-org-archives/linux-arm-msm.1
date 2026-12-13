Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188154;
	b=0lPMBA0Ab0A66bvDtqe86ynv6sgVymlUvmjB2W09oAq9f5OdqyhU+pOdwKPmVReV9r8/
	 nCtadzu0l9l96A8j1vi1GszEm5yQVR6ZWuwyoOvgnkrDC/NI8lhcCJOP4dnwN8Fn+/ZFr
	 iIBMfDTmAez3sS57bGCpRKTlc0dU7MEVu6lzLH3kiZrX6oD6eeAZ/RRBejNE7RrAFeuTw
	 FZHdcxQb5nDGdesXWk6Jf2zAYdLD7uaCJ4XgjNrMby0SXpScayYZ/S5C/+viCKuf6tUJC
	 eFTaynK1I43n33bwu7C8SQitTyGCoWXuBHjLdHbWyJFYwnZt2s5ZEitwPftRYHoOrUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mrUbjRjqC2FDcFQIXn5eOLpOsFmCmvTdXylhZS8H3xs=;
	b=3jyuEoOY9utZDXzV8vv+gW59qorUXDn8+DvaJp0R7bvb8K2f1+YFn2aTxYEQ60mcJTm+
	 JFkQBW4daq7JFpF0VzDDc5vnWr8PT7Tf4mlNhHwptVgdwbLAkqukbeDkiFYNshlw+oPdl
	 IMd4QmCgt4BwpLyCnwA2BbG39AkfB5ucfranHqsCQ+VE1WUyMB6rB5yjJyRM6PDZHuLBy
	 fKtacncsCNUJN5DFsUOVjnXjs4FduQAxD2EVL/vOB83QVM/ESupkvQ6aoLQX16g0Uk+do
	 yJSytvCGmIj3tR9zzo+K5oHjxzCBHqur00xwQ2m1pXs+9XrzXQRpxwr+nZgGENJvepQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZLeROF/3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dFgmy5Y4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9654A606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9654A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZLeROF/3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dFgmy5Y4
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD19Qrd1847925
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:55:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=mrUbjRjqC2FDcFQIXn5eOL
	pOsFmCmvTdXylhZS8H3xs=; b=ZLeROF/3yFYVr0ADvNXNUWQG+bSpwdRDcbhyj6
	BM4LJ9vbWXL4Q6zfRQZuvHKCThI/lSgiwfUPRTgAgrnpNIVUGBdDjU40ib9xHza0
	Ild5wXZG7EwTu3j/o/ilzKyfcmZZF1La7eWdB4uVtJRxT/OBsLUf0RHxJiBXHFxB
	sr09FB28wjFYxcO9E/GNjfEI8GnPShQWg+YmxOg9c/gf0Eet2S77emC+y/IETwGb
	kx5Sw49CC5lk35EW6l86ZyvEkc+Ftsp1e8rPoUE/CL1okjRVjxlXLBe0kwcJXmIg
	KQOdv342vrBzUCtsDd+g194/TtutbZl2I9v9DkNDwxoixonw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykvbajf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:55:52 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-536778a8137so47013861cf.2
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 10:55:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797188152; x=1797792952; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mrUbjRjqC2FDcFQIXn5eOLpOsFmCmvTdXylhZS8H3xs=;
        b=dFgmy5Y4KURKXB29W+yDJWGZC3Pkq4UeA0wHLNVChURkmD9gmpWh9VdEalwE1dto//
         HQARdnkxFgv3sHfoP6i2NGxvdGoBrliprGdP0OrkIrexkSKJxnSFpxkHyRC9qyfRmN5d
         kRBjDPD0g56ljuZiT6qzQ9kRXELbi5PjmGlQL+Qfns+m3uWhWQCsPIokVzNlLv+eNiwN
         mIFACFq85H7CPfZIsv7AqoQF1fBpj2vrYjGkC+2Ci3iYfokT1ykB5rRtddZdc8h97m2y
         n748EdBebQsQx8JAJK3x9NGSvP7+ZF13AIGc3G+8GafToZT+fTeL+op932YSqZV5HiU5
         TgmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188152; x=1797792952;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mrUbjRjqC2FDcFQIXn5eOLpOsFmCmvTdXylhZS8H3xs=;
        b=xdoqSkd4T3iluSr6InpZg3DI/sdcorIU0i+zz25yLynoiKaXv6GHi3FRExV8dwSD0P
         siMyYoOPw3w/FSvFEIStFVuLMJt0+VjriXSHHNWDq9v4jgYGcbiDKjb4EmkjZ3IwVtXG
         QgBwvgX/YKX70hjjUXtcUSJeqLAP9ickP3cY1477owRoIh5N6Fqpzp/wxWYNiE94mXxV
         jiv4dLjVAx4aZL2GeUN9oUjCD/OuSqFldscqWZHkLUKRYbBcKi8JPoc5JBhkPKl32L+Y
         kvxezBzCveWW9K0otNlwfADnr+OLcAYW073ytPJIIa5VUQtCTpIvWBgM2ekwYcM80OUx
         uzrw==
X-Forwarded-Encrypted: i=1; AL+hErFOAkk3VYU1KtXKh+b0qPQtTzetvyjx/3HO0/PGgSSm+cyraTROBNfu2AE6mC5uqHl1USJi+I3e+zo03uW0@vger.kernel.org
X-Gm-Message-State: APuU4Z/BUcpkniJUsKi9TQgadHrn5SmjHHQyhTFxNcLxaU25uxtMMB0V
	gSkeSg/WuezM3Uz7iOs+7AQyP4tvM975uM8WH7JS8tD1zXyP7OyxnpYu3cVEGODCJ29qvhMdbBF
	d3sMi0jqzyjx7sLfs6I8JyGACjsLuIl01PBk+8OTECxUU4QxhoUMnqLxv5mmDVv5AyROo
X-Gm-Gg: AZFdTZeBAL1Cvec3dYdy1u2U3veNZHK7ZEXqQqOUUxb1J0dqqr/7pT/4hxYWs4d2Qj1
	GSb13vDr42u5TtV59MXRmblFGhgBxbLGVoO4EJIDG2nOP+8CBhGt2gG1e0tcjQ8jgjdmWwJe9oh
	7kMJKxLd5uLC2OmMefIce/PXZERuRcVvETyKdP9pUX8qPWwIMQ5Ss1N6TnE2vqZbLOoAe3Z1UoT
	YaIHSVVIN+aJoZWOmYujs7ESCRtv9J9wilKxsOcKcMLUT6LCOvFGP4JjzuC8S8YtDTyageHTVnL
	9C5Th8tRQYbgKuoDx/TzZsJx7h70ZXgB3ElRJrpoTZBxO+kd3vS1JpbhtAuVl0wW4YK5LJ7vy+w
	QZCY0Y70YUxHaVjf8WsvUx5ZOPyW4oRDblge8S4eJWs291lKoMJ45BjZx5sLCIBA9v6CTNFcqRG
	uF6f3WEW8MFiUsZU5dq0Q6bs69tGPGS3/ZwuFSuR1bjR8meHsX6zvVgN4vg0WmKQ==
X-Received: by 2002:ac8:5f94:0:b0:55d:17e:f7e with SMTP id d75a77b69052e-55eab5f74cdmr79876191cf.75.1797188151643;
        Sun, 13 Dec 2026 10:55:51 -0800 (PST)
X-Received: by 2002:ac8:5f94:0:b0:55d:17e:f7e with SMTP id d75a77b69052e-55eab5f74cdmr79875901cf.75.1797188151134;
        Sun, 13 Dec 2026 10:55:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b5bebf962csm5296301fa.12.2026.12.13.10.55.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:55:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 20:55:36 +0200
Subject: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: disable L1 for the USB
 controller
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261213-rb3gen2-no-l1-v1-1-7cabd241689d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIACfqHmsC/yXMQQqEMAxA0atI1gZMq4JeRVxMa9SI1KF1RJDe3
 Y4u3+L/CwJ74QBtdoHnQ4JsLoHyDOz8cROjDMmgClWTIo3e6ImdQrfhSsi2Kkutm9oMBKn5eh7
 lfH5d/zr8zMJ2/08gxhvFOJ/hcQAAAA==
X-Change-ID: 20261213-rb3gen2-no-l1-ec5443396bd1
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1392;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3kWZmoRKMjLIKzEpg1X/lvhrlC3BuBZiFeDRUzclmY4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHuotApZOfBZJ0aK7JIyGJwp7YGESVnLNpXTtv
 pXRdFlj7NaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax7qLQAKCRCLPIo+Aiko
 1YjZCACvYaSMQs/CaUTaJX4Sw8N1F4ZENeLbY692oYSGYLsndyynBrqERKpbfOpu5DN5CxVrHDw
 FYqK7vcPom9aIxo37NPZJf+OZxYmpwVRy8fUbGmH0ZYCoRiv4ZnKpdraOQKlZGSuMdPi6i1jLLm
 N+jNd9Z/W4bMulxfJ1/srRx35j8aqD9t538BmzB9FO5gnMSoIVPfoVdNFyVBcsfOsdf/WA932st
 mdoBdf1P5asArgHp3dx+MyGWfDcxxgHucnIvuYLTUbEs86b5XGfm4ax/8nBAhk0GKg7Mgxu1Nk7
 kG1c9ZYaLZ7TIkjtaxrfA3hnVuw45QIKq2T84uis4rhYgrBY
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA3NCBTYWx0ZWRfX+zsZBOwjXsF3
 NJD5JleurmZ6hIL90v3dRe0amtF0MJgwQv0lxuEYiTu4BO04H0QBcHzhxK3faPn2j4ajDKgo/HN
 okHMe9VgZzbhxYOvAj3CJ5850KunUMQ=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1eea38 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ryBuhyfij4G2Y6sdVagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: gv7thVcZ_Ivrct8jjzb2frmEtXADwzAD
X-Proofpoint-GUID: gv7thVcZ_Ivrct8jjzb2frmEtXADwzAD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA3NCBTYWx0ZWRfX+eYtwmPyAcbm
 bP8Ic01BUgWONEmYPt7QCQLnUQHV7KzY5MAOQszP7KAo2oCOFQpYs8zXycXRlXbmydDtNoRX6t1
 3YjN8jpHtpFld53cTEwWWEYq1iomafGr3yTBPr04c0scL9xIkvNRDEreB1Hxpde55jahLLhKhhX
 +hYPYu65WGLSBf1pOmLO9Vf+FurARlLHYbTLwsT1IZmjidYFzd0DCDKVB3OsfGe677X4JsQr9rJ
 koiy0iOolv6k/uwc+leblO1XqNwb68P1IaomLFuQnWERkn2uZP6tGlnVdJMaro4qTfrMx1Ewnbv
 Cu7St6TqoQ4I2ayl1VDO2XdV6+LIgJhodSwMQv/Ce/ViJWayc0oRt/vnyLy/nmt0LX/XE33PoCM
 tdi9Yhbmt+JSv429HIBhiC6Pa73a7AHXEGtnP28x6s1Q7LXM7Uoi2tzTAFZedf35RADfqmTe++r
 8Fw3wvmlkSQiGdKa+8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130074

The uPD720201 often dies while its hub is being enumerated:

  xhci-pci-renesas 0001:04:00.0: WARNING: Host System Error
  xhci-pci-renesas 0001:04:00.0: xHCI host controller not responding, assume dead
  xhci-pci-renesas 0001:04:00.0: HC died; cleaning up

This leaves the board without its USB ports and Ethernet. It doesn't happen
if the link to the controller can't enter L1.

Disable L1 for this link.

Fixes: cde64269eeb8 ("arm64: dts: qcom: qcs6490-rb3gen2: Enable uPD720201 and GL3590")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 6cdaf5d23546..d2c4fe31d84b 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -914,6 +914,8 @@ pcie@2,0 {
 			ranges;
 			bus-range = <0x4 0xff>;
 			reset-gpios = <&tc9563 3 GPIO_ACTIVE_LOW>;
+			/* The USB controller dies if the link enters L1 */
+			aspm-no-l1;
 
 			/* Renesas μPD720201 PCIe USB3.0 Host Controller */
 			usb-controller@0,0 {

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261213-rb3gen2-no-l1-ec5443396bd1

Best regards,
--  
With best wishes
Dmitry

