Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562309;
	b=qq043lKUEbK3dWxLiXlcMAV+lnz9yOk0I7ZBmhLSFT5JId8vIfPs7/tQzzjbA1BEUHZ6
	 z/M3DKG4SG/OaVQ6slp7lprooryTQLiigkAi6oIcs5iUYpESGM4yYdZuNxOCuZq5kTpjE
	 /YLtasrtNXEf7CXSxdgCRbvjz+0PmQZHz1v6FqLJHw6Pd8DOtbr41MKP8cyoELas/da5r
	 gzIUxWufUluTOh65eskknq6lc6hdvVJEdMbjSJGPDIGnDhMUiSXS+EL+ArhmSb2EA7Yb1
	 PgdyRXPwoic48Yt+bHh/c4tlZtG/JepvJhSQFVyrT3lxneMyCt+ALbhiIJZMA1mBhiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W1U9Myr1YcerBnoOOXT6FtOfdFaNYJFK5BcJhnGdIKM=;
	b=nZWxLn8qLxCMYp9vehvTX7yOd7GUTDswwRvOyazvRksEheZ+6gU/cXL9c/PINcvszJ5I
	 VVZGdUbYme0b+BkhjKZB5rEWCKQapsMogzLLpQkiFERNpdBXUBFYDpqivzzJh8KjOAkl+
	 BYCO5SHw3m8CW+TWXgiCcUGoxGayJD8M4hFOYB2UpkZyD0TlzZhyfUoTxdwGz14/+vATA
	 ERBOZTuqYdZxO/pW/fWopWkidnzW4PQVpAvIut6azrjimTys87Bu7lw4Swn52YReQ4Qwf
	 x6F0AJBU/f58WBTwLgTHlGZy4LFEZoGG6zG2X8lmsRAwmuYJ2s48FC8ZKJYJzAOV4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WVDWrR73;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxGSGyNE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B61ED606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B61ED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WVDWrR73;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxGSGyNE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu1rY1821580
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W1U9Myr1YcerBnoOOXT6FtOfdFaNYJFK5BcJhnGdIKM=; b=WVDWrR73g2ubpw58
	+3j75P0wBq3YjLZGmIx7PVXPFbccvHCF+dg39BwiZNF+rn6HHAariVnTYXI4dkg7
	wA3C+Oh5DhWhZMJvCKDTW2YMvqs5lFj5OyEnYfyhjHz/8Zf/N/KhZHgM12PLzdd9
	mTxXpxJebocHAv2CWyqrCYeZKGKhtNksMjZ3fk9PJZS+pDAkaidyoJZkgRh7ecoB
	urAqT23qrv7mjQZEIpLTcki96Xq6Jr9l6zxmJ4ggzVZodUMS0NTULD/WKza2fpnK
	hB3od8SOkURqGaZ3Nl4jM+uGzy9GGr0pKnmKnpwuLf/4PkqmiSRJfrOiPTx5NNiW
	CdK5qQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s3qb6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:51:47 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95041ca2e02so92012485a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797562307; x=1798167107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W1U9Myr1YcerBnoOOXT6FtOfdFaNYJFK5BcJhnGdIKM=;
        b=UxGSGyNEVyrnC/CW+SS1R9+U5B8yqK2mXLr5MdtC7lknyKhoOpN9w+P+n0J+jgB9IY
         /7QgjbhFfnLdiaTjOQQAg3pubPLlh7U4wAefsGOElolPqDUidp7q1zemWnzkbkqZJ1I5
         4QKU3p3I3BVqItAl+0F+2CoJRWOppONBk8PBVurTtuohPSjyUbLRpkpGZDLQsYUX7s69
         ux5shlSURTYo5xmTmw4aQ4sMNynG7SHIbLRqlxUpyPRKMPT1PXcPBXY0/n6t0zkaXGfZ
         XJpp6mwtKjLoKC1P637wCbb6xpceiIglwazHprmSEVhzjZhBMeJiCA41kdc3ULXfv8cm
         cA1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562307; x=1798167107;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1U9Myr1YcerBnoOOXT6FtOfdFaNYJFK5BcJhnGdIKM=;
        b=Nn1ScvrX98nNCjtL3BsgXL0KNdPAL01aoc5akXP4WwSXYL1Rf47w0kfftqZiNRxK7X
         UBDERun7GvGsJ+/5SLK+zH0qh3xg7rzu0QkA0G+FkPIZk1u6QFqpGsmZrNkE2EiO0kte
         HuVhYlbGm5jOOXx29x84PPjKosvfh5tbwMGrbx6AHfyJgEiAVFa9tiQnqe1BSFu8COZn
         k3sSCKCHpYkKY4Yz4YjLIsWh0Cw6vZ/dkNCCSApyeEfZ0TN/DG0r9r4nITqeCGDijBR7
         Mie7NW83XYFJa8SvLv1XI7EkmNz1dKpoZq8qmxUI5QyvtWXktD63ybbZdRF6XF48F13D
         cDDw==
X-Forwarded-Encrypted: i=1; AL+hErER2v/uJECFzJI9WqEb1K8s/nd25Yz6fBfOdFKcH1u5l223tj2xF1DobMmgjcMcLuYagHzv9efNMKR8MpDN@vger.kernel.org
X-Gm-Message-State: AB4q+uHaQrewMjUYLNimvo4rGkzJGpmJj02kpZaam3caC3ybLISCFz//
	+qUgAhIANMdrf/hcFws1vQM8lfHukYHH7gxB79Q3CNIVv627W3UtnaZamzEzSYiuyHe3ty7aqu/
	ITyiRpj0FZfEKDKVE0PQBm76s/mFWT3JScftHosoStL4itOO+N/Yn+2WHwgOY91mqkuVZ
X-Gm-Gg: AZFdTZfL9Mhbd0o9V7L0irrpFLCB1fZIYGLOjKntJI/2nMSVyKPuXdH5sfIGKiPoB3v
	sXuamPL6/gft0bVollfCWA9nkb3XX2teQ82oqp+4k/D5xf+ZkZ4MarcKeGHAIBHhzwnNyF4rpmE
	KBNHKP0gnsPHVkAsHaEQCy3VV9uP7ogOyscDqpKQmn1pkI/3RCptZlvK76O2ltAJq8i3OWIqmDe
	z8vOKgYaKVAyYylnW7Z6/LgSBUUDn3QEEMZuBfmosG+8+HVmtrSZLGFW3Q7JI0x59c45eGlGWeM
	w3k/zdzqORONer0xe76pOxYw41PzVrHUgsW1To/ayMmSkmmGGjqPWHyWrrzn7nhSJlvtkl9bm4T
	bA+oS82YlhU0L/TJpogvhZMXfk3kxCcN9skAbKEzS8aRh+7c9KXH38+X2cs7vxgq6TjJ+fWJ/tb
	uMrG6LeK9fGjh6fC59joOB+dkDDMk9/28aTREPhMSHlDTIu9E=
X-Received: by 2002:a05:620a:6489:b0:94c:b159:dd2b with SMTP id af79cd13be357-94f13e1cba4mr633426585a.78.1797562306859;
        Thu, 17 Dec 2026 18:51:46 -0800 (PST)
X-Received: by 2002:a05:620a:6489:b0:94c:b159:dd2b with SMTP id af79cd13be357-94f13e1cba4mr633424585a.78.1797562306453;
        Thu, 17 Dec 2026 18:51:46 -0800 (PST)
Received: from [10.111.168.52] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94df6075427sm450552385a.17.2026.12.17.18.51.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:51:45 -0800 (PST)
Message-ID: <7f95b6c8-bab6-4e0f-b9ee-cf628ae6e774@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:51:38 +0800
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
Subject: Re: [PATCH RFC 2/2] media: qcom: camss: tpg: Set entity function
To: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
 <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
 <dafd1ddd-ae10-409f-adac-dd194ee01024@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <dafd1ddd-ae10-409f-adac-dd194ee01024@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: _AcE15w9MuCuTyU_16AKRZZh04qyQNPi
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b249fc3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=_kHwtvTogR8cX-Z_GE8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: _AcE15w9MuCuTyU_16AKRZZh04qyQNPi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX64sFn43ZjiG7
 3xF6jsk2HLe1MLZqa6jZY2L0ZsOLPtfHkYk9pk+qFyZJnO+pIHxcSEBVLXD1j4826mo856/Z2U6
 CeJpATsC/TH9NzCRg0tRLbP8nYDJ4ZTDFvunqvXnLLMAR4a1y5RPupayADoxo3yFh8npRiCvglY
 V+ZDkW9hIa4+bhHzc4dcbDjKL+AX3tMxF8lzWqYH/j3dpZaOzPv9Yy/N5aI4xWWEyRNDieggF72
 vu3ThRG5NZYFg0qfeWW4FbKig23+ED9WiLruXUeY/0022FLi/yvm2hFuZDzVEYHLUNW9Ri7sRU6
 WwQzIvO8xEBMFW8ONQnaqVkbUEHNUd5MhOscLulMxVXvtgymRgJYnnuf6E4357ghGjuqA8IKx/7
 Xf8MkexatbGHgzXYotCkNvm1MW/XTMg0NiKiaXHTZhvXQpD92IAhfb6rSPkrllRtA/TmV/22KEE
 hMTUzSP0GfBsB1+qm9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX5vkJbXUYgM6I
 1RHf8EnMejn1uYmKoZ480ZkNk6eFkJZm5Js0iT5hKMOacb0TwWoSEFF3UfKMHCPEK2kdwh7wvJy
 AY59q/v9UJc0WlKVXudNTKhG1ejbrFw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011


Hi Gjorgji, Loic,
On 12/18/2026 1:26 AM, Gjorgji Rosikopulos (Consultant) wrote:
> Hi Loic,
> 
> On 12/17/2026 12:53 PM, Loic Poulain wrote:
>> The TPG subdevice does not set an entity function, so it is reported as
>> MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN, causing v4l2-compliance to fail the MC
>> information test.
>>
>> Set the entity function to MEDIA_ENT_F_TEST_PATTERN_GEN.
>>
>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/camss/camss-tpg.c | 1 +
>>   1 file changed, 1 insertion(+)
>>
>> diff --git a/drivers/media/platform/qcom/camss/camss-tpg.c b/drivers/media/platform/qcom/camss/camss-tpg.c
>> index 518bc800fd4a..33524e7ab59d 100644
>> --- a/drivers/media/platform/qcom/camss/camss-tpg.c
>> +++ b/drivers/media/platform/qcom/camss/camss-tpg.c
>> @@ -495,6 +495,7 @@ int msm_tpg_register_entity(struct tpg_device *tpg,
>>   
>>   	tpg->pad.flags = MEDIA_PAD_FL_SOURCE;
>>   
>> +	sd->entity.function = MEDIA_ENT_F_TEST_PATTERN_GEN;
>>   	sd->entity.ops = &tpg_media_ops;
>>   	ret = media_entity_pads_init(&sd->entity, 1, &tpg->pad);
>>   	if (ret < 0) {
> 
> This seems right way. But on some generations we have entities like csid which
> have two functions, it  can accept the stream from connected entity or can generate
> test pattern.
> So far test gens were implemented using ctrl framework. So we may need to add this function
> to csid's generations which support test generator.
> 
My understanding is that this series addresses standalone TPG hardware, 
which has no suitable entity function today(CAM_SENSOR doesn't seem 
appropriate since it lacks sensor ctrl).
An entity has a single function describing its primary role. For blocks 
like csid that process pixel data and also embed a test generator, the 
entity should retain its primary processing function, and the generator 
capability can be discovered through V4L2_CID_TEST_PATTERN ctrl, as
sensor drivers already do.

Thanks,
Wenmeng

> ~Gjorgji
> 
>>
> 

