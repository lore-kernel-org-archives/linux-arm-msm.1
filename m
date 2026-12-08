Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737274;
	b=0HiAQtrG3XEGJD1XXWHLCNAmqbrRu67fQUQuRU0ppZqLlT6mPBKMtvAzhANRqQU3BFY+
	 4M5rcOlZGOLx5sNqt5Ur9vjt+TpBnzKhbpPB1IQEQN6grzIgDG1yRdhv6LWbDJKZHt8+9
	 4CfC65RGUv3Jxcv8sfZzycWMB9Xhd/O3smFzsWiiJz5q3mwynSphmVd5ULFoObmgAHnti
	 MZyaXcVGq5NWXqWPVQTGYr0syhGMRS88GgtbaEiTCzXv4rhz3CPsSTTYbL8H6kxXUTEk4
	 qnHYgVsHW2bZnXygl2+7LnfzmWe6IGkh8aTrvGHVG6HTzy2r/jnAsviCF8WJx4GxYTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GDIozKNt5JBnXQNWS6sH7xVigb9R45c6aqCb/xMwYjk=;
	b=IdOPyRR9nhDfFUjxBHiYHl9QahZv+n8Jq/hDtsLfP4lo7mz3WS7XULINSeFHExcPOcT1
	 6forbor0sMsB9a81W26cpbOX3nOYlf9yeuBP9W1LPC64b5xlRz4eR36Z4Ti6hkdIILnw9
	 JKNjCjL6eel7X6ldasXUgKIXXwCKyKMPG00ANZT7Rt02O4b7LRUGkf6KmUQ5i8W4D54MS
	 ouw/QZc20fzEVG9skG2DwHkQZX8vbykjno4UyuOD1wPfYYx0s+X2UQNxpVv1Mgwnu/Gx9
	 WdCUY0cqFcuzrfCIcNu/asVMtD9uiwhx9giarvb62zP18wnX+hX/8LJcgOt9JiFDklg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lM3NBfWC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OIfKMXzH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4A0606A334
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 13:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4A0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lM3NBfWC;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OIfKMXzH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB2UG3650924
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 13:41:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GDIozKNt5JBnXQNWS6sH7xVigb9R45c6aqCb/xMwYjk=; b=lM3NBfWCSiXQN1Og
	KvowW3YMqaKkK1UCvt2F3/FVixGsV3mQTxEVlEEL12/9DB398LK4pCb/Ulx4WT3y
	9FM/+ODZTQjWomaIs/a7aSK3dWLnn9U7e7GD2858PlxUrPQfFsp+J5HaTo9QbBYE
	9SaVodqOqxbWRDiYVPeg0/6wRnsmPAE1dmFSfK2WpSU2iILXp01wTMj+JMKblxvl
	RoSJhvvNTm5zpcFBRWI811UWkQde5hLPwv7c+zO9sYBlOvp+OXsea7Q1ZFGV0EDR
	VAloo4oLnNWp0NFgqpXoN2oriKcZ7S1Y+meFQLbKPyBGKIcs9N/JGsO9eaaBMOji
	WdT8FQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jej2j06w4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 13:41:12 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso1666274b3a.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737272; x=1797342072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GDIozKNt5JBnXQNWS6sH7xVigb9R45c6aqCb/xMwYjk=;
        b=OIfKMXzHYnb/7WLh8QuyD1NoTD9Ct6HRaTh9zlqx0s7rZpGCDnoO3lk+FgRGSA88oO
         4pNGzZCsCNAr8qgBc7XkbRl/MjkE0Lv3N/Iibiea7wVIPeSZtgqE/TryypXVaWn4M6+B
         7Ana1LqwPaeSXXKWDy8t2vcdVH2sGXITEIlqPNv2nEefmmrXHprcG+rSfPa4EuKncKlh
         fbAmJzl8nSU3s/C4iEIJg2rE/zl9MRimelINPQYLnGtHgK3PFGFiRza+LJR3v/XmZmKB
         g+TeEznCOHOmIkkJ4qANtj/AxpDYJkOch+5dh7cGEDgqZqVoK3MaKBq8nPsJA7LDcdA3
         cc2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737272; x=1797342072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GDIozKNt5JBnXQNWS6sH7xVigb9R45c6aqCb/xMwYjk=;
        b=vMFpYZFV5z36EYmLCvp1uFTbWRtaLo5oucqNlIlvSYrQoBAAgKlH96AwqIx7gfGPcX
         l143r7lQisxTS/eXDxh0XMBvLLaJsDyZwb2uxi1zr3KCe8Hi52nF/kxT1pkEbbx0Q3zh
         czWRxs6bohfZmpUrATuJwuqw3K0zk3ksuG0MzlRvH3oVEu7t2VzoFhI7VlDtyW+rEY+O
         gp4VqsNviJkNP7uvVRMr5JUBEBV7DFXyoHQGDFNgifDD/lL5InYcft1Py9eev/hEUidN
         xFg8KmzxF2QhSTUVjwm/dXJ9L20LaPd/G2aJjs46rWT2vRzxtJczX7mZKiA9VJm6rXU/
         JGaw==
X-Gm-Message-State: APuU4Z+0GJZGK+vZD3LdsZDvlG3H1DCYvjskmoKkdCssbIrb3Vls/uk1
	p754Y79Aq5S+m0ARc7lFPMNzBJlrDfNkxHTzkM9TBzSTPKoRyjABO576KT2PeNB5TlmzMxZs9E7
	vPAksC2dDlJdonhwG2So8M+EG/JIfoCR9+eoTjHKJ5mFHanoevXZphQbaXTMOQ1yG18To
X-Gm-Gg: AZFdTZchBNkLuDofjf5HAHy8VCkCvRqA91O70hM+dVKDkdLI9CV5+EjfzIi73/GDQL3
	dmh2OlcMZQbSNDmHsHiVYFcgvaClB+aUuRx1KjQao3terl4IZZEckCzMsWcDpZeargELfUZ7iRv
	wTPKSM8MgvRhllLsA1H13rEf/2HelXlR8Xotc1slsLkXZnU05VoKtBnN7C9AklUx1rPEYM3+ar7
	G6a4m/o82ea0yAp+ea7BaSMGmBazhMdc9rd3RNeN/tbQ3ikw0axOujDijeXfFV/ev88NWVis/ZM
	RRUr7VO/zab4VfJUaPfAuQLniv8WEjbXdxpSUNgV9937hCRLHY952Ps59FT/te2B/5qlwHT9F3L
	hg/6VOPb36Oq3qoPjojf0FVE7WtTLpFvX/PEG0/oE1P81M3kmuiAMpWu7OSqbJZH1b5frSKLRBn
	yCiDJEWkj3dqXsRRpohdWp2h9tyy/dfIdy4aagyH/4Diz9LaIBq0L7QfgYVpc1csJN
X-Received: by 2002:a05:6a00:4409:b0:89f:c71e:abb3 with SMTP id d2e1a72fcca58-8de2eeaadabmr10932085b3a.50.1796737271860;
        Tue, 08 Dec 2026 05:41:11 -0800 (PST)
X-Received: by 2002:a05:6a00:4409:b0:89f:c71e:abb3 with SMTP id d2e1a72fcca58-8de2eeaadabmr10932063b3a.50.1796737271375;
        Tue, 08 Dec 2026 05:41:11 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1aef606bdsm3784825b3a.26.2026.12.08.05.41.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:41:11 -0800 (PST)
Message-ID: <2f6d1a9c-2957-4c03-a57d-926aeafc7ecb@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 19:11:08 +0530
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
Subject: Re: [PATCH v3 0/2] Add the PM suspend/resume callbacks for qmp phys
To: Prashanth K <prashanth.k@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
References: <f0743b59-f782-4913-83c3-1bf51b97de5e@oss.qualcomm.com>
 <20261203054827.511437-1-prashanth.k@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261203054827.511437-1-prashanth.k@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -d0i5ii-Uq1FR16__as-Ep-Cs3sEYcXe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX7XcM0QK9Ucpn
 RxGMquTS6SAG7Mi9t/AMfq4SXk8JnNdCGJXZx/XQ3PbERlSCYrJnAfvHJrsV9QhznqkCQuhjwru
 wTFilwo1o4kpRePyY6IL0cSb+uiJEtoSQJ7KRHbThuxMy8BRIEsvhWpaaOKKb2+WYQaDwRaTu+8
 nMzvylqjdOiZ2tl3l4CxRHbFkHYpALL2aRZJ/HxePKS0CotsnSEBuD/DF1Mdxc7NxU2p1PbeoM+
 oPBud3CMuB0q95rPfA4dq9Lpd12NUcFICm8UZ2UWZz9kaSHuKG6lfXiW3OjcHM4tf1joqifaD7v
 uEgmMXSRMWlBfSyfjY/b5ZWzBCnL2xGQJXQQzjZravvOJlvF51ITlhVLz7UqFp5cAr6KV/4eu1M
 9vWPg+NajXOKGTQLNktQCS96Sl7XAFl+b5Whvn9gr5QYCGmnbVVnL3Z4Uj09FY3FkCPQ09yzO/Y
 tQF/PKy2lgg8qD7KaPA==
X-Authority-Analysis: v=2.4 cv=XI+l2ghE c=1 sm=1 tr=0 ts=6b1808f8 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=k5yTPvRKsdKiV_FTsa4A:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: -d0i5ii-Uq1FR16__as-Ep-Cs3sEYcXe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX4pQisu7kwViv
 +ND3j4gSqR+ucwNNtFU/pTfyjhaNOjkIuB8OJduucoIINw8AQ+Qs9OuJqmXJ5v9IXSPVTAZsgXT
 ps68EYXpx/U6MZpl5eEDZU5y8GjI71E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

On 12/3/2026 11:18 AM, Prashanth K wrote:
>> Seeing a crash during resume with this patch on Glymur CRD, can you
>> share how did you test this?
>> With this series applied as well I can see the same crash.
>> https://lore.kernel.org/all/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com/
> 
> I have few patches from DWC3 present in my tree, one crash that I
> encountered was fixed using this patch
> 
> https://lore.kernel.org/all/20261202100815.3144017-1-prashanth.k@oss.qualcomm.com/
> 
> Can you share more details of the crash? Is it caused by this series?
> 
> On a side note, please keep the person in either cc or to, so that its easy to reply.

I've RCA'd the crash, this series does not cause the mentioned crash.
Tested on Glymur-CRD
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
