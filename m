Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333081;
	b=jbvEZfhLv4NcFXQFOZvPPprYqyyoRrWlGfodKNkMXerREtWw9fmpPmlGvjSmlIEKK1c1
	 f8rjTaefB04/+rNt3XZ7YG8cYNTH8iOEQYIZmVU0nydXFQiaAXk/ho2zGyKlVi1kVjqSc
	 sJXPttOkpU0+8/8ZNbTPSFl6sJV15qnNeBeBRvvG/yw7suQwejjnEaY1rQHSkLxGvmLsR
	 Kj8ACslDmsm5X4gFHPXCiA/p41xf0qQHphu6so0i27GHnTokq6K9y2V3aiP0pW7LjZfI8
	 5nymSdpXAahhNvOPcIebVe5uUeWaGC0NVX5JTGyTWiiYmYOA/i9SQL7hZBMAIvY3PFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=;
	b=h8MsEwiCbwiy/xtXv+rV1U2QKb2NG50LOxqQ+UUPyyzrBGyDadTqNEaydGeBNz7kiI+6
	 wBeLb0WH2b0LJ09xNG6GMSUHWAmLZd/1z52whQv9hu4laxcZVw0Kn7nMnWBhEddXueFGO
	 BHGwHGeWExR5Bt+Kfb8A/jPCYkjixy/Cz/Lb483kvhs5NQI1G57TS9EermKLvF3Lo0saj
	 deuFV+MCbIaxuU+1qMbcuQ7vIA/ApAj+YXjrNecZsBgMJ8XKOwGINfc9wQdIFAk1EMpY7
	 KKPjw/lvyqlcMpWV4tS+XVl1jD4HLTHrLCBCobY/oVhzCD93ctoQs9xfgn/NWyLbOXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i7djUcy9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a5CIqi7V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C33606A322
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C33606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i7djUcy9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a5CIqi7V
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9JN8w726508
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:11:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=; b=i7djUcy9EXanCtKZ
	0kkkKTkjuJLEuLsTi3pjLPSkCNCE8mF6jng+o6LTGkHxQXHsHryox4VUoddtdEr3
	5rLesD9fc4ZQHd2w4lZ62+QcJhkBj/kU7iBfBOcffPnCKMyWmw6oHpFRuXUXhKNI
	pStlsW7aa3w/pp10IBP/FEpuGCkhmRIeOFiga9TiOoqV7adhfjUqVHA24LHjPGxk
	XPqEqKwb36wvT8tWc9NRnaWdCzUh5xTxwUWZHmCP6KdgvY8b1k0lXwGxi+7zhBWB
	AA0TwkWNVCFoG7FwezRWHAeRU2oPze4NaL/88xlPg68DT4aIwKTfE2vOFIUCN9K/
	TXeRfQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtdce-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:11:19 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f5dd405cbso1499711cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333079; x=1797937879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=;
        b=a5CIqi7VdgiFiaXxxXvvIHVxe0oZ1uy6udQfxj5JDmuBh4CKjqu7vE5tyXYNuL3rbq
         vz0w6Q0NF40q9uAsNVae1fCoHqwr4ELG9JPZbD/vQ8eRJcktdk4XpcyDwjCQdnGNQF4q
         lG+oOnBDH+QW+tG3XBBdsdWXJGL+fRTx3gmYL7PqqPd4ALxJfJefHGeuX1wT74GiUGrQ
         peTdyfRLl9HibtUaaWsS3uwrOZsK6AXz3JeFK4a727oO0GXsMdkI1X7O+fxAIaN/AXHh
         eSKYXu0nGC3Y7oCahmFUPqU6zsT0xkTxAfmq/rkN3oKcx6Ps0a5FYBDIH7VZRblfjrKT
         efww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333079; x=1797937879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1uD/oHwTq4zjPLqXtppbgwSgCz6Y/EVjgpEGxm4zk4=;
        b=tN/GFyZ909/IZyNR98/pYYEB4mGcKQ/SfpxWxlPd/jhR4cqKfolOFpYiK+sx0Oa7b7
         vs4vS3aY+4cGWaJS4m0OxvPNG5/XfB8C+Qabhg6GHbXb56ayYDwe8U43hkWNuebeL6RA
         JgqsqB9+2+qkd7RJiDNflVt7JEyx1KLRtuIiL5GThzBnxDk2HooBmGRqaOGfZf2/LWdF
         X/d5UizBMMCBkuNirDug3bjsan7kHAIC76nPRDedWRozMcXP9jokxO5rkitBgP8K++zq
         HW63g9oB5wvTFSjnmdx7bF0S+AK4Fk1HQvM5k1ITJBGFXRErRrzXdW2k1jjJAObUzeBc
         WJaA==
X-Forwarded-Encrypted: i=1; AL+hErFX2uV6Kk3zzVYlIF0NKjoSEf7TzDhjV6ixIapc9ooUa7LpaGwEWQ4xaxUBtzf53bA65vpASRwaoq7KeTyJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGTOXT9cCw0muxFFkf95XuUgymqGLTzBzw/36rbvWJMzFTONspA
	YHjfH2focWLTbKboqOwUHolBuNHTzL274FqpFaJwO1B0E/2a9z6+dYgCOc530MLkIpmioybVca/
	ehQ6zG21vyK0mc+/l48mnK1XzMlw2b7XxwG9Q6MAyq2hoFbU9aCKjT8tXMpqR15gUk4SN
X-Gm-Gg: AZFdTZdpp6352Pbub+lCUhTQq7LqzUxuWvm7Dz97eZPmGg1ZI79yKEbgED8jBsi6yUv
	oZDd2LEEj/fVNU7GYVQBOvQNY+7cjLu/Gn9ildx7lKfjEhN/W6EGD2MTbOEn8OL1ph3wVYlrv3s
	MRSRJ/Cl4JFLN+S1y/wwnD3x1pAfVz7+7PHNHPoIS40Ea87JWT3EQkFld4eVn6ApX2XuzTAyA48
	FKbgCKyrv0p/2fUBG8ySlmC+LNRZX4sAqW/sMu0NA1iHpYMvpByTHSv+hDd8QteD21arypYP+On
	75nrcmjn0Cdb7eKmVGixlUxzB1tu/d5+cGb6l6C45bp1qV+yUADQbcxPBixaHXHKM2jCS/cJxTt
	0CpsyGlDlVSgft0+nBN8it2EgRZAtzPfKa7u5PwOAcPhQHMmAYQBIGoKTwqF5PSz+We1Rl+8=
X-Received: by 2002:a05:6214:acc:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-92423b55f8bmr44106526d6.4.1797333078729;
        Tue, 15 Dec 2026 03:11:18 -0800 (PST)
X-Received: by 2002:a05:6214:acc:b0:921:11d5:cb93 with SMTP id 6a1803df08f44-92423b55f8bmr44105846d6.4.1797333078199;
        Tue, 15 Dec 2026 03:11:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8060f8c32sm581903a12.28.2026.12.15.03.11.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:11:16 -0800 (PST)
Message-ID: <9867a6b8-7217-4625-8699-31055a4efb4d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:11:14 +0100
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
Subject: Re: [PATCH v2] usb: typec: mux: ps883x: Clear the connection status
 after power-up
To: =?UTF-8?B?UmFtw7NuIEplc8O6cyBNaXJhbmRh?= <ramonjesusmiranda@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        Josh Pozzolo <sweatshopking@gmail.com>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261212211059.95984-1-ramonjesusmiranda@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261212211059.95984-1-ramonjesusmiranda@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX67dkX1cdVJjF
 HXCKuo/2dpw8ShDy4GflaoM2VKchL8AlWSBLhWtjHh+ylYdBH7IzOjVNTEBOeN1RyqdrX2tuLbv
 C4gBV0j5ETmNW2ZN625dd2dMwrSAsZhbbkWhHXv7Xq+Uc7ItN3KHy0nR1YP3Bzg+kHzc4EivRPm
 yx/aJehcgezyo7LX1OdxavaCyyMGooYFJFS5tbKlnyVMsCqMN0PoRu+hTPjMLMb1WCoCAPldciz
 PLNSaiGwsLO9xg0zCqPUd16ELirlEp9NFij8PvAH3fl8Ln1GFsgGO4Vihc4U2LGJ2EQabXPB8zA
 dVugFZ5XQr4JrDF75H0qWZnzijIN2+LBhRK9m3ih75ekVzjMpYkUbxTmoEKqiQc5La87YJO17ax
 ozkS+dlUfFeHEhwWZkjdNUCECuLisfhGAeAiKde3JplOfcOnU97MgLbd6f4X4QZPxbHfZM9s+m5
 3Fp8QXcJgI9t6avKh9A==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b212057 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=pGLkceISAAAA:8 a=qIHr-xOVDqqNRcy4wPIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: BEAsjkiDN8lXPTNtCdF1hK8M-Kfqjgr8
X-Proofpoint-GUID: BEAsjkiDN8lXPTNtCdF1hK8M-Kfqjgr8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX48v3bJ9qAt2s
 PvML/CwvevfxZjtgzE7H57P2O9GuV4zErtUweeB2W/xuRF/EGsdVnpjIPPDfQK9ypjqTU2kZkzM
 ppMyvL4xGyBCezHakDQDcJzeMBYQJBk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150044

On 12/12/26 10:10 PM, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> Since the retimer is powered off while nothing is connected, it gets its
> final configuration right after power-up. On a Surface Pro 11, a USB 3
> device plugged in with the reversed orientation is then not detected at
> all. The normal orientation works.

Do you get a pmic_glink orientation and mode event beforehand?

Konrad
