Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867680;
	b=VXVIqWsH3y8i7pL7soiQjIhbMlD14EXqe+bLqK6+UCztLswf6w0QIxPybbrWzRPboaXz
	 71lv9uiY0l/gMcmQdtxhtykzq7n2y62eM5Cv11tcD1JthGjLP3cQNEVBW/Eo2bmeIOcJu
	 Cm/yDymveKdZ2GE13L7C6V9t5X+7qDbL4v6qS2Rde6hjTT//ZGYy/FrzTDSB9Hdw7M9jp
	 fD5/jabrRDA8dhzL/enp8Q1UU/xHKEkOoqyhgSgnB+bQ1Qqfe3CxKKCErzASNlyA3df/B
	 TTpXJCEwieW+69iNhkZJF+mAYGMDty8RfS84QpEEBY3zEvl8lwzCa1K7v+7cKgqLI3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CDFzWz8jimS0KQ+zKLdZyJvSUbzYMA/shmWBbSDkj5g=;
	b=lDizlh6E7CEZ126Ci8FhNMfP78XUQ0Tms8xT08RHBYqlEhAz+GMdCXDyPSPIfTuIn8Vi
	 VqtZ2ykkW1zjFAFpn6u6gDCNUh84ZuDcErWywirOtmD6IuPMHaQYNXf87ipUFmCNd1xGH
	 O3G5RfGuzKUzASEkoB5/IH1yulxruKG2qQdSadbowU5xfaCVfAhlm2oykhC5PieKbDm8O
	 d4NYY2LiqLrcWlketioREmFxrOVuUwjNvUhqOAf0WUW04zCK6I6ZyqbQJC9WwDRz8GZyJ
	 qmed/QMd2GMe4d1FJskYQo3u34Rtp+Y2JCI8XFQKdAMTsj5Itqn13r4KKiH1Y2hKHLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HCVaCXvS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=St30JzuK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370AE606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 370AE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HCVaCXvS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=St30JzuK
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQqpB877542
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:41:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=CDFzWz8jimS0KQ+zKLdZyJvS
	UbzYMA/shmWBbSDkj5g=; b=HCVaCXvSKv6HiWrtzGc0BoSjoxRqK72XsbtiUw53
	3W63TUFpEf7DqUYuxncmSGidQBbLwD8OTE7844M+Pw9eiL7rWpaVXEXjxZta58Xn
	hWCHGrCVL0Y3dXpZf/sVgdY3QrwcKBT5+Dk+EPJA51dD8O9ZQ1D4MRBrk61cBMgK
	yTGyYp2fbPnNW11RTX+51aO+JWBaER60XtfVCDJCsw6pRQkcV5XMLXExzvzRgm+D
	XX4GyrW9/wqixKjxtIboAdROZVFUsqrNjtjFL/c5NR2DvIIPzwwC5LGsgVWM7jdA
	6Akr7Bc1nH47wliwG9RIFDaf4m99OFS8aJGByqRMVs1GKg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0xab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:41:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so945203085a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797867678; x=1798472478; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CDFzWz8jimS0KQ+zKLdZyJvSUbzYMA/shmWBbSDkj5g=;
        b=St30JzuKDWGbTTeLd2ATrxJ+71ptrzD77alZ9ipvxR99nSNMHnBiao1f+y2+CxknYb
         81zH2IeGFPXsZ7q7fc/ugGkJECcgwS/M9PDn5GVOxnmZKi7sJkwtezt++MA2OhouGPAl
         4eIa6Mq3C4Yy7yhOYE6ZefBRWkCDtSHRzBqQkWggvawBeaWhxIotrgugVmNn+Kf8FQa1
         6RXLlpnTbFkfuQs+HargINHcILklgz8nzssBA7bMz3+fjXy4PRSifC92TnCnpdWpWUEp
         m9wSiccmEJ21gXmrw5KLZ9bCTj/1nEAS7HHbYLTm/OaeuCnLFdpkH21cqhUGw3xm5QYH
         gPPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867678; x=1798472478;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CDFzWz8jimS0KQ+zKLdZyJvSUbzYMA/shmWBbSDkj5g=;
        b=roLUX+ql+SUwllf0fczB3WwxWQRFxeL7uQgsypouZE1sMLHUlaFAPEsxug835QGwtP
         D/HFYlWqUat8nWsL/RY5ci0yrzzAg4TLSNSxVbpNEhUrhSVxpGqaSMwXi8Qpex/fzeFl
         4Ir0FQ0AfoBSkNULykXkfmGjFbe/61cjKf9SQpkdfFI+BTyJuPffPIufRZBktlrwTdKm
         k/wX+Ad2Q1FxsJRt8/jeJx7nwVRd8d9fZ12i9blHUwk41aDqhlW4FrfptvDjigZaDTdb
         pVxF13s5kFhqVN0KSw+EoYGDZT1mHC52klW2SpkNDvdsmKDETl9Cu/EI/a35+LdUadhg
         C5IQ==
X-Forwarded-Encrypted: i=1; AL+hErEOxd+y+MQiYecfiTcKo5aTzFINpkyeAH/5x4hmBAOR60j61qBIVhPhoq3PbdXuwiXKdOh59EueIZ2PDTU4@vger.kernel.org
X-Gm-Message-State: AB4q+uGuzLUoSJVER9vOfAz1ECn8Fil/PBs/TtI63xCQh5fOs5PVCLNC
	vX8UMZXemnxUZvgk9MjDSHWHr49iuvEUgy6ylaYOJlPB3eFjST6I2hCAMV6S3PRsEUGlznXBwdt
	l4xmew8XhQ+7eJxlVsZc6ZN07Z4ncU+xjsj0wZFmmMRoPa23B2XTjPhDRcppWkzgEXHHB
X-Gm-Gg: AZFdTZfP8BpNNh2Xh0NJ7udAFTEKHjaw22r9riaOIzHU+84xucF9H0Ye86WQpBGtoHm
	gGHHBtZIWfhXpDv9NKxykKtEWMzFObZJ7y1kbVFtQipBcq88DpOiVAooiwmlF4Ce+eE1sQhuNKj
	zQitA/b+2ueuK2TJFGBrYVpvkSaGn8oQfpz9Ht1D/87Gspqc2wqYEyE1t2k7LG8hYLWsDnGBRld
	TsJDygufnfZMv7UTbEEQPl2qWq9bYw4s088+BYyj4iJOEGQzz9oF2dftWNYZZgZ6pVQsUiFKL4q
	Jz3CfT3TUwSpNsBQd4zJXXD3bME78SCRmtH/Fd72wgXW+lr2G2uHCCfT74fs0WUw6XISlhsETr7
	aM+RwjzXCZvy/ZtPZIDiBP2Ro4QL/LDKJEYwTCkrEZyqRPJ1MmhQ4JCx7gBG6xUtkkjKkuLQIBJ
	hlNszPo/DtuSordCKQsRN5c0j78kdwsCkHvrgzFryojmgChZUqoDwYAT7y14fV5BKBoaHkL9dU
X-Received: by 2002:a05:620a:28ce:b0:94c:9193:af3d with SMTP id af79cd13be357-951dd0dc35amr1452421685a.36.1797867677947;
        Mon, 21 Dec 2026 07:41:17 -0800 (PST)
X-Received: by 2002:a05:620a:28ce:b0:94c:9193:af3d with SMTP id af79cd13be357-951dd0dc35amr1452413585a.36.1797867677335;
        Mon, 21 Dec 2026 07:41:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a85bsm1489520e87.72.2026.12.21.07.41.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:41:16 -0800 (PST)
Date: Mon, 21 Dec 2026 17:41:13 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
        linux-integrity@vger.kernel.org,
        Sumit Garg <sumit.garg@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] Add TPM support via Qualcomm TEE TPM TA
Message-ID: <hf4dtpauttlxyeilhn462nwe3k5mkefuztzgqkkwd4z3auyzae@7e7xbvsjk5ah>
References: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfXzHSlcVnmZjTV
 9wNvWmzMpgVK7Fs0a4oQm9EAv77223OwmbJ/RlRvIzQM4Ru//BVu07wSpidaxccLDajtaFAt/7y
 EEg4nyIskVz+6PB/PKL+DGg3u6kMvmLcl/2RRMbkUtIMnxQFNETtf9xR2ESzgMkg+0EE5/hZONd
 86ic6T37/ibZL66di96/NJXp2VDT4WqIqh6FpcbtzHa7Oy1SYBd5uWnuLvQFc6kEdswPz2FPVVG
 pFu3aIF49r6GG7Gg/oBeD6C48orqhPj4oxTcAm3eSpzvFGR5VIHIjpFiYTwSBeVWRLObAhqtQFz
 z3nledUXrn2SSwlZBr9IDx6apT70Y8JXL4TDxM7NUWZ1fT7IiItDmhEiYR8lyHrFAFjIqDLZwh2
 7Vz+wBXcuh6EnAhU7dKJUDn3MrQ/Xvo+d8peqSC9aHKk3fl743T1u8h9bgOkzCEhi85gD3anzXp
 lC+v7vCte0yYcfRCt5Q==
X-Proofpoint-ORIG-GUID: tzwgEoM4uPnBIRAoTnxwpWme9wAJW10w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfX+8tlThMF7kR3
 Y65MA/xnAgxtoG3SL09j4cQHam8J0hismywnF0NJpoWUMsgsgxgHvNZStRHveUS+lTfER2rpnlj
 GOH17AAKOqq6+jaWg6hOxvjZa09M/3o=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b29489f cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QTb_0JKWY7oM6lVZCfEA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: tzwgEoM4uPnBIRAoTnxwpWme9wAJW10w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210038

On Mon, Dec 21, 2026 at 08:50:34PM +0530, Kuldeep Singh wrote:
> Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
> a non-secure SPI channel from the kernel. Arm's Base Boot Security
> Requirements (BBSR) v1.4 require that access to go through TrustZone
> instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
> fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
> Execution Environment (QTEE), which talks to the dTPM (or implements an
> fTPM) on the kernel's behalf.
> 
> This series adds a kernel driver for that TA, built on the QCOMTEE
> object-IPC transport (drivers/tee/qcomtee/) already used to reach other
> QTEE services.
> 
> This patch series functionally depends on below(first 5 changes specially)
> for qtee service discovery.
> - https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
> 
> Tested on Glymur-crd target with tpm2-tools utility.

Please mention, does it work with the standard WP firmware? Would it
work on the COTS Glymur laptops?

> 
> Validations:
> - Get capabilities
> - Random number generator
> - RSA key creation, encryption and decryption.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

-- 
With best wishes
Dmitry
