Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613540;
	b=nzc1PP2tIBeQdcDSadI1YDsS6fTtNhdJp6ghvYXnYgOO+y0EuLCyRFKBYK95SKdS4HZk
	 n32Rd8cE53Ha6oMOlQZTT6S5xJ7fiJLRiJ9ge7qKvmakgrXOb3PuexTo4hYoCjJcP0Q1q
	 pHrx1t3rJttQeCryeVPL8YdrAZRsbcxYp/dEZsYY22QMdenjDbmF6OSx0IMq29aZX1rMe
	 Ttm3GmiN8Y5Ce3QupAngsK5U+cE/R0rJCYtcY9SFe7yij3a6z207w0tfnFhaG4ZwIKN/2
	 Gt9CrxZkUVBrS4xjNpAdjpNzPmnfTIBxGArOw03V35vUCveDo48/wHS8xLJy6KdDC6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YR/f1OhLglr7ZEJoyf3Po5kWMxWPDyM5zPbwQRxisHI=;
	b=3C5p8TP0hLb54+kSkABGHaYcwaf/bWOkosUUT1E2girEmSESC+sS7Bt6awVRm+xEdNir
	 u/sGSNJqkDxJ0y4dDKxo/zXwuHntJH9cvD/69bccUf1OYWNVa4jXe2bxp5xnhqYXlvSzn
	 L6krUus5jUZNbGQUQ7rnzOJ/GQeSR2DuZdZXTMpfTP77aNMLTlAc6/OZnmNdWHAQr8iQ2
	 n66i0JBjy4/fKpg+ykQBs9jyZ9dFr/7wPMumi8d7fSA7JLFxfLhAVl6IvzlcrveF3K5VI
	 8eRpBZ71euRa0qGfik5aV6SOCMK7PqJQ+83SOR8QkeqbF/jR5vztkIyc12m6A/Gox8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tmnoqw1Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5MBFxdQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D512606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D512606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tmnoqw1Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H5MBFxdQ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6ajBc3308050
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:52:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=YR/f1OhLglr7ZEJoyf3Po5
	kWMxWPDyM5zPbwQRxisHI=; b=Tmnoqw1QuYUwaULwWEBGhvSPbVoqN6/eD9h79R
	hEqoMD06SO0QGfG88VJJZNVPk2sZtzR64FtPsS+xGO+3Ksh7rO/hSUnjI8vS+DVN
	J/ZVhrFg0szo9IokYGh2bBPCy4wVul1eFFy7E8rqP5cIsfQhZWrDCOw3mAGReJdg
	LZRH7gqPTn2xy6yhDnPd8JCUD7ob3uaE5xXNJHuXlYiwE8FdPkkXHOBOCsZKyjzf
	2SKjgUkDhV/IFWIrq4Zael5PjMfl9nwZNSyvgx7CsAPVfsnQIHK6aKcrMekJWwYY
	d3oBMUL888KyGTEZAGRSLsIkVqCZ2pU768WTqLUKUXPWhJUg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjevssay-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:52:19 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbfd324fd9so4863474a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 22:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798613538; x=1799218338; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YR/f1OhLglr7ZEJoyf3Po5kWMxWPDyM5zPbwQRxisHI=;
        b=H5MBFxdQGRDItpTsYI2bg29TNHuvpGlqWzu0R+jpKtpPgLCD7ea5hDIB3YnKnPVLuT
         UcDnAD25t//uJqOFWgCPFhA6iFSWGAHdhIXg//M5mWDIXWUg8ymoyc/+rvwH16/JWTSO
         jKquca/eszNVXSjA7Aw3zNjTHFvmfbYQbh4U6teXaxrWu8TtptmPk8sqlNtkrazARmwM
         zxITwU2rYxMMHr2VzhhVBjBvWqgZ0vmXnwwpMOCPtpPHC7ZyLNV/whEAV3Vn/IkNJUea
         dv9GsjPOBEqvi3ikP3Mngxsd9Wn5+0E2TMfNwh0SY5N3elCiAEDty0CQa5bJC+ynpwYf
         ce5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613538; x=1799218338;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YR/f1OhLglr7ZEJoyf3Po5kWMxWPDyM5zPbwQRxisHI=;
        b=ewezebbyqpQqNWFeBTj6LRndoWre+WrzcmKsJOl0oVqGfYD2UzBDNsE9Te+coixasm
         K7PEsWraQ7hg6i+IfqXnQAC10ALTQX1jAnTWBjb6wvFJ1VVjQ2pc3yp4uCAD4AOESSbq
         TXnyXmr2KW3rDwm5wn6bDBbaczHMlVJ6UQ/1Z3jxUxXnkZkLSvva9dSIzuizU0o+kXVE
         Dcc0L494DGEPqNZi3Vs6tDq82jdX58RUG9t1RTErY5fFt4XiqF7LY3Tdhtu/gqAMGNPn
         ZHmZYjeaOvHsSj9oJl0JlFlX/7lz1Z7wfm4NKNJE7qy9s7ltB9kHHVxh6LZCIpkA7EiK
         cwEA==
X-Forwarded-Encrypted: i=1; AL+hErHh06jk2NnEJOnqtnrH/6Oiji5zlUmZDEejspR/WKjvMzmtbbkeyf1hvWk9qU/gCMUnF5UMLaY13EY5xBgh@vger.kernel.org
X-Gm-Message-State: AB4q+uH3t/TxZIwLuVXOEus+J45zhspe7qjQGnBU3AI9NRiovHXfacao
	SXvfNkCxgs/8BWDLSEdYLzbfEtHosnfw/6gy++5zjNqL22Gb11VySSJUaS6hkBUC907VpEnEVts
	dN7FT7H+m269SbLuQZ1j4lumTcnNJ4LD4uI5MbNlvl6Z1EV/zpVgHK1vFp1RdyAcGIA8o
X-Gm-Gg: AZFdTZfX2OvUdB+ekc0sDOBOutRUo61n8k0BvQva0w6Q5YVNwyMEM12RqrFqyeixkCu
	ExIfynahXTupGi2Ap7lnbTB1izaHK2C6JK723Ys4S/70qzVNovfjCqdU5fk4Dwcq6ap7/cGb4yf
	iy5I8y/0e1no12yWCmDQ7MenO7ofEPn9dqkpxQLX2IjKxlcBIu+8pNa3LcPvORpFBYGuPtjBrAR
	T82Ut4GRF6p62thUtS22RhGZbEUz32hFErt2vV12P9+zHJjH+iz5/WIr+GCFdW1yO2WTrPzb6RD
	G3iSItY8bcD95eLB4JrjhCxNE+lVNaMW2XUGK0cjAgjRyNUM/2Wasl/cRkHq9N3GrZEVwITQEGw
	3ML9uPoQa0TpuO3kDmGtN16Qx8NfprTx10elciS181djJq4KSdZrupoPq6uD5QyclrZnXRucs7O
	NNBQijwGskfg7D8alxDA==
X-Received: by 2002:a17:90b:3843:b0:3bc:99b0:8906 with SMTP id 98e67ed59e1d1-3bc99b08a99mr6041704a91.25.1798613538343;
        Tue, 29 Dec 2026 22:52:18 -0800 (PST)
X-Received: by 2002:a17:90b:3843:b0:3bc:99b0:8906 with SMTP id 98e67ed59e1d1-3bc99b08a99mr6041694a91.25.1798613537834;
        Tue, 29 Dec 2026 22:52:17 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm51135838a91.14.2026.12.29.22.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:52:17 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: [PATCH v3 0/2] arm64: dts: qcom: Enable DCP on Maili MTP
Date: Wed, 30 Dec 2026 12:22:10 +0530
Message-Id: <20261230-b4-jshekhar-maili-dcp-enable-v3-0-eef0f904c981@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABqqNGsC/42R3WrDMAxGXyX4ei6247+EMfYeYxeyLS/umrSN0
 7BR+u5z0kEvVlhvBJ8QRwfpTDKOCTNpqzMZcU457YcS6qeK+A6GD6QplEwEE5pzoamTdJs7/Ox
 gpD2kXaLBHygO4HZI0QmPuok+KkUK4jBiTF8r/u39mvPJbdFPC/N3YsTjqeydrmPkAJPvyta2Q
 vQxaA1KORuFM05Eb4LRwXIVwXtg0jaBsYXTY86w2rbV8yoranYzXRxnSWdFGQVWa85kUM7F133
 Om+MJdn7f95tSXh6ADVNtLBN0rgtNhmBRGyUY2Ps0Bxnp0klTW5noDOOorfYg6kZ5xxsN0hQlI
 5tGKRMYKu3Jcq4u5Wk/fq/Pmfl6ncf+MPNi5rR3wF2DQYs/Zit/FjemEPIfpijM2FhplYJSwh3
 m5XL5AZu123ZSAgAA
X-Change-ID: 20261126-b4-jshekhar-maili-dcp-enable-eb2ce69fcf55
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613534; l=4168;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=hWGQzuNcyagIijewgbM0A/t5I1OLx72UgdifcoNjWiU=;
 b=w0lCdaacEPPsNqXCL0G/sx7HBCckgDstKcs/g5Ow1ALJjDYLCaFQWJZCD1TF6NjwkiMdYXaHs
 ZBC6o3mxxoOAgyd2IbAvTtQIT7HlkjmHOAloGFYdgTpFBTrBzGVS7UX
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX82dzCo9JB/29
 X6b4f7WqYXrlTW8AfU/yn4xADbhLJY9fkXeSdQS9PzUqUQQlgscLc51mNIT39U7gcJwRjTS01zH
 KWgSs4oIhtzc+6jSvomweffR1202ocI=
X-Proofpoint-ORIG-GUID: 7qQn7_t5SFV5RsiNnplfoEOYhZXvnfRZ
X-Proofpoint-GUID: 7qQn7_t5SFV5RsiNnplfoEOYhZXvnfRZ
X-Authority-Analysis: v=2.4 cv=d/9gWhjE c=1 sm=1 tr=0 ts=6b34aa23 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=W-wPvvgMs-5w7CyUUkwA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNyBTYWx0ZWRfX85VcYUJmN4qB
 ajDJq2AV+66c4i9fcyLIzfilQx6BZm1hNcyeQgqnxwJ8JukhOeTkMb1YDB3VF1HFj8RzNBeXqU6
 jZm7bGefwSvj/Qmul/+T+z7HcvFwaBqV5R2YAtzys1q1L9Ne4GgG/63cfbhKRGx9ugeizGdlBdq
 Zc652MUNzLeMZMLEjvvQsoUG0XIvOEH2e+lsIvCVK9zORd8h25QvxF045ClY6XpMgfDG8rMyZir
 C8IPzcrMcQ5Jn/HLQATljWf2vdoKHjQ5Tsqx5FepTGrjlpihSK97a72E2PBTJrDffgqwJGDG4qO
 UR0XJcRwKD/nBziN81opX3FHL+7rhsiwrsAOXNb0hkWs8ZHl7ULuNGXmDcy2WOwk4jTLvVc92wj
 caby76Sjlg9fTZv6iSohCW00CSpWnc+iLlMNiU6TzScrlaBT5ZSDabE3bfuWnJAlBUSDYQdpbNz
 bFDx4BQHQzNP/MVdgSg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300027

This series enables Qualcomm DCP display support on the Maili MTP.
DCP firmware owns the display hardware; Linux accesses it through the
Qualcomm VirtIO host transport and the MSM DCP display driver.

Patch 1 enables the Novatek NT37802 panel driver as a module in arm64
defconfig. Patch 2 describes the DCP transport and firmware display
subsystem in maili.dtsi, then wires the Maili MTP panel to DCP
interface 1. It adds the panel supplies, reset GPIO, and pinctrl states.

Dependencies (in application order):
- VPU IOMMU iommu-ranges support (patch 4/13):
  <20260926-vpu_iommu_iova_handling-v5-4-0322ca5dc10c@oss.qualcomm.com>
- Qualcomm DCP DRM function driver (v5):
  <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
- Novatek NT37802 panel binding and driver (v3):
  <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
Changes in v3:
- Update commit text for panel enablement in defconfig
- Adapt DT as per DCP driver

Link to v2: https://patch.msgid.link/20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com
Link to v1: https://patch.msgid.link/20261126-b4-jshekhar-maili-dcp-enable-v1-0-b6cba1b9ed62@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Jayant Shekhar (2):
      arm64: defconfig: Enable Novatek NT37802 panel
      arm64: dts: qcom: maili: Add DCP support

 arch/arm64/boot/dts/qcom/maili-mtp.dts | 130 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/maili.dtsi    |  54 ++++++++++++++
 arch/arm64/configs/defconfig           |   1 +
 3 files changed, 185 insertions(+)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261126-b4-jshekhar-maili-dcp-enable-eb2ce69fcf55
prerequisite-patch-id: eecfd66a55b8f2b7b2fc7d76d815facca0489d00
prerequisite-message-id: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
prerequisite-patch-id: 08ffd8da137637eda4fa6d64a4a7fc5a24ea80a6
prerequisite-patch-id: e2a122366ef9eda62ed553b67ad7456abe62084d
prerequisite-patch-id: f326e012f03e2fc429cf89f48c1a98c0e3f38bcf
prerequisite-patch-id: f8ba8209c71597b55f5903168c5871256b6bfb4b
prerequisite-patch-id: 3263d4ca08492441a2f3c4b7d7724ae97535de29
prerequisite-patch-id: 54c7c8d04f11036d716ec23976e94f962d261750
prerequisite-patch-id: f6e5093f779820655cdcc0f8d5693c040873a823
prerequisite-patch-id: fbc5791f188252671c214a7e89d919b96b8a36ba
prerequisite-patch-id: 3b339f9cdd16347091689138cf48cdb57d6b7b5b
prerequisite-patch-id: c69076156fa94acdebf2cbc20a46fcc86323544b
prerequisite-patch-id: 5fbf45d65ce634e1decf81268f469f07c51b8444
prerequisite-patch-id: 070af0f6d326ae98b3d23c60fb292c1338a55f4e
prerequisite-patch-id: 2d500d57840df2ec316af19364e0e8f66ef7c47c
prerequisite-patch-id: ba50ac2a451d2fade705b098b18642d8c5577213
prerequisite-patch-id: 824412ddb416d43256347baa0dbd47ca8485f6e0
prerequisite-patch-id: 9ab51ce01aedcb3c0cd0eafe09200ef517d3fe4e
prerequisite-patch-id: f29a37d75edec1f6a3fd20d02fc7b438a4922e55
prerequisite-patch-id: b8d1053c74a7c9378e00a8551b94d00a88e49854
prerequisite-patch-id: 55422bddd11f48b55d4d8659875a2fe510574a5a
prerequisite-patch-id: ab1785a727dd02b39afdedb0e0623e5c0c35f241
prerequisite-patch-id: 5b449de279244a3200fa570d5e746807d194078c
prerequisite-patch-id: 76c233ae762f28cedf5e3d6e0c5e33eb76b02d02
prerequisite-patch-id: a036601e6280e82b4d8f1ba0afdbf04285e76f73
prerequisite-patch-id: 529aec287f758d98fdc7760353a50297b737e87f
prerequisite-patch-id: 25c452b7fa03689f57c027168b513656fffa528b
prerequisite-message-id: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
prerequisite-patch-id: 3e049a8a6ef8ba6dd748d88d60c5c76dda51e308
prerequisite-patch-id: 62646bbb7dfea704529f259ba3eac7c835ba0c7f

Best regards,
--  
Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

