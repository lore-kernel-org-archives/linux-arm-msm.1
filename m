Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320570;
	b=5BYVeRSkOANVhX/PVgFojyRw4Qdbs83AU4kgnQ4parbqcZ5QLE6tmtRbEvdiXjJfQrCb
	 kVSnNC4Vok76rAxuRFh2kEZqGcU8zGKMbBUUTyF4JhrrYlRmOUOt9JEASOsJXFdn6LySe
	 NiGElR7SroisG3NjfRMfgZnapeyZqjM52RQfeDPVKHmeXxTsIpOfUQgs9MXfcMZzaQwdl
	 weiiYOe2gzi9SmXtGV53I08G3f3Y2FYqGb7uam/4FSNDtwcUd19LUni7pgq0tS9l1K+tU
	 HOiXUVx2fACn3FPFvdT5o9w1RBRXJSuERjJOX20v9ibBoPWIerh60yqnaL9NjJNZ3Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320570;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NZeknwjrfRqcALZXoxjSJlejfxMMJzCeD2KXyaFfOkU=;
	b=FYSwtaO8oCAPQZboxUAxXZt5OqBJxly780k3AJh4qze//D8lfR5LarsL0rLkN3Kz3rew
	 H8mj6ltaWfupZWVSmZBXoaJKzp68txGc7JPUwe1R+w9QN0xdSSx1wUpkJNetpXfE23iut
	 m/r76x24lXArhJW+06W+yzF3hCaRRLz6dLWTXGRxYyEatH3mN1ZOf1nSZWStVm8wHjN4A
	 cAWSZQrlgN8O5UjO9+pUm57qYGAGYZOg3v4jErnnZjQ4GtcE/x2QQGVnwnLq3O3rurwaC
	 K2Bo8S3G5qdWXlJtHSHqN5raruxBenfYNiB0KaSo6cPB5nImGO6zFtXonjW/XVfOYqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ3wHJ8p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvtTenxa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4925D606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4925D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aZ3wHJ8p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvtTenxa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GRL23215759
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:42:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NZeknwjrfRqcALZXoxjSJlejfxMMJzCeD2KXyaFfOkU=; b=aZ3wHJ8p6AttRU9q
	W7MXLhDg5cSs7xxHlska+uVWD4rU2QlOdVBzCqbvk4QWdviFOepqxvlMqqUEJfUH
	QusGxrNJ6Q4m+8wHu6iows6eyNfKMDPko6VMblOaj21VxBqDA2dzBXGkqOJsj20+
	rR8c813XdxBvo2aERdsEPyqBuBipdogM6S07YfiytpcykJ7a2SmHwf5GcB68yuNx
	4peZXppvBpMU2kezZaltpLEfkIzDFUQgo/ijMsHFdWOMRVfygvlIvvrdBaSZ0PE+
	kUjjpevvXXUTugxbB2xg7h+obqD50kQx/AU64qjiX02Iy/GZrSy9paake3CVsfDD
	KJYyig==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gsyc2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:42:49 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so371224a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320569; x=1797925369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NZeknwjrfRqcALZXoxjSJlejfxMMJzCeD2KXyaFfOkU=;
        b=IvtTenxaS1F6nxtr5+E8Qqs5/S4GWBz7WaYXzvIRew6wIKy07Pmfa/jKOyi5GHdj+j
         0iIdA6A1uBdd/ToWJRUv2hLdU51mcm/Q7NvTBsrvhEpKBV4xo0uJN9h67b+41Vl511Ru
         2R2jKNJLMoODaW7whQ5e3AVhmYvVkW+cd2c99KbFLIEJmWWfmk6OATWcRRsZrX8X0rAI
         4OnOLorOvgzwrDLj2v/u+RUI7NKyEaP6btHpNddAAnuWew0R6HlzB8pdBkCqYbdWwgGs
         cGYm4mU5Z62Ok19b15lJkNZdeaHgVM1HIb5w1kEsKV1yEEncd2Ilvv9+RkoWND+FjMwg
         tzZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320569; x=1797925369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NZeknwjrfRqcALZXoxjSJlejfxMMJzCeD2KXyaFfOkU=;
        b=iTDL9Us/bvNr7BIHN61oApZ1bhKvJWiXTOt1aec5df3G6ncsBpFGrxym4SEUfZy4RY
         Q6YC3AjpVaHVx8M6GHmPxRdvs9UAijFYNbYxgw/QCRXCbtaNt+wVTmNb97wAWopj45kc
         w2W/2UfVxLxIEXyPSMqy3VfzYEJAxU3+rQHMP90GCZmUVOygyUcbSzxhW1uMVy3RwUTm
         3NdSWE88/GtAhZXf7yBWJ5m3fL4+kdJ2Y7y7R49GfNeEZbjXBoib37H8SyCHw2BK6eRe
         3UV1OyJ/g1lu1//eVUoYyH/pqtKIZNCcBTWMECd3NrkM46DfqEUAFF0kLfH0WVp99BHl
         rbbg==
X-Forwarded-Encrypted: i=1; AL+hErEFEUaIfcJawlhlsMkYKAYneYUsqleXifdoc5dfM42CVdePbGb46gSivsdZ8fP/BPKRUHjkYxOiSPqpO/ZT@vger.kernel.org
X-Gm-Message-State: APuU4Z/4lYn16fLlyUOyyPFvRF59ijLE8ynECGElkjtW7NLGQtOTpNhN
	AYYB41e1e9CZutNeJh+Jbc+PiSPbznEgSG8DNtVa5Rsm/7O968KmmRcrZ6537hLx8jq3+uACUrj
	bDHG950hbjr0v0ucYNAfUwnlHqN4CHz1updRqQer8ZufLwoFdcbPJAW7P3m8urjvVCzFp
X-Gm-Gg: AZFdTZftxsfbuKwMKBTDMvO100RZt+BpH7WlMERsLPtmZqWheDen654Iz4wXONUD/87
	7edE4cYE3vCNDtn3xqt9Sp/uWFgXT3uxWuVJOqjVR632b+uekJAen3WQe+R7mScTcdp8rlGhzP6
	/nTMfmkBX7VqnzziRs0J9kIkHTLWKw01TiUbA4ybZRl0RmyxcFPqLalInqW3CHv4GXaP0C4GdXo
	8186nvSXIC2XP//rhyZlrnPITQdoPaJD01xGN/S6F4Ywss5X1mQijbn/pTXngCCrBwMZwTNvpun
	QPQqE73eykRSwACUBzdVgoQXStBPvPQp9XKQRygBZ4WGhoWYNjyGCQCV2kljnC6RodHdsDxxg9s
	vuPwZ3MDiYHsSmXCt6gYbaO/fm7D08+kLN+QALwZHGgzSpOQ/YPY8C9v4tkL8AFAtOMt20uf8Mf
	ikkOD9MrUK/MQ=
X-Received: by 2002:a05:6a20:7f95:b0:41d:8af1:cf0 with SMTP id adf61e73a8af0-42341e1b65fmr8555621637.55.1797320568625;
        Mon, 14 Dec 2026 23:42:48 -0800 (PST)
X-Received: by 2002:a05:6a20:7f95:b0:41d:8af1:cf0 with SMTP id adf61e73a8af0-42341e1b65fmr8555591637.55.1797320568134;
        Mon, 14 Dec 2026 23:42:48 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c845ed7dsm776188a12.21.2026.12.14.23.42.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:42:47 -0800 (PST)
Message-ID: <851bf7aa-53d3-4810-9f62-cd7105ff6926@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:12:43 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/14] arm64: dts: qcom: sc8280xp: Fix fastrpc compute-cb
 nodes for cdsp
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX7kibyhlubOLH
 pzyXINJ23Q8nUEbhV4QgT2SQvO0AJfOzYNYYJe6j9n/2wFt/wo1Z3OTiBaVrj1YYiAgE/fAZafO
 E0gUS35vmXUB/Wm8LRcmH2maOvhbK5k=
X-Proofpoint-ORIG-GUID: 9Db9fjdqcizbfKBATW1qEwS-JqS8d0dx
X-Proofpoint-GUID: 9Db9fjdqcizbfKBATW1qEwS-JqS8d0dx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX0iIspE5mwcZi
 F8Br7CyG/Gcs0aqlZQ7TjGcSDsi18p6Nsm2qkFmMrLNSpKNiVQwz9XWkieafGI8bYBD4uHAU42c
 uYGzwKGwb/sx4wzoTI8MCvanS32Jp7H3x1H/1TgKxxDfshAejArGvqTsvucMwfamx0PCuRIRRyD
 Otqow54xe4ZzzE5WIqfkaDXpx/mNZwiFdJNSi/hgk8q0R+zMRdolaMh9xqR4HPWiGKWascEnR3u
 rIXjF77mEDr124ken9jTFEP/akywTSc4JbQeFK9Rvw6PKKe/wVQFaMz/uoYMEQUBsCOc/BfojxD
 +eiF7TRnQQWkv8xJiGqcEGqpQXOu6mFkS+OEn96c9/ojTEkcTCIUC2vCY3YB9ymhp8EE94jjdm/
 rlshWeACxfyrcdTDH7p0DhjYBVBnX7jSGV81AkbIoIMnafu1F2mpRVCW0QYmAfy3yu84s9phgnJ
 xV5Bo9OECVMpAfr83iA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20ef79 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ElUkNBwdA5l1zHgjEKAA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> The reg value of a compute-cb node is used by the fastrpc driver as the
> session SID and must match the context bank (the lower nibble of the
> IOMMU stream ID) it is associated with. On SC8280XP, CDSP context banks
> 1 to 8 are application streams, 9 is content protection, 0xa does not
> exist, and 0xb to 0xf are protected application streams owned by HLOS.
> 
> The cdsp fastrpc node instead describes compute-cb@9 with stream ID
> 0x318b, a duplicate of the next node's, and compute-cb@10 to
> compute-cb@14 with reg values of 10 to 14 for stream IDs 0x318b to
> 0x318f, so each session SID is off by one from its context bank.
> 
> On a Windows Dev Kit 2023, running fastrpc_test on the CDSP with other
> sessions held open, to move it up through the context banks, shows the
> breakage. Invokes fail on compute-cb@9 and compute-cb@10, which share an
> IOMMU group, and sessions on compute-cb@11 and compute-cb@14 fault on
> stream IDs 0x31ab and 0x31ae, following their reg values rather than
> their iommus, and crash the CDSP:
> 
>   arm-smmu 15000000.iommu: Unhandled context fault: fsr=0x402, iova=0xfffff000, fsynr=0x30003, cbfrsynra=0x31ab, cb=18
>   qcom_q6v5_pas 1b300000.remoteproc: fatal error received: EX:kernel:0x1:frpck_0_0:0x199:PC=0xf021de40:LR=0xf021ddbc
>   remoteproc remoteproc1: crash detected in cdsp: type fatal error
> 
> Remove compute-cb@9, as the content protection context bank is not for
> HLOS use, and fix the reg values of the remaining nodes to match their
> context banks 0xb to 0xf, renaming the nodes accordingly. With this
> change, the same test passes on context banks 4 to 8 and 0xb to 0xf
> without SMMU faults or CDSP crashes.
> 
> Fixes: 152d1faf1e2f ("arm64: dts: qcom: add SC8280XP platform")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
