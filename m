Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008982;
	b=knDljndgrfZq3GRJHrpywebe0GpOJ7RO3LolAeceD/d8IeUMxtHxKpIOlYSnEELXdMRw
	 ZngSOQ3QxE/3WlxkQZPW6V3pnG3MKF9Sj+HN/UwLcmBvL6TKZDlgMpkFtXVYlLghE9HFB
	 AGG6I9iH888ojM6gE8uROogvIUJ9+Rd9MBwYObcXB9jStYq+qWZerq0lUykMPDKDro0Q/
	 NpF5REuKF8BgqQc6OtD3BZYV2GHlkgzsrCoHUZ2WBBDJZK1PEICTiBXXjcO/w5V9IRrHE
	 OfsJV/jqwv9FOdxei4r370e6fLBSxbSHIfz/hjsVenIciMV54glGRhBRUXBbg33ozzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NKOTn8KMMrXldUbwim6GHkUXAW/s2NYyZ+Q6aRT+EpQ=;
	b=y0fsTd63EB3mNkkI3eF19bPzBBrR1ve/ArpEKmV3q0Ea6zBALINCh5m5USIqATKldRQU
	 ZnJwic0iWb4ZgTH7pLqeMLqeG86YY/Ev56WNffPAjKdka4Og2OeeyUM1smw372ROMa7zP
	 dakX3YyU4dAgnAH9cKwpYs+RHBhNV9AFJZowIleekMvOX7HyMC00EBnXp8UsbKrsu1oRz
	 QlzfPDWVwUoKiKzMw5Vz4kxvb/COQ993njWpgXk7wT37YfKqGUgo5JX6GCUX+E0Yh+gt3
	 6B+MFk8wROrVdRQW5B1OJSlZYSBBD5Vsc4dH1VztSA2JRQU0pRCN2DkzGUC0WGtfE8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oIs6kiOH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HfIDSfu2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9158C606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:09:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9158C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oIs6kiOH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HfIDSfu2
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuLiX787660
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:09:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NKOTn8KMMrXldUbwim6GHkUXAW/s2NYyZ+Q6aRT+EpQ=; b=oIs6kiOH1oPOBW7n
	iW4iUv7bpH9aJbX+wR9cArpHnzGHIijBMrOUgL1fCAS7X7jtHw1QUArQfmhP7QWi
	y0VzQp8USN4ZnX+T0//2eY6J8NfZypcYoPARdHLijqPEdGTby+uEcxAd/LU754IB
	7iT8nFPAmVncOdCWLESUsCS8buMEde0xBBsO65ra29ZZEmgk3/FwWHr5mQsPLn3s
	0UL8EwS1I8I7aliFUaGSc+5Du+CemTHmL7arOEMyNsX/NnljSn2eITaJOQdCtZZy
	FTiUbu84iHMEO1IWrzhgz6PM2t4MsE0GNSipLL+6A4mOpxowPgts5pIOZgfbw8Gp
	N3iPHA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2fxx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:09:40 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f04f42e76fso362600e0c.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797008980; x=1797613780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NKOTn8KMMrXldUbwim6GHkUXAW/s2NYyZ+Q6aRT+EpQ=;
        b=HfIDSfu2xfsCFSOFEWPD/iGyRCGAlcVA40XHAGBwbfu781PJUeRUqfU+ftuGoCuoe1
         doJwoExLLsShz/nSqXOTCgH61xAlzh9d5D6tzZwtWgI3poL9GHjAhtzvwur/VeV9rOvc
         xYzOCxhTpX7J274gW62dMHBVm4cE5emrRegyC9ZrFWsISJmOb67vmcsB3hVA6Y2cOxA9
         HNeGRU0IYqItKhK3lhWGoVe91QkV5HPsehu2zS6mQ4fl0FCEFwTOZ3Kg5BNktQ0P9VL/
         8LvKF4iuOSHkvNuB95lIltGd+a5yoGNloeZHLs9276VWaoqLHZTcEIN42ocWvckhAgYx
         d9Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008980; x=1797613780;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NKOTn8KMMrXldUbwim6GHkUXAW/s2NYyZ+Q6aRT+EpQ=;
        b=i43OezYpAG70pikWJRMSTmGCZVX7Xxho5ZtSv9fM3+S6BQzF05n161AQ2QlNt6bxFt
         W/lKGUufXjK0EEV7rQhIvCna8gkYmwTTzVopoqoz+QMbnR32JfYzlry4SNv2sc2GhZRa
         axZ9ht/maxM5uCZtprg96lvm8bW7MZTYCA36TQZRsKjuoLTDtH88AkFlhNyjQNYl2H6h
         dcGcfYNFpaVBzFYyhkJdbsZVgUH98hN8Ec706fIhUMmTdPhIH+XZ4LqWEYSPxXVBQwuZ
         x7C/IDOtqy4LHP0cytw/tRA/bXOgkVod6gO3+tlcKGTFFDJ9l717ipD1RSJspvHdDgUO
         sPRQ==
X-Forwarded-Encrypted: i=1; AL+hErGngxBUGEs+koJLUc3kA1GOYbrd6ryDM4bLzTWkchLNNYwr0kasIB/kyIsYALZ22bmmXOVR0u52vknO//UY@vger.kernel.org
X-Gm-Message-State: AB4q+uEZsIKnflsD+OanlbMEKYAzjxdo5fRQoDZTeCOHaovVolq8hN/Y
	G8CPh3I7wbIzewGBEy3D9K0/I+HNXvg7TR1KRY9AgSZvpRu53lWe04FoGnSC8paBlesOzAJ5e7T
	w9RRoVC73lu+3E5mfNsU0B754OKNgCKOpOHbZe+nh6RHVvit+ej3u9aHqEiE/ytxWZA2f
X-Gm-Gg: AZFdTZcwY6kId0fWJGLKsLDrfZYbPGvq2wwU0ZWbw4rey/NuTv0fFKmhIO7lgLlr8pR
	cI7JZvD6EnrnRxn6rIG8xQSc1DtS9Grl1WTF8ExDP3JFsj5kjcla/mNRyT/X/o6BxYhvVivjbbi
	xi/oquD9dBOyAHasTehuLrSgGfczXfHr+GpzF2k08gb3fe2XwgWezs5dVQzmOwOo35RDfho6poK
	KfvLcrd/0oisXnu3zXooLD4nMNrnrQNufeMRQJnZSvh2X+UwpP8ulBJWhxzKffj/aCOBH22wp1O
	UGUOwIbhjh+LZ+u3cleRpqZpOse5qMSeWTO8eruxEp8M1lqIrHrEyQhFAAE8ESqosOCi5ydvDMX
	Ja50ScpXfQD3W3RjJaE2kVYvcFH3bOYXIPiT8BttAJiFW+YbOl8iXAh84h1h4/o2dEdanx7DTS/
	Z/sXYi
X-Received: by 2002:a05:6122:e184:b0:5f0:d45:476 with SMTP id 71dfb90a1353d-5f0674899f4mr2799986e0c.1.1797008979695;
        Fri, 11 Dec 2026 09:09:39 -0800 (PST)
X-Received: by 2002:a05:6122:e184:b0:5f0:d45:476 with SMTP id 71dfb90a1353d-5f0674899f4mr2799918e0c.1.1797008979193;
        Fri, 11 Dec 2026 09:09:39 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab10a8sm100604466b.63.2026.12.11.09.09.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:09:38 -0800 (PST)
Message-ID: <c10be2e5-d2f3-4beb-a0c0-ae27261fa5f5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:09:36 +0200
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
Subject: Re: [PATCH v2 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Georgi Djakov <djakov@kernel.org>, bod@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
 <bf1acd88-83bf-4c33-aa81-d38ac66285b8@kernel.org>
 <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
 <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: iiCuXc_qUsBfIgKLMg240H44oZmKbDuU
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c2e54 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=9kV24CoqPET-6cmp8SkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfX4jrFNtzSHzRU
 9nx1RsjY6kTl+PYcmPVtifaI2+Lvt20W2Li4fDaoiHUFgpfEe6R9R8L4/6sjOFJkZ8KzCMY+QTJ
 5EwQCGJzzpRDvaZr2nE2VIwZ6k1cys+F2HuNvYUSzWzdH0BgRkyGRq/1iv3/PXkIHOYFKDCE4GS
 0X1UqtzJ2A48U/04QYFh49Yz0mh+Sktc0RRXl8FsD0lxq3xHoLKz4TTzYCWxE4nGPX/RZG3Crmw
 6uiuNsKklVKlua0cKaLSGhKYzzZbOoFNskuXmurYZQWwe29hqYK50wOjpdZoRaSYAiM8wT3sMgL
 te5fcqHjt2cLpiKrGV7q7b7gA6vru4s7WQJpNUBHhqql9h6Go8CCwhRFiVbD+0h+nZRLvURpFlN
 JHBFfp3zFM1AQ1l1H5OWmsT2TesU7EJZfm6ZNzP1wibvIspq+ScPwIoVo10NqLkouPDb2BNnsSR
 UoC+0ukQkn6+z4kQxRw==
X-Proofpoint-ORIG-GUID: iiCuXc_qUsBfIgKLMg240H44oZmKbDuU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OCBTYWx0ZWRfX1VAa5Fqa4Kqh
 gWLWZGj+zNbvZXCVp+01hJxFMmnzJgdhektT2E39Ds+mGNj194fqT0NUMUYHNs3JyQOtHpMeYB8
 +aNOcHE1siwwevSx1DepWwmzT3EIYvU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110068

On 12/11/2026 11:12 AM, Georgi Djakov wrote:
> On 12/10/26 3:33 PM, Atanas Filipov wrote:
>> On 12/4/2026 2:25 PM, Georgi Djakov wrote:
>>> Hi Atanas,
>>>
>>> On 12/4/26 9:53 AM, Atanas Filipov wrote:
>>>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>>>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>>>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>>>> aggregated votes, and the rail level through an OPP table.
>>>>
>>>> On every runtime resume the driver writes the static QoS settings and
>>>> enables the camera NoC error interrupt.
>>>>
>>>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> [..]
>>>> +
>>>> +static int qcom_cam_icc_set_axi_rate(struct qcom_cam_icc *camnoc, 
>>>> u64 rate)
>>>> +{
>>>> +    unsigned long freq = min_t(u64, rate, ULONG_MAX);
>>>> +    struct dev_pm_opp *opp;
>>>> +    int ret;
>>>> +
>>>> +    if (!rate) {
>>>> +        ret = clk_set_min_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        ret = clk_set_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        return dev_pm_opp_set_opp(camnoc->dev, NULL);
>>>> +    }
>>>> +
>>>> +    opp = dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        opp = dev_pm_opp_find_freq_floor(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        return PTR_ERR(opp);
>>>> +
>>>> +    ret = dev_pm_opp_set_opp(camnoc->dev, opp);
>>>> +    dev_pm_opp_put(opp);
>>>> +
>>>> +    return ret;
>>>> +}
>>>
>>> Have you tried to run this with a real client and PROVE_LOCKING enabled?
>>>
>>
>> Thanks, good point. With PROVE_LOCKING on RB3 Gen2 (SC7280) and CAMSS
>> as the client, lockdep reports this chain:
>> icc_bw_lock -> prepare_lock (clock calls in set()),
>> prepare_lock -> fs_reclaim (clock registration),
>> fs_reclaim -> icc_bw_lock (icc_init()).
> 
> Right, this is what i am expecting. And there is also an OPP call that 
> makes it
> wider than just the clock lock. The dev_pm_opp_set_opp() under 
> icc_bw_lock also
> takes the OPP table and genpd locks for the rail performance state etc.
> 
> Probably the best would be a commit step in the core, outside the 
> icc_bw_lock,
> if all this can't be handled in the OPP layer. But actually can it?
> 
> Thanks,
> Georgi
> 

I do not think the OPP layer can handle it. The cycle needs only
prepare_lock, and clk_set_rate() takes it. This is in the clock core,
not in the OPP core. Also, the camera NoC AHB clock is set without OPP.

>> In v3 set() will only store the target rates and queue a work on a
>> kthread worker with SCHED_FIFO. The worker will set the clock rates
>> and the OPP outside of icc_bw_lock.
>>
> 

After this discussion I drop the worker. With the worker,
icc_set_bw() returns before the clock rate is set. A client can start
streaming while the camera NoC clock is still low, and an error does
not reach the client.

I will look for a commit step in the ICC core, outside icc_bw_lock,
with minimal risk: an optional callback, so providers that do not use
it see no change. icc-clk could use it too.

Thanks,
Atanas
