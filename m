Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097401;
	b=3WfSjUDtbCMeTABDL+3WkWc+o19oKz3lqSu6QFnN+I+pk2+ak9hELG5KwjMR/LGTN2ye
	 WA7wV/IRWb41886/siH9waf9nh4sCN0eLa8t6Vw/XSaTCHUIysnPDpdzcbmlcXng4+Dx4
	 i7cCeyzWJGV/d+5rJCSKoUMA8eoGE/ZO1usD7pqveQVSbwFGn8reVGDJz7GL9Xd8c3E+t
	 INtra5l1beXUps6yc+amuI0odJQKqy31U9A35RnIS8IeAWEiO+38kqkb3f4HALbAcfTa2
	 UJ9P8PBUbk+dEQkPKwIz8qG/dH9GSqpPNtNhpFFr4dKfFLqm6ai9KIeCynCjvREtq9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
	b=0I5Hldp668hAz93gllx5SY7FSyl73I2YVlB2XRFCWJ+YIrJTN3ezbpzgqJfFwPDMWS1A
	 G0EZ+CdU86JxyXxMP23xE+U/4Ht1ffe45Q5TMDUZ+hLFOfE4SKzq4AJUXhzowOSPjyEr8
	 +g3FWpEj9dBxO1fDfeuCiPCgFxC0rv0jSg+nAaPDzWFTyS/nkjrf89R+kG219ru4id5Bc
	 XtM9qUFBwpWDZ6fsk4tl6u6xjoqjqyZ1Q3JiQNPHLEfnnBKqUlECf96hnUnGL0wxAjVEA
	 nEa/dneXcbVwFvA9BaHVSaYfZB+AZqzdFg52ehtvZPXbor9v/v4WYFTk2VeifgtTdCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PyDa+X/h";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cglQ10zz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36036606A320
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36036606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PyDa+X/h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cglQ10zz
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SlF92279180
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:29:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=; b=PyDa+X/h8Rm0OO13
	oiMzT3QP40yFsMZIul/VKLviGh8RfAiRO9VJGr3p82GKFyBbvV277Sym1uu1VOSi
	ECeZGS6kVlmzZMLVB4sSksFdtLbjCIRIFxP39VY3j8SHxHyWhZRzluIigfCgE13R
	1RxDZpREwRm7TJlb2t3x+pZwOWRYO1YulhiYoYxErpMsRXx1lEHiWpMD8Te0Wz7G
	Qw4OZY9/sLm4MNPeRzl6j1Y0tt1JzjWafOe8+Zemh6ZUzJ/am1gWJngZw3P9YYi8
	cDe02uSBHmo46drNWty8WBuaE9XAcjQWVCPj1va+vFRAj1JKpdthIGDYC6dZ8ljV
	qLKCcQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw71ger-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:29:59 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9b995a7dbso2315259a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 23:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798097399; x=1798702199; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
        b=cglQ10zzv1VBrJdTy0PYvQZIKhBPXVjjDCl0ONkWF6gTuwdmkwuVMr8+cOx3PEZkJq
         OmCV5hhZFcH+SlxZCaQaLo1dFa9BkEQxv90i6kwkyUzfMCYOa+kFR20dqXrHSYKBnhtu
         7YL5r5KvJJjBJrEpBiFDfblimmPeazgbByBOOPusyOtHa64EaCrd7UiiiR1ePlouCkAM
         ae5d2M9iEtaMP1AchFu2jQ6cAWIjQKpstohy1wHaBmriiuaJX530n2ivOarQUL3Xlaj5
         jkFf/CKA8zQCQ5o0o05NDfdREMIIksYDRtccFJMADHlkwgK/ocoOTuFHeLojZo5gKK/W
         1+Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097399; x=1798702199;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
        b=sLSYGPebm012BsCMn2DL0vR9a/Dz5FBCSXl4Rnb18xxygqgvZKPLHosRxq6d7oLzJm
         /G81RO+HLe7oYdU7reWWBz0IwzkoGiIMZxZ1kjajLT8RZDj1UktPpwQ0W1H36sYQLCeM
         KLc7N2SNiiowpU2hVWAVz2caLzg163msV7QY+14kccbyuO/FBqA918K6V7PFLj18N4fI
         svdZO6UyG1e9UfucoPAKhDXKxJypaj9gVXxPC6C1JyvBdK2MjUDH+mhUomsrY414sNjV
         V9m3/5C4hXlGjYY81BAXq9Y4A5uBn2/XTR+DGxlR1M8cg0dzinvv+PK+Jrfj/kYRDNPi
         +XTQ==
X-Forwarded-Encrypted: i=1; AL+hErG8zZ1DhvxqevBE8VCxxNUWDgyBO1NAmTNQNkZJT1+I+5q90FZHaRAZXsZKO9tKWS8i1LsoZpwa6o6dhM/o@vger.kernel.org
X-Gm-Message-State: AB4q+uEPDjbOIq6lx8oJxunTy3A6PlbChf9eQ1TbfTdWlEbcMbXf5zmi
	2xTYHgPN6wakxgu5Xc7Y/fZ4Cfh8aYSQuj53vffGQEWGmpULPr+vh3/8Vxc6HNGeDWdfLZmL3Da
	N6nvR8E8EKHud7zI3SpyZakwKy/DKdtdi0tizHGSy/znrsLlr1fdlrCFoTAiRiNfMVJA/
X-Gm-Gg: AZFdTZchfXRDg36NmC2VzAtGRt+pmd+KV5furv03eKmccuAJ+6KS9okoMPccGM3YBTj
	BDxfkB003BnWymuT8rG6qsw7c8SW5J2g9Co86GvxGjsNlT1ank6YZHxg4y55+awy8dOnHW+vah6
	oYeamndVXgoGqVEFjvwNRcsEHbO9FrRP1dTOXnzJwEohNquu0tXIOXWBAAoUgin44mogdWJ4UNs
	22YaK8ivyoPxg6DvOhxDPnsQdI45FkDZgUCsADIlbAQYVRP9WUHEpLwwznR4tqWNbVnP2Iu1NF+
	PDMQn28FILk1RZi5ocHvvOoFrDf9HzkbshYINW8jjtZc4ZIuXHxSiz/J8LWIS/+K3asrLVpIqF5
	KB1iTIf3XOWPivtwxV8tIb5iDW6soIjgpE8WBW+4QdUAwtu2fbSUDb69V8OvoaQlpSuMHXQaemp
	6lQB6mUD15qYvGpGe5Pw==
X-Received: by 2002:a17:90b:28c6:b0:3bb:97b9:9834 with SMTP id 98e67ed59e1d1-3bbbb44362amr4043759a91.7.1798097398557;
        Wed, 23 Dec 2026 23:29:58 -0800 (PST)
X-Received: by 2002:a17:90b:28c6:b0:3bb:97b9:9834 with SMTP id 98e67ed59e1d1-3bbbb44362amr4043739a91.7.1798097398001;
        Wed, 23 Dec 2026 23:29:58 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm26235788a91.15.2026.12.23.23.29.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 23:29:57 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <60bd539c-0d91-46e8-8ffa-a8ace7724ca9@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:59:52 +0530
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
Subject: Re: [PATCH 3/3] virtio: Add Qualcomm VirtIO transport wrapper
To: Stjepan Poljak <stjepan.poljak@gmail.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Flemin Jose <flemin.jose@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, virtualization@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-jshekhar-qcom-virtio-dcp-v1-0-7b49bda74916@oss.qualcomm.com>
 <20261126-jshekhar-qcom-virtio-dcp-v1-3-7b49bda74916@oss.qualcomm.com>
 <awmAScxDZqR8GRy5@gmail.com>
Content-Language: en-US
In-Reply-To: <awmAScxDZqR8GRy5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 9we-c1a6VPpR7gfkmuLhtLgwr4ry1_4c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfXysOe0dHlXBro
 I/Gk5O7cicRJ0bHDTR+DIcrdJvFTjiAQ1cgm8P7cgyq2vOiT9bU3mFV+tX2eVSmbPd5za/hDW0u
 FCBotyM6TADAeiDprTc0gVPvqoKeJnX9k1v0AMSAWc0o6TzGNlfwe3KDqGECN0sN6ls4PDsCYYi
 zp5CTiLDsBqnf9kGNlOc7ALHysNmB3sYtiY8ts8spCsajKftjRrUu1gRFJjvbCYj5HiyxNkka/s
 38M9R4uhjhrnyanzKrGOqXF3Q2XT58g+HRcDdnNDT3dzu5hqeUy7Pb1aoH3mSTDdGP3QnN+EZl5
 ok9Y2jk5421zwOQKQkethPLAhw4rmLRVgBsg7ntMEi+p3cVS2X8ziS3ABFKNSjhyDWpevTtX0F0
 hbk/Kbpbi0oNZJwR/YA75LiA8meuvc4ukfqFeRvM2qZbHLRcQIRYwkeQCS4MELm1uq/roGtINsp
 HsWU7WXvN+vib5f/IVw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX5jqA/h6IFdqo
 FiwMjUFupJczOlkZQ4BNMx0sUZPEB4/JueIIc4gcEDYqJTyw1EaUY/MQBQNPmi9BFjx/6mBKDGs
 ytn949mU5fk21fWrwSucoTT4+eoiDl0=
X-Proofpoint-ORIG-GUID: 9we-c1a6VPpR7gfkmuLhtLgwr4ry1_4c
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cc9f7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jyuMQ4daj0X3RMKbC5EA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240029


On 27-11-2026 18:50, Stjepan Poljak wrote:
> On Thu, Nov 26, 2026 at 11:54:01AM +0530, Jayant Shekhar wrote:
> [...]
>> +static int dcp_virtio_transport_suspend(struct device *dev)
>> +{
> [...]
>> +	ret = virtio_device_freeze(&transport->mmio.vdev);
> [...]
>> +	ret = dcp_ipcc_enable_irq_wake(&transport->ipcc);
> [...]
>> +	ret = dcp_ipcc_send_power_notify(&transport->ipcc);
> Hi Jayant,
>
> I've been trying to review this patch and got a bit confused by the
> .suspend implementation. Why is the notify needed here?
>
> The rest of the code seems to imply that a power notify means "wake DCP if
> needed" (e.g. "It wakes DCP during power transitions" in virtio_qcom_dcp_ipcc.c),
> so how does that fit into .suspend? Does firmware treat the power notify here
> differently?
>
> [...]
>> +	complete(&ipcc->power_notify_done);
>> +	if (ipcc->resp_vq)
>> +		vring_interrupt(0, ipcc->resp_vq);
> As far as I could tell from your comments, rings from IPCC (separate from
> power notify) are needed when resp queues are ready. But why if we already
> have a virtio interrupt? I kind of assumed that this is what was meant in
> .suspend when you enable IRQ wake, that we may need it to wake the host,
> but while suspended the queues are already deleted and resp_vq is NULL?
> I think this also addresses the race Sashiko reported: this seems redundant
> or I don't understand this mechanism fully...


Thanks, moved away from custom transport in v4. 
https://lore.kernel.org/all/20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com/


>
> Thanks,
> Stjepan
