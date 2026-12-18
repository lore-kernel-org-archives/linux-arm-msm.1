Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599530;
	b=UdZvvOFCmBzrTbTnP8TPhUNnQsFO/pAJLeoZJtRKnJJQh4cv442G6w92YGvvLI1Ny0Ks
	 Gap+BtBDGFcxSK/4AaDrY7+I9BuLGeq7o7rlpaUiMDRNUWBX4jV2j1qPDVK09qExkV0gG
	 mEHVWDOkrWm0pHl6SDf5plqAmsXd7r6FVuluxhS+fjsQ3pCZkSwfoov3SBIrJg8m3Lel/
	 pz/n/RJxkgyc5ANadc46nKUW8i9NNk6jRw2FB2GcMBpC+5kmvXUPS+OiN0WFmD7QSwd/3
	 VDmBQpwvnMuXesVtyaY8PJ3WyWl50LKy6CQ3CqBsJZNON59QMIdhazhkUnmBTruDqZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599530;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ChQFBQ+BvorecfkBzH8Kfv1MrUwcsXYdcui0wXhkAuM=;
	b=qcVZey39faS6zbKINMcFGhTHY2lAXMXsmq3L3kIghVbTGuhNZUk0qfVCKYnUT8WZJ48w
	 kmsF/N3/ARGkjVnShx6ZL/OIf4FopzsnaVms/HFGtYc5/hvJ5ayZ4A1/1HKdCfB+HuHlO
	 EglDvZxc065jUctsdmmTbimz0pfu7lUFsveMyZAVLyEgMMv2J5kASyL5YMaHa45+8gXCZ
	 6CqoZmuRhQ8+dgfrRte+KaViRt/n7k5G9z7OEIAwzz/0PC506RwbMQjvmdDVgVZmtZ31+
	 Z1HNvh5KlXf3GW3jp46O6bZTqY5evKqsAC9KQGtF64b8XOP/n1rSza2NYT6yH203uzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SHI77dR8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2VedDw7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96694606A695
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96694606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SHI77dR8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i2VedDw7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICbLGK303812
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:12:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ChQFBQ+BvorecfkBzH8Kfv
	1MrUwcsXYdcui0wXhkAuM=; b=SHI77dR8P0LES4V2UpO8YUv5PQbdhw39z6UQgB
	0P6Rh4+zP0WRF54dj0jFxArOsKyjfJsFmr8rznXocGfogP/z89XoZ6V3IF8vYHha
	mNcJWUh3+IvHxvGzX70BQIXBObYWZ3/GmBABnBSYv+g9GHHnyZYH71h4fZtQrNiD
	p1rkNwmuYZySy/ivDyMW3Gu4nxGnmyNVFEwdTd6VuwrGJ+XI+ss8hBLkNAa66jYa
	PXe81EHauPzq4AJxmT5hF+ex75Pg92CjancMXWfO6lhVEZnKMRWmRBbeltJ9V77L
	x4EHFAMDAgmQQtlOjHlh4124Ju489L9+plQr4MQUeKCHSW9g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e04m4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:12:07 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f540ba08b3so17392475ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:12:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599527; x=1798204327; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ChQFBQ+BvorecfkBzH8Kfv1MrUwcsXYdcui0wXhkAuM=;
        b=i2VedDw7WdUnxz/9kZLt5auZoQ14vQZGKitDglkSO9QIuQ3Z9lOXJ0QvYUyjNFoKdt
         zp7+77ziapX8lnJ6S8XVcJE+fWIVugxoKHKQ6S0qEFAFqgt90ZwNsflv6ZAC8bg4jBSy
         XE4Md7IeeUoGmM4rI57usbYk6ngXyFVeJWHFRLhwkcj4JMuE1l0agXusUuqv76eBA4/0
         xJXfTmr/b3xOHQrR4hvZKF9+vEMqk5PpUeZuIocm0Rpt84GH/GsMRNp99AkO7L2Uer1V
         cVcLQIJO0+Ggi394iuFtB7qRDW5lZTGQl9V7yIxGFMBX7WktH58Q+AZIprIIcteipnr8
         2I/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599527; x=1798204327;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ChQFBQ+BvorecfkBzH8Kfv1MrUwcsXYdcui0wXhkAuM=;
        b=jhqyL48lpL525QJrr0RRDFR3RxOEv59WlCNDPUdaYfGLAnJj60OV6FkJroSKTR70BX
         OrK4ALIJtWs/6DmiPiXdsgYMb0ZT8R7MlP8tSz6ChdJqFMP0gs5UG+xXzB3/oAm9519W
         CaAAQTYlFnCtCypEdD97ncldeUUszaOyEMMAVkuHW0mQxs8/QPVCfOJbm4S0WnSwG5bA
         dKdlYht24cfuWPwyV6HwU92auvVfG230QIpNVs56bEYDc/GvKzfoymHZcDGvRv7sHImD
         1QY8J/azzg97EnYg3UR7N2CRj9K+QLefUPeYF/eCylOKLAU/utUYek6ovbzve7e6FkWG
         OJiQ==
X-Gm-Message-State: AB4q+uGAtsJ8vhc5BXX9PdmEaHHyalIgcMo6EIn29H+y+m5J3Ns9PYwM
	yOwFbUp3KLU7I38qZgUZkRfD2wXbOkf0dFwGKmwNG01xyvMnSEIEG6XxvHZtKj8PP/eD+A83FWb
	dDokc4nkTX288Zo7BZ0Ic8gPkTvXWidnAdPH5zexj3PRaTj2wHYsf43oNArzBXBeOcHhW
X-Gm-Gg: AZFdTZfdIl2lmeTz93hjn5lRzv4/anarhHu3W76mIDNMRxR4yqx9/OBFjrwCp/2IScj
	5Jk/DMQMIktIxktdMYMwYTBO3Zlr+2zYzx98RY0VxIaMmgldagZYVtS4g2wBcgABpgh5cg2UUbK
	F8TMW+nAgMluWj05bRHOqVi89U6/vZGRvdnXtgVW3R3bEjgbcrHTVAEjwkA0r2Kbmf+B8phPeJS
	tXmMSv+4blHmLhPZ1s29tPRCBkgWV35QI9cWLee1cVAxjnyD+D7f9zg/UbyF7tLey9NOEOWweAx
	vgYA/+UsxYDuWRqG58HT69yQ9A/N0tXxTJTPzY8vxCVdRwa770aTNJLDcMh4DYJzjjRwwWIZFSi
	qNvAKZFn3j6b2/SL/6S9BvbXrv+MIHOy4OAZ+oRgewZX9oboWm74a5DnOHvcbNxs+dHgx5+aRuo
	5PFZsONUZR1d0PS3MYjLUJ
X-Received: by 2002:a17:903:41cf:b0:2f5:3ec9:4c44 with SMTP id d9443c01a7336-2f5492a28admr50497495ad.60.1797599527035;
        Fri, 18 Dec 2026 05:12:07 -0800 (PST)
X-Received: by 2002:a17:903:41cf:b0:2f5:3ec9:4c44 with SMTP id d9443c01a7336-2f5492a28admr50497095ad.60.1797599526498;
        Fri, 18 Dec 2026 05:12:06 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f55970114asm31724415ad.74.2026.12.18.05.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:12:06 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Subject: [PATCH v2 0/2] arm64: dts: qcom: eliza-mtp: Add audio support for
 Eliza MTP
Date: Fri, 18 Dec 2026 18:41:50 +0530
Message-Id: <20261218-eliza-mtp-audio-v2-0-d2783c6eb803@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABYxJWsC/2WNwQ6CMBBEf4Xs2SVtUQRP/ofhUMoqa4BiC0Ql/
 LsF48nLJC+ZeTODJ8fk4RTN4Ghiz7YLoHYRmFp3N0KuAoMSKpVKCqSG3xrboUc9VmwxEyIpS5X
 l+zyHsOodXfm5GS/Fl/1Y3skMq2Zt1OwH617b5STX3s8u/+yTRIEpHQ3p1JBIDmfrffwYdWNs2
 8YhoFiW5QO8HMxtxwAAAA==
X-Change-ID: 20261210-eliza-mtp-audio-8003bb289499
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599522; l=1923;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=hoBlWnikVSXTz3smKuF9yHVh4dQaYmN/seh7DNMKyek=;
 b=y9ieDCe4w9jnffPbEFxUJECoza3SstyVBBGy34ZZa0znLp0qpzExbHKae2/tQrcjlaOqTUcpF
 tm2PhGpDLH5Ch7/NfqN9lTs9j/Y6qT70zCuxLPuaqkWnm8JkakVFsxt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b253127 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=hx-wbkGj9jFOcuEboEoA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: uaQJoene_nCK3Q__pR5SGlEo4Qi2iXJK
X-Proofpoint-ORIG-GUID: uaQJoene_nCK3Q__pR5SGlEo4Qi2iXJK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX+NvvxeCI70to
 brXitKCX+VBgknZqEepPlPtzqm+XG2X7Z1FYVrcLxCWMoRwtK/Iz9rIHbTuQfHX8HH1dmHPEFXy
 UWeOescTG4nzlYamBgGMKn1XXHqvR8Mey63heNw88ZFLIoSDWL4Vc+6xZoLoZoECVJ6FbmN8qW/
 xWIQoj4i1A+ai149SA8KdazDg2HlZCB7yyWiwOKUb5wAAA3+JHmGr2LvHKi0BFxe/7Ks4jyr+Rz
 BB7mNvG7WtVnQvaoYT/oRNDIv7ol2TQEP3HoWHcJ0yHvTsypnrdx8l56bK0WTnkMx0V61qoJM+T
 3nNIi5iWATBk8JjPkEckNVTEN+lds40q8QjU8thY18BbqaX2TUlMcgBwXd+NTR70N8nNSGkrFsA
 SHq+M9KCpphxgCmrMzYMzNb3WqVHxlPTOLNBbnbtCbjSX2A79fkbOop+liMxi9VkxjKMyL5mjGB
 L4+oGEEoQWn+HWCSYaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX2dgMbKmdAALb
 IbTAIczXVcTfPtOVqBZWmLtMztG81Jq+kbJTmSOEZiUinuN6jMEFGra+bpGGouTSVrvcPKRYto1
 +/xRSM47fjW0CEdt7jehKrhR/V0cxNc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052

Add audio support for the Qualcomm Eliza MTP platform, which
features hardware similar to the SM8750 platform.

This series introduces the necessary device tree nodes for the
WSA8845 smart speaker amplifier to enable audio playback, DMIC
for audio capture, and WCD9395 codec to provide MIC-BIAS for
onboard microphone capture. It also adds the sound card
configuration and audio routing required for playback and
capture.

Additionally, this series adds SoC-level device tree nodes for
the LPASS RX and TX macros, SoundWire controllers, and LPASS LPI
pin controller nodes.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

---
Changes in v2:
- Fixed issues reported by Sashiko.
- Updated interrupt handling in SWR2.
- Added backward compatibility for the sound card.
- Removed redundant WSA pinctrl configuration from eliza-mtp.dts, as it
  is already defined in the base DTSI file.
- Link to v1: https://patch.msgid.link/20261211-eliza-mtp-audio-v1-0-6e7cea6ce035@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Mohammad Rafi Shaik (2):
      arm64: dts: qcom: eliza: Add LPASS RX and TX macro with SoundWire support
      arm64: dts: qcom: eliza-mtp: Add sound (speakers, headset codec, dmics)

 arch/arm64/boot/dts/qcom/eliza-mtp.dts | 233 +++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/eliza.dtsi    | 160 ++++++++++++++++++++++
 2 files changed, 393 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261210-eliza-mtp-audio-8003bb289499

Best regards,
--  
Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

