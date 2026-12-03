Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281168;
	b=222ZugemL8cZqSGsOBTe7IPAaQ8AoNq0WLSVg/JvSIZchLxlUd/7/GN+yWibRRQ8iakt
	 OSGvSUJcM0bi3CQ8De2nMNbrFt9/k/OXAei+57mrKO9I3tu67hG5s/ShJpQDL+p0yzFHq
	 Piz+KFCAPLG2RwUFu9FuRFzAXv+EqhgS8BxBsN90uaQBc9okKSW+oFOPbmkdid2NkOUgG
	 9BWdzVzl72I+sjcGPSjG9PoX54Bw2DXc3agclOSi3BB/DDeJ7wswOZq9LSG2YXii4zMEf
	 QiiIOsvgXyqre4zy6Eg+knNcziit/lWlYoT0JBDjuHaQ3U+8NK+yhQ86iUAgh0stJ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5x8Eb8rLGQ4gmLgdG7ONEUbTLqm1e4b7U1VgKiAP2qk=;
	b=mOnxPRj1j6pPnOjwObw3NniR4qFEpaEfapU00X2WWtU/PQBywiqHa99Kkg/fodMRtqRi
	 50ojBFZbuJZhs8AKtD6+03g092fVUubIKvB20i58QSKivNWv8T/69rJZcdmc8LYEdHqEG
	 DO54e52DRAXRuJ7Og443J4S3gn+LNBQS5KDZ0rN2wg9mhiIKd8BgKLDtIcVklJPALMzAX
	 g39HBWps4PLsC4DyMwR2JoYmS8YjNDm2SwXy+3ajDfA7KXeKWEW0bLLQ72VUPZctef+Gy
	 YfpgQ0Bz7Fy3EmSgegIttiIebwi64hRNu65UBSFZDNOt6urXkEH0bfNPfQDikROwcNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NvpWzu/t";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kmObbqV3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0009C606A333
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 06:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0009C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NvpWzu/t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kmObbqV3
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36mvW22591996
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 06:59:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5x8Eb8rLGQ4gmLgdG7ONEU
	bTLqm1e4b7U1VgKiAP2qk=; b=NvpWzu/tLzYdqPDTNG6LyC1dwndqkEPKJcadph
	Q7ztkGfQk7XDWQj2G+pEnq5a/cJoPkM9hp+g5Ud48a72+99yTAc0Utf1Tx1iFWyE
	HfLm43YbAeMe9AZl29lgXOuBenIxTA0Wlh3YKft4EolcykrGSZt8HIkkaiXO6MWv
	+p9HaeZEOhLRLs7s04gVUWgPQSbj0RCjjQhuhaZsRqJDVkXBxmAlBAEpLgTJ1vrO
	/2lvmo7RYEBdZZ7tnQ1Hi5gqklw73I1SHTTDzGJ8rNPSnyNuM0lYfHvsTZzAFheK
	Zwlu1M5At7M7D+y/FyFNEaOUx6Ai0TNCWONUE/xB9zkSzdUQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g401a2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:59:26 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so8623787a12.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 22:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281165; x=1796885965; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5x8Eb8rLGQ4gmLgdG7ONEUbTLqm1e4b7U1VgKiAP2qk=;
        b=kmObbqV38u76yc6ib6skp2kCZmTpUBYFUfeKKuMrAcVHwMQO54FyPMG6P17Ll+KXuD
         NrWNxdT5cMT8RFOgNDG4lD7ukMRcQqSQAf6b7mVlMM29TbDeUXDyn5K+5eFAeJ8Yf/Wu
         zdiOsQXHWcB8CcCBzE4+nEqAl00Ot5Je4yE7MfB8FgIEQ/UC+HNX1LWx9VcrMVEDc4Wi
         HWSvKUTieJsIjXr/lajrU9RoKMliJkSa6KG3Bgg9g07OopX04wiYB1qVsaZ+Tdy+RD8o
         V5fcXg7qgY8OBnmxbYdghFK3jG7wWdW+xYarcETezdp5Zki5nlji2haIMAovJbelNTlp
         KOsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281165; x=1796885965;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5x8Eb8rLGQ4gmLgdG7ONEUbTLqm1e4b7U1VgKiAP2qk=;
        b=TdX2/0/iTlSmMFn0nqlBTDklnnXJo1pwkHS5AkigZNW8jPB0Kn+4oi0NbTrDxlOr1+
         h4waneffu7RiPAtyRaE/vlkOHZxJG5jJe93r/szFc/zhq6iVHN3+oBy/xX7LsnPUPtRS
         cWm7z1sGhkg4k2bqamnje/xF1oIYHRvRpMaosUdxKxB3T6T6bfttrk+RRxTAqri/6SW2
         pEG0ZUF9sd9hkut3X+r467Cb42l1f6fhV4UM0VdsGmyqVulIG5I+8ECW46Cu+zXjy9f+
         6SrXkLzVJ1S5vqLWmmYSvdcvKbxi99NiZg7FdHhOKYBHZAO6/qIpyrJJiu8l7SEZxNka
         eugg==
X-Forwarded-Encrypted: i=1; AL+hErGGbahWjwY74BwsFqCH73i9I9YFc5h4MlhAR/BJcsrhQrXHsH6jBLnJX9DW6vsrtPM0KkE5uR0uBF5vvlcg@vger.kernel.org
X-Gm-Message-State: APuU4Z+Jijdbg77HOopmKee+c6mHf5y8GxY5MV1MekcsfQdqRJVBWMjw
	I09PQRePFYVgGvhPKFq+SLy9SL23FQYDg1Z63NN/aWbqflQmizd6Ej4wmkhFURldIDi7mT3vHH0
	qXcHR1bEyWOjzeUBvt/3mEy5MgoC4vTXrrer38v3FrW4HMy387N3g6J9I4MdZNoyeUIYt
X-Gm-Gg: AZFdTZfT+G6CIRwBmYo92H5Wbq5mg/kT17l8xvjoe9e478I9XGppkecciORaFP7I4Ur
	zJVcWRRxR9zLGXgQYd9r2RF7XfNV3ZLQALfRp3NncsiNfUzoPCOPD3ZKymcJ4cY2QB3Gxddhq9U
	QjfJaO/8GGDW6z5rOy3wgxy5n4FXhC9z0CtMFCHi36LbS3mGbU/1A0wcqyml/nFPVMOBonsvZHo
	v28Izv4cxTqVIXCSE1V4BTrUXUYAJbh+IF3se9qsXSZTAWUss9PoKb0L92scsvQerWvHqoR4JgY
	+f85q2VB6oRKxgiu6x6xkcFqHRe0Zp5ZtRwJbU+cICX4/2Hh0ZDUSu3MpCkWoZauFn1Tg0MBSQw
	SPkVmmpwxeEysf7MDKAqSM/hz/fm+9/KOMPtNgWlkSAmn2o3S9AGkk1tkM9Q6vl/uyIcFCADdZX
	8kIaWC4nc=
X-Received: by 2002:a17:90a:d2cf:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b41c8fed4bmr39798686a91.31.1796281165462;
        Wed, 02 Dec 2026 22:59:25 -0800 (PST)
X-Received: by 2002:a17:90a:d2cf:b0:3ac:9772:8da3 with SMTP id 98e67ed59e1d1-3b41c8fed4bmr39798672a91.31.1796281164928;
        Wed, 02 Dec 2026 22:59:24 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm2886842a91.7.2026.12.02.22.59.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:59:24 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: [PATCH v4 0/3] media: qcom: iris: Fix IRQ synchronization during
 power-off
Date: Thu, 03 Dec 2026 12:29:04 +0530
Message-Id: <20261203-fix-disable-irq-safely-v4-0-2774a9e036b2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADkTEWsC/3XNTQ7CIBAF4KsY1mJgSn9w5T2MC6CDYqpVRhuN6
 d0FjdGFZUHywuN7D0YYAxJbzh4s4hAo9McU1HzG3M4ct8hDmzIDAZUUQnEfbrwNZGyXnuKZk/H
 Y3bksLfhaQiOEZenzKWJqvuD15p3pavfoLlnLjV2gSx/vr+VB5t5npJ4aGSQXXJW1qrw2Glpc9
 USL89V0rj8cFulieWuAr5bOpAZJa1AWvmocoNcTWvGjgZjUiqyB12UlC62c/aON4/gEMu0v/3E
 BAAA=
X-Change-ID: 20261004-fix-disable-irq-safely-15b2f712800b
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Wangao Wang <wangao.wang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796281159; l=2577;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=Lu7eIG02aH5Z6uDk9HEsD3TJrVp47G9GrE9kMjZVONI=;
 b=79MAjAAU/QliBQEGjNJTfHzXicqnAn6SWc5l6CtCv+DH5GDeT7Aq5DVb7qKWLUmW472m1b2j4
 UTuQElQaXysB3CfSyq9M3+EZk0vYWuGkoEAub9lwcwrBEQWeGmbT9J+
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11134e cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=P87UKV2BOb1Sjn_7k30A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX4FG5nsf2xAPA
 tWs12e2KeUGHMg8lNQLfwWz4A017+QvTsPVTuJJvGzZWFUP5TR1yNQKsoLUl0ZTf0pNpt+KZBXw
 g6mtaZkapDsfvCwa5x+bVXCO1snowWcwcA+llwx0i9wFW/9hrQZiHMx4+ykuaCKs1RxW5aTJW6r
 rWtMX+h3gvpO929us6DaO5mJ4oME5vqg1bqTmdZrjuf1DKFTfrGTfqolWmJsOUSQbj8iIE4lPl9
 0Bm7ktWfz+DZMjnC6uUztk0mR1iLeuuTeYMZ9kopmikn8RuHgZ33oYUkCw/kOqnbyQpljBejtDW
 E+c0YkJGUYhg8mG9umnnQH8L40tTFptC9wDJe5fJ0c3jalbk/ipmJ0ZX/6F8q4ZIEgt2UWV5+mg
 goi4efgr1JxQCn8LDKo2oUuHqQTPId5RWjEmwmtnajDB+LihFB3ux0YxSxaJ3ZGPVXBpPg5ZQyd
 r5Dfxc9QBWNeO8oXt3w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX8wA9Z93as9Ae
 zDsEuRFTAqnC3ViXWbPI57/R3u20iCJPf7smHHQIACDgLVIzJbFZG4wsfXvRXBUFRQItMJa+017
 OSdOwWrdNpyhsoDz2OfQOWWlY3cjk0A=
X-Proofpoint-GUID: RP3OLZRZbrtZVSIz5Wedwq9FeZpR1vDc
X-Proofpoint-ORIG-GUID: RP3OLZRZbrtZVSIz5Wedwq9FeZpR1vDc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

Commit b9c2215bdedc9c ("media: qcom: iris: use disable_irq() during
power-off") changed the VPU power-off sequence to use disable_irq()
instead of disable_irq_nosync(). This was intended to stop a queued
threaded IRQ handler from accessing the hardware after power-off.

However, iris_vpu_power_off() is called with core->lock held, and the
threaded IRQ handler (iris_hfi_isr_handler()) takes this same lock. If
the handler is queued when power-off begins, disable_irq() blocks
waiting for the handler, while the handler blocks waiting for
core->lock. This results in a deadlock.

This series reverts the commit that introduced the deadlock and fixes
the IRQ handling around power-off. It keeps the IRQ disable depth
balanced across power-off and power-on, and makes sure a handler queued
around power-off does not access the registers of powered-off hardware.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v4:
- Masked the watchdog interrupt instead of disabling the IRQ (Bryan)
- Dropped the wdt_irq_disabled and powered flags (Bryan)
- Updated the commit descriptions
- Link to v3: https://patch.msgid.link/20261120-fix-disable-irq-safely-v3-0-82f9561394cb@oss.qualcomm.com

Changes in v3:
- Used IRQF_ONESHOT and dropped the manual IRQ disable/enable (Bryan)
- Avoided the irq_disabling flag, waitqueue and unlock of core->lock during power-off
- Skipped the register access once the hardware is powered off
- Link to v2: https://patch.msgid.link/20261111-fix-disable-irq-safely-v2-0-8e13f68c2ef9@oss.qualcomm.com

Changes in v2:
- Added new patch to handle the irq depth
- Link to v1: https://patch.msgid.link/20261007-fix-disable-irq-safely-v1-0-45746f9a92de@oss.qualcomm.com

---
Vishnu Reddy (3):
      Revert "media: qcom: iris: use disable_irq() during power-off"
      media: qcom: iris: Fix IRQ disable depth imbalance on watchdog interrupt
      media: qcom: iris: Skip register access in IRQ handler after power-off

 drivers/media/platform/qcom/iris/iris_hfi_common.c | 25 +++++++++++++---------
 drivers/media/platform/qcom/iris/iris_hfi_common.h |  1 -
 drivers/media/platform/qcom/iris/iris_probe.c      |  5 +++--
 drivers/media/platform/qcom/iris/iris_vpu_common.c | 13 +++++++++--
 drivers/media/platform/qcom/iris/iris_vpu_common.h |  1 +
 5 files changed, 30 insertions(+), 15 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261004-fix-disable-irq-safely-15b2f712800b

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

