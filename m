Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042012;
	b=fK4gV181jFZIVMFWj9Z2A8yLNVbYvAhwbvSqh3lC2WcObySY5+mjqCWvAjVwNdtS92nT
	 fEfzbPG/9pCWbWMwJRsI0Z5Z4m3f9nOnKnnzKsVZFHZw/736ECrBZOpYg6d1zWmS2NNfd
	 1TvrwAi98KNDCew3xN7RHHxX2FlyOIfB/tD6I0X1R+LfVCopKeU2+igZh9NPosVjfoI2l
	 9z08yxCbSVcecMZKyjAVKA0OeneZo0tzONOtVhSru4/MvRfQNsQTPVUqut/hrqRlTqqCY
	 Kodfs6YmoIIjces83Sj89qB3eTkiJ5tepClNSjIBlLO5fv077Qrx76ll1032tGuiwig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B4rncFdXod4oMglEgP6e1DCGrTiSd0GSdKepfMN0JJw=;
	b=uNaLqDPapRN8IQlnSBam0v022Y//XxQ8eKC+WhBzMYzjsrxbhLM5ZxtvTmLnkgmr7Fx/
	 Qac0Gpq3KQU/tuMZHiyPuZL9lsr0tubJHNQerCSoCtSi7HjdUNONr5yKhPJrkRRDtTuM0
	 6WXmW7fOYe1w+QzcF+LxMV48ttAl+rYjH96yQ5qE3hmpfWjPy6gVK4e/UUZUmxAk4+Da/
	 WkMsaccTwLAnWSRYU6nKfebofL9ufDKOqyJieeJgcLNXs4RQRE4M11ditBx/64WUNsnJP
	 aa8KlJ1+Jiu4Zx8I28ZqjLXwUE9HHgi+FGRIrVbCcVNCSlvm0m/FWhZkceL70qUTYuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XQWTFY0K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JQQDUuI9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0B1606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA0B1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XQWTFY0K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JQQDUuI9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UrMJ2375762
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:33:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B4rncFdXod4oMglEgP6e1DCGrTiSd0GSdKepfMN0JJw=; b=XQWTFY0Kd/Gq1fjG
	ySCPYSQpo0FCVU76ThhW4MlBZJDdiWcRalMwoebKEFV3sZPRoTDH1QBx8nVIPnnm
	n9I6qoJIiLNWGEaO0lxH9ykFPNviYg8Hg4oN+tJBQagnBld8yS2BJcTmxkZJogjY
	wmZqN/Kwq3nzkXgG35Hr9wyufM96oi6gWy179KkyymOQQDC4RubWqTEwVkGdnEsO
	DHgiYKD5ZzVweCiMMDNlb8O5dYEQX+TkynF2TAjPq7AGxJL5DNYpwljtsmriGEp6
	DfwU8Squ8Y8lFHor/L/VGHKe6yrZR1maXIf4fwyteLMry5lBLOQsuH0PayvuVmDw
	QB3zew==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rryq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:33:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b0a7cbf164so1741564a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042009; x=1796646809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4rncFdXod4oMglEgP6e1DCGrTiSd0GSdKepfMN0JJw=;
        b=JQQDUuI9pvagL8liUlh6L6fXKT0EOh/32UWT/KyBNFUZLlu6AIB4V0NfxXR1/dcqg5
         FK+jj6sxaM4P/ADkksNI0Z4aiI1Rl7USjEqoYuIgIdtduxepghkwJel0LrPwFgCKWyOW
         Gr0Dg3t0EGPBfR+S1+5UqmXC2KHpvp9NUEA0RAQRfMVsD+qutTge8apIuSoVHfR797vb
         kefkUXxjwMQPbAM+aUW+azsgTnO2zx8JaotHqJUJJo7VNQDaqyt6iA3q/b6bfABEavT4
         XUQg2fWBB5lXeDxtMx0OMbi0kfrmWkC7tpx5zZeT5iqKpjE0LOmWD1Bl6RAkVL57/Sqv
         KB7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042009; x=1796646809;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4rncFdXod4oMglEgP6e1DCGrTiSd0GSdKepfMN0JJw=;
        b=vGRt/jV7ZFABG6pYXfQjdItFkCTWTa4xWYbdbyovBr4qkLao7b0hbMuNHm51zGQYK8
         iP0LKmxbgpf+3/SxMYn4q9HtlLxQ7MdYXWec/n6pUve1ZCvZFTGYiVEgUnh3sQG5hLJV
         aW+MCrPnQ8OvWwTz7/C7TOzI854XUHK9UIK9r6vWmT1uf26IXmHRwv/bjW5BYr986sm0
         0YJlFXSWuKkiCHYhxzzIbgbLqzhgNiDLWZEnM8xQat3d3pcx9e4mqwfW0bMqtsl06DOK
         nEyATTyrqD/s5+WgPaESoAx8HxZD7ok66r0gbjhYV5cxzs0wmUr7cpRXhCEv3koMD1+G
         IV7A==
X-Forwarded-Encrypted: i=1; AL+hErEjVOFIQujYlU1K+FquJKNwKAT3A2Ww3DWXCBs8S4YSze74//nNQBIaMYU/vZfa46k5hPV16VKXHu0lKhxL@vger.kernel.org
X-Gm-Message-State: APuU4Z9mqT1KB6RGhEaTNDldgaD8Wv8w9thuTDGo3jgcEO5wOTt/tTki
	bFdiNkNOMnUYUlotCoHhSQRsVJG8ZSQ9sEfbhYziE0MAFCyl7vbt6rDItdjwiFugQMGd5GOqH88
	/hJd82uaA8NXitUwzZxCgxLFTwHdBXq8Dsp0SnGiND0j1qXoVRmE9SObTdOgJBhRvSeYoYEMuKE
	o5
X-Gm-Gg: AZFdTZerA9q+nNvlYdXIMPVB6pNf1TQo5K3QS+2Wpg9Ok6FhS87ojUP/9B/AXBzj3yv
	bj7T124NUpuC+7o1dUmnN0q0OHdXzo+x9NDYDEKdH1WJT4o3VMEeYhQdY7YYD8O405ElUDlv4ZY
	rwP8JQqg5EQO5q9RBcSRl+J/SJZCumIQQrUQ/bkt57C57nlFO9PhqIGcAvNlRiEK/F9BqCwOggc
	cL3lem51plgYHqL3NTkoT+SCBKH7WRJ4LgbiHaGS+eto+l3LvMiUghHfHFjfSFtifhJbmRVszA4
	R5FAvvK3+t8wfI/Nt2vpC9flQtXtUk81W/PcA2UliLbeBYgUL1yvN7nlPz6f+qubByZNzJVTtQC
	MoypeCXOaSnpMoQiJnhCYBwHdoAFH9ZvDVk2guueC7XNImYTDqzKLMSCgshRmTLrIKfOE2Ex+F5
	Pl8Ri8Dt1VmaDDWHwYOr8fJ2X6NFWtWpfdljiewuoOC1Im6qArgZ9oTouK9JjF0ddBTjaiDtUxW
	48=
X-Received: by 2002:a17:90b:2f8c:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b41c92a2c1mr34118725a91.31.1796042009353;
        Mon, 30 Nov 2026 04:33:29 -0800 (PST)
X-Received: by 2002:a17:90b:2f8c:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b41c92a2c1mr34118667a91.31.1796042008760;
        Mon, 30 Nov 2026 04:33:28 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d0332bfsm18124816a12.22.2026.11.30.04.33.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:33:28 -0800 (PST)
Message-ID: <555377da-c4c9-4b09-b00b-3a5f5a0f05cf@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:03:23 +0530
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
Subject: Re: [PATCH] remoteproc: qcom: ssr: Check kstrdup_const() result in
 qcom_ssr_get_subsys()
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org, dmitry.baryshkov@oss.qualcomm.com
Cc: elder@kernel.org, sidgup@codeaurora.org, rishabhb@codeaurora.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261130095354.671481-1-gopikrishna.garmidi@oss.qualcomm.com>
 <559f6ec7-ec8c-4856-97a6-d52922321a86@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <559f6ec7-ec8c-4856-97a6-d52922321a86@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ndJAnKmlfYacqemNogrKLi6xHzIkrE9v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfXzfn+UnxdsocS
 GD90dTL1/RJxwD9seEEeZYuijiNszdQrMaAFqrxDk3/qRX5Z+DlD3Y4HiZ8ikJS5uGsyIpZ0MCT
 51ap9dT6jfr4UTJ4XM5nLboohkwbAtc=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d6d1a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=0fT1mq8gW_5nikOu23cA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OSBTYWx0ZWRfX2feL0Rhib/J4
 G8Urb/78oYI2MvGGDzCLUJhwbKPwbHO5svbnck/7IwdNM3m7sqj0eZUbYF1lgItUh8vIQa9hikg
 TU9qJRdCABa75ahqZkWnHBINteHkgEdwPeX5pKjTt6ZuW5ljpZHcjYlpI1KUU4BWZpAbrt2aYAH
 6lBJJTGF0gtmo/TQPT1EpJSChTomy1K5erGahwQU9eOlSHycWrn7gOwKnw4CIY4gKT04tMX1Z2+
 Z5yp3kGcmGllVGMQ3qXKr4bd2QIyVQNx6JaEDiRqnolaooVPnym/g55zcdMvRkuwPXPjIZPAM0r
 OjscBGwgmbwJtJJLAdESHGBLZLHspkC1kl70Xb6d1cjSJRbeZ/Sxtt/Xg9qwTHBTdnOn7geTZ2Y
 EybRVfLsKLxp50T/7TUhwb7eE115MGtfaMRs2HSiznC62WcrzBZdEBz2KWgKNB8BZUx0z0Iw6/f
 HFNlI6PrX9tRCQZfogQ==
X-Proofpoint-ORIG-GUID: ndJAnKmlfYacqemNogrKLi6xHzIkrE9v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300049



On 11/30/2026 3:32 PM, Konrad Dybcio wrote:
> On 11/30/26 10:53 AM, Gopikrishna Garmidi wrote:
>> qcom_ssr_get_subsys() stores the result of kstrdup_const() in info->name
>> without checking it. On allocation failure the new subsystem is still
>> added to the global list with a NULL name, and the next lookup does
>> strcmp(info->name, name) on it and crashes.
>>
>> Free the entry and return -ENOMEM when the name can't be duplicated.
>>
>> Fixes: 5abfe5cf0b83 ("remoteproc: qcom: Add per subsystem SSR notification")
>> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
>> ---
>>   drivers/remoteproc/qcom_common.c | 5 +++++
>>   1 file changed, 5 insertions(+)
>>
>> diff --git a/drivers/remoteproc/qcom_common.c b/drivers/remoteproc/qcom_common.c
>> index 5294e327f158..2bea0c3a61a7 100644
>> --- a/drivers/remoteproc/qcom_common.c
>> +++ b/drivers/remoteproc/qcom_common.c
>> @@ -395,6 +395,11 @@ static struct qcom_ssr_subsystem *qcom_ssr_get_subsys(const char *name)
>>   		goto out;
>>   	}
>>   	info->name = kstrdup_const(name, GFP_KERNEL);
>> +	if (!info->name) {
>> +		kfree(info);
>> +		info = ERR_PTR(-ENOMEM);
>> +		goto out;
>> +	}
>>   	srcu_init_notifier_head(&info->notifier_list);
> 
> If you switch this function to use guard(mutex), we can do direct
> returns here and above
> 
> anyway
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> Konrad

Hi Konrad,

Thanks for the review.

I would rather keep this fix minimal since it carries a Fixes tag and
may be backported. I can send the guard(mutex) conversion as a separate
cleanup patch on top if you think it is worth it.

Thanks,
Gopikrishna
