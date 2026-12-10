Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911242;
	b=jRlTsbJ3OH4F2gYTNYZEyi4fS8yG0BNpIZrm2VRcP5AWvDxkf221MdliQszlD5UGV78D
	 iHmsTtMajLjd1C6WTBKcuGlfGZvSa+Q0XRROdM3KlESPVmyiEhTdoIP8lqfQYGqrm/YYL
	 rOHl++EOMH2likiY245TAP56gYZzgjonrcPda4dU1PaHqByEDz1zesMeSCQ4Q24hzLUb4
	 4iPI7gilrt6vC2jafTB99UUnIsQInjXX/zi8DZS0b7lfxFKcCp/qCouFc/8TGt3T6kgYR
	 LSQLzpZ/SJPZ5Vse4Peagp9RrVNf3y+PhM3en4N8UNGOsBqlvvy7wzCj0taNtFObsgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911242;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Sw4pp7wPC5G3+W+1JVeTTr1B62Qjg+gF17uxRRC4Mos=;
	b=rTvM0giAEIQWbIybkIxHZzvHC/ONh56uIByrRNZ/olXMXbDHcHr/fUPgRf4bO0rll9jl
	 2bg5wOwROrbyf71oMzjIyiGoAwC8EnUqVEPwl45JzA+AepEEmYcP5XaWOW6uFtC32rD7q
	 Ib3sp/QOkorODCj1HK5ztzFG1v4V0i+JY9M+fPlJsuMv/jVkCfFKcWTxYflPqhwU+rSwB
	 qKqSsCnV4+/TYe6M0XFInEo8yWkz9Y2ESRRNk2POXjK37qLa1HiosN5ej+iO8W9/ryunT
	 xh1x3Uv4j2oQoyHJBf4lL10Lkdwvp9B8zYgFQs8iFVjv8XucsiadE28mruyKT8DZKrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pSBNfszE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HUPCNeUY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D619C606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D619C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pSBNfszE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HUPCNeUY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAASXeA2396931
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:00:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sw4pp7wPC5G3+W+1JVeTTr1B62Qjg+gF17uxRRC4Mos=; b=pSBNfszEwD2ilqjl
	Gmh2Q6VUz2whcc1+E15d3SG/8vNlEtt1sqUxzmsiDLrM6qhbHCx4K6bx82cW908m
	CYrs3qdoELCmohkqfNDkM4Rx292fIPHpSbkVHSVOEF9khlwS73UPZdY7sgcrZN3h
	0bAkxhseoLey6XXtzy2Rla1dMp4cz037BtcQMiRcBOp4YDs9Y+z+Wla/Bl8Y66ks
	cy0lBgbTL/mUwlU6ueFTeG0DP/0RShUUJdTSOIfZ7/Q6WftYWI4d9dLpvTUVwEU+
	olkEatPTCVXxZ3ODNizd+OFrkstAaNOTd9ER0Ro6JbWzpApeY9TG4XoD1l/k9x3X
	pcU8XQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9ytp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:00:38 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so191638e0c.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796911237; x=1797516037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sw4pp7wPC5G3+W+1JVeTTr1B62Qjg+gF17uxRRC4Mos=;
        b=HUPCNeUY3nlpDl7Vxs+th2fhyobUCaNnSThD2dzEV+xaBr4Ou7eqZKRG5P4OW55nlg
         Js7IQjwcy6Xp4KzrmNrgp06TQCWi31kRuQf5ab7nBhmPmG2hsH1+OM4AJBbR5aJD6wdW
         9RlHnKW9bKnxEIBTl8XXm+ky7obUlzKT3LounQ+qd4ZmoHH3PsCPUxdcKMGSuybeIfkq
         GW1XMM+9dNkldY/9yRGceE1FbXxQpog2EDHI+XKyoU88m/TI+sZhQUjbCS+s0rIVFKXG
         YA+6ZlkRGoqu7et71EBvdT46wdmvndDcKg06nWFfHnTP+ktp782bmKIERJyEZ0l2bSaE
         HrbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911237; x=1797516037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sw4pp7wPC5G3+W+1JVeTTr1B62Qjg+gF17uxRRC4Mos=;
        b=HIa/CaZEs1FSRCs8e8rm3sqGOBsHEsKwRtULmUvwDdhtlBiIO6Fs/IqssukJAyaMca
         UL+9YT+SnMwl4MabZgFsvUEUKUUcYN/dnzugwCambZuwmOCpVGOV/FDAQS38wJg7hQHi
         JRV96A9+1jzkeAo0Ig2xUW0mhrWOedqXKSpIAsMHEOArZzbS02OSLYifl9Pijzx98J3d
         Wb+Y4B20PGgTYbmcF6dIfLN9s3H2OC/MQ6PxES+33tR4d3uejuuo+lH2JwPBOu//Apur
         o8F3uVts4NPFHMxDGg9d5ZW6WVYBWuIGgtTYo7xSAz+eiOu/etwi76DAvKCNmJFRk/eE
         S93g==
X-Gm-Message-State: AB4q+uGhUrP6xRc10CpWSJ8ln01l4gCEDZuY/g8mqVm/Eujkr7xMZ0Qb
	ulBWcripQaehhH7N1KeqDfx8B0n3qUgPOYC1mXIWMnIebgrAsp6FcRiyoGjoNIVpPjrDyZp69vw
	C5HC//mQivz2/e9dLz2Dob5KYmxSrw8yDYo4tb6Kwlxplg3lkycine0fLlQPYF8O3iafB
X-Gm-Gg: AZFdTZclASK+zFsmbw6GUkky63kgNXNCG8ZDy+YSPEDtzEV79F7fTu1uTQam0ZCJhuy
	IYunHfv3/K7KtWieMOvOi2Il/xxgp/esK3Rk52Y605gyrd3Pe6T9pgM2EDpMLoGvQ888jYF64qG
	aum2+cfy6Qja8IChaRWdap7DSRJUS18t8WB4/UG4VhvTwJhDGOv6o4cJSkL58uEd0+Gvqp0xugW
	ScbbQ3YZjovqyzfGWeWDdYkrOIedIzSLQ88o0nRXAzfSL+G78QjETKj/XVZyzPWbsx0ojJrNZz8
	JmB61Ykj6G7easVXOIO7wd4zV+ruvov4n4Kva3WN0oCmXCY0eUUjcJJN6xMoUANVX9nxR8zDjo1
	5rcXg66Sf2tSIvW4LON2kX8qZmSC+d660I/bVQfsQ30DoX9SMpfkVkmJC/6rV/T62kQpxGbA=
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3306289e0c.2.1796911237471;
        Thu, 10 Dec 2026 06:00:37 -0800 (PST)
X-Received: by 2002:a05:6122:6b84:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f0531de186mr3306264e0c.2.1796911236875;
        Thu, 10 Dec 2026 06:00:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm193523666b.39.2026.12.10.06.00.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:00:35 -0800 (PST)
Message-ID: <76d982c2-f507-4452-a868-ca2f916aa8a8@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:00:31 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
 <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX37lgYH8wRl5x
 RzmIn+buqrfniR1RgDtdEJfDmnfC4j06veFjPSMcRKRSrevAIpbLMyC3FXj+hDOYd8RU1n/P38h
 5gacsdMFOhIKA6dV2XyDp3fR3nV9qEa/vhb63jTeVNdBvxugzMkQS0YDZvmrhy6zDj8EOt3b08Y
 vh5Fzs/gMUC/krdr3UPOhT3DAQc0e8fPQv8ahBnaVdUyehzjQO4QwenDLmiYVKkQW1eBneQgBmU
 NHZDupKGnYsPEpL+cvADSooAWGP4Z01zqRhNfAXQdTjOwg48rMNw/L1aLDd0ANxFhyRkKOa3S3e
 SulA0oAWoCgGPlk/xemEeW1X+LvuigCpUOTiSImUc3AGi8FUoly1ik8/fSbxWPUP6Vt13py9zdD
 i3Aj3fPbdtvpI9wyY1g704nxfjce1ck+MAs6UVG7ZbQB5WSV5Gjo72nsF7lYZ6iDJF56eUc6Hpc
 22FLNCRhV0jvfQN7BFw==
X-Proofpoint-ORIG-GUID: EmqhQlNT0l-pD9jQ6IZvrQAc2t3SmtiE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NSBTYWx0ZWRfX8ckqmurk37Qe
 gG98/Dfg0Ue2MrWCNRkwY+TjgNxfpOA6D97p3RJ76aVYO93F52BCn0AGSgxLKQSySC/VHzWMjEA
 BzBoxBweRJeiaTUt7BzygDKZtBc4I0A=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ab086 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=0eFkyRcT3oXonzHOjwQA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: EmqhQlNT0l-pD9jQ6IZvrQAc2t3SmtiE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100055

On 12/10/26 2:21 PM, Dmitry Baryshkov wrote:
> The SLPI fastrpc node has a single compute bank with session ID 0 and
> no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
> That stream is owned by the hypervisor and only reaches memory assigned
> to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
> fault that resets the SoC.
> 
> The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
> IDs 1-3, the same layout as later SoCs. Describe them instead.
> 
> This depends on the fastrpc driver placing SDM845 SLPI session buffers
> in their session ID window.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
