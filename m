Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239155;
	b=5NStVvH+JxwsDGBmSjg3ufVcFWFpYywkF9jaQ5Q1T1wcU5N3FWOKIRcry/fSnYGTLlS3
	 CC8CBaPSu+SWxygTy4evt8z1+4/01JWsn8q7fplBCHZ8cV/PhgM2W9b7db7rniOymh3GX
	 wjrvv9CuqF7u0bgYV8mRAr7UgyMkH5Uuza/q+REx5l0HjS8IkexYiRi+B8g/eIYQkdQhY
	 zUj8lG9YUQhU05FGP/slOBSgNQ+8/ab/YYARfSI3O7ASPbD9H+hy5Q5MYHQNMQZatwl7m
	 f48jGVzyTxILas2gGbRUSVkVFXyu8rhZjcOTQXypUwvy2Wx+SudUY2WLymwx97kIUdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=;
	b=VZWawa0W9zI+aN+O8YbdqI+HwZ5VijgsmefAJOtH9+WooFSwiMRhm3opIEy/QTs1aH1c
	 if7HHCbiETrjjkSQ1kZ6sjOtW9FA9gMnkDAJKCRUZutspMjCPskLeIgBqdnEVQcINHrAL
	 snne7C/CTkZi7qT+XtlQw6woNz+iBX29o5ai0+EXPJpAfCuiEciy7C1KG1Uunk4gsrbC7
	 PXBmtls3gk/2OoYfwtKhTW+71FJdQCK2AdNGy8Q7iRKffpKP9xR23O56Y32ZlrJzyi1Ji
	 9U8LgAwyHbweNgU1p/jEeSbrlh5rNO487sLXXH+MaV8Ji9my3ERyIEFy3rxZrY7p56Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdwlNegH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSYhBvAy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C20B606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C20B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdwlNegH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSYhBvAy
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V9Zf3408980
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=; b=LdwlNegH03RasO0P
	ptSeNCX1m4d7EimBjnBRbakm7EAsHheK4aIp06aO2T13ojgMymVL3xnaRD8D09sT
	OhHd4hLf8yO2Ab4zr7aSmtu5yI7ZLNGBwyGaU8mg0fENuOgpSN39ueeSi83wzC+p
	nOl1m++SeQQMRWUemO0tt43tH0lkR203DfDLd034SJj9n7sf1b0ZYpJiZBKy3iGE
	tkWaXiT9odPLAcQkPQY492UbccmueURQtRqoXbNECkhKREYtZiWTjtD1RdqCIUP1
	J7Is4vwGDH62/F8MNWdxmkSePRSPozeXJ5F7ivmE06PmzkfhIQUzxNofgsQdOpiF
	rDgOyQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqw6np-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:05:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c7a10ce9fso5888485a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:05:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239153; x=1797843953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=;
        b=MSYhBvAy2ODwF2AniQMxGzoxy0oR8oMKJu/LdZlZTpE5vwOQ0OsEwRPC1hrZZnUaj+
         p+GpJkwL34ymG43KTZ+GI5FpE0wJDE16lJ075mi0QJ0jalQTq+1YSgoQp7tKOnDpr9Ge
         pANUgxLOjFafJ9zWz7vBV/ba/I2cjXIZdOqgmJ9uteh8sVfNUGdZsJK5hrIUzG2HTuZ2
         bY2k+mCeq4NTQHlJIfVwKKxIDjnaF69VD1DfedItVh1JxBiEtHxOThbCBv0OStAQHnSA
         XRKmyE4yjIfsMOBc94/CJfQvQaA1suh8OZglF9qXqLEK4j2DQdT0ULPZeKfJ9FmoIoVt
         oXCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239153; x=1797843953;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=;
        b=BVmrhXlsLkj4iISzTiiFQVlucas9/sazJr2GaFpLzs/mRrlXpuA4VDr5dUgpKSR5En
         K62ZcnfcpTjllyVMqXVfuxNQeEMd6istVH0FXZw9PYrNlNFha08RbDTwWYL19BUcmoyZ
         POoFd8Fh3pW3rrLwzLMogMeR03ZhrBZ2FYgjZPewxw4CDShSMkx88H+UPss+uXEyGL2X
         NiqZ/BTSy0cKIQlMEuDXBv5z5Agy2Uky4j0h440iL70vOl67VXStuhcuDqWbjqe91RRH
         OO1mK+MlU7HhczXGg64np68kNr0hX1r0COK8DzXgUTcV+KFQDGJWR6ZT+uRQaN3LEESX
         e4rQ==
X-Forwarded-Encrypted: i=1; AL+hErGaZvQpE1hwZSMCUXvBonWgdY4X2MDq3byCrNR9lD+yahN1JdTYqG3ZsYmBhMfFsIFvdzVChFn0aNHj/jmd@vger.kernel.org
X-Gm-Message-State: AB4q+uHRvnEDDWPd6FVzZCoASq6WnEhl2QOZLHAi2eLAFUuNHZMXwMSs
	NJ7Y6/duR5MW7+tKPmCwJ0awTQBbKG8+xdmrKAQEUw3Bv5YOYaLqDaaB2UN3ML2cCywfVNLavyQ
	UlWs/MNsKMti4Y6ZxJ4eCiznsjfV4v+TwiCyezsATjFDzBcwR5l7fuVNF39j25ZnaiP4B
X-Gm-Gg: AZFdTZfOL3dL3zjzo21/bqnE1JpgzZYaDJ4kg3Bd/z2WKynMYCEZXUwWWw2vNwMa0yA
	hGdmla4Idb24O1bpQaeqfceMm4o7Qb098Dnz5Li0A8QdZDedsFuIL5bNoskpdK5l4eJJLiqMxT5
	m4RwXvLKHmDoE8cAMDoPSYXNVRzfWbpT0PkXj4AFW7kCJrhyBI5bYx4aHdrUPGm21OtNIfQDjHW
	ckf/+L6Kuiu3gaf82TJpMdnwDvpTzOg6r7aoad0R0WGywC97E8OEbcO9+FuhbBIx30tULAkY/ND
	ytllPOWnWAZOfdPu4i9XpbySNpmz8NiQf44yVbxZzc5B5nzP1RNXnwdbrelJXiecvUnvChxJYp/
	fvmxGd/FVvNKWX8+ZmnKvvNuNE4Z3sfYFUxgwSvzie1lo35LmGMjKS0itfWA1/uCdniroyao=
X-Received: by 2002:a05:620a:561b:b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94c9c7cabaemr183134185a.6.1797239153082;
        Mon, 14 Dec 2026 01:05:53 -0800 (PST)
X-Received: by 2002:a05:620a:561b:b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94c9c7cabaemr183128385a.6.1797239152499;
        Mon, 14 Dec 2026 01:05:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0f148fsm1920212a12.28.2026.12.14.01.05.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:05:51 -0800 (PST)
Message-ID: <e9602a66-914d-4144-aa76-97fd0d9826f7@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:05:47 +0100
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
Subject: Re: [PATCH v5 0/2] drm/msm/dsi: reparent the DISPCC link clocks at
 runtime
To: Krzysztof Kozlowski <krzk@kernel.org>, Yong Zhang <zy349931@163.com>,
        robin.clark@oss.qualcomm.com, lumag@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213232043.9933-1-zy349931@163.com>
 <c115e689-f39a-4a7c-951a-37a8906b2726@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c115e689-f39a-4a7c-951a-37a8906b2726@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: RAkiYk4B4D6DWi9mJR8T9jS3yUkDvVi5
X-Proofpoint-ORIG-GUID: RAkiYk4B4D6DWi9mJR8T9jS3yUkDvVi5
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1fb172 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=yVgkzcpbXMcUTM2A3iIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX7m8GjdrUNOc0
 WA7L16s/bcpjIGfXiP8dKFZfj9WxFY88YAKLc8hqZK/3SuyrMJ16qP/TtSmgSKmmmQxDrvACxI3
 Y/yNCf7YBJlM6PulBArfLnVRGbev/qw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX+m98YCvD00FV
 26VrAamLYCoTbSbX+mFitBmDxDRYSj4++gQqy8/2BoAHt2R00F7ZO6EvRCzsKU/ALuhQ1S1GmO1
 l2fO+yFz8VINiGnn36i/7gsVEMe3W0WM44gV+vbq+/NhuSiln8P53v3fbdD8hf/vv/LHDOJlJJV
 IlvawfQ7safiWeWT630GfUQtRC7rRrfLZenU1TTn/2XDr6pfmSfKR+QH81zr44KlMFD4wgMhkfS
 3DwXAawyXtN+6DwRUtJ9bOxrlB64VU6ONhVyypKmLbksOUiI0VIo7qRgUjhCivGnDcOEiUO3kIn
 DrFtl2oFrrQeNNAmaYj31Q/90e79pbb7g5uy4I/E/J7Cs6trP3MRtVkjfasyqRuzeCablLf/Yye
 Bz1pNde0UIf/olWyS15/SwQLwQYVmfSW9i7fh1iSW1XbWyfy9VrFtAAj4/moZRuZc1Ih6yPEpF+
 6XBh24GRAkgr7fsU8Mw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140036

On 12/14/26 9:51 AM, Krzysztof Kozlowski wrote:
> On 14/12/2026 00:20, Yong Zhang wrote:
>> This series makes the DISPCC byte and pixel RCGs reparent to the DSI PHY
>> PLLs at runtime instead of through assigned-clock-parents, which are
>> applied at probe time while the PLLs are not running.
>>
>> Patch 1 moves the reparenting into the DSI driver, after the PHY has been
>> enabled.  The link clocks are not enabled yet at that point, so the
>> driver prepares the PLLs around the mux update and the rate changes and
>> drops the reference afterwards; the link clock enable takes its own
>> reference.  Patch 2 drops assigned-clock-parents from the DTS and passes
>> the PLL and RCG clocks to the DSI hosts; a bonded slave takes the master
>> PHY PLL clocks.
>>
>> The clocks are fetched optionally, so platforms that still assign the
>> parents in DT are not affected.  The new DT requires a kernel with the
>> runtime reparenting; the DTB and the kernel are shipped together.
>>
>> The dsi-controller binding update that allows the additional clocks was
>> posted separately.
>>
>> Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
>> work, and no RCG update or PLL lock failure is logged.
>>
>> Yong Zhang (2):
>>   drm/msm/dsi: reparent the DISPCC link clocks at runtime
>>   arm64: dts: qcom: reparent the DSI link clocks at runtime
> 
> NAK to all patches from you till you slow down and read the docs or
> tutorials how to submit patches upstream.

Likewise Yong, I'm dropping all of your patches from my review
queue. Please have your LLM read the documentation thoroughly
and have it scan the last 10'000 messages on linux-arm-msm to
adjust its behavior accordingly

Konrad

