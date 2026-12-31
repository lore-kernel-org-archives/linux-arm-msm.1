Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693001;
	b=pWYE5MEZnRJU1fj5wspphuPclA1Ch9Dbg0r/z4HQVn07i3n1NnHoFxmLMH6oe+W3nkW2
	 yqcKKbwbEB2pAN9QVoBJ2oHfHR4rIiDVuaem5TKQBY6qkZN57cWaEqhl/u8YW7x6K2ZB0
	 YSq4XoEBTMT+fjqgF7+KJyYIz9XDOteRimq/TxHAu7FDagVViJiZ9sFU7so11hJnZRWZt
	 l5YlXKhNwU+VF06t8k1xEyf0mZkMH5wMaew8RKY9be+dDd1kE826gfF2WsLvhkjA7ISbV
	 mGCVVCfj7FM6mtEThTrEiBv8v3qfUR/JEvRKrnuc7kzFGZtUlX2Sg+vTI3LsRNDHhaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wiQu0oFYhoKG63QjNA3XxcBj85CdWToKy6rOhPjhqnE=;
	b=hOYuTfb9IW+9ccoolwrjPAevpoCknNnPgyllqlpIFOo6dU1urAbNOSAJktCHUmiodcnc
	 xeaVVZ6c6tudN3LTPsABhaktlK+KiLjmZgRTpCuh7mK54u1kL74v1aioWsEgiBTXlgTZQ
	 t4wZxgTkee05YfjXUbjzfvmzuvqyOLUaBBsKiRPTWoXpeIt3ckWnSGmoDTCBLOLszTqm0
	 63H59j5hpdeC6mRb5/ZaKWQ0XkvZJzAfY3l3ZEY0qXVhqDQjb2lEqkp3k7CYozeQi33ha
	 2nb6NZlLTxgm4J28zuxuJkxhXpbigDJkpYYo1aajRctbqEu4/GhIphz/iVe3Uj2IuRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1cdykfZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aq5UVNDv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73344606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73344606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1cdykfZ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aq5UVNDv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26Mbi1775087
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:56:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wiQu0oFYhoKG63QjNA3Xxc
	Bj85CdWToKy6rOhPjhqnE=; b=P1cdykfZJ2qXYI/E/F9kbkjJzZVMrSHWCYP8cq
	A+zjhr2wn/bzhNEqPijMuryNq+J4nEoOsYEuxySS1sqVqUEcJW8h5PDXLBD3Ta9+
	PjA4UN4xCssGmf4Of08vqADVNFVxy74u3hnksU4Wy5/dF4BYVVfcO8Zfdb3qwOMT
	KuzcqBRQj0+cI+S2GWj876P7npPCZxmPuSX8FM3PYSslcFI3cp6wIqAGaQ62SuyY
	cVdwDN3rFzZfH9gnGoZVamTHmqJacVAvIHg/dJOZyRECEhErD92IcFeDELO+Am9C
	n8d473l/Z/Vyco9hacu9x3a+lbKEHVv9RjEDBsyGSwb0zaKQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6sv0w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:56:39 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bbdf41fc50so7940777a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 20:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798692998; x=1799297798; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wiQu0oFYhoKG63QjNA3XxcBj85CdWToKy6rOhPjhqnE=;
        b=aq5UVNDvhxcENvyo8pFLMkLErkAxuVpZOTcd5R4OJ30pDMInXdV10u/c4T2+BUJKeD
         dqDvcBWvsPAKZWcfDRaDtBN9uEbE/hQOdjxxI3XWIssnIj3a0WWSt+cvOaGgdPqN1LSO
         OMTvUK68OzlnTIysXXemFMIrSS/rdLQgaQ/yX5h5nVFvMEv4MZUToAUM0YC1UZ8aiDAJ
         6ih/UsPCfCNjZbHhopCog1LZAp9XC4PWDIqsOdtDGYAQGOzMpai7XcBfH3uP9TbT/NwN
         1fgVLhvPbDxY3A1XDOyVDENIoQOXtqJhBD38IXnex+qIH2WIBLtbOZuAGR+zghP+llMh
         Yweg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798692998; x=1799297798;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wiQu0oFYhoKG63QjNA3XxcBj85CdWToKy6rOhPjhqnE=;
        b=qEj2QLHJ0vgC0h6FN2qmsamkFC6yzsz0fAi0AYvSqBVpYSyxcjVDYZCBNFXi0prWmP
         B4YMBs8utmRMhFpfboIJx2xkGDs5DPBjUKkvccNkOW4pjWOLTU1t+LlHKKqeUlnt6asz
         FHKSFwstXLoUgWhJWIDHqLicRdKeRgZN2PI8Md7zHYfcII7NyyEZgKKuI+aBKt9xA/Du
         8D5f8P2sFzBTzDH4ioW5dzA7sVWB67eXgN+DhLrAU3TezMroSTEvMIjtM2plse9a8IXv
         c5tRFJbm0zO0RfLDYcEfwt1jPcCyEvVGGUA6Qnq5RC1sJwfb593XZ7+cSQo06/q4Nvez
         oinQ==
X-Gm-Message-State: AB4q+uFR0JMOLm/Dh5gr1LLlMqMnW+UojsE4HuBbOPcpoVuJg3prbUcc
	o+xUrPMlHnSzOrQRctO3u1q6UsPS+8tNT9aD4Rqk4WngKxKjbw1fjYs6tT+TvtMxjNQ7BvQlogk
	lm4ey7SLdzHyx4lCEuzaOHta+rY6RecLUfL2Oe3mlvgKLaHt/8g8rd5QG4++yrhxTxx/4
X-Gm-Gg: AZFdTZcQTnkfTD73zSxSyiPo2xB/ahRpI5sS2Lyapix9hqV0Csi3F6fbxFkZQC+G+u9
	uhBf5amdwkb/kR2N4n/0uCvoxeYicswiiWGoZjZv8K0rAQ99x/RGMEOYwytbDUZg/r0e7IlfsIs
	hWQTHpSYDlusI2QJs+cczFuxE0G3DkezyUf02Hwwo9gXXKccAf8mSQ6qeiPMRASaxccdTXA0nKy
	uq42Mb47Mbn7O08o/9U64tszTK5lZcEUpqSa7xWE9dydwWuZiODPudt29bCkaFRFyC8a1LPQii/
	6ggQ7wEDYmsYW7Jxi4pHwLFVm4JSK8B+/Q5E3DmZ8W1Aj3q0+VfQ9Cm5zVCrtC5DMggtDNeAMRG
	vBttsUmEIUAot7I5j2bk26klmIgjnLVjfYmPK5FjJIy4Gil2/8wbr7yptuKlngDx/G8x0/H62tV
	n+FtHT3hm0
X-Received: by 2002:a17:90b:4aca:b0:3bc:d1a1:480a with SMTP id 98e67ed59e1d1-3bcd1a148e4mr4831399a91.29.1798692998434;
        Wed, 30 Dec 2026 20:56:38 -0800 (PST)
X-Received: by 2002:a17:90b:4aca:b0:3bc:d1a1:480a with SMTP id 98e67ed59e1d1-3bcd1a148e4mr4831369a91.29.1798692997935;
        Wed, 30 Dec 2026 20:56:37 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc28525b77sm15942909a91.2.2026.12.30.20.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 20:56:37 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Subject: [PATCH 00/10] drm/msm: Support for secondary GPU (A735) in Nord
Date: Thu, 31 Dec 2026 10:26:22 +0530
Message-Id: <20261231-nord-gpu-2-v1-0-e21650131973@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHbgNWsC/2WNzQqDMBCEX0X23BUT60+llL5H8ZCatQ3URLMqg
 vjuTfXYy8A3MN+swOQNMVTRCp5mw8bZAOIUQfNW9kVodGCQicyFTAVa5zW++gklKpEVZSaaQrc
 XCIPeU2uWXfaoD/Y0TME5HiU8FRM2ruvMWEWWlhEPr9z3HTGr/bGKrn+HAucUEywzLUVZSH3O8
 7tjjodJfX7KOMQN6m37AsD5pzPUAAAA
X-Change-ID: 20261231-nord-gpu-2-a157851c7df9
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Shivam Rawat <shivrawa@qti.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798692990; l=2847;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=0tQw7NFpX3xZmCThBXvDfYw7edVgEFBnvlfDHxpeWEk=;
 b=XCnF3WXANbSjmjGDlWt0rqh7LjP2jGhMsCKTnU/+w0j6eoj+q0cCsgmv3lfbKEQr8EGzQncCN
 WO9XRtSCaH8DUoLzwdYW3PYLCH0H0sSxNfvCeS30Wx0TWRoD2cti/o5
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-ORIG-GUID: lk8IWXIMpqeiNLi6uz3BZHA-6xYsw0Od
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b35e087 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=NwvUsi6rDWV3Nzbu66wA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXzXfkP17JJ+9E
 Lu6W4vhI5xQe8LnxOGcwIOgxyCE6DDorYbA0nPM3rxFLG47qIT++AL4lCTouZMxezITxTbXxvVa
 VNZAFn3S3cK9iBXbJtLKNEXRtXWuxIY=
X-Proofpoint-GUID: lk8IWXIMpqeiNLi6uz3BZHA-6xYsw0Od
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAxOSBTYWx0ZWRfXxsAfKEzdCXhz
 EjA4mcLhwq3PgUf1BkcsTS8NcSnPPQagGJ9Xyz4svWVtc8ESR8mfjJhV5aA64Z/3ce9AEkrHrz6
 XDi6lTktSM7fC7kZawyDodHYVR5sMI+kuxFp2I2uF8UnhwP2FdTQSxOCiF3GGcrGZKcWEUe1rTw
 Ll+VqAlRA9zYYk1vnJ6Mm28TsaDLwthk4fS2FsLMy7DTWdSzpatiSudfOdcmDgUvc6N80BhjlqY
 xupKUzJhnla1KBCTazlmzSPDOw8mw0tMXyQiwAistoWlJbncswsoZxbMiGNzToXeF9URe5MbJT/
 pgWQqTSXrQhXyNXvWdBCKiw1eET1V8+j76ERyREHpNsfgcifXo3b5gwbU0TLyeCUPovdPcfHp+k
 9lyllfWKmyrOcZ0vAOtIssWv0l1NtVvGKCq6vQjyy/Ybo87tHNi1KzY48GLEcTtce0QAESAYAy/
 vD0Ly9CM7132pCDPjAg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310019

This series adds support for the 2nd GPU present in the Nord Chipset.
Adreno 735 is very similar to the GPU present in Purwa (X1-45). Some of
the external resources like GX rail, PAS ID etc are different compared to
the primary GPU (A753). So, introduce a new ADRENO_QUIRK to detect and use
the alternate resources for this GPU.

Initial patches in this series are a few fixes to move static variables to
per-device GPU states. The remaining patches adds driver and devicetree
support for the A735 GPU.

Mesa & linux firmware support will be upstreamed soon.

The driver and dt-binding doc patches are for Rob Clark and the
remaining DT patches are for Bjorn to pick up.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
Haritha S K (1):
      arm64: dts: qcom: nord: Add Adreno a735 GPU cooling

Shivam Rawat (9):
      drm/msm/adreno: Track zap shader state per GPU
      drm/msm/adreno: Add a quirk to identify the secondary GPU
      drm/msm/adreno: Use a different zap shader PAS ID for the secondary GPU
      drm/msm/adreno: Use a separate Gx rail for the secondary GPU
      drm/msm/adreno: Add support for Adreno a735 GPU
      dt-bindings: display/msm: Document Adreno a735 GPU and GMU
      arm64: dts: qcom: nord: Add Adreno a735 GPU and GMU nodes
      arm64: dts: qcom: nord-rrd: Enable Adreno a735 GPU
      arm64: dts: qcom: nord-ride-embedded: Enable GPUs

 .../devicetree/bindings/display/msm/gmu.yaml       |   5 +-
 .../devicetree/bindings/display/msm/gpu.yaml       |   1 +
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi        | 103 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts    |  24 +++++
 arch/arm64/boot/dts/qcom/nord-rrd.dts              |  12 +++
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  87 +++++++++++++++--
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c              |   4 +-
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c              |  21 +++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c              |  11 +--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h              |   1 +
 drivers/gpu/drm/msm/adreno/a7xx_catalog.c          |  95 +++++++++++++++++++
 drivers/gpu/drm/msm/adreno/a8xx_gpu.c              |   2 -
 drivers/gpu/drm/msm/adreno/adreno_gpu.c            |  22 +++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h            |  15 ++-
 14 files changed, 367 insertions(+), 36 deletions(-)
---
base-commit: 546307c6c6473bcfb27624f046b71dad4f017313
change-id: 20261231-nord-gpu-2-a157851c7df9
prerequisite-message-id: <20261231-nord-gpu1-v3-0-85d21872d466@oss.qualcomm.com>
prerequisite-patch-id: 19eae4ebba9eb7c93da0e670d079d6bfe2f7abe5
prerequisite-patch-id: c5132007b9278401875f21851fb16c96c6b079f1
prerequisite-patch-id: 01f6f94a2887d2217b5e27b84638f8ee375070ee

Best regards,
-- 
Akhil P Oommen <akhilpo@oss.qualcomm.com>

