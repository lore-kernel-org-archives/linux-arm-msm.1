Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796486373;
	b=voGLXearAiG+ASWj7mr6XdBP0Z11XjGizqKPYOpzQxpuotGedvxoPW+GIILrBkw0NAQJ
	 uY+8AmiUoU7oZcZHfeY3seAjihoedbtKTA9SA8zAfUnWXuamw5bUCGcxGYoJzILnyXsi+
	 C/fe3/OSylkEXUHN4ffz5C9SrISgJMJNF9Mu8mi3PwSNbu85NtkscPMX7FAJJtwD8Ds9d
	 LU4wEdA7FKWNMS5RX3GZPJHy7MDBFUZu98xyQvgPpfuKubPJDQPe2ksrITq3xPgjbbLfO
	 hQwOTFUMbekwtF2/19OCQNts/FQEYnx+sTWoah29UGyMp42NRXX+9anhmq+2SI0eVbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796486373;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Lv/FXK/DPjhHSdbOxkjpLAh0Rj1rHfMq+JJkYagL/GI=;
	b=u2Zo4wK91JAKdOjPS2TSXcuA2Mwlirgslw58XgiRNm19mDX4AFQQLJnf6BfBaLoiX7/o
	 AG4HpU5m3RKYsho89FCa/tPQUpRIAE3KhQDQ96d5Cx4sAboctb7ik8OT3sBLAj9E7pInv
	 jT9cvKtLK8KQUkK0ypE3BrkT1oMeKEjNERh/4ZoEK/tR3GxiO55Vlq7MhjlERy4jr+To7
	 Y7o2tVU/WHlH8NBu/yszZmenoXyK4Z65Eo175XxEshe+3nOcvz2qN+W55+c8yPWfKy4iA
	 H4hqJtlwiq9H7lzf95vchtn8GYYNDyAbSpdJsMnN5KXX6MeVderEtndHsE12WgkPmHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mt0IOnXa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AqEOMAPP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4A4606A333
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 15:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD4A4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mt0IOnXa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AqEOMAPP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5D672i3498240
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 15:59:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Lv/FXK/DPjhHSdbOxkjpLA
	h0Rj1rHfMq+JJkYagL/GI=; b=mt0IOnXasyOBNApUNJLPvR2kD8DQda+FLbb20j
	KUOrPWFEPMyLBTExdS4K5cHoPn4UZIwqTYilWb3hPVeN12StT98aXNQcbVxLvEJq
	qKvLDe6ebq/+7BHwvbolrSJ3zC16Xn6Gv8qx+K4ViR2C83TjpciziOSP5UWpWaSi
	1DiLcMEP1OzRGgUiMbZbwXtxxHMER+7Uw0R2HQD/I/04UDmdiTjZTSW78nWfa8tz
	sFnVJf97AOE+C4SmkmIQQ3/j6sxosINeUN6WE7ftKk5R9YmaIgANSkBn+EYR3SuJ
	XgYWfCH/+rMziyzXsqA5AYLcXHIPLCw6h3f1xavxePVlw22g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr1ag3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 15:59:31 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so802820eec.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 07:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796486370; x=1797091170; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Lv/FXK/DPjhHSdbOxkjpLAh0Rj1rHfMq+JJkYagL/GI=;
        b=AqEOMAPPxION2HJWs5GKVxRt9WxyrFPq8v79oPU39c7cbyc/G6risK+yFjUhVURU4u
         K8Vd134CllrLwqQehnlWJxgJqQOuO+gQn6yHOkG6UaTHcA9Tq/jS4aNmJOsoHiYSGAbf
         PIsUn4V29K/c9jpZo44X4LSOWeJeybKB2a97My95IVq4IdyzjETOaK31tHoiBTcuHT7U
         1F3UUPkFwGBFuNuW2O45ou/Zsfl5bQ9+L1nS1MlRlGmueNUepn8oMr9VjerUNCgjHqJx
         FGr6fh5z3X0jXL5PZT9GUhgb/tUvRutp4APKJE9wPQ8F11VsINWUQyJBI75ekPRvoR5H
         hJ/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796486370; x=1797091170;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lv/FXK/DPjhHSdbOxkjpLAh0Rj1rHfMq+JJkYagL/GI=;
        b=ExaKx7cL38axs9gb7lDmsDzoHh88G2l9as9WNrRSix8hi87kDPY79NRlMM2axL8y/1
         BaLSmZSLbFAfzFPVdo6vLsFMo5CIZTiZFw9ss0UfIFQFT0KzWZ0DgNIpgfA+RFLEMYD9
         0TVWVDhHMWiWqylMewmVo5IKqMyf2ToePKgEY6g0v1oNZeTQo7yN9uVRCZNF0AmZK4te
         pimyhUyRe28v94ouOHr0y2LoxsEZdRpbdH6OQbtsdEmZ2eYbFz7aySm2n/5c3QtpWw7z
         wfkSxBJRksQPBD3i3n3voN9pptBToT5AMB3tAiALHT5KFZtN64YKiDqH+UotDnEF1/AN
         57eQ==
X-Forwarded-Encrypted: i=1; AL+hErGYi9mWiuYDDyGxgRubV+OPs5imbCIFMYPrxf1IgTDgEwsr73SarFvHY52lDwC6dccILxizo0kcrWOhfCjV@vger.kernel.org
X-Gm-Message-State: AB4q+uG6f6BYnFTYekOCoP2BAB5MvDAuPgR4MpkUxI0/D9sqavRMQQsF
	nQrCFBi+vFr3JAtRfWCEcO5/zCFvsDQM/IBlJzr+un0u8e+1bvPJD48qtska9FIwsSjur+9nGse
	eBRa7KA8UNEkRw7EuSr00NJ7PSS2SnHnRADrAy+VWHwJ7hj9lZq2kmPFE64cj5Bt34Ril
X-Gm-Gg: AZFdTZdI2ep7GIHCLCvE0whJN5XU6iQvYN4B0UyFsgwUCl3nYe/PMox5DoyQG4nO+pq
	emOprBo6O/A+xj8Sp6dvwXG+pEIm9BC2zx/SMSj28i4MYZzRwkHkgL0DYycXZ3d5j6as4SUBIRC
	LFkb8LDuMPvYyO3k4fbRVOciRmX3rdNUl3Mxgr2UbCLlOYhYoqlpT3bcmGgP95Z1Nplr48yHkyN
	kyE4DKTA38aGkzQIIIBPLG7Bgd7eZpOe/hWh/SVq1E45nwLTf4lVru7DK77qE9iVXtTfc+NMUrj
	+tTs3Ow7VMPAgwA5l6N9tEybW/2HCS+UcHbKddQ50hCf/ft/U7xDT+ixWkboCobgh2Ip8Gm/3KK
	lbOMkjGU/VJtWwTeqKgwoQ924Q3/DapDc/725g+Ywyr63HPrkKUTDhHpIN3ta4wvFObJpdO7g+L
	yyxbg=
X-Received: by 2002:a05:7300:cd9a:b0:386:b526:24d1 with SMTP id 5a478bee46e88-38752139bf8mr6711607eec.9.1796486370396;
        Sat, 05 Dec 2026 07:59:30 -0800 (PST)
X-Received: by 2002:a05:7300:cd9a:b0:386:b526:24d1 with SMTP id 5a478bee46e88-38752139bf8mr6711575eec.9.1796486369875;
        Sat, 05 Dec 2026 07:59:29 -0800 (PST)
Received: from hu-gkanala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm22107520eec.25.2026.12.05.07.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:59:29 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Subject: [PATCH 0/2] ASoC: SDCA: support hardware jack detection on WCD9378
Date: Sat, 05 Dec 2026 21:29:06 +0530
Message-Id: <20261205-b4-sdca-wcd9378-jack-v1-0-60ec9bff39ea@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMo0FGsC/yXMQQ6CQAxA0auQrm1CRxDxKsTFTKdAMUEzBTUh3
 N1Rl2/x/wYmScXgUmyQ5Kmm9zmDDgXw6OdBUGM2uNKdyJU1hgotsscXx/bYnHHyfEPXSqgbTxV
 RDzl9JOn1/dt2179tDZPw8n3Bvn8AqxPRpngAAAA=
X-Change-ID: 20261205-b4-sdca-wcd9378-jack-29eb57a1411f
To: Charles Keepax <ckeepax@opensource.cirrus.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-arm-msm@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: 69L1SCm4bBZ9RcZICRkdB8am1ejONSPV
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b1434e3 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=nC9mk57h02qFJVQS--oA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA2MyBTYWx0ZWRfX4oYw6FU7MT35
 8bfah2I/r375jfTkbo6gUDYjeTr8qxrH1TkfYWRJ6cjsLYEl7bJMM0DkbUCFzRAU2VivpukpJGm
 Uwdn5gKn9RUleLQ+tBjWdBCZiSHeY6s+lO83Ahjey2ki5Q0WwdzN1ETbU9UuNdFmZkAL1vJBflM
 MYhncmf+TZ44v4sLwAcPobf2obcrsjbch0G3JZJKkGsV2Ptd25iJRW31jEvKsjgDEaUN5klC2VS
 Tn4gkuUfTgqo1BypmOopp2ZInHO6ONf/KXuy5KjBIPWr+n8s4keYT+CfXaaUzaD2KWXEWBQQCzw
 rloVYHWwV3LTkX5K/8kS5bppAGLh2DLzXQP0Okm9SQYHqjz4MfOpZERRRaFu9yYzhWUjsZVYqal
 jGGhF2LQSEOkj3WJaEOv2OuKJ2VFv4bQGOy/ErjFhNCROG7KP1VbHXU2EI+xXfqDsR6PHu+8tO0
 79VgrkEP2vJmbmtx9QA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA2MyBTYWx0ZWRfX/OFqVagYt4Oa
 q7eof4DVSdo5JEgAa5VqNc4OSaiYlLPd6GKUDdpU8n+86eeHqVCtC2UvFeTbp3MoZ0KaoSkZ5hx
 Oc/T59AuegCO8GI26uEoGrW4bQZxy30=
X-Proofpoint-GUID: 69L1SCm4bBZ9RcZICRkdB8am1ejONSPV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050063

The SDCA class driver arms a Function's jack detection from its static
init_table, which suits parts whose detection hardware is safe to leave
enabled as soon as the device is configured. The WCD9378 is not one of
them: enabling its mechanical detector before the machine driver has
registered the jack raises a detection interrupt that cannot be
reported while the sound card probe is still deferred, and the detector
must be re-armed for the opposite transition direction after every
event.

Patch 1 adds two optional sdca_class_ops hooks for this. set_jack runs
from the class function driver's .set_jack just before the jack is
registered; post_jack_irq_process runs on every jack interrupt, after
the status has been read and before it is applied. Both default to
NULL, so nothing changes for parts that do not need them. The patch
also adds a back-pointer from sdca_interrupt_info to the device-level
sdca_class_drv: sdca_jack_process() runs at Function level and had no
typed route to the device's ops, and reading drvdata back as an
sdca_class_drv only works while that member happens to sit first in the
codec's private struct.

Patch 2 implements both hooks in the WCD9378 driver to enable GE 35
DETECTED_MODE detection, and clears the part's SDCA_CASCADE bit from
its SoundWire interrupt callback. That bit is specified as the
read-only OR of the SDCA interrupt status bits, so the bus driver never
writes it, but on this part it latches: left asserted it holds
SCP_INT1.PORT_0 set and the peripheral never leaves ALERT.

Tested on a Glymur CRD: headset insert and removal are reported during
playback, and an accessory present at boot is reported without waiting
for a transition.

Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
Gopi Chandra Sekhar Reddy Kanala (2):
      ASoC: SDCA: add jack ops hooks
      ASoC: codecs: wcd9378-sdca: enable MBHC jack-detect (GE 35) interrupt

 include/sound/sdca_class.h           |  13 +++
 include/sound/sdca_interrupts.h      |   8 ++
 sound/soc/codecs/wcd9378-sdca.c      | 155 ++++++++++++++++++++++++++++++-----
 sound/soc/codecs/wcd9378-sdca.h      |   2 +
 sound/soc/codecs/wcd9378-sdw.c       |   3 +-
 sound/soc/sdca/sdca_class.c          |   2 +
 sound/soc/sdca/sdca_class_function.c |   8 ++
 sound/soc/sdca/sdca_interrupts.c     |   4 +-
 sound/soc/sdca/sdca_jack.c           |  10 +++
 9 files changed, 181 insertions(+), 24 deletions(-)
---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261205-b4-sdca-wcd9378-jack-29eb57a1411f

Best regards,
--  
Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>

