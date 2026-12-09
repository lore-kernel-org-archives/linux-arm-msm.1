Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812760;
	b=frIAEPiXskmKmjUHNRfegZhf90TQpUCqWl75/t87Sh2hd/hU6q4kvzgepJp50S0xzy9l
	 4+kSeDiVMfnm+76ZSdy6/VomgqeUQH8vEcygmLAZFHon5BcgRy378BXsahyE77aWfyK+P
	 7iYCHozm37p6O7WWV+lyNNpq1dH/ttGEmSu5XdHzQPzkhc/NvAW+sZ5yhXlrbC15GDMTM
	 4qE3AIouV8AIVtRt05RhAwl5SpWeeNLCIJPg37Rwfbm7kj8wDtlId6nm+OjjPKaF2i52+
	 ThcfpkpFIDU88XMfn+JECR8KOa80e/DhGVgqwcv74ZTJQN641M6jJRFeHKZAxsR7dMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812760;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=;
	b=ezcCR62/5i8bpSyf82sDn2sC2OIaN0Sjvaa2Uf2Tiv3po/7BwUoo0b/x5cucAfl5M7Q4
	 Vs8YD8xYV404qjzOeN28Xqq3J/auxmiuw0GCMoYzGUSsYVEEBvYdaYULAFfofAsPhNQKd
	 mTBdzx1dcjnRxolQNVFNXMAdgjb0g6lf20CgePa4NlXvFXb4Kl0BH3GiCpuOwu9GR2nPC
	 rj3DLNnDw98XOP0hkul9JTEk8vcC8ByM+2KvHYQoM5+/a2N5xI/N8CrZOpSf/OSNJb8Nh
	 WrQb1dbHvBQrPyZZPOb1JQ+wcVZj04xATI4DBHGtF2hHFKOBl891oBrR1Ji2jmbIkEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UbYuKM/M";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqTo4z6w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF4B606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF4B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UbYuKM/M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqTo4z6w
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASJCj1863802
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:39:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=; b=UbYuKM/MfgFqrvkY
	UN8q3VYF9YGdN9ZyEiNFNqJ2+E4jKLcpLFyGKCq7INCg4s3kiXfZpcS4J5RFKpr4
	o0a+YuASoUGtpHWKSrx2eetOlcYcTIElSwwRGvzeGmfjqba2KcINwIuw+7Qka98f
	VPiq9gVUZe/VSdTUA1gzthZ3+mn5H8+UpSZo0sis7AW5vvV49UNyC7zGTbgooEsA
	JeZMZu8oQq7nBm+tyVZmgNWt9bJGhwskw1pVjy24U7ahx6qn5X+m+KisyM0Nci7Q
	TEgQtwE4jB14gzpREqSRw2QK+eKhKwv5ZWQnL+d88dBnrUzwV0u9RFrmfdGgxyWz
	heb2zA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererb16x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:39:19 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94964828890so14885285a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812759; x=1797417559; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=;
        b=hqTo4z6w5L/VEryn8Yn7v+mB3vfMxBE3D4GW70iWV+nEEPdddiGCC7/SE3zaOAAVss
         E92Yv7JEJYme1g+3IpF8R4EpCObJweroBBYdVRjTu+4o2Gku5HHth1oxNmDXUtc1xoYb
         OlNADAt7Rh4EoV13r+Pp2no+GaHx2jobPYYg85tmkfdGIQvA+onpMcebYbWMpuPbHwmQ
         Vv0V3kh7p9gmwOzS+yLBT3n2aaMyePnFLkOkagHSMPDIqWmI6uJWceL7KjrkwgPPI7Ej
         59b6zfMf7cFWdoMpfBmHZhzqyVBqJRnOXDPAX1Wy8uUL08DeqwKiME+4o/NKJdO7CjPx
         91PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812759; x=1797417559;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEVyzaLmtFXq1vAC9zsH70QvHWl1R/EUKa1imniSmMs=;
        b=VcWWlIMPx6rzemmhcE1tT1BWXugj78FD/n/skXQJ9u3rH0Z+Tm+Ol4ZczCykI/5KlU
         12L7EVigPs80OJVXxrZ3p/FRLREJT4Ps9nHeGdzYcOHTqf0IFdR1EbdQ5L7l+KFjut4L
         BjaSgPxVu5xRHv9gGa0+5x+f0KqptjCRvD0vyRXflsUvdV/FHcm+UwzQPCrbSeYRRf5J
         5sgwIGMIpD6b/aWknOYuHw0laYrgx2qo2lw2vUQeFiUsE7aOh6LYun3X11ixpu6kQcKO
         lzZGgl9Y5VfwZ7E5cVZa12D8W8P3uZpl7CxM8mUkz9YgoeN+B/CZisu0KkDixZ2uryAN
         Ikzg==
X-Gm-Message-State: APuU4Z+6heGNmxlk0YbIrNCqv2EqIu/N869EAu8vedMW7nef8g4Lub1x
	KUwLT9pb6bc+MjxdSzKhY9TKJkRam3reRu9V4dnz4/qVF8uej48nDiZxyd6h0IWBCkjkzu8hFKI
	3uqDs+T88qzk+bKc0Fbe6B38N8tiuJCfDKrDZmWFkUS4Pw33nHMm4GP0wFpJaJFJVQbXw
X-Gm-Gg: AZFdTZffoI8mW7l/UMoOgKD+7PSAkYO38yt1qZiDQ5davgeQU9RTC/M04NbB79a6E89
	nt50S+QJu4l2+oa1eTQlPyFHOG/5VBxkxWMQVeiFwNhoOoSTTn5D5cwURaz155Gsfpc+G35p0Cs
	XHrtGG/iONvPlqENVM+XbfCq8SXv+WVvjZKwkHBzI0TSi5mSJfYlWMLNbSRVBjj7d+f9szABm7w
	Evr+fGJe6M5PYNphnPoonVaFpiARpClNfbTJ2uoKHLKVqArnHdZwrvY/fTZwNTqd29qjjiewdiK
	KgPkxXxjAt41uZ8dli1orgqQFH9x6SMrJjKRiJRRoyltc917ZLruyHhC91OFCjpfAsfguM0Jfu2
	cJ/ID7LXYyF34F5RuOGbxGSM8Z66GsriF3V1oxLQHCJs4UmXHPAzC+zQFLYSzAPTLfruJxQ==
X-Received: by 2002:a05:620a:8b04:b0:949:821d:98 with SMTP id af79cd13be357-94ac9481d78mr128995685a.4.1796812758653;
        Wed, 09 Dec 2026 02:39:18 -0800 (PST)
X-Received: by 2002:a05:620a:8b04:b0:949:821d:98 with SMTP id af79cd13be357-94ac9481d78mr128992985a.4.1796812758222;
        Wed, 09 Dec 2026 02:39:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66671583sm570189a12.32.2026.12.09.02.39.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:39:16 -0800 (PST)
Message-ID: <189b1f6b-f07b-4abb-bdcc-7f071b88e017@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:39:13 +0100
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
Subject: Re: [PATCH v10 00/31] drm/msm/dp: Add MST support for MSM chipsets
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>, stable@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX8Jh01rTJBqPx
 1a0w0cgeA9nBXaZjjQjMKnA1739T1BF+IWw3qjJVlHe55ZrXQ+Q9Op3UOihP3awAskv7NOtc0k1
 4g8ZTGxrJeVQB/0Fv4FCnG1NPnBr+8lrdO6MPx6nOmLDknlhl/fnKtLVVjY0h1s9s4DmNlOcSDd
 s/Xf6gxZHq/6RuRONpMl+L6x9skoUhUkRdFEdLZWSDzjlUztyPbODuOchkoXIXkNdqb4m35TeCP
 pBZWrD9dgBgvmXTLMoqK56VbeLQH8/ZrjeB5x9660Ff+tuBAVIS6NVhPeTPX2Av7oWi2d1k+95X
 bSm1izqrWjcGt4YYkIs0aOFR1OuI5sPsa7d3DJB8F0gqWjxUo9FHjIH6i0KOXErQekKxf8fMEMR
 BcoCTsTtNdOtLpx3pgANV+lEpMbu/peJQGPT6VgcrnShJdF8GdJsOQ4EJoCPAZ8qjTo7LaJLYwf
 ajqBeLe/+W8uokgKggg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX40MJ9UOVsxTE
 St8j6jYh8i8Ap7gb7vLRDkWqAVwyuM2ZLN002v970C2jgDz06fr2krRso4kQynLIlR3MN3ft4vK
 iB1ty5KOR/gRGVxgBXeU21zGNC4uVvw=
X-Proofpoint-ORIG-GUID: YsMPDgRA4Zw5nsRAc34yzm6duRyziFFk
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b192fd7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=fp1PWjoqImtvLkb4UGsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: YsMPDgRA4Zw5nsRAc34yzm6duRyziFFk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090039

On 12/8/26 12:05 PM, Yongxing Mou wrote:
> Add support for Multi-stream transport for MSM chipsets that allow
> a single instance of DP controller to send multiple streams.
> 
> This series has been validated on sa8775p ride platform using multiple
> MST dongles and also daisy chain method on both DP0 and DP1 upto 1080P.
> 
> With 4x4K monitors, due to lack of layer mixers that combination will not
> work but this can be supported as well after some rework on the DPU side.
> 
> In addition, SST was re-validated with all these changes to ensure there
> were no regressions.
> 
> This series depends on Dmitry's "drm: handle IRQ_HPD events correctly"
> series [1], which adds the IRQ_HPD propagation infrastructure required
> for Type-C MST support.
> 
> Overall, the patch series has been organized in the following way:
> 
> 1) MST controller support (patches 01-07): low-level additions for
> multi-stream operation — ACT/VCPF packet transmission, payload slot
> allocation, and mainlink MST mode.
> 2) Driver refactors (patches 08-11): replace the power_on flag with a
> per-stream bitmask, factor out panel-accepting bridge helpers, and
> introduce link_ready for explicit link-level state tracking.

Patches 1-10 seem to be in msm-next now, good progress!

Konrad
