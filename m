Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908748;
	b=CDk3GH8D9d9IzVat+uddq9NvITlfj+pODn0sGVrOdt1fG6IS0ezOAuhojvh0R2lihl4P
	 p8oF7JUfqaG4QL9XPfJWibqkYmjeaGxjSucEMfG1F+90hy0EfGqSQyoI+f9/oCX9JMmtS
	 U1jZWaUlkpsQigX3nnb+Ko9VjQ22ws4H+En6/KnUaR8Fknh+Z+oM6SoW1MAsvlE2n/T/r
	 xfL5yznhJXMo8KsKB7ukHnrj+RAcpj/xOrNvooC9OTktIIfGDRnwZWJkfwMNwy0mLE69c
	 BEnq/YVPzqMa4XrZlEg2Pv/FE9P9NT4yrR4aBpnF6EGc0LJj+lqxGV+aJaj46b2w/AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JwmMchQ6hQE0NuBCUqyZcgrgZruVoIt7rbZDDylJTbE=;
	b=EYYHK/HZL5lCRTQCBcLixztTVGi8+gfuG1E30R/ZcXcxxhS/MzaBMPwKRunTnqPeXgqQ
	 3pzDtguCEP4DJcPzpPFqIAPKMJH6ZnostNuBlmTtIJFFgwO+cDMy/pTnH3A/kBdXW0ffM
	 lg8NHRI6WUSXt4VM6g6BTmgFeH0H0q9eZ5+7FeRvefE6Af7ntrgbih5kOXSDFatATGzPd
	 9jhT+xrFu2U8MJAvQlnJw41NbcVS3E1F86Q7K/Cg141/euZ0bxJMjHEZdVabzHfBlbn1z
	 Q7wWVUUo7y0q/Rp1NmO225HC3LNk1bUVE0PcAPLcnqwTE+fNLGNmuyKeQ52OOB0zwXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnbYtaO8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="a0/JR0DN";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79203606A33B
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79203606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BnbYtaO8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a0/JR0DN
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM0k48Z3065927
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:05:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=JwmMchQ6hQE0NuBCUqyZcg
	rgZruVoIt7rbZDDylJTbE=; b=BnbYtaO89Sio/7/rnPrPCk1H5o3rZDHMU6Izz6
	QBJQNuG03RoT3F7AnsO0vOfzgSwiKgW56juMZ1l4g/LnceMsAIAT6nEY7GbuUpB6
	s5Z0nMzdwpMYy+rDXarUf23xamQouGH/eCfhenrw3Ggabp3wjsr69pBFGc1IOINU
	w55HExvB5FUSFn3+WHqD/m0YTq4YT57QE+btPpA6lIoR6e8+hYjMahAq7GnX+yuM
	oIlnc/MkN9y+R+qEg+1UIvtB48/UTj8zCTUsOMkjuM2R1PWd89pwP2MU1cSC60K5
	Zayaw8HOO6BL8ahlIxXrqCHc9WvcRPK2SSvIqWFldXGs/IhA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pje3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 03:05:46 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9541f7a9888so43259285a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 19:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797908746; x=1798513546; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JwmMchQ6hQE0NuBCUqyZcgrgZruVoIt7rbZDDylJTbE=;
        b=a0/JR0DNTxrDVTG79E+DDgR7O+3o1pnbmfPh/LVZOwnZzUOAfjnV31KgldoOY42jBs
         UKP03MTzDWTyDZAlZhTpnK3ZHcg5AjAEcWLXXEY0TDT9N3ZL315N44qDOOiJq8cyrwnt
         q+MfQpgG+ZL28eHwm9WhUKs8Vcv26HM3V8fWPqRqkF+SN/dF7Gz0yxRNyft5o4eoTnM8
         VJKjDUbLCectTOUGKKP/8QFQOQ6uyrFKD+tIzDZpVPVELOhe0jWel3rmj2Emk4t90X4y
         1h/Bir9rR382dss29qiH1WBOM8LRZxv69oTo9xtj5r5hkNT29ZaXT9wBFSN1M0h6tSI2
         abQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797908746; x=1798513546;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JwmMchQ6hQE0NuBCUqyZcgrgZruVoIt7rbZDDylJTbE=;
        b=aWQv/uwSRxyiDO/loDRx9Vg3YWAiOSEfUQqLkXIYldoMY5EUxa4OQ1dqgyNTq36tZ3
         DH9ZhnsveD3Eezf0GqIOk3Wl6KWBGg7eSQzUZDKmfANq1SZdlahvzu3zipiDBMnWWvzc
         oFxtUXQG8VomZOcZCkl9tyrlx+aC1TtHoW2FpzQJ6eXMN6Vm30w11x58TlxgQelqHOHd
         FzEDz2xKBpOtwr5sQrlt2c2AtNg2Y0h+a31+K00lLcEKaDl7OyRHzk7ovDDukaZfGegZ
         nppX/9g7HrOcCafmEQ+/Pfmzy1XJyL2Q9qIXlAEmiud9IlGOAALPqy5hs5bJeMvdEmtg
         MyFw==
X-Forwarded-Encrypted: i=1; AL+hErH8MjWsiFJZuPlo0hV5spa0pa+FJitrnSZXId7m+9hK2Y7OGrVnn69TkzN/tuDCBNddb3osNRGuDr4IqS9z@vger.kernel.org
X-Gm-Message-State: AB4q+uH8U2v7ov28L6BbDK3c0bDDXkuDxT+e6oakszNVjlzXG3Ton8wV
	LfAMMVpddWtwMS+hckR8oA+3Nm9/cGJH2VT5pemth/8CrAbkSbS6HTCCky0CpexWcoV7a02ijRz
	f9jk7twvm46PyxrkfzLEJ0EU39vGXHnp2mlMnfYDxkH2/LIJeaSlw3lOiiPjqk4v+D2yp
X-Gm-Gg: AZFdTZeGQxb5cZOGNcX873a/dr731RB2GufmGaQfjpdJJ4F6DqfGD/9Irl7vvY/ZCUO
	WLBAwfxWVTdJvXVLaBBxD/hMqNPrMIJeNK4uSLigk4aLJAmm8874qnrSp+0LmLR2n/bhJdfuZoE
	FM+c43jPNtrwVU6NBzbE7XeGcc+L/klGVoUfyDdZonx6eVUTp5QftBC3wJJ3eQWfQ4XZllT23mX
	rFF26kwRX+RENRGYBLUjvzRCnEm33mkekF7xQQoVWFBp2GdsdgZszPxyv4fVvpBOYeqQECir/FH
	dGO3WC9JyMR6kBbrG+DpH0hzklD2ljwfNLBE5Y8HgfgiZvGprwhZWOd5Gyk4eMR6Q+j3IWw+ovW
	dL+vRI9qB+fgHEuhGkHyyNew3HJf7q5puC+aUvMsrEw8ofFiwzsbqe5V3WdvZl+n5SNrMVLF2vT
	+V6kbGB6coYe1sBD4lSbg6mUuljGtv/Hq/15Q/wdhgluDfRsf+zekkI2ViX66qdm4TYFBNHo0A
X-Received: by 2002:a05:620a:198a:b0:956:3c4d:c434 with SMTP id af79cd13be357-9563c4dc499mr70667085a.29.1797908745599;
        Mon, 21 Dec 2026 19:05:45 -0800 (PST)
X-Received: by 2002:a05:620a:198a:b0:956:3c4d:c434 with SMTP id af79cd13be357-9563c4dc499mr70662685a.29.1797908745052;
        Mon, 21 Dec 2026 19:05:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0a49csm1815411e87.62.2026.12.21.19.05.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:05:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/7] media: venus: fix decoding issues found on MSM8996
Date: Tue, 22 Dec 2026 05:05:32 +0200
Message-Id: <20261222-venus-8996-v2-0-08c60b614b83@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAP3oKWsC/22Oy27CMBBFfyXyukYe4yer/kfFYmwmxVVJwJNEI
 MS/1yHbbkY60r3nzlMw1UIsDt1TVFoKl3FooD86kc84fJMsp8ZCK+1UAC0XGmaWIUYngVLUJjo
 09iRa4VqpL/e37Ou4Mc/ph/K0GtbEufA01sd7bYE19694Aamkc2D7oNHtU/gcmXe3GX/zeLns2
 hHH1zZQ6Ta3p6dtVSRkkmuoTIcOslfBJp8gA/YeTQT0OWhve6Uxp2D3ZJSxTfb6A5KSiMkJAQA
 A
X-Change-ID: 20260812-venus-8996-1eb92496a45d
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Iu17QVcTewyuopvuW4Jno/AYFJQLaHsrcFWytNUaQkw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bmi/92EU3tLfu5p27znXNz+x3pzIXTjyo7/vrTKTl/p
 bTVq8fNnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYyP2X7H/FM+2EdfbNPvPE
 yt1vj1YdpxLXEpnLMWZdETEVxW5fguU3vG22z13z0rs60WyL/QrzDrn1rz6EGd/P9SjW3FJ5U11
 OJnht52Kb062XimUFPmxN1409/ERo+1o9oUn8Xk+nvFFkMdh4spOnaMNUubDniYv7tZ/579Hyqy
 lWWbzGcHOShm7hxA2G3zJNezdPuXVONGSuzDPzdlZTTu1THvnc/+yfLdkVv/3SNtZMJ86d6aFiM
 dN8VyWyV1+y99aOXfsqUupBZgvXrO9Ovyr7tT+/epzv+GgRR8LZ0hDGyV4t/829ufYkuv+eI1WS
 NPO1eqFXKj9/VvfG+C0ORbqb66Y/lXvJq8R/3qf9ROohAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b29e90a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=xIJJVGTYkSKtZn3Un6UA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX6gbfIN4zUrNL
 6xjtDhyLXeZsuy5fOH15LD3eZdogK6Sfe7V2tj/BWAYumGgtJKrneASTOKA+D58BhReKye96S2W
 9HU2niUlSi/fmOtctZh54iwq8iyka9w=
X-Proofpoint-GUID: eeBoXpAp-obYC2e4FRZkWBP6PVb2xAc4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwOSBTYWx0ZWRfX8jVoBB8zwUM0
 E6/Qzvj8ArSUzoFW1iAXgc4rOgrg+7phSoEoDkPdizULeD8yxzFgxeFuC9SQmGsOh3xq4dgsB9O
 ojb9ImfXea5OJ08Dsh0TQqTHiZ1A5MwyIqvH/OlPhmbMR+dNBRbr6oHZ2/zj6LkGN60FIQVAQln
 7i8rzflU4qrEJXqJAcxQE7wXjozSO2cnjrSGlqxa5pzwzhvTe8oJlcmxY4ibfVDfr+0wJFIZ1xW
 S03xR2tA8dNG7pBuvbHZRwyzmAyHWDgDrWWLp1WtYWGSxp6cBMJFyhX8c9QfyxleDCD9ZCQS+gj
 WtPGYBIE1vEzDHmctdpcmeTjIzOlxXUsgNmiLODahOTVmpRIK3SQTZoPLg+828kmzo0OFiEumH/
 6WpfGC22IpvCvN106NYDix2J6wblWjNSn5x5B2oRVbN7sWIWeuSckMaGYlzeVI7b/0j11WZAYTe
 PZ/orr7CreE2W/0kSlQ==
X-Proofpoint-ORIG-GUID: eeBoXpAp-obYC2e4FRZkWBP6PVb2xAc4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220009

Testing Venus on MSM8996 (DB820c) with fluster revealed several issues
that didn't manifest on other generations of the hardware. The two caps
parsing fixes from v1 have meanwhile landed in linux-next from another
author; what is left fixes frame size enumeration, resolution changes
while the secondary output is in use, a spurious upscale rejection by
the firmware above 1080p, the deferred buffer list outliving
stop_streaming, a runtime PM race that silently resets the SoC, and the
firmware's failure to re-enter split mode within a session. Several of
these also affect Venus 4xx (SDM845).

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Dropped the parse_caps() and parse_raw_formats() size fixes, superseded
  upstream by a51cea23e409 and bd595b745eb7 (Konrad)
- New patch: use struct_size() for the parser property sizes (Konrad)
- Frame size enumeration: reuse the pixel format to codec mapping from
  hfi.c, dropped the frame size numbers from the commit message (Konrad)
- Added fixes for VP9 resolution changes, the 0x1013 upscale error and
  deferred buffers on stop_streaming
- New patches: hold a runtime PM reference in the vdec paths that talk
  to the firmware, and keep a session in split mode once it has entered
  it
- Rebased on next-20261218
- Link to v1: https://patch.msgid.link/20260812-venus-8996-v1-0-6615f82a63b8@oss.qualcomm.com

---
Dmitry Baryshkov (7):
      media: venus: vdec: hold a runtime PM reference while talking to the firmware
      media: venus: drop deferred buffers when streaming stops
      media: venus: vdec: track the OPB size per HFI buffer type
      media: venus: vdec: use the coded resolution for the secondary output
      media: venus: vdec: stay in split mode once a session has entered it
      media: venus: report the frame size of the codec being enumerated
      media: venus: hfi_parser: use struct_size() for the property sizes

 drivers/media/platform/qcom/venus/helpers.c    | 73 ++++++++++++++------------
 drivers/media/platform/qcom/venus/helpers.h    |  2 +
 drivers/media/platform/qcom/venus/hfi.c        |  4 +-
 drivers/media/platform/qcom/venus/hfi.h        |  1 +
 drivers/media/platform/qcom/venus/hfi_parser.c |  5 +-
 drivers/media/platform/qcom/venus/hfi_parser.h | 12 +++--
 drivers/media/platform/qcom/venus/vdec.c       | 64 +++++++++++-----------
 drivers/media/platform/qcom/venus/venc.c       |  7 +--
 8 files changed, 86 insertions(+), 82 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20260812-venus-8996-1eb92496a45d

Best regards,
--  
With best wishes
Dmitry

