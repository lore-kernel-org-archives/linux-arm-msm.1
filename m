Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139591;
	b=XlB29Nbl6gGdl3wSyDdTwS1orVNLgXlsBVBfh96pm2aqm0HivMM00tLljP40Umkyht39
	 d0cVrI0InmteLmBZxwJEj43grxpLK9dUxvxbRz7ExSA+ewt5o6H7TQbICI/jCS42a9laB
	 G/2FET1wLeLY8huJobOw3CiWU7UZnSqudyPXPIjFePtvbVeYZ/plF9Cy/xc6sG8oGGG45
	 oEdCjozX1guNnRDtYsYuGO/bwYMk8vlCaTbp+Xflii+UvcFY/KSt0GypgLNx2l70EzObg
	 UH+pJmUbHcRJSVKXm6BZHibgUfFSxl0T5hly269AYmEONmSG922gjsMofUgX5b9r0lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=r7Rufwe9p9G/vERMIcEAUl8MIGUBFVl7ZbVDIr9yoxc=;
	b=mYSHv0WoWZmM1rk2/zssnGFwl7QZXurHB3ew8Oen4ziHcFkHXttInKjKV6bC0qC5ke8C
	 pzWARIT3CywLwhL5jD3SOdg8+ms0Qm077+cCysy28DOw8nsVgVPtA+oL8aaRfRG8J4Q8e
	 Ddeejm23L/ajBBPSrGaS+AoxIgTctslBIlmMjeLZMnwrmQdVQxcTumy0drnyOFLprai8b
	 MLMYn0runtdNuSjX7Lb/QRhEOv6Up9PZ2sgFpvC1ysakFrb+Q5r6lJMe2Ok3nl/lEBau9
	 REcWD6fFin+qW70vuO0byVUM1kmoSglE7iPkY9/f07s3oku3N3aNcasD/ZP4bRuIG5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BDZlxs7T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkogPLBi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B93606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B93606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BDZlxs7T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FkogPLBi
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7MnX3650086
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:39:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r7Rufwe9p9G/vERMIcEAUl8MIGUBFVl7ZbVDIr9yoxc=; b=BDZlxs7TsPvsN0g4
	pmSdQsnGkeAO37gU3C3mNBXzSEMxf84jWRc191x04j+qmcspA1BBmaP2Ysh/JYVk
	y4SHPSZNwigIU5PrM/4xcBSYx7uvhGkO64xIMFvOfGO9feqQRZbfz+BQap+qUhYb
	O+2avVGaFaZ3AUuYRezXKr0EfPe1jRzjdEOFEs6l8eg3YIxlPrNaEFkTsOPYDe20
	A5R+EJxJMdQU/mW4sqRg4WGD3XKauT2yblR7X36POvUPtGuPoU8hVZxk75ASneP7
	0lam7wDecIXrBnIFgyUGyCrGI+zMaa3NbAPGM3GHVb9v6ib4Fdl8/0AJdR7orRNP
	4VlgsA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hur8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:39:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495a1f5e47so277972285a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139589; x=1796744389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r7Rufwe9p9G/vERMIcEAUl8MIGUBFVl7ZbVDIr9yoxc=;
        b=FkogPLBijDjbr3bydvnBQWevPzBms0a9ew9Zyg/LfO6YXN+oSk1S7q286+c3R4oc21
         Op9EGjSgUx1I2u//lO/ZWhmjbyaK/4LNDHpm3poLWa9x+mIOlZIK82SzZ3w8ceMv4ah6
         QU2kz0rQP7uQuPqcWCnNQNAQ5VnnMos+YrgK0YWrXmen4NPAFGBOFELzcazaaF3tpX0D
         LKGOQuBZT/RH09WagkJJTvEj/QPM3jNdbnQ3vJ17tdR8XNj8Yvr6h5L7JLpkt4bxkE/P
         Lli5p4dzQCJkLFz71KwzbmYPJ0MfxSR/zOLwt20p3S8ls4msPYTKCp1cn5Vk2p7bEzyA
         awGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139589; x=1796744389;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r7Rufwe9p9G/vERMIcEAUl8MIGUBFVl7ZbVDIr9yoxc=;
        b=vFKe9768oYSJjkV62iTcNHPefYv35NYj84qYcn4qzBODwY+kXRa308F/xiHZsC/OXp
         u3fq8aTUUfN2+ag5ir4E9l3Wy1KoMqroQA82g77oMI8K/G693J9uwMjSZB7lSnxhHwYM
         thoZgQTzl65+AynnzaYSazLGmxdlulQ1/TuxDuiet4LO/QrzVQUM9NgDRZ3tLjGjJ0aq
         WHJEmOUdgHlRkAQFVLCIeYEolbqyiUUBAv1Y8zU1zI0CRW2Hxt059rG2Eh2z52PZgQXq
         nnXxHv3cgHQzhycgQWPQTQ8RpkGMzP8Z9u+5iBymELbZ0MG9ruAQSDQoC8J4Euoncdz9
         A1kQ==
X-Forwarded-Encrypted: i=1; AL+hErE1JSRApp9VW5UamaUbHM3G5G1icTUpVG3YOjZP0ou1wUQ73kZ0i8xgyBEKNd+qvLp7CGd7CyXlHOKpboMM@vger.kernel.org
X-Gm-Message-State: APuU4Z9wc9WpTT6jUFgIQa8tL1iKgeDsSH5v4sqEURB/qVdcdfgSbtK1
	QiDqXnlzZsz/8HQm8RCx9QF9KTih2vPaNKM0l6lsOQH03yVC3C9HaUwvzx6yfOYgHkczWdvVs8Y
	6ntIHAXU/yes3M1FRA3JnK73tj3Z6xU7z62QCZ/TxCgsY4rP4IgrsDKs9kqt8f7h/f2hq
X-Gm-Gg: AZFdTZfXC123DN8HIV1Mnhlcgt/KXcBp3DboBP/VnmLAFfSchWpbLbOR/RtLDyDXjSL
	iaADpRvth7ABgd2GzvtdLuyZt8z5FTBamPAfE3ehXplSt5dqSD5t2HyTF/+BBrH2qScCcdq4n6A
	A4S41SMjIP35xl8v33S8NVW3PRCnDEN5E4TjGKPjsDYmv1Muo4klQ5LnxclNFMKIN4oH4e5FfUT
	X0erH2IV8vTdNOmKBR5xWqL6bwyvYG5IWvIS+P3om6RwOK/EQhLzuTTdRI5RK6lpxUyuC2It/Tp
	dIQ7BmvVch75kZTYMUlnUZMF4h6PuF5n1mwVesov6iu3ryX7bchyuZYAsaLzSRO1YtWnohotYm+
	lCDQ9tP75YmPZOKOeFxOvBF60qbMQeMW9UJythYKRM7PNK6jwZI+B+hilcY6+xnzuuhC+iTYr64
	OCcRepfjDxNyZG
X-Received: by 2002:a05:620a:f04:b0:949:3ba5:15d1 with SMTP id af79cd13be357-949ba8239b2mr6819973785a.4.1796139588344;
        Tue, 01 Dec 2026 07:39:48 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:949:3ba5:15d1 with SMTP id af79cd13be357-949ba8239b2mr6819965885a.4.1796139587687;
        Tue, 01 Dec 2026 07:39:47 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b1ed8b6a05sm46608816f8f.43.2026.12.01.07.39.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:39:46 -0800 (PST)
Message-ID: <804c1f0b-35cd-4a82-b67c-8c6397db8ab8@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:39:45 +0200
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
Subject: Re: [PATCH v3 7/8] media: qcom: camss: Timestamp buffers at start of
 frame
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-7-e4b6ad98ce9c@oss.qualcomm.com>
 <a1b8fc8f-db33-4bce-8119-2bc2bd652906@oss.qualcomm.com>
 <CAFEp6-0r_Q8c2neRF6=ttA94xwNR_HD27jctX5-yGFpS9Zx1rQ@mail.gmail.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <CAFEp6-0r_Q8c2neRF6=ttA94xwNR_HD27jctX5-yGFpS9Zx1rQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: _LkN9WQDWWfCvuY3_C7dWBpCm9fbmXqR
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0eea45 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=FWftoctxMarcwIXdQpcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXzm8QdkHrplBp
 WDpt6wpPw7JUgpmnu2s+jsPHUTvlO8wqEx7JjzYLvs/0WYX+GatrNAVIUJzAVmlX8lTFL0jNINZ
 ICWbAjn1399NmPqrEpFO8VkfapizZRE=
X-Proofpoint-GUID: _LkN9WQDWWfCvuY3_C7dWBpCm9fbmXqR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX5kgPs7006QsQ
 8bA4U4Zq666t9U166Eb8NEbhTEdjMPYRxjPpZYjQ5JezX4kAD8fzjMJY58cWGPWe/azmBeW3LoH
 7YdqDImlvECmJdejJX6CQkuOAIA564z7IQfQ7d0ZElQPIkpuBHQ5c1Gq//d0fimPW0PnnbHf0cO
 XhARp3taEv86SbcbmJruso5CkxJghIb9OC1SANIukbHhWcxtjtf2wcVl2nZbbBmuUn+3sk7nOIS
 RpdREP+PR7qyA++q5PQDcea8FrVbb3k49JCLA9mU1rVHrrTMl1TSQyuexEawzZb45r+GWw7eZKS
 Rp7RmMnvqi/xIjS+bDuhHLU1jRzeMRN85/W/rM88hSh7wukR0+v3KtyiFvyL2FfllZtW8I1SyUr
 1X5eytkvTMDRZcYwYUtYSwDuwheFqp7wKS7dXzaEsKu9GUPn7srq3AE/EqXkImc/rucrJt47cjg
 ieZ7IW9o6dlSwkjfFlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

Hi Loic,

On 12/1/2026 4:41 PM, Loic Poulain wrote:
> On Tue, Dec 1, 2026 at 12:53 PM Gjorgji Rosikopulos (Consultant)
> <gjorgji.rosikopulos@oss.qualcomm.com> wrote:
>>
>> Hi Loic,
>>
>> On 11/27/2026 6:11 PM, Loic Poulain wrote:
>>> Buffers are stamped from the write master done interrupt, once the frame
>>> has been written out to memory, while V4L2 defines vb2_buf.timestamp as
>>> the time the first data byte was captured. Use the SOF time the CSID
>>> already computes instead, handed to the VFE the same way as the SOF
>>> sequence number. Hardware without SOF tracking keeps using the buf done
>>> time.
>>>
>>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>>> ---
>>>  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 7 +++++--
>>>  drivers/media/platform/qcom/camss/camss-vfe.c     | 8 ++++++--
>>>  drivers/media/platform/qcom/camss/camss-vfe.h     | 1 +
>>>  3 files changed, 12 insertions(+), 4 deletions(-)
>>>
>>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
>>> index 4972d3ab65078387735ef2e853bf1c9c3d82baee..6b8df1f6e2a731ccd0e739edaa82221c18203f74 100644
>>> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
>>> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
>>> @@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>>>       struct vfe_output *output;
>>>       unsigned long flags;
>>>       u32 index;
>>> -     u64 ts = ktime_get_ns();
>>>
>>>       spin_lock_irqsave(&vfe->output_lock, flags);
>>>
>>> @@ -490,7 +489,11 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>>>               goto out_unlock;
>>>       }
>>>
>>> -     ready_buf->vb.vb2_buf.timestamp = ts;
>>> +     if (line->sof_ts)
>>> +             ready_buf->vb.vb2_buf.timestamp = atomic64_read(line->sof_ts);
>>> +     else
>>> +             ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
>>
>> I am not sure that this correct thing to do. WM done can be received
>> after the next SOF in pixel path. I think that i have commented this for the sof_seq as well.
>> The proper way is during SOF or RUP or EPOC to check what is the current active
>> buffer (which is filled) and fill the sequence and timestamp there.
> 
> Probably yes, The assumption here is that, under normal operation,
> WM_DONE is received before the next SOF, so the SOF timestamp stored
> by CSID still corresponds to the frame being completed. If that
> assumption does not hold, then we likely have a more fundamental
> scheduling or throughput issue.

I am afraid it is not scheduling or throughput issue, it depends
on vertical blanking of the sensor and output size of the IFE (IFE
has some delay because of the line-buffers). So there is no guarantee
that you will receive them always in same order.

> 
> That said, I agree that explicitly associating the timestamp with the
> active buffer would be more robust and would avoid relying on this
> timing assumption.
> 
> Now, the question is to find a reliable way to identify the currently
> active/filling buffer from these events (SOF).
> 
> For example in the sequence you describe we have:
> SOF0 SOF1 WM_DONE SOF2 WM_DONE SOF3...
> 
> When processing SOF1, which buffer should be associated with that
> timestamp? Is SOF1 received because frame/buffer 0 was dropped, or
> because it already corresponds to buffer 1?
> 
> We would need a reliable way to determine which future WM_DONE event
> should be associated with a given SOF event before we can safely move
> the timestamping logic there. Otherwise, we may simply be moving the
> same ambiguity from WM_DONE to SOF.

In the ife implementation posted we have used the: 

bus_wr_addr_status_0 which contains the
last consumed address and can be read after buf_done.

bus_wr_addr_status_3 which contains the 
Current buffer address which is filled.

With those two you can make association of the buffer
filled during the events.

Even further you can monitor what is the hw fifo position
in respect to the sw queue and keep them in sync if some
big delay happens during the irq handling.

~Gjorgji

> 
> Regards,
> Loic
> 
> 
>>
>> ~Gjorgji
>>
>>
>>> +
>>>       if (line->sof_seq)
>>>               ready_buf->vb.sequence = atomic_read(line->sof_seq);
>>>       else
>>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
>>> index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..ab4edb14ed7486724f12fbd024e0600d70f8355d 100644
>>> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
>>> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
>>> @@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>>>       struct vfe_output *output;
>>>       unsigned long flags;
>>>       u32 index;
>>> -     u64 ts = ktime_get_ns();
>>>
>>>       spin_lock_irqsave(&vfe->output_lock, flags);
>>>
>>> @@ -474,7 +473,11 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>>>               goto out_unlock;
>>>       }
>>>
>>> -     ready_buf->vb.vb2_buf.timestamp = ts;
>>> +     if (line->sof_ts)
>>> +             ready_buf->vb.vb2_buf.timestamp = atomic64_read(line->sof_ts);
>>> +     else
>>> +             ready_buf->vb.vb2_buf.timestamp = ktime_get_ns();
>>> +
>>>       if (line->sof_seq)
>>>               ready_buf->vb.sequence = atomic_read(line->sof_seq);
>>>       else
>>> @@ -532,6 +535,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
>>>
>>>       csid_pad = media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_SINK]);
>>>       line->sof_seq = csid_get_sof_seq(csid_pad);
>>> +     line->sof_ts = csid_get_sof_ts(csid_pad);
>>>
>>>       spin_lock_irqsave(&vfe->output_lock, flags);
>>>
>>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
>>> index c37526caf9a6fc052c3f4ab4215e635167f6da95..8eda4592257169d04027a9a3c45233ac937eecae 100644
>>> --- a/drivers/media/platform/qcom/camss/camss-vfe.h
>>> +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
>>> @@ -95,6 +95,7 @@ struct vfe_line {
>>>       const struct camss_format_info *formats;
>>>       unsigned int nformats;
>>>       atomic_t *sof_seq;
>>> +     atomic64_t *sof_ts;
>>>  };
>>>
>>>  struct vfe_device;
>>>
>>

