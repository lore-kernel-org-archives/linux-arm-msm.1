Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283746;
	b=1ZXIQmNp287XjzGMn7TRaF0kDVZuoMpGUzigME6DihLvk1L7uQYUPXJJKIGEhbgrDUOX
	 BfgOxDf0z+O3s3QGCEYHg+Izu5j4o31ivWEaTqGJa7jU/IZhsPIp4IfVX7Iyyu27lYmAF
	 j3YJ4EA8PxFJ+aoDMw69+ce+1qO9QAR4PggTNokE+Ydv9AbxdPRETvsDWazRlh5vzB/Ha
	 QI5Ullzs5Tg3NIN42OsEFfV4MqQ60UG/OuovFDphYaVhTo/ulYIAvFTJgFJfCvmcuSBAc
	 X7aeI5rFpMkmE64vPopc32oRyuDkYZVHqOxgda0gaHNNpHMvcIO/xbLQXVW4rHj13Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/cPxGu/LiU3P5aYw/B+A0QOQzomMp7aQJup+0049zh8=;
	b=xLC8Zd8aaTVHWAFcn9pL3QVjqrqHOK5QIbs+eHBzMA0MUiivFLr6TBLL/tdqOPM8n5io
	 n+C/rScZRkc1kUoNvfxJR/uoUYd/p6+Qs4Ei+BUZ8ypTbV/FQapCx8MTlUtMePlyrs2nl
	 G9CMgRSWvlQmwQa9A/0Bl1PFbs4c8hCvY+sct6igMVqbZBEqvueeacTKg9UkHy/uGb35w
	 BI5yfrSBcZa/5btWoU7vZMQBLgVfPa7nvLiXG++T0W4ZwYDsgCD2+d15nmSJ/UHg8+47I
	 wgoXf+16NiBr6/NsoNW+y5DcUljgQtr0mT8co9ieiCJFk+cUQuI+2hVNkOVRXCP+vmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZTt6p+9Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6Hln8Pu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BB1606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 07:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BB1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZTt6p+9Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M6Hln8Pu
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jt5v2837681
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 07:42:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/cPxGu/LiU3P5aYw/B+A0Q
	OQzomMp7aQJup+0049zh8=; b=ZTt6p+9ZCHkSGw5WK8FQ+Jx8t8c5QWHyAu4i2G
	IP8VwFD9+qnTrGb5opVtbcz4YdAYUf2UGIt8rFw6FP+gFncsuoDwYZ0MLNDgAhGC
	koYcYAJPlsuTgdY3V61eBHLb2b3G6K2w1Ohu3/gea3wF4eVanPe4ICk+Cd13nxRu
	WOJNIxIuUOk9GU/CzNPUYnmVgwMDu6XC73KTPqdvdgAdQM/uhPIAmn6NrchIK7ru
	YrTX6r50fxcXSO5aeUcwa2TnLDryp+lYjUTf4bHD1gJ/F0a5dtA6vFV3fUtU+s3I
	3Uz7prUfS1lSENQPaVF4xeo+WfVbKNm3PsBo0Et1Cf3NWg2A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78m4a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:42:24 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a073778890so10639242b3a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 23:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796283743; x=1796888543; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/cPxGu/LiU3P5aYw/B+A0QOQzomMp7aQJup+0049zh8=;
        b=M6Hln8Puf0mC0aB7YBqGI80jd77TktS+ZoGmwXEtFi55RSHMVWli3TCoyG0aDZjE+a
         iZ/9O/S/DlWlLaUDyLv6nyBfX0Y4DTnZUOE5p3U5a8cuPwmmhwQTrD4pimkYbVF3w6t4
         grz3Alb766S3P8VQWEF8nY4cx8Lo/E9abZZr2jNlbvgJp9Mx/s4GRJvRvx4oPZWwKI3D
         LCBhsUs4bKUmuXVRNrBdgxXyJGtoeBeP4JCVK17WfRs4HWJ62uVcuv5FsisAnxAsNJD0
         +d3HjOfooMCobQJ4wqvbmsuzh69asguOm+htZs4s8V5wLPwiK4Vr87O037jWDFTYFbCw
         V/Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283743; x=1796888543;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/cPxGu/LiU3P5aYw/B+A0QOQzomMp7aQJup+0049zh8=;
        b=kruPVAxcEMO8ERxt4UHwJj/a23sfk/bVg1hx3UUBWao2fKyW/TodHkDUKhLSTLwQWv
         7ZocUfLDPHtwC+A5qqnMI7KQiogiWJ6pmEcKAQaBFJ3ENAPMYiZSMLhdN3vQLpyJrmni
         B1Ivq5Q9Hpr2R/IHRPBmnHjk9HY79zrRItoTXGSBsvrBjU3cattRJQO7jwM4yGoafTew
         YpRszWSbYdR+OS4PjpSQyeXjO82NdueUuWYYTjnEsonDeZEGQ3L5mMf3WG1yZQpb/j/G
         cf4c8jtmwKaCGGHIatSzYLyM72U9m113nH7zjqGNjl7gCdGAPN/Xi942idmEzLYsNB+X
         h+oA==
X-Gm-Message-State: APuU4Z9wG9BC3/Cn+kwQ+74NoWVqWRcJCQ5T/owmwromm8kaKps3JEjj
	/ouhbeWjfKwBmGtHiC2FV3HvJ+PHV5qtOuNvJ0x4v34IA/UbxG+gMrJnu+BYnw6pf0ugAGn2ohe
	nPlWZ4zF8UH+iXQoAIVi9bv7W7HXDCLnFFyOQIvBnpWWNMPl+cHtBMMO97oh1JhsuCQ89
X-Gm-Gg: AZFdTZenBAnYZgmy0lQ80FxLiOSV9i5L9+m7ZKXowsjfdKoBQxmY7nibZmGY4DIcdfW
	AHQGYD4yEB2onRIxC17v0WySuMdWQZfGj7kMX5aDo/3qaf8CaBGV7CJkmIWA2PCeWOTTWdaGCpy
	dP8FiTET5TuP+giM3G+oyjivgeuCaTEZbSTSp/zg3HWOK8zEengO60nQA4YDmnK7B9gTSjKflTI
	ugkVbrLhU8A6EtTQLeXoz28PLPl97hi0FGI9c/FFAZqiFwlL9ewrz5THBcSpWliljH90UNVS6jt
	jLDs6QaP3si2PEobAct+ExA8Kgld46RJNUY5At7P0fuDUYNofzemromGLlnbhVAyd12e9e1pb+E
	8Q9qaZo1/D4iiTBwBHdDIX21iC7L4U8haDHJm/XH1/2Asl3NBH4hImKq9a5JdEacCkqfwJE6712
	hU
X-Received: by 2002:a05:6a00:aa07:b0:89e:43ee:654d with SMTP id d2e1a72fcca58-8c8792b67efmr45642391b3a.5.1796283743483;
        Wed, 02 Dec 2026 23:42:23 -0800 (PST)
X-Received: by 2002:a05:6a00:aa07:b0:89e:43ee:654d with SMTP id d2e1a72fcca58-8c8792b67efmr45642369b3a.5.1796283742949;
        Wed, 02 Dec 2026 23:42:22 -0800 (PST)
Received: from hu-nandam-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e45756sm23357959b3a.27.2026.12.02.23.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:42:22 -0800 (PST)
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Subject: [PATCH 0/4] soundwire: qcom: controller lifecycle fixes on
 unbind/reprobe
Date: Thu, 03 Dec 2026 13:11:02 +0530
Message-Id: <20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA4dEWsC/yXNyw6CMBBG4Vchs3YSipdEX8W4qO0PjthWpiAmh
 He36vLbnLNQhgoynaqFFC/JkmKB2VTkbjZ2YPHF1NTNwTT1lm3P3cg5TdHPouDBpcAhaHqAFXP
 SnndHwLq98d62VEJPRSvv3+R8+TtP1zvc+C3Tun4A4Sda3oYAAAA=
X-Change-ID: 20261203-ak-gt-soundwire-qcom-mmrole-rework-49eeac51ddaf
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfX19HL56gyVMHr
 P+VLnY4a3UsFxKsrY568aXK1h2Zyyw7qS3T0ewn4d0gWRXB4/pfjiJiGvCPmr6smyFbzH5B26Um
 MRiQPekqF7XidgyydizAbGPHTYX8v3flJqZDlAWcTvaecnqJQyrcIJQSQo4xxKyjbmw7Ed4HL7q
 TfFLBtmrlDQ48V3cJ5NYn4v4k9fjI0nEzRSvU4c+XPl5Pq+Ls28IlHKYjUlCSTQI47UqaFpukaP
 wQPFtZigriS9nZpo+GsIJ+W8cTqw/Ul1HmCVmWbBBwxSdFiTXh9ez+s5cFqJk6x7b5NohaMtDUU
 q12NQeNKKUGe+w9O6aEGdhDYu7BXxyy2aOVshQAurv2BCLOH6UARpr3IQIPbn0D9ZMvPYMR4XgW
 BEae0U8Rv8dU2ZDW2kafgzsNVvZUKUKmN9zixLLkbezvSjr8iDhlOcnamuHugrDhX50bDeLeNpQ
 Y1SxqqDnYL6Mttb0K3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMCBTYWx0ZWRfXwFPIkJfgQWG2
 tNmjo5dQk94hC4NQtPCbT/OdY+wW1dt0eIHJT8qozJffzRFMe+tsrS64orPfuhjaQPwI1LT+jPh
 zKi0ZX7PImqHcnso0+OekMCKF8yaUbQ=
X-Proofpoint-ORIG-GUID: OKipaZ0CxqrCAiw0PwRuUtp_EMK5sBp1
X-Proofpoint-GUID: OKipaZ0CxqrCAiw0PwRuUtp_EMK5sBp1
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b111d60 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=56cff3fVekv5G-tkrKYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030030

This series fixes four Qualcomm SoundWire controller lifecycle issues
seen while testing recovery after an ADSP restart. The problems are
not specific to an ADSP restart and can happen whenever a controller is
unbound and probed again.

1. Runtime resume/suspend can access controller registers after the
   interface-clock provider goes away. Skip the access when the clock
   is not live.

2. The default/primary remove path does not balance runtime PM and may
   disable an interface clock runtime suspend already disabled.
   Balance runtime PM and only release an active clock.

3. IRQ mappings obtained through of_irq_get() are not disposed on
   probe failure or controller removal. Dispose each mapping with the
   controller instance.

4. A peripheral can remain attached with its previous device number
   across controller reprobe and therefore never generate a new attach
   event. Reconcile such peripherals after normal enumeration.

Each patch fixes a separate controller lifetime issue and does not
depend on the other patches.

Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
---
Ajay Kumar Nandam (4):
      soundwire: qcom: don't touch registers when the iface clock is not live
      soundwire: qcom: disable runtime PM on controller unbind
      soundwire: qcom: dispose IRQ mappings on controller unbind
      soundwire: qcom: reconcile a retained peripheral after controller re-probe

 drivers/soundwire/qcom.c | 111 +++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 108 insertions(+), 3 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261203-ak-gt-soundwire-qcom-mmrole-rework-49eeac51ddaf

Best regards,
--  
Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

