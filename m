Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504612;
	b=NFSG0T00/tUgW6qiXh9rIT04zXAAVng5A8WAXln5SnZI/WmNvPZXxBCxoWKO3ZHFsbha
	 Iu/zzaYiUT9G7wuZglN6tdQdm7NCsaBSa47UjrEVLv68oe6/my4+kiiHwr+CG7oz6vR9T
	 hByIokBnkpA+l5rA3Y+p7JhpVWDxMQbE6h+S61m8QO25dBfk3UoruKm3X2x1+XYR6j8tb
	 dzz30A81/sAEdfwY770qk+ioAzyFc49HMOO9tKz7u4kKU5Xas/3fNZaThgpdrXtPmoRRT
	 2WDUR3L1tfgHTed72mgIy0T53NK/haTSaEu2ibcp533sWv+4sSOCr9WOSnQmBlwmTnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504612;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9BPS/k0P5WTaigP3yxZ0FytR6LcpgnQJV9RiqEPtonk=;
	b=lAVtJdEEFBNPSykW8ESstJWT64pcTkt3bUfHhiPuobrcPpD+gzRRDJAIgEi77k3TPtLt
	 VAw5SDUJONVNkZ9qNSFmIu2OtmicIMcP/IQ3/JjULRWkrSpNZuLGhSYGfbEBJ3dD5UFvv
	 icjGkohDVYhwVZLm6TiNieZb034IZN7nV4J1pwDyJZGa2K88FSX3y072Nvj2NVFdkpwlT
	 78h5TFaUDHV3r21T3QIsHcWvlgAG2iLk7uewj9v7w6VCLPL9eACgqz6CIEhO0wGRriAWQ
	 2M6FEFmJ+B1xkYkAXG/DQu7eMt3lt4x0kAu9w9i/MtYHEqx3Rx8JfyfXz0fBaesLO8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kb94mPtO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMZyv51y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64450606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64450606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kb94mPtO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BMZyv51y
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cFX52944122
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:50:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9BPS/k0P5WTaigP3yxZ0FytR6LcpgnQJV9RiqEPtonk=; b=kb94mPtOI0yVeR4W
	SE6M1Mzox6WcbH3Qujsqw/3FroXEqHj98id2RziUQ05zrTpvOuj+0ojhpAYsWxbg
	1pz7jirkeLRVggrApYdHLoyFcXt94NphWcVC5NXzQ8WGwTdAaGN9JjCofpIKVgtJ
	BzVKAsjOoYZ4bUwfxF/ud6deY8XfX8q9VDXdrKrEdDBY4jUJ4/FOF6LMHboH4VZk
	1ltVrLZ7Py77RB0czCaC7lwkVdkroFa+y6GFk2/Std8LEgrbnPa08TxzH+Bw8kHw
	bkbdMGHEGwHJkpKb4VSHlTyvLLn0nb6pqQalmLG6DYqNk2bxahtbmIfuP6UdIuNu
	2vBwgg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghqyv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:50:10 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso743522b3a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 02:50:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504609; x=1798109409; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9BPS/k0P5WTaigP3yxZ0FytR6LcpgnQJV9RiqEPtonk=;
        b=BMZyv51yL8VjR/wtyu5LgI2Bj9mxZJRJ/dsQ1evIaHNYnDxJGpps6mIppIiUDo0/My
         7lvMmd+KDLtYlzpvnIhs0O94SZmslgF+4mwNjsrbu3A7LuFaEe1d2YTTiYhz8ZXUkcWY
         IHnzD000R9Q70fLBH9itjok4cBoXVpCQPSclRdZEI2Y0Rx4deaK3JrUfymvlIZmXE3EB
         RLoXArYJLZ8ZlveYcUWLIEnzkwmMRkyqzj+4GgjhI0lGesaaomvVyLwKbVp3xjkvI/Sm
         9ZP1o68rYucO0MAXoVVb8ENuPftfdtDtz5HdSRdBW23tY9+M+8ZCt5AdGAwSI2H0SOC2
         4kww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504609; x=1798109409;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9BPS/k0P5WTaigP3yxZ0FytR6LcpgnQJV9RiqEPtonk=;
        b=c/f6snBqEJOH8IEeUiLVNOMk5EeVTxAR88aS1i7klRUW7PQuCMts2icg8skjvcebPw
         YlhLMI3Lfo3hSi251mN+qXKhf1U/LwtSZEOiBzEQhnQhfI8oLnpVDBPwrOg5TCP/igCf
         yosrTvHPIQYNFQfXDuEgb8ZndoviqsXrU+lTRuCQh9B79IhknFsVBvZKgFrNROIc/teO
         5x/QonV2e9xqX033OLAHmGA/eIZSRa/25bCoyfXP0LyUtPYIVggQLW3XAJZA0IkCNQb0
         Lwc7ez6UxBYy7Lgv6Ecd4hBajHL0PGgRkeEioKYdSYDVLg//sb7X5kyijZMI4dtgH9Hf
         yy8A==
X-Forwarded-Encrypted: i=1; AL+hErGiiTpgMcg63PDZvyASrh1ge9/V6lPIR48/fqyTnXPSvmGytJn+5/Smg1/dCry0WBgzIoi9RN7QUU0/bxWf@vger.kernel.org
X-Gm-Message-State: AB4q+uHoeB/1dGDTI7nwvize0YRKSlD6fS9o6x0vjrC73jdMaAX6e/vH
	npzQ8VrfVryeCpNUKYSrzr0mtIuZfDzkcq0Z8y/ovXjSGrS7Ts0n6ipNtoq6naLCMAOwHOt76Ny
	u3mYWogQnS6pvJ8WAAMDMomqB5TzeL1yPIvOUSacydV6gphGHTKNiz8wj46rcLE9msrf+
X-Gm-Gg: AZFdTZdclqjTt29T6nLiIkdWX4E/dAI89kgFh9Xy12YF4qCLYcn0Z7luj0dQuU/KZ95
	Nd0IA/z6rECnY/s6zJeazCy/Apq2jDYE+R9JAUi7ffobYCV2W6uJoS6bHlHRnBKlAlNOW9ftIqE
	i9FibXDTZza8c86DOcbrao6zqPqZOkSG2XV/ziuG//U0zk0DRNrCecN3WHZQkFMmXQPqb1igFkn
	yJnLYv/u32eEbSaJ+C4hAY5SJ0Nk3aktPpXITbmJ7IIMisi40ylJhWHW3Z7y/Ud59Yv2SrdfhFz
	10l2soGeLgjya5SOYM6YZ8OeJ/1O2cpGOO7d62wE2un4kut2VTk/WBT817sSR+kArNsUArCREgt
	fyX6wxhZABxAYb0aCGhB3hOT9mkJVJKCmErtdi0iRl5qowwvKjjDww6D5Ml6kTkPEyQtwF9XWoY
	diuNt2327EA9qgGWiUynpH8kg=
X-Received: by 2002:a05:6a00:94cf:b0:89e:37b0:d1bc with SMTP id d2e1a72fcca58-8f21279d34fmr1162376b3a.28.1797504609488;
        Thu, 17 Dec 2026 02:50:09 -0800 (PST)
X-Received: by 2002:a05:6a00:94cf:b0:89e:37b0:d1bc with SMTP id d2e1a72fcca58-8f21279d34fmr1162365b3a.28.1797504608980;
        Thu, 17 Dec 2026 02:50:08 -0800 (PST)
Received: from [10.218.21.154] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c03asm8212756b3a.6.2026.12.17.02.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:50:08 -0800 (PST)
Message-ID: <fcffe7e7-0c83-469b-b04b-e8c315a52a00@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:20:05 +0530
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
Subject: Re: [PATCH] soc: qcom: pd-mapper: add missing CDSP domains for Nord
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org
References: <20261215-nord-pd-mapper-cdsp-v1-1-c2cb25ff65b1@oss.qualcomm.com>
 <ayErJ8SGOK_i_N_j@QCOM-aGQu4IUr3Y>
Content-Language: en-US
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
In-Reply-To: <ayErJ8SGOK_i_N_j@QCOM-aGQu4IUr3Y>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: q3JYjj79AtFCDXfDKMh4VgBcUdHcAXxp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX3sGplBuf2r08
 rDPAg7SePm9Ey73pKlTq2xLVC1yZS0HZI4VR4jbfR54K/cn1JPIP/i4DXx0cqqGZoTZXWQSHkwm
 skkUk4BIvGh5CyM8qGuVN5eBACW9+Gu+EeAzzkkIbBJxRPzxXxumhAPCs66Fm5mHinhf45mHElK
 HWMQq6zImGrvLIzbnD8Kq7hj5YP3bLXaunP4K6Y+/fvOIX9zoythHvGdEIhmSt6dcmCFCogATyV
 agC48zpcmXr455GNeyGU1oXx+DDmXF0906y9/tiMpTeexl+8BUHs/Zc8KwUa8B3E8pTTysJ+POQ
 ok534YRCNL8OSohtXebwSlEBbvW2PRhUgRu4MxxPF9mZKN/+x4XjCYFPku8iYhT5VflrH4fDBKi
 eNRB04uGp+bbwWFs0qhOHm0VgY319GkQUd1jLonHvSVEdbAv14BSkf2FBTpKaPTCetXVJ4YyKb0
 zS+UoJgeChWhBZw47pQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXx4+JHt9+c+lo
 xjhzJmJVHzV1OcJNaNVveZjCIUK21hr+HMIf6iVgzcvG9J2ePwWMZfzwwZG5d24XFJC1YQ0n2FV
 sOR0csL45EL0q05XTKgqnfae0FkvM54=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23be62 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7C0NKXIEF3BwXo0Ou7IA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-ORIG-GUID: q3JYjj79AtFCDXfDKMh4VgBcUdHcAXxp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042



On 12/15/2026 5:27 PM, Shawn Guo wrote:
> On Tue, Dec 15, 2026 at 10:53:52AM +0100, Bartosz Golaszewski wrote:
>> Each of the four CDSPs on Nord runs in its own protection domain but only
>> the first one is listed for Nord, so the locator doesn't report the
>> domains of CDSP1, CDSP2 and CDSP3. Add them.
> 
> It seems to contradict with what commit log of 6efbc32fc895 ("soc: qcom:
> pd-mapper: Add support for Nord") says:
> 
>    Nord also has four CDSPs, but they
>    all share the same instance ID and root domain, so a single
>    msm/cdsp/root_pd entry covers them.
> 
> Need Rafi to comment.

Yes, that's correct. All four CDSPs share the same instance ID and root 
domain.

There are no separate instance IDs for CDSP1...4.

Thanks,
Rafi.

> 
> Shawn
> 
>> Reported-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Closes: https://lore.kernel.org/all/a8336671-696f-40af-99e7-7dc188ddb09d@oss.qualcomm.com/
>> Fixes: 6efbc32fc895 ("soc: qcom: pd-mapper: Add support for Nord")
>> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>> ---
>>   drivers/soc/qcom/qcom_pd_mapper.c | 15 +++++++++++++++
>>   1 file changed, 15 insertions(+)
>>
>> diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
>> index 9e2e7c8cf943516c13cee50202488629c06dc536..3c962857a248bc118bf4136ee85a251c18064f9e 100644
>> --- a/drivers/soc/qcom/qcom_pd_mapper.c
>> +++ b/drivers/soc/qcom/qcom_pd_mapper.c
>> @@ -328,6 +328,18 @@ static const struct qcom_pdm_domain_data cdsp1_root_pd = {
>>   	.services = { NULL },
>>   };
>>   
>> +static const struct qcom_pdm_domain_data cdsp2_root_pd = {
>> +	.domain = "msm/cdsp2/root_pd",
>> +	.instance_id = 126,
>> +	.services = { NULL },
>> +};
>> +
>> +static const struct qcom_pdm_domain_data cdsp3_root_pd = {
>> +	.domain = "msm/cdsp3/root_pd",
>> +	.instance_id = 127,
>> +	.services = { NULL },
>> +};
>> +
>>   static const struct qcom_pdm_domain_data gpdsp_root_pd = {
>>   	.domain = "msm/gpdsp/root_pd",
>>   	.instance_id = 192,
>> @@ -432,6 +444,9 @@ static const struct qcom_pdm_domain_data *nord_domains[] = {
>>   	&adsp1_root_pd,
>>   	&adsp2_root_pd,
>>   	&cdsp_root_pd,
>> +	&cdsp1_root_pd,
>> +	&cdsp2_root_pd,
>> +	&cdsp3_root_pd,
>>   	NULL,
>>   };
>>   
>>
>> ---
>> base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
>> change-id: 20261215-nord-pd-mapper-cdsp-95bd1c041cc7
>>
>> Best regards,
>> -- 
>> Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>>

