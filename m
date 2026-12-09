Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815726;
	b=bxsNgMtMsKCutkSsrp+ysDxgQB3UVdOkrQGpJDweaGyExkHf5DvUCmzDTwavHNYHMljM
	 RuOO3gRHngJUQaw/Fhoe7cErxYRXEhb8FFAUi8IN1TyA6LUKNyEYUB8e/0o2Tn8wEQ/KE
	 u7hBriBWuWpnsHCI1pPuGHORT92WyvBc502Uo6MbAggA/nQuL39rNnOb1JLxGUxBAoC++
	 oCfDBMmLVU5ueQaXCZxbKGTf2uJCwgllW07inowU22i6ufortQH/LJH80ofEW5Q16W3Kd
	 2UvZz2f099DmaYcQlsQ8iItgTs6tuJ0tGNErVtbLwr2xKtswArFSoOgr8fHmZnTx5lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GzVX1gJttHrEEdFTQQ9tPELhD9hQE0Lu9fwn6fr9css=;
	b=sWnmTLBhfZP0soOY5BmUwz8eZXx/fZpncgl3scGjKHjKyj6/gA+qZxrTonuqpIvKdK0v
	 8UiCE5Bvy7IOK7PS9ADAUOfBxKxX8oi7Y/O/Gw8lH4g7D3FSEXwmKQ0EnTiCF12/eeG9K
	 lqQQlOCp/CWkpdKetPpuhGj2QROyB2ov9rrLa4E+DTvKy4Gzzahxx8af+fqVa4fxpDz06
	 3eXUQJrbAdFB1kXOv44J+PaiCIPj1fSvaAyn4VHXnNpFi8SyY9uiHCo5ZNmRTw44v1GYU
	 yfLR7s7TIE/ZGUmMVq/VbzK8+zTyYccBrTP+X1R2PZ+sZCSmBh5P+xpwLJzCMv4WPIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WEDMx+0D;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cusu5l2A;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243ED606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 243ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WEDMx+0D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cusu5l2A
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASjrS3722351
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:28:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GzVX1gJttHrEEdFTQQ9tPE
	LhD9hQE0Lu9fwn6fr9css=; b=WEDMx+0DQ37Znyc/u5WaD16URefenjzXXXUQLl
	mYH1Lu4MvaNwlO/TuLD3LFHu9G79KtlF/mFR6+QwK9ISt2YriAOihDnTSr/TJbeH
	BE+rHRDDs1rxTrdDpozryXjctjQnu21891CYLjT1yT84u041f+IADRkXNuU56LSB
	x507prQpimBflArZh3zH519t/6GZklDZm0xkJOZsak1bUHWrwvWkUD+DWNMFdlIN
	uCkni475dW6VDKhdUh0Fn41n1nAMu2YPQU1jWLxYJHkSg7VXz9q5ByTZDEg/xSdT
	6spZKWF6oRXR9QwDccAHCzzllTYDuAoHku8Ta7FhamRJEYqA==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf234xg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:28:44 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4a7de733fa9so709544b6e.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815723; x=1797420523; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GzVX1gJttHrEEdFTQQ9tPELhD9hQE0Lu9fwn6fr9css=;
        b=Cusu5l2ATV46TnsV8hbjEToD78Cy/Ojda4aWNNJlfpOtAtFsW+ySFpuzUv7oZvq+E6
         U0nx7xNomVBfVnzI4L8ziyRXgpDKOjmH2UZkYKybQMWfEseqCdDYc3oHOplb85ciCeiS
         JFSEoh+qUbfTLFFi1xbYY1iORVc8JC82ct3pNwwnmyJ7+wYJqdz46GhS3Ks1x5DwjFB7
         lJ67sFqXXe84CbN0VSlMUD06ILNQXOflqLUHC1ZsVigFK5TURmqEGBfYU4QsGHgB59XS
         6HzNSEIoJF+9EwjZx2LndyOjittbhpd2pEPAof8E8RYAKvahMhMydFyzMcAAXChziwyk
         2Cew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815723; x=1797420523;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GzVX1gJttHrEEdFTQQ9tPELhD9hQE0Lu9fwn6fr9css=;
        b=eJ8ZbetZK8dV0U9K0GY3XfoYzU+Ocygigah9L7uwxsRZuuk2STi/1CI6Qplu0xb58Q
         6lihIjKZpt4Zxr7WFJx8/OOdGrJ5zyRyaPVD/7v/MkFJK+Joker5QSFJaTEDtsLi5ci7
         H7oWR2RzW3FVZG5oTxKLSt7buFOUPa4JGwVo2IEzIMMSWzzqBLaKOoV7x+oCSJiqSJZ1
         O0shtJQlJoNqYoDvwiQ0pF2mv/j4+oHf6ynd+iuNoVlac6lL+6kMlHYDg1iTy2zs38Ah
         i8QbsCqAQMgH+fb4XmPiQvijlw/1OYxLKQ3g0u/yBmM8UjGFTukJlqIHr63T34Vr/C9T
         UxhA==
X-Forwarded-Encrypted: i=1; AL+hErE2AdZ5LuIWfeeajDXJdgF996QqrZlaJo3Ij0WchcorVA/RxYauU6hmybShZEs+MzVL1foF1dNoDGohp6sv@vger.kernel.org
X-Gm-Message-State: AB4q+uF7Zoc6aZolcMeugttDDLiWVdX/S3FDD9JhQaG1tHF2S+vBVNbj
	Jxi2uFTore9rmaoJrFv9km6eOvE3c8+1KY4cLyiiE6isLKSPtrrpUKKal1z9MXzaUoXxI5AVr3C
	/mbztNNY3Uk2qPVG4GIDuihjsBFYPM1xyKwW7OfbhN/hFf35L0d6mAtwLcaIpEKVS6Bfz
X-Gm-Gg: AZFdTZcanWXERqYCZlIWMGLLnO5snSFW5OLGyTwAd1WPsaoE52yLNVQZwqFt9bCtOAM
	I3rzno0zZRRDTtZKV36OpftVEx1A+ojoWuH7xjVIf+pu2Dbxl3dpkRlRNheNSoEJI1FR2gTqD+X
	fCwRo2BnaYoueqRVSPqkI07a2YcrexMtOpRRmYrNwW0VDeCFTReD541/ORQLtRSpLfGd0QWAFOQ
	g3biziKI2mlgPArN7prYvRTzynV2x5uSOX6YM6wk9XURAqERGHA9KqaM97++Uvg37Oqfr05NdOa
	heeaUhFQ/wzHtN+3yXkupkxEXrWKho1WE+uMUqrqDu5zw3smelFdS+x3fG7LeG7x9SeCXwIBua5
	+6dNLPDTmhEtEY90tidL4+hfus/PEy5PrUVng2Q34UOhwXZtq89/jIJuCnW02e0qnARhNF2CsUL
	K5u8YzNzeIGUIptYSgj3+f
X-Received: by 2002:a05:6808:23c3:b0:4e9:4aab:be24 with SMTP id 5614622812f47-57f93efe46dmr1809209b6e.48.1796815723362;
        Wed, 09 Dec 2026 03:28:43 -0800 (PST)
X-Received: by 2002:a05:6808:23c3:b0:4e9:4aab:be24 with SMTP id 5614622812f47-57f93efe46dmr1809196b6e.48.1796815722977;
        Wed, 09 Dec 2026 03:28:42 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:42 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Subject: [PATCH v3 0/5] Add qref and refgen regulator support for Monaco
 and Lemans PCIe PHYs
Date: Wed, 09 Dec 2026 03:28:33 -0800
Message-Id: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGE7GWsC/yWMQQqDMBBFryKzbmBMsIm9SpGQpFM7XaSSaCmId
 3e0y/c/761QqTBVuDUrFPpy5U8WMJcG0ivkkRQ/hEGjvrYarXIG0TtrO1/oOVL2sjoVEmK0XR8
 dBhB3kpN/Z/c+/Lku8U1pPmKwbTshPG55eQAAAA==
X-Change-ID: 20261207-8300_8775_refgen_1208-ac00b759b80a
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
        Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=3548;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=rYyIlnhP6ZANPxqeHvvPOKD66aWC/j+xuFmI3X6pm4E=;
 b=dNqgfSZqMzkC3f+a4fbrfjVaLtlBqUV19WwaIbpvGwKlAyMiNV3QkIUI5rCRmgmazuD/0fFSh
 Yq7f9O6gId1Dj+/kWfysdoMJfwcrwp8EBwB0sP6VPjBV4rPml4tAKQa
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-GUID: LnMuyeBVJP7I-GUZe83xXUJKoAa9ADrx
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b193b6c cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=sEvxxcNHxONVpWrusn8A:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-ORIG-GUID: LnMuyeBVJP7I-GUZe83xXUJKoAa9ADrx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXzyyyqWVS7Lux
 Tw1wsfL6B8VzVKJJY5RZrV6YXqpnijFFGzfxVxw3U35QoERHwIS0lMoP+yFZXfhpTheBx2X0mwx
 faTCAlk+EAtOP+udg5GWj6pbZB4DdvsMdpLa/9htjIP3/gQHpK/i4+D0zjGmH96KHbrSDe9ku9i
 0oxfSYenbO8iIFj9aWi3uJVFvDgf2J3EB5Pi7HnWkxPTMqdNUzJeVpOx9uTvxWFd9ufyZlm9rGo
 ujCUhAGmHmw+rHuZh3ryWuTceeDOB3N1Yrn/G53Y7mBgRRiOpqMFc8S8KKxmZN0ArDy4haYIW0X
 xDRYadi5eJ60W9n7Qki4Fd9QBV8NSeiPzU5hZubCf2ESjVmBP1d1Bq3koJVP37olljDG8/NJExs
 HRHNrJsnJzralnWGnqrx8FVALeC6GbTsyDIZ1edK8fV1I+k8LRIDTXnju7+gfdUT1bacQd+KUjD
 NVCOxcQP4n+bJOHpiKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX8Howw9tFNneX
 gTEWqZ20g634cxnYdBIwHp/em6Rpc9/4mQS2bTmVbS4CBw3ZiFvU6qzuvD8XUSh4MsumdMscgi1
 EaFVk0TJGT3agAdNGoo3GhW/H7m9uJE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042

This series adds qref and refgen regulator support for the PCIe QMP PHYs
on Monaco and Lemans platforms.

The PCIe PHYs on these SoCs require dedicated qref and refgen voltage
supplies for stable operation. Without enabling these supplies, PCIe may
be unstable and the system can occasionally crash under certain scenarios.

The refgen supply in particular works around a hardware issue where both
QREF and the PCIe PHY are expected to depend on refgen2, but QREF actually
depends on refgen3. This series therefore votes for refgen3 manually via
the refgen supply.

This patch series depends on patch series:
[PATCH v3 0/6] PCI: qcom-ep: Add PCIe Endpoint support for Monaco
https://lore.kernel.org/all/20261114-monaco_ep-v3-0-7fe227cdfac0@oss.qualcomm.com/

Changes in v3:
- Split vdda-refgen-supply into vdda-refgen0p9-supply and
  vdda-refgen1p2-supply, as there are two REFGEN rails (Konrad).
- Require refgen-supply for qcom,qcs8300-qmp-gen4x4-pcie-phy too.
- Drop the separate sa8775p_qmp_phy_vreg_l[] and extend/reuse
  sm8550_qmp_phy_vreg_l[] instead, so there is a single list (Konrad).
- Replace vdda-refgen-supply with vdda-refgen0p9/1p2 supplies in the PCIe
  PHY DT nodes, and fix the vdda-qref rail on SA8775p (vreg_l4a -> vreg_l7a).
- Cover monaco-ac-evk.dts and lemans-vicharak-axon-pro.dts as well; both
  were added after v2 was posted. Fixes tags added accordingly.
- Split the Monaco DTS patch in two: the SoC DTSI refgen-supply (which
  fixes different commits) and the board-level vdda-qref/vdda-refgen*
  supplies.
- Use the current SoC names in the subjects (qcs8300 -> monaco,
  sa8775p -> lemans).
- Link to v2: https://lore.kernel.org/all/20260916102023.2054761-1-ziyue.zhang@oss.qualcomm.com/

Changes in v2:
- Expand commit message to explain why these supplies were missing and
  what issue was observed (Mani)
- Remove redundant vdda-refgen-supply overrides from qcs9100-ride.dts
  and qcs9100-ride-r3.dts; the supplies are already defined in
  lemans-ride-common.dtsi which both files include
- Link to v1: https://lore.kernel.org/all/20260810112735.1326807-1-ziyue.zhang@oss.qualcomm.com/

Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
Ziyue Zhang (5):
      dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add vdda-refgen and refgen supply properties
      phy: qcom: qmp-pcie: Add qref and refgen regulator vote for QCS8300 and SA8775p PHY
      arm64: dts: qcom: monaco: Add refgen supply for PCIe PHYs
      arm64: dts: qcom: monaco: Add vdda-qref and vdda-refgen* supplies for PCIe PHYs
      arm64: dts: qcom: lemans: Add qref and refgen supply for PCIe PHYs

 .../bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml   | 31 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/lemans-evk.dts            |  6 +++++
 arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi   |  6 +++++
 .../boot/dts/qcom/lemans-vicharak-axon-pro.dts     |  3 +++
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts         |  6 +++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts            |  6 +++++
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi     |  6 +++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  4 +++
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts          |  6 +++++
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c           | 18 ++++++-------
 10 files changed, 83 insertions(+), 9 deletions(-)
---
base-commit: 4e8f0ff3327ed0a7d041100e90afbc19bd9b8623
change-id: 20261207-8300_8775_refgen_1208-ac00b759b80a

Best regards,
--  
Qiang Yu <qiang.yu@oss.qualcomm.com>

