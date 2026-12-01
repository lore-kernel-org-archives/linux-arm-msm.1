Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796091600;
	b=eODVATugOigdOBXrUnFwBZSg2FDuU2qmrO2jA49Embrwq6ULl9I4wK3bueybH2POIDmO
	 mdZ/gu/LXf5vuibfw3woEEiDT2jKaT/PQh53h+1fz0RoIdIQ/yWgTQQZehNkriYwmSkQt
	 +zF7pedkGKVrCHyGY0UD8CvivfYcvyQvXqPRwjF60DpsVH4yu7ae6kV/ReyEplUtjqwQs
	 Uf6bFd1lmV1ynzACbAiiu/41IiFF8QB/Ym0MXZwhxGBZdtfdBZVgHLet62kqfo2Xps1P+
	 E2eU//JCu94Jx1mICbniB9X2HXNZzdtlCxC3NNXtIrAEdlXhVstSbnn6N62eq353XCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796091600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
	b=g8GBGkfWdfXZSnfwMX3L4Vq9rEcIsjUUqLhquLA/gNFsV9R/45IfVNNWKpMVtjHFtJ2T
	 qRtoOqsTTfuCiZVbWToE5d04bPsGYvaY9npH3728ctQRg4KuhYjqWS7xl6ZfR4AnLdENO
	 xyJOwsulY73AydA0CgeWq9TPK3/zo4pOHm8P8vBnkAhNKLhcFkQ/lN+wdHnkGbtJ4wTlr
	 oh6UgXgRstcloDRJcFHEuiYwC0pTkll5qgp4x2b+ZQbAH+1LfOXLRRr3yMZKOe0AOlgH/
	 rCD5c8qV/3iO5sxAZCDCDQGjArgXhN9Xq5+syRDmq8Vi088z9MgE2ZcFdYW2QpNUXZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0nxAUaI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=edF5I4zV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43F36606A327
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 02:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43F36606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N0nxAUaI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=edF5I4zV
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10WMHJ2345585
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 02:19:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=; b=N0nxAUaI/ggMQSkh
	2vZXEYfG1VJzvUaodsN/A7pfv7RTUb7zBW4JlB4LYltf7u3S80Qo1pYVZS4MrcCE
	iPqd4VLSH3QgnQL08YPMFHyeJmJC0xQMMgS3qcEUM3ggDUmjoQlUmKfCLnEzWNhA
	BStlbpk55iugDFbrZdu0dqZDZFwRntnDvkGHX+Rwl8ECbXnVY+0umG0/T5UfX1G1
	HtEYyg+HqV6l0GjnT6aI7wW1e52AsG35C2fM6jIRUxQ6H0RG+P4BURQTsa4pYYG2
	pJ1eP1C7ShOZNZhY0sZHA7BrYqMT3bsi8aZNWeiF1HOVSswBxfiRgz4wi5b3G53W
	/okoPg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3j4ye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:19:58 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13122708eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796091598; x=1796696398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
        b=edF5I4zV3RhDTKcBQIVPXIUSi+41NYIWCcexNJzKJcoc48Gr0qP0Sb30EbyU51Y324
         TjxEZYMxLjbFGGTt+Ovprw6RBaroI9GCioNwIhOS+t6j7Tl+mamLbzyKjqmOeCZcbUHr
         hgQrAC3swIbNb5LuSjUjqRI7QH84+JvpwcBMx42JIddF4sIGu6Jp8Z+48WHw3q94X52D
         wf0vw92H8KvnIpazMtfW3T7XTGkGzDd8yuIHkV4NJCN4poGOrT7hK8ck4a81eUS3hF5+
         6z1oaDovj64IaMhYYGzgUl/f7A0qa/8R/PJsHDNhPNuTd5DlLScZjYhLbSebsX2TUy8U
         F0Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796091598; x=1796696398;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uCIbQn1Ui5tEzDVi/eKNS+H7S9gJpjT5mq3nSZW3/V0=;
        b=CnXyLzgIzSdW+Y1qLopQW0HBnHKHaonoYYsuy9IrcUJZklkg+RKdAk638HrGp7DgSv
         EF4NDNDWub8JhQlPCVy7aBKlQEpzZhMwUJQmyWjUU46qJYAkYbsJXX9aFUH6xCh8mZT7
         /d7qpDKE86cfaWePEmLaADdJ6Q3Iz4RfPPVoi0Uj+VUAAC/xW1MS9DAtFvdbFQhY8ZbS
         LTAk4wToaRPxo3FLBPSEffZbsbF+FzLqeXooh78D4iUcrfKNwFyce49nRjzO3zYkoJZI
         DAjE7P6xj/ZsDGqLF6QHSu22w4enNmQVEP8dCcjdtNIXJ20WhC/9TmVI3i9EuL2MhV16
         d24A==
X-Forwarded-Encrypted: i=1; AL+hErGFg/i5Qm+74dJ6YNOkZ/4KEd43njGgnV6p+lisMvfkNjL7bETVEhRoYOUmqXn6Ph6i4oGeqv3HBeEbnqZE@vger.kernel.org
X-Gm-Message-State: APuU4Z8gXA9m8ZiknZnmBNn3PnZMoaWPagjqq4R3yU6USzsO3qf7Zk3D
	NHojVhXh19LHlWPcnvudvFjFmD4Ky83PI/Ej5O0s39oHJ+9D/tMcVDl84LXt/If8yPG6/Nih3I2
	Z4tjfyNrvPB0sYkn9XNZDaY6E+CD1uVHEp6zsf8C3L7RRpEI4FVYEwmcGtw/f59iKltku/CQCY9
	Gn
X-Gm-Gg: AZFdTZdAMb7qhmgtujMWkZj12+JrX5Vj+VvogbDAjBRzSFqTS1zcCDOZmNkkpV8bwwh
	RbqnaDDaJx5tRflebLdMbyXDdPOZfoaWkH5dCp5rwJDA25VlkDOBX6HYw+mk+Eg9YQIjQQVLPaY
	hbYFPxlCe/Ae65o+p0mK3scXsB5bCW9r2uP+/6FgEfwK5wGu2JEGtOj69J/3998r4N/s2W/Gl9O
	Jf3mezSkuadJjSHg5Q7L108zV+ImGeKjCrbtH9OPowJNZyMsv/Euzt1AAutEcYVmRwrbMUUjMPk
	WQa1yUletxG/2SidWFP/DTNsnU+BJ5niSuwhBFGOzkCVscYIgul/CbS3MM8Gyxr9Khuxr1LwPnT
	TH+8NeGH4V1hfEAz6roDAQM6aZrYvwno2e6sq9pPYss4AGqijNUqgDcZSeQ7vcSaUK8f4tTLZGR
	5ScGeRQUZBwbPVyXnC9yvHjjc=
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27608754eec.36.1796091597958;
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
X-Received: by 2002:a05:693c:88cd:20b0:386:a16d:1bce with SMTP id 5a478bee46e88-386a16d1cb0mr27608730eec.36.1796091597422;
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm70938532eec.9.2026.11.30.18.19.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:19:57 -0800 (PST)
Message-ID: <79129bf6-5103-4a68-8b41-aa447a55b4f2@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 19:19:56 -0700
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
Subject: Re: [PATCH] bus: mhi: host: Fix uninitialized status handling on
 BHI/BHIe read errors
To: Ian Rogers <irogers@google.com>, Manivannan Sadhasivam <mani@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
        Elkin Cruz <elkin@google.com>
References: <20261119170424.1512172-1-irogers@google.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261119170424.1512172-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: NQJwR3Gq7LT8xShANOIvmIlOAJ89rywj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfXz4zz+St/lqYo
 pR4ICpzA80jobIb6vEKimw4zb37rleTYG8NeQdkD2Ae9D8ReRROZ5jU41EQnBfz3XOyDMBefTrr
 k71n9uSGTNhqHisr1r+5z4ZtaFo/0yxiV/EktnRGrd4YZGmkiG3Cg5OcmV5rdagathS2ale3u25
 C66FLfhjr9cL2vrqOh8Cdx0BiJS/UEHuSbqxMJw4UjOFMv/yyq8ORc3FLrgLRvLmbXW4PSgwOe3
 vQTuemaBoIu0+R6VgnvqExCbDE7eL1zoSk4PemQkKC0wUgRqtD5vRLp1x+vzAz3Rsv/jcJtofR0
 3XcCagF4esZ6oQl6NokLOwEhqc2YefAS8urrqNPu4FMjGipzfNz00O+ZJcoAqUlkHyL2vA4Q++1
 J4GJE6Qkthy2izbFLv6i/RXvVrXdA+TKxLI5DQaXSPE3tQKZjRVCn6yqqD6tsCe8g3YbARBEqzu
 ijotsWKW2glCyHNvGmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOCBTYWx0ZWRfX05/7gyIR6vIW
 sVbGLqWife8jAStLuE6OGFDAWDeWLCVFi+2otkp3b79O7430GwVmTHOTe2lpySQHhLmII/dc8ea
 p/enVrIhBUI1zSZqvmuRqhVgpTRQ978=
X-Proofpoint-GUID: NQJwR3Gq7LT8xShANOIvmIlOAJ89rywj
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e2ecf cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=vlpPlc9-J1Djpf4wdyoA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010008

On 11/19/2026 10:04 AM, Ian Rogers wrote:
> mhi_download_rddm_image(), mhi_fw_load_bhie(), and mhi_fw_load_bhi()
> poll BHI/BHIe status registers inside wait_event_timeout() using:
> 
>    mhi_read_reg_field(..., &status) || status
> 
> When mhi_read_reg_field() returns a non-zero error code before ever
> writing *out, the short-circuit OR wakes wait_event_timeout() with a
> positive return value while leaving status uninitialized on the stack:
> 
> - In mhi_fw_load_bhi(), only tx_status == BHI_STATUS_ERROR (0x3) is
>    treated as an error after wait_event_timeout(), so any register read
>    error where stack garbage is not 0x3 causes mhi_fw_load_bhi() to
>    return 0 (success) despite failing to read BHI_STATUS.
> - In mhi_download_rddm_image() and mhi_fw_load_bhie(), status is
>    compared against BHIE_*_STATUS_XFER_COMPL (0x2), reading uninitialized
>    stack memory if the first register read fails.
> 
> Initialize rx_status and tx_status to their *_RESET (0) constants and
> require tx_status == BHI_STATUS_SUCCESS after a non-timeout wakeup in
> mhi_fw_load_bhi() so register read failures reliably return -EIO while
> genuine timeouts still return -ETIMEDOUT.
> 
> Found by enabling Clang's -Wconditional-uninitialized on an x86_64
> allyesconfig build, with AI coding assistant help to audit the warning
> and prepare the fix. Build-tested with Clang; not runtime-tested on MHI
> hardware.
> 
> Fixes: cd457afb1667 ("bus: mhi: core: Add support for downloading firmware over BHIe")
> Fixes: 6fdfdd27328c ("bus: mhi: core: Add support for downloading RDDM image during panic")
> Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
