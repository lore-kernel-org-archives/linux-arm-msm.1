Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607312;
	b=Wk2lxhq1WNBru0+sUdJa07IVTvB9LdblJasJhGBOF5C6pBC6sfmrVO05dlUg6kX/Zrzj
	 JlrV/k7mQjOweHJCSwNS58W5X3WGREwmHdON40/5tYOC1mFDtMUSzmL6kysV5dL0XN1rf
	 4UwGJGVJSnxfyWKVFR1RqX8iDmee2odBg52r70cYyO1yPxtPF3MYHbyjznh94N1BUIzUd
	 RIF3pxL4FbtXI1lHEIIVFxWnqUDsJxJec3R/f8LMuPulPFdm872dYvisbS58E5Mn4f7xA
	 qkUinDYoUfQHRZi8GtvbYxyZt48Ufe8QoCblv00Gv/sbHfMoMneyksrIdQ6ufA9UhFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=H4FmHjlT4M9OF+Zc6ou80k4vGFt8gnT1HOKIdRge3J4=;
	b=wg7OZmWcm4jIEO5Y2Fb1jd8HCAQ1IhHohdvZlUSwfDf4MkoouUZ6h7Yb1zdyOyCfyqEH
	 o/K6MPgDYbV5lCTnd84SN34tcDiRrhRqFAaUojwVPyEtp3CFEZOV5ylIG2EiCp1Bbbev6
	 bsq4cZQ3KNVtFB3nvzkrP1+/7nUG1r3lBktNKtCIZzH51AsIppdhi3rRZ88SDzaCQXELq
	 uhhKfNnaAssf0q46Hba0tnTnsEnJkTXBobZ2F1UMO1XoyE/wglPvfUmlnpJIjRC+PFS61
	 n8ElOB0xkdHMymJJbw9A8W874LIFJ+KZ52qhSzvOkYPC7JgQ/K+IIWybZwZAQjZYwSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTqHEF28;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BH07CE1E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250EF606A687
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 250EF606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jTqHEF28;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BH07CE1E
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEc2Ge2839728
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	H4FmHjlT4M9OF+Zc6ou80k4vGFt8gnT1HOKIdRge3J4=; b=jTqHEF28Drzsu7z4
	FZzC8c3mVhD7ir2EXvlV2KRkcBrX5Lk8WTxQU3JkNDH3TNj3XA0j+e2ko3ntbCWB
	GLT48RG3iTirPivL4cU2IbJsXbsjJK7Vu734IBsoo7UrR2NrqClrGpP3gmzqPXyK
	h26JKxUBlSqsmDG6RebpB+pyWFzkpW3714zsnQKr28jC36wnbdf79HgPgP/662Yn
	zkpeotQ8S+lSWdKOA9h4PnQJ8xyIJt3R3jvkNQMUO1r+jmX0pV3NGwj8cEZvtmke
	44X76Iinho5tcRwPZ/qEl3uLp0yhbfnwITCpvtRlhJ6WZlYdyv2yb9XczRjIv+mG
	RlZUUg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a38hh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94e09c4d687so365249285a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797607299; x=1798212099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H4FmHjlT4M9OF+Zc6ou80k4vGFt8gnT1HOKIdRge3J4=;
        b=BH07CE1EHW5jYP9nNnRxDT625T7o81pEMxmer4qRBCTipM0t1lmWZsb/TmM3sz42uc
         AjZmJtu2L3MEqlPTKKCx3eoFhevoS8BZX3h2NNKQJs1tDFgHnfIW5dttsilFoznFZA0V
         nTvV3fdaZmRGmX+Ba7KdQl4/BMF8tJKyDKHX17TCpxAsybrFvKSMNkp+B7AW99AQMryU
         91mYERjL5wixXOHCb3emWyCALAZSbjIoIAIaWghtILd8n70A8/pYjNZeqVTel7cqGH/E
         u1LHok0yzTZnqdJUchgN7VH0kS/T2B9H3eCKs1rbZ+fN/qvH6uStlDnUO8VtSe53hfyy
         pyXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607299; x=1798212099;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H4FmHjlT4M9OF+Zc6ou80k4vGFt8gnT1HOKIdRge3J4=;
        b=a9Mptqia7zkLt8VNJ/LiYt5E1z5kF1aUxlsb4DCl359xoTV5uSggFSalNkOq5y/aiC
         sITO5RKOxOztGY+o6PqJxaVX9w7jLoXG2Rmju0To/bu4ou3PLwk+ni8UMLeV2RVKQwhS
         ErmbESuYyCT1Ei/cUAGhelFMxbEKRUaamdsOsSxDOd6FPV8IeNwjVBjroKKK1bEIEjTL
         sZlJg4uSiGQOZzTyY5E/Fr/0PnQ1d3uMbZ05Qjd8hzdpDWkbtIu9z9dWph10UuRz+b1G
         Ltk0KtTKI10ulhnLBvW+U6ZvcO2AYHFvnPhhf6hjy9ZMVrN+k3VZwJk0IjaTSIPfd8fP
         5i0A==
X-Gm-Message-State: AB4q+uFk3spoB7FtgBIEekhrlJWn+weGidxjfbYWspAzMYTLsm2AcrX3
	s5WQvNShc/xQ03XnSXbeAqEqEQOq9RBs+CAHIpUOPz83g416hnQsiS1Q+lvFvzK9R93pmScjVVN
	CrTfLJ6B7XP4S8fRXu9L3znM+f5c1G33Olm8F+bUFXO/SGcHgYBbp4MIEhp4xR/dnf9UQMdSHms
	IK
X-Gm-Gg: AZFdTZdrDFYgiaDeHPqowGdwS4sJ1xaRs26MzLtJDrikFsGUsUUxqvXM2VVaZkdGRTZ
	Jm2PJAL82dUQtDvxAtp7WYxw+taWIPETBoOpNEuWX45C28g6aezU7qTHe7lZ5jxmgECkkCFAMze
	9HS6n7PfcS6nI0N9w0xcJDLZnaQI+981ESKv2d9ORoJRS8t6UpleH6WwuGRvT6owef0hAGUs9XP
	PTYfyLok79ZZ/8CJLZ4UQPzgDqfJEAwp8I+d7z5C1gC0ywy9ecsW3x1aM/gIzErGA/DXvcfJxig
	GdclOfRUVPjzQ6yx0IxOcKonv0UcRUSyawBe0ah73jkz1VtA1/KpGs4U2zT4pSSh25bDBgFhS/y
	0DsTtNhMju5A6jT6e97aCjKv66PIsnaJTKcFvcQJyUp7VxlwxoL/xvLKnVzurVzHMUfV9OU98pb
	SP/Y7H5cHOyyyLj7MvnGhRHl8M
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94f11810f22mr1076513885a.31.1797607298895;
        Fri, 18 Dec 2026 07:21:38 -0800 (PST)
X-Received: by 2002:a05:620a:f02:b0:93b:eb9a:ca47 with SMTP id af79cd13be357-94f11810f22mr1076504885a.31.1797607298095;
        Fri, 18 Dec 2026 07:21:38 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf5d87csm2806875e9.0.2026.12.18.07.21.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:21:37 -0800 (PST)
Message-ID: <0cd83e29-12df-4ae0-874c-8f36faa9ef4e@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:21:36 +0200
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
Subject: Re: [PATCH 1/2] interconnect: core: Add an optional commit callback
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
 <20261215093620.3244788-2-atanas.filipov@oss.qualcomm.com>
 <05923476-5ece-43cf-a7a3-30e85268238d@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <05923476-5ece-43cf-a7a3-30e85268238d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b254f84 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=05baYfSm0MJriGJt5a8A:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfXxdOVd3mhlJvY
 jUWCb4So+l+M+1qfUFBdf/HwIq4XqLGMUZP/sOmNSWWogllH/rdDI3ntv/Fl/Iod+Fikol1U7VM
 t9dtigwnTdGjX0+taq7PatWzkQZvBdMcMSVsK8H7WVzobOFmkw2jROmQf+sVVig82yL6OH/9pxC
 89Rc4tCaGQBiM7Qv3brCYZqpUw9IYffTm8phRbgesKZIpoaXeBrfumlYCK9EHMtNUsifPvrunMJ
 t/lXJ1BxiephWnVdsVN3premsUBnEvtSWz0dU/xEGfT1OU3GQ6SkEoSQMaxRW8m/QROWnDtnQ0u
 OjGgBK1BXutBLWaAjGoiTDQpQYiVW8/y/A1B3JUawZWQ1Ab58DBjTlFhArMMUcQg3Kjnu9rlX9j
 EUw4/2j40O+Gks4gskxr9U8p5pPVfNcnyH9lUiikRMQDlfAMgzIVOGoaV81VcZCstJkKYNc53/Q
 GZ5Vi+yG5qOzOY+SpIw==
X-Proofpoint-ORIG-GUID: bLd-VFBy_rzVec2DIqBiFnhG8sm4CUbn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MSBTYWx0ZWRfX3oFrBOB3Oub7
 w+6S+EmkXK6E8HYZQZ8k5kMlgv8u5gj4DbC7kffVQQfTsmWL6sWAuu04ohk/mv0KbY2aF+kyRN3
 QJxAitso72aoJoyzbMyGrWMszGMHBZQ=
X-Proofpoint-GUID: bLd-VFBy_rzVec2DIqBiFnhG8sm4CUbn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180061



On 12/18/2026 11:55 AM, Gjorgji Rosikopulos (Consultant) wrote:
> Hi Atanas,
> 
> On 12/15/2026 11:36 AM, Atanas Filipov wrote:
>> set() is called with icc_bw_lock held, and icc_bw_lock may be taken
>> during memory reclaim. A provider that calls the clk or OPP framework
>> from set() creates a circular locking dependency, because these
>> frameworks allocate memory under their own locks.
>>
>> Add an optional commit() callback. A provider with commit() records
>> the new state in set(), and commit() applies it without icc_bw_lock
>> held. The core calls commit() from icc_set_bw(), icc_node_add() and
>> icc_sync_state() for each provider whose set() succeeded.
>>
>> commit() runs under a new icc_commit_lock, so the bandwidth values do
>> not change while it runs. The lock is taken only for providers with
>> commit(), and paths with such a provider must not be used from memory
>> reclaim. If commit() fails, icc_set_bw() restores the previous
>> request.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>  drivers/interconnect/core.c           | 92 ++++++++++++++++++++++++++-
>>  include/linux/interconnect-provider.h |  9 +++
>>  2 files changed, 98 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/interconnect/core.c b/drivers/interconnect/core.c
>> index 802f07e806d5..4a88c8c298e2 100644
>> --- a/drivers/interconnect/core.c
>> +++ b/drivers/interconnect/core.c
>> @@ -31,6 +31,7 @@ static int providers_count;
>>  static bool synced_state;
>>  static DEFINE_MUTEX(icc_lock);
>>  static DEFINE_MUTEX(icc_bw_lock);
>> +static DEFINE_MUTEX(icc_commit_lock);
>>  static struct dentry *icc_debugfs_dir;
>>  
>>  static void icc_summary_show_one(struct seq_file *s, struct icc_node *n)
>> @@ -301,6 +302,26 @@ static int aggregate_requests(struct icc_node *node)
>>  	return 0;
>>  }
>>  
>> +static int icc_provider_set(struct icc_provider *p, struct icc_node *src, struct icc_node *dst)
>> +{
>> +	int ret = p->set(src, dst);
>> +
>> +	if (!ret && p->commit)
>> +		p->commit_pending = true;
>> +
>> +	return ret;
>> +}
>> +
>> +static int icc_provider_commit(struct icc_provider *p)
>> +{
>> +	if (!p->commit_pending)
>> +		return 0;
>> +
>> +	p->commit_pending = false;
>> +
>> +	return p->commit(p);
>> +}
>> +
>>  static int apply_constraints(struct icc_path *path)
>>  {
>>  	struct icc_node *next, *prev = NULL;
>> @@ -319,7 +340,7 @@ static int apply_constraints(struct icc_path *path)
>>  		}
>>  
>>  		/* set the constraints */
>> -		ret = p->set(prev, next);
>> +		ret = icc_provider_set(p, prev, next);
>>  		if (ret)
>>  			goto out;
>>  
>> @@ -708,6 +729,32 @@ const char *icc_get_name(struct icc_path *path)
>>  }
>>  EXPORT_SYMBOL_GPL(icc_get_name);
>>  
>> +static bool icc_path_has_commit(struct icc_path *path)
>> +{
>> +	size_t i;
>> +
>> +	for (i = 0; i < path->num_nodes; i++)
>> +		if (path->reqs[i].node->provider->commit)
>> +			return true;
>> +
>> +	return false;
>> +}
>> +
>> +static int icc_path_commit(struct icc_path *path)
>> +{
>> +	int ret = 0;
>> +	size_t i;
>> +	int err;
>> +
>> +	for (i = 0; i < path->num_nodes; i++) {
>> +		err = icc_provider_commit(path->reqs[i].node->provider);
>> +		if (err && !ret)
>> +			ret = err;
>> +	}
>> +
>> +	return ret;
>> +}
>> +
>>  /**
>>   * icc_set_bw() - set bandwidth constraints on an interconnect path
>>   * @path: interconnect path
>> @@ -718,6 +765,7 @@ EXPORT_SYMBOL_GPL(icc_get_name);
>>   * in terms of bandwidth for a previously requested path between two endpoints.
>>   * The requests are aggregated and each node is updated accordingly. The entire
>>   * path is locked by a mutex to ensure that the set() is completed.
>> + * commit() is called after set() under a separate mutex, without this mutex held.
>>   * The @path can be NULL when the "interconnects" DT properties is missing,
>>   * which will mean that no constraints will be set.
>>   *
>> @@ -727,6 +775,7 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>>  {
>>  	struct icc_node *node;
>>  	u32 old_avg, old_peak;
>> +	bool commit;
>>  	size_t i;
>>  	int ret;
>>  
>> @@ -736,6 +785,10 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>>  	if (WARN_ON(IS_ERR(path) || !path->num_nodes))
>>  		return -EINVAL;
>>  
>> +	commit = icc_path_has_commit(path);
>> +	if (commit)
>> +		mutex_lock(&icc_commit_lock);
>> +
>>  	mutex_lock(&icc_bw_lock);
>>  
>>  	old_avg = path->reqs[0].avg_bw;
>> @@ -755,6 +808,11 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>>  	}
>>  
>>  	ret = apply_constraints(path);
>> +	if (!ret && commit) {
>> +		mutex_unlock(&icc_bw_lock);
>> +		ret = icc_path_commit(path);
>> +		mutex_lock(&icc_bw_lock);
> 
> Personally i really do not like this kind of locking scheme. I think proper way is to 
> have apply_commit function to be called outside the locking section. And as i can
> see there is already such call. Can we get explanation why we are doing it twice i 
> am little bit confused :/
> 
> Maybe i need to get more info why only set_bw lock is in the fs_reclaim 
> lockdep.
> 
> Just proposing. The your first your proposal to have worqueue
> for calling set rate maybe make sense. We can just expose one sync callback to 
> the nodes which requiring syncing. So that will limit
> to just call sync on the nodes if needed, the call will be outside of the
> locking section.

Digging more in to this topic it seems that the lockdep was added from those series:
https://lore.kernel.org/all/20230807171148.210181-1-robdclark@gmail.com/

"Anything that
can trigger reclaim, or block on any other thread that has triggered
reclaim, can block the GPU shrinker from releasing memory if it is
waiting the job to complete, causing deadlock"

Because camera camnoc is a separate provider maybe it make sense to add
a possibility each provider to provide bw_lock if does not want to use the global bw lock.
For sure some rework will be needed since bw_lock also is used for path creation but
i think is doable.

~Gjorgji

> 
> 
>> +	}
>>  	if (ret) {
>>  		pr_debug("interconnect: error applying constraints (%d)\n",
>>  			 ret);
>> @@ -770,6 +828,11 @@ int icc_set_bw(struct icc_path *path, u32 avg_bw, u32 peak_bw)
>>  
>>  	mutex_unlock(&icc_bw_lock);
>>  
>> +	if (commit) {
>> +		icc_path_commit(path);
>> +		mutex_unlock(&icc_commit_lock);
>> +	}
>> +
>>  	trace_icc_set_bw_end(path, ret);
>>  
>>  	return ret;
>> @@ -1100,10 +1163,14 @@ EXPORT_SYMBOL_GPL(icc_link_create);
>>   */
>>  void icc_node_add(struct icc_node *node, struct icc_provider *provider)
>>  {
>> +	bool commit = provider->commit;
>> +
>>  	if (WARN_ON(node->provider))
>>  		return;
>>  
>>  	mutex_lock(&icc_lock);
>> +	if (commit)
>> +		mutex_lock(&icc_commit_lock);
>>  	mutex_lock(&icc_bw_lock);
>>  
>>  	node->provider = provider;
>> @@ -1127,13 +1194,21 @@ void icc_node_add(struct icc_node *node, struct icc_provider *provider)
>>  			provider->aggregate(node, 0, node->init_avg, node->init_peak,
>>  					    &node->avg_bw, &node->peak_bw);
>>  		if (provider->set)
>> -			provider->set(node, node);
>> +			icc_provider_set(provider, node, node);
>> +	}
>> +
>> +	if (commit) {
>> +		mutex_unlock(&icc_bw_lock);
>> +		icc_provider_commit(provider);
> 
> Already to complicated :/. I now we need to set some bw when new node is added but
> i was with impression that we will limit the commit only in set_bw :/
> 
> ~Gjorgji
> 
>> +		mutex_lock(&icc_bw_lock);
>>  	}
>>  
>>  	node->avg_bw = 0;
>>  	node->peak_bw = 0;
>>  
>>  	mutex_unlock(&icc_bw_lock);
>> +	if (commit)
>> +		mutex_unlock(&icc_commit_lock);
>>  	mutex_unlock(&icc_lock);
>>  }
>>  EXPORT_SYMBOL_GPL(icc_node_add);
>> @@ -1250,6 +1325,7 @@ static int of_count_icc_providers(struct device_node *np)
>>  void icc_sync_state(struct device *dev)
>>  {
>>  	struct icc_provider *p;
>> +	bool commit = false;
>>  	struct icc_node *n;
>>  	static int count;
>>  
>> @@ -1259,6 +1335,11 @@ void icc_sync_state(struct device *dev)
>>  		return;
>>  
>>  	mutex_lock(&icc_lock);
>> +	list_for_each_entry(p, &icc_providers, provider_list)
>> +		if (p->commit)
>> +			commit = true;
>> +	if (commit)
>> +		mutex_lock(&icc_commit_lock);
>>  	mutex_lock(&icc_bw_lock);
>>  	synced_state = true;
>>  	list_for_each_entry(p, &icc_providers, provider_list) {
>> @@ -1268,11 +1349,16 @@ void icc_sync_state(struct device *dev)
>>  				n->init_avg = 0;
>>  				n->init_peak = 0;
>>  				aggregate_requests(n);
>> -				p->set(n, n);
>> +				icc_provider_set(p, n, n);
>>  			}
>>  		}
>>  	}
>>  	mutex_unlock(&icc_bw_lock);
>> +	if (commit) {
>> +		list_for_each_entry(p, &icc_providers, provider_list)
>> +			icc_provider_commit(p);
>> +		mutex_unlock(&icc_commit_lock);
>> +	}
>>  	mutex_unlock(&icc_lock);
>>  }
>>  EXPORT_SYMBOL_GPL(icc_sync_state);
>> diff --git a/include/linux/interconnect-provider.h b/include/linux/interconnect-provider.h
>> index 8a2f652a05ff..c8034cfc1abb 100644
>> --- a/include/linux/interconnect-provider.h
>> +++ b/include/linux/interconnect-provider.h
>> @@ -46,6 +46,12 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
>>   * @provider_list: list of the registered interconnect providers
>>   * @nodes: internal list of the interconnect provider nodes
>>   * @set: pointer to device specific set operation function
>> + * @commit: pointer to device specific function that applies the state recorded by @set, called
>> + *	    after @set without the bandwidth lock (optional). It can be called before all nodes of
>> + *	    the provider are added. icc_node_add() and icc_sync_state() call it with the
>> + *	    interconnect lock held. It must not take device_lock(), must not vote on paths with a
>> + *	    provider that has @commit, and must not be used on paths that are used from memory
>> + *	    reclaim
>>   * @aggregate: pointer to device specific aggregate operation function
>>   * @pre_aggregate: pointer to device specific function that is called
>>   *		   before the aggregation begins (optional)
>> @@ -55,12 +61,14 @@ struct icc_node *of_icc_xlate_onecell(const struct of_phandle_args *spec,
>>   * @dev: the device this interconnect provider belongs to
>>   * @users: count of active users
>>   * @inter_set: whether inter-provider pairs will be configured with @set
>> + * @commit_pending: internal flag, the provider has state that @commit has not applied yet
>>   * @data: pointer to private data
>>   */
>>  struct icc_provider {
>>  	struct list_head	provider_list;
>>  	struct list_head	nodes;
>>  	int (*set)(struct icc_node *src, struct icc_node *dst);
>> +	int (*commit)(struct icc_provider *provider);
>>  	int (*aggregate)(struct icc_node *node, u32 tag, u32 avg_bw,
>>  			 u32 peak_bw, u32 *agg_avg, u32 *agg_peak);
>>  	void (*pre_aggregate)(struct icc_node *node);
>> @@ -71,6 +79,7 @@ struct icc_provider {
>>  	struct device		*dev;
>>  	int			users;
>>  	bool			inter_set;
>> +	bool			commit_pending;
>>  	void			*data;
>>  };
>>  
> 

