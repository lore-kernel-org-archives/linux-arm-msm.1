Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576057;
	b=nNgLIiCR9BdnEMispcSwLeqOZsSBOl90tcyJaVjI6klRR3r63KuIqAQuSOnCXGSCtByL
	 5lQxOQx8mz8V36xRdP5eCZyZ+iLZ3k+tBzBKcS7VM3i7LdxOFvczxuacVPKKSMLQYkBRh
	 NlcWd+GwEVUeYvjxn676jk2zjRSjKFhfgRfVh+0T7V00QJVjfXX3jBRSzzHMvG9pSvcx9
	 30rHtZl6Mx/tJMpGKO9Q+Rdh5ANZjVDk5aFoB7j1x/X+FTxwH/uZBs7IhpxttUm2uhkM8
	 QXu+xBzyr9dU9T9Xx2bNax88ZIT1I03gu4yNHlcEi3pJ5bQrG8LVFR6nyT0uzpFoU3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576057;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
	b=gF9zfASUymy7RBqD6BuvRN+pIpzgfXzA2cjmjX6wn29DKZcmqHsQ7WCHV7OIlr/kkezl
	 fRXEwqyk8av1nRTupDbw6AhQBykgR2mP8+smKngWO0eGfQzaNfwOQCO5GJ+failuLNUuH
	 DQmzz7MK2cfgVoRicPGHBOQaBNUecoEF733RzZJtY+NMMpTyo47JV3QaLqUNAQsQE4UuL
	 ywR5B7kA4hKTBpCoocJ+NWL7/SNbsa0p8ElgHNB6b0iXcPQkpwJW4bWpUWOcR9O2DWl3o
	 vNvTiGUB3kexYvoZXFaCYc0dI8eJPS8JXNvxIuvJhDsiyPURElbfIiQbAa055e4QlRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YnyVF4LH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Jt79/AZt";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E73606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E73606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YnyVF4LH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jt79/AZt
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI6JRSB2698054
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:40:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=b0+R3JuIMhw2dlzS+TpMlv
	BM6PjUqA2Mo47Ev9rHjjM=; b=YnyVF4LHUMB5DCwNHnBsVaEWjKnI4bntE/JjaO
	zolyRcWuUOmzE3zrKGvoB2mlhrMnffG8Sr1sLInqWOnJpKmPSY+iBK5ceTDbQXhN
	7WD1zPenMKCIvqp2Ojj9eIxcE24HMiG88AYHU553zPggPt4rjBcwKvfUiWCVWZ2R
	fqd5CqURoJmqYxsgoeaHbJm0CvghKbxXZkL1xFemtLxqua+BNaPDswsf4IZxPXoe
	3oJXSQ26qV4HNj0HpZUpqzzLVV8Td7UOmbitM/LCExqnWfnagldvL+dtie2qJijd
	tfYKD6HsvZ84wXvB5CoqHeha/uyC5CHTznjAdIZa/F981/OA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb82c9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:40:55 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd97f89731so193730a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 22:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797576054; x=1798180854; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
        b=Jt79/AZtFKKZsFs76rykgiwDJmbnMmI259OqiC29TBW1bHLrHW/ubj5ypAZQMb5kZw
         vDA3sLPoWXHqjEFSEXvdxr+5og9xZKnB4CUTfYwbwfYN6oIvBSadbnHs6CqUHhHSPf1g
         Io/nZWeCDnr/jwoT6N+0n1Qdeq8dPrcBWk8n3SCkNII0pj+qcFSOLwmqhVpSvpWQ2Z0k
         9f9oqS5wik0oUo2g0qf1clULjUTGD7ymWDifVa4WKWEA2Mcb53JXwlyszodlJV/uCDZw
         xVR0N66q1ZzcR2aIOefSGWXZ/I7NuJjYMb5OFK5mnBopCIu3So/yZi3zPt/aiOC/YIE0
         xL2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576054; x=1798180854;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b0+R3JuIMhw2dlzS+TpMlvBM6PjUqA2Mo47Ev9rHjjM=;
        b=f8KNf3gLgoWtFnn8+BPC4jKPi+jN1MUDkwW5jiUiKE8beEzRDlYIDax4ELn03vBcxy
         HDbnGjeIRPgmQ0f1hNY7oYaaXahgRUbEDTlSm61ox/Li/3phky8iU5INSRcEzHkrO0Dd
         y+EGQ/XS3+WCb6hPs4Mcd5muysrNx5FWCfbzrFp1b11+aAmfnkkEICDiM8+6oP7tvJ9i
         SIZM4d9rDg2O3y/ZQgscwlbEg5SCTaH+qTU0ZhMUxwnGcJMxHslESHKGh1VbOOAAourH
         ajvx8k4iZDrw8LKOb0qXu0+9NAuWKJHrsZOF9gM10rynxuAs72NzdK2Na+8oas8GNGbw
         +Jtw==
X-Gm-Message-State: AB4q+uGSh/CfIqzjQeT24SBYh4u9PTRVeTNLIoqe+EIcU7LfXQJ6uaOJ
	v5KcCH8dA+w+ucrbwg4xvRo4fffcLZbSN61Ed713FmuyOsiTlLtvmOnX0Gk57ktgpS+NvtqtnKD
	BkJh1JxbBe63rUV/KBz6MijqHwCGvAmklL0bbAHUbS/g4toyddjtEf3rfnw3KXVv9YjD1
X-Gm-Gg: AZFdTZc0q1ddvq3l3CExin8UhQly4WKSKpo7ZmVKCZV/GnDnbQCbinhu++iAETfcNYM
	SWXFxEhOc+QK71UV9eSrPcXKHLvC7fM+KNYyAKgoKgR1haELA5iqiEhAf4ixH/q6paZ51BZd3IO
	vEi2XmcA8imB+j+vlO8wSrW4l5AdzDdiJjV2oICqhtOApHJ53eV1pPed/8trV2qC1NiK1oXWrdE
	y3KFWrDTUKkyEyYq1b7klGmvseq2GsCyaaKNIKewVnrCggREXEdu0TwLtQ32tcF5E9Q1y//4NdP
	+F0Fo6vD5sDtgrm2/NMvpNMY/eaV/YG8THp96XX2qIHKS/7MNtQxELO5OqyVS9fPdKgCx8OxP3Z
	DJ4tuwKzMK5IffG6Jw0O82Uajv53NiLtvn6GkWd/hPhSqKiQ81hF2M8uRZcDgyXiKd6xuhOA2j5
	oY9VqYMp7RSARoWMg=
X-Received: by 2002:a05:6a00:3695:b0:8b9:3df3:5106 with SMTP id d2e1a72fcca58-8f185bc2257mr3592166b3a.7.1797576054098;
        Thu, 17 Dec 2026 22:40:54 -0800 (PST)
X-Received: by 2002:a05:6a00:3695:b0:8b9:3df3:5106 with SMTP id d2e1a72fcca58-8f185bc2257mr3592148b3a.7.1797576053630;
        Thu, 17 Dec 2026 22:40:53 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm9779152b3a.34.2026.12.17.22.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:40:53 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Add IMX577 support for Monaco
 Arduino Monza
Date: Fri, 18 Dec 2026 12:10:30 +0530
Message-Id: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAF7VJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3dz8vKrE+OLUvOL8Il1zS0vDJEOTxCTzRDMloJaCotS0zAqwcdG
 xtbUAQPsF+F4AAAA=
X-Change-ID: 20261218-monza_sensor-7991b14ab7a6
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797576047; l=1212;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=UL40kB6F51D7y/OzGj+7zS6a0Zl7naW7MQC0Wdx8UeY=;
 b=eO+vGz19zQOagYXOypZKMkzhiiv3uLOaVelYpnu+Ewvz7QwpIcjdRqnO7a4FbSqXajdLrdNH9
 8WgfVe5YcRVBlzhyWPOBtcLS3YvjrleAKXisJMw/z10fHMf7Hz/p20c
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: kAfm6Pfr4mDrmNZcUg-PXuzJukG2C1aW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfXw6Fa3BtVAf0g
 4jivdnSZPwsl9+ezkmugR99TzZ+dW+IxlvH3nEVAh6bIACP05jFNDI1vW1n4nEeS7brEnz4aAgk
 VHwarJiI891pygWpYu8At/WB79DmFfY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNiBTYWx0ZWRfX4ION6ZgXDbvD
 YdURrs2atHhYPeVu2Qnvo/gWHUj3tuX7QKVhfafJ+a2o/7bP4zdcqJq5HGtYCwYgK01F2wu0kIZ
 M12frIka9JyG0A/NVCc2Z41EKLo3nGdAr8SdrVOPrKvQk/yGux4w/hIOLxa3Wa9q41lWV+Tw3v/
 zJKRcVRSFLBQ2cLgbB9izdFP9yGPZ+RvyskIUKuxlsGHYHl9Bl8yhd2SDaA9Di2ntmV4uCoyf1l
 js0CgljXcOItYXgzY5NVlX2KJklwJasIZ5yu5EIC8COa5GhSYvSmVMeMg4ogwBYQPhyr5dFmm5t
 l3kjPjlZl26USU40vqut7gitelG0GNOJNZlj0GsbjjPoYam7rl5tnSXo1JbBqcEvkpZN6tGH1Ib
 ke+XDW36/gH05HDqt3s04EuxctwaENcmkWx60we5udjSDkJdHWfdApQeycgepJYW0KQJUG1hVeL
 nqoskFtGyteKEDqwX4Q==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b24d577 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=AIaEhjwAKverxwsRFK4A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: kAfm6Pfr4mDrmNZcUg-PXuzJukG2C1aW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180026

Monaco Arduino Monza is based on the Qualcomm QCS8300 SoC and does not
include a camera sensor in its default configuration.

This series enables an optional IMX577 sensor via CSIPHY0 through a
device tree overlay. It also adds the board-level camera reset pinctrl
states for the three flat camera connectors.

The overlay was tested with an IMX577 module using libcamera:

  cam -c 1 --stream width=4056,height=3040,pixelformat=SRGGB10P --capture=30 --file

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Nihal Kumar Gupta (2):
      arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl
      arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 72 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  | 21 +++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 4 files changed, 97 insertions(+), 1 deletion(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-monza_sensor-7991b14ab7a6

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

