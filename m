Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506540;
	b=oFrLQX2wFsejwei83T/SnazQmDGYTg5qHF2w/VuiiYsNvJ3BDUA7wPHFKyBTGmeTkYPW
	 FHY83dTA+pOSBwNJs2SoYQBqZDCCgKDd08XFjIfFJHC0ZucU5Umoera4QUEnYRjX3FD5M
	 9kyfMDPvmPDQQuO8PeIGV9dXqQ0S9R5VyueqXhhmhucY6whjRz0I0OhQVklBZzi34M9wy
	 kQIjxeYncBPbPAqhTlE+F+oL4lefwfofqY293kiiqT0CvkT4Gf0zHu6UoOuw2t2EG4C2h
	 9j8/UGXWjoeRV/IvuosGjKPW2dwqT86BiQz9Od+O6H8bttfn562pMtHb84p6tHNT6Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=;
	b=fn3ugax0EZUbpw7RSSTiKwljx52f4J89vIvIQY7ZK+INtlBxBhLIPloubpSmPj1LXZea
	 dxLO3f5m/dInKaQzR5YO4BSKsUgML9Js41c7Wz49GMC11h7LwoYNV7UfmH2rKkbzhE37c
	 SqQCHW9Fxj8UjCRcrRSATXLWEKX3WtFzQ1AY8yfBOekW+kHkvcPczZQDuaC1kfJxvcdeW
	 BUHtiOs8XTtiECc/yy2M87zv4lvTe4j/dLWdZjwMuHse6oOs6OJPwJLMYAxf451YFG/H8
	 X4vhJjQLXgBTp0rKurcdaqDMLuAWOQa+P8VSCDz0ku1m+8n6ejeevsgux+cbA7wTj0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BiXF//Yg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduXaqB2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8B9606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE8B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiXF//Yg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduXaqB2
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBB3Jw3252548
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:22:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=; b=BiXF//YgCtQ21XBv
	hUPaf9NeftAodTmfzuE1xJflEWPZZi2MVOcgcyAMc4wBPVF7+HwLA0/rfy4w0erW
	NoSfNbJSK5XKQfNiCxhW3E+I3e/DMUfV5aBqNHJ86bn6MJR+kP44Ls0CA+/Ng0LJ
	Lp3qGpGT1bBQ44sZw/wwRjqBplVkj5LKl7cJhHOlO1yOVe8hEwCxmY++OvaBP78Y
	3CK1BwC3pQ7gQyDnw2xDEPJKPBr8fuTFv0VTk6MkYugFQf9qL1T5Db7P+ColYpm4
	NTAHpsWiocfZkGtt+GwCtzxvxCBnhQOmuxDOaXvYbLwhF08j7qR2e5gRjm61lR3F
	BzGHpA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0ygxev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:22:19 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso698360a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506538; x=1798111338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=;
        b=EduXaqB2Y2CzHNiS4hYFVx7Nz/82k7VAjJFGi5UlLtj5SRtZSbv5FXHfY/ZM53oGro
         4nOeOeXjKsg5jq+ZkR1aEI3Da9kZA65BYnw3vCx/RJh6Qf5UO8YhmakLhAMDAN7h1DNV
         89iBxW52GO1qUHEk1wplf4Nmz1lO6jMO+SDdg1kdxwZqGFUla1ZLYnnd45RcZ0/lTN+5
         J4JOxzvaAswgKn/uP2TgVWv8qFsVE2fH0wmfbN8L6fddO9qbF44HXUr/Z5foH/VyM4X8
         haFPhyBCruZZg8JLtTq3mCIRHMudtJVb1S4P4XgPd480Ny6GeC7qTeXvk/Sx+/qmyyb8
         KaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506538; x=1798111338;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=;
        b=2YDPrsTTLvoBadC1qOkrCLwBKc4m/Vaz+K7/jTedNM7FqvscYB4afeJPMMQkh3/nnP
         rrMsadJMx5eCrbe6y/UTnFYDAtjZ47OHjmE/TgJRekydLaZkfqVD9HJlm5OB87IV2PjI
         wbGySnvDpm3Mun0zp0XSGS42pVH2Pn2+Fh1dugXfg5fpaZWlX4qz+7nTckrV7Y9cMTkt
         Mg5pJAdU7S6diEhJ+uJ1pi/84Wq4LRtqQjI7bHTBQ3UY+EpQHqsxpppPHNDPCIx/xi48
         tj+AUt8wahp9pcRn2yUQkW2xf+y9O4+l9agNnH4roDkL1ZIlbSaUDICPddQZBZSp/nFx
         Rbrg==
X-Forwarded-Encrypted: i=1; AL+hErHbusPvRgIZ++cDIO5v0eip3rb2gyGENLNPn9Tbqe6U/tDpvvmmf6hN7GpgZ0JrbHZKQXZlgmSfez4yTKwQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEpahq6k9+WU255yQCIc+4xLET0ATdQ8ZHbOmb1tWIwGutFsjjl
	JvXeGk6g3yIGJQJJ9MOZ9JC6qNwA/NudLW/JJOIQY8plT/ZMJOj7cCk//PJ+oqeWG4cx9461LPa
	PCWiLr6fWIyqicT4o9b43/oXr9Xx89FMRsIHl0PbSwpjuHIo029Ne/JZohZEHoGmt9is8
X-Gm-Gg: AZFdTZe6yQ09Y46pBzrpYq3fQ9F3U/8E5vFd9l4/uyCAvh26PGf3kcApRzdfLrNtT2P
	nf3EITKuUw2FwSSf4G6MUNSsVy7fTv2QzMcEIWK2wfWaaBgZm2xlaQ7Gb0DJ+SAtP4KaUmTTWyH
	Db5PIGk2dpJn2F0fX0vIV6rptp7EeJ0WfEh8Rde2uFyAA03RrVUhe6Ok1cFQxHy6yx8+DAO+kzg
	9j7At4Fd77SqeNQeETt+E3LTFyNdDbM7zQ+HtVYtRy/mBgCJInIVeAtFaz4TBVresAnEgQZvHOH
	EPIxmSoyofqNZvrwnMZNE7VxzL8c5SneIa8uU3RoSEl5QQbNlTi4YwHnSA389XnGUVAnXZurTXj
	r9yQg6vz4R2pxvyEYx5wCJ81cooAN6m6mFv0BKKmaiEq6bE0gWxWke0Vd3eRkrDEOTvTlA8kDfd
	/4zIi1u7uCDbYw
X-Received: by 2002:a17:90b:50:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b97013ddc8mr1353952a91.18.1797506538393;
        Thu, 17 Dec 2026 03:22:18 -0800 (PST)
X-Received: by 2002:a17:90b:50:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b97013ddc8mr1353938a91.18.1797506537893;
        Thu, 17 Dec 2026 03:22:17 -0800 (PST)
Received: from [172.16.156.216] ([106.192.238.143])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm16082959a91.5.2026.12.17.03.22.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:22:17 -0800 (PST)
Message-ID: <0bd3f995-6a9b-46fe-80d8-805ec6fbbc28@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:11 +0530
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
Subject: Re: [PATCH v5 0/4] Add Glymur OOBMSS support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
 <3fc2b7c0-0e5e-4c99-b592-9dbf91028c94@oss.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <3fc2b7c0-0e5e-4c99-b592-9dbf91028c94@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23c5eb cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=34DJf/1Gc890QmEutP7dog==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QH5xXLB-KVDpLDTo57cA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX+kFPI64h1b1V
 ppuN9OFloewrsLVJ3adtt3Q6reJ+L4r+2xt90AXrif0RsZC3LlOIo4uCG0udd5vo921l+P4ipo2
 gGZJqQchOIvVf4dJQrFa8EEUuJy+sfQ=
X-Proofpoint-ORIG-GUID: SPfD8zc7Rp6SQyPoi-zBhe0DdVXyJE6Y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXyWGISalqmbwi
 GqvfLjGKqnDaroxyrR8AAjyB1XlcdwE8/Fmt76i7yPwSbDjjPOQdBwcZxTJkTAqI645yfT87Vj7
 B4VYApWlxWDujasAYhfBi6fsi5CrP2yeU2nN7WqjrJwgFZtk9aPlu6h+lIYcsTMg0MTuTo9edGO
 eD5QZ5FutaoqSa5IIBhl44aeOIS21jvWP1l5DcEj4FfJErT9HUD81cqwGP1s6x3zNFfQ5c3gxft
 UiOQ3kKmKqTniyeuucD1Iti2eMlX2/OH0yS9b8jL9tuaJEc4eWDELU0FGtX+FsCIWaN8jog1My1
 WhnKweLbmUThCBQCLlnxyRnbAJ+tPG7ApOodpttV+0mmnbUMeLN62f4XLrG5o57JWGmTikUf3Ku
 UDAywyybY3mKDJIKKTwFHe5tA5xF2QpHZUNttto0WB2hgzN9rh6wBBAoK9l9TMunyNG/+pkg1Hk
 NN8KJYi4gjXDg28jFtQ==
X-Proofpoint-GUID: SPfD8zc7Rp6SQyPoi-zBhe0DdVXyJE6Y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045



On 12/16/2026 8:55 PM, Konrad Dybcio wrote:
> On 12/14/26 2:10 PM, Anvesh Jain P wrote:
>> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
>> processor and consists of two Zephyr subsystems:
>>
>> +----------------------------------------------------------+
>> |                         OOBMSS                           |
>> |                                                          |
>> |  +------------------------+  +------------------------+  |
>> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
>> |  | Primary processor      |  | Auxiliary processor    |  |
>> |  | Primary image and DTB  |  | Secondary image and DTB|  |
>> |  +------------------------+  +------------------------+  |
>> +----------------------------------------------------------+
>>
>> The primary processor is the Out-of-Band Trusted Execution Environment
>> (OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
>> that depends on the primary processor and cannot function independently.
> 
> I was thinking, can we reuse Shawn's work here and just plumb
> the driver data in?
> 
> https://lore.kernel.org/linux-arm-msm/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
> 
> Konrad

Thanks, Konrad. Shawn’s series coordinates separate remoteproc
instances. OOB-TEE and OOB-NS share one remoteproc control path and SMEM
interface, so splitting them would need extra handling for those shared
resources. I think keeping them under one remoteproc with separate PAS
IDs is a better fit.

-- 
Best Regards,
Anvesh

