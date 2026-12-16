Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427863;
	b=f5CmZ6GRMa3MOAK9PHLa0VrpAOVH46ViJIVQL+dMK+6Xo2F3H6RQex6LCVVkQ9Sf+ni6
	 m7M6vqPhhCSrASRJRQMmeHqdimyQU5YqSy6Rf7PlCEPDPO2IQQcaufiaZ9b+Nj1edt0B6
	 RrNaVBrQalZfTWHc8+KhGKfeWuW1NU0ys3UK5l0VexrZcsWY4FkwON8vDuhxeJGlQLjpj
	 p1eb9u7I7nRam6qaV888m7pk5qv4/zyGCv82yL7A8BY5DaztZJE1cdERm/jWBOZ4MeLW8
	 a/S08iR3sW9b9LPrNYdS+COEHVntK9/DF7JDAB8yBQm1Z9kXClbFKD2ZAVatx/JMZaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427863;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q3C0PlagcQk1BlH2IhruBFEGkJBDPyVoAR0gHKxWBCw=;
	b=OD85mSBd+UEmrAeUDSv+aPD8/mpWi4eiRjDtPJZ5g9uSZFCmx6nHhmH/Yp9RUZ5Pnrtk
	 XExcR5RJ9iW98F9jx74it4tkOhkmvXyfrvnvbz6Fs40+TUphGpmWCxZml/jhTXfpTio9P
	 QInWmVycFDqzNAa6R6Rbj9IXvLuoRvetVZY01JZHnyEG4OjLDMj/DWZaeLdPjcKEsQXrw
	 EgG4ISIyx+d8mqpFQNkpApefK7dgrZy/ynLvbu1J8bqCkyfVZGgybZZbEbRQjms1jA8Sy
	 W1zc81+U7/JB215TgdnchfpsGYra9T25lkuWCsaer+xtyCdBnETpqsMejHPKMkF9rzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejuEhSip;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTLPVbRN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7295C606A32E
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7295C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejuEhSip;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTLPVbRN
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGCvD6f3114247
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Q3C0PlagcQk1BlH2IhruBF
	EGkJBDPyVoAR0gHKxWBCw=; b=ejuEhSipnjemZmqW0FLThgHi1zuLz182BegP+w
	3YdAcfq2dcbtAfiBskRVReM1CzSL/ki9tQTM0+1j8Afy+w0WIqXrx96TRvaRgssD
	HYUHJxYud3+6lUMHiMJ+V3955amGynk9MkkC7IdNigZRSKkJ6IFyQpXDBYmHYRom
	LHpijauvmDAVzZPePR1DcaATFRbHC46pxgbgiyyflceV94DgH0RdUnqwQMTlQGCR
	zLkExrGjeRxn/3h/zeHEWYqM6sA0mbFyKYQvbbZnkpK1myy1Jua4rnaixDHGZIJt
	3iO83Zbz4q5uhMzBKJfCZo6pvfWCzZd/dwhBtzZG4L+Xd3NA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46h37c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:31:00 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so1884922a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:31:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427859; x=1798032659; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Q3C0PlagcQk1BlH2IhruBFEGkJBDPyVoAR0gHKxWBCw=;
        b=TTLPVbRNwEttWoyTiVx5DJ2M/IlTKqChn+l1nj85w69PKroBiSMKGFI+SeubeMAOWh
         Q72PJHImf1P0MeTGTXuEal+HjttVV98YmmShMPo4qRb6QrtRLAhddxtyVITxB/cCT69L
         /JbGevubJHxCeNcW9L5Yz/tGtsLBU0v+2eOzj/BJrVNwyZseh5oDZIbW9M7KLRycOwNC
         dzdQDWgS870E2B8ey6oDGRL5QySF/vRfKLJL8y4riA6NHD0kcAgdRyyfFdC6719Vlu1A
         4cloHJ83cDB23juWQcldEp6CCsJIDNFZkXMROgMaDev9+Vrq8/OxF4L6Wh8MYdBj8kIC
         6jiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427859; x=1798032659;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Q3C0PlagcQk1BlH2IhruBFEGkJBDPyVoAR0gHKxWBCw=;
        b=JsMaVdWQPOxF038rWEDI0rzT0Yj05VyY8LAOS1fRlAv/euQa7v53twW4YTEGtzlfLb
         64Ttuz3eGMmYSJr+cpgyJrpDTqAlp968G0ZzyBPsikymG0qJvzKKTpvvl2hzXYtgbki4
         5RwplZQWu1pB6wZRMk+M4hjKNHBUfwOpnlrGuyNCgCzwVklmtJAYMn19fkCx+FKn43B8
         +zaDMsrMGcHcq/q+mSz9TIicE+Fk99OuR6GKwguZK29Ytcskvcmca54EYQS2Op2k39zN
         rkudJrq/hiuQ5k2B9aC1Pp4L96d6eTBPj+o40ZBPZuKHV+Av+mJkX9kTzvDlhe4SfpFm
         wSAQ==
X-Gm-Message-State: AB4q+uHR8AzBSpqB4U2FopTxMelbmfTkF4CaUA+RjX9BsLX3Lq/qSq3r
	InngJa92bDOyp/MHb/zuX+MzbgqBYS/NGtaxsvv8eFYnl5KqCZ65QfzT+9pmGqXmAYtQuBmwp5+
	6e3dAYqjO2UiUTD2Kp6sr9GH1OGwt/oiTZ4sWu6vrwWtuNes1RUU2m67RWs+nL9oWjMC3n3iWcv
	5d
X-Gm-Gg: AZFdTZfJS977FUNVrBQ+LHE+ykMDhHBOwy+qlZoBbM7CAo7w0XFhJuvc6anRmNfj45X
	iBK/RIEwMGxus+sSCQDT7++xJrH3cV+NWe35gR1pzv0Lvd3RN1Pfa+SLsf7rE6Y0tnzxF6dnLI3
	N56FBf32MFuBQVM/3jOof7ymN6ekqlAHrft5SeYFXluNV9rX3Mv5gbjhhK8ZqBhs4PiYiPyKO+0
	LOBnd8zScx9AD9EKJ3sG+J0jmlUtkDjw71p0ORbgosr3twqqPHBle0oc2/XMp/JosOo5j/CMpqP
	3JYA1bVpW3b/e4UkDY2Twddka/ovfl/i/2YTJFwIDT/ARkVNtLEBtKawGKNX1u9dZa2NcmuHltf
	F19RIYrYt+L4olejBdHHR+PDbfR+KUUrzq3aCCc7Ax0gsJ21YLgqW5sxwVfSXmu0BzFCTL28b3+
	F4gH4jBLnO09j94g3K614=
X-Received: by 2002:a17:90b:3841:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b94ca22df1mr1774389a91.67.1797427859091;
        Wed, 16 Dec 2026 05:30:59 -0800 (PST)
X-Received: by 2002:a17:90b:3841:b0:3b4:916d:a141 with SMTP id 98e67ed59e1d1-3b94ca22df1mr1774335a91.67.1797427858419;
        Wed, 16 Dec 2026 05:30:58 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970567fsm5126638b3a.12.2026.12.16.05.30.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:30:58 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Subject: [PATCH v7 0/3] Add Qualcomm SPEL powercap driver
Date: Wed, 16 Dec 2026 19:00:43 +0530
Message-Id: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAISSImsC/4XS32rDIBQG8FcpXi/Ff0eTXe09xghGT1ahaRJNZ
 KPk3WezsfZiyW6ETzg/5fBdScTgMZLnw5UETD76/pKDfjoQezKXdyy8y5lwyhXjVBWj7bs6Dni
 uXfAJQz0PcQpousKAlsw2KIWxJM8PAVv/sdqvbzmffJz68Lk+ldjtdlUpsGpHTayghQYByrFGt
 5V86WM8jrM555HumA9ywxO/g4rTPZBn0AhEVQptWdlugOIOasr3QJFBKaQD2lILDd0A5S/4zyK
 TzCBTpaq0Fgor2ADhAWRsD4QMUs6ldRI0wNYP1SMIe6DKYGMqp0rJG8ftH+DyXYGA45xbNf30Y
 Fm+AOKYpIdzAgAA
X-Change-ID: 20261206-qcom_spel_driver_upstream-a5741cbe43ac
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797427853; l=6430;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=DademmpjRvC8Xm+wshOwySX/syJM29kd9yEGbb/hJps=;
 b=+FsfF9ovvn1bxIV+UVtigKQlaIzWJwZFflaOASD26wxhw73jZXaGB++nR6TekeR+u4TZu0hRV
 yP86iR6XdkdB51dLaLl1YhtYlUbfPe85TbsVUfnbbEnGIASKQPZsMuE
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b229294 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CNPjIqumcPf3v6C_RMAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: 1UnPvqLZYhDWpsyc1EFHSuQmgOi7gh2t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX44nzxlU/gzSt
 xV7OZ7p3HIBXaFvNTj+xRJcTSuERQYkmMH0yC9m4vXSFO+TlG6T0Tw6V3LxfHQUxkoF+dBDAdBu
 VreHvss5MGAh9NidmzIYEwOcXlVm9QU=
X-Proofpoint-ORIG-GUID: 1UnPvqLZYhDWpsyc1EFHSuQmgOi7gh2t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX2aL61fPP7yJx
 U5tWBfykasekJGpKqe8sXrEonH/d0ev0tXDryZwqWR3pN7j4f3su9PaNju363eqkMfofZUm2wNR
 dVrpecCSC9deCPOcJDz7CfDa3pH0iGqPME/0Q8MgepnSZqz50mwCCtPr/YK7fw5UvpgtBuKamBr
 BJiuz5aCLae/q9stZqBLD59c1glIChgfL83ZiFWbbiYk11xtGCHe7cYAEhZMXx2ER3lneKfvCdb
 W3pcRM2OrjnqrHQTBakK02P/h22mRPKpmOCXXkxT8EyrGmFPw3hyTmKTDJo1kU2jPnOtfguhl53
 lB0MiBZ2f2eOwYVUirM7Nc8++/KYlCmdWsUVmBm/rwmr/KiEMzkdmbzN+tJlQeEosoYhoFSsdrN
 1oXHcGBQCvQRQufAwcXn2QyW23R+PRiPI6d6ViMg+mEqCKtR1VIa9QFtXom/foq9JeZSKOjmC2i
 HixmpeYPkuT5yuAvgCA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160053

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
Changes in v7:
- Drop the Tested-by tags from the DT bindings documentation patch.(Krzysztof)
- Link to v6: https://lore.kernel.org/r/20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com

Changes in v6:
- Dropped the platform-specific zones (wlan, mdm, dgpu, dram) from glymur powercap hierarchy,
  keeping only the accurately-named sys/soc zones for now.(Daniel/Troels)
- Link to v5: https://lore.kernel.org/r/20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com

Changes in v5:
- dt-bindings: Added Reviewed-by from Krzysztof Kozlowski.
- Removed unconditionally seeding POWER_LIMIT1 for all domains.(Sashiko)
- Clamp a non-zero power limit or time window that rounds down to 0 to the
  minimum representable value. (Sashiko)
- Check POWER_LIMIT_ENABLE before extracting the limit field, so a disabled PL
  reads back as 0 instead of a stale previous value. (Sashiko)
- Simplify energy counter handling: drop the hibernation snapshot/
  restore and the software wrap accumulator for the energy counter. (Sashiko)
- Scope the Kconfig "independent power limits" claim to the SYS/SoC
  domains, matching the dt-bindings fix. (Sashiko)
- Expanded the commit message to describe the driver's architecture. (Daniel)
- Replace get_pl_ops_offset() with spel_find_constraint().
- Thread the power zone hierarchy template through OF match data
  instead of hardcoding Glymur's template.
- Removed single-use functions for freeze/restore.(Konrad)
- Fixed a u32 truncation issue in spel_write_pl_data().(Sashiko)
- Link to v4: https://lore.kernel.org/r/20261206-qcom_spel_driver_upstream-v4-0-168697736e95@oss.qualcomm.com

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
      arm64: dts: qcom: glymur: Add SPEL node

 .../bindings/soc/qcom/qcom,glymur-spel.yaml        |  64 ++
 MAINTAINERS                                        |  13 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |  10 +
 drivers/powercap/Kconfig                           |   3 +
 drivers/powercap/Makefile                          |   1 +
 drivers/powercap/qcom/Kconfig                      |  14 +
 drivers/powercap/qcom/Makefile                     |   2 +
 drivers/powercap/qcom/spel.c                       | 879 +++++++++++++++++++++
 8 files changed, 986 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-qcom_spel_driver_upstream-a5741cbe43ac

Best regards,
-- 
Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

