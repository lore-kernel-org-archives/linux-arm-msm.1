Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798720519;
	b=i3QCWTOikDNOacM856m44DqCeONh9lcQDO+U76jibfqpeKPTeSiOEcI1blkq1UtxI8Tu
	 TgymNxk7GGOI0rnHjOaBcB9erbijRGk/vHwW9CACYcMFuESdOKohrPJzXv1JF/TpqY4Ya
	 frZZwSO87o8yGnn4CYUjuJ4VoNh6bAvgTbg6MyIy5yl7JHrxurbVAFqMmwYQ+KnpOmjdF
	 //0ahhmM5rpI19T+1brlTG1I/zw5tkW6+ZkAyY38pTATnjMdTH2tS87mHDMdSXYgctLD1
	 IiYb1X9bxZ8CpNRzSJa4mcPdoMJlbiDzvIJs4TsoIMCZ4pUi0SYyAYhsm5VxGS9q5/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798720519;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Emkeq8XJSHNMQsKuYea8ld441kSZfXg7kLxL/73VJks=;
	b=JxlcVbtIhev3rHlSq0THYvtworrF4njPZUxKUCT2Xv13bmHF273ucCPL86gsrtWGQLI9
	 +CfduXHtpdos/mvbpEPIkoBPGkO2n6Q7pPLRbmeo2qzE1m0Oji7lNaPrEgcwhl57z4IS3
	 nriQmTybTvi8P5HK+6EE0V6GOemY7Zf60KkBJ7lRRCYuIwwItSO7aJTkAnInRyUUsubx7
	 FfTLGERhHdZp/N/AnxZTLME4xaRJDw+yfal5GnnmQx8cBQYCmjG0Ls/wuVm3U89ky85SO
	 XP63IAI4I0Yc20dnuZmzZzJ+bcxoE5QsAtTyoPzbk1+MjfII5D+LWGcZvAg4IqxgWhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hYXN/Htf";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kH4OU8ju;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54275606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:35:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54275606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYXN/Htf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kH4OU8ju
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtDnw4012269
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:35:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Emkeq8XJSHNMQsKuYea8ld
	441kSZfXg7kLxL/73VJks=; b=hYXN/Htfz6ZkrPs16+LNg1A+cXdfla7LYmdKoh
	enxrWPCmBY1ncgOKWUa1mSsMll6r2ewPDw8KsWgEn9GbUKqzBizWE6AgIz4zq01S
	iyNLpXZF9c9Art8LM2PCmksIEJ57uhpclK/Uqn6lzyHT3CWVxCjGy6Ywiq7pyO/Q
	HSgxR9zfy4LKRXYUd/MZXWj0fKvyokyi4ATncrdEyLxOLMnsJ9kyzZYt0uhXWC9o
	lZUoruUOAVCNH4V6vaydsBBEFDV1TpYJEMTSpk9BpOOd3j/YM/xCIR3+iwiMsOhh
	8YkMmpgIXB1oBt73pqA03wP7MajdGA+ha/8XqRsH7JCddleQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu419s0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 12:35:18 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f71af31576so71387415ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 04:35:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798720518; x=1799325318; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Emkeq8XJSHNMQsKuYea8ld441kSZfXg7kLxL/73VJks=;
        b=kH4OU8juC13nOejDae//s7wWGwjCQKdodxhQwoMK5syKui5QervKvHhzaq91rMVuuM
         pwdn4P1dEcCWTkU7YIim1mqeSmC0LI1kbpvXhRGMxJ1gigC0ol8ZX+PckMXqVj3SOx3M
         j6qILpKOZRKSDeAbMi9wDfnxWAXHHaZFME890zHv5j6wBy4kjUAhmXijdIK1qtsWg+b5
         lymaUn6EifUuUZwnbiDJm1sUs3cd1YVgXul5AxOIyOjHxKIZ3TMvtqSQz1S79ocqeqPr
         C5LjOWVSnwT+p+wjVbbkh9orzTbuoTVPx3W8+wi3JcIBFHpjBrTLExcOC7P/wa937Brx
         /Gyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798720518; x=1799325318;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Emkeq8XJSHNMQsKuYea8ld441kSZfXg7kLxL/73VJks=;
        b=SEcShMHpuLeTr+D3vnRMS0nWdpLO2cXFrQo9sgDGc2bPfZma/8f8XSiJKQQ7f+srUm
         DUAvgGqpxvzd23DVSlNYBIaBj62p5d8seZtfWPJYDdsFhUbFc7t8VezgRR4iwLazTbfD
         YIsqbv9WfIph8Y/u07NETxoAWqWZFqRN2Q44qBH8D85komHOInqHMT64qeo6LOKW6Xlr
         lZgQeiMpgSqs6ApNT3FFPiYkSAxWAKQOQVVV1scxzjXzwxSLdTrpjZ3mP5+V6mqxqs1/
         wDkoAjXTtCQQGGaY7eIDGFWFKIsxBWgAoe4bRgxPx3wrkkrozIJCXJdIciIgma23An5q
         Vegg==
X-Gm-Message-State: AB4q+uFEefk+2d24zikMCOMaXxqqKN5R+MoD5HbJZ7Cl4ZXR1XJ1468I
	B3ZqzVcwnF/0e65D+7civXE+lr5pVsVU2DM5TTCYaTmIq6ohjNCX+RU15XqjvnZ1gDICGx1pv5N
	bcL4WpHCZ8O5Rn2IrMr38rHoHqXyGJaWK8RxtHL+AhfiZZrIljcUOlO1TM6qzCY9IqLXG
X-Gm-Gg: AZFdTZfKL7Hy04d70b2kCggJ/0/l4njKup3yzIaRRDevmxUnHexKsSM0bRC5oSGMo3/
	qlZNWGQD/OcRpN7HPGVPZsEfVXDVZ0oY8mfCbh5IuKjpQzdJk76cpkVLlfaCpMg41HmbbetfPm6
	z9eyd8teOXikmI5CiiCJ7FdtrsPun9lzhXzElp2u8Opd3+Ey8udGfyxvm+eIO0yJSWepl+2w6Xj
	8QCKZyg9Ns2QRhZ9QyDn/BO7X4NaRS8SHQv5N/NyEUn0b2FYIlbCQVHvFbMEagYTgJNJ8g7T1WP
	AJ8CwWpV6weJjnNpcjpftvFJ1XDfq+DmoT9IgYc6IYgAouThcvxUUH+Z0CM5HemyzomrN68Gsa2
	NkERPf1MPvR9D288h9RFgdLM8q5E7yfbSrVtZShvTUrNXX0Py8clB5XRKoGW86tg5UtGnWfS7bq
	+71xILdx6E970H0fX/dL0=
X-Received: by 2002:a17:903:2312:b0:2f7:27a6:bbb7 with SMTP id d9443c01a7336-2f77210bd27mr227342825ad.5.1798720517645;
        Thu, 31 Dec 2026 04:35:17 -0800 (PST)
X-Received: by 2002:a17:903:2312:b0:2f7:27a6:bbb7 with SMTP id d9443c01a7336-2f77210bd27mr227342525ad.5.1798720517143;
        Thu, 31 Dec 2026 04:35:17 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246252457sm27129217b3a.22.2026.12.31.04.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:35:16 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Subject: [PATCH v8 0/4] mmc: sdhci-msm: Rectify DLL programming sequence
Date: Thu, 31 Dec 2026 18:05:07 +0530
Message-Id: <20261231-sdhci_dll_presets-v8-0-e74ed06bbc97@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPxLNmsC/22Nyw6CMBBFf4XM2hJawkNX/ochBDpTqUGqHSAaw
 r9b0KWbSc7NvWcWYPKWGE7RAp5my9YNAcpDBLprhisJi4FBJSqXSmaCsdO2xr6vH56YRhZZi0d
 ZNsakaQ5hF3JjX7vzUn2Zp/ZGetxEW6OzPDr/3p/Oxdb7+VXxxz8XIhEoUVOuTIqIZ8ccP6em1
 +5+j8OBal3XD6qR9UDLAAAA
X-Change-ID: 20261215-sdhci_dll_presets-5bd918aff336
To: Ulf Hansson <ulfh@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sachin Gupta <quic_sachgupt@quicinc.com>,
        Ram Prakash Gupta <quic_rampraka@quicinc.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798720512; l=6019;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=rjduNuuVKxHvPhQMm5TtwpKwjLPxPBXerAVBy4C0Q9A=;
 b=/OuB5l8O+IjmtrPmjG1N/TK9VdN8b4ulcGjZ4HUcWMPgFnstJutNxMnwd4u7bho39CZcO3zg6
 0xGTMjHnuH7C9SHBcMEpNSW0++fOmslzuLzbd80qHu16t2Bm+m3hQep
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfX9l3T229+MKc1
 NkHTb81BxkSokB2/LcZkwTMNU3sEr4I9jEVLOVNHVOtb9HnhI+okjb8wOpTdrn7DKASxCeRmesk
 jM+KpkeCCCsCO4t88nsFqtUJN3Tnph4=
X-Proofpoint-GUID: dcE4so73ZkdzlEwaWkJsi9mnXXXyvPOW
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b364c06 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=v7ZrGHLYKIxG2ym819sA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0OSBTYWx0ZWRfXztmNDcXfOZs1
 WwUXlMP5vVp7RmyYkeSxkprwWRxg61McP3N1ZasZHnJL03/Kn7ISW8cjpZMVa4pnpsoOGeXjLNT
 N1zVQUwTRanHr1pNT2NzLAmjAi5IYcwBrgtzySJWU9bvb87NIVXdzSYqqp7qvLp32R0VT8oWpbZ
 it0Pma3i/GNAV3XgE2IytaQ+FT22FzljJ7GWKSPYEaov9yM+nRLfTO7z+vQUQKYPDEUuU1Ye7iB
 0SFot8qa3W5Tpjh8BByEuUXck14Qz5Y8CsIekbOIWhwdtiPEGF5y/HME3M2ZtF+5rutK4vdBbx3
 yFX+3Ki4AKY+IluoBpjH5vob97HA0LstDiIqZPiad1CWw7n1RSl7WfJyCyk0tLSwMAgjFw7BYbe
 +ueKYq0UJJY5t+0w3Pw8kKw4pDGf0JKDrhljj5j2AbdlKaFBsRqmXN2gGJ1ud+/s7tvSpsdXJxJ
 1JlAYtXMxTxgZmv5sHg==
X-Proofpoint-ORIG-GUID: dcE4so73ZkdzlEwaWkJsi9mnXXXyvPOW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310049

SDHC instances with the newer (artanis) DLL need a different DLL
programming sequence than the one sdhci-msm implements today. In
addition to DLL_CONFIG and DDR_CONFIG, the DLL_CONFIG_3 and
DLL_USER_CTRL registers have to be programmed, with board and instance
specific values that differ between HS400 and HS200 modes. With the
current sequence, data sampling on these instances is not optimal and
CRC errors are seen in HS400 and HS200 modes:

  mmc0: cqhci: error IRQ status: 0x00000000 cmd error -84 data error 0

The artanis DLL is not specific to one SoC: it is used by the SDC2 (SD
card) instance on SM8650 and SM8750, by SDC1 on other SoCs where it is
supported, and by future targets. As there is no hardware register to
identify it, the per-mode values are provided through a new
qcom,dll-presets DT property, and its presence selects the new
sequence. Hosts without the property keep using the existing
msm_init_cm_dll() path, so currently supported targets are not
affected. QDU1000 is the first user; its DTS change will be sent
separately once the driver support is merged.

Validated on a Lassen device.

Changes in v8:
- Rebase on next-20261229.
- Drop the QDU1000 DTS patch. It was included for reference and will be
  sent separately once the driver support is merged (Krzysztof)
- Patch 4: keep the DLL in reset and powered down while loading the
  DLL_CONFIG preset, and set CK_OUT_EN only after the DLL has been
  running for 8000 input clock cycles (sashiko)
- Patch 4: do not hold host->lock across the sleeping DLL_LOCK poll
  (sashiko)
- Patch 4: use the HS400 preset while tuning for HS400, which is done
  in HS200 timing (sashiko)
- Patch 4: report any error from the DLL_LOCK poll, not only timeouts
- Link to v7: https://lore.kernel.org/all/20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com/

Changes in v7:
- Rebase on next-20261221. The binding has since been renamed to
  qcom,sdhci-msm.yaml and sdhci_msm_host gained new members; adapt
  accordingly.
- Patch 1: describe qcom,dll-presets as a uint32-matrix with an HS400
  and an HS200 entry of five named register values each, and document
  that it is used instead of qcom,dll-config and qcom,ddr-config
  (Krzysztof)
- Move the QDU1000 DTS patch to the end of the series, after the driver
  support, and use the "qdu1000:" subject prefix (Krzysztof)
- Use lowercase hex in the QDU1000 DTS and fix whitespace (Krzysztof)
- Patch 3: rewrite the commit message in imperative mood and explain
  why the change is needed, how the artanis DLL is detected and that
  existing targets are unaffected (Bjorn, Konrad); shorten the probe
  comment (Konrad)
- Patch 4: rewrite the commit message to explain that the sequence is
  needed for all targets with the artanis DLL, not only QDU1000 (Bjorn)
- Patch 4: take the DLL_CONFIG_2 MCLK reference rate from the XO clock,
  as msm_init_cm_dll() does, instead of a hard-coded TCXO frequency
  (Bjorn)
- Patch 4: drop sdhci_msm_get_clk_rate() and use mmc->actual_clock,
  which already accounts for the HS400 clock divider (Bjorn)
- Patch 4: drop the SDHCI_HS400_TUNING flag handling changes in
  sdhci_msm_execute_tuning(), not needed anymore with actual_clock
  (Bjorn)
- Patch 4: drop the single-value dll_init_context enum and the
  init_context parameter (Bjorn)
- Patch 4: rename the mode values to HS400_DLL_PRESET/HS200_DLL_PRESET,
  merge sdhci_msm_dll_config() and sdhci_msm_init_dll() into
  sdhci_msm_initialize_dll(), and rename sdhci_msm_configure_dll() to
  sdhci_msm_dll_init() (Bjorn)
- Patch 4: use dev_err() instead of pr_err() (Bjorn) and fix the format
  specifier warning (kernel test robot)
- Trim the Cc list, dropping internal addresses and lists (Krzysztof)
- Link to v6: https://lore.kernel.org/all/20251215120009.3877889-1-quic_rampraka@quicinc.com/

Changes in v6:
1. Addressed Adrian Hunter's comments:
   a. SDHCI_HS400_TUNING flag handling
   b. Use of readl_relaxed_poll_timeout api instead of loop.
   c. Reording of variables.
2. Krzysztof's request for DTS user.
- Link to v5: https://lore.kernel.org/all/20251013145316.1087274-1-quic_rampraka@quicinc.com/

Changes in v5:
1. Addressed Rob Herrirng & Konrad Dybcio comments:
   a. Regarding naming of dt entry.
2. Addressed Adrian Hunter comments:
   a. Regarding parsing of dt and storing variable in driver.
3. Additional change:
   a. Changes in patch 4/4 according to parsing change.
- Link to v4: https://lore.kernel.org/all/20250929113515.26752-1-quic_rampraka@quicinc.com/

Changes in v4:
1. Addressed Dmitry Baryshkov comments:
   a. Regarding clk division by in V2 patchset
2. Addressed Konrad Dybcio comments:
   a. Renaming of parameters
   b. Memory allocation
   c. couldn't address __free, as didn't fit here
3. Addressed Krzysztof Kozlowsk comment:
   a. Regarding the dt binding
   b. commit message to reflect the need of dt
4. Additional change:
   a. DT parsing logic
   b. Maintain backward compatibility

Changes in v3:
1. Addressed Dmitry Baryshkov comments:
   a. Regarding TCXO frequency.
   b. Regarding clock rate.
   c. regarding checkpatch.

Changes in v2:
1. Addressed Tengfei Fan comment, added missing semicolocon
   in sdhci_msm_host structure.

---
Monish Chunara (2):
      dt-bindings: mmc: Add dll-presets values for HS400 and HS200 modes
      mmc: sdhci-msm: Rectify DLL programming sequence for SDCC

Sachin Gupta (2):
      mmc: sdhci-msm: Add core_major, minor to msm_host structure
      mmc: sdhci-msm: Add Device tree parsing logic for DLL settings

 .../devicetree/bindings/mmc/qcom,sdhci-msm.yaml    |  22 ++
 drivers/mmc/host/sdhci-msm.c                       | 278 +++++++++++++++++++--
 2 files changed, 286 insertions(+), 14 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261215-sdhci_dll_presets-5bd918aff336

Best regards,
--  
Monish Chunara <monish.chunara@oss.qualcomm.com>

