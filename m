Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191123;
	b=4ecwqvIqp5mCdSdb+5CiciEtBqIBxbuLL4MNFfF4cN06+XarGCf6ijhPLp8qQHuEXET8
	 awopIfAkK94TYA98i2L6IryyFPndVkk9Knn9JGHaerpSHY3T4W10b0xUFS8fcPcPyk+/v
	 qIVQkqYDpK4O9WL4k/6gYzYOyfvVNve+rLkIxHNinoWe45bdOK6cQdl//01hp3l+id25R
	 D4uxsYd8s2ag8gqJOy501DXABj713j8FO5p5KNE7nkDmM2/oDt5w4osp/fUiFrEWyy++R
	 EqVBJiabHgrwAD7YzbGHjyEB94SXTQV1inJsNJNXE+GCUlegT4xNwjsKlKGV7aUNAcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q59sx1bh72vqDCmUlDoMqXyhaGxrhl2fdeWLVBMcRoc=;
	b=fL8fJ+DvRgZUVnoEDCIw8DTcQjRV5fwv8Pqb4TBZRtc1UZc+vYA7+doY6G1JTB29Hnai
	 YJSxdrjWki1zW1LUB8bvYFzT3Lf588fmXTTv6vpzLRox7ZgduAg6ITOUT/ZbjAl10D4rL
	 gbaG9TOenZLcH1zZsnnQwyeb52X0qvgiFtdFCqCgIyjFfR6B8cNzqCgtlV0PKIK2WLlA/
	 SiPxlGE+rGUK4ww9dbXzSUtmhj2QWo/6P/Z3t4z7KRdky5gpSuafyElbieHgg1NigGt1r
	 fQx1vecOv0JS2VEBNrhq0k9ZyufFp4ilMTcZJmP8K16JkCnbzDbZn6z5cnRd3fCZSMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOBmzS5O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jT14rAcS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483A3606A320
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 09:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483A3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOBmzS5O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jT14rAcS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86Mpm732508
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 09:32:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=q59sx1bh72vqDCmUlDoMqX
	yhaGxrhl2fdeWLVBMcRoc=; b=DOBmzS5O7vDktLLQw+rkuHcWdKYLnTdjrD9K3h
	oFoE8SB/qr1mgOKvBIpFiFvqTTgKS0TnUqGR1PxyPSI1zr3LkKnNKgoYqwCR2YAH
	71ce6aaBIj404gDpjDiiISRWxDMj0yLQfXL/QxNV+Eeuor0FebhwkOMqKU/NoF3T
	99EFNIW8GA97ehkGeoVCax5iPC0AOQzWikrz+ARoQuzGq3RcfEzrp7Fpe6EILe0h
	1eYVVzAQbOfUNRL0cXU9ny6MdC/CGsyJ0TUzDAkCbI7z2AvRpnB97jj6RwbMS0yE
	IIq4RRlP53iy4MdKXf4yOkNLZvtz7is4ae1tITfGdKbs3n+A==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wge4h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 09:32:01 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38aa164ef9bso3936505eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 01:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798191120; x=1798795920; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q59sx1bh72vqDCmUlDoMqXyhaGxrhl2fdeWLVBMcRoc=;
        b=jT14rAcSbi21sk3JOJF5R8jPgFsszERVzdE1dvQ9gpPbMC4PZcgk86Rng2CJ2c+fDH
         gUPbvUgWUR7TU5/SLOWPn7CH/XUGF+j546Ga7RcSug1m7f1Z7GmgiLh3dGXcv1yUuwcQ
         EPPDk6oLJiHP7IFQAI+nF0V3c4qPfp9ImD7gsZe4yHEyw56TwAvX0QDX95+3SrNDLsZ4
         E/nJXvAAxerWx8KfLzacrwDmAOPxAjXH0scAx5kPmeBjrvoJn074gFtv20h/XVcKnYVF
         XoEpF3XKGdynJ7Mfmx9pLHzAlfja+rvnNyBNzhTKPcjjdNQVq7vPL7rIHlifkMoxJLav
         /HKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798191120; x=1798795920;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q59sx1bh72vqDCmUlDoMqXyhaGxrhl2fdeWLVBMcRoc=;
        b=0gQx7pEiMLbD4UF8IcWG6Tqr8fYVXi7FHSrF48/NbY+U92qDk+rINXmpQWgBhh6iWg
         zeNQG4IYCqRgv4yJw+zfCCm3J+r9M1LSJQnM6WuAnb9Nkfug04YMwr8zY/9L6c0N3YU4
         evsvJKPqwU5d/P8tUYtLDxLAxmF/27Vzedmkd4jJSpb6xsiI6rnko8qpdfaMIl1AOqYV
         8QKxekkd5y81GXnLih9yxFi5fZoNAOh032s8oi7cpgGMujLlwNjyK/wSTXe0YWOd9YiZ
         +XcGuqSpuI4J2XpYPO7lwRyI920tRC7g2JrZ/eC4NtdrttaCExVTyqPh6Faoe1QWqd6e
         SqdA==
X-Gm-Message-State: AB4q+uES7NTGIH1OnOXFCUYaEUcO0tOK17bO2TzJIBHm9sSrN0+zwCyX
	9yDJjoLo3k1QWhB1tdXlYAPXJQ6IoVcrcTZxsRc8TwQt2YYic3e6FCLVFLkYHSZomz6v2lt+7to
	5/bk3KMs+Iz9erd5udXvN9JkI15HZfY0RWVGoofUhChBRkHYLkTKOuqVd9dtRxAu7JQeb
X-Gm-Gg: AZFdTZfsTnQKyP7Xs0ukQzbxnLHMFssY1+su2wYTY1JgUjCxReztQ8hCQ0/fm7p/So/
	PQcc6BWU/llXyYw9Nz653F42Sk+FRlAVYaiOCj04PBMg0Jduh7XuCYcnjjbyImZVGi+ByY21vAX
	UHDe0QNYcuiUlW+85wikKHZhOV7NSkVgpn2KFHit6ScPt7GetQvfFZs5V5EXFJ8KVKDHK19aJ6Y
	pn8PZ9FG8CdxpI/fw+aBGHcYtOOmqAVmAJUwapmBYXK1ChwaP1T0E3JBT1v83R/VJkSOcyY4uET
	rcxObHxFGQ3G45yeviXVLTWj71ot/kqb1DVrQUnCCMHUp9cWNzCi1RESEGvfE+/If8d3Refrfvt
	Mcesfobg2KT1kM7OXn2Ym9xbIIwgLQpWOovwPOMat4dOCAqr0kgoCxfre7RVge7Q+uO0RD3OwLa
	EKad70bLwAZk0CwWOXQEGmpP2e43bmOpuZ11hF
X-Received: by 2002:a05:7300:6145:b0:38a:cb7a:8a88 with SMTP id 5a478bee46e88-38b27897f0emr16546381eec.18.1798191120448;
        Fri, 25 Dec 2026 01:32:00 -0800 (PST)
X-Received: by 2002:a05:7300:6145:b0:38a:cb7a:8a88 with SMTP id 5a478bee46e88-38b27897f0emr16546353eec.18.1798191119833;
        Fri, 25 Dec 2026 01:31:59 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm56020039eec.4.2026.12.25.01.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:31:59 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Subject: [PATCH v7 0/4] soc: qcom: Add Qualcomm PMIC GIO framework and RTC
 driver using it
Date: Fri, 25 Dec 2026 01:31:57 -0800
Message-Id: <20261225-gio-framework-rtc-driver-2026-10-12-v7-0-732b31944ba9@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA44LmsC/43QQW7DIBAF0KtErEvEAB6TrnqPqgsbhoS2jltw3
 FaR715IFvWiltggfenrfTRXligGSuxxd2WR5pDCeM6hfdgxe+rOR+LB5cykkAgCgB/DyH3sBvo
 a4xuPk+UuhpkiLw0OgoPkxku0QI1yumdZ+ojkw/dt5fnlntOlfyU7Fbo0TiFNY/y5fWOG0rsvQ
 gZrFmfggpMG1NAaMKp7GlPaf166dzsOwz4/rAzPck1jHS0z3aMg9KSUUbBBqzVt6miV6Ua61nT
 Ga0W0Qes/WoKqo3WmhSOFvfHeHJoNulnTbR3dZFoaJwweRI/NFo1ruvIgWG4Ntm8PwkqH+A+9L
 MsvOJKEqrYCAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798191118; l=9134;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=o2fpJk5npTK98lrff/rVu+MelRixNthJTbMoHH13rb0=;
 b=2CEchleIT/6nvr7T6AONG5SQCnVgzw09DY/7UPfdsHZ2v9bWUyi8q6TCZ7dy99KbA9W6Qh0QR
 49v+nbSHrQGAHQ0huyXyB6uchRvsxZqFR3JD4LjlFo47cDzsocsj88N
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-GUID: EgWtni03ZY7J-9gq0KjK7qYzU19_A-VA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfX/M/DO2UoviM0
 fiD0iu7trvrRlVzKu4HpUNixECFoIb8BkoYRikYGDuaMj/D9rNo04266CAvQpkp+2HWyPm5Z4Br
 0GAuQGEbVAQ2UlcUVcG6wlXlNytgZzSTUWaLW7kBm/bxg9QNVneVPeDTuwNpC0fkObo3hZrhR5f
 JYwPr8XMS8S1DJac97LdGHXmSDi1DRd2H53uFWb/M/BYNBUBhdIBkfzPAkVd4V2hRwzSWiCqKVt
 Da78qaXafz26/MTGcYLeNWmvX2Xz1N+8cFXzBaeoM/aJutF3Itl0VnCedaUEPU1g91A1m6WwEoI
 8/Ex2LKq6HAe8uNyDwK6T92fI/uAyFM2EHw57koVpH00aIL5OV/Pls8U/UEtlSlbNGd6/WtFQOU
 PsOLoNm7V43tEf4WvvBw9OGZy8DRStrUHu4oygtOPQ1SM8YJ7zmpuG69W+ofoJ4Ulf8xG/N+PaY
 9qQFai5SSONFdwr1l6Q==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e3811 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=r9IcGDfp0M04bemo528A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: EgWtni03ZY7J-9gq0KjK7qYzU19_A-VA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfXw+iRt+T4MzP1
 YhLyT+T0AFzyFkVEoCe6Y3CVqCyy7BuooFUXXR/z12b4ppFMrgMd1S4MBoVzeP4yrCBNzWODg8b
 AKMVijrjOdFKJYX/a9f0hYs9M3B1O00=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250037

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
Changes in v7:
- In the pmic_gio drivers:
  1. Changed devm_pmic_gio_add_consumer() to return an ERR_PTR() on
     failure, consistent with devm_pmic_gio_register(), and updated its
     !CONFIG_QCOM_PMIC_GIO stub and the caller accordingly. The RTC
     consumer pointer is only stored on success, as it also serves as
     the "already created" marker.
  2. Added kernel-doc for devm_pmic_gio_register(),
     devm_pmic_gio_add_consumer() and pmic_gio_irq_get_payload(),
     covering return values, devm lifetime, that the ops pointer is
     retained and not copied, and that pmic_gio_irq_get_payload() takes
     a mutex and must be called from sleepable context.
  3. Made the pmic_glink_gio workqueue WQ_FREEZABLE, so init_work is
     drained before dpm_prepare() and the RTC consumer cannot be added
     under an already prepared parent during system suspend.
  4. Removed an unused local variable from pmic_glink_gio_probe().
- Link to v6: https://patch.msgid.link/20261218-gio-framework-rtc-driver-2026-10-12-v6-0-b1cb790c2d66@oss.qualcomm.com

Changes in v6:
- In the pmic_gio drivers:
  1. Added a state_lock to serialize the online state update, the state
     notifier calls and the notifier registration, so a consumer
     registering while the transport changes state cannot miss a
     transition and notifications are delivered in order. Documented that
     notifier callbacks run in atomic context, must not access GIO
     registers, and must be idempotent.
  2. Used devm_alloc_ordered_workqueue() in pmic_glink_gio instead of
     open-coding the workqueue allocation and its devres cleanup.
  3. Documented that a request may still be sent if remove() or a PDR
     down notification aborts a transaction after it is prepared but
     before it is sent, and why this is acceptable.
- Link to v5: https://patch.msgid.link/20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com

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
 drivers/soc/qcom/pmic_gio.c            | 762 +++++++++++++++++++++++++++++++++
 drivers/soc/qcom/pmic_glink.c          |  25 +-
 drivers/soc/qcom/pmic_glink_gio.c      | 592 +++++++++++++++++++++++++
 include/linux/soc/qcom/pmic_gio.h      | 138 ++++++
 include/linux/soc/qcom/pmic_gio_regs.h | 239 +++++++++++
 include/linux/soc/qcom/pmic_glink.h    |   1 +
 11 files changed, 1942 insertions(+), 2 deletions(-)
---
base-commit: fe13a9e3e62e03e2d6daa2754c77a6377b1b12da
change-id: 20261011-gio-framework-rtc-driver-2026-10-12-8f26c1e53d4b

Best regards,
--  
Fenglin Wu <fenglin.wu@oss.qualcomm.com>

