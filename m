Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567319;
	b=qiKhA9QZAeJtDbH9G7WrHaDJbmcfa9yVdbDHdsQyyuWTZkxIhVdsoyrnz0p8gUP4MkuE
	 IVFTlXwPrPRmtHX772DpQgrrmwLqp2yGMfSJlLnouif8uBE7FVcTGYq/NvbYSNV0/Y4a/
	 xOlqaVX5EmdQLWcMlFDWMe+0F/EZjnLjT/eL81recCpMmzFFTQoF7TgnHrSWBaEZSwrDT
	 mNypYVaAbbPZ2Od/JwUk110CMo5jvPAIErrxjP+XzoYNPsHR2sp2qt12uu6Ql/KhoPkck
	 ajO+Dd26wFnNA3NgZvdlndYDqxn9lJV/WoDZmoLQ1yOL9rJlTD7XyK5K7IuNWhlEpPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=a+PcORtWjIirQF7aXig+QIAZakre0iIhO82MrTmAjBo=;
	b=Wnp0GKWBOA/pkVeD+iq29RiRHg6uHwtjqbo2f4Kx2Iw7fsVHE41C3olNOEF5jjggqJ2C
	 BpGn9Kfmr+c1ZAPDEH7uVoC1x2pQwluaOwsWukM6M5KaAOEMER1YjWOMzT1GmfMz30gEN
	 uNBh5Xsrb0EYJWYPAblBnZn19CoXnVNhKr+Km6c0a/LzWu3R21K+dZomC8IQn8osksZRJ
	 4GW/GE/bdLCkdCk3G5R0bojdof6LyWPi64cHUKfnhfUBsbJIVdb2r421ntG8W0qkp9bTK
	 tRNIMUvQgq5ANK0wpMnQGyOaqizOogAHvoWd6nxA7Ts0jfXqSdIK2eVtnejziH4bVZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BduHZS8L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F1XulHCi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1817D606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1817D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BduHZS8L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F1XulHCi
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bMXs1483488
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:15:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=a+PcORtWjIirQF7aXig+QI
	AZakre0iIhO82MrTmAjBo=; b=BduHZS8LVKJtk8lrlACSSvJD7JlXS2HsiQS7Ws
	q/cEDR2hpRmteDYCvXYWCLtKAecg04aV//3XJV/IVsvuJ3V8T9S4p4mHXh5vDNFt
	JEIWDUNASNkVmeRRa3sLZnJm9L93qDsWUWXTfVR1Hh1OjWhjMuCENv7+i8vtJobF
	PVREbJ7ZU5bviLHvLkcvRamrmadKzMmYMOGfn3u7EJfyvyaudDlQpLkRO1kZo3xE
	TabAShHfQlHE+2gLcmHGlE+yqFrcJAPUx6/qq0zu6AxlSOwE4sEp7lA7OzRsWvHl
	H+SXa+roD1k4Hi6Qj0JJPX2QoKiyjP4k+XIE+o7PED4ZFYzg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a9pwa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 04:15:16 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f0e191so1426513c88.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 20:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797567316; x=1798172116; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a+PcORtWjIirQF7aXig+QIAZakre0iIhO82MrTmAjBo=;
        b=F1XulHCiZvbJS2Q9doiDNfqVCMctpBQ8fkWEVUurc+VEGFJjUp2ApnWcYwu3hROIFH
         9fTX2ktgwzOXqXg5z9005giNTrtsvS5w8UBYiOdT6Hv29hLQ9zDMnV/rRR5o8mR5AzMC
         CwZQgjxOqkCxbxi7LHaUBCyh6/PUFFQDpcVnbYPwYSanGr9NuS+c8Pe9LqElXpNmUZBQ
         MTY4ZUrZC2lGy7whQjZ19K+owK/qwl4auC4r8pJjFTeDNTgp1KxVrxLQT5Ec94uPiJhv
         NTQWSoSMCC3FGMvj9nPfOiFDWykKk3oPkdXsMKdbOuNZqGTrzhaWsoWSxXLoUHTpMxMh
         kPzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567316; x=1798172116;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a+PcORtWjIirQF7aXig+QIAZakre0iIhO82MrTmAjBo=;
        b=n+OE1t04nCCNIVbAMg+vmqA0sQaraLYX9fL1oHWeVlJNJ0wqxYJaJTyS6IBew1fvEM
         Y/z7cGzmigSVk+dgZX4JVGdq9rV7t4OPs+x4QRQjlNfusWCxq35XPbiyD1MhS6FrB9Mq
         mEnphoPscyNXuhrr3gkOG74WEYCJQBS0cxlj+kKEBAqaBWnWly0pTIkAcsazDZKy7hn7
         OBQX5+FKp9CrCWZrjFoRnGqHGNc/k6SHPb6GCZDAdAEPkHjB5zwCEHpJcILpBkVvY2rC
         Qvk0exw0y8wZJZtFn2VtGhcUb+r3nVux6MZnhqZPgXZlP9fNS2q0Ba4yyUVoB8glJV+q
         OY+w==
X-Gm-Message-State: AB4q+uEcutPQt82+C5bPeMEQq5dqioauhBOek+faSUd8hcxwrMUTQ2qN
	TQ4OqlFCqt2CkAJ6BuJ22AXQJ5kj5AeDRY+egYAiFu+vRFkOqWfBDbrdamlVfpJHJEEVhUbPUXd
	IxPjRX13pxrGFZj8sNHeOshLPDcsoCBzzezEMrQinWpEduZB8PhIHfEss0OY6ss/mOXSk
X-Gm-Gg: AZFdTZdmOYKHtkWKgSC8J9zPzgYK6NhlAFYzsLR1JxSNJoWIB5ZOCdwQYE/tNJZPF8c
	m1t8B15wm//S3e22wq9rKEhTHQvHL6UwfXo6pRUQkXL7m7qwp+cNh8XVRC31UtNs9CHaVsQQh1O
	XiM6UrIRv/wqh6pL627d62wjabP0QIwAtVqCtlp6b3m7mf8UxLHM6oDAsmrXgl7oCuQXazBovgK
	baXEg6oPRxkqxeaDo7df7W7yzrouWUsinNGQOutmdMJ3dLIa7LhiW0/3VfgCz+TjKVHW/zJml7J
	UHpJIh2xiZTSyZTIIgFM+Nd+IIm35nP8/gtv23ifhOtKdvTHR843F2x5ZJj/ib97vAgyldpDAzG
	x32Ah2A5gG95S6c+4Th4KOmxfFd6l3Vn2b49pUCmc2HqfH5/wfkT993uMM0Rxzf8e+fnX18wqIH
	chUFHBcr8hkcTzMegRagPKWcwPvHcarF5QQ5b6
X-Received: by 2002:a05:7023:c9db:20b0:1b7:8093:dd49 with SMTP id a92af1059eb24-1bc0919b7dfmr3737597c88.22.1797567315756;
        Thu, 17 Dec 2026 20:15:15 -0800 (PST)
X-Received: by 2002:a05:7023:c9db:20b0:1b7:8093:dd49 with SMTP id a92af1059eb24-1bc0919b7dfmr3737541c88.22.1797567314777;
        Thu, 17 Dec 2026 20:15:14 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm138587c88.13.2026.12.17.20.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:15:14 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Subject: [PATCH v5 0/4] soc: qcom: Add Qualcomm PMIC GIO framework and RTC
 driver using it
Date: Thu, 17 Dec 2026 20:15:10 -0800
Message-Id: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAE6zJGsC/43OwW4CIRAG4FcxnDuGARapp76H6YFlB6XtSoWVt
 jH77gU91ENN9jLJn/z5/rmwTClQZtvVhSUqIYd4rKF7WjF3sMc9QRhqZoILjRwR9iGCT3akr5j
 eIU0OhhQKJWgNQA4owHihHVInB9WzKn0m8uH7urJ7veV87t/ITY1ujUPIU0w/1zcKtt5tESu4Z
 LEgcCCFWuHGoJH2Jea8Pp3th4vjuK6HteEi7mm9jBaV7jUn7UlKI/EBLe9ps4yWle7EsDHWeCW
 JHtDqjxYol9Gq0nwgqXvjvXnu/qHnef4F3Gl8owACAAA=
X-Change-ID: 20261011-gio-framework-rtc-driver-2026-10-12-8f26c1e53d4b
To: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797567313; l=7177;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=QAIzv/IdHYQOMPHyqJukQVMx48XTG6ZTT0SjfBY2z24=;
 b=mgEdHk9eTvRIt90tB2nMOubsuNn4G1nTs0wM7cuvtPs6kK2fEpfpjCZE6hm/Bn3QeEWhLEBWo
 RQ+AmJ+zZdqBCuWoEih9adPfIMfuKYGvnTw8w0opDbYxIPC9eI+55eS
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24b355 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=s7LWJuYP5g8Eo9VhVuAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX9GMzkce3e2io
 rbUjNrHxYHsVeJHTu1VUG2ci4fpsn7DeOrRZoLpTBnukIlosObRgjl7/ZVLine7K80LVGR265dK
 I+YSRNKv1Jrl5IPBfXQoSsAfN3j9B+A=
X-Proofpoint-GUID: gxoXOZTkOOz68UInOIL6sr6tD8O9zjGV
X-Proofpoint-ORIG-GUID: gxoXOZTkOOz68UInOIL6sr6tD8O9zjGV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfXwf2xAvd0XGVi
 hgGvDCMQdwemq2uhLZrjR61qtyif2dtYstXxCBSmZ6Rq3YfdR1d07MlcweflAJ+S5wPOD7fprFs
 9+rN9STLQqQvpIAd7h+MYYbYZhk2orLL8XCywCodnfx/oPaA5eXiU4UHgq+BIo75iEeBfNXfwIk
 oORmlGC0VpjX9lhz1YU92WkmY7TOGfrnWiaOMZpTB2q+J9zzGdr7VD072bGsCS5qzbS+jtuBG9r
 QEYDY70F71xB0A6UVN9FhsNB38bLM4W3IGKPnUVdMtH55iIqEtuq9Ti4ivhK4eEBrFj6TUATzjD
 V9a1LZmvJzQl91MfQIhTDSkW7+IFfhl9KdeVd9lAjyAyISlgqrS/kVFyVfv6SLVoLa163zgqJTY
 4gNiRb8wKSAr33BkWffbU/rxN3j5fN1QatfBE/fCXDW61yR/eFf4E+whTnP/i2nmYx0v0Q7POv2
 3HNi1vH7TCI+ycux+lA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180016

Qualcomm SoCCP battery-management firmware on the Glymur platform
introduces a General I/O (GIO) interface. GIO exposes firmware
functionality through fixed-size register blocks grouped into
virtual peripherals, including core, battery, USB-C, service,
settings, debug, and OEM, etc. These blocks require block-aligned
transactions, while asynchronous firmware events are reported
as alerts identified by peripheral and alert IDs.

This series introduces a transport-agnostic PMIC GIO framework that
exposes the register space through regmap, tracks transport
availability, and routes alerts through a virtual IRQ domain.
It also provides managed interfaces for registering transports,
state notifiers, IRQ mappings, and auxiliary consumer devices.

It then adds a PMIC GLINK transport instance that converts GIO
block read/write transactions and alert notifications exchanged
over RPMSG into regmap accesses and IRQ delivery, and updated Glymur
to instantiate this GIO client while retaining the existing pmic_glink
clients.

Also, add a new RTC driver based on GIO interface to demonstrate
GIO usage, by accessing the firmware TAD real-time register block
for reading and setting the system time through the GIO regmap.

This also addresses a concern on the Glymur platform, where no
writable RTC device is available to retain the system time during
device reboot.

The battery manager, UCSI, and USB-C altmode functions currently
provided by dedicated PMIC GLINK clients can also be implemented
using the GIO interface. Changes have been made in qcom_battmgr/
ucsi_glink/pmic_glink_altmode drivers and tested on Glymur CRD
device by using the new GIO interface, including SSR scenarios.

This primarily helped validate the function and API sanity of
routing GIO alert messages through virtual interrupts, which
could not be done in the RTC driver because it does not need to
handle alert messages.

However, these client changes are not included in this series to
reduce the risk of introducing the GIO framework while migrating
all existing functionalities at the same time. They could be posted
to migrate these client drivers to their corresponding GIO auxiliary
devices and remove the legacy clients from Glymur once the GIO
implementations have been independently reviewed and accepted.

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>

---
Changes in v5:
- In the pmic_gio drivers:
  1. Looked up the register block with bsearch() instead of a linear
     scan, and noted that pmic_gio_reg_blocks[] must be kept sorted by
     base address.
  2. Fixed a race in pmic_glink_gio_write(): if the response is handled
     after the wait timed out but before pgio->lock is taken, the
     transaction is now treated as completed instead of returning a
     timeout error for a valid result.
  3. Documented the known limitations of the RTC consumer creation in
     the new patch 4 (remove() waits for a consumer probe already in
     progress, and a PDR down is not serialized against the creation).

- In the RTC driver
  1. Cleared RTC_FEATURE_UPDATE_INTERRUPT since no update interrupt is
     available, so the UIE/AIE ioctls are rejected with -EINVAL.

- Link to v4: https://patch.msgid.link/20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com

Changes in v4:
- In the pmic_gio drivers:
  1. Reorganized and streamlined some struct declarations in pmic_gio.h.
  2. Made pmic_gio_irq and pmic_gio_irq_chip private and reordered some
     struct definitions.
  3. Removed pmic_glink_gio_handle_alert() and moved the alert message
     debug print into pmic_gio_handle_alert().
  4. Removed the pmic_glink_gio_write_sync() helper and incorporated it
     directly into pmic_glink_gio_write().
  5. Made minor cleanups to address other review comments from Konrad.

- In the RTC driver
  1. Changed Kconfig to depend on QCOM_PMIC_GIO.
  2. Revised the comment to explain when VALID is not set but the
     RTC time may still be valid.
  3. Set the "ms_tz" and "daylight" registers to 0 when
     setting the RTC time.
  4. Split the RTC consumer creation into a new patch and added
     a mutex lock to serialize consumer creation and GIO driver
     teardown, avoiding the race condition.

- Link to v3: https://patch.msgid.link/20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com

Changes in v3:
- Fixed issue reported by Sashiko
  1. Queue pgio->init_work with pgio->lock protection to avoid queuing work
    after the workqueue is destroyed during the driver teardown.

- Link to v2: https://patch.msgid.link/20261116-gio-framework-rtc-driver-2026-10-12-v2-0-b60e6fe33831@oss.qualcomm.com

Changes in v2:

- Fixes issues reported by Sashiko
  1. Updated to use devm_auxiliary_device_create() for consumer creation
    to ensure the auxiliary device remains valid until its final device
    reference is released. Also, updated to use the API when creating the
    RTC auxiliary device.
  2. Marked the USB-C UCSI message-output register blocks as writable.
  3. Made transaction preparation atomic with service and removal state checks,
    preventing teardown from missing a newly armed transaction and causing a
    timeout.
  4. Clear pending transaction opcode and buffer state before signaling completion,
    preventing PDR teardown or duplicate firmware responses from corrupting a
    completed transaction’s result.
  5. Moved the GLINK client allocation ahead of GIO/regmap registration so
    regmap and debugfs users are drained before the client is released during
    unbind.

- Fixed an issue reported by Jeff Roach:
  1. PMIC Glink GIO alert enabling was removed, as it would switch all
    notifications to the GIO channel, and the clients are using PMIC Glink
    OPCODE would not be functional.

- Link to v1: https://patch.msgid.link/20261110-gio-framework-rtc-driver-2026-10-12-v1-0-e4164178183a@oss.qualcomm.com

---
Fenglin Wu (4):
      soc: qcom: Add pmic-gio GIO framework driver
      soc: qcom: pmic_glink: Add GIO pmic_glink instance
      rtc: Add Qualcomm GIO RTC driver
      soc: qcom: pmic_glink_gio: Create RTC consumer once the service is up

 drivers/rtc/Kconfig                    |  11 +
 drivers/rtc/Makefile                   |   1 +
 drivers/rtc/rtc-qcom-gio.c             | 144 +++++++
 drivers/soc/qcom/Kconfig               |  29 ++
 drivers/soc/qcom/Makefile              |   2 +
 drivers/soc/qcom/pmic_gio.c            | 693 +++++++++++++++++++++++++++++++++
 drivers/soc/qcom/pmic_glink.c          |  25 +-
 drivers/soc/qcom/pmic_glink_gio.c      | 586 ++++++++++++++++++++++++++++
 include/linux/soc/qcom/pmic_gio.h      | 136 +++++++
 include/linux/soc/qcom/pmic_gio_regs.h | 239 ++++++++++++
 include/linux/soc/qcom/pmic_glink.h    |   1 +
 11 files changed, 1865 insertions(+), 2 deletions(-)
---
base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
change-id: 20261011-gio-framework-rtc-driver-2026-10-12-8f26c1e53d4b

Best regards,
--  
Fenglin Wu <fenglin.wu@oss.qualcomm.com>

