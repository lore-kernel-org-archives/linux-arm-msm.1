Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869156;
	b=eArAlL5SAOxsnbuBo6EJwkj4xt3AQgRYQsQoYvlFOlWbMDfhAZgRTS9x/4Mr4XuEe0CI
	 gfVNO+hyfaH7uc81JTlDWR7Jbir+6WL3QgPf7IzRcpJOpL0ADfkFRowg/bvzBqTLXxCll
	 dttFmUS2gxDKkv7kPrdPIpHYyGd6x6yXQq4tEvUvklrDbvX9IwBV2BzMKXQudvH5i/YRo
	 pdokz2ishRQnYFbzZoAhFmo+x0PIK+zyCv+bRNnvcG1b6uIvlYuOUCbEoG9Zs0hZtGpXP
	 t1MAhTsdRnaiPl+KPjU4rA78qFLmnzM2dFfj0G1ulsgVVj5keynBbkHWxfPyciNZsFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=;
	b=D3RKMC65EyLFyZqf3W2TLE6pEC2kkgN8QTfBkiDBt8ZWL/WRavqo/DyLIwxAuJ3yVnKW
	 ZVTyhy9MhksyDza6mQ3MAy7rG5xVDXl9Rbc0h0k7WE7nx/SWQgplp99wJP5PNaUxd9PeK
	 GUYUYV/N+89D2GrRQBkcFolGi1C+NPKwHchkU7NzUYTOr3Uw7QorUCuCn9Ob7HqxBS5kY
	 NBKBgJXnXziIG6kMwg+kuTNRnHejx+2SmrlOfMxH8LK/OVAs9SsbaD0gsPX8vaCO5i1wd
	 rqiuCo5hM72X+Z5H4QnIwMsZG/IzTt4ZYSdWpSt901nWogVTIBA706ixgd/s6eo7NPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5O9Hxkl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXNg0KMd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8EC606A339
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C8EC606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5O9Hxkl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VXNg0KMd
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFR6lc1569999
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:05:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=; b=G5O9Hxklb/3PNTa2
	oEzxXr8VYy83SPlZQ4v82czdL7LBmlQ9jTiRw6UDwtI/CT4GxF9Y895bYAA0Mblh
	uRqJgi2qBQEFXl3IqMNpbaDNF6XmfcnszsQTnaV/rmIHyfv0Zpn31AvB3ew5FbCG
	aajbMWqACG3em/MQGLNxfFSo+pnf1uzeEE1XH+gmtr1/FlM1rX9ODc2VrW/2cksp
	UpxymqXlsRKtsnn0rn749Vk67E+MxcPzJOH4Zu9GDetoeJF4yxP8V8baVlSNMddw
	x2BTJah9jbDfYtgcffeuG8ZOXylXNfYC7LVsTunWhsEXr8egOI5+xjeWbpndhjS7
	lfKAaA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rhveg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 16:05:55 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b9128f4089so2008127b3.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 08:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797869154; x=1798473954; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=;
        b=VXNg0KMdM1rEfqZlJAxuEr+ECSxao9+bphlzdvkpMnn3bMGLi/3wnOtoPR+xzXCfkk
         pqbwpnBHW7izg102uX/UVtI7gWl1rpW4JUvRERQuqGlsE1Wvo8EBbPtWhqGiLcbrBhZT
         wxNXVsr1EJOUaNje/aWKu0z+U70nNAEUOLSe0MPEDvRrdiA9Ot/rDbzzq4YOaGZidGnz
         4G8LojxnlJ87xgw6j702W2SJPtwhVfQsk59NjPYKZXqmhqMXCw/4tJVuKk7OhRvGgnRq
         v66JOX2wpSy3kwY8ROE4r5VPZep9cXAh++hQDN6lXcJYVSJPuA7RcWXDpNGncKbulkge
         LCIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869154; x=1798473954;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dnTfJC5XEqfc3T1R90W7ZvGd59yng8+kdSX5FNJde6w=;
        b=jQUsKOPn4KvSxhuGyVVSofF5X9w2nsLn4wBOCyTADS/FqbhQPBKY0xVmfidAgnE05O
         8HWoeXNDAlp0GigJXL3B+JeDBsNHv3gVN5OMcDlahkL6ZiFXu7eIhtlk/Uo+zHVL5CaL
         8QzdTcnN0kvFC9otKQBgCRiyYmMUUXagGXyyEanOtaYe3933WzlYlZY/PNwwXPMMc2+Y
         d1jr0iuLH8tja5xQgEUyNLR73BjawMRWY0kjE+JMqYumxJG+AIVmZsoK5YHPIe61taOF
         qiT8xAwPAEh1m50SDjDpnMB+aoUcJHinSjdcLKma/VWaZy0pFLZAy7dtqyhiIBOFeukV
         mZiQ==
X-Forwarded-Encrypted: i=1; AL+hErGZWibd4ZW6Hy4fnjV1MNj/j1sYH3x2KcAf0qCWG1XRc3TCPCZxuEtCz+dstMh3CGYJEo3hyC3x27GEYDnk@vger.kernel.org
X-Gm-Message-State: AB4q+uH51sNRkDSd8Azq7WOhrBqhDBhyPUrbKbvBT60hWsNZh3Gx3pgY
	PcP8enA4CV56D/wi18XEO5PkEbOPvCWIPbmaPr+upDA5eqNxhNYfzujFn/4mix88FgUG9zLsUsd
	cbjIsj7bdjHGev9WG4ULr+5JFHqE0qp8yNozcm3GNIp8Nwf0Oe73QB0lLk4cKsjTZ2MDc
X-Gm-Gg: AZFdTZdIP7lskr6pQo4n/O2wlsB4vJOvGW5tivB1k11OF0HV14Z0owjx2KRG+hpAELp
	PvRCKolJ6ZLLjsIqoFOO4LWMLADtjoU3Vzk/hGzfIOWbs2kJPxhs49lWGPx2OozZrYBkkjWcWUA
	QZlIZ/1tLkwVKI3fJPBhHvA3Sj64Nq473DgDGXLPs3FxGXwi23Ltf4/IryDbcw5qNLWbcI19zut
	lmAVA33FTfR+9SOtxN8Qo/tX/j7b2NJQvmbcnFJw7qY7COUlu9616zD1J6d8ZCLOtNS6+y3jPSe
	tvxO5GVA7wcvAQo7tAgjYVMDDmBkhY4KiWm5rLIsDrUs6iwRPvTxIEL+SPUGoryj7t+o57jHQpY
	6RSk5sZbmZTRCwQzwD8WhtaQvps5ywCbFp7Rl5Lk/nJACriBu9+gT7WlZ2RsqNMdWdbqi/Jw+QK
	j1eTpsmdZD26OCBPQbVYqPyzqS9g2/sSmsiLwxp3TMlgb8YqKMtxM40YU=
X-Received: by 2002:a05:690c:300b:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b911a54da6mr1510977b3.21.1797869153675;
        Mon, 21 Dec 2026 08:05:53 -0800 (PST)
X-Received: by 2002:a05:690c:300b:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b911a54da6mr1510717b3.21.1797869152774;
        Mon, 21 Dec 2026 08:05:52 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm27641537b3.22.2026.12.21.08.05.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:05:52 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: add the missing CRYPTO0 stream ID
In-Reply-To: <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y>
References: <179774152738.10793.9216951725057115256@oss.qualcomm.com>
 <ayjQXbWGSF0i1vPW@QCOM-aGQu4IUr3Y>
Date: Mon, 21 Dec 2026 16:05:50 -0000
Message-ID: <179786915085.75427.12696942905916941345@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfX2SQyxpocqfRT
 Ci8O+TNcvjONHn98P6IKs4dgIz3GwvfRhhiL78nstolODYLMRP416QGaM+qnBUmBfPtUEOGOUX7
 fVJlwbKwFEOPqYcDSObZ/VL01VK6ZP7r+RTzEWPFcS3STOEpvz0oqy+sZwWQxjC7dvbBfxl290l
 +2Ujss146dF3UG2Vr9YT0f+QgnWBGFoUKF+BubzLuk0fOYk0mhIqqoTdr0nN4D86ChygZLmAzqO
 NMBb/qpYX0LgtX+0znkQHGWX4jFMHeixo02/0RRVWVDj2mPsydzz7eh409vpK9gpCp9My9Y3Avb
 MuH5H+500WFDwUmPhQho6WrAtfXGOkbQB2Ueb/hj4GL402dJRUp4nM/PBaYIhp73fOKO4KHWVWS
 hKsIHpZNNMxookIPBITEUs5s39BMxFZsyb7//AHeJJv4jeczycc/pTph/WTZ8DSxapvbovovdRs
 vvWQKxH+9TfF9keDHhg==
X-Proofpoint-GUID: AD9ioK6xohWlOHCAvFlN754OiaHpa2qC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOSBTYWx0ZWRfXxEXmveufre3K
 lIABFojcxBGmZi9GepLpenUZA/yEq8aQBzHCPcGxVoJDJZzAQc0ccqf/+KWuqZkW8Yaij1f4Hu5
 LKS4gDcYKQJCCA3NnmBKQ4ZKnDJhBRI=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b294e63 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=spmqdxU-nbj4aHTEboIA:9 a=QEXdDO2ut3YA:10 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-ORIG-GUID: AD9ioK6xohWlOHCAvFlN754OiaHpa2qC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210039

On Sun, Dec 21, 2026 at 03:08:13PM +0800, Shawn Guo wrote:
> What is the setup this reset is seen? I would like to reproduce it.

Nord Ride embedded on next-20261218, with both meta-qcom and meta_9_4
firmware. Enable crypto and cryptobam in the board dts, build QCE as a
module and reload it with the algorithms registered:

  rmmod qcrypto
  modprobe qcrypto do_register_algos=1

The self-tests push the first request through the engine and the board
resets right there. With 0x1681 added they pass.

Tyler
