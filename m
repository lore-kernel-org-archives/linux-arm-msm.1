Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276497;
	b=LtClZKjWkIOlMtpu0UptSyH3PCrk3hAByymfMmU5IraEbJX5zUx+IE7KGLj3unzIOc4v
	 2mu7b/uTUg3qSD9s0KYOcMCeEMYkpkdd+PsJ46Q272Bdtsj2cDtzfKVo64PkX+bYf3ZBp
	 N3R1SW5EPyLDNUHuP0wTpaysXF9N+JTB1D5JGAXNYDp8uSNh7sEiiFICkkn9nrUiO5X6l
	 36Y6VWjeUYqShWOfCbGtlTWrFfPCqeSdbBzu8MTPHHG6RNVoUNvDvRem4sJQke0Tzkxxh
	 MdOcA/fqM0NYTMgxgBzonqiP6S+aR9gkrXc7NOxm5hxcgirEt5qk1bbyeieERKgC6nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g7V6H/YLX4gCsvC4A+qzLkPkgSQTCDkOyUVTi+68JXw=;
	b=FOMwa5040iuDVsentKThsF25EW6L3sxVHr/YBUPz8Z9hyPh/ZcsuiKSQ0OpEEq8esaxC
	 uVk9EEgNAODNTRi1RXUWzaRVkZ/sS9VVXoLM9gBPEIAfEWmriYuZsFzjij7g4w0KN1lyT
	 0LjlPzz0Vq0roHIi1b1fsg6GeUz3r9L6ASAWgltudIDulGtZ6pqv821Te8/Nc752XMs1C
	 0+krD+o5H4mb1dYa4pKK28SlSuRNaHRikYI2C3XuwDVU7aCIHwVLKCsFJnTFJbPAUhSwb
	 Ia0L5qJMfTjJql5ZwYd+FnjpyUfB+vk/dZILG5y8Hxpexmj1F9ALfHYzmF17BugkLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWoxeLx3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d8Rp2QZ8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DB8606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 05:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40DB8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UWoxeLx3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d8Rp2QZ8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336EbE2191199
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 05:41:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=g7V6H/YLX4gCsvC4A+qzLk
	PkgSQTCDkOyUVTi+68JXw=; b=UWoxeLx3r6vLiak3f50jH5zBaz5W5AY2fBfg3F
	pwD2rs+/8RHV4FhUbdfVHA/PKDAnDWXr8tCQbQlOWHUKnZ8bdoZUJxFSCtw9Dbm6
	G2XhvVoDFi9CjvkDQtIhtyyLpPgTEbrjIG9GD9r2S2Tp/LGGjS9+BsaL2O0dikb1
	fnB22JPD14ETDyrZ2gHo67PZZto/KkXz76p7hVjLn7YTlVL+QkTfR7uOvO/gZUOc
	A/xVmEKPTgBWu+Ex7em6FBcrER+p0sS2+GyS8sza1P/EhoUm8mipox5xEEIbXII/
	nnK3wVLu9DPhOIXES6BC3nSwApQRALkrKjQxIxMUcfvijWNQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypbf43-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:41:35 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b55745994eso549579a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 21:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796276495; x=1796881295; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g7V6H/YLX4gCsvC4A+qzLkPkgSQTCDkOyUVTi+68JXw=;
        b=d8Rp2QZ8rEw3u1bPxFOPp7H685aJRWoCKx4kqm9NF8acAonDeuBditiQnlYNPM9MXB
         PRSH0nx4f/dWIiDdBIJzYSlmj8jrj2rqIOHx2lcEWrfp51skQfSusYMbUndNXCT2hfCt
         GCvPVfNefQsQQHIlK/brZNpmcDbvCxLANWIFF1fCi3NjxsJrFSnwAKkGpsNOhLb/aNUt
         qI2pNtN8VIwQwApfnFTWZxq7TZt9e91x/sK0KFSZCdMTNtXwNktGSf9dRE2gyEwE8EmD
         lnYg3Feo/v5aaYS/HHVMTrLZeJCTcFIwP5kNLVJOUOCBKLBPcFXJgnNnzDMZEud4+w3m
         UgQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276495; x=1796881295;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g7V6H/YLX4gCsvC4A+qzLkPkgSQTCDkOyUVTi+68JXw=;
        b=eAEVwgbjAbh/thMtQu3A1ORlOZ8QErZ1kivQ1U5s1y/MGCgFvKXPKrIQHfKb/QaNJD
         K4vWfCipFc/tDD5tUIkR6YqNdh5RaFclg8Tnuc9W5rLZ0OooQig8kI798MmeHNRc2kpc
         62hINpwMTmCu5QZsK+qW5s/hDua8RWdAz++mSNtfhObXEpgfN4KFGy/d78Nu3wqBK2pf
         oOI6yLIAcOLc5J5trtCNm29QQHQflocliYV0YTAB1e4W1PCUBP8MGEj0gvWhW2L250KZ
         dyMSsSF2xNl9v/ZCaTuAruZ6hAUOcwaEuZPvTRf/FmCwZF+mGqfi21Z04I0qLoWUL/2v
         xxjg==
X-Forwarded-Encrypted: i=1; AL+hErEj+kdUh/RTgxiZhMj+ooUwu+I1/lZScglkxoTb2raS7pMGGRKxQxKruQ9tRNmjJOY7NE0IcPcKrofNFb6U@vger.kernel.org
X-Gm-Message-State: APuU4Z+cHjh5eu4JmbaIZcoADF/JihUEBhB5pOWTxk2Eveo3X1jkrSRb
	FZCcdW0jtyhaplrqXJBm5zeWYb4l/QqNHmTTNRDLmmxuHHw36XrFQZIWvHBtc5JZo+o7ddrvwoP
	TDS1ixG1MGi5yrPM9AQJtTD/lC/2529/gIIGNnXnObo41Inctph6R081WTi4wJnJPVaMv
X-Gm-Gg: AZFdTZdGn2TOlUkMi88mt9M0c7K3veITqG9BuZPwnu8kKZmOQIlUgQlEnO+GiPOkFBi
	F+0yVVcYZscHH/wxNdP+5hmSpUp3HBXebUZSc1NqcIVGHBpXy4t9BmhLPCoLvgUQe+wiIf4t020
	ZmNERUUWwmFiOQMK8zVFdh6RCpuhsu7hz61QpkXxi07gUHEwGeL+0B1/Qd8UILqlSTNNfntzz88
	zgsIZbKk4Z/J7flBF+QOmJtrIa3I9w0u/wDGIcPWmPZ+xV662fFzNzf/q7eJgq98jV3eVgl7bkQ
	1Ab8y7c/l3kcewgrR8vZruty4TzPYz7+vilxy888W19S5GnA91oolVxpxrwK1Rp5Fs7v4N/dSya
	gskwrzj9PUJSrrLj00nO28ETST5XT0wve0FYwwPXEIrUHBS9CGloXhxDcLDIpqnGFDZQpXuwyL2
	E/ImoaYA==
X-Received: by 2002:a17:90b:5685:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b5cb65b942mr725483a91.16.1796276494890;
        Wed, 02 Dec 2026 21:41:34 -0800 (PST)
X-Received: by 2002:a17:90b:5685:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b5cb65b942mr725468a91.16.1796276494425;
        Wed, 02 Dec 2026 21:41:34 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm2448751a91.4.2026.12.02.21.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:41:34 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Subject: [PATCH 0/2] misc: fastrpc: fix session setup and teardown ordering
 in probe
Date: Thu, 03 Dec 2026 11:11:28 +0530
Message-Id: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAgBEWsC/y2PwZKDIBBEf4XivAiii+KvbOWAMBhqI7gDpqxK5
 d9D4h67Z/pNz4NmwACZTuRBEe4hhxSraL8ItVcTF2DBVU2lkKqVomPe5IKbZRumGVhCV/NxYT4
 cbBR2kHronW4VrYANodof+M/l1Ah/e71RTpPOJgOzaV1DmUinRuGEUxK0VaoFKcdx6K2Zu++uV
 zC7QXswXr/Rn2BBgIlcS9nyxPkSSvMLGOHWJFz4ts8825XfQtwPfg7eOzzXvoH/v9FUh/iELMJ
 R6OX5fAHmPGAdEQEAAA==
X-Change-ID: 20261203-fastrpc-probe-ordering-fix-80c72974d916
To: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276490; l=1751;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=xaHHnbxNncbg10D4zQDCFFpGhzSU+QhSGvZemhq7Unc=;
 b=VVeQ8wLLVapydeNRZXiaD4Jf39cCgG/6zoNoEFRRbbjqOw5It2xrRQ53xSkYGej9lFuleX/u3
 0V5esDywLCtBkJgZwuQMrW6Zu+wG6XeEOocCpganxllz6/UBn/6VwKR
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX3wbn6p1aQFph
 ThS6MgB1nd4brw/jswg1z9st5Ptha368pYu5bL2uZq5t4C57LkRGIQkfFntEkC9exn9IcAn8Fk5
 oXfhL4epJ//0uGZOi129GIxLadbWNcM=
X-Proofpoint-GUID: X4ssFkPT9aWIxne--p75F2-o7dnrboXQ
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b11010f cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=0Z_WDeEtUimSRE4mzAIA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: X4ssFkPT9aWIxne--p75F2-o7dnrboXQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX85pq4tvm2lj1
 JnFSr1CMly3h+covqL/9btX3O3XZyUo2aeR08PB3WkqYAETBzg/WLDDa1h0hkh2dcuTuBEkjn8A
 XTDXgDIZbnfVAPVhkGp8aWpArfZMMzkE7xICik/MRQRmo8wf4QcTZBx1pySzbP22yKKnFC6QPDb
 6XvHd3bypzUuBY4HOWIvnuyZLV9o1D+l8iDf4MuWXlA5FHQpMeQxYb/X9cLKV/oJx5rzotkFJP2
 rMz5izjRSExzEsqLAmlcnqq+FVpmrxtqDR8LeE5igAY3N/Q/tVHq3cFIFBSSghwPEsBzhGGH4AO
 Uzr/EbN8q6sxqKlIwRUxMkzKplpknu32e6Gmu4VoMpSAboQ75+2lFCxYqzg6BYuFGBfabyHrFtM
 lDa1krNlcz7tgwQtooVNgIqC3cUxfLtD2ZPvPfpFy14oEyO4nI7KfdEbmFX2a8xPZBKWfD6d0+q
 Sd7M1NfsDP0J/ODvApw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030022

Commit 112dc91edd51 ("misc: fastrpc: move ADSP duplicate session
creation to the driver") and commit 81b3908cf7b9 ("misc: fastrpc:
iterate CB nodes manually instead of of_platform_populate") were
developed against different layouts of fastrpc_rpmsg_probe(). After
both landed in fastrpc for-next, two parts of the probe still reflect
the layout they were written against.

Patch 1 moves the ADSP duplicate session creation ahead of
fastrpc_device_register(), so the session table is complete and unused
before userspace can open the device. In the current order an open()
can fail with all sessions in use, and a duplicate copied from an
already-allocated session is created with used = true and can never be
freed.

Patch 2 switches the probe error path from of_platform_depopulate() to
fastrpc_cb_devices_destroy(), matching the helper that now creates the
CB devices and that fastrpc_rpmsg_remove() already uses, so the
sessions are invalidated under the channel lock before the CB devices
go away.

Both issues exist only in fastrpc for-next, so no stable backport is
needed. Feel free to squash these into the original commits if you
prefer that over applying them on top.

Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
Ekansh Gupta (2):
      misc: fastrpc: create ADSP duplicate sessions before registering devices
      misc: fastrpc: use fastrpc_cb_devices_destroy() in probe error path

 drivers/misc/fastrpc.c | 33 ++++++++++++++++-----------------
 1 file changed, 16 insertions(+), 17 deletions(-)
---
base-commit: 3680d0d62e9c661e228874cab35346ebd79feaf9
change-id: 20261203-fastrpc-probe-ordering-fix-80c72974d916

Best regards,
--  
Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

