Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998739;
	b=bFQ4bPvL7fFO9Vkdz0FzxDLn5YVRvhw9LXiyclbUUtCkGcCylDCp/ZQ+oNdSN59TcVyq
	 tB4hKUmKbuqRo3lNA+d7Oyi9CQfUlKTKGnqJxx//KMi5SO2IFgGwQdhbKNucb5cx2/WqD
	 kK+416jkScvQua4qtLUStc7cz0cJxFqeWDQkmC6SfI7aisOPuN2nPno6yLrcYWLdXpv5y
	 DUP7+VttinHuH/IsEOZ2rW6P0cIv+JZUPxGipFEzwQPZjxKdlzZsnxidXefCJ90iAjIKU
	 JEJYMkUmAblSDDoZqq18egwzVcZ/0ZKr0T9b8CLer2dmO2/VwGT3evDddNJPa5ygBqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AEfTT+L9AbZ8O67vM2UPNj7NM/VIodnAh9xOjZC6iy4=;
	b=1uTHGPMnlw2siOzJFpZX9VOq+KC6UxHjzjpWkBKbm2brZj4TiyQW2Xsh5T51MD2BlPA7
	 uBwrHldyiKxsctbFhZVYvP1JTYJVfScXFYN3m4q4fsLYxdT8mi/q/5O0rlb50wnQrqTuz
	 vTvHg/arZ6UNDgjhasmrL8IrbFcro7TeHtgBlougG7XIONIssdS/9uQD9c3Afurj72D86
	 CPGAhIPuIek/kCqsfFhwRTPpK8e+OxcdBJ7SXzKksmHvLqmBEcU7+o7SUPIfwy/yt5RtL
	 2zJSbP/O30+DlHpeZF7Po4vvlyyar05PIDmWihKyswxT2eC2JuNFoT7bhf8819VqJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZePlnkS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TA9u1SdX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E904C606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E904C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZePlnkS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TA9u1SdX
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSHI2956589
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:18:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=AEfTT+L9AbZ8O67vM2UPNj
	7NM/VIodnAh9xOjZC6iy4=; b=YZePlnkS4IhlRuVGl0Si/+k+U/jlx1ju8GmSXE
	BwfoZHEwFODDV317hyZfaFyqcUlA7et0ar9WHIfwT2rA87+fuLckmw089pn+s+yA
	9+X93I/+YtZgK9JKmGNh5SnlCLDbrYAu1eDZDodTcAWckkEw0Fx97WmHZGfwDq2u
	/bFXu0JZCDmYeaAsyVlQj2OcLEazSTjK3ex4bMAnHtbCo5V5xbnxdrhyx2I4tXmt
	tlVmNTL+VXTJRwmF2ZpEjAMWkXy9y7VlYEugXHGxgv/GOEWJqVFOaSbp55Wq6ko2
	vcPSNi8oSs6JhtaFQIk44riHwBT0+Un1S3y7J31fb1q4SzTQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw39hx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:18:56 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so595621a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:18:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998736; x=1797603536; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AEfTT+L9AbZ8O67vM2UPNj7NM/VIodnAh9xOjZC6iy4=;
        b=TA9u1SdXSOshqjshYWbgLGOWntt9S9vjeIV4/KJ8pRzzW7yz5nrOihIVyaiUGnb/Vw
         lgAUnV7+60QEmoiV+vnvYiq3gj5jv7ZXfbT4ZU6wEcSQVjC7FnI//+A9ru2d/KwaFoNW
         vVyb0h+SsiFaGZ1REbf7lH1Db7JqBQYzMCsAlg2h8ABQrRL6rl8DqLLjoH0o5uKyrNgo
         xujQ3ygzpfnummm1KV7l94zFN3HjmZ1FIQg8IwqjMTTsSJU6b2IZOWuHakMWTnXSIQ4Z
         2/yeCkiRkpMSWi1+VdJUjpbZ/02ae6KwwVCvtsrJj4OTYma3Q8kMIwu4E2U1oIp0DfFP
         DHNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998736; x=1797603536;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AEfTT+L9AbZ8O67vM2UPNj7NM/VIodnAh9xOjZC6iy4=;
        b=kxLFb6oTIZulkIJvRMh4EtnBhdmgskCxYjE22Mfy90mOc302yovcEZ01QKtP4luhfH
         Fe7WXvM7rAFbmKfwaZCFKgIr2Zn4Ut8dTudt8lF1PVGllmucCi2zaetKJQn7TTaw4QnH
         7QNv6ChzcnwhizXmQZ8/ubR1tIo/pFTy7VRfIHwWgOPYOovoWAqXS3v/XlGec+FZEwSH
         lI4QLnVTXRrke3YHWeF3rvCr76Ov0vfl/lMM0YuKTAcN9CqbuilcdPwGRJv/Vh50r+l2
         OHMM8ub4gnokh2lgaKe/Q1FuboQUPm65CcJaJsGYgBwalUKABLNIfTjCEmGTmLaYavfO
         0zzQ==
X-Gm-Message-State: AB4q+uFrgWryxQRWfrvwnyKWROEMKiJoaOgX8F3MoZFc7md0IbYox+z2
	ATm5icNVhBjt+Ta1PZtSw3ZJk66CL38V7RXrxZwAiPGGVKd0Uy7w6fBZpbG1nhtp4usTc6N8KhD
	cbtn3Z2pefwTp99O1WRQwd61KG6sxYdAnCuy70WDKWSWVM+lIMR3iazE1NQAcyUEB4H5X
X-Gm-Gg: AZFdTZesGWgRJG6jOd9ZAQu3DFgbYCCXkUCn43P+rloghtx4nCE/vTN/Hq162DR1Rie
	Li49jYhH9AMR3OPcSLe/kY0U9+0oEOaU2XBhVz/BwCVqoWQlp6piy5Bo5z63KEHZmRLSMszWeEm
	VF0fPCgDjVmUp3jfWOtnTdQ/udr3Sd5kk4dnzV0mBzrWqo7e68fFLrBVOlUxMMsuXW3m8PFkraE
	xNUrcBNJkRaf06QInLdFhdGUrQD6NK69ZD2X27sPLoYi8QA7KVgzipxftNHTumJZ3AK2Z50YiTC
	efk972Si7i79NhcyWn4o8tSkdEZkrXWivOEAn7BeYzMaRi5Zhr4EMlNuC0xjiX7N5G+iRNW8xB6
	0ih+OUKhxYIk7fMRJ8ixgeZdfRPzSkYUMpxUg6Kp3G+4Lb3/wY0TiBUI81rcmI8oh2sdGuxDlkP
	8f5rgtlDrS
X-Received: by 2002:a17:90b:5608:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b8ba6d34fdmr2119603a91.8.1796998735606;
        Fri, 11 Dec 2026 06:18:55 -0800 (PST)
X-Received: by 2002:a17:90b:5608:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b8ba6d34fdmr2119581a91.8.1796998734935;
        Fri, 11 Dec 2026 06:18:54 -0800 (PST)
Received: from hu-manafm-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e24sm1897141b3a.10.2026.12.11.06.18.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:18:54 -0800 (PST)
From: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Subject: [PATCH v5 0/3] Add Qualcomm SPEL powercap driver
Date: Fri, 11 Dec 2026 19:48:46 +0530
Message-Id: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEYGHGsC/4XRTWrDMBAF4KsEraOgf9ld9R6lGFkeN4I4tiVbt
 ATfPROnNJvG2QieYL6BNxeSIAZI5G13IRFySKE/Y9D7HfFHd/4CGhrMRDBhuGCGjr7vqjTAqWp
 iyBCreUhTBNdRp63ivgYlnSc4P0Row/dqf3xiPoY09fFnXZX57XdVmeblhpo5ZdRqqU3Da9uW6
 r1P6TDO7oQj3QEfcsOzeIBGsC1QIOgkgCmk9bxon4DyAVomtkCJoJKq0axlXtfsCaj+wBdFZoU
 gN4UprZUGSv0PuNwLjjDOeLPpt+VluQKKaoVI0QEAAA==
X-Change-ID: 20261206-qcom_spel_driver_upstream-a5741cbe43ac
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998730; l=5923;
 i=manaf.pallikunhi@oss.qualcomm.com; s=20260206; h=from:subject:message-id;
 bh=SN/ZBYqA1euB9d4z4cOAO6YjSKey+YmAe8VOHERuzEg=;
 b=C+Lzeq51qapHVVPha2P+o/b3QGyw7VWsr+CHUVDPGH8zbDTjZ6PIml95LBpyGdkCj9rTY23v4
 /bLkwYNH2J5DILYJDs/tthxlvzTi3ZV9Y/10f8L2R1ZnwKVMB1QBq3Y
X-Developer-Key: i=manaf.pallikunhi@oss.qualcomm.com; a=ed25519;
 pk=oZ3x9jh+FDyPwxHmCbyzEMQHMzKqrH6hUbbL7dEBe2g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX6VQZZrYg51YV
 Uu+madpfHJUn3jMx3C8GD3r78HJc0RDatk9blimyHnKbV5xGUoHMCotKod57aPFX5Bd8MPLMWyh
 G/gJjkGC0P/JJpQoyyxmEv4Gi4QLdtVN0wUjbMSzlNCSWlYz3zRW6wgn6k4yTW+shkkRepAM6ls
 GHimONQxUbnQl7hMKMk+Jk3b83J/GzlSjZxkCf7sQsVSOf3GeoQeD+3wpuKxsz4Z6VpOdPdrBSH
 MqG5teIKOcRE2d7w2AanvVaxq32XNsR6DYp7cDAyCrZ+hKF2NBNZVmTGuhuqOnhbzOulaB7J2Cy
 4Kzwj+EE2U9Cvh6pf0Uq24Qq4O2TDn3beJyQVtISDib+5p+jyGQpq/s2mE3tK7GdfHPAV9BOiig
 wrFx4wUW/kSEDdg6h8SjqiB+o92Ua4w/bJrvSaZw1T2t1LG5hbvO1puDcHa7KxZt0o3ttsmqwob
 NTlFLPW3YaF9xOzzLPw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c0650 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=_yJMo7Nwfqcq65rVBWsA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: JZlj60lnJFRPmRkEnfNnEI9m-ZeZbn4S
X-Proofpoint-GUID: JZlj60lnJFRPmRkEnfNnEI9m-ZeZbn4S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX5/YRrscgRDf6
 8YEkmmBgUCCmBFoHWKEu5rhRXpM/yt/sWxpDhdqUirE5tns362YcUfuo8IzY6QhMOt5FZpHGDay
 3XDhHU4V1i4dTOOL8nlw9MOJTc+9a2Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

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
 drivers/powercap/qcom/spel.c                       | 903 +++++++++++++++++++++
 8 files changed, 1010 insertions(+)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261206-qcom_spel_driver_upstream-a5741cbe43ac

Best regards,
-- 
Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

