Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504801;
	b=qa2J3T0GEDA8iJ8l5attLq5JuOdiK3owI6UzSxZukLF4cSQRAcXO/r8Z+SQw9shWK0ha
	 ewvtRrZ7NY9/OrDhkmRWFSZDDQSn18KqShMGcSFQCe0ZCbuh7DrrUH9fpSSaOCIO5lMyu
	 WITQNUvCO0KUGVVFFdprJW7JVfZkDRb/uMzahqHEia6OwHeVprmN2xVLX6RynJF+iw8D8
	 1vrz5pxOtVO5OjfoAaRVk4qrqoRD5bSZy0Vv0siv6Mfl51IYoa6wq5jxzotdhmUEPlQ1L
	 CdT23e2kicEjHWj/W7wlxf2qv0GgzmvGA7KjuCLQYiObyUBt7JGamS3LqpxT8zAOZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=s1v9w/6Q8VYEm3qR/2yVbly90VdcqzOmh8lVxs9VNsA=;
	b=G4zKaOqyQVHSKyxYexYG0xHFuSghOyJFkk58eqQ8yJEIKfwptKtb20NGHxZC3d0AF7Ox
	 OpsTNemZL7VPFxxBuZLUyyOYVKgjL/PGmAm3rhtTnfXI7CcDvxr59h+HFrbrxizUJ4oKw
	 ntGyRfrBAHV5nHzC17IuSrYK8wjKVf28JWCpmQS2Ij/h4F+22PhaerE6axyWzH/Zc7t1r
	 c6NjilWOQ6NZT2/foch3WyxDWsUBF2gZV/g4/RGJZOiBEiw0zG+OmJ7bTl5QnubmgiHSD
	 6kywg5XpsUHdwNatCFIYTol/Z0sV5v/95C7mp/vAvphlOp2iHkvuy4B09MDd6BoN9WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KwNNtHru;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGG5tqta;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FE9606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FE9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KwNNtHru;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UGG5tqta
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoKYu1239505
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=s1v9w/6Q8VYEm3qR/2yVbl
	y90VdcqzOmh8lVxs9VNsA=; b=KwNNtHruSkZEimIVQV9M94MeMRBwwnR4BDhYt/
	D0D9/LXZwj63o3yl2kPs5cY+pG2wfs62+WaIMb/0DRrqkDMhhTwDZYW7zSVYSxS/
	4rsv4uxv24mJ6nbGd9yWCeBERq1PsC65HoTgRLPK4wf1gE0IGftEUA/okMtGs0tS
	CQLAuF+yPxkFbwzdG1x1Rsj6snIDhyDAYaQOwXu7k6taJI1yT7uFK6GGuIl3d98j
	v8CSf1kY/4PiTRo6A4Ce9/niO7zyKEQ0ZxRGZ4Je2rvtBk4c1YH7XYnBEo3TOAAG
	X2FZGReVt4mGbUazHefsF6uecSZb11JDS5cIVmyD7WRraCOg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegcaj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:53:20 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so133961685a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504798; x=1798109598; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=s1v9w/6Q8VYEm3qR/2yVbly90VdcqzOmh8lVxs9VNsA=;
        b=UGG5tqtauGM4UwTf36Bklvhrgw7cJpmtOXmlFl62R37uW2kueB6wmV5Ka26gs3pTp4
         9bSt4ccDkMPNAcAQBZvEmIdP8ZojL1alIkimE6Z85LdHsr5cFJKa/X8uXvSwXTQr8f4L
         +2FlFYIyDSp8NS+sLVXk01AK8PyjTvPK3icTMk8ziWiHGRUmK0vDpcovz7S0wsT8CRn9
         irQtagtKmOgRtQ3iaMRpJUgLYWU5+QxOBXt3+NONB8TJHeiSIotdijvHlN5U517tIwrQ
         +BeZBZfjMaOuYmJFV16i6KQ24LR1tG4bfoZvk2l/WTn+gHhf7BsK91mKG21iDmPMvR5c
         TvNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504798; x=1798109598;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=s1v9w/6Q8VYEm3qR/2yVbly90VdcqzOmh8lVxs9VNsA=;
        b=NQFxqZaIcaTwWC7nxaEQ2Sj+43n/FF/q1YYnGT1J7kf4JBWNQiZzae2+JKKiIOknm7
         SiYZEuqArFkxJpq7bBLw7gGfg8/ouXrYAdWh+AQbLchK3w7M4C/eh/p/tlsE/L5eaNVG
         deNKDM3/7wEfovKFzOLmulHUcMHkFjltKSuRW4LwjSvFZ/Lr+8I//n2PxVJkDompBDTt
         zIUH+Yj2ALzFbWe1ldoCRUxBk7zNpXs341FAb4KGJL1Szd/0xpUZyA3KmTZ6a7DXb1YZ
         LdGJXXUMvzEQ3VoUPgo/ULqwqVkDGtueKsxza5wAnWNwfTUOz12MZKnnAQE1Fx1UkRzZ
         y0fw==
X-Forwarded-Encrypted: i=1; AL+hErFTeBsZHpAYxDPsQ6uOztDfWiSfBOVBL/N2WwkAv/ep7tTKm6z6atqCl2PCIgPkrP4BEeKMK1E2tDVjQL6h@vger.kernel.org
X-Gm-Message-State: AB4q+uH7TPIVcWk86Ih8yVpaUQXqx/kHiSOIW40WdMXEGynjRhPcc51A
	4r8x8dot13pmMsCiisEYQ0GsUH0E5JCdXGS1uUpnpUanS2RxvzkNzfmLdV7MaxJFzTn4N/s7oGb
	TOgyDb+7WbX7rNIBetlfIQjGctWHE/SaYbIbWxlXflIYagkvkc9IaWud4Gr33cNN+4Xfc
X-Gm-Gg: AZFdTZcXmpJiABekOg8GFNMXJwA9fgZNwYCpAEV+gjrDtZFkfnZfgHxU4vBXnhYie9E
	n9NBUrbbLWf2qXR5gLDB0Ogl8acx3pKxcvHiogOs4BW0ogMWGwXMuiNJbswvlVw+CX6GgvhAp8b
	7u6b67fPSU+5yZNCOxXwzZ6udzPjF7sLmjEHmNR/T2eoJhBgT4Qpqixa+Jya7IgPVulrYq/+1/x
	bDbtWZDx2KSau7D9Z7HYWDMZhpQyCLtRRw4TKzxXFNCZQsGXzqID81fy212Gb5ZiDDv/Bg473g8
	yIZhetCnZoBojXFfDQo8xE5O/ZS4muEKDBld4GrLB0RESET7soDLffNU5APTWLneMwOjwy5PhJf
	MJu+n4EUcvDu+EcWUZJYM4R9XhYToev7fmhxyYGtgf2OXAqkZWmiPSaqkmD7GTCZSWTaEzQlwX3
	qeAiElqGL4e9IKL4HMWE8CBdVbB3Sw5RHBfn/WWvYG9Yzjmce7EBww6jUlOfoKioQSePyif2GvR
	fupqspEaQ2dIQ==
X-Received: by 2002:a05:620a:c44:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94f1384a074mr200942285a.67.1797504798407;
        Thu, 17 Dec 2026 02:53:18 -0800 (PST)
X-Received: by 2002:a05:620a:c44:b0:93f:5ac:14a0 with SMTP id af79cd13be357-94f1384a074mr200939485a.67.1797504797825;
        Thu, 17 Dec 2026 02:53:17 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm11236636f8f.43.2026.12.17.02.53.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:17 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH RFC 0/2] media: Add an entity function for test pattern
 generators
Date: Thu, 17 Dec 2026 11:53:15 +0100
Message-Id: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nz3ZKCdN3k/NyCnMzEvORU3TQLE0vzFAOzRAODNCWgpoKi1LTMCrC
 B0UpBbs5KsRDB4tKkrNTkEpBRSrW1APhfQTR3AAAA
X-Change-ID: 20261217-tpg-compliance-f8497d06a00f
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX1JHNrCt6eVHj
 rBQ720QmviT7iJolDbMgramGr0n4AWCxZmfLQ15hgHmu0gPi8qmw3atYgpw4r937NIIa6ha9Sbo
 sEaFGSbKfAsaYWiT9a5Veei4ttwKkfY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX3E0Uq1odcC6p
 qCPYVmS6HhhAacUvuXGh3tylXYTJfoCZslDPk7WICfFnIrDUmesh3v3FIIgSNFiCnnYtBUi1Nnp
 evUZK5xP/nyg/VHrC2al223A+i2wp9eBWCLpKJ0hD0EdJAv5DVJMWuor6iq7PNDhC4ucOOXIC4V
 VayhXfR65U6lF7sJymkn8C/afVbrD3sTT6sAj3ossqOMhAiJwDpg9Sh05sURlAcvobEwI34+ANr
 LYcqcEL/r+YrWEg4qAX0TFH7gezLNT3pGJrowmqVsRWqJgNsybjYCjsocUImDRoaAxqNQ6hY8VQ
 r0P9oQNZScaJSSv1zBSag6QAYsfBctpuVCOSUEcs2wGbgR/RCXdd48QnrW2VQ6bU6LmcD6PBuNP
 eLG3gD4rabinNOFg35EP81oODR7vrckbWamtigbfn63nyVCkIlCYAKQT4tEi+ysGTx9LrGRW9E9
 uIg+KohnE3UQ9RxUN/Q==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23bf20 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=qVVlEI7wmp7FscOLy0wA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: xnGrXr8IsMS6XFRaqObUyRQo5n3gUM7Q
X-Proofpoint-ORIG-GUID: xnGrXr8IsMS6XFRaqObUyRQo5n3gUM7Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

The Qualcomm CAMSS TPG does not set an entity function, so it is
reported as MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN and v4l2-compliance fails
the MC information test.

None of the existing functions fits a TPG. MEDIA_ENT_F_CAM_SENSOR was
tried first, but it confused userside as a the TPG hasn't the usual
sensor controls (exposure, analogue gain, blanking, pixel rate).

More generally, a TPG may not support or emulate sensor controls, and
userspace may want to tell it apart from a regular sensor to decide
whether it should be exposed to the user as a camera.

This series adds MEDIA_ENT_F_TEST_PATTERN_GEN and uses it for the CAMSS
TPG.

A follow-up patch to v4l-utils is needed to support this new function.
Until then, v4l2-compliance reports it as an unknown function and fails
the MC information test.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Loic Poulain (2):
      media: uapi: Add an entity function for test pattern generators
      media: qcom: camss: tpg: Set entity function

 Documentation/userspace-api/media/mediactl/media-types.rst | 7 +++++++
 drivers/media/platform/qcom/camss/camss-tpg.c              | 1 +
 include/uapi/linux/media.h                                 | 5 +++++
 3 files changed, 13 insertions(+)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261217-tpg-compliance-f8497d06a00f

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

