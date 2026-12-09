Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836444;
	b=f2/FizuHecheQsXhHq+NVV1/Jm46gaQSOctnOAc3j+KskJNDk27sgtsZz8XjOudjMOgh
	 JYGgtHiPMwIKLYGPm990Qb+AycQeCiNROpLGYIyK62jzxoek1STrwxZ58illAqhSF3dQ/
	 KCJL05ojgM38nklLxIkqF/XChutv5jO26N6OlDEX7QNnJuKAsM7JVb0U3TmS+hcyWgS5G
	 ilo+MwaaVBvjjTQazL1xJo03HomtSdCq7yyY+IxxGKp4fFQx/SOalIBSZVA/7rrnpqrLI
	 vW5vNyekNo35YSGlleMhgb+3KdR8W/1e62RSGdq7BpZ30iqUNkiN7SQe0RxR7zQCQng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836444;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cIzamjdNj/Nisb7OG8wwYBTGEsvfNylJENcVYGPGExw=;
	b=sf3ZfgagmL0plRnPIShWXzKvkTxRRBAHGMyr1vBCBNC4sZVXgnhi6od2fFD0jrZDullY
	 6AnZDwdxBef2kyzqEKjuqbx9lNdmX6eEQ0FV/RKI6wWDzADH5ARbc+C/1pi7560THNd9J
	 BOXB/upvLw8JBFt24i23Ic27pN0sYv3DJs23tbW87/f3jiZxHnA4gy2agCCGu6XcBdRCw
	 GjP1q/+i91nJf6w0DaW/K5pwvluQKV0wK1JN6qQj3L2oY6Yw+byf5XLU/I17vsl8ri4Rd
	 zg3GHtjJWy83rWyRDj0MiQK7Bj4Ex7W7et/CBqIyk/sAcRa7yp4iZD6M4ksOGbdMO0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxVQULHo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqWjBYta;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF31606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 17:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF31606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxVQULHo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iqWjBYta
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9H5qjW2749071
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 17:14:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cIzamjdNj/Nisb7OG8wwYB
	TGEsvfNylJENcVYGPGExw=; b=LxVQULHoUdhsrfRhP4cd5XE1q/MoF/3fj5X63o
	JmetgUN9zl/kHZsIe/QOcSQa8fzC4wTU/Ht45vBo0ZkGk8BWnFWAHObnhhvXcZQ3
	vu1GBL88vsoNwpffaj60Go7qDBn3q2AWofV3WqyxvR5QCp6IHWif1zA2RFyw3S3X
	2u58jOb6cRqR/BWG5Q0+2s6HjKdGco2ulfG/X/aGs11jvKJVh3WIlbkM/WViIho2
	qA2ykQr0QCzkCy7deobMuP51BFCWCiBPVgyMvz1Dv0CfJkA7urvd9x5Gx4VQasO3
	rP9tfcK1qHivFqwSsie84EIsyJGbv7HuednKorIMVOEmB4jA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b814j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 17:14:03 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso1480117b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:14:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796836442; x=1797441242; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cIzamjdNj/Nisb7OG8wwYBTGEsvfNylJENcVYGPGExw=;
        b=iqWjBYtaAxOR8domaTvDL05GveRi4w6ZY+Qg4e2zN/MAGfiXL77bm1h33/hC+fRSrA
         laSEy9Hl1T93r4rYr9Pz1RS1B5TR126MbCKPqZ6Ua+szxyTamtSF5HHnStVjFKv7f+jB
         2ElLC5NLueh5ZGppRRKTNNMPewSKJExZTVyjJnC3dgqPoR36aarrHwr+LawUJDKoa7Eg
         ogaiwN6zUfuesXW0h+cJ/j9ul5XElIJS24W65SOS7D7LT0JqZdcnIaMYnaBQ0ORrsFBq
         gfjdGF7XcXjoxHkowXktvSDuGQNXdMRRzIDwEppu11TH8EBaLVHz1pg/gG31IHzZl5O9
         k4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836442; x=1797441242;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cIzamjdNj/Nisb7OG8wwYBTGEsvfNylJENcVYGPGExw=;
        b=1RlE8XKtKb/1U0tJ3pcRoeQon6n5SEh/bOwhRk9i0ZQR+xqJP2d4QFCV16esb/cETt
         19n0SYxJai1Y9hEOZdNQqu+gpiaNrL4Gy3EpO+wF+20R5JYFtjXqAu1fpVPjRCzOHvqD
         Gk9zp/ECL6rA/NUWiqxo8zh/xF3gbJWdUU8ZxQXD/Brn6N/aMbPoL2/VBTmJM7Uk+9i9
         SE3lUllO0uCqf21GQuOCmeLLT/0QIhz7JkdbjiT2qhafmvynbXRyH0k44COJcvcSI5if
         l2CCS9wWo72LVoZ7QlgCDprx1phdHJ8LFCmEgPlG71D7VfbWadl6bHDZXDlVir2VBuea
         2WXQ==
X-Gm-Message-State: APuU4Z/RRZrlh45+GmRnHvMqOs6nN5vHGDkXG5jXfgQfZSYl1ZXxz1B3
	hKex5oT20DHbJX/JB2bMsm/kAaurqVL2EMMsrrnj5E4KeyKXeFDJMe+KECBl43fmxZAOEjvl/BS
	TznUWZUNOfcesBHBZZqWPJUmh1Z8hX2agWjad7mJs34X+ELFoznitKVzBSzBlnP3MEf11upxzkK
	O3
X-Gm-Gg: AZFdTZcsVib9ppRaDZ+/LZM9HcE1LcBY0+v1A+EIU06G57EBUrAxMJTEQpYjOMsk+Np
	GrusWEg8yRi/nmAYHV4VrBiaZ32FJZE9hTaJaezLp7R0OOTxubCy2L50YCu8AS9SXOBKpIJXk2p
	bbD/FBub5rG3cOVOfe92yb1Tg6X30zE+4Az9LgEKGv/LoUBb9nky8aRcZYPO1Up4Vhq4Fwx3W1R
	N2bkdv51QXWgyUUb202HJBNIWxG1FhSDBkSAs8sbINhq/6vruhDMIUNmWX0UDDTkYLCPXc1vDRb
	vy5uQmnZBGq4gFZs5n9TNlcAdD+l9ISIfjAcSsP99tFNM1evtdbhVx0Fm/Jp7HAYqHFjmxydUWC
	44Jv2aGT6GnmYEwWSsOqcoxJ0tZfsrcPSjvNcq5X9y+gHtfd4rRkfTYGc7iRJgjmA7+2n3IWFUB
	QLBxsecFoi
X-Received: by 2002:a05:6a00:22d5:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8e4fcd7a466mr4164416b3a.55.1796836442340;
        Wed, 09 Dec 2026 09:14:02 -0800 (PST)
X-Received: by 2002:a05:6a00:22d5:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8e4fcd7a466mr4164389b3a.55.1796836441736;
        Wed, 09 Dec 2026 09:14:01 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e5fa5f1ee6sm835896b3a.24.2026.12.09.09.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:14:01 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Subject: [PATCH v6 0/2] Add Qualcomm I2C target controller driver
Date: Wed, 09 Dec 2026 22:43:45 +0530
Message-Id: <20261209-i2c-qcom-slave-v6-0-95a3a3b5d8bd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAEmMGWsC/3XNTWrDMBAF4KsEraswM/p1Vr1H6UKWR41KEjdWY
 lqC7145habgejPw4M33bqLwkLmI3eYmBh5zyf2pBvu0EXEfTm8sc1ezICALlrzMFOU59kdZDmF
 kGZWnlDR726CoTx8Dp/x5B19ef3K5tu8cL7MyN/a5XPrh67444txbxUeUIH0LwUTA1CT73JeyP
 V/DoXaO23rEvDHSQ/FAC4WqQs4ahehTcGZFUX8UVAtFVQU75TQxhU67FUU/lIZgoeiqJMcIBEm
 1rV5RzK+CAGahmKpYMjpGF8F36h9lmqZvB/+/wd0BAAA=
X-Change-ID: 20260628-i2c-qcom-slave-c382ff4e8691
To: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796836437; l=5794;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=5umfDXtxV4gxRfMt3q3Q/fDiL8tuPy7MmiwBVhQeSR8=;
 b=lzmPoEfNOsFJvxgmqdcEn3hpYS2jPynQnbbh2YReoSMok7TBMBV7vWSCEgngEUCTao3VR0jIZ
 CH7CXkp78QgB154RAkv3wCqY4W/lGUf1t4mn6U8bTSU1VvjFk8p+lGZ
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfX21EmybEibHQm
 erFVFr6stwcpTwVAU/Rl30feQeUHr2kFGKPahlWyhxBv9PSTpvPhuRf9PVne9bQJh0JMVTHRYYL
 PeIsC96F3Yr07f/K8qskt6wckjA6xIY=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b198c5b cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=oWxMlBoAAk1XZI7vwbsA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: SJc5i1sIb33UgM71XMZpkprz8eVE2trs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfXxS477mfIT1MT
 muP7wo3g8P+nQ/rNnvQNAnxo56zcM5baA6p4lKHB2DDYlyhIKzW5ugwBxc2y216jPHBR4QBdQDx
 gX9EF8P4mH2ZIeOhnRzZ+EwKYT1OAViK9As9fAhWQEy2nlEatjhBzNbDZN8FPdAI2CS9OzInI7L
 JqTz1aabWMIHbHRODjBBJc1gJLGxFa7XNh4LF/EH1Wc7pHx58IHQcT3fYYCwWznGGrkHLsZ+BjC
 SREYrERzJIHSUHfXYAB5K3QnpoiKTMFaKBwQ/oIqNQtqqDGLNq99utdZtXswQytRPlWFjfc3qP3
 YiixjzkDPoufrNuEr1EsGlyRSFpgAixKGATjpYKf7anzcKqbZDZCzy8ja9p+N/7E8RFyNM41SdY
 4qY+vmnWoleKAyGQtt976G+QQcOXmWbUkF3CnmjhGgPyHx7iGj63W/STksWBacWVKdchXgIqeIl
 phtejImM7E4noslIQJg==
X-Proofpoint-ORIG-GUID: SJc5i1sIb33UgM71XMZpkprz8eVE2trs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090064

QDU1000 and related Qualcomm SoCs include a dedicated I2C target
controller that operates exclusively in target mode and is not supported
by the existing Qualcomm I2C master controller drivers (GENI, QUP).

This series adds DT binding and driver support for this IP. The driver
uses the standard Linux I2C slave framework (reg_target/unreg_target,
i2c_slave_event) so any slave backend (e.g. slave-24c02) can be
attached via i2c_slave_register().

The series is structured as follows:

  Patch 1: DT binding document
  Patch 2: Driver implementation including Kconfig, Makefile and
           MAINTAINERS entries

The driver has been tested on QDU1000 hardware.

Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
Changes in v6:
- Addressed suggestions from Sashiko.
- Latch WRITE_NACK after a rejected received byte, preserving NACK
  behavior until STOP.
- Quiesce the controller during target unregister and reinitialize IRQ
  and FIFO state during target registration.
- Drain pending write RX data before resetting state on a repeated start,
  preventing old bytes from being treated as a new transaction.
- Link to v5: https://patch.msgid.link/20261005-i2c-qcom-slave-v5-0-6254cc7c08d3@oss.qualcomm.com

Changes in v5:
- Handle errors returned from I2C_SLAVE_WRITE_REQUESTED and NACK
  subsequent write data until the transaction ends.
- Use target/adapter terminology for driver-internal structures, members,
  callbacks, and comments while retaining the existing I2C_SLAVE_* API names.
- Initialize the I2C adapter owner with THIS_MODULE.
- Express the interconnect bandwidth vote using the ICC kilobytes-per-second
  units through Bps_to_icc().
- Make clock enable and disable ordering consistent across probe, remove,
  suspend, and resume.
- Keep the interrupt disabled when resume fails before the clocks and
  controller state are fully restored.
- Mark system sleep callbacks as __maybe_unused for configurations without
  CONFIG_PM_SLEEP.
- Reject 10-bit target addresses before programming the controller.
- Update short-write handling to use the common write-request event path
  before delivering the STOP event.
- Link to v4: https://patch.msgid.link/20260920-i2c-qcom-slave-v4-0-f7e1020f3bb4@oss.qualcomm.com

Changes in v4:
- Replaced usleep_range() with udelay(20) in the reset path, since
  reset is invoked from the hardirq error handler.
- Avoided releasing clock stretch on RESTART_DETECTED when STRCH_RD is
  co-asserted; TX FIFO is now loaded before ACK_RESUME is written.
- Added cleanup for both clocks on all probe failures after they are
  enabled.
- Explicitly freed the IRQ before clock teardown in remove(), preventing
  IRQ-handler register accesses after clocks are disabled.
- Replaced noirq PM callbacks with regular system suspend/resume callbacks
  and quiesced the IRQ while clocks are disabled.
- Link to v3: https://patch.msgid.link/20260813-i2c-qcom-slave-v3-0-1d3742e2ad47@oss.qualcomm.com

Changes in v3:
- Rename file to match compatible (qcom,qdu1000-i2c-target.yaml)
- Remove interconnect-names property
- Remove allOf reference to i2c-controller.yaml
- Remove #address-cells and #size-cells from example
- Add minItems: 1 to pinctrl-names
- Move I2C_S_CORE_EN out of hw_init; enable core only in reg_slave
  and hw_reset
- Add usleep_range(10, 20) after SW_RESET before reconfiguring hardware
- Fix RESTART_DETECTED dispatch order; handle before STRCH_RD and
  Rx data phases
- Use test_and_set_bit in write_requested and handle_strch_rd
- Loop drain_rx_fifo until FIFO is empty to close post-STOP data race
- Disable core before clearing slave pointer in unreg_slave
- Clear target->status on resume
- Switch from devm_clk_get_enabled to devm_clk_get with manual
  clk_prepare_enable
- Remove unbalanced disable_irq from remove
- Update struct kdoc to note I2C_LOCK_ROOT_ADAPTER serialises
  reg/unreg_target
- Link to v2: https://patch.msgid.link/20260802-i2c-qcom-slave-v2-0-27653118fa75@oss.qualcomm.com

Changes in v2:
- Rename driver and binding from "slave" to "target" terminology
- Use SoC-specific compatible string (qcom,qdu1000-i2c-target) instead of
  generic qcom,i2c-slave; add allOf/$ref to i2c-controller.yaml
- Replace SMBus layer (smbus_xfer, I2C_FUNC_SMBUS_*) with native Linux I2C
  slave framework (reg_target/unreg_target, I2C_SLAVE_* events)
- Remove qcom,slave-addr DT property; slave address taken from the
  registered i2c_client at reg_target() time
- Remove staging buffers and spinlock; bytes delivered directly to backend
  via i2c_slave_event() per STRCH_RD/RX/STOP event
- Use SET_NOIRQ_SYSTEM_SLEEP_PM_OPS; PM core quiesces IRQs at noirq stage,
  removing need for manual disable_irq/enable_irq in suspend
- Simplify clock-names (xo/ahb) and interconnect-names (i2c)
- Replace icc_enable/icc_disable with icc_set_bw() vote/unvote
- Merge MAINTAINERS entry into the dt-bindings patch
- Link to v1: https://patch.msgid.link/20260628-i2c-qcom-slave-v1-0-8b0a5c01f9f6@oss.qualcomm.com

---
Viken Dadhaniya (2):
      dt-bindings: i2c: Add Qualcomm I2C target controller
      i2c: qcom-target: Add driver for Qualcomm I2C target controller

 .../bindings/i2c/qcom,qdu1000-i2c-target.yaml      |  75 +++
 MAINTAINERS                                        |   9 +
 drivers/i2c/busses/Kconfig                         |  15 +
 drivers/i2c/busses/Makefile                        |   1 +
 drivers/i2c/busses/i2c-qcom-target.c               | 678 +++++++++++++++++++++
 5 files changed, 778 insertions(+)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20260628-i2c-qcom-slave-c382ff4e8691

Best regards,
--  
Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

