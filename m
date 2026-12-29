Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528074;
	b=rDr6MHPGFcFI49CCrKmGfSV/qWlCivUKW2NvK0BlM+vvY0EG88UB/Ydy7ZFxR+Ucpq9Z
	 hUY3qiAP6mKxljUIux8HiuOUyqhx1KFhjqTo9b8PYSCh1YWa0NGeOvijnihJyBpF41dU/
	 jxxnlD6EhFaANyKwCFPb88/X5k/fAXQ/QYlGCQG1/EeAkMb7QvIEIj7sNPkIhww8RSsNT
	 WJN0yu6m6oarLKRzTfgsiXuUlAOR2c+yuKzJXUmOwRoPVX2YCg8ZPej3dnGbDEWxF8EPd
	 A9fRg63suDuyXs4f8xKPebwcJf4PUd3G6OclODYLtdAzWtjW+4/RLRHBDBjEIKssy1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528074;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bb5H9czMF06T+JoMi+nkubNefFkfI2B6oQb+3v/sERw=;
	b=H4zRXlU3k4kVse3MstU+dp7JgXW7ct5IgtO2lyg1C6YeO5G6J/0mBS6ZMxSZrN+QkbCc
	 Mcbl6OPpnOCkLHxOW3Ae92ibqs6tIWZgS06Kie0wp/O+AsAUxDM5X6RI/OZQOshAYeXji
	 Qt/RfJMHl9h+5UWv/vS0JZFFxmckYM8gSZCe/ZihvJoyHJRe5Crnp+hzzQTBIXVR25OLK
	 XFit+rVbndVGdRbfyMGzIdPPIHICBA2jCLmbKvwdSmpM1OK0UEU3Y2ZWeyJw5hL1rW7Om
	 7Edrbhr0yQswwsqX4hE0N8StkJVpvY/rdaaOkYp7CslhjVM8lUHyCI9WKmrQJx5QcjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYcJgVAZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5EyiXoM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74746606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74746606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PYcJgVAZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g5EyiXoM
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3neIg2974334
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:07:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bb5H9czMF06T+JoMi+nkub
	NefFkfI2B6oQb+3v/sERw=; b=PYcJgVAZEwdnbq7QMavVo7+INudHazSzb8Brhq
	DgEE9vprKdKLtd1o3qzksll8Zvu07F04wr9MdgJtg0jzMaLfr9WOqQpcd+AxbI3i
	0dSpjTdJNMVQCkm9pLOPDkYJhjdIhEjpINMydczNuPqasrVwWHpYN9MQrNL0i0zb
	IlZGOaT8lBE6kKIqeD+C+kXZ8u7ryaSw7+GoOpmu+thcl3NNH/yBGbbqPwoPzMxC
	HVbWZG+k9eNFOMhyPzRIal36Dy90wNyIH7qbN3WnufONcI9nlTp5eXsJWUn3skVY
	X4SB4CsdnbFxkwRyG6QrcTq+utfYI2KPnSfsS8fQng0nVU2Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justraedw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:07:52 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso7576546a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 23:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528071; x=1799132871; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bb5H9czMF06T+JoMi+nkubNefFkfI2B6oQb+3v/sERw=;
        b=g5EyiXoMN18sDg2lYfLcu25r8hG79AQWXpZziNT08PyUT3S9pf6RaHML2q0wAFoh+z
         YIVPJpTEQ2wn2vS/6fGQaF43ualXZgG1Jpmvr9zF0wqRU9OFYNOZZjJwgnDJohd3BD64
         +3qYECvHVZwWRDm28QpSDlENxKiQZD+JS2suC1Q8dflUy3l1iWzw6pxhru96FcYEPl+b
         qxl0dZmhqT8iVfnSGy4rn/4AlDyiQ1C6Du7UqaQJGCT7sOwcZgnurPqwHZ2WhnU06PgO
         WyozTOPte5OrC4ABsuUa0EMvruNCM92A6lnk4O/tWE9bLSidFRc0JV7bhqMGBsZstb/Z
         aFCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528071; x=1799132871;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bb5H9czMF06T+JoMi+nkubNefFkfI2B6oQb+3v/sERw=;
        b=EYxas+iYYlVobpCzaWSINiN47Yifuu3dA9kCwK/jdt9xHXBv/SNd7lP+fCnK3qLIb9
         fPsIUKVPWZ9I+j9Z9PBQtUx9dMH+YJe6aQs5GrMXfDPB4ooMEoZcPDPt+pe4rUBuTS+I
         Yugnep5+0ZrF09fk0J57hqr6C7VC+YnvGmTS7YGPdYspqina0P9eqHHUpLhQOAIMquSD
         PZsp98idznuSgp5xI1rXiD9rwR4YxMJwEPQgZt0y3ftqQwLM5ZBxJb5bFgE29+Q25ZP9
         g0/Op9eWnoDo5yInMyxngN6tRWMvUWSU/DaqA1RtjBziv4YJ9ZKitJaUUYlxspKn1fgS
         Ps0Q==
X-Forwarded-Encrypted: i=1; AL+hErEyVPFUpFuwg88G6SnvD0LNubKa7ldcbvl42SAk6BT5SvXWAa6j4Z2sh4WNCCVMmkGw2dj5jV4vWaQBJWvV@vger.kernel.org
X-Gm-Message-State: AB4q+uHa3SiFJqlDDWTAnUaVB/yrnGqSfo6UH2CL+QpDEuRd7WPxLgF+
	zIJ/6QUt5ChVdh9HWhyZf1g4feO651zti0nlJYm0n3MpKW6X2KxiZmy9iD40bgfncO5dSysQ8oN
	mrNBIVLjl0ORgYR3QtRAYw7l8ogvUsNZfRBwhv9g7Aw8tgqzSCJvPAu/1w4rN8Vft9g/5
X-Gm-Gg: AZFdTZdd7V55/W8WyRJwODN+kofM5jQgMgi03+8RYQbv/OdaRFSGJ/UN0XLbAdCXQgy
	vuY1huzshAGT8YyED0jaLe7YHtbBYLZZK3ONROrWZ68w8Q9/ZqPxpolfe+WW8RoiWG3sdgZ7OBe
	nNfq1TvI5w8TtptkHsZmSkwgWvTOtQf1UkK9+yjTmTOnwY45e/42Xppi6pwgOyz5R3EXd53KlwY
	sYfA8Z5TCjGML5nCLo0W0yXZ3hmDoIk/qNUaqJVusdzIcs491lBVNNGVdesYJ5vptqPQMyknvK+
	U4m+NRZzmLL2sMZdo0Rd5BgUrIGuEppp0G3DpU32wVWQFB8WlLX3o4GDq0+lcZugA4M7mnsq+6M
	SuzulqulG4LPkwz2PVyokjqSaDpUWnOtebH6L6KZfVysjgZ7+0IJlNznqRPXf3y+b7R8rHl+0vm
	QE9UUUQP2iWeL387yv
X-Received: by 2002:a17:90b:3c84:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bbbb7c7013mr18107856a91.41.1798528071291;
        Mon, 28 Dec 2026 23:07:51 -0800 (PST)
X-Received: by 2002:a17:90b:3c84:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bbbb7c7013mr18107839a91.41.1798528070840;
        Mon, 28 Dec 2026 23:07:50 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:07:50 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: [PATCH RFC v2 0/6] Add support to display QTEE/OPTEE secure logs
 on Qualcomm platforms
Date: Tue, 29 Dec 2026 12:37:18 +0530
Message-Id: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACZcM2sC/32NQQqDMBREryJ/3UhiVWpXhUIP0G0RifFHU9TUf
 JUW8e6Ndt/NwAxvZhYgdAYJzsECDmdDxvbeRIcAVCP7GpmpvIeIR6nwwgZlu4JQTQ6L1taF04o
 deSyxypIyLWPwzZdDbd776gPutyvkv5Cm8olq3PY2rDE0WvfZv2exw39vZsE4y1Dq7KRFnPLkY
 onCYZKth7vQC+Trun4BpV2qqdQAAAA=
X-Change-ID: 20261202-qcom_secure_log_rfc-304aed95b6b4
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX2NwSzA4vNtrD
 Vuh1J3jMiJfPSl00piP8L+fEweHBchqbBHH8XMRVJuFkonKrdoN3qgq1VLAheddu4TbKxCeJ8YI
 vgtoOVTH2dHgzAu2eiAV7+HQJ9GXu7Y=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b335c48 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=nOa358QJ0SWhr_NhiUwA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: b1c8eoKgDZxryLIuXcXnEaZr_0ZuO8e0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfXxV1ap8nqTyGo
 VIyhWCup3yc/9VKCb66gSD5xonsuddILo94vKDo8ll04l1dzolMjCD4LLGqtxF1s6h0G7h4gna+
 VZVrwg8vSm/XBr9+36zSVP1HECS9NNcrnVyvQCO6eiCSabcyykJaz8Qw36qQHYkjvqXYXpW35wn
 CTJQicCfin6Q75kr2Fzuui/Jk1vZ747U+027NWub+SkhO3kLeWQr+xD26I5Wk0dTqZ8/OFO75dA
 ukahiQY0iQXYFXXWXneZrnvyFX613oZluOtr6SuUZkqyfymPm+ItA9XDOz3oQ11/tClS8BfYp/V
 jXd2MpZ4eP5OnC6LWbQkegKBC6h1l5IhOGWtPE5AdrSKLUnkRdiEVjkO/uIWnQ3uN1/IEljagrF
 ztZgvLk1QqiuLCCd9/4VBkEMCihFoKPplAldJh2Zo8tky2Fz0RqmC9PcirdzyudwyWlg5LQrCJJ
 7ZoXKkin9fLqm2874Vg==
X-Proofpoint-GUID: b1c8eoKgDZxryLIuXcXnEaZr_0ZuO8e0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Hi,

Qualcomm secure firmware maintains diagnostic logs for TrustZone and
QSEE applications, which are useful for investigating secure firmware
and application failures.

This RFC adds support for collecting plaintext TZ and QSEE logs
through the Linux tracing infrastructure.

The two log sources use different mechanisms:

- TZ diagnostic logs reside in a firmware-owned buffer whose physical
  address is published through IMEM. The buffer size is described in
  Device Tree.

- Legacy QSEE logs use an HLOS-allocated DMA-coherent buffer registered
  with secure firmware through SCM. The buffer is retained while
  firmware may access it.

The driver checks whether plaintext logging is permitted and
periodically collects available log data while tracing is enabled.  It
tracks independent consumer positions, handles ring-buffer wraparound
and overwrites, and preserves partial lines across collection intervals.

Complete log lines are emitted through the common trace event
qcom_secure_log:qcom_log, with the source identified as TZ or QSEE.

Future work:
------------

- QCOMTEE CSecureLog: Explore support for the separate CSecureLog
  IDL interface using QCOMTEE memory objects and SMCInvoke rather
  than the legacy SCM registration mechanism.

- Firmware notifications: Explore event-driven log collection to
  avoid periodic polling when firmware provides suitable notification
  support.

- FF-A support: Investigate FF-A-based memory sharing and
  notifications on platforms where the required firmware
  capabilities are available.

These are not implemented in this RFC and would be considered
separately based on firmware capabilities.

Tested on kaanapali-mtp, sm8750-mtp and glymur-crd.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
Changes in v2:
- Replace userspace buffer access with tracefs-based log collection.
- Move ring-buffer management and overwrite handling into the kernel.
- Add a common trace event for TZ and QSEE logs.
- Add SCM interfaces for secure log queries and QSEE registration.
- Add TZ diagnostic buffer descriptions for Kaanapali, Glymur and
  SM8750.
- Link to v1: https://patch.msgid.link/20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com

To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Kuldeep Singh (6):
      dt-bindings: firmware: qcom: Document TrustZone diagnostic log
      arm64: dts: qcom: kaanapali: Add TrustZone diagnostic log
      arm64: dts: qcom: glymur: Add TrustZone diagnostic log
      arm64: dts: qcom: sm8750: Add TrustZone diagnostic log
      firmware: qcom_scm: Add secure logging SCM interfaces
      firmware: qcom: Add TrustZone and QSEE log tracing

 .../devicetree/bindings/firmware/qcom,tz-log.yaml  |  62 +++
 .../devicetree/bindings/sram/qcom,imem.yaml        |   3 +
 Documentation/devicetree/bindings/sram/sram.yaml   |   3 +
 MAINTAINERS                                        |   8 +
 arch/arm64/boot/dts/qcom/glymur.dtsi               |   8 +-
 arch/arm64/boot/dts/qcom/kaanapali.dtsi            |   8 +-
 arch/arm64/boot/dts/qcom/sm8750.dtsi               |  15 +
 drivers/firmware/qcom/Kconfig                      |  12 +
 drivers/firmware/qcom/Makefile                     |   2 +
 drivers/firmware/qcom/qcom_scm.c                   | 109 ++++
 drivers/firmware/qcom/qcom_scm.h                   |   6 +
 drivers/firmware/qcom/qcom_secure_log.c            | 559 +++++++++++++++++++++
 drivers/firmware/qcom/qcom_secure_log.h            |  33 ++
 include/linux/firmware/qcom/qcom_scm.h             |   6 +
 14 files changed, 832 insertions(+), 2 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261202-qcom_secure_log_rfc-304aed95b6b4

Best regards,
--  
Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

