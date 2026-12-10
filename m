Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887060;
	b=X7abcd2x7/GFU8hx5yu11s7y6VJpXAm8Bs+IyVr61DuCU9u94X6qSVu29HSllGvBvYsS
	 YVGFb3B0F5ClL0fbW22p+yv2J1MjrUkRjnObTQSjE7cKJqH7aBGn5jMQYVlJsMpNybsgw
	 8c1thlJn4SpF/b7TigXEzz4q3g0u6fp70NJNITsf7N2crvIj175xQr4wyXdpwUYUwRVGw
	 oA+Yq9kDSoWoFDQc+otckdDMZzYCkvhGIXzCOf4MS6OSQJ0/67c5Y3mnyZplKq8ILmUJ7
	 yMjxaJixOwOfXltM0JJG1Zf+izB2VpAAJ+CutuBX7pSMW75FDUj1NeCl38W1T4YyZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887060;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q//49QZeZXmyw+fSslG21v+lyV0xV/Ww4jv6SyUavng=;
	b=l5VYKImGrp8rgsdofJX/AzbpUkYck427NvZWRZc23gf0CWW17ZqcZx3Nn1Y8wN520+kO
	 CTomzNHszFX6+xAhqUrlLgjT8NgHqYYwwAA6sJh4CsQMypfd8XV0ddiCivPaCIoHz/Acn
	 wtlfGKDgzRwyp8VF/+zH6zBTKLGY8Z+8IF/u6yHDR5oJ6pamAmw/7jbSPNp2j/H8PGb8n
	 /XCxIoR5jUA9u4YSN0J4fS8yy4TPfZlYRc0FL1hd9vqvq5ZCy2C3SdZNtVNHyLIcR3/3e
	 yyExywf2Uw8RauiRVG7eIagTu3jPrCSxJZ+G7QxOhIKFoGzxdD/bdjduj6QXVieTlpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE4RX+Ty;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q+tEGndy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFE6606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFE6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE4RX+Ty;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q+tEGndy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5EBku1137032
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:17:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q//49QZeZXmyw+fSslG21v+lyV0xV/Ww4jv6SyUavng=; b=iE4RX+TyZ4W+S7cI
	vAlSl0R+cs5mzfuTU078fKEp7zFMa3YfgMeF75P7ZuBo6t0EhrVmhmmkxVBj2Ijp
	MRTOXXBBauy8siQvF6D5bAwTewzn62ZSUDooVeaPW3eeCYSASbtAxkM1VGVYjHet
	MMwKhT8PW2iDVhQg2Ugkvhaw4shyYUGNXL+Qnz2kEvjS17yIPr+xw/ycXnzq2+Lr
	m9fOv5HELzHvlaTkT4zYJd3xDed1sTHcxOj2Edxm2MfZN1l+/jD/THabKLNORW6G
	rZltLYGvP9jvNIzLCLOuUypoNwTAWk67mtHR4zazXujDcwKugi/cEaeu6d/urNEJ
	FhJLkA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mrbqbu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 07:17:39 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f040056fd0so4682245ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 23:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796887058; x=1797491858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q//49QZeZXmyw+fSslG21v+lyV0xV/Ww4jv6SyUavng=;
        b=Q+tEGndyBVv+Sa5nph+XbgctNQWlyxSjH3E2+rn9QPQBl+CgifFG/24e1YTuW76Zn+
         8C1KHcQcTvjXs+uDFt4Qjg7fmi52qfMJZXjpVxixKamyT5bl+bsBAWrr0ip/0VrBGv4Z
         RufWkIddcAKfuaq1bfMjbuhPdGVQ56F8KEddav3N8flXE+9a+TFxjzJZ5T+geuotmRQe
         bl0v6OtVlKwssvJR9u2YR0ag6Gpbbm9ipgxBx7fg7gxmh9ZNuQQ+Iw/GIx4Al4APmPrX
         l44Eek4+08JoFL/MrrXqEC5z4jvEdLx5GU0FWR3EKT3dJ5cRVQY01UwxYOA9acOiV9zj
         iaKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887058; x=1797491858;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q//49QZeZXmyw+fSslG21v+lyV0xV/Ww4jv6SyUavng=;
        b=RccLrKhIKrUXz3l+ivlCWcteYJkd5hlZB45Wxu6m/pycZyB+zbPyDEncaPyoK2dQsx
         OoeFuSsjyIlu6tjlooKAcoO8mL1z2738zo8PFa5WIC2q7fXy8QkHotvXciLvc7RXF1y5
         AoU82kIr5ghgvhd4+31xFurzO+kED3PibqXnAQldBg5dxgcqgJ8GigG+CS2I23jmSyXk
         LY30EfT9oTYJP8BPyNewT352oS29tBRfre6fKcp3rNBxnMjoS2I2OaewpLKvVqfdJuWP
         ymsHB9nFruaENTMZICmW4TOL/Ips+7QliHg+9waVPY7AshsRm9qhW2WfvITGiL/a5Gfo
         8rlg==
X-Forwarded-Encrypted: i=1; AL+hErG+MLWiFMpBhZCjB8FPqGFEptDpsG6fi4HveK7CsvYArtFsarxqOYJ4ooUbTK+5z+shcwlJiwMjTF/FvEUN@vger.kernel.org
X-Gm-Message-State: AB4q+uE1dOc5KGQ5ppCn2nckhCGI3IdLqsNu9OlBvjM0iS4UQO3mKz4K
	tUp4FM6nSIPQd0MA5a8o/mbFNwZUl6avOD6Z4eaQKbTVRR2dOQ4aju7hED/XRzu0n2BVC+sGK6C
	1DlarvBXN5CLaj20F2ztq5oc0tGnWIi5fHcs5TM61sk66+Wyu7kIvdrJYO1HzPUB7UbPF
X-Gm-Gg: AZFdTZesZBBeFb09d9zin8jYWNGyLcr3Chj6u0w6UAVr2F3nCIdzlue3AdQ+i/UP+Eo
	/R9nAy8LwkIbSwhSJDmYNtKSjh4lFt5dudyUfqk0PflD+mTNZ65lNyV02yo28Z7Dy/5kSqk6kMh
	PwhQNSgOuIQif9PdcTERTSpdnDaUqYu3bgcw8u2oDZKgnnpPAegP3SlR6iFnQ17dcFlnowrzN/l
	KAcbsyP0+b8EBW7xY+gn+1W6B9ST6nw1biUgdpaDApLpVus4nn5bmZhQcN4yZw2djLc6anxaKmR
	9J0HN2zvDu62L+iPY0UHiaFXx71jOzdkg4xMuG2DhFEJkEEEaAIO1sSolFmpurN3gptxXru9Bcr
	iZPuA7iHqC1PW/AuPFhYPd1uLKEw30tK4idvRJEvE4NEw/7pZ3qPEXpnGEt8LxhWlAENByWmesD
	qQ
X-Received: by 2002:a17:902:d984:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f45738fd7fmr13831385ad.9.1796887058013;
        Wed, 09 Dec 2026 23:17:38 -0800 (PST)
X-Received: by 2002:a17:902:d984:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f45738fd7fmr13831195ad.9.1796887057425;
        Wed, 09 Dec 2026 23:17:37 -0800 (PST)
Received: from [10.218.21.218] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3e0a30sm32880915ad.53.2026.12.09.23.17.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 23:17:36 -0800 (PST)
Message-ID: <3371dbe3-b50e-4569-8d6d-1bcd0f16f4be@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:47:31 +0530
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
Subject: Re: [PATCH 1/2] ASoC: SDCA: add jack ops hooks
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jaroslav Kysela
 <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-arm-msm@vger.kernel.org
References: <20261205-b4-sdca-wcd9378-jack-v1-0-60ec9bff39ea@oss.qualcomm.com>
 <20261205-b4-sdca-wcd9378-jack-v1-1-60ec9bff39ea@oss.qualcomm.com>
 <7bf65f1d-be4e-49da-b90b-ad9896900642@linux.dev>
Content-Language: en-US
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
In-Reply-To: <7bf65f1d-be4e-49da-b90b-ad9896900642@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WiTh93OoJc602-DXdpWCu4C6osvXnFa6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX9Qs32oQ3lCaq
 TKGF+Ctu/YGgcHgWCeQfIks369hywiy/kt8/Bx9KrS5VVbuN6Jc1oHTK1/m+NH90xxNNQqztO/z
 2U2Eh/AMT+4mNq6WadMKBppZX2m/WkQ=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1a5213 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pMUA0EdJ9pgBLVZa7tYA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: WiTh93OoJc602-DXdpWCu4C6osvXnFa6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyOCBTYWx0ZWRfX7WVK81JiYelg
 hXZYZ6w1egGBVyv5hysNdD5cgAB3qSnKlN7fck98qhnj/tY2TXfSMXdDKc5zKQQzWDBjojhM/H5
 kMViR1TGgbXlRJ8k2SHugQc7oTuLR6S3ZUTeUYozHy2YfjK1fHJqyDuMLI50xsTj/7cpwbSJKyR
 3nv0KMUvcgwUpvDosv0CEot6HK+Ky3vi9gsmA7kQL2whIXeaTWvrOREftctPsrcQx5q0RU0BrOV
 RnOWxBRi3fjot90lImIMci8hyLoSnGoFC4e6Bz3iGWFfpAMh3yadfA5VlqzFlFYDI+92fZXbY5F
 b7Ph5gXqJY+M9GOMFkcSCOGgFbHWZiMyVRooVcSg3QHor/2Kzn0qjNFstu8J2ujwSrVfoJ/SYML
 wHJSshTyk+dwP/W7VyX5OdAFnXyQaUuLxHzIVsPlFjoiW62OV6CHlUE04SFegsjS61TdpAu/8H5
 t4+ssK5zciBG6XrqDBw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100028



On 07-12-2026 15:38, Pierre-Louis Bossart wrote:
> On 12/5/26 16:59, Gopi Chandra Sekhar Reddy Kanala wrote:
>> Extend sdca_class_ops with two optional hooks so codecs can defer
>> enabling their jack-detection hardware to a safe point instead of
>> driving it from the static init_table:
>>
>>   - set_jack: invoked from the class function driver's ASoC .set_jack,
>>     just before the jack is registered with sdca_jack_set_jack(). Some
>>     devices must not have detection enabled before the machine driver
>>     has finished registering the jack, as a detection interrupt raised
>>     while the card probe is still deferred cannot be reported. Enabling
>>     at this point also means the initial state read by
>>     sdca_jack_set_jack() already reflects the hardware, so an accessory
>>     present at boot is seen without waiting for a transition.
> 
> Could this be used for the case where the device has multiple jacks -
> which is supported by some SDCA topologies? The wording above mentions
> "the" jack, I wonder if there's really any restriction on the number of
> jacks.

There is no intended restriction to a single jack. The callback operates 
at device level, so the codec driver can handle multiple detectors if 
needed. I'll update the wording in v2 to make this clearer.

-Gopi
