Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407304;
	b=Z5Y6nLm/2ZHkd1/Yd44aCqZfmJ653lsdZnKyvW24zFnufG4jxF+MFy+5x5vx1WSmeqQ0
	 PvsoMWQP9YUfhNB04xv1XrPruMqX2gtO4KdLdAzlf2WIttH2TQyQbE8K6XwEQ2rOfYp8K
	 7wcpQAfR1vT0VKWoAh0NXIInkpzr9+zhU8BM/bJqD/4Qh4bfWe8pnwq5UWrKa7xObtBiX
	 qxgPSRxnj8WUYk9tMZ36i1K4QtoWOByYfX37l7Id05nyOe4kHoMi/wcGWvCTo2QIlQpuK
	 B86VZBqJ1BsDO78y+m+pwXmHVTgk6bhCSQN0vngc2vORSRGVpKOlIx3oR9qEaAqtDAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5YEgtcxBqA=;
	b=ObZ8yZtudznT80Hqbc7jl3BntGXIanmMkSM9NKkoI9M3qBTtKzlejYa77iwGDSsfhSG8
	 Fnh8IXz5bU8xleSb/k8SfH8/4S22s13G3xPwJRQkNvHW12SrdTBLdD9j2u8R+So2o9vIN
	 Sro0Grgn2sX5KHc7KbvQVPAADAv8JdkA17bRJeGShRK9MFSKgWVfTmjy/1dceVjxyrH2S
	 PljdA7KvjUStM+/pmvA1QXy5iJhSCz1s44XDY39a8iFJWLH5l6juxxc5yTE7YGXf7XmAN
	 2cAlOYe/eYN+64g/ViRQn8QMint96uxVCGsvYxrxsO/5jwZrsgnO9qmwcyymd/3k3hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtMhX7A0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a1cGCQtH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C2D606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VtMhX7A0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a1cGCQtH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7lQcl1744309
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5Y
	EgtcxBqA=; b=VtMhX7A0f7itdQ6YVSoOxOZRW5zWSpOyXLj/Mb43Owy0bf1oAEC
	mPabUPqLo6hw/nhc889rQYfB1ASfqrmestRASeUyne9NE8CxNAuhb2NQRNoN9VYh
	S9AmftNLaaQ/lp230F+3Ts+D8ZRzlHAUNwSWpaA3V55FBZ6K1EOsrKj6Yu+55f+R
	/hArkxRGBEn1qbBMiEjEkqXVJVDE94ej1pdw2oWW4rdyaNTIXALHDcTjtIqoeJJo
	G18Y5WQfrwvWi+7lErAy6k64l4d+8nnzdASwLGQszb6E+JiDZoDcmhYSR1lMdv3z
	L6FXH5gLFX+qiEMAuucoPvNMCMJrX+yBKow==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcftk7u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:48:22 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b406934d8fso362000a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407302; x=1798012102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5YEgtcxBqA=;
        b=a1cGCQtH9zYsZ1MSFu/opJ1VQfyUpxqn6Qb6Qt0zW1pBuccEOH+ZSj7E3GwGMWY8P0
         7WhHstpjDodwqx9O+ro1DAExcMMWcaJzM/+Sm+ms77iSoD/K0ptxpGsrSjH371/xuo87
         54wspNvcJmPFz2M04UsGavIyGvuRc0yN96wklIAOyV4USOQSR5iHsNg0zOrY7fN94Xzs
         HUq1vk6HISNEvnRqNd2WQYssIPXPe8MpmAyPH8Q4/l8qvWJbbZsZ4bFsOQ/JT5ef7R0y
         wQ6Q/BU9ARXHcFgmVMdQJ+Xb92PbO00jR/7XTyQH5HwMhJw28CwFB1NNyN8Hw/93GqBs
         nt4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407302; x=1798012102;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHuIsTiN3ghxBMqPf5aDOURlSeV6tdUZe5YEgtcxBqA=;
        b=miO2vbfjE8NN6qyA7nSbOWkNkJJl3z6J5lVlRtVvtDqeIEMyzKvPhLb01c0r2AASta
         wFCX1WRUcpxZV4Uk5xKvqRIrqmBDjaastVuh8siF3fasvXUhufFsrd+y/lxkGXjYrrgt
         DowO8U4h3qlyB8fQpSK9MHHNzsu7bE8jiApknffZX5IiHWMldOEn1SCWhWzC8ZFcYBVK
         AMTfOEqWgAQbvntiI9LU0OsX0N2VWGHXV/19xXjIpZxsSioLY2WjtUOgVv/zROQwA/hH
         F6KI+iK3KzFosHHfYiL7jkdUjDgQYJDAG1XxKP6KWflA7WOBDx4479ZYdpnPYBY56LGj
         IYDw==
X-Gm-Message-State: AB4q+uHN4895Dr9eyPRldfPMBazGm+DNqCA/uq2VXqyznDGsWTlbJwT3
	fONMuCrE/P7lXk21W5yLK/d20/2SnWDpahKGmRECcPL3xCnenClfq5oFQr6CAXaVkNyrqy3sGDg
	/TBQrI2o48H8r4ZHrc7HaoFXU7ByofPS49Jxm9M6eA0ZlsGzqOCKnJ9fqKAQDsUk+8K4N
X-Gm-Gg: AZFdTZdCBLFQmE9kjZwAYAU8nhBR93yFAqcREph3V3CPM/VRbHuzl4FEvCrqk1W20CV
	BsyAT+YfId5Q5FZr0/G/MSwMUsYZsgvLRnUNOwTf6wDHAJCmb6/LbW5HlOth/v+TeSxEPFN01R5
	PnmWHApcOks0mpN2GHhGOljilhHT4nWbBHj6pOO3ca9jJO+EwZbKDpgvJJCDnOGvQx4QOyHKkR6
	758cONDFNzMU0BNGBOq8EGnWRtOWzQgr6qS31+Zvy/1dpTfS+zzDIjLA1dMv9vsikQBNLAMZRIB
	P7M9ElT7heHN2tOkRjk251B9g9WVDR5B/ZlUUJQkLW0Y9F07LHTTcJ/orXUYkS/FFP3s2dj2+N/
	TOx8c7mtaDlp5uYPA7ODl/MpWhjRCb8LC//a03+V6W5qFlTbw52mJpD9lKT6gRM/7It9aDDkzao
	cKaVdK2wdpPtpN5jCalX0JpRZqySLZD6whiSWDAG/d6Qz0uTTg3cDL3x3NNagOTtswcaNtyCIiK
	uc+jw==
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b946057994mr3231563a91.4.1797407301733;
        Tue, 15 Dec 2026 23:48:21 -0800 (PST)
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b946057994mr3231541a91.4.1797407301254;
        Tue, 15 Dec 2026 23:48:21 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab763bdsm4410585b3a.56.2026.12.15.23.48.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:20 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: "Martin K . Petersen" <mkp@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] scsi: ufs: dt-bindings: Add compatible for SA7255P UFS Host Controller
Date: Wed, 16 Dec 2026 13:18:09 +0530
Message-Id: <54889078481dba90f31a794aae19ef81b0fc813c.1797397676.git.ninad.naik@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b224246 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ld1VxiVWUvbaCiqNsT4A:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: iDxKsAu4wqQKLKoJFCuLW-227QpjWASm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX0o0Sl5PpDI+Q
 rBBQpARKuzdF3XTI4fUqlEMEPGh9ND9PCZji+yFui4p1MdhwP4VSn+TMQwZC0QtyhivqbcBWF1v
 D4Qn8xE1IwQAu8bW8yD4WejrnIh+jw3TpE7YdPzmZgrn7VAG1VkdKqr9AwDuTgPSwfHp05LC0MG
 83cYTAHdUzxIppQGaY2iKOF8FAxkBG0pQojIWMCZLwlE1HDdfVNVQQzywMMkiRTrYlKmIH2i86j
 ydLsc0icePJm9AJQ5hHEuvxOmWmYFuZ2oMG+IaOADCx8cjD1Jn90gjAJzUiZwLL30c+0xDmm/sx
 x8sq9HgpsGpQbpnLugDP1Xr7d66jyFHBF+iggi54cjy4GTL/MF+DqY5PIhcu8Eyh4rMBJ0R6rEz
 ehMva/IUixtsjG+7YJFS8FQCX24dljmBqAHH79q+1K7OEmCM2fRGxjl90DZzODog2VmHYv8s9aa
 RYql+Iz77QvBb56Si1g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX0Wj1jygTbUpV
 zz9oRp5t7Hzpxj9cZhU4CjaJ7Axr827CrJessOaBJDnkAXuUOtOAIIfCSmqsje32KxrvT1xEI6e
 GCogS2Mf2Xe5PPzFV6sIDOuPTUv54mA=
X-Proofpoint-ORIG-GUID: iDxKsAu4wqQKLKoJFCuLW-227QpjWASm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

SA7255P is the automotive variant of the Monaco SoC. Like SA8255P, its
platform firmware implements an SCMI server that manages UFS resources
such as the PHY, clocks, regulators and resets via the SCMI power
protocol. As a result, the OS-visible DT only describes the controller's
MMIO, interrupt, IOMMU and power-domain interfaces, making SA8255P the
appropriate fallback compatible.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
index d87b2b1f1540..0044cf513ee7 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
@@ -15,6 +15,7 @@ properties:
       - const: qcom,sa8255p-ufshc
       - items:
           - enum:
+              - qcom,sa7255p-ufshc
               - qcom,sa8787p-ufshc
               - qcom,sa8797p-ufshc
           - const: qcom,sa8255p-ufshc

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

