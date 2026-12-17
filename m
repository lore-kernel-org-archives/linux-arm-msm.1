Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529272;
	b=3Q+7diOzXqKGbFJHzvUl0VeiadPMpmNOO+p5r0u7mhXTcfsbg5ej6yB+96TBwP7RhDaY
	 Unxta5R/D7pl0YUn+VB64nFGgET1SLEWXjfbH4d4OHui0cduF3eusOqRb0cmGisKPGHwH
	 E2Cey4nU3ctZv+UizEhgWqNmB312zs97cnDWM5ORwe5oeSXRGae3bmcvAdNs1RBNf78Ze
	 XGw6suWqRVvHsXtTiiI0BbUtecLQGFZhcDCsoPJ4hhVWXgTM2Ym1hgUsDeJEkBM7V+kfe
	 XavFyX3EnFqq/VZ6kR5Qolsiqi+RkDhUM6BB6y3yc9MCJHOAiDIXwOAwb6zzOBVbR/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2vEDDMbMdX7g96KJKDAe7bPIAPW4hQI5H7zzsRUMJlM=;
	b=onYywKGa3H5rKh9RR0wNdLSWwGH90LSIXX+dVCLfUAMPl0b4/Fz6Bjx0hbre5nlYj5XP
	 r3xFKNQv0RcRF2KSv3MJipYdZmYyDwDskv2R/utLAOWzm63bX3MH54Sbx1qHko5CGWBZk
	 rU0LVFc5NukA+rEdMKTXgofyyqur09n5XGlc4A9LsMMmqKo05rttLtDaezQ+H0JAoKB3D
	 r5MPWlq/e0Ms1Im6uH4EAOVJfvXS26rvDGLhpYF/nci6mzRDinIV9kIhE4cUTB3YO5JBT
	 s4ZTDo7wUZQp61/8RGUmlxLL5yAVeN4oM4uPYvd8yt8frxLOQ7LQHOLTAA3WLUTgtWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OyiutLDi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HCi0fyvG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A669606A6A4
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A669606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OyiutLDi;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HCi0fyvG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8m8Y1169730
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:41:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2vEDDMbMdX7g96KJKDAe7bPIAPW4hQI5H7zzsRUMJlM=; b=OyiutLDi2vbychKD
	UklM9BAlKav2zfp6ZQ2khx5h6ewVy/y+FTwG6Lq0xikaLAMz3ajz97b8AXRyHRCJ
	dlSsw+nvxhkzcIN/iuxVMSpfKPb94p3NEy8tAjij0xg+Rqh8og7C/RnSJnI/SMFd
	s6pbuX6OMeacGYV+YLa6ykUkUhB/d0O247BBIq3uM0o/zptLHFwXuP9gZpvnFSXl
	BHwc8Z70z6NJxVt+qaV5A+AEQdzbjI97p0+J0PkaSg50OJy5n+8wAeRKuPoGxMZk
	snufOELfFLljGWTjTKEYarjJxOhyFFV4pxVCxoOE4AqKfqQDXDN3iaTxM3g+8Qf4
	pLuRRw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunsr6w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:41:10 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1c573ca4fso49077e0c.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797529269; x=1798134069; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2vEDDMbMdX7g96KJKDAe7bPIAPW4hQI5H7zzsRUMJlM=;
        b=HCi0fyvGz1ycrcanw8l8omiJ5vs6haDdJKPNYOS6zaS9YdWVJEvnmWxL+oxNkLqtwN
         jHiiIOZkfe5eXGoLPrSgWx7wEoTVpQTPOejgT3Dg2EmYi0ABV0FDKqHUY1/fpebiss8z
         qGFg3CYYgZfbN6vdVOlFp8DvX5gOcVfnVRgWqseAvd4lYkoob2CM67QutKx8UQfGeSC7
         TQzEbLXX+Dn59slfH+OM7RKTN/In3/FkFOeuaPqZlCDyasIxCUTBFhC2zcZrnmzR84kD
         SHxsBlB3Sr5MLYjwb4OOxA1zeDcI3GjEnZQlHYGBpIzeHsUJvo6zkAixwzkTh8yh+5Pt
         Bpew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797529269; x=1798134069;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2vEDDMbMdX7g96KJKDAe7bPIAPW4hQI5H7zzsRUMJlM=;
        b=ux8aBwH5gEz2uhb/wQe3vK1vvrrN0bgxA3vELq9edk+CxD3tuieNDsms1b9vv5GILo
         dgIAcfOsMSHFbnmmdT8W/SRanSkZ574FmHyhA00DoMRP4F1rFqvb9rLDSOg+rA3Si6+J
         wTMdNaJNy5paug4lmlb2Rpoxc0BIp0tMWkNzLdOROEviCjNmU8Hslm62R+b+ZtUBC9DL
         sV/IdK7AvDUXVq2ZNyhD42B0tIbW6JQnix6sZoHu1P7PapBPO+mnYVBkIuwn48MKdMEW
         VqE7ZAY5ThzJ+8tpC6nX+SSZgtYBxlsdDU6X3g5SwuNDJRvQ5GxFWm75T8OEDVfsDpiQ
         d9rQ==
X-Forwarded-Encrypted: i=1; AL+hErFMKrwTCwE3GoQcoluFsNQpT1In68SaFfrG/+hTrz3LzHonzo4Kn7jM+G6zHRom2t9ghBayB56+vvrpbcjE@vger.kernel.org
X-Gm-Message-State: AB4q+uF7pk4AQ2uq8foRHmBsKCeYsTAHw4H0jwVuRkaYkLyjPpLY0Raq
	cQnFphb6UjhevhnkqUKLwqIlaxpCDERPpBTrEWaockkbTftNXAtHvVjf8juc8gL/xVxMty14MQ6
	QyP8ffpBA6sagvCESAbl9VfSP/ZNmAGEaZxEMFh0+LbcbapEi28wmF/KJt+cTQD++AtQU
X-Gm-Gg: AZFdTZcntWFoAkpCcuRG2wU7lTvc6SqlUlzPl7O1bhScg0y1+BUMjeEMtArccd/sPUr
	NTlLgf9lLpF3L8o1t5MfU0Tr2ikSGl/UY6BDUNFOTLTRk+B9/Bjn668iWVB2moJgkab73vpvC0K
	w8lmSh8A1zsc82O+5zIypvRpSsFSWLBxo2pynYYizPoyqqGu7zcOb9Vns2ZfMAy//rT6ghuuZWv
	/cNM5RBk/xk/W8b4w3rZSHvMi9qXyIcDvOjZHorUtbtVUEZNHL3nfaw9ukolPaMwHiKOC8AcOj0
	8imtmUw/SiPcgtG4n4FFC/IqZmctX46JtNOh/fu2LrE2a853P8s7NauKHDSvRwaBdnLlKTb7Mu5
	kXE5K+9j6lljQ6+WcJEttJk/VnWSCVJv+VyUbRPzlnlc6tcLhT1iA3+4QT0DkN/H1PGGD7IQjlr
	GwxNolXA==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr1716731e0c.0.1797529269417;
        Thu, 17 Dec 2026 09:41:09 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr1716709e0c.0.1797529268872;
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0a00sm202020866b.62.2026.12.17.09.41.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:41:08 -0800 (PST)
Message-ID: <65228133-19ae-4be8-be00-99749f5c75c2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:41:05 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sc8280xp: add missing Iris IOMMU SID
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: sophon@radxa.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, David Heidelberg <david@ixit.cz>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, dragon@radxa.com
References: <20261030-sc8280xp-iris-iommu-v1-1-1e3fb8562b3d@radxa.com>
 <e1d97fe8-3af1-4429-978e-9f2ce59e87b1@oss.qualcomm.com>
 <A31EF798FBEB36C7+17454013-501a-429a-8918-1087baefd339@radxa.com>
 <8771620c-3ef4-4d8e-8c7b-cfc7681753c4@oss.qualcomm.com>
 <7DF8F9DB83C67399+e67b4453-437b-47f9-af36-6612604a54a1@radxa.com>
 <2473f501-b45f-4199-8afb-824f0a03647a@oss.qualcomm.com>
 <n5e33suevpfaw26kexnui2x5jleltdx7c3qyke65m4zvcwcuea@3hwxixoj53xr>
 <77f63f15-922f-4506-932e-b8e1ece00ece@oss.qualcomm.com>
 <4ltlsubyavnbreqsmh3lhzcvuc2udeealjalvtzbzeo233tgl5@aia4eraqz2xv>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <4ltlsubyavnbreqsmh3lhzcvuc2udeealjalvtzbzeo233tgl5@aia4eraqz2xv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MCBTYWx0ZWRfX0BQ1As9slkJk
 sfPVvcrdLDkEmMID/NOBugDhWh34DzROv0wa6O9Ziu0mAZoZiYqAWmZy0QmexXagXfmyj3Jqm0q
 X6Flbemu8uHAGH9EW00irnlunR/kjCM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MCBTYWx0ZWRfX8voZ5RLsCYqv
 yBYsKq+jtaJqrGNBu0FJAdScve7PVQP0pabQMvQJafwOZuxGXN3f9ER3girFS3c0zZWeOLS7iWq
 kknx7YqV2HYdcN9TFMbXlBrjmVNoRSGeJ9dMfhkhhcbcTQ44r79xZ9eEpaEvkRHuazB5t0YgcMo
 02kcnHX8X9KHrit9GVM0jTA94dPJmwLynDCYJh3YwWWaNWC42LUExkMZV9QNFb8FAYEwxwD3m5h
 28W5a/lZgFdscS6Br9cWtpWj2sgQdRl6lAsa4rrxX5wj+HZne4RHQIEYniAOXYnywaCBD/xf+Ko
 dt5IDr+I2O/3E/irjwLJ43OjuHA3o6vIZLPCpKN2FieJf9bdxgaplxA9VtOG2SkpFR4PUWKnY/c
 Rn5wCzAKZvwyRgdJetf9CaBI7zfMdNZVi4sCZ4xMU7pEJvT1iZiyKzBEUS4rjRpI42Q4tx1ylJF
 tHxNyLXeDb2W7nrz4qA==
X-Proofpoint-GUID: IwqMKpm-II4cLK5jvISuHngVm2SLBCMq
X-Proofpoint-ORIG-GUID: IwqMKpm-II4cLK5jvISuHngVm2SLBCMq
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b241eb6 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=ksxQWNrZAAAA:8 a=P1TI9m3lMneD5YM3EUkA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170070

On 12/17/26 6:28 PM, Dmitry Baryshkov wrote:
> On Thu, Dec 17, 2026 at 12:09:07PM +0100, Konrad Dybcio wrote:
>> On 12/17/26 11:56 AM, Dmitry Baryshkov wrote:
>>> On Thu, Dec 17, 2026 at 11:04:00AM +0100, Konrad Dybcio wrote:
>>>> On 12/10/26 3:40 PM, Xilin Wu wrote:
>>>>> On 11/27/2026 10:21 PM, Konrad Dybcio wrote:
>>>>>> On 11/27/26 9:31 AM, Xilin Wu wrote:
>>>>>>> On 10/30/2026 8:54 PM, Konrad Dybcio wrote:
>>>>>>>> On 10/29/26 5:14 PM, Xilin Wu wrote:
>>>>>>>>> The Iris VPU on SC8280XP can issue memory transactions using stream ID
>>>>>>>>> 0x2a07. With only the 0x2a00 SID described in the IOMMU list, those
>>>>>>>>> transactions are not attached to the Iris IOMMU domain and can trigger a
>>>>>>>>> non-secure SMMU global fault during video decode.
>>>>>>>>>
>>>>>>>>> This was observed while decoding H.264, where the faulting address fell
>>>>>>>>> inside a DPB buffer mapped for the Iris device.
>>>>>>>>>
>>>>>>>>> Add the missing 0x2a07 stream ID so both Iris access paths are mapped by
>>>>>>>>> the SMMU.
>>>>>>>>>
>>>>>>>>> Note that the issue was observed using Gen2 HFI firmware.
>>>>>>>>>
>>>>>>>>> Signed-off-by: Xilin Wu <sophon@radxa.com>
>>>>>>>>> ---
>>
>> [...]
>>
>>>> And given Dmitry's semi-recent advancements in gen1 firmware feature
>>>> parity, I think we may just drop venus support for newer-than-sdm845
>>>> in a cycle or two.
>>>
>>> I have this patch ready, but I was a bit reluctant to post it. Maybe I
>>> should, listing the recent iris fixup series as a dependency.
>>
>> Let's slow down with new platform submisions until we can fix the
>> iommu dependency..
> 
> It's not a new platform submission. It's dropping of the on-par
> platforms from Venus, as promised before Iris was accepted.
> 
> The IOVA ranges affects both Iris and Venus. I'm not sure, which IOMMU
> dependency do you mean here.

I thought you also meant the 845/7180 enablement here.

And obviously all platforms need the iommu fixups

Konrad
