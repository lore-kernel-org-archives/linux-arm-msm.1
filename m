Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131923;
	b=f0BsPnxGITKXTwkZMBQHnmf3mlk0ogpzwHnAiS+bJTLn69ZYJOdk0U/kfkuGEhJz/56x
	 Cbd4FQ3Ag/sLC/Q8tDipvg/Ik/jFlkBOUH3cli60NW/IFMjNlAi3EzLNlgQ/hW4zQ4Og3
	 b6/fW6EMolnK0AMC8gzX/csQtUqq3jfGNTrQxK2HWKVD/DeY+1OVyqnwwFw7drmGsJMvc
	 Gs55GyY82Ds5xEP6C7+e7VW71u/ujL4rzEwiwpDeP1r6GBxtUmoky6h0W/Zy/RaHGOTJQ
	 nHz3XZVxo7VPyh5we3WS8FfaQDDZyycY/RgTFcJefiVBWzyr2vuf1Xc6moQdzh+FiYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=;
	b=xf/f6PuzpgObP9vZTswwuFzoFZ9ZMdIZRHLsA4Ya/cCPxS3fzOHNnMp0xJyYVsi/lD6Y
	 mNraYXi0784QhsAyNp+WAAFJrhfNenwWMFSZ3FnvBH4LOdFv39RmRp730OkP2Dn2L7UTV
	 5i4U3fdDKlUJvLoZXu58Qk92FNmInYPxRUHuVJggGTFrKnqmfxvz90fMQm8vXnMogsnAe
	 fymnxIL3LbCEnw4tM69zXfONYMZtONEX60S+MArk9a7+IypxvUbGIdOpRH/AN6MdtASd0
	 JtK10d6kz+SZft5UKM+T/ko7+PKYD3nGCaFO6KTlTLY3UqvpmKOiOX3EjjnH15OxT8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqfTF6W2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKgTss2P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CB6606A32E
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3CB6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqfTF6W2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GKgTss2P
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D2NkW1444167
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 13:32:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=; b=oqfTF6W22nKuUabR
	I/3/5+PG5oRcd/Wl9zU5/f36Ih6ddReXWUPqAeQTDwEWwBNztgEfszUOwcCQF0jG
	BJDRTM4OJXPVt6imk7ariMJh/nuJF8A/isQ/tCdDGxbFcWmqSzAGFTqL1HKTuXhY
	9U5c6/9mc1SwrxG3uiDa1LlYcxMUTqjNXqs9qDHZeJMES8VbL8MetIoajVkNKKiH
	f3Mpe8whaIsQ8frY8bzP+zcGmJ2tM0K+WiTpyuKS2zrgtHEcoWkKg3nGjLD3oGK9
	XXY16gFbayJ6s9rsP88m4LjnIZbyF0udXg50yn/WSBl0uni72Rq2dQnikyWcGFcO
	8UHAtQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg96jq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:32:01 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so4309163a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131921; x=1796736721; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=;
        b=GKgTss2PpbDE8JN4AqWsFqFCAVKO5DPPSJwzwRb2mTuz4r9ZUDozoOqyJSOLh3WDBN
         wWuo1+Q/B0F3gCc0UM/zxpg4h11JU8B9D080LeOzaFooWnXdCRXVBXFqAokyxFG1+ofd
         69FnJkGSJrsZ9isC91jS6l2qD+NmPXxbCK4UTjCZ7WpM+YjEqXNPuEUNHLOb6eX5AmEt
         ey6bWds3he+/JMBeZTbZVa1xme3IQ1bphJwbbvqDIKKRgurMYu3RRdCU9oglijjhjZyS
         exU6h5Ki1Lnat0rMmbVejGeeptKsTalmgYMnHhcdi5xq2VWr3JLKIKKCDY7lb7gMZ3Ll
         vH7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131921; x=1796736721;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q8l5fDwyxpbVDMuIvTFxE8vm4p99OvGRsyYfG85z0dE=;
        b=MzQs5rp60LMrmXUynyzy83SRVCj+SpFoYNVfKUFkonM4PQeW1QMcsiLwx8sAPHah9U
         Mmm22MuhIziu5gq0rQ0Uvdjb7AirF3CMwfghHqC9ZaTL7J7/UWDOceoYfLVvQVRMgZ2v
         DBK60zun7Is2A7FYY5rpiLYqsBzlFLysspArtzsSU2pppQ6v30FImfdAQABx/xU4EL2y
         wYbwnafo4VHASBynpdkfHq6MRhJOeLH5zZM0qm9mTnHMzBJ886+brEyJB/lWvNUnORMH
         hDSbgeVfyptF9eoKcPsAImTTy/IZvOZeXdHogUg9ypw9RhNzmAR3HMJz6Ep+NJRhCb/+
         /JKw==
X-Forwarded-Encrypted: i=1; AL+hErGZMdLPB3ZVPzgUYVxy74N1H50CahA9UhVU0pdosd9svU6+p9PcZ4Hfqje8ZXdfLwOA1XrjR00IRcE8Y623@vger.kernel.org
X-Gm-Message-State: APuU4Z92BRV0ckP74dV7jaas7mvpas+kqrKhrX8lFWyaty2Usubs22HN
	Gb0Nzz3GRlPcP7mPwZWfILyPgy3A6Fx4ZLLaWZtrsyBm6mQuXWXYrh9WxaxB+OYZp4E6T6Osh20
	gqc4BAJHbw0AfzJ9UJsunC0HQEvMbl7T81LKzcP8LFLOfP1Ap3FYbpOMZgCreNuu5WM3j
X-Gm-Gg: AZFdTZd6MpKSyNfBKBwac2OGSnzMxxS0VGGiAfTaYPj151Dgk1Zb0xgiExZjo54YZQq
	YMP8aCCUs/0VrYkEVQODbLHgj71qOYMB9scmsTb6ODnqtji5hHqkk092b8+4Ykx8uXImO7UyVbq
	kmgNRE5A1i0zVLPlSPwjCtUPx3SKXeGi/2vwnCvtBu/AHSpprRO+P5lxL0l6BRCEXwdb6brIJfz
	bbBTRsoc+XOy27EXkivLZml+IuGxvMjfuzN2bVSVwyykbi1HLamitYIyobUxDzdTymEfeA9fJph
	2RHrCFBlHG99OmRyaj1jhOZYHtm31wNPSwcVmWWwZTyzUW18ihF9ukydgl1QNrT9Pbwi5k06nj8
	KU6d0MOURua6dd1z29kCi5IafwtJV0cLpy+Fj41B+/1N/w/6hBFg0JVtO089TqZy8h5LPVyUX5q
	Gnu2lpDFP0cKxi1bpGVBBb/YrcB59+orbN53YgEFzqu5HcaGlry4zsSlLpvma6eFkq
X-Received: by 2002:a17:90b:4ec4:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b41c8fe3b0mr37451209a91.21.1796131920550;
        Tue, 01 Dec 2026 05:32:00 -0800 (PST)
X-Received: by 2002:a17:90b:4ec4:b0:3ac:adce:60be with SMTP id 98e67ed59e1d1-3b41c8fe3b0mr37451173a91.21.1796131920002;
        Tue, 01 Dec 2026 05:32:00 -0800 (PST)
Received: from [10.79.116.36] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm64634742a91.8.2026.12.01.05.31.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:31:59 -0800 (PST)
Message-ID: <bdbccc0f-36d8-4718-bfa9-b30d2fc2f677@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 19:01:53 +0530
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
Subject: Re: [PATCH 1/2] dt-bindings: pinctrl: qcom: Add qcom,remote-owned for
 ownership update
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Prasad Sodagudi <quic_psodagud@quicinc.com>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-egpio_fix-v1-0-569d220a4748@oss.qualcomm.com>
 <20261106-egpio_fix-v1-1-569d220a4748@oss.qualcomm.com>
 <20261110-modest-significant-ostrich-8dd408@quoll>
 <396403af-1505-44b7-bf21-8c656c64c936@oss.qualcomm.com>
 <a2683841-a169-4cba-81fa-823553f37159@kernel.org>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <a2683841-a169-4cba-81fa-823553f37159@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: oQ3hRJHBQ3mzFC3_qigq9TNbVGiBPcvp
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0ecc51 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NxW8KAUiZOn2nuxzJNcA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX8eAMt9rFjw0X
 pI1xHOOu+YN6+yCe7KqU1FJtf4bau3X1kcFNUaGRRVL2Eyrs8qhVUqq4qV2vCu0eUB7pMSSgZxB
 WNNPjq24KcoBTTYE975cH09S8cR1FYUncVC+bXbnCaD1X7QWs5vmm1BSFj5fBmhBpaCgDYqwh+5
 RVIEq1KkPA/Ge7t1BF4KcWp+c6b2MIAuRUIya2FAR7Elot/g2jeG0c1DWMqJxZPsP6zskHwLnFI
 pDct7FYN+xwjuf47hXFQBkponWDJinXorJ/g4vXxi3Ql1RUTWZq33iOG3ysx/UyQdZAsc7QJDFT
 qatYJ0CI7Dbmd/4Rvp6gE4DFoPPcuYJ2QMGRejTYMPyXW2o9hUWc5eWbF5iyOIMInFbyRWggr1Z
 o4k4cfG36Z9Byp92GcOChG/vC7cRURiJ50og47K3+st5Y8DZkHMdanrtkcXQV5T862DimggACi8
 +pvDanOnoS2rdbT4hxQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXyCVLVacJshNa
 4rkH3znkp17ayk4TZlqCr3UP2pPW2snjYGjto0P14zgTlUoY9fIXRKi0K9wKxeSuOZyT5RuIcVC
 TZq8qFZP3DWRQhhOAog3+c8+a67Covk=
X-Proofpoint-GUID: oQ3hRJHBQ3mzFC3_qigq9TNbVGiBPcvp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 11/25/2026 8:02 PM, Krzysztof Kozlowski wrote:
> On 25/11/2026 12:35, Pankaj Patil wrote:
>> On 11/10/2026 6:58 PM, Krzysztof Kozlowski wrote:
>>> On Fri, Nov 06, 2026 at 01:29:41PM +0530, Pankaj Patil wrote:
>>>> Add "qcom,remote-owned" boolean flag for egpio capable pins since they can
>>>> be owned by remote island io independently of the selected mux function
>>>> even if function is non-egpio.
>>>>
>>>> Presently egpio is treated as a mux function level decision where as
>>>> hardware programming guide(hpg) specifies it as pin conf level decision
>>>> i.e setting egpio bit is independent of selected mux function, the
>>>> driver/apps claims the ownership of the pin if it's egpio capable in
>>>> case of mux function being specified as anything other than egpio.
>>>
>>> I don't understand this. If the pin is not owned by Linux, then simply
>>> do not list it. What is the point of listing a pin configuration which
>>> should be skipped?
>>>
>>> Best regards,
>>> Krzysztof
>>>
>>
>> The pin is not owned by linux but is still being used and driven by
> 
> If it is not used and driven by Linux, then it also CANNOT be configured

It is being used and configured by linux for the specified pin function
in the dt node, the ownership is not something that's expected to be
exclusive for egpio capable pins. Each gpio has an egpio present bit to
indicate if the pin can have non-exclusive ownership.

> by Linux. Otherwise how do you imagine for example that remote island
> operating on unconfigured pin, before Linux boots?
> 
>> linux for it's intended function specified via function= property, which
>> would mean the required mux config for the function selection has to be
>> executed in Linux
>> This property simply allows a second driver/peripheral to use the same
>> gpio since it's allowed by hardware
> 
> 
> Best regards,
> Krzysztof

