Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858625;
	b=FInp0PEGKTqMyoDksKDtUdFLwm293f+RbiUHUzaAeyTt9bh1Hx1VBgS12gI0SkR7WF84
	 wqTwVk4CgfKA81NDYcpZigl9K2IeejL1nMXvANQGQbrvszjLX3NMcjqa+D2f06DMbg/Fc
	 8liSzhCbDTB75cta9uJgQuN8E3k+/hsFxgsP6VQHbFn/MeqhrPeLSqfMJKe6keBbP8S4W
	 +FzEYM/Tjtzl2IfHp2nlL5LoFw0uXttTDoG9FT9XfWDSRyLiI2g4EYHGtk5Kl/yC5z/HQ
	 XkgxlsvPA50yddzzqJTR4lseb0ecSr6qJkw0RgCBzQ3Va+HHJKoIDovY7sS3XE2RkhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858625;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0gJbYpaHg=;
	b=yENHjHExgGa1xdWa9UJ+SKkwZv97rCs6mpZfSztpsUB58P5kZZja562I7bQnQh5p5FT0
	 HxLi23CbFWuexfHlKBJ+s8tF4xHdjzGspAOLlRjYOlx9FTEUY47mBg1jCLO1IBFA71V4a
	 TrUz7eFEQ5xmTNKD9+An2VvbpZFJkxuhLu7ZGk11fY1aDd63ZgXhLdTHm6fs9+HSkdzNn
	 7qp1efBRq3cNNxz4LiT3I/efTWkEYy/7mXgfZ21k9W9aIhGvOP6DNaEBfJB+U3DdPMt00
	 IMjnz/TQWOCgI/h9FJoRf1XC+T0mejc32mhLzJyWSsnZgMhQZdZ2sGejyCQByd9Ez2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FtTKTcS5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIRm9tiL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C03606A683
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C03606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FtTKTcS5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RIRm9tiL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVCCk4068142
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:10:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0
	gJbYpaHg=; b=FtTKTcS5TUBIwPWXMTu+acL3jLxnt9Hc1zuNj4fYrdaxHxhq+zh
	zOAd5EI5RWjRF8TiMkAqJKNqLPr67QZg4lQnWSOjQYNwkFRDlbkZuLbDwwBotw91
	3SZiNcPqTGnueZXYBZZHLbSaTr2vI5L9g71XaWEakBjat3vwZA6tWBhAg8EofsG0
	VpwxEJGpLbEMz92tjhThE/By8T59/az7m+jtKg2XEqutcuQqan+UWybLUMxl4ujb
	GOwViNG3cqtA1miYTgWU0abRBtjIt5XEixKnCyjn9t+k1GLrRcLlmSGejWZkycFu
	QFtkgWBKZiZAz3XwPQYnRAbsPrL0ygShDbw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6sdet-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:10:22 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso5697792c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858622; x=1798463422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0gJbYpaHg=;
        b=RIRm9tiLcR9sTmYnu9udzVcvNgDQ51kWx721ZwULPULUQNeva48Fpliw5vAA7VTfY7
         q0meiOt4g6NDwOixjQW20vAROSUw0Qfa8UOOpPNSwrRYwQ5NJW0IORbDaLUKMFXDlA28
         d1KEH1BzwBCwjWrwo5WJFs4L1criFT8dvEIJWxzvMi+01f318uXKsUfFvPcfj+OVryy9
         DfTRh/KWNASA81hL5gCXJUVoGrJx2JnSgqvTBIMBMbptW5P9aVIOUZkLzXnUeY+lMbra
         gqQCkq/PjKpiwl4Ix1emzEZU2tiKlYlFCI4c7/2dnwbuL/+/tlbrXXXSFAM1rGXisoX1
         48pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858622; x=1798463422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l6HOuV9gHWE+1ZCGknhoscqFPc9RmpOBEv0gJbYpaHg=;
        b=a/V27xmfRZ5GzU9dsrC9Vxm3FJyMHVPfolZgOweB3eIi8AoFp6pATR3g6xKdVRw0d4
         u+Mi1NIXMbA7FMYXfNPzo39mL0TIWnFbfkvlm9fWXC3BTmojf4RWTZDFEaNVGoA0I0rQ
         y5eFrbjVXjh3U6hInKY9qxUWJayT9FGT7RiGUXcFgAwvKJNsLNoEa8SOGSDep3L8fQBN
         /sYvfP3nmW2LTD30BtJVO0OkaNunnhFKE0cbi3sc8S1mGAvQMjURvMo4Yj3IJ20JkUV3
         KQsoZ/Hm94nJ8zJC1iMbNpyKPHKLVQAxwrkvxIqZFD3sUZBRlzyCJLSAlOWAZ0PBaXfW
         2dQQ==
X-Forwarded-Encrypted: i=1; AL+hErFGest/csR3VBjm1AG/S20J/ZaiMWijlPxaU2jeesNkwy3wuEY7po3hyvlNmVeoEIzx5H7RyxV25cA79fHy@vger.kernel.org
X-Gm-Message-State: AB4q+uHkzWN4TfiotO5GK/8GuWRYWfYGS+mTbwy+cXRDBHe1l28qe7/o
	x75Yu4cOURevyJAIQBsvbTWRT89kkMEQxfqPbUoqnRoh85r5GWhdM45GVahwok7DBJzCKT81gCq
	xmw8XOGQvg/iU8S8mZx0Jpj8qdNYbuVh/7X6IsrQpWCb1zY8fqqDC+r5J+YqAoNif5MWe
X-Gm-Gg: AZFdTZcnroU7jZHADXdmtFXLOpyLiD2kT8ViBytRaJmSBrR27vlxh7Eg+MetCREGSys
	ukTtKNWGbLXd6txa/ASUXYwcOX81x/l3IEVF8Cq7hHZoTtDKHR7VuXaZHgwAjQWpFEtZWhx9+o3
	Wjtm02l5rcbhkH/zRkK77yxPQErreXoMZ2fbmdmfD3iRij2ZGga8ks+kLrvgti8bKnjsvBLI4vV
	l2U/8GrtjYIT3fUBncF6lZu2ZVphUb9mOsZc/gpd+7UqF94jK6b285GErmwzWd6bDM/STqOfdqE
	xYMWY/6sEhwSR0Gcv2cBjrDMxfCvgkbq6kqYo/ID8gKnStFTPJNRy8a7HfgQI5vqx3AbS0awoCO
	cpvq3PbH/txEHgRYJsadAQApxfYAAkkFGXGZT3YLBUajKywtdLI5BG4W5TjQvXLFn55sEa6E+M8
	5StQAy5jhKVoU2h6iYCAtfvK4akG0vggI5awT1zQz0dVI=
X-Received: by 2002:a05:7300:324e:b0:361:167c:2364 with SMTP id 5a478bee46e88-38a9a0d3a82mr9994689eec.8.1797858621944;
        Mon, 21 Dec 2026 05:10:21 -0800 (PST)
X-Received: by 2002:a05:7300:324e:b0:361:167c:2364 with SMTP id 5a478bee46e88-38a9a0d3a82mr9994643eec.8.1797858621240;
        Mon, 21 Dec 2026 05:10:21 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad0c3f7e7sm1301970eec.15.2026.12.21.05.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:10:20 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 21:10:04 +0800
Message-ID: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX+kpm+cEFiCg5
 XVQwSWWOFxuG19NsgVHrosg8cda+k2p3odCn1qCgnhy+X+643jioIRfpu9GX/wP6LdM9ZstI4mO
 NQ1e4jRnuwR7lpSzwjrIA+Q5KrcAvog=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b29253f cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q38M8PDQnMUN1sKdf7MA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: j4HuiHadSzjk7XiDVuqSxlZXWFaNy2dh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX8F1yOzvYH25Q
 ZRXb6/37/jELedA/d7PXd5xmJQBKy7g33/hXDVlcaBsx6E4FLtIP1j5UY9FkmbORM8XS2Y0dL3t
 ADxxDTynnY0/ZE7Su5QkwPqhJwgnDaseiaqOyjDjS24OG5HNxD/YKwqS9kpO4yG9iCnx6ZR6gyk
 zrTWFOC8rARff/LfXQGt77x4BNyL1po2AIpKHA6uAvshh2l9W2orovvcj3R/X0IoMdbSIU56Blx
 8Pg/cj0WMhh9wYe+IRPFtOZsGBLTzksFH8GF2TngZX5vNBqO4kgAkaacxitVITe5Pzq0NK5WlHd
 xLdmFqNMuwB8Dixk36sEv1mxIrjkUAz1IcJZ6iSjH3hILSuy44SOeTW7eR5nux0sl8BpYoQ08fC
 8djFcx73L/K75/Bw2wy4/6JExa1hEmUPq2B4EN1WG9PFsOMoFXzcMOZODSAyGLidh+8uo7W6bY2
 kAO32bwza859u1943ow==
X-Proofpoint-GUID: j4HuiHadSzjk7XiDVuqSxlZXWFaNy2dh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
resources owned by ADSP0, which the remoteproc driver handles from the
per-instance compatibles, so no extra DT property is needed.

Dependencies:
- [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
  https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
- [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
  https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/
- [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
  https://lore.kernel.org/all/20261221025509.555162-1-shengchao.guo@oss.qualcomm.com/

Changes in v3:
- Add ADSP1/2 SMMU mapping in EL2 overlay
- Link to v2: https://lore.kernel.org/all/20261221042122.589741-1-shengchao.guo@oss.qualcomm.com/

Changes in v2:
- Use hex unit addresses and reg values for ADSP1 compute-cb nodes (Ekansh)
- Disable ADSP2 remoteproc and its SMP2P node in nord-sku-ad.dtsi, as
  ADSP2 is not available on "AD" SKUs
- Link to v1: https://lore.kernel.org/all/20261201091727.415871-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (3):
  arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
  arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
  arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc

 arch/arm64/boot/dts/qcom/nord-el2.dtso        |   8 +
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   |  22 ++
 .../boot/dts/qcom/nord-ride-embedded.dts      |  14 ++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  14 ++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     |   8 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 220 ++++++++++++++++++
 6 files changed, 286 insertions(+)

-- 
2.43.0

