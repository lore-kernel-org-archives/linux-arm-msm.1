Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023615;
	b=IUxe9oPHNp5y3Bvq2Ma8cNBDbJWYIOxwid1V5UdxeNn2PFTsWeSmvDIHvU/Ucf7512/t
	 kkbTM5P9zb6sOiyMBrzsx5A7qfhohV8RtFHRedFNxxB+Q673UNmdijAYqgh1WRQNz4OUr
	 TFdNui2hwX5p8LXfXILK2GynvwCY3Vz1MRabunmO+RshHgiPz6lvmPcfEab8Z1C4pyHav
	 S7BHrYYVIa/v/0tjkXGlacMJtZwv2kUEL1lYP+WP5WoR+7IYdvhYsRYWAVJjtNzzTKFu2
	 DTqTQZHITStLqEdrdZ4FJmcBhibcoyQGkwSSGNWAMAczu1pzTEhZYZbQv47XCikyP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
	b=ygDMhq/SD3mJtflHFe/JTJuogUVVmGqNUxpehKSmkWouRMXufPNS+zea2gpreLSqD62m
	 +vTJIFJMgluboTUWrvfoyVosYr86sa+KDcHVi8kwJ/b26qiFq0HyBZzgL43w/66sQSJX/
	 0k2imfOYlwasXtIpgah+9vBRYOAWCXvjIRdb3JdRMujWJaoWdlWZywZq/atG95pfZDD6X
	 srSjNfX41cqjYl/Byg1nASbDwXC6XPiOBqLeHag9O4FfgqdseRnYsASFj12pYVIllQIb6
	 vB0FvM/VaMdu4c1QuNypdkrZUrwJWoI07d/qAkP1ROyTUU8RPuKRN0BSG1WnWEcPp9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzR3Toma;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gdlYNR0w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5C0606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzR3Toma;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gdlYNR0w
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN963f6985897
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GtgtvDXjHa+3yBv9eGWp4j
	8hWZ72rOj3znKFfEND7bI=; b=nzR3TomaCq8i9Sm1aUzeFmOswoAx7d14rfJEGc
	SIhN9FYrhCl/AiW2f/1d6Hvv6fCP9ktzoJNSOhcXee0y7+w7i/iZwP489fsYGCCa
	PdykYvmCBCbksEf0ckmKN7yDONW/8gg01adLYCU0frqKSVJd4yR7+dyo9k2+xMEt
	rBNhMxdv/tPTmgZNTdAy8Z45ipdTVwxoM7hpy/FQabyam7JVkmK2qKYigzQSQKuE
	4IGIvwq6OzPp6LUBm1v3kxtXatZXiwD5fLxBEeGxTRgAe7gxrJD/7vV4d5Fa8jIv
	ZgwgT3qz9m+QsBardjmiK6G9ZFStcVDd+cISgD0MfsACN1AQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcegcj1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 11:00:14 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so1372661a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 03:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023613; x=1798628413; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
        b=gdlYNR0wFSokMsWZiBA3hk6N9Vs1/aK/sKdBkLyyox69ayn6SU1hcjwy34dQdJfqVZ
         itl0MP1UFB0/GKV9s0X3UDePMHPT35r4waV53RVyEIq9zduV2WbBpLtF5wQh6+tXQr1K
         Hvcks56pe4qmxHatPy8GQEL8MZB5tkdz2dlapYxCpsfPTt1vfxdXh0XpK59bYPJX4Kgr
         ob4Ctlu0OV0Y8N1I37yDK3XJCtW664m7HZWTVtbc1epMAaYFCpgVRkUdEkMbLkd3xqM4
         MdtFSB7OEeDYNZu0SJrTlpAykEk2ZHw4mHb1YO6bVT8+2tPGzLETvCBACwY5Cijt50UG
         Slaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023613; x=1798628413;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GtgtvDXjHa+3yBv9eGWp4j8hWZ72rOj3znKFfEND7bI=;
        b=Jf+tCtJ0nqIL9R9j75g66apa0F34rprv1eMfM5kenklE+aVk1U6mGEFzgfnifgc4UW
         96eccM4FEftMuEiLYp02gkc6+CkxIkD+qoJXbwVrvar0ciexGakVDgd60SZWFxrHJq3E
         fNgHdp3jbMNaVoJ4mG+CMgrwYhqN/X5BqZvrvb/dPB14EBtzeWGBKTJ6QcrsKcbMwYLM
         B9ZzgaI++0cHJAuKPuHY6jCtG1XuE53trS1o08FqD9B8yF14GeJ7ulI34s2Caq4GKOb6
         W91rdifB3BX0jgSDp2b5S/DkpRNAicrEYyySrv/ISXIYO8wwDerldq7tuZJLLiF70e45
         qNBg==
X-Gm-Message-State: AB4q+uHIS1QckB0r4iBsk0qf5QFRxFNAJW0zv3O+6mTK/g7nOa3Sj2WP
	gPhBU2TCiw5aL/2C4JxVg3KagJM4LkhD8b+NviKSJJDrfv1GmGISCk0NUIqJpkRCWA7wiVcVOwN
	jKazq8nvnuwzukJAaP55qWn2H5DgGg9g/i5LekqUXnyjXe9UEC6t5f2cr4Qd2MJ++HU36fM/RQV
	UQ
X-Gm-Gg: AZFdTZc2fVeRJx9LTqopFLm+rUBVfP/3gx7e45ZKF0bedp/NDPI3raTYrNeUN0k0h7a
	1a8wE/3+diu3IrO9Ghk7L3l0PmYTW2XHf+WBQ7DnvcR2JVOTpeYP4wN7+fmd+8iV8VedCK6igiZ
	hGPGmSP4Whi3wkjAW1Haa8SMRQejSiiK0QswVSWNbMZ9rFY7CPBk77/t8SIJz9lIVyTre4zjall
	7qBvvbO8BDk7xRhSc1tyAz9iR2D//D6UGhqY+y602GPpghbSQTr57S/ZFstdnnJ7i5cT5eDu/g7
	+NrQtWduTP3tZstgzniTFfbQVHkjhzWJQ9xhCIIF1LhQ96l6oKFQd06bNquZYB5JsInk59myH5X
	F7PVpkNkNPyI+9JFhfEjN8AYkn95bXmMcxBBgF0mqmustVn9ynaOmembriOhaQRy7IH3sViresd
	hph+4ZF9Ijbevr2wg=
X-Received: by 2002:a17:90b:39cc:b0:3bb:a373:d99f with SMTP id 98e67ed59e1d1-3bbbb225544mr4284244a91.11.1798023613369;
        Wed, 23 Dec 2026 03:00:13 -0800 (PST)
X-Received: by 2002:a17:90b:39cc:b0:3bb:a373:d99f with SMTP id 98e67ed59e1d1-3bbbb225544mr4284219a91.11.1798023612792;
        Wed, 23 Dec 2026 03:00:12 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:12 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v2 0/3] arm64: dts: qcom: Add IMX577 support for Monaco
 Arduino Monza
Date: Wed, 23 Dec 2026 16:30:02 +0530
Message-Id: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALKpK2sC/3WMQQrCMBBFr1JmbUonlLZx5T2kSBJTG7AZzWhQS
 +5u7N7Nh/fhvRXYRe8Y9tUK0SXPnkIBuavAzjpcnPDnwiAb2aHEQSwUPvrELjBF0SuFBlttet1
 BUW7RTf615Y5j4dnzg+J7qyf8vX9CCUUjjDS2HRRanOyBmOv7U18tLUtdBsac8xfXc7hurwAAA
 A==
X-Change-ID: 20261218-monza_sensor-7991b14ab7a6
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1635;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=KgR5yK+QoyEgP3wJR7vMSkGDko7a5MInT1eASpi9+JI=;
 b=1oovBeTLALEtSYfGFRIWAKo4vMcZlviXLguIhFSmQlChruYFD4rm0ciIQTB00DhpgfUDZFNDT
 cBPTgr7yDMuDpxa92tzyi/s5D2EVxlIQATmofRxRRzaKgxxjR1gijZy
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2ba9be cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AIaEhjwAKverxwsRFK4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: xuTleGvsIpdkPn7k8VPtvqD50ZrnMDUT
X-Proofpoint-GUID: xuTleGvsIpdkPn7k8VPtvqD50ZrnMDUT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX5n+QJ+aW5F//
 Jhqyn50H+M6r9K6JE89eGUTwYDl6WbJWhObcHfOjGnYuuxHL/sMOwWwu3utNwHdLbgD9DifnIX6
 FAlXzi3gvPuyGhGqAuwgqWCoNhCRMp8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX+VOde5DJXXnj
 2OkldFe7MYxK5KtghHBh9ZTF9IelN0Z86ccaq/bOM/bN82NoCb3XzwtzH1ZmUeonoZZQPkyMCZx
 pAY/XUhKtRopFsR3NWLaMJ7JYOubifoVNxOQ1IWC9U+4DifOAX0IyyFMHoptOgoTj7k3Xa9XnvS
 qt5ghW32i6Adtja+NPqfz5AQ7tlsZ0hxpZWv+k2Dd/BNBCFoMSz8qRiaVO2PPo3T82aOkTwzN2i
 hrvrQwvA90rUtEVfvunSDynoNQFSdINL4QqePwU355TOR1VSvuS+ovmkbQJMRlVVp+z06UUSW41
 ypnI6kMprts4Lcnxk06LCWTOKeEKuEArdaKnSmOaawOL0ODr7kR4GEg9rXB4zYLKBhvUWWWqqqh
 SSZu70RfWJ9riPZ2AcdtsTy0xpnSRzS3wgMJNCNQ1qFRKvtqGc8ekdvik0DC9TfDI+3mE6tyOCf
 Itq1K0miMDffoQVEsQQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Monaco Arduino Monza is based on the Qualcomm QCS8300 SoC and does not
include a camera sensor in its default configuration.

This series enables an optional IMX577 sensor via CSIPHY0 through a
device tree overlay. It also adds the board-level camera reset pinctrl
states for the three flat camera connectors.

The overlay was tested with an IMX577 module using libcamera:

  cam -c 1 --stream width=4056,height=3040,pixelformat=SRGGB10P --capture=30 --file

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Changes in v2:
- Add a GPIO line-name fix patch for FLAT0_P17_GPIO; camera reset is wired
  to TLMM GPIO64, not GPIO65.
- Drop the unused qcom,sa8775p-camcc.h include from the IMX577 overlay.
- Add Reviewed-by tags from Konrad.
- Link to v1: https://lore.kernel.org/r/20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com

---
Nihal Kumar Gupta (3):
      arm64: dts: qcom: monaco-arduino-monza: Fix camera GPIO line name for Monza
      arm64: dts: qcom: monaco-arduino-monza: Add camera reset pinctrl
      arm64: dts: qcom: monaco-arduino-monza-camera-imx577: Add DT overlay

 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 71 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts  | 25 +++++++-
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 4 files changed, 98 insertions(+), 3 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-monza_sensor-7991b14ab7a6

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

