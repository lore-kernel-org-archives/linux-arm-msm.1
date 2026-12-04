Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370824;
	b=yPG3UBvKwkkKElpor4WkXQJ01td/3UBRGBGfXJ/3IEZQ4ZSo1GqmnS73teYmrCi3K4Bn
	 zXX9cBLXU9TYUuYUipjVOoO25GZoXWZm5fvp9C2O8MZ3NufVo66YXi849M2plJ/lQ3Odi
	 nLwKWhbWACFR7uhByJDsBljaCj4SS6hhw6olyNzf6ifNqFH581S2KKoWemwYJcHs9vbYu
	 +klEILV40XZZEHhw8Heg06PrBYHF7uC+1RjkqRRfEJYzjFsi2ecs33cSkx3OQ/HGPBv2N
	 pSs1p68vhcBTVYwtkYLhNguj8ORm+4TSVlcsfkGtPyRR/omnScDrzxk/nKfmbnrQ6NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMvEECy9nBk=;
	b=w803caksuF2bdsdtZZcUnx4D6KRwdrL5sV6OrLjFr0budqNLw+EjXSCv7z0T8wmhhOXw
	 tTXoH2id9IBuKqQkS7GCxiRI4SPmbGXHOZ+qm5ChrVcHNJ6xrMwRldnycezNpAU+xDpFB
	 YZXY1Ny9V+hgWeXsYMhGglPnczKfYfkBEARG82IUpDnKI12V2XosgXuoiKKs8Ly9dsrGW
	 HMwpWfBaHkBYqwKYfgZjQ0Fuv4S0TfYZolQDNmUrS+2zyVCfGVU2GOS6SLlC8yHwd3A9s
	 8j1J0A3ApAFI8e2QGwIOW3PjZmA7dzeVXQ7dEejnnxTwEYFOFcOsjIDmBkQKTkGSPOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPGdYeh+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YOsrIfS2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30FB606A333
	for <linux-arm-msm@vger.kernel.org>; Fri,  4 Dec 2026 07:53:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E30FB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TPGdYeh+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YOsrIfS2
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GJx6053351
	for <linux-arm-msm@vger.kernel.org>; Fri, 4 Dec 2026 07:53:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMv
	EECy9nBk=; b=TPGdYeh+dtwIUp+ctG+ywe/VPLwQgug9asqKkDpO6KG2LEkuoCI
	+S/lvU+OxvvGIR/womS8z8inYzwhUC3qi38PXXIonzinF76zh3ODJk11/3po0ire
	r4bePCTzFyG2Veun/qmg3VQksin+4BFY9NuV0ucAMjvIqa4CUn2j0A5KtnKO2OjB
	9TSyLBV7DX8QqRjmnWuiz1paQTOS6ky6N/K5v0gA1j7YfXaSfepSprQ8EqOzuAZw
	4N0iiJzq5mrKlNs3LuTuoPQdG08/A0PLVqZWk3GIoEIRvOu38+QxKCtd2xG+0Jxd
	Lhza/r6K4Avn2eHX6o3mRvoPGed8D7iIS5g==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7prf9w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 04 Dec 2026 07:53:42 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso175375137.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 23:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370822; x=1796975622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMvEECy9nBk=;
        b=YOsrIfS25dw+E2YdXRZmio45JIgqTZrlK4zjMtTx7yXnSxIA8mkW3cDYsH3KZ9LW5J
         /jea1z3rJQ0DK1XMeRROF29fvzxFQDTJLLQdWU/AYRCTxvY7irskPYLjoi/UirOdUHHF
         tOIEi+HQxWAmTW4NKf6DKUV/RjCoIhjd5bSYLKYc9GUVV7de3exvNa3ABotwCRbC+yC8
         lERqOiqiSxhmC1Ivj7mS9tlIR/JyEutXT7cm3lS2/AW7b9LyNOsEVlhHlJPJb/p68sbZ
         mIL3QXt+UkOG0EhMnopXG/Uo/YlGpIeduqYxmxIuLDDMjW2akvZebxLg6YSKHz0M3eCv
         1dKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370822; x=1796975622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gw0xgbG2q7XQmiecOcsTn6fnVd0IjqGaGMvEECy9nBk=;
        b=GppjccGyIOq/auCIXwwf0/AYlz91Tc/zydm/31fP+MjTOoNtNICVzXpQ32JOZx10PF
         FsP/33/1J4jItqc6DKBLEab3iVq3yxhB+hNDu6xJ4Sk3SRd7l9c+zF0ZuarrXbTuTbyb
         PPGIAPacgOWhI0lWaZhRATyts9Ooy6BYndbT81+bIVhM2ulIwb4/qJ2KEE37mjnEmCV/
         9f1WYkatacLKCnoG+E41Q17ISeZL8irC5stIfkX6hKpFeE9Rwrtm4Sh7B6eRF6jPtdF7
         ogjC4hzakJhChhE4IlWQTlPcgvuBoV2fIyRc60mrl81B/xKKCuAQF1ETODnBOffQochv
         nXww==
X-Forwarded-Encrypted: i=1; AL+hErE2G/INwUpycuq7qMMcgUIFubih6YsKTO6CrnUQA2sKyak43bXhWMqwblDfs5AVAnVlGKndzkdrUJ949jLN@vger.kernel.org
X-Gm-Message-State: APuU4Z/arljsn2pp3beDQKHsMo5mO/u5G5cs8I6jUfBjlDNhnn0D5ko+
	Ne7GBTYK1ULC3g4Xlj8cFM0bVP7SxaG8DFRcPS7utvSbg4HXzcFWXOIJsAjEQR/BjsGhS7KKB3H
	XI4smZhIeL2H35Nch+zQwi35jyYOwgu4HiVTh5npcNjddusPFo9wQ4oFMrS5hx5ilGRZX
X-Gm-Gg: AZFdTZeUg+0dUyDN26FaS3hQ8RrcI1h4K21U+ATqBIFWJ42KjlZRZ2c0J3bpEJ9xTEC
	tC+rf2hh8ztGEhCGJVsooFpvWxbgMU5fYMNh9AsWKdrOp0XgV8zkxzdFY21p3OVi1tEvXbT69pi
	qOR81NvWVBfIN/L+sxDuhaxGMoRKlFeRqc8gAK3cn0UZWy1DkuZEnaXCkttSyVY582yMWs1HYpr
	he3WP9p+z0q6QeGIMJg6e4wL8/Fo4dE9iA2mMLZSZE+OLI2VZac2wG5FZJmqk5pDhA61FUN2T5s
	2gfUgqjPbUizYJjwfDNByfArqekdfPept0Ytf9BJAGn0F3UQtoXqgMoTgWaSRJJFOhOlXbyjnP8
	EGRd8GyE3EYy+Ca0Er0OiZJPwCDKwKmXGUZcxBoS+06DHoOzuRl3at35JUW3xBRSUeEfxpC/G
X-Received: by 2002:a05:6102:390c:b0:7d6:820a:42e9 with SMTP id ada2fe7eead31-7daec8bf21bmr778486137.31.1796370822046;
        Thu, 03 Dec 2026 23:53:42 -0800 (PST)
X-Received: by 2002:a05:6102:390c:b0:7d6:820a:42e9 with SMTP id ada2fe7eead31-7daec8bf21bmr778468137.31.1796370821468;
        Thu, 03 Dec 2026 23:53:41 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:40 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH v2 00/10] Add the Qualcomm Titan camera NoC interconnect provider
Date: Fri,  4 Dec 2026 09:53:29 +0200
Message-Id: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX46RNaiwDAwW2
 UWmYyyxU/HKBg9QGFw7D3MqrfvJghfSHg3QAEytJ8RNfKnuJ52iSiKuNs0A3V8s3DJyCuJyw+Eh
 t0UElUFDShisFKg8b6mCnd/qxd67fIgdmg6S0rNQ6MQmBJMaCsteV5uZS7m4bA810efBHul/byb
 QYbkOQuG5gRKT55Xue3qgY5PpmCQgaOBqP+4wfJ/TUAJmrG9lpRO3087VXQOalLjrlTzi05BcKb
 iW1muYRn6+C/z/eaNUzqVRYXVg/kUCyDDB5IUhoNLs+t8V8Bs/oBVNVHMxsau+4S3isbg2S3Mcf
 mRLadGdX19aO3ZC8Bj6n0ld7zOMGwnvod1fOZq7JkWZfMP1F51+1wnyJFKeu7/9ypUGf16ZA1c9
 iohUpdmhUMG96BlHh571Uuo4iMUHcB7Lg4JqmZkP6qWQB4igKuTwrSTlgQ7p7ahvpktA4d8Au96
 GoH+oXB1cS5J4Xsq4bQ==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b127186 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=L0aWzXBrikdnKLS3nboA:9
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfXxrmOnt0mNVaF
 ddZBAluG6I/7w0CUeCH3AEx+mXD4FkaRX/5++4Lg4hsp6AjLSLzer4piI9F2HCFZnRiEnCn2YOn
 7tdC8ex1ZxGleiH7F8xqwFNp8vHhbk8=
X-Proofpoint-ORIG-GUID: g28-uxs_tvRNT2xCOEd_N-dmpTg8bL6a
X-Proofpoint-GUID: g28-uxs_tvRNT2xCOEd_N-dmpTg8bL6a
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040031

Camera drivers can set a minimum rate on the shared camera NoC
clocks. The interconnect provider lets clients request bandwidth on
their camera NoC ports and on the camera AHB path. It uses those votes
to set the AXI and AHB clock rates and select a power rail level.

The series supports SM8250, SC7280 and SA8775P. The AXI rate follows
the largest bandwidth request across the rate nodes, with a margin and
a minimum rate. The AHB rate is one fixed rate. The provider uses OPPs
to vote for MMCX on SM8250, CX on SC7280, and MMCX and MXC on SA8775P.

The provider programs static QoS settings on runtime resume. It logs
and clears camera NoC errors. A client can use qcom_cam_icc_link() to
resume the provider before it resumes.

This series adds the provider. CAMSS and JPEG client conversion will
follow in separate series.

Please do not review v1. The Lemans device tree changed in linux-next
(the new lemans-embedded.dtsi file), so the SA8775P DTS patch in v1
does not apply any more. Please review this version only.

Validation:
- Ran hardware tests on RB5 and RB3 Gen2 with v7.4-rc4, this series
  and the separate CAMSS and JPEG client patches. The tests were
  concurrent capture on all RDI paths, JPEG encode, and both
  together, with repeated runs. The AXI rate followed the largest
  request of the active clients and went down to the lowest rate when
  no client was active. The kernel log had no warnings and no IOMMU
  faults. Unload and reload of the provider worked.
- RB8 was not tested with this version.

Changes since v1:
- Rebased on next-20261202.
- sa8775p: add the camera NoC node to lemans-embedded.dtsi, because
  the clocks and interconnect properties of the camera blocks moved
  there.

Atanas Filipov (10):
  dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
  dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
  media: qcom: cam-icc: add the Titan camera NoC driver
  media: qcom: cam-icc: add the SM8250 data
  media: qcom: cam-icc: add the SC7280 data
  media: qcom: cam-icc: add the SA8775P data
  arm64: dts: qcom: sm8250: add the Titan camera NoC node
  arm64: dts: qcom: sc7280: add the Titan camera NoC node
  arm64: dts: qcom: sa8775p: add the Titan camera NoC node

 .../interconnect/qcom,sa8775p-cam-icc.yaml    | 148 ++++
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 156 ++++
 .../interconnect/qcom,sm8250-cam-icc.yaml     | 149 ++++
 arch/arm64/boot/dts/qcom/kodiak.dtsi          |  61 ++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi |  47 ++
 arch/arm64/boot/dts/qcom/sm8250.dtsi          |  50 ++
 drivers/media/platform/qcom/Kconfig           |   1 +
 drivers/media/platform/qcom/Makefile          |   1 +
 drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
 drivers/media/platform/qcom/cam-icc/Makefile  |   5 +
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 673 ++++++++++++++++++
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 131 ++++
 .../qcom/cam-icc/qcom-cam-icc-sa8775p.c       | 107 +++
 .../qcom/cam-icc/qcom-cam-icc-sc7280.c        | 134 ++++
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        | 127 ++++
 .../interconnect/qcom,sa8775p-cam-icc.h       |  17 +
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +
 .../interconnect/qcom,sm8250-cam-icc.h        |  21 +
 include/media/qcom-cam-icc.h                  |  26 +
 19 files changed, 1889 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
 create mode 100644 drivers/media/platform/qcom/cam-icc/Kconfig
 create mode 100644 drivers/media/platform/qcom/cam-icc/Makefile
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
 create mode 100644 include/media/qcom-cam-icc.h


base-commit: 799dd936553182df5770dde7f38d94c8337df75a
-- 
2.34.1

