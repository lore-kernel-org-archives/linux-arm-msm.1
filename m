Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585297;
	b=pjZ2eTP4MreOCYeIyCAxbss81Ja37yBBncal00pf8AoKe3Uyzuw57dMtbbSLriwiCU5h
	 EYPCS1nIrWLmmCyUO98AzzVCQUKvi+q5Oa//xoqYFd+qDzwXJWaI6Lp6/h3Ek15HPDJCi
	 R4/IDpU+A7uX9xAt6W+FAmKccGAwz2lQ3wCU9Xw4VxGi/rnZlAVKYYxKzj0LzZnI56KBK
	 S/wNYMuWcKgHv24+ZVP/s3A1rHttQQjCCYFxA7sGBgrxGYgp/ZPQJ7IpWoyhoUvZV+She
	 D0TX0XHoYcnJZA31mFNw1Wkq6Erv27NLvzYkuP8HGTUHQyUHW6yTUiC5Q6+EZXcz9aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J2qGE54g9upAXJS54nfWPETgS0H1Vkmew/KzNpyPSIE=;
	b=ehhGbd/AITdLjb2JRyHcYrXKgc44z48aYB8cBKEpHK4ZX6KuJZzWb4F4u2wQtkbnD8xr
	 W0ht00jP7x69nLTGsjq5OZyvqrtyBF5eM9caRBRbvz/NzdIl+SRcyzBsKDGACa75lHEHk
	 NK5Mv45wcAjNNWdVSXQYBMo0gB+w8nPRBTk87nFxRgOfTiXd/kWV7dLCIlkOuSOn1doYK
	 d0vxDKCZ3h8IZiL6K6DYZMXKT8v3HGsWFr1szlfi/OiA7mRjDrJp73Ds0mqzdDWOoX+8T
	 No+MFkHE0iHJLst/YDaRzE4mm/M/ue+nW/QYvKqqKeqtnF6dLtzpc9XR8dXP4BO7a+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fZDW6D7n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dayqWDbT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CED606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fZDW6D7n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dayqWDbT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5xF1844725
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:14:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=J2qGE54g9upAXJS54nfWPE
	TgS0H1Vkmew/KzNpyPSIE=; b=fZDW6D7nudVY+5dHwPD9gzPq2rltJVgUfbJH3X
	se5dWkqOBSRRN9V40g7FpGEsP9JMpUIfsyoX7cNNLteOYDPdmvSfXoPw1Fzy87ie
	XSffowC2+Y2jxuRZznTSx1AdOEsNKAgDHBr7XDlheX88jU+RRIrKmBX3r4Obmy/i
	FS64yZopuHJt/IhZd8ii17lLw/0JJsmVPoo1q1uZFg9N4Q0fqGYUeMQWMbDIG/7Z
	G2MccNksZg0UtMiNHDHjpDr5R/NJkl8Zfa3kh/vljBEN8CE2Vy0ErKVCtRq40piU
	xBsZJWQSvGwWyz3DmePT/3qI4qg619d149JT4HwMmeIDqIaA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0pty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:14:55 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93cb7f9bb86so367199485a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585295; x=1798190095; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J2qGE54g9upAXJS54nfWPETgS0H1Vkmew/KzNpyPSIE=;
        b=dayqWDbTnlHtWLA7eSAoDWkogJmEQ2C6tG3YmZx2/EW2JZRKNyJu3PIFIRHY8UJ3j5
         7bQI9F9qsG3hKM/rfmHJR745EJvEmhuZfAp+4iTP/vmSMJ2nuLBt5qAIacIRw8mMizGH
         2Mo2z5Gu1JdwXa8+izR5wTn3lHVbbcZigDTngjBbef3g9eXBIjpq7x3Fu5gJ2pGEet+X
         QxcmBqR8okMxoJhY+tBbrrYM7uwy0lAZn0v5o8Y8/UGlfrJf4WcykgHHKFA8ZR/D7dBV
         9RDYqcQA2NuDc6w9T4Zd9LIpZJLLSkowpIRYqyXRF+ypdlNA2QIQuYwzslw8vdQwpZPD
         Ijow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585295; x=1798190095;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J2qGE54g9upAXJS54nfWPETgS0H1Vkmew/KzNpyPSIE=;
        b=Na26+f8wvX8/9x01iy4T9KgwgIcALGFJEHZxkI/8Uq/VhgKmOhh8WHSFRTlVoNNGJ8
         bVQALM10lvdyVVrpOdtauOUkFOfMXLuhMgrwJ8evjuz6jgpaA6m0wNA6mnmkfKvzvSDz
         vL280K7njsKBr5znsOVKWdaOMYRwZ/aLldbdOFBxabECEQJ4g2dqyvDYIlBdN3Vxt6Yd
         pJVVCZ9Yg7aYpy46EGNNykJ27LMXxytITUYtMZDATKwTmUl0reX4BcKpM9RNsUqUrkAE
         banxE1Z4lPPVDDS0l3jJrniKvqfJjxBFLD8b7ze0alLtLjJTUfsw3oPG2v8mTVflHtOR
         AwKA==
X-Forwarded-Encrypted: i=1; AL+hErGBXlT0YiuqYteat2U3RWtl7r4OVukWnjuuAMImOqkFOT2LsueufeZVo1ZN9h9XhlK8xsiFDZlOW1nDPmwM@vger.kernel.org
X-Gm-Message-State: AB4q+uGxWdOVGhv/KLKpl9ltknmfQy7xZqfHoQwzHTOslNAp0irhQ4FI
	gOpnSwFHH0wPR2cQgWRflf8eobi1vaxq/GvqwyuG9idkA12UJ5ylqN0WKjN/s19ZJ3cSsefV5xB
	9M4WjyHUf1lbNdqN89OgjQvtbqer0rWLgy+G7EuDQF2A3AWI+YW2H7t+omBb/Nz4x3/he
X-Gm-Gg: AZFdTZdg30BKPGGwQXRzDYXvR8ipKW4ea1OOdxb7lp0zCGxGN+x1b8yhQVnTrrAgJMg
	zWn0IIQUpste1JI3Ppjod4v2B06M2vIdHOg52JuQg8p15s7TwEGwCMsvsZRXbOKyb9KGVILI+BM
	7SYNO15UvMbbP7KHWWCilMnXpw/IrV4b1WEtJRwy7aXwO+aS1jeP8Pg8alEhJlYLnQrQwQtRpfO
	lK/kEotTTaEV1QN5KDsUkSsv0G1JhzeKzeWK8FwflKWHsK20yPZwLsK6K9gsdFlkEsrJjnvKe5N
	s1wy02E4ouAROkAk2nZyt92hcQmRSR1Y308DifDeNsGQxCrSNEP5a8QFppZTjhMrk9IDwzT+EF9
	q/WDIHjL2+NZBnVGD5PHFL1+opkGNGquNcwjPCsiJuWcVFiuptTeTz7y409XhY8D63luB7l/kV/
	pOG6dj6Il4yinXZX26RwnaixSyqippv3nZINTC7D3RFLWgY2PzCTg=
X-Received: by 2002:a05:620a:28cb:b0:94c:9e64:a808 with SMTP id af79cd13be357-94f0e9791ffmr894054285a.5.1797585294752;
        Fri, 18 Dec 2026 01:14:54 -0800 (PST)
X-Received: by 2002:a05:620a:28cb:b0:94c:9e64:a808 with SMTP id af79cd13be357-94f0e9791ffmr894051385a.5.1797585294298;
        Fri, 18 Dec 2026 01:14:54 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm503403685a.15.2026.12.18.01.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:14:53 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH 0/2] media: qcom: camss: vfe: Fix out-of-bounds line lookup
 on stream-off
Date: Fri, 18 Dec 2026 17:14:37 +0800
Message-Id: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH35JGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3bK0VN20zArd5LRkoyQzU0NLE2NLJaDqgqJUoDDYpOjY2loAyUA
 DkFkAAAA=
X-Change-ID: 20261218-vfe-fix-cfc2b6519439
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585289; l=854;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=BFKb0cDriDctjFwIpZos0O372sfR2oQpLiepCdyQ48g=;
 b=p9HYuFzaaS332C4Ue4Z0bHbyuIDUA6782EA+yRPNC+//quTAUL6xlrsDLSz9bqH1aSedhGe9m
 Lc0Qm2CI3krCkleJcaueRfQi/lIikEHl+E0u4SYt8AvP078owZcj7ec
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: mQsIadFocq9hv52EY0fpyJMSth5rv-4n
X-Proofpoint-ORIG-GUID: mQsIadFocq9hv52EY0fpyJMSth5rv-4n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXwLUg80J9TC41
 RVuQTNwO9gDlIOgKM6BNABd9BcS9XkTNtgJmvo5VhOLS1Pv/FmONVFZX0XLweUfj/h46x1fNvX1
 nYtg3SrozQWnfVBkJKbdjVeXuPv6K8F9r22GaHItNRcWji0EBMRFplvqpH4PD46eG/InLZIYplT
 +Wl95WD8zLpLshO5irIklnieb4Q44onAgL3C2D4IHobbXEzcUC4bUP0K5dqFBWmGQ6M4B1Pe3PT
 nIe2lq1aeMwTpBS6gCcVuLuBZYOJR3CtZrBcDycZPhL5d+gZTK8V24jDfcAf3XaVbTrxQr1M57V
 uynIotIOt94cxt9+BpSaJdSvux5ZW1UC4xJiDMO8D4cFd9mw6EDCSEjeJJVn9E52cx5NVpb38Wd
 /Y2o1FYuQzwFeNA8UVlrsQ133Clippd1WJE0+h9cEO2z3a7FCdgI443sAf9ZAltvqiCwzmVXgmP
 l4A+qDDbaaL5T8KbZXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX2qwUlb+BQaJg
 ClLCbt9d4nqrYzzLLVyePXKHnYuI/PERNHWtzrx2tQ7gGxh5GIAXdY6FP+ZDpnIomZEDj7xGq32
 Epm6rIAOnLj/PQoMNv9d7uoLt94m+Lk=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24f98f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=xX_6fddLSoL7brW-6-AA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036

Both VFE buffer-done handlers index vfe->line[] with wm_output_map[wm]
before checking it against VFE_LINE_NONE, and before taking the lock
that vfe_put_output() clears that field under. A buffer-done IRQ
racing a stream-off reads -1 and indexes vfe->line[-1].

Split in two because the two sites need different stable depths.

---
Wenmeng Liu (2):
      media: qcom: camss: vfe: Fix out-of-bounds line lookup in buf_done
      media: qcom: camss: vfe-17x: Fix out-of-bounds line lookup in wm_done

 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 5 +++--
 drivers/media/platform/qcom/camss/camss-vfe.c     | 5 +++--
 2 files changed, 6 insertions(+), 4 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-vfe-fix-cfc2b6519439

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

