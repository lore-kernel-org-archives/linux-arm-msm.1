Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796966898;
	b=qpBq4Avdyolqd4bYsP7gwSE6+Bs5b+qBNGM40yXDkpi8vKT9DcOYA2ekJ2dRYyKucAaS
	 LAigc9INGa4VOWaIlCyJzkj0+Qm2WsLByECrR3tx0mw0leBoBSLqjFLTX0SfKZgFaats4
	 jfHvjgaxmzu9VBv1MYz2/MvDEkP5NxPRxdaKk8bPvhLZd9VUE0v6k9Em38j9T8edsPMoI
	 rEYlBKjHo/As3gz55cotfVRlXkoAXmQIIiQEjm4MWGDDzRnu2XJHs49usZeJjXDiF2cGh
	 feu85NHrw5omKcGn5AWtZ7E5JWHu/4SwZGDizB5+qMeN/r3cQ7QvBGeZk5N796loGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796966898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WRK0C09fQEdchOw01izdoXAQ/XcSxO0Do14wrRfDh58=;
	b=QE709fURiYHRvJsV1SC5GpmD+9oUBS8kiqZdQNqSS6GWeJ9Z8ZpCuLJawM/i7tMEnQgC
	 icauG1gvFtZ8zY5AogIhV4D48HJyWKMOT/QhQnJusnMmal0kCKGKqINnfkqXRsP0BYQFY
	 7qeCAHu5qweppdejtRxxjleLbsCJFWQ7KAH/+3uer0KfxtcIVVJyC6/+4Bo1W37oo6KcA
	 1OMyAGJrkR7bvtUyAKz3gO5HpDi/CRwmWRWeIVSBHC/G5jcLqzzKIWddqnq+zhdLVSa2a
	 Bxh6IDYPPL1nbCRNkoN4qsTBlFTq5RatmlZZN5G6s7/tugCXNOdQkVGENT6y/UFtI5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9KUs5aB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvlolidS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B94606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j9KUs5aB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OvlolidS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uJGH368669
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:28:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=WRK0C09fQEdchOw01izdoXAQ/XcSxO0Do14
	wrRfDh58=; b=j9KUs5aBcQy9u6sMDXSvsRxqSe03Bv6BnhC4JSNDMVstpnB/4gq
	69YsS39JTWnI4G4sUUuAO3IXUy3JBD+Cj9/8NfQbQIBPYMh05kpfhPs/okYduFwp
	MwM5yEzwTrEHCFZdHm9fXjeqZucrJTzJmzS35qR3cHj+OB+rYoSIDHTWfgk4cyql
	N3rr4mpvufDNvmTAkXnU9VDgn32oUcQoXp8ujbfn9qLZHAznwRb+F2xhioMdf36/
	3M7cKe0kMVBgUCSLcf2iV8hxfhcDq+RD2dCA113ICNcdcV20cJ/0NH9kV+zuf8e5
	wFsSvkaRuVj/veUJMqhZ15pAC5udJ3A4Dsg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp8x2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:28:16 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f9631cso8466955ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 21:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796966895; x=1797571695; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WRK0C09fQEdchOw01izdoXAQ/XcSxO0Do14wrRfDh58=;
        b=OvlolidSQmTjGj6sVkq1xPXnLFa1KZYiR1NbYK6VAMy2YSUUPF699vvCdHtTtctsKM
         Yo33/IwEVU4j7mAGpG+jqyACbk/6rUsIZeeKXbHVF4TOhdbsecndsfM4g5mTgPi/EdoH
         ZWeJHAZGRZEh/wEmsKJuW6/gORhuahOoF+3cnWpqYcpnC0CTc1fJwzEbF2DiZrlARw6H
         dqIgXbMqzD6n2AApT7VHMdIflIWfxjG7SoQvnFVSespyZUaKncJCRIRBd2bQd2mOSCXx
         xyeHWEoWRSyXOSb6rV0UM5IdFSkntYSnfw6+qC97XKx7r4j1lSDOVkHXpOfG+yYvM/5k
         pwfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796966895; x=1797571695;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WRK0C09fQEdchOw01izdoXAQ/XcSxO0Do14wrRfDh58=;
        b=XTklgjv9CqoBx6RNdKaulwW83wkUMMH7KEKuoQzgWS8pBQU7qQyHA1R6eN5HqwRfIu
         ZkR0qDv61em6ugLCYxdFfMZJGmwKHrDVnzkQ7ZcLlASGt1CynAh7Ifz6t1Tes0uD0aVS
         dZAPooD9WtYz5gb5JncPOGlWUYdSAsMF9rVR7HrTKwGAwpR7OECENznRObIfGdg15uLT
         saEAPsv8H4V4uWRMCA5/BHoD4B96Lh+BKqn1rSM+1erfYnZM19IdJtaiZEnJ8RBGEFiK
         oj+RSVuEpmMR3rqwLnPAfbk/N7GKLfwTtAXVCpm3sYC1SX6Y9XFawxVRI0YkfWlmdtRZ
         DZ8w==
X-Forwarded-Encrypted: i=1; AL+hErFQRxR5RdOJK/EDU+5QCMgXWUMp0qs2znZ1Wv0K71OMfQzs/QSAN/1mx4WKQuh3UJTJbNXWC2KnVjWeyqQW@vger.kernel.org
X-Gm-Message-State: AB4q+uG6I/n4NCwHpwugetFiinzKJD6PcRjeanXTQl2MG8tp/6xaD74b
	ujmsBwYFjaNLJ+W/qBtqjr2Iiy9gjhGWFjgn2P1RjS5xPKhZzvhwHhs2gWGB53iQTeszsuDKSCE
	4cuuIIIkdf1yN0flYEtrEGh25qgP7shTEHNaMcY+IqxsY/ezWuCkHqEgdP8L4y1DR5mQz
X-Gm-Gg: AZFdTZeJZVpFxZIvo8WM42kIPOHPK+4Z5wCbch6kNHfQU4BjHfD7iTsbdQHKTMsrfw9
	raANCjPYfJs8EhZVXMkITCujQz0NSDlvVN+Ml1cUEM1KYG0NaeQYjxuGER4S6or8CiNKV9+r4C5
	JJOVSMQhxnT/MxNXZ32xwzfZCoHnO024BYNRVNGWmrVqzISOFUJY06fl+gxT9D1vrJ96sBYSdju
	t7O+36VEEhmszIR7H76d3Qlbwu5SLFrDbhAczj/TFAbOqGGknF6y34sE4uLRpOYxZkIFWE8TO+k
	awOH3S7F7mwYoE0v+jkBRqRsNuGOMivlGWlVVdtnvuawoD/lu9CY4ykwOYp2vskWoHv8xKq/RqK
	PtCzeKnCveIXvVfyQmL0+pZds10QFIWAwYsygMgU9bIOvNt40lKQYT3q4NmaLiuQH0dJAgXsl7s
	2jdr25xw1Cyu8+jKKFO4WVP33dcvKBx2ykX0/7uA==
X-Received: by 2002:a17:903:19c8:b0:2e9:b7ca:cd5e with SMTP id d9443c01a7336-2f47bb194f7mr17067555ad.62.1796966894625;
        Thu, 10 Dec 2026 21:28:14 -0800 (PST)
X-Received: by 2002:a17:903:19c8:b0:2e9:b7ca:cd5e with SMTP id d9443c01a7336-2f47bb194f7mr17067345ad.62.1796966894173;
        Thu, 10 Dec 2026 21:28:14 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d990914sm7769035ad.27.2026.12.10.21.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:28:13 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com
Cc: sibi.sankar@oss.qualcomm.com, swboyd@chromium.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] remoteproc: qcom_q6v5_mss: Release the QMP handle on probe failure
Date: Thu, 10 Dec 2026 21:28:10 -0800
Message-Id: <20261211052810.4075264-1-gopikrishna.garmidi@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX73QhVkgmhyWj
 5fIJA2ITo4zjjD60jR78QSVPCj12HRPBLPdfHdEsv9SAQE7+33aYC5uM+UlozI2zz0KrWRGsGkS
 3I3A0/ik8I2aXU+MVybj0Q54eDWMCGA=
X-Proofpoint-GUID: oAs77bsTOPfm8kJLG7AJLA_QegcBvrAK
X-Proofpoint-ORIG-GUID: oAs77bsTOPfm8kJLG7AJLA_QegcBvrAK
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1b89f0 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=_OlFNElW-vjv4vAap0MA:9 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX79P0rPzsE+8Z
 PKTQrz3y2RthlueqiJhFoVpxIzjQnBZLtOtwkdDiRDX/VZkmGFbcqnsvK7SGjGEqhZ+IS049GOd
 z6X4OsBQ+ROxBiOdbGoHTk2rkEtUSA3y7C0BGhRHGOL3s7wMmaOBtkWE7DuTQx1Iky86baJRRGe
 vZjcowYE3NjBg6qtIibmtTmzKjgxDrv4bMLeYlnHXp1prWxyvSoyXDpppyBZlYrn2mrQOvTwo7o
 Hf3dwMazEFrJ2OAWne6sVOnLWwimAT9XgvPLA+C2OFgbsTfF3Oo4+v0m5ymrGB9bHweLhoxOu1S
 6laCJ7XyusX5t4ScEvzILqbyhmY6NOCupjkcU4Pzr/Kk5v+rPLzY7zsWQErSaBHs4M/Z5urNBzh
 +dpafy2/fF5cr2+7PatdnqcMkcnvocwPM2NBctyw6NW64THJDF9RqpP6BUj0srDehdSSYKSvuQ0
 +3drsxfzKVRkdooUF0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021

q6v5_probe() calls qcom_q6v5_init(), which takes a reference on the AOSS
QMP device with qmp_get(). The reference is dropped by
qcom_q6v5_deinit(), which only q6v5_remove() calls. If the sysmon
registration or rproc_add() fails later in probe, the error path removes
the subdevices but never calls qcom_q6v5_deinit(), so the QMP reference
leaks.

Call qcom_q6v5_deinit() in the error path, after the subdevices are
removed. The earlier qcom_q6v5_init() failure jumps past it, as init
doesn't hold the reference when it fails.

Fixes: c1fe10d238c0 ("remoteproc: qcom: q6v5: Use qmp_send to update co-processor load state")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_mss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
index 0bb9c26c0460..8302fdab3fc0 100644
--- a/drivers/remoteproc/qcom_q6v5_mss.c
+++ b/drivers/remoteproc/qcom_q6v5_mss.c
@@ -2231,6 +2231,7 @@ static int q6v5_probe(struct platform_device *pdev)
 	qcom_remove_ssr_subdev(rproc, &qproc->ssr_subdev);
 	qcom_remove_smd_subdev(rproc, &qproc->smd_subdev);
 	qcom_remove_glink_subdev(rproc, &qproc->glink_subdev);
+	qcom_q6v5_deinit(&qproc->q6v5);
 detach_proxy_pds:
 	q6v5_pds_detach(qproc, qproc->proxy_pds, qproc->proxy_pd_count);
 
-- 
2.34.1

