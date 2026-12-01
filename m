Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116689;
	b=5BluS+mIKjRR/iZ96wosCPpfJjH9rjpD/+g2LbCwFQQIVkol0mbWVgx5poxmg5+rtmk9
	 zezxneGTorb8pCGXq9sthsSu4DzEhyalw89m2Qo4yNgHTHU2/uqMK4v+EyatUDFdrT/AX
	 zrVnmi6H+G+K/SWztapVnkldJhux5ajb2FLcI4I/2nWD5xlajArrpzBshAwj1bs+ti5MD
	 gkoub8yDfqdE8VP2jgKkN/umeLODWPRRkfzzuwrEWOOaD7+2x+2DIQr5aRY+p59gFugWO
	 uEgyCKkMD/vqulS3kmWkS1T8ADVBx4X2ooTv/Vt3aTYirxd/e8CtZ1p+i/thkSlM+hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4LMFJSOO4=;
	b=w7Xgu3xV8FhWpTvC4KbRlchbs8/GAvYKKd4LZd+RmyuzlvaLWWlSl4hB0ytscsXXEWYM
	 PD2sxcUxHRZNstRKiVJeD2Srkj5UIvYDL0unySIm4C48JgL6NKdqIeHh9x++cGWDMsIkC
	 hLSBBa4dElBipLauHWYRTQZM8nrV9ExnzQ7NjgjklHp7PkyH9VTLHnpH5PNr7GqIxGen2
	 wYGWhqj1vb2XDTUeoSisTKfKXCqbYoQentyn5itYDnVS7X+Kr2ls0MA4OcbrxupZ5Xznd
	 0QYVFpgvkZF+Ry+Fw6PP2jR8kSXuTKrZcmo+54swWyCzNsZoS1EHLL6LP8praJs7q3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B4CTNWkF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuRC9fJV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3BC606A329
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 09:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E3BC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B4CTNWkF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DuRC9fJV
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B182gif1044286
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 09:18:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4
	LMFJSOO4=; b=B4CTNWkFyI6dM8LISduBdbTGlK1+YZ6ZhJTqig5eSK6a/1GChWq
	ApnY3D8cWTF6+w9bg97Qt2DaQJVqutij9rPiQ74c75EIO3zH/6bX+VxVQtcG1FH5
	C+Hq2d7oEcslIKetgzenTEK04Vx+OpJBQZgna5TgOPiA8ivtPvYiAKWEGjl2OKSd
	0Q8xzgd3R++i2SlOc5dPiOVCfLcIVohxrt1e4pyocWssGShwrcKdMOalGliyg+nS
	x5nM1ixeqjCOLjQH7KWZjwvSVnXNc7XOhLLOYLkVgw+lncrNkwfMTsk/Bx/tg0z/
	nCgbKxZwMPirvX9VCh1lab1KiE1DpcdNn1A==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke31wvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:18:08 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a0522cdaf3so7930867b3a.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 01:18:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116687; x=1796721487; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4LMFJSOO4=;
        b=DuRC9fJVLtXXxy1H6OsoHnRDDK4Pe/FigVHdkkLdcimcuSYU3I13N0zGuwPyNP99UZ
         3rok0pv3izzsHe+Gq+osKvnFTikwtVzFeTubfM3G693O+zX48/POg1NcWD4+sdMC/Dbk
         QEQKd6HtIVVPJpGTpD4B7rCti6vEZYWwtzddgUaQ3M46p6OvHNzVu9PNZj9tb1CfBm8D
         S6hGqWUk2P2mh8mNcnYnimeish8XuHjpWNIhBli8Bpvbanz4iWnb7Yes3VvaQplGVDN1
         kTDOSlf9C0XyL0TWZ9qlN3SL8iX98WMpBigOMO4EPDSp0QcDKyNBMzjoXlcNPF5xhQMN
         R5xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116687; x=1796721487;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjPzWjiYpCsNfqB33m6ZHhzMp8zpy8jEiL4LMFJSOO4=;
        b=TCldPcUz8SBMWYyXPW4kkDCsYhuNqpPkD1sddLLSjmxuv2RY70EaOq/4Iyd6iwRPma
         igxLsK5TdCh/nMdjP7B1dGQanBgRm/TGvcnsyGYxTpG+njmkVbZGYJSg4Sok4icW2J6L
         m+O+MD99EqfVLLs8hNfLO9cnFjzSO819E/l5vuy0L50/Rd8HTI+uWJIcf9AujQYnedYv
         tQGGVRPEDt5ZDmVUMaD95bqSFVG1Iix3vkat6QGEdvJMYmmSc81OrYtxTEUaWqgfq2go
         G2LWdLJMVrN3Y7+Hb+E0hNlNFlVb2QNM8IQ3oCqa0Bed1T5auNRUyz2LYzRxYEkpiG5w
         VPpg==
X-Forwarded-Encrypted: i=1; AL+hErFrW8Xso4TF8W92tsnzT9/pM85A+vnO3yBFAAARirKfiaEIUKbcoMCH1omCyiqwNS0OZ1zfzTxmTMF3kJCe@vger.kernel.org
X-Gm-Message-State: APuU4Z+nj7WQytZEfd2cboeAH0UMQstBdHAS5DGfQb+AjEA5YK3RhkPc
	8A/KjXfxK+w8FRBqyHFGGn8l5upOAv0GzWwmWTDrGdKadycit9Gu81dqHZF3DXGRBORtljMZUMZ
	tcX9qUPJObOoPzeZuNKYCGCYqhpFIhIVzc86kKykh9W8tppqoGmsHcO6tkGPpxVgcTa0w
X-Gm-Gg: AZFdTZd2NPbCxOOuRwp/9r4+fA5cWcab/l1gUHi81ri1DqxPZgev0GTKblvqhEXLBXm
	qLTXBSTkkDFcxue+dRgCb/OSAg4KOWmObv4sbjx70YIRk7SV3KnPUCcYgfUhnepH4KM1AGzjg2k
	RoWb09wL7RogWXbZrrmcE2QJN4FYjFEBFFA0g90WVptjJIJ50KKfiRlyN0j45CwSRGBGqeruRWp
	bMzTDa5aT/ADEXg28SMh1ZLYSzg1ybxFIrl6o8y1jtFMvJurH3k9XXbd720H36T3OwHNaRPvS0S
	i0LE5LKFeGPOPGOZkKauHkWTHs28mP/Uiv4V1XPlYwKEBHyTL1P+mdya1h3F4EF6N4qVjdjoloG
	b98y0FZDb1hhv35aKdk9f92Azn6xiYxWhmUlr2y/ejAtCM0WNwC1yYqEpTp2MkOqYlgwZTTZ1vx
	mK7ytY6IlxuA4yPgYfGL3FYeSTlMBR6gzX
X-Received: by 2002:a05:6a00:39a6:b0:87c:9094:b72d with SMTP id d2e1a72fcca58-8c8792c31b2mr35433278b3a.6.1796116686959;
        Tue, 01 Dec 2026 01:18:06 -0800 (PST)
X-Received: by 2002:a05:6a00:39a6:b0:87c:9094:b72d with SMTP id d2e1a72fcca58-8c8792c31b2mr35433254b3a.6.1796116686518;
        Tue, 01 Dec 2026 01:18:06 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19583190b3a.17.2026.12.01.01.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:18:06 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC 0/3] arm64: dts: qcom: nord: Add ADSP1/2 remoteproc
Date: Tue,  1 Dec 2026 17:17:24 +0800
Message-ID: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: Ic6yNkBW2TTQxqG9RFAY5eKb1Pog5Rah
X-Proofpoint-GUID: Ic6yNkBW2TTQxqG9RFAY5eKb1Pog5Rah
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfXyYt9XSQBX8mT
 uYMENvyRDT+LnKcHlsy1Gl94qnbBuMwj1+fBE27K6zZrsDdYnpoduVqDOR53X4k12R99hwNsiBE
 wcBtp8J1ZkX2Td/HJYJGzw148qbMlk8vrHshreJfr1Zqa5qZQxzaL3l5v3viytX81dbrlKU+h9Z
 XHjxtFW6hutXdUgwjhEAIubgI52LW3v5SZ3t6r+v1m37tr9RkQi9uc2ybVnteN8/cYWhq9M4Yac
 nPlrgkyx+ilMMw9KQPnQHYkAE7yEzc6W9JeiyrK4OlDsw15WhN3h8LSMQSbMiHFjwF+3uBmEzXY
 ieAhYY17PPc2RvSH0CS52nUh+9HFZQRy3LQSUJJQ3GcwczjkLuthuOL2pLs2o6aPlFxDY/xlGMB
 mEcax3g+5fXGdR+RFIFMuk4IwCrd2t2VgBhkF4RTOrwn6mJAfoUqxlultCuDDFNGHUwGV5ChZCe
 2t7Kq5kRntuldBzqOhQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX9e7n+HWvadNY
 CtKC5KsZ73sB9aNUtp2gFBN2e4fgFhpKeRU/17g7qizIFyG+gprOhxtgFpm32D1LA1dNY609xB9
 cZ/TsffmWq2EVc2NP3DispJtGLZbyxE=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0e90d0 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Q38M8PDQnMUN1sKdf7MA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

Add the remoteproc and fastrpc nodes for the Nord HPASS ADSP1/2, and
enable them on the RRD and Ride Embedded boards. ADSP1/2 depend on
resources owned by ADSP0, which the remoteproc driver handles from the
per-instance compatibles, so no extra DT property is needed.

Dependencies:
- [PATCH v2 0/8] remoteproc: qcom: Support the Nord HPASS ADSP cluster
  https://lore.kernel.org/all/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
- [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
  https://lore.kernel.org/all/20261201090219.414376-1-shengchao.guo@oss.qualcomm.com/

Shawn Guo (3):
  arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
  arm64: dts: qcom: nord-rrd: Enable ADSP1/2 remoteproc
  arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc

 arch/arm64/boot/dts/qcom/nord-embedded.dtsi   |  22 ++
 .../boot/dts/qcom/nord-ride-embedded.dts      |  14 ++
 arch/arm64/boot/dts/qcom/nord-rrd.dts         |  14 ++
 arch/arm64/boot/dts/qcom/nord.dtsi            | 220 ++++++++++++++++++
 4 files changed, 270 insertions(+)

-- 
2.43.0

