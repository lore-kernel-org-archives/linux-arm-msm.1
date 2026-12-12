Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053115;
	b=gyRCUl7i2DPcYPNG3owwaeXpXERcpgMEs/UKfCwN4w9cR5kFFxBCwcBHoCC6UFyQ1z3p
	 KCpqEtbK4gcJ5mf2cOL8L+lO7cDm4feK/DZTkPYfpRtCD4LwxKdwLDIrP0zwCp3IuGf3v
	 EVhDt6rJDjt8Xsf894209HKnqVfN6yXPW2Z9DLDKSLIWg5CVw/sQ7zZgGHNvJOnhOtarb
	 x+u827ovLraHv5ItRjg9r2YsYYW8ulX1WCYS00OrBc1EWVTUWWlfPXbSjCWRqulirP+4+
	 K6Y0d2Spc2IZbcZxznjOgtIaWiggrOvdHZlF0GJiT9X09iXgudEr79zhvpREm6Q7tng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cgpXy2I0mWfoeDil/DjFZ3V5GGUnlUYBOrbxyYxsfjE=;
	b=5pTXg8pQN3WdtZL+YlqrpdL6sOPNuPk1rECx4MH9MMRGxBd5Q0JUH4Fc9sjTQNylYgV6
	 pgxBecInWrBzqvkekzs7tdSvcYWTWfY91RNzcWCy2z/8QmckWo3AVbfPC2HnuZfnbMwhc
	 ToxqRnM5m2Zk774r3pfRkR+kJv8bC9pK0nQXzPzSgokCw9yjcQmhP5W+2YEbLgI1tK6j9
	 CSHAolArgRjR8nuPjVlAnbf1JrZKXJYDP2F+lKC49BDmBxyECAVSXX4i4O9GzckctvXSy
	 NogSQKCxRgCSDyh1w4Zr89/Sk9v/EIhuNoC9tslYBnOXifCVAxva5survwh8n9ZH0zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iAlNjyp7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L62mqD16;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CBE606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 05:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99CBE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iAlNjyp7;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L62mqD16
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58tWY736448
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 05:25:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cgpXy2I0mWfoeDil/DjFZ3
	V5GGUnlUYBOrbxyYxsfjE=; b=iAlNjyp7N5LrjqDPqdb27n3z6eE+NclqLs7jcn
	qXh3WGzeRyZZO1hMEwzLbndYUQPuTxgHvJ+qpQcNVzgGXNitSwjCfxnXs/aPSLgx
	URVKPXWzbEcKZYaKjZB7QTrG1P+bCEE0iqiPPupqf6450dD83rRkhHHV02gotK7Q
	Ck8lD8KzjYxLGusjyZFubM+8pAC634Vdp4O5AAPCfkVObQEPduSZhk+2vjyX3daS
	rOR6EqEb2VLI+hZqNjp1mMtK6ZTn8T/juO0K+/TBsT2t0lVFHVmMooX8Iiao5HxB
	YJ8XCWfA1KiapoQU4a2CI+qHG3bntis/JgrRgtU3qxgAOYhA==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqr297-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 05:25:13 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2baaf7599so2181193b3a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 21:25:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797053113; x=1797657913; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cgpXy2I0mWfoeDil/DjFZ3V5GGUnlUYBOrbxyYxsfjE=;
        b=L62mqD16VihMab3XHrVKI0+j+Vb3e0qgPPBPB5YTjHsEzw3QkWfE7qiWuJVplqTqWX
         czSuyULUXq2dpVcmEKDiNyTqgTpCLu2rpFEKyPEauc/P9J0rWgHyCVRWOXyheF8X1enm
         eOCGPVmY4RsvyXqQZ+NSQjdwTCILOhVZ+X3N9MT9GtuNqxG8rQw7vyVg9DN6ekWRejh7
         p+IlXjwc/uRgk84bW9kZ4+jszZvem9lcsSP89/BKfdQiPnfUi8/m8F7K/SfIMQqeojgW
         w4nYo9rBM7nIhrfOzHX6nMsSXiAnyUiSCk6ASLVTWiZRShyQZHGXvHeGC5b5F3//UVG/
         k7/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053113; x=1797657913;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cgpXy2I0mWfoeDil/DjFZ3V5GGUnlUYBOrbxyYxsfjE=;
        b=rtey/0xIE9e+QP0Vyfw/QshH7n0aHUsOn3ohKBvnSwOSh5gsskpiUmwC1c9P4AtB0b
         eMs1oTUDGH2tfJ7CxXkufP/mEB/cH9wd2U5xGBSfBjOZfTqy+BMLEIAm1epLzzlYR6Ll
         mgm68/Yv9JxfQ2URCCTnGRvo2JAerSVQGM8vpX/MqQO3sIruPRLlQdXtEbf/btMCohxp
         tl32W91DiSxjnr1U75XxCtwGFdb9Y43GZjyE1pOmJuGEP1P9vGtCTUVyMnBRYz1sZqFO
         1cXAWUjyVlqMg06ae7ktpHtyM5FD7IzS+FViWAOJc5FbKmsCpocHRIfHuLt7EFoE5HtO
         NEDQ==
X-Forwarded-Encrypted: i=1; AL+hErH/Ca8vpIdX6fZv7lDwVZdXHjsr2l151wYeSYJzMml4Dexr4LjycnkR7wYsN2UXqur/67SqgeHPpTwrxxyr@vger.kernel.org
X-Gm-Message-State: AB4q+uG/Q1ItT5j0R66UDic52dd9EBNOzB1HOGZZdvtk8cDtaCdORRrj
	l9MwRxabHAEiUjCgnMpgrRhBa6KmDgDIR9OLLzaOrqhXkObHrQU7ALCMfUBgBcVhYSHvkTNboBu
	Hm6G/GXjD3PBpbWoPt6EZUMaglXk9l2pmriHqFelDA4GjES7MI7J6D/YJrWa2Xqi3VYq0
X-Gm-Gg: AZFdTZcstHFvbdfduFlxMsGvjuJ6PQkSgsp4Yu4Vzpkk7taHkQwz5hOTi6Vml0BlHCE
	hRfwwYyTssHGhZkcFMhx9pA7zZd8MKExyDb28gtyE8rdawzXbTBW/lsQYWSkOE25QDCbOqBq8+/
	8vLBIiKATeFIf7ceY91QTU/NEB7J+bDrMnJQnqUY2Snn5wkBxbQXmru1bveBZo2yByW9hyCRDGp
	DlDwOnoc+Bt2tnxlkrSM3pDyJWoHMq8kDVrrMjkklzbG2SVS2K/UgBZ3zIucsMpldB5xpCZNZbU
	OtxdEYhzsbhtvvmku4AxnJyFFD5CpJB1x739s/MJ3NB6plElH9i43eQP1OTTOXZPzL3zn+WZKCt
	cY5T+TyMvY2o4UqjkIGqJStdOUoMcfVHV+myjXnNbUDtPgYa9TKxTu4kqrYk=
X-Received: by 2002:a17:90b:2e83:b0:3b5:c67f:1ab3 with SMTP id 98e67ed59e1d1-3b8e05bfbe3mr696360a91.12.1797053112793;
        Fri, 11 Dec 2026 21:25:12 -0800 (PST)
X-Received: by 2002:a17:90b:2e83:b0:3b5:c67f:1ab3 with SMTP id 98e67ed59e1d1-3b8e05bfbe3mr696328a91.12.1797053112352;
        Fri, 11 Dec 2026 21:25:12 -0800 (PST)
Received: from [10.213.99.236] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm6839613a91.11.2026.12.11.21.25.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:25:12 -0800 (PST)
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Subject: [PATCH v2 0/2] misc: fastrpc: probe-time DSP capability query and
 unsigned ADSP node
Date: Sat, 12 Dec 2026 10:55:07 +0530
Message-Id: <20261212-master-v2-0-b839181438ec@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALPaHGsC/2WNQQ6CMBREr0L+2hJaKhRX3sOwKPVXaoRqfyEaw
 t0tuHQzyUvezCxAGBwSnLIFAs6OnB8TiEMGptfjDZm7JgZRiIpzUbNBU8TASivlUZZKVdxCkp8
 BrXvvQ5f2xzR1dzRxa29G7yj68NmfZr55f6MzZwWzTaPQCCGbujt7ovw16Yfxw5CngHZd1y+MO
 cg6tQAAAA==
X-Change-ID: 20261127-master-3f445438861f
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, quic_bkumar@quicinc.com,
        quic_chennak@quicinc.com, dmitry.baryshkov@oss.qualcomm.com,
        dri-devel@lists.freedesktop.org
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: O3OOFeXGIcB2b8L1ifkF38nR1TXESou6
X-Proofpoint-ORIG-GUID: O3OOFeXGIcB2b8L1ifkF38nR1TXESou6
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1cdab9 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=ag1SF4gXAAAA:8
 a=COk6AnOGAAAA:8 a=e5mUnYsNAAAA:8 a=8S8_0dhFeDM2a_gVXakA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22 a=Yupwre4RP9_Eg_Bd0iYG:22
 a=TjNXssC_j7lpFel5tvFf:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX/44INmjX0CdO
 7dbutGtTMysyv7dJXfyqN6Zq7LzJNi9w69EtK8mfkCWbJfwka5bz6ClU9aEb107fzSD2sCq4zfp
 aet74Ue7Xe20UQ7Bv5CWVzx9Z1pWBoQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyMSBTYWx0ZWRfX/21RhMOuLiZE
 CRQFYfjX1A4Ewdd1t1UUV0LgKnu31xCnq+iuGCYwhpMvfvStUtXNyX9LnYT1e8i+fq1tbrPa+Du
 7OWdN/qZpYksO/lz/snrkfKGMOAY0N2mM6KgvOllDps3QtwoNNbmaOEC+vuGZvJjsPVCf8vM707
 9kkOpwPrIl6yNT8VlKED1ShflmNIqB8E+BcNaC9njXw2FH4yxEoyLwORUy7PsRf7XCahYMNLzTR
 H0PRpuyE4rU3VNG+vU/7e3H9SwkXzx5pcYLWkmWq8H4UBLveZO+NsghTf07XUCqaYp+lHu575t7
 NBEJbMQpiLPpwSwoFlLomkAXl8WDPo37C6KuCo+AHO4JkB8d9Z+xDRGkuo+S6NBPp/zIKhaL/NQ
 vuFWz5mW9bH0o4T5eBfR5K1ah0P7ZMNLbiHMQSvZ2chhca3S2I91Rb3bMKeFrL+0v+NHEbROYj0
 jkbsuQ27i5jqkKBZk2Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120021

This series moves FastRPC device node registration out of
fastrpc_rpmsg_probe() and into an asynchronous per-channel workqueue
that first queries the DSP for its capabilities, then registers the
device nodes based on what it finds. Probe no longer blocks on the
DSP responding.

With the DSP capabilities known before nodes are registered, the
series also starts creating an additional unsigned PD device node
for an ADSP domain whose firmware image reports itself as
compute-capable, matching the existing CDSP/GDSP behaviour, instead
of only ever exposing the signed node for ADSP.

Patch 1 does the probe-time refactor (capability query, async device
registration, and the locking changes in fastrpc_device_open()/
fastrpc_rpmsg_remove() needed to keep that safe against SSR/remove()
races). Patch 2 adds the unsigned node for compute-capable ADSP on
top of it.

Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
---
Changes in v2:
- Move kref_init() ahead of list_add_tail() in fastrpc_device_open()
- Fix checkpatch --strict alignment on the alloc_ordered_workqueue()
  call
- Rebase onto linux-next
- Link to v1: https://patch.msgid.link/20261127-master-v1-0-f998ec22497b@oss.qualcomm.com

To: Srinivas Kandagatla <srini@kernel.org>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
To: Arnd Bergmann <arnd@arndb.de>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: quic_bkumar@quicinc.com
Cc: quic_chennak@quicinc.com
Cc: dmitry.baryshkov@oss.qualcomm.com
Cc: dri-devel@lists.freedesktop.org

---
Anandu Krishnan E (2):
      misc: fastrpc: query the dsp capabilities during probe time
      misc: fastrpc: expose unsigned PD node for compute-capable ADSP

 drivers/misc/fastrpc.c | 337 +++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 284 insertions(+), 53 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261127-master-3f445438861f

Best regards,
--  
Anandu Krishnan E <anandu.e@oss.qualcomm.com>

