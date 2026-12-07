Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636887;
	b=xQ/aZHOmSsTQaSR+P0IpoyXP1rWh6o1vzgnVhc3JCBRHGtOLVSPDJo8ALnGPQajgUiTb
	 qtagtU+e2gBe8q2xwZVQt/qdSKfDQmAgBT5l23NwBH2N1VUuPSrFTvIXOJ84MhZIgtMDe
	 3JustAa4fk8hrr2Df/HG4H9wJAy3ysYDCwzukVzeW1BLGrXeSYQdZyRMb9kEUt/U3fmwR
	 qLvFRDQGeGtX62iURlZIxvVOj2XEv418YEJ7XMm00In9u1dCVj2Kk1+kg/2UfE+yAj6DB
	 BuTJyRNHxUP571UG1/lyGfBs02z3fqcRfMm/CINo3KHRxnvvZpf8+RrCcpPxOnyY58g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RS9uMAnJ6IUqd/UY5/ne9KU2FlmhYzsLHmMg6wFNf9Q=;
	b=OKFicJ7zR9eb2+N+z26VSjH0pVmCXTBzCyZ2rn6OILY+lwJD/Vmqd0q62kCvd+r1lhfY
	 oZybIybz05TK9nl9/IZzdWlf5YyN11eBptb7cLrq4cfXEwM8ppqZccAOaTLjZ/YoGluAf
	 mAp0N6i2OPeztG2ulxkL++IQetF2wEw+9W/+ihBHwRcZAogPjxNdpnuMyZtEhDTc/6Ui/
	 h3OGKm3uE38xBhd152ikarQ9MCmdQtFXZVJSx6jY1w4FUCVNTDh3HhjhbGQvYlOx/0Fxl
	 bu+3s6L32OlLCXg6JehZb/SxIumhTA6xk3uQEE64G+M78KuN5+veRMPXyRvYyal7HkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUmocg1W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="j73tMv/f";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE6D606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DUmocg1W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j73tMv/f
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k4Km904575
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:48:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RS9uMAnJ6IUqd/UY5/ne9KU2FlmhYzsLHmMg6wFNf9Q=; b=DUmocg1WO7FvMNCm
	T0GqshuXb1WUsfBGlerApT4/5NJX5JYHTIKYKOaL3pJYIa6QgfyHSNl5Ne9MN5I7
	AxmnUVGZwPn47dVsB6KPYKG7DoDm2vqPTXC0tLFQ6O23Nh/O1ReKmQ5hMk0MhMRk
	En6GxN5xUPSftyFCFqCfBMorgfnQqFLVPT9wue8oaEK+JuxY3xiwRkYYHcbklNKc
	a0QdzIB8Ddfi65nAAX00rznoI/4UgaCeQNrq50lqOXeugW6WYAEF2q1YhcRcgjHZ
	gLa9IpAFxFAh9h+Y+PgdnOpJLkrOzUEJWkBzwqi4KoLObOkwl1O+UbRHvCp+PkPF
	O0ucQQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvxve1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:48:05 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-934963b2bc0so552200485a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636885; x=1797241685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RS9uMAnJ6IUqd/UY5/ne9KU2FlmhYzsLHmMg6wFNf9Q=;
        b=j73tMv/fsTEXcQBTynDmJQH1VawIjNu48zrTglNjUVxJaDOZnBhx4Mnhdovd5XOpPy
         dJKi5ve7PkY+bzjhrGewsi8xdFd1xtKgmTuYlgqPlm8LbtBGW1J8i5p5TFBA+qMyFRYr
         Hd74HWOsy6vKKWr5j87/wj/LP6lK49dtM1Dhpb7EqdO8JVWHs7nJHVBxf7Dvtif8gztk
         A8vWKy2rPwOz/VVXiM6HBihie6SCBmQglXV5mSSAXoOs1HMmfeLelzeJv1952RkWyb63
         L5S1cKYuV0fYf84QScmY8q+j+zSVxCo5BaxcsiP2qD3T/1GOlUU/cvRQvY+80JVqm9fn
         hjOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636885; x=1797241685;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RS9uMAnJ6IUqd/UY5/ne9KU2FlmhYzsLHmMg6wFNf9Q=;
        b=ZcjIltWUK6ykz3h+cTjHpHJgFAea+dJMCtA7Rx00do8J0l1sdJl7A+qytU8nWaYdEX
         clOnrZT3yZQh0IgWw0/tPS//5Q5g4v9XcMjvGf/w7IHoZ1eNKdaN0URCzBlQhbOlygmn
         m2t+Zy+AULdvyrDqfPkedO8+xilyFUWC7WDm3JkEDyBXyYREqtXYStGQ6CZ3gyK0plN6
         mvvp9wZ8dlYb07LMkDuFwZdYc48x7Saj+UDyZJGRMDij8ZCcPNb+nPgcsMvjYOMkb4EP
         9DXjl65nVtzyefhtYgwxTBnIrTPqwgd7OVZ1iF9f8v1a/REKs7yzeB9FycDDDjhyWGW0
         AJPA==
X-Forwarded-Encrypted: i=1; AL+hErF/g4fyaDWCe1/Aj8uEz7fObB++7m3MAaLo/ogzOv8KmAFHimiPHNOBGorrbJ3nd6fj8E3D3ebvt1wnZ+UC@vger.kernel.org
X-Gm-Message-State: APuU4Z9S1IZ+PdylM2gjC4LhnNf6dcXQ0YhRB7Bq3cniZi50s9dK0ihn
	hOezOo6L6vihOUAQBb0rP6qY2B92nCIuyFKlP7vWxh9F26OIr8ebVOfBjH1NbL0OOdzNNCNgxP6
	XpwRGJKhj7daa/eJ40oESgUncUfzCqtrXqBNLxzLjP3+QdZk9mDUkYmgQEQZ2EVAoHtRl
X-Gm-Gg: AZFdTZeuu6+JoibopY7GPvlfR5Vq32YHeBeWgoBjbzEvqFi/SCzCTq/iH9O8YNKQxU+
	Xa9BnLkUSkBMpI/wY8btS0EcTFVgrLLWjA+YZdZ09bvxL+jZ2Go/fnG0YKaFabjKVuRJL/Nf0w3
	g+cpWu8RBUhQidM9pZdYh5JI1zFaZaFvqul4HkYyvI1ov5FOtb4snQDBKG6TTBQB1leSihN8LTc
	UzC6MJVC8nT2ayD2/tI9mL71Wv3B6MaYdDU56kH6gumAGF041/WmUT4dYVY3bkgZ4fcd+lRpJE7
	2AzSA9zm9w6FDN8z2rkB8MeP3f7Cqg6ayicIxFvKXHEiz7fU9vPIMmgSmPgcBGIPo67JVdargvA
	6Bmy3xrnXt8ZYQMiker9vn6EC8SHjLarDgl0Gz5VERqyQywNPMhNlQEAsgF8KyM3LV0HY6pqMfb
	l0
X-Received: by 2002:a05:620a:6c0a:b0:949:b9db:f736 with SMTP id af79cd13be357-94a827e2b98mr1502460885a.25.1796636885338;
        Mon, 07 Dec 2026 01:48:05 -0800 (PST)
X-Received: by 2002:a05:620a:6c0a:b0:949:b9db:f736 with SMTP id af79cd13be357-94a827e2b98mr1502459385a.25.1796636884884;
        Mon, 07 Dec 2026 01:48:04 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm283735235e9.11.2026.12.07.01.48.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:48:04 -0800 (PST)
Message-ID: <8f7f84f9-01e0-4847-9776-50829e15554a@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:48:03 +0000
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
Subject: Re: [PATCH] ASoC: qcom: audioreach: Fix payload_size in
 audioreach_shmem_set_media_format()
To: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261206-audioreach-shmem-payload-size-v1-1-9a61f46e9bb2@gmail.com>
 <86cbca62-4465-45a8-b99b-f443abca45dc@oss.qualcomm.com>
 <CALemegH7F+xcOgpjH5Ups++36JFBY_VU_YH4f44o4SXpVaECoA@mail.gmail.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <CALemegH7F+xcOgpjH5Ups++36JFBY_VU_YH4f44o4SXpVaECoA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: VyxdXKnkbShgMca3JoenxWpspivcBi-u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX5I5WOw876rtx
 1N31b/PwsSYs5/sB88EsAKSlVQyX08w8xbb7DU+pWJ0l2GPQilnfBKagHwOUeQBAbn1N9Rym4sa
 q47rLbYOdu1hzLAVSDtJ4NsONUDpwWxmHplLKYuFoCBpNkRCuvP3Yta97NDRFgVEWL9jqci/rvI
 f9/TlxrOm4QAxcRq/6qqoCn7/U2jkIzK4BfrEZYH2GA33dvPJlOmuUaTwJVI29zJa5Ijz6Mg2cE
 DFvTC38qasKBPXH3nola4cg9OjVyGcwBEZPhwst8OxMwBKlKd1QZS8Bwlp2Az5QB/rjM1chcyIJ
 7AH9Juttht4q8ykx10Z43cqKk9XyOVPikUjiBYihL3JqWvmYA5d9NgbOfVCk9mGb4ZlRWhVTYQA
 OxpDY6CX/qCCPDeoRN4zCC5XjNlM4xvDwqL1AbddJvp4bFZLUYfEFaN5TN89xEhM1ydzbfPwbUf
 203Wp9sOBpOGuqKvkoQ==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b1680d5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=TegrJi8v2EsduYQmWKAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: VyxdXKnkbShgMca3JoenxWpspivcBi-u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX72mcHs8a+dFO
 6qOL+diaq4UvvB/h+qQX0hz9MCNUC3uoGsZzYnCzTwA+UWtg8dRZFnqmKNoJMEvelzjcvveJfEI
 dG2AydZSaMZhvmZbOQUBuUfXQILQpFw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070028

On 12/6/26 11:19 PM, Lorenzo Golluscio wrote:
> On Sun, Dec 6, 2026 at 10:28 PM Srinivas Kandagatla
> <srinivas.kandagatla@oss.qualcomm.com> wrote:
>> On 12/6/26 6:52 PM, Lorenzo Golluscio via B4 Relay wrote:
>>> Fixes: 25ab80db6b13 ("ASoC: qdsp6: audioreach: add module configuration command helpers")
>>
>> can you please help me understand the failure usecase here, how exactly
>> this is triggering any failures.
> 
> I caught this while auditing and verifying the 8-channel TDM PCM media
> format packet serialization on Qualcomm SM8750 (OnePlus Pad 3) against
> AudioReach's media_fmt_api_basic.h, rather than a stereo runtime crash.

So this patch is really not fixing any real issue, but tightening the
payload size in media format header.

AFAIU, The existing code works because the DSP cares about the param
size more strictly than the media fmt header payload size which is
always in excess to param size.


The code change itself Okay to me, but does not warrant for a Fixes tag.
Once that is removed,

Reviewed-by: Srinivas Kandagatla<srinivas.kandagatla@oss.qualcomm.com>

--Srini

> Because APM_SHMEM_FMT_CFG_PSIZE(ch) = ALIGN(28 + ch, 8), the current
> expression writes 36 bytes for 2ch (exceeding param_size = 32) and 44
> bytes for 8ch (exceeding param_size = 40).
> 
>>> -             header->payload_size = payload_size - sizeof(*header);
>>
>> How about
>> header->payload_size = payload_size - APM_MODULE_PARAM_DATA_SIZE -
>> sizeof(*header);
> 
> That still includes the trailing 8-byte alignment padding from
> APM_SHMEM_FMT_CFG_PSIZE(num_channels): for 2ch it yields
> 48 - 16 - 12 = 20 instead of 18 (sizeof(payload_media_fmt_pcm) + 2),
> and for 8ch it yields 56 - 16 - 12 = 28 instead of 24. Using
> struct_size(cfg, channel_mapping, num_channels) matches the exact
> media_fmt_pcm_t length and stays consistent with
> audioreach_pcm_set_media_format(), which derives header->payload_size
> from the struct size rather than the 8-byte aligned container size.
> 
> Thanks,
> Lorenzo

