Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036979;
	b=NOIUBMmNOqnFFk70OMKf/olWNqRqSv+YcQm+G4CcttfjhX6BwmsYA0OV9FDa6XMfmBLA
	 kUFYBwql2owOk+72imJL40F2ZvgCLJsM9STU0J9Ms0yz6RHvHMH13jgKdFAeCpQhvzU8U
	 9YXZT3JM/16/a105qB1LE5stt7+bYz1LW/dXkKmunw2b7C2+GghlR89rJ7jeL+PQyXSJX
	 +AVwqyp7XCa5n7t3VXXkbXAicaQ4WQv+PwewmiJIpuRncSmA9uVUIcat7b+e3/h/xKZ+y
	 HEwUQ+8dpfD+QVQYSoqcFGp5D1adYDNYOoBoNpIxoTqCu3Fr2diPURAVl+5LeQeN2EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036979;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
	b=WPiIMaANboKWaHF0SmOs4CQc6Wd7V7iX+RfAQwqlMLBvvhP/i/T3tDuipJX6NA8eCQ+D
	 12nvXDWvwuRQhmQJUw0b7lmvMLnOSeGG0kimKwmFDhN2RAEQWeoREjD1rvS0lQgsDiwfM
	 cEvYVKqP3gPZOrpE8F8uYzm5bYXaC7nJb4pEJtJJKHBn6C43+BNPMO/Gmdp+RFLnsPhZY
	 F86O2PoeeCC0pqHZHUaFBALR1ikw2605d+gbGM3qzfeI1AfxVVoynRQ1CcfFH6u+Ubq/U
	 dv5cWKKc+VOXw3+eFj4Dtj/h5+BQg2jxYzRoqnb23VdmsSTP1zeJBfTcbL+vz+FBAfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzFpMcsB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfo7uMPc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E0D606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E0D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzFpMcsB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfo7uMPc
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UxAF2612806
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:09:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=; b=mzFpMcsBXDxtJtQI
	I7VlQ3JJlXRPqaZyyUdwvFpUVGoPIzzBOeno9MtChFTMRM7IFBN2v5j1F6Ym/uq/
	PBqBSPM5ldKb2cq3cLsYakBvxgecb2wfVIP8WCD86KrUTXQmnHwBm86QgZzoeSko
	WqCJiXD1LzFi8/lL7oZudh4yvizGJYYrQRU7oHWH86tFHL8daRU0b94zXw32aTaS
	V6Y4fBYNXUBO//dTwjP2LWbX0TZFsEkVyERITv5gGWhIkO6da4H9KnyFMSdFUR6g
	1qQNAPDlomJJCofSKlYx+wow5HwT38Tnh1KKbIb8ifbEdny7U2smOhIJIra1fVjb
	LNWXCQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92quscc9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:09:37 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9493e89d4f9so1365214085a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036977; x=1796641777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
        b=hfo7uMPcs6gmokiXjneoiCv0Og9XzFRVb+WdFuPteln7rCZoEktKddAlpZOD3VlQkk
         JURrHQD0IdJ/Qh33CNMHxKHZCEZFt0OV2NsaHGdHiRetun+fv/dL9RDkL+YOdWR9Y6q1
         i6qGugG6/YrQQTpYeH+lhiDWKjHxqE54J5sagWGDtrepnenubbt+7wng4Dj6Ed44AtWI
         j+wbff76fuQqu5rr9iiAAZ+Kszukg+KZxhZujp03byuYjGbdagaYXlYKaug5y1ZPtuGA
         UtbcPUpngjxh83iz/5+2SMujWVZRvY5xDnxea7lZYiAgfsu/2lFs/9en84FG0XvEsOM9
         MN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036977; x=1796641777;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
        b=yvu1ofolq7UOzX+xoJol1xPUgYwyidF3TmHyn0Qt8rG9a90zxDMuCMKvMO3t/HI70h
         kq6J9f3/iGzZWYPN6UpWgna3dQFcs2FNBqinYO4MRAhI1Y1r5DMo2hQRHc8bc2yQ711q
         /TxdYCLtf8JzPPRdoI6MuM9K4cOcquSWgmmJSNxn9CcQsgfAnAFLrBE9NNsQh/iG6QeV
         YXy9VdhKhlrkv3twbOFDB+XiTC9gCBx5X7qPFcHWzUXqYYKek0FiqaJkE4ReWswBPhlR
         dFiv/7AzO+J/jb2ekmCAQxCe77BLQH8/6h4DISuUteGDU9btW9+B+jSW5kRgkPISfkUf
         c9KQ==
X-Forwarded-Encrypted: i=1; AL+hErFZYvUBgmhXeczXTSXtOuIZ2KU5wxz5rYnB3CUxiNhIimfhFn1zgdl8yHs88ezZQebg47XwJI4F9hFOlbE8@vger.kernel.org
X-Gm-Message-State: APuU4Z+C3cMvMarT9iUguET3fXRtPXgW54Pe2ll/eg7tiba8ulxuZlxS
	lL/69ByJQzgGNNwYm7b9SN7UGNyzdEXEgPumaUq4P2ywfvQzR5npxEokx841bXrFxpVQFTprP+8
	Kx//0k9RaXGZ2fzN2G4A7lIbI8uR0iWBfpS5NX6q8jZI3E5Bmg7l8YUP3ErBqGHfd1T/r
X-Gm-Gg: AZFdTZfebOXup4g+P9iTNk7Kmtzsk2/FsZLMdE2AmoSQ2k2Di1nBE9e9ZvHMTDOcrxI
	5uW2Gc3tJL0TGe3Xv38UKl28qIXGxp2SSolVaE6Yw/1TnRdrBeATye3zBn5WHFD7caoXKAXDTzc
	WB7qGextf/+XGqTA4EKeT90waTPxrik95tJoA7WRa2wMXWXRvoSPSElJ48qvhgyowaW9xkdX2sW
	2JbxaX19xY8g64PuXUwvUflzd7YqVt3E8MeEgUr/C1i4L3hcLU3yJT5c7GLmN1t3O4vQEDcrdtf
	zWrLso2Cwuqq2A3cb1Q+vPxmFbiCBTSBai1u47xXxcpj/8VSfWVhM7a6mq9/Dh6r+1FFbVz5vI6
	KJWoHwvBjGmBk6qHQ24je3MR4VgwEp1xZOiaTRI5laSselSSc91vKhdfqzKpwzQnLnxlTUZc9zD
	zhLA==
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id af79cd13be357-949bba7874bmr4219275885a.56.1796036976832;
        Mon, 30 Nov 2026 03:09:36 -0800 (PST)
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id af79cd13be357-949bba7874bmr4219272285a.56.1796036976382;
        Mon, 30 Nov 2026 03:09:36 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm166201666b.26.2026.11.30.03.09.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:09:35 -0800 (PST)
Message-ID: <0a64002a-bf12-408f-bfc3-366e0fd182db@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:09:34 +0000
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
Subject: Re: [PATCH v2 01/24] ASoC: soc-core: always allocate default ch_maps
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261023171433.820092-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261122161437.5994-2-srinivas.kandagatla@oss.qualcomm.com>
 <87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 4mZZoBXbkVeLmDmemsvHafqC26R6RNR4
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d5971 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=HGE-Ny2RMiq9GG7ijjMA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX3dUvyhgM/06s
 IlhnG+0LGYmjt6gbZEIpSx5h6CNRNZ1H5/Q8vHFLbo9xJwTJtLJpuJyxaiJQangXrOFCnOpAIX9
 pjunNDAg05q+txCsOX3anyvYlbR5301aRLF30vbMqX6zU6Zcgpk4Tdwd8cV8ceoX08hqlhkvisT
 jbIACG0Mbo89VmBQUk3gegi+FQTRYz9i/3wuISF1gPVbf8qiP5lVviNBEEMQ3KTeooWX6Itf7/j
 SGyBNOOtjLrjXhlwYEyabID6n+X5pLKVj+NlMBWffwZlNle5PVP1E51GZIjAO68mcOTZihu4iom
 HffrKrgxkMMzVhN1zTqZC+4FSwr/Qi2UT53Ym4vQKra2/9aU6qDiOwyfA7m3SoRK+lxMraeReXz
 g9672/4IJao0ADD1FFXp6hjCNumH6DNTg3XEOF3s05pXRo5X3YcdW3jvLiyAoqB6zQon4Vnvidh
 4RviC6kZ3NB6/+N7dzA==
X-Proofpoint-ORIG-GUID: 4mZZoBXbkVeLmDmemsvHafqC26R6RNR4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfXy1DCSaid3bkK
 b2vF2VMJSz1jfLVbx+eMHWO54sNN8AfNWqYM2kWl9xJKyJGM7t6jqkl7Jp6TKDoMzsMqClZddFQ
 SFdwdsl9wOlcqICVvrNrRSFbbrjszcA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044

On 11/30/26 4:31 AM, Kuninori Morimoto wrote:
> 
> Hi Srinivas
> 
>> The default ch_maps come from three file-scope static tables of twelve
>> entries each, and links wider than twelve DAIs are rejected up front.
>> The cap is arbitrary -- the tables encode "cpu = i" or "codec = i",
>> information soc-core can synthesize at bind time for any link width.
>>
>> Replace the static tables with a devm allocation on card->dev sized
>> to the link, and drop the MAX_DEFAULT_CH_MAP_SIZE check.
> 
> Hmm... do we need to alloc ch_maps for each links ?
> Except N:M connections, the pattern is same.
> We can share the same maps.
> 
Thanks Kuninori,

> Current size of MAX_DEFAULT_CH_MAP_SIZE (= 12 current) is no meaning,
We have two choices
1. to keep updating MAX_DEFAULT_CH_MAP_SIZE, in my case for 18 it will
increase .rodata by few bytes. I can get away with changing this for now.

2. looking at the users of this ch_maps from for_each_rtd_ch_maps, all
we need is an entry based on dai link num_cpus and num_codecs provided
by core if machine driver does not provide ch_maps. We can add small
helper to return these value for a given dai_link and avoid the table
and MAX_DEFAULT_CH_MAP_SIZE together. That is something that I can look
at if we prefer this option.


--srini

> just a temporary placement that I have thought enough size.
> If you need to have more size, please update it.
> 
> Thank you for your help !!
> 
> Best regards
> ---
> Kuninori Morimoto

