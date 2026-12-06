Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558210;
	b=OoV8jFZpStlu5RSpqWY59YV2LGQ4BXEA+gUgtZFXZhUd2iqGBmPUPmfHCzZwY7myxdQk
	 JRQTk1wEPBn8tfRE6xbfamg4O/p5MGDjwxOwzX1/Szi3EeFeBrh0g/yyAFk0nV0Ptci19
	 HqGVwc95f7y6+QKlDKxmkTvKX0qG4OlNIwNmUh+BlfVrfhEJvSjOGyCIswKQfwAC2Wt83
	 nqChJqcTrO1M1CA7fEZ70PGjagrtz41Bxq0d7HcEsiiwyga4vg5aI6JOK2ot7fAp/iuYK
	 SByrWbCM/pc/lHbSLjG1m7X24fhe1l9u/8ubkZgGJBMQ2xk/QgjQE/mN8w0b3mPTvAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aF2APCIlPLZhd7d3Hg3XMscVyyHIp5TgG3TjUFBIUng=;
	b=HsyBT16v38s3rHuMOEcOfaNg1xOdkKh5jfQkwiYSIhPMmBTbuAPXrbLaAKNRIKbbPUkA
	 UF/TG2iut7JLPm+3kv6CQsmdRFLuaNAHg5+DZngt2Nr4cOHUVpzuflfuHNkLm1HjdWN82
	 29sAm4qIZw2TL8kQRbvpjYZJP/gfYVf2xg/lLR7NbbrMUdOg2aMegG3RmwTzf9oq0LdjB
	 IDSHJmNpQtF2vDqxhDezfhuqZtMMyNA+gqG9wxxQ1OOxByb7QOSRGzUp+GNGYZu1vlOPF
	 pE5B4XU3WQO4fHB9fU5Ax/o9NraAw/y3gBQEucdou10hRWChZ187J9KTW8K+DJjY5gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ixkv9bkf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Fr0d+CT/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB16606A324
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 11:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB16606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ixkv9bkf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fr0d+CT/
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALcas685258
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 11:56:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=aF2APCIlPLZhd7d3Hg3XMs
	cVyyHIp5TgG3TjUFBIUng=; b=Ixkv9bkfz8vzGSRfcLyHKgxoNIWpYtB1/FLEUC
	NHPrzD2a4sCNU7Nli/wToe6nKfViWwDXAo7HpL1ww8qJk6mCK81u5UoeFcKUc3P4
	MnMqHiw4FCZZcSJTRiWsI+dHr7ZidzVlW7zAO4ZU4o047kul85BBOHKyCDGQ2TS9
	D1ONQOZ8QAbf3bHbvAVBIT0hMUyYc6dziPQMbFVkKfNLZrHB1lTVSrhG8UOinguu
	DQ1ILNQlTCAXYp/OWI0ZF1WJQFJh/I9Uxsg/KMp7I9uzDMandjFMiD5eWu9lPtUx
	J1lvnaLMHP2pJshb0MFCaW+k/u8ZAXlBcsAZ7W1ldzPdapxQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4un60-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 11:56:43 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so5265027eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 03:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796558203; x=1797163003; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aF2APCIlPLZhd7d3Hg3XMscVyyHIp5TgG3TjUFBIUng=;
        b=Fr0d+CT/4/sGHaM97TaUO41muUTo3fS4m2cNn+v0KD9qOR+tbehGDAcv8jXRVzYpWC
         tn3siFQAUxKZs6QwTopWIsZOg6fh/eR/Xf5oSRh4eGOdF6dnvMwzpQI5lNVmIG3R4kXa
         pe3z1LY1n46nIxDn7FXDydkik0pXSjQnEfGjVRa4oxE4vRXKMM34Osa/OCrBaxpZO3j4
         7FBGcGqL4ILMe/IVf6Wx1+9LFissllIMrq7oH20MIJUJjLL8Kdfo4F7qOJctIGuRkQJy
         1Ws1J2gCM9Kq42z5XcyVB+q7RUBl2uKHT6CNM55yrqKTan87E+URISppxvS4c+pfu/ag
         4m0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558203; x=1797163003;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aF2APCIlPLZhd7d3Hg3XMscVyyHIp5TgG3TjUFBIUng=;
        b=kKV+ngkF5K2QpX7hRbpOd3DlvW8yWhPc3p1hfidOynkexzQhWAxV8YQDs3B0fpBD9F
         coxgEjrKsTXfQL8dW30mBJAtC2SfcO03MHEaUyRKD8ZBsO3NOPXG2p/yB9zLowjH/qIF
         Y2WnqhWdcYwVdRT7xwAZraXmJdZkHrLFTzeAEdZsXN+jRftrA+/StWSw1dmqGzrKjO/u
         zgMtZFHci8mRMfuTVqGrVAXEjeZ4lZEGZDakZbc0X5gBv+u7HAevFcQrecHKPNdr18HT
         /puXNOw/spYAtJtNqvcD8gZWcaohXSyOy/EIZB+lXhJabpqTKXcL7msCFK2ILgquzbFe
         UTRw==
X-Gm-Message-State: AB4q+uEJZPNEbls2CpHosi/Axkz6CTgrPeRXrAJgsd3UMekxoOCS4vjH
	DneJ9xmMlFcLa+frTHQnK91uR0CPkVyjdzVc37orQA0EzTasBOECUtcxbnwQykdeJoBuDBkgOqt
	UfUzKx7+bZi+5gSohDqMtfT6b+Ej1o8cZ8pLdhZLcfzOZ98pnjC1iWeypPQeD+lMYZnp9
X-Gm-Gg: AZFdTZeLRf2TOTfEGX0CIH0D7HZEHU+kjyoEEHO7lq+Me6p9vuQXMx0rOCZvuXB93pU
	8YaKQMaqP+mdsiQEOeoqQA6D0Qf/S3eGR0T1TCWRyjpuw8gqewRYE3WHMZp0UIKW5dpDYaKuMqF
	lJXRg5p2CtmMMn15yE/wlk0xfRm7AUDOBRW3u8vM9/e0Ybhj0HTcabhzCYfE5Z0PP535Mxj5YZp
	tLjfQpxlWs39Y/KzBxhrcDxrq++DexMYAEKRyjXRQ/9kiWVmj/GL5bLtmf22VarH+HTXG3uODa1
	qlDZlTD8Nd0AV9rOmyKW127e1CiVz73o7M5jW5b2epxoePZdjNd+4yxmyrRgS2nNihq9djfPj8V
	3T5+iolwXNJ4T+vOCIXax36EERp/AIPHxvHQiP37m5Jqhe3eQ6QTku2yg3CvBvEYjuRrUilNh8U
	fzMF4VRf2B
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr7560632eec.29.1796558202468;
        Sun, 06 Dec 2026 03:56:42 -0800 (PST)
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr7560609eec.29.1796558201859;
        Sun, 06 Dec 2026 03:56:41 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm30568621eec.26.2026.12.06.03.56.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:56:41 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Subject: [PATCH v4 0/3] Add Qualcomm SPEL powercap driver
Date: Sun, 06 Dec 2026 17:26:28 +0530
Message-Id: <20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAG1NFWsC/33QTWrDMBAF4KsErasw+k+y6j1KMLI8bgRxbEu2S
 Am+eyduIZvWm4E3MN/Ae7CMKWJmp92DJSwxx/5GQb/tWLj42yfy2FBmEqQVEiwfQ99VecBr1aR
 YMFXzkKeEvuPeOC1CjVr5wOh+SNjG+2p/nClfYp769LW+KuK5XVUw4rihFsGBO6OMbUTt2qN+7
 3Pej7O/0km3p8GeeJEv0ErYAiWBXiHag3JBHNp/QPUCHcgtUBGolW4MtBBMDX+Ay08fCceZKp5
 +S1mWby4txfuAAQAA
X-Change-ID: 20261206-qcom_spel_driver_upstream-a5741cbe43ac
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796558197; l=4769;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=pLB3fsqQXlncfooga/jUFEq/uobFEbkQotngGjIBtmU=;
 b=1oAucQD6jdCKwPOmIrkvTQfYolLwJuj5VLmbOExNCiYu+AvvS1ubtIUpZ0EPVyAWh+61BY6PH
 EnsnF8TShqnD4PhxnjTIdTSPFBGf42JyfzkijZvOeSMTDy0Pfqx2sm3
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-ORIG-GUID: 657QglMB9NlJvyXeEh2j_XI0n4mnBwnI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX5fJpBvhIk5HI
 LrK3UQjvMULSNNm8nrL50lf0+yV8kgm9IpdMyEO2/llfnsAkqoLkjPPYV29AscK/s7j2NJITQgh
 hh8J1S0/k/PdJ4Zl+wEeS2BhbZhAaGE=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b154d7b cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=X3RfnlOM2QK4a3oh3tUA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 657QglMB9NlJvyXeEh2j_XI0n4mnBwnI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfXz8RwJRegPPT9
 jnhlp6sh3Hi03tltqYTjNKt1LnodAi6Di2moqbYcmd10gMF7ADVegWpIahKr1f9DVTX74nSwtqR
 WeWFRzfrTamEuq0QR/2YiKKsxr7WuFj3DOS541cWNc9TNvWDJNZIfWV8iKVFLYTZ8nu4d7bXzX/
 xSOjHLDYd66mqlFqfxYxNWc0E0RaQxgGoLu6dPmYXafiOW6G74ugrm3gexk3NxZo94z0pWqQ+EK
 3DigKBbP03gXtnuS9NSCOuPYDEc/qPS84WuIUXewlYntzXBb3s31ltMBmLRz7XV/332b39oo70H
 vEhwyyyIJ9dCUZgY+BsXknbB1TJkFrHw0VC3qBpzVhqSg8dHicB9s5BZW7i1JlEgBLGPy8NkzrX
 mcw1y1YdmhJosUUksUN5izLHa4bDPdlVCsEt1zh4HJZNOpZs8NwwTBE4q64c3gcUx+IDLp+aZIC
 Gns+yOVch45Wp8NziqQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060038

This patch series introduces support for Qualcomm's SPEL (SoC Power
and Electrical Limits) hardware, which provides power monitoring and
limiting capabilities for various power domains in Qualcomm SoCs.

The SPEL hardware enables:
- Real-time energy consumption monitoring across multiple power domains
- Hardware-enforced power limits with configurable time windows
- Support for up to 4 power limits (PL1-PL4) per domain
- Hierarchical power domain organization (SYS -> SOC -> subsystems)

The driver integrates with the Linux powercap framework, exposing SPEL
capabilities through standard sysfs interfaces. This allows userspace
applications and thermal management daemons to monitor energy consumption
and configure power limits for optimal power/performance balance.

This series is based on top of the powercap hierarchy patchset [1], which
is already part of linux-next.

[1] https://lore.kernel.org/all/cover.1793666444.git.daniel.lezcano@oss.qualcomm.com

Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
---
Changes in v4:
- Reworked the driver onto that generic powercap hierarchy API.(Daniel)
- Single self-contained qcom,glymur-spel.yaml moved to Documentation/devicetree/bindings/soc/qcom/
  and dropped the separate power-limit-controller.yaml and the power/limits/ path.
- Moved the driver file under powercap/qcom path and added MAINTAINERS update.(Daniel)
- Added hibernation support: spel_domain_pm_freeze()/spel_domain_pm_restore() snapshot and
  replay per-domain power limits, time windows, and cumulative energy across a hibernation cycle.
- Fixed two use-after-free bugs: dangling released pointer in spel_create_zone()/spel_probe()
  after successful registration, plus a u64 overflow in spel_unit_xlate()'s unit conversion (Sashiko).
- Addressed v3 other review feedback from Daniel/Krzysztof/Konrad/Sashiko/Uwe.
- Preserved fractional unit precision.(Daniel)
- Updated glymur powercap hierarchy nodes and removed usb* nodes.
- Link to v3: https://lore.kernel.org/r/20260702-qcom_spel_driver_upstream-v3-0-434d50f0c5b0@oss.qualcomm.com

Changes in v3:
- Created common power-limit-controller schema under power/limits and described
  power-limit-controller device common capabilities.(Krzysztof)
- Created SoC-specific qcom,glymur-spel.yaml file instead of generic one and updated
  description and commit.(Krzysztof)
- Used FIELD_MODIFY() macro at different places.(Konrad)
- Updated glymur specific domain info table.(Konrad)
- Updated all for-loops iterator declaration to C99 style.(Konrad)
- Fixed use-after-free bugs.(Sashiko)
- Corrected time_unit documention to reflect the logic.(Sashiko)
- Link to v2: https://lore.kernel.org/r/20260620-qcom_spel_driver_upstream-v2-0-a3ee6837c18f@oss.qualcomm.com

Changes in v2:
- Fixed DT issues: corrected unit-address mismatch and made compatible
  platform-specific.(Konrad/Krzysztof)
- Cleaned up bitfield handling: switched to GENMASK, FIELD_* macros.(Konrad)
- Converted hex values to lowercase and simplified array definitions.(Konrad)
- used devm_platform_ioremap_resource_byname().(Konrad)
- Refactored data structures: merged domain data into spel_domain_info
  and removed hardcoded limits using ARRAY_SIZE().(Daniel)
- Added bounds checks (TIME_WINDOW_MAX) and fixed time window RMW
  handling (preserving reserved bits + firmware notify).(Sashiko)
- Resolved use-after-free, replaced allocation strategy, and
  added proper cleanup in .release().(Sashiko)
- Updated time window calculation logic.
- Removed cyclic dependency, improved validation logic, and aligned
  naming consistency.(Daniel)
- Link to v1: https://lore.kernel.org/r/20260519-qcom_spel_driver_upstream-v1-0-75356d1b7f94@oss.qualcomm.com

---
Manaf Meethalavalappu Pallikunhi (3):
      dt-bindings: soc: qcom: Describe Qualcomm SPEL hardware
      powercap: qcom: Add SPEL powercap driver
      arm64: dts: qcom: glymur: Enable SPEL powercap driver

 .../bindings/soc/qcom/qcom,glymur-spel.yaml        |  63 ++
 MAINTAINERS                                        |  13 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  10 +
 drivers/powercap/Kconfig                           |   3 +
 drivers/powercap/Makefile                          |   1 +
 drivers/powercap/qcom/Kconfig                      |  13 +
 drivers/powercap/qcom/Makefile                     |   2 +
 drivers/powercap/qcom/spel.c                       | 949 +++++++++++++++++++++
 8 files changed, 1054 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-qcom_spel_driver_upstream-a5741cbe43ac

Best regards,
-- 
Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

