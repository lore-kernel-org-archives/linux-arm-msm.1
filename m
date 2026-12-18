Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587879;
	b=CLoWVLBu/egGaJ2IzFOJrg6OsWImCGJ/1Aesiu0AoD+XclnE73uxqccHzKGp52hwXxh1
	 JBz3KOckUuuuVi/P8cWi/WhPOrNwZ5VPzBXfcfDsIeMTBHQz+B8ySaA2VRdcNoCQOOOvs
	 bc4xLNyvVGyCmpE2GnfU4T6YdSaKT6PKU4J2A1wEO8hCOr0EiIT7vfYqUV8wExO5xBk6m
	 A+wJrKRN+AJMG7SUizyulHyZDgDbCMv925RxfuMQhOiOcjoo6N6hdPOVJ1d10VroUDY4n
	 YWM7zhaoJEF2oPL93yn9ioRph0tKuMoXUThO0yBQTP5i+jL5ghgeMqlPU4WpoVEpgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Iv4yceXhpjLh11Pdyk72mzwXX8GAv8ECYAyoZjjlneU=;
	b=sW3akfrLMoMy3rDAmP4LUL9VonMfGTOgtD16i8EGZDDQbY4OE2tcZP5G6ex1VI/ivOJg
	 lxloWiHeashEDCjeHt4xqGPOZgQEV7k2Xp7Ns3nqvR2R2NaVKAl4yQ9SbPctHU8gNcG8I
	 6gzLhQIEpxGEWWdsCzgjzmvrCNv6eOu7bv0c7rnHK5epXfEH64ZSbRXx6tricPKhsFoq5
	 OPLkWz7QkBNuT9WI/esUKQS+fw0yok/H3kIJkPBI3CzfRUViJfPBVMreBCKX/uxEQrOOC
	 mbMut93H3pVosqoRGo0VHCoOLWfeAxLRMsWwrO0vBAgET9bk8FxOkoTf2uaAU2pWBNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P27M9uQL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enGz6mRd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B5CB606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B5CB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P27M9uQL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enGz6mRd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q8X01844802
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Iv4yceXhpjLh11Pdyk72mz
	wXX8GAv8ECYAyoZjjlneU=; b=P27M9uQL10UJ4r17ASCG/482ai+UiGyC4Yb3ch
	vmrcbE+4YzoN336B8FxNTzqX55SwdQj/p/3+68yzTJ3fX9XFGXmBvQuKHLnkn/+m
	vhJF0j2oRXHVRSbrq5E4xnQLpJXmc8W0/F5j49T5HbqIL+jR6e3pBpHPPE6PVvtu
	ggl9vFH95uOjHT+xirxQHVjmiTbLt0wkxdBAWJwZovkxHF5RFLLEHivAQQY+/Cj8
	zSCMrB8aHSl4q+UTazF5TizG7KiOM8nl1niPuAOIunt5uvqNw3W5NOXIBn0rA2sb
	nf7c6X+eopxxhiqjwxZBG8YNv/r/gXCDv5y95ShxErb+a2mw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0vss-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:57:57 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b574438300so2301322a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:57:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587876; x=1798192676; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Iv4yceXhpjLh11Pdyk72mzwXX8GAv8ECYAyoZjjlneU=;
        b=enGz6mRd2wYT6tGUlU/A8Q8DJQD2/Ctg3BCv0GAyg/gqSs+CPDJpTUb5mWxqa27+3+
         pl8TRBIsBqjeeg/ATn563JTncwTmmUccUm5v5ra9zHfgviyURXyhgh0xMsgHNNqBooRD
         XNp34Gtg98OaWTr3VT3vLeIfYM3Hbw+1l2RED5KCA4gGdG+YNSUbkfSf060c6Qw9wj7+
         sdshZEVAWYLm136+N1uxv5Jzy5eEC0jDxpHKyQmJf3FUBiPaoPcPcy7KV6tqpTkluDDi
         TUVm1856PVaNjsq5WMcdHMwMt0SZx3Z06myny5lfq3hi573UGUyopt0xqkpODsFYw6ZA
         eHUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587876; x=1798192676;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Iv4yceXhpjLh11Pdyk72mzwXX8GAv8ECYAyoZjjlneU=;
        b=O2UOABGJ0qeHsqyxFWsQSc7nM0xM9A3AJw4oEOmJYM0XUscyGMr6CCF4EZmy7Z1+s9
         T0VykrM+P/5jJ72J08Gb4cbvc5WyQPpngFopl+XA2oTa6+kHZ+Oogb7uwl86l0/4G0b7
         d+Q3XDO25CkOFj7+aTO0+L+AnWI96F85kz/3FuVr79IhMZrtY23Fh7cR5XoDQAKyykYV
         vtns7k7Fk4AZepMIT8Mz32e9j/PtTcG2vOmPLGUbeWHEttuUZtgd8OBBmu1qB7mL8KU3
         QiF6H+rua6MgGOUputafWKpxJ8z+G9QFnrHMqzyv5AFd1sT5tjaC0SWxjSb7rv9E1GIl
         pl3Q==
X-Forwarded-Encrypted: i=1; AL+hErHvB3dTzRByL5D4+2kYz2L2Glxa+if1arIhoKeqsL0bvdEBrYsQaBETgeYJl9jumch0foi1YfARjZdgb9cA@vger.kernel.org
X-Gm-Message-State: AB4q+uFdc0hPSqLDzH/myLwI1w72fId5mbQSuycotNB26Rek0/qdmDdZ
	0eBD4NUfnNrnoVzxs6nKcVJMw365pq7ozuTUqCns/bIeZM0XJnyM5F81C3J/LLD7GURX5ItDjtg
	eRzr1rQOwqU0T5gy/u0uYBwXwasy9rwbrGz4ZULchV08NZ3Zs5KilUR2BBO8XYjzGyxKP
X-Gm-Gg: AZFdTZdcjKpL6UI5Xo06Wvzm2ZAoImbE81mgkuMmHtPLBr51c39uNQ94I2MM6SAUgkI
	BNVYRPp0WCw7AN0I0qeN0fy3aqrDoN3nK6m+a95DRFwp3klB8f3tRSuYYwJDg6tr2dn+ClJ2Q83
	2fh3I7mXpQYSMYHTggFmgzVzFOH+IBmNiM3m9oYu80ds8YB44Rwc32OF/DB2X4NHSxUSXwUEM+N
	jpugbvGX6WEtm3T4pJDzP5r273FdoX0NNACnyfinbpJXa4M/MvVvWEU1UDLoHfYr9++qDB/Pie6
	b1Q3N0xpWvL1IeM4+7JkscT9U7qGOvMhfznNk/8Hga0+IIr2pkEK7eFvNUUkFfOJbkoJqyUYeQj
	2KmlsZVbv3YtZk4KRg2gkOC+kleF284GNJO6bGmlU/fwLyK/lDEny61xRpesjayJ3SXsnimPlWk
	WD718zoAhMs6QAE6JHfA==
X-Received: by 2002:a17:90b:4984:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b98f6c7182mr1833495a91.56.1797587876483;
        Fri, 18 Dec 2026 01:57:56 -0800 (PST)
X-Received: by 2002:a17:90b:4984:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b98f6c7182mr1833477a91.56.1797587876025;
        Fri, 18 Dec 2026 01:57:56 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm20569323a91.8.2026.12.18.01.57.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:57:55 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Subject: [PATCH v4 0/3] media: iris: Fix issues exposed during decoder seek
Date: Fri, 18 Dec 2026 15:27:29 +0530
Message-Id: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIkDJWsC/3XNwQ6CMAwG4FcxOzuydTDBk+9hDIGu06mAMiAaw
 rs79KAxemnyp3+/jsxT68iz9WJkLQ3Ou6YOIV4uGB6Kek/cmZAZCNBSKMmtu+WGMPdEJw62yCD
 RqoyzhIWTS0th/+S2u1f2fXkk7GZjbhyc75r2/vw3yLn3hx4kFxwtGSsQ9Ipo03gfXfvijE1VR
 WGw+cMAb0NK8WVAMEAKk2JsUcnyj6E+DEi+DBUMrTFL08yQheKHMU3TA0nSYhdJAQAA
X-Change-ID: 20261031-fix_dec_seek-2fa92563b495
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797587870; l=1879;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=mub8A3uXCuYEXYcYHH90Iv1Z35c75XleHFts4jpi7Fs=;
 b=Avli4qBH354TuXsUx7/BUo/dn2NAByolM426LRJHPo2JIZ62pvbyr5Q2yeYNXVfpOuzr5xhtP
 z1fsJ6uoYr0DbVSx1kUwG6jILNi5O/WO5GPEB8Fi4m2aDL1EforZKXb
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-GUID: kNZ5RDWQB4B9DBQ1f4Oxnm1F_bzKYKDq
X-Proofpoint-ORIG-GUID: kNZ5RDWQB4B9DBQ1f4Oxnm1F_bzKYKDq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX2beHeIzu/jXS
 qyH/M5tOIROOQEhdHV2sq/l+An/eNoAjUMlFmAN2fX13ni+ynvFKphYWh1TJiKSt1vCKY2T8neQ
 fHbNZo6TqPTR3Dn/wDeWIWs6kL4tsnaWqpEU7Hu/C6BRkNxCAF+/dINauuxmIfNHBx/3pon0SdT
 4oSJMwIHgf+x4NiM/JC78r95qm5ciUdbciTIlVzgVO4xJx7Lixq03l/jKVywdTxjYhJbKUsHgGF
 kceVmAfEKBvC0vRCfLRSyr71kVlBjbXrVNhLtnpYoieM77jKUOFKGSgDsTu6H7DgCU3h/B9jc/E
 51Uv3Li1gDFQCdve4vxaQNx/6ab7wVuiCE5MnkYbinaMkStMPdBkUWu8KGE89UDNbmGb6E3QXUQ
 7g8B373wy5QRVcseR1aVzeAs5VhBJUFxaK9BZmwoDE+f+AZQbU7bpEzJURFaxSEUusW59i2o/9K
 64Pcs04+uYVuJKAKzJQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX2nNQSdxRmc7Y
 LzIxTsSmgVTkRD5wzSZwV5QF7cV4LC122r1cjV+7GHk9ldg3g6zkL98R3SWGVGJbdIbbRoTatn9
 KVcOSCOuSNdTOOr7smjuZ5zHBD6qIxg=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2503a5 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=YTwwowrdTAGqPhEV0NoA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

Several issues were identified while investigating decoder seek
failures.

A seek could trigger redundant port settings change events, incorrect
buffer requirements for VP9 streams, and codec configuration being
overwritten. Together these issues resulted in spurious resolution
change notifications, firmware buffer count errors, and seek failures.

This series fixes the issues observed during decoder seek operations.

Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v4:
- Updated patch #2 commit description (Bryan)
- Updated patch #3 commit description (Deepa)
- Collected Reviewed-by and Tested-by tags
- Link to v3: https://patch.msgid.link/20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com

Changes in v3:
- Updated commit descriptions (Bryan)
- Dropped HFI_PROP_TIER from the AV1 input config params
- Link to v2: https://patch.msgid.link/20261110-fix_dec_seek-v2-0-210d8c4fc31b@oss.qualcomm.com

Changes in v2:
- Dropped the TIER_AV1 cap instead of removing the set callbacks. 
- Link to v1: https://patch.msgid.link/20261031-fix_dec_seek-v1-0-cfedf0c267ee@oss.qualcomm.com

---
Vishnu Reddy (3):
      media: iris: Skip redundant decoder input config params
      media: iris: Skip redundant HFI_PROP_TIER updates
      media: iris: Use firmware reported count for output buffers

 drivers/media/platform/qcom/iris/iris_hfi_gen2.c         | 11 -----------
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c |  8 ++++++--
 drivers/media/platform/qcom/iris/iris_platform_common.h  |  1 -
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c       | 10 ++--------
 4 files changed, 8 insertions(+), 22 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261031-fix_dec_seek-2fa92563b495

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

