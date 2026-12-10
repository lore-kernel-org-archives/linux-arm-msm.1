Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891533;
	b=Un12mHTw//PlwihE3F0KVaF1Oez/7TjXLFX0dVA11ZOr2H7MSg29f+poDsq+BaZjlMcC
	 I8rskHQsS18yrFiZ8B5L7sPLciq+m1KTZVBgVwBHhSRGcjH1FvtkFojUVw5jdzJNeJxvI
	 RbdEJ7heIIWOclv9i6RuZZWZz+TbEyF0QhImjJneK2ybNZY+kf8jSPMcsPM7Y7Vo+VtyU
	 tAxkZXBEb0QD7BodxiEF9AHD0DuRtmjkoNWY9REOjdx+WvULlGy2mbLTUz5FebV0mc29b
	 QNeI5iUARx5BgegVAJAvek0E+6lydfGJpBddyhOBF1GpPjFuFlTfUx6TIqbEXnwVPog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=;
	b=oMsbmqchv+uCLW4MC/cjluK7NvwNrNIBisYX4FxQ6nm/j5Bt9tDqaGBm3Qcr3KCI/BqH
	 bNED/DYFnjObSN33D7hPPgCFOLXw0+rKsnr9pQMwS09Lbuh8SsU2ZOqT1myhEx/Q1q2Xy
	 /IptuqEFp3z29XMHSrqCLyyV9RhaFMPVmG9O7/0M/g2S6su20/RpkkZ5nI9ejA++A5OLC
	 bGNPgV1WY9qydUbC0Oc+E1zvJv5QSIUHAjBwxRbyTN2wN1WLBone1pARQZiaG9sa35ZIk
	 JEWtpahZdr3Vy9qR8UASyjTBZOYnbqwVBCmHOT7RQFrWngYez3OCspxRv5tVEPCkcNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EkjI5m6T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kje2elxE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A94606A32E
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A94606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EkjI5m6T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kje2elxE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Nmw7097726
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:32:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=; b=EkjI5m6Td1YMBxl/
	Nd9+5vhbN2wv5g1i1oVu2LM2pugnD+VSNKt0EGdynuTd6ZMalEoQT+/SItbEpXSH
	9DE1VOoUrfKkb9V9gASFelfWdAJPk1m03wvjHTsmYoqlmhoWxxUgmzQ+NGpWAX8y
	hKix5Ih0uFdLF7RzPviT4k67WVCCEbZzhpj4pLhR8QxmN19BcqQLO+K057bBka14
	PpciBNnrOAHz58u7ZfTdPV+xk9D2lh9AuQTGG6T4z+iHurmW1rb8Hpujd7yacGS4
	C+4cJNdhKg8ZhYgxQ4/y0nMbv/aWUD/KsKJObEEqZZTz3a8N6QyrUcScJO4uvmj9
	5apXrA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngg8ep-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 08:32:12 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b45655b428so2152164a91.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 00:32:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891531; x=1797496331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=;
        b=Kje2elxEuMYApSmEV4pGJsTkdidcnDmpuQjqiw7tJcsOR8W7r3E4d+kehOLSH6x8qR
         V8u0v60uOvxkFy8Clndkd+jNhpY/v1ax1g2nOVFxx0zbYqT7hcm9BkG1D+FPLrCoHswU
         qMSesq3CUlGBSS1tJhTyHSoQpE9azVCohXOGLlw6Sfq9SmNIWHbzr7Qs03XSOkgDhSaN
         dDGUmb19cG63e3q0/qeg5Qj0/aUvdRaJML5vQ/LNT5aVqsE9Tf54qpoEuf4sK3OUe8gM
         IDkO3jiNNRETtMjXH0C7zTvfIyUkAP6PQzxLaKammakiGir9H2/yE95ImR8ZuObrslB0
         Z8Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891531; x=1797496331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=;
        b=zz6LRW+Loo831sNU3sBeL6Si/cdCTLpFhHevt2B3P+Get0cJAlW5OoU+7jRHdubgbR
         8dB6kMEKHU7f0BnTJj2vpiO2DXdcgN9kVh92kNzvSptVdr6RlAeersLjBEPvG1dcW3gu
         2pbw4wZNIclopcp6T0B5laUF/z6xD2YDyhkiY8TG11rZ+uFpB5xi7VwXUX/IcBVybK6y
         /2XGcMDq+lOIZt+JbHuhbV4RxZGeU2qUXjcmZopbBuQ6YhIKERlhpEBrX0FyyMmfB9CP
         UcrnlPUmlqm2LL5DXZ/BlTxeQ03/LwRvdijeXHZGJ15jZ9g/2NXT0RjOGglQhmux+PZf
         4HUw==
X-Forwarded-Encrypted: i=1; AL+hErGTAlis/dV2lV1/Mg4RAFLr8yIZ9qDypfHr0/TDbywkkv/xDzC59yOlV2gRlWU7sramXAi99XRUGzkyYyll@vger.kernel.org
X-Gm-Message-State: AB4q+uFkB/Aq7E/0ZuolscCcmbgjmzVQAeHAN+t8q5XQKVC1uOXqp0SJ
	BlaRb7UbshfXDrLwTsSIt+f+tIrzI2o+wAjisPTBJVCBPccO4iu8pKEdO0XQvDnVD24UbbRNt2o
	n1trL9sgstInxx8xrOwC6nvbJ4eJYyfFz3vzfroI5fMewCNYkli4pX9MDtKcdjjDeOMZs
X-Gm-Gg: AZFdTZd4XTdSONb7nf7nLSeVhp15kkUWmGHb5SKsk9m8SI3nlWslUJYgHSRZkRkgXBg
	YMzA8U8Lh0rUbp1Vex5Rwnb6dQroHwV/XZlENZbF1Zqe6s1s1y+TbmqK252YwdXUtRyl3FsrJto
	997HJ+VeSMepzS/7XHmdr5P2zBfooTSwoRkpRziIRZtoPvxNDIH/76bgpGfPLvtolcZxhTIhDeJ
	xN1UX07VFWkjlkAGUMFnlLsb1n+lJ/zW3ePcgWdpAy/5QP0R+YXOOcRvsk8NLWxqZuOukB30R8T
	YV14usAzGiKsNJYTGsYHlWWrBNqq5N6Kb7greZFh9A1UP0Jafo3kCkMnErWovddof5fHOpTCrAl
	qKeRb5rpHV0Gz1V+KVG4FfDwL6jFZl9yxGOZy9rmNjoOjLaVNnm4sjqnzZYVIycKbBavK9Ep4bu
	ke+uw=
X-Received: by 2002:a17:90b:224f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b86f35a65bmr5389725a91.17.1796891531131;
        Thu, 10 Dec 2026 00:32:11 -0800 (PST)
X-Received: by 2002:a17:90b:224f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b86f35a65bmr5389691a91.17.1796891530652;
        Thu, 10 Dec 2026 00:32:10 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fba11sm3409303b3a.3.2026.12.10.00.32.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:32:10 -0800 (PST)
Message-ID: <6bbad323-7701-4712-a4fb-0ff8f5273378@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:32:05 +0800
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
Subject: Re: [PATCH v19 8/8] qcom-tgu: Add reset node to initialize
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-9-songwei.chai@oss.qualcomm.com>
 <22588319-72eb-4cfe-8034-4d6bf17d9969@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <22588319-72eb-4cfe-8034-4d6bf17d9969@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: pikYClc3VkfF_H_fb08hyz_PTYWgp_A3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX1X5lzQ//GFsZ
 Wn8DwSBc5HZwbUkBZRRdA9XlOmOV4rjgPramr/R4n/jRv/ubp5yQqT9IKWQgjnsO9Hp1i5dSBXV
 AoQN9sIilM/Z/xNrYFJb+xWKnzrKDyhit6ueCbRVaRLUlLYT/Xlg7VBlDdqb/qIj834ww5P7o0t
 uFj1tTRIS25f7OgCzOf+GJL/6EVtFSLE4RIsevF1uGgjAtcfVLzPLCEJI5EfU1yAMlOQ7pJBk8e
 Cn8mNQVuWTDmuAehDLch4Mv//morYjvdkFDRFIM+bmFx3snCxkGsJZF3JSzhM95dBFTx1dGPDmF
 L6PgmHoTJwsH6uo4n0NYv+E4xBIzWYnkzeQ8ARrVlRFJsU8vkeFx69uPXVKFYnHusmIMgmQyxQD
 BX9qUQC96xrNWjFLBw1SjUNG/EkPYntdKe7xhTaNC25SGOxV8VZV28FMucZOp685QTC1Ue1FBSJ
 YtVF3JlHMrkqr2hYQug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfXyVDo/hbptr1D
 5/DW70H0stW+IByYC6TVU0XSeX/4BrG/5p2oHVJ39jHK9xlRQgTJS8JyGhtM7dbTVPKcNZjkWzW
 JuSx2Qx8tEwB5bZrLXh8Q8ULtjkOPIA=
X-Proofpoint-GUID: pikYClc3VkfF_H_fb08hyz_PTYWgp_A3
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a638c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=aO9wjV38XZb3NMbED0oA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033


On 12/9/2026 6:53 PM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Add reset node to initialize the value of
>> priority/condition_decode/condition_select/timer/counter nodes.
>>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |  7 ++
>>   drivers/hwtracing/qcom/tgu.c                  | 85 +++++++++++++++++++
>>   2 files changed, 92 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu 
>> b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> index 71187071cbc8..b3a2fb9cba6e 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> @@ -51,3 +51,10 @@ KernelVersion:    7.5
>>   Contact:    Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei 
>> Chai <songwei.chai@oss.qualcomm.com>
>>   Description:
>>           (RW) Set/Get the counter value with specific step for TGU.
>> +
>> +What:        /sys/bus/amba/devices/<tgu-name>/reset_tgu
>
> Minor nit: "reset" is good enough ? The user knows they are dealing 
> with a TGU.

Agreed, updated to "reset".


>
>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
