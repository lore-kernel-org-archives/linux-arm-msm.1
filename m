Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327384;
	b=NW9K/4MxwUGQ2O3qFac1Blg7JCPJmfYspVd+yfjG5FIhtvXLh2VybCxsf8tZhtHrcrdz
	 CervNl6+xD/XauA9itZSGmfr68kcPLJIqAwpoU97SYDRN7SdhVRJ1Ji1QcwQ+ittTkP+4
	 yNnu84XtLwoiv3F+eRd2uBXM+I4L4z609Ex+xA8pnaL0iQBgJL/ZqgjCNOoXOEH4h5/qp
	 zDN+OjEhoXiCD76lXI4DB/ybwMb5ngoieW6lCCiH3cevLAVp7y7dI+5lVbDkS0gAvnZPi
	 84ZbsrwrIJgHwrVnI2ABKfydOaq9bTaSSAW0YxP4cMybrsN8e4mEipA6GHlV+nTkP8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bqDDTNukbc=;
	b=Gt0gHI6r+pRQ9Y6nnO83+WGMJDZhVP8N39Hg5c02FQtKoe5yq0aEZ7Wfssx7gu5kX48b
	 QUjO++x1oD5hBOEiLskdEpUTxPA2r1KPlYdQPIgt0wivZozV9NRkmPObQODB4RtmNJO58
	 AMDcWR18ekHI/hZHtmwKrcdiCR9E2L8lTuRVMl3oUrFAK1cX6VvdSAxLb0Vbe9P7elnzP
	 BrBoGLQwkgemzuxWJvqDzt8ankIl+QtdaaubvbEc7hPNrVRfOfpvoZxVUYlOGcblphhkn
	 LEXTCf3A84Y/BtDUBXxQr6n5C4VZF9/9ta+Id/CyUvQ/tF2XzNttd/TfQ2dCM0sosyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UMBdb/pQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pi/qdj5l";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C17606A324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C17606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UMBdb/pQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pi/qdj5l
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF96CjY2933542
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bq
	DDTNukbc=; b=UMBdb/pQZWvSdJZqv7SJREnguPLMGCNMptsv6zxSNICQ70Vytzp
	W3kpQDnRJ/tgE9CMU2K0xKewzH8z+KMB0WBMJ+WBj+5nDHgAFp0KyJE9Tqck9LlZ
	V2dDFJmNwVxQXLyQX6HCq26u7ESb26XgHHpw5d7Gu01KvVW+hzqZLl48wmsHPbMT
	V7zH0+4uKXU9cuy7wI88izdkUY9mdq4IBOKtUSxmAEsP0DCMVtbqZAB/W1zMvNWk
	0YXdjkUzmx+8b+IAIvv+HFrtu2vU2LtlKVmyNm65T1ikQLir5xBURYJIpaJ0zVRK
	UEID3eLPOzLYBKpAUOAvEubYfOxbHM+ShYA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51ehh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:22 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2c0e6653so112903085a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327382; x=1797932182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bqDDTNukbc=;
        b=Pi/qdj5lMHog2+nK0wOLGcNsmetktEfT2CYpIDlt/zYW8PkynzZqO6SGMYaCEN6gb4
         7tq0nYwtfSpiyizXCO9BVTK1AcXsg7iG+8Eh9AJaFWxwapt0B+fIY97EjIXI9uiayw02
         0xuMg8Dp0W5WdVc18iXAq8AJzD+DcWQq1Lb8iR5h4EYR2rDhLK6mGVqjyqvRc9SkTI9V
         /efv8GPDr26vaVhATsNhF3phTaL26lLrdT2bcGaYcjxofP8RNK472VEM1qqYxSyaY+Gk
         dxIp4TNHGN4Ilrzf4GO8GGBfNfQyVuiIi/+dCXXe31pxGP2BZQQTc6j+t6401wOiiIr3
         LbfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327382; x=1797932182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bqDDTNukbc=;
        b=gse2zMhiTlXXbWJ/OWGVUbZqlGyUPiQbkTDfcJQWs5WagLN2BP1je4dTgjbjw+Ek41
         pKk7UwC1yesUhLRoI/8UGT+dM9fb764VZRkY+TZ6yrHzsWamTmm1nyDk+VdxA//oGhnX
         WCz59sfjjfNEOAaDHy4oNy20bTTTqXVGvAPvxgLY6SEl1wfI7n1B9ZkUI7fDsEmsQJjV
         iKewK9hdIT7GlDr4IHbydQj7KPKO1d6KbwaANgW93Tgp1nALP3ZY/SZyQ6mRHtR8Jt/2
         mrsoRe/ECvwxz9cXmDYIdALZKa1OZLqBcT4RRTtX0w70VvTPp7dwd8J58KcG1aFqhPzU
         sYNg==
X-Gm-Message-State: APuU4Z+oikiDBzI+zlkjBXtB/KZsjP8KyiMzQ+r5NWevVr5P19Ybl+A1
	GtNhfGZZIh33mSZ/ijErUNWK4FbFwTO4zRbAuRcgbzBLgV95LlzXRKBRqFUCUPPcacatRqwIOKL
	Q74K7tocU7VLTlwU8KSbsv6WgsZAncwAp1yO13TiM8/6ykbI1Wrq8vzT4LZxiMrON25za
X-Gm-Gg: AZFdTZdUIXGUqf6Oiv2gnlRKy3+bongDkFbj68k6y3EVXZ3aRIy7bLvELyYqBaVBwMC
	Xxh6IWD2/r41DDGYbbn8sP0CyCDWcc2rQADfw287DaDmH6Yxeii+D5WAmcdN4WJ+6rbzozR61PV
	ussVs3+K6LSMIaWJmw9gwl4kffwxTrecE2tDlXxNqty5eNW+NACCWbANEFJ6gzI/RaUQb98nL/A
	q29VjFyuxy9fyHco6Q+qDOM/8LgTYHxkEFrA5rBrBXD8v6Kl4bolm2RswjitAKAlez86ylOm4xf
	6i6Jlyigb/oEC9hs4X0I+3fcoxlPf9cNG/MV2AEKfVSRbA0kESXWkSGwFhI8DtgKEMhJumbIuaS
	VyXqj8Tigv7ngPtiIHJi/ekc+pK2J3IWuKxA65gTnqHKA7i5UGBQpw/8G0wuaPxMObVY3a/XsVw
	==
X-Received: by 2002:a05:622b:1c3:20b0:560:36bf:21a4 with SMTP id d75a77b69052e-56036bf3af7mr1977591cf.0.1797327382420;
        Tue, 15 Dec 2026 01:36:22 -0800 (PST)
X-Received: by 2002:a05:622b:1c3:20b0:560:36bf:21a4 with SMTP id d75a77b69052e-56036bf3af7mr1977421cf.0.1797327381968;
        Tue, 15 Dec 2026 01:36:21 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d72bbsm37022966b.83.2026.12.15.01.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:36:20 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 0/2] interconnect: core: Add an optional commit callback
Date: Tue, 15 Dec 2026 11:36:18 +0200
Message-Id: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b210a17 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=KPoYOrkJ_P--I5ze_6UA:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX+o6bcq9UoGn6
 Fro8fpQrgeaMqYX9dZQ/WhHXEA3jSdWmuc0CjpfV+H8sLSr8zdCtYGTC2lfPUDqqHmJlCQDjVZI
 6Lda4hs+tvvC/ZqVrfv3L4SvOuVUkMEx5SoLn1vLSIpeHTZ4gXNqJe5aixEDabcaocVmRO+OCjX
 oum/DowuCdMNsfMRaheFyr8pmUB2vGfjo/tLxSIpaKPtnWEo4Z4hUrBW5MvN+5rk0UnZQDZBgZw
 nH6/FY0wQMen3D5o4jRgZa7mUq69gCYF9Wl5SsvBOTWVSZ6m4HRiKvogoMW2dWLKvXgp8AgnMHh
 VlHvPqGaHBxIFX9xpFQ7faKMzeyVD5YvyndXabxuR3s+5fuhtcQvZNZX7VN+YTJQfr0GSPIVvv+
 VRoaD0WHrYMIKMAgNWTzw21VXE3MXzCA82GFi8CMT0pJnZNZqVDJxDY1GUDD6mDC+461WbITxoX
 xzJD9EfQFxMtHUctVxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX9tkpjvLOX4ic
 QSWMRAcHU5H/I0uT5OdLohNlOxhy8Z+dCTYLsoSvS/OZ4DDDFqy3roczMctqPQO6WuUX5uf1BA4
 RIUR/Kog6PoiFYLtpiv36daVBnPyAiY=
X-Proofpoint-ORIG-GUID: ulhpwd2jSuawnqM6ubRM0QQ7_9acoLdM
X-Proofpoint-GUID: ulhpwd2jSuawnqM6ubRM0QQ7_9acoLdM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

Some interconnect providers scale clocks or power rails to follow the
bandwidth votes. Today they can do this only from set(), which is
called with icc_bw_lock held. This lock may be taken during memory
reclaim, so a call into the clk or OPP framework from set() is not
safe.

This series lets a provider split the work in two steps. set() still
records the new state under icc_bw_lock. A new optional commit()
callback applies it later, without icc_bw_lock held. Providers without
commit() work as before.

Patch 1 adds commit() and the locking around it.
Patch 2 lets a provider with commit() leave set() unset.

Validation:
- Built for arm64 with W=1 and sparse, each patch on its own.
- Tested on RB5 (SM8250) and RB3 Gen2 (QCS6490) with lockdep enabled.
  The test used a provider with commit() and no set(), together with
  the other interconnect providers of these boards. Camera and JPEG
  tests and an interconnect stress test passed. Lockdep did not report
  any problem.

Atanas Filipov (2):
  interconnect: core: Add an optional commit callback
  interconnect: core: Make set() optional for providers with commit()

 drivers/interconnect/core.c           | 98 +++++++++++++++++++++++++--
 include/linux/interconnect-provider.h | 11 ++-
 2 files changed, 103 insertions(+), 6 deletions(-)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.34.1

