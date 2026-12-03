Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304905;
	b=zrF6J4+2EhYJ0sEgUSG5Y1eCbuKxJApgGplLfK54bExgGEHZdKvcuHcOu9FhtFWvTzI2
	 m2Wcj2yZcdmaoYMoC4zMLrsOZOOJuQllBbBIOmc3LviZ6M3fu3mGBpJ0rPkgXsQLdqRJP
	 qeJ+UQK4R+8FNQW7UhAD6DVxeM1DLrDMrL0suI0/PiN8+YzejTOn4zTSdRVgBlTxucKPr
	 kqhscQ+18JYOC6H9Kw0FdMve35rn+Rdc+YpLJQTwLuEfvx6O3mK7wSLXtkfPXxKDJpjFC
	 kr5cC2Y6hg7BMpu3fg6cA5hq2pW0zARfG/mb9S7ZaF79Wc8ZVTBZ34dsDcilLCfwkZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
	b=YJnWcdE2UxB0YgMrR7O82wlWhZ7a/ASygghzLKtso3zDHNl9ZM/cetahTLbJugPRzFgd
	 Xz6hf7JOLcdxp7n/oGaI+i0W5hHzULEUlXS4ban9YraP1V+8ASsMzbPAqc44rdL3RQOau
	 bMbxFd/3AWxZLzElXAW50DVdCig851trmhop0C4SGgBBQgMN67fXVRVYS+OQgWN2/3ai1
	 3XNkaw3BzJfF+KwAbCSOfvDynWjvJeV2wIEGYTK5s5MJ6Q0g6xlgRf0lWRPeiyzjw+xHX
	 ZUbrpIt3bdOm2QWW6IjzbdBETqBTpH/aex/jN9QzImrceiHaj+qaUN4W0Wgp4aCPslw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWi+TkZu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C97F606A335
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 13:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C97F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPBnA98f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hWi+TkZu
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGIks2283584
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 13:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=; b=QPBnA98fgryErJSt
	+5aeBVYSuZCrfCjp+fCX+L/Ts5KoTfYrVhCvH5sbQTNE2uUkt2v170u+q9holzDT
	Lu+HaWfXJUHJmOouqsjeDxJie/H/2u2bmtcb9PkBIBjWHb6mwc3M8wVXH3VyDzga
	nHPSaQL0pTzImfsyJbjYVq6wa0TZIlAzNMV2OlMXBvWzxCcBT1p/Vau5iffhYi8H
	9rgQD86+cItY2gcZQkUuzDZ3SKOxHw4TtucF1TZBPQsRVe4gmQ8OBqU6XCyATIl1
	uRFb9HpCvRI3F9s7ROEVIqTQQxpAcs0EHFbVazvQqHsyk5uwqkJsnDkGkGimlPjG
	g+oEqA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29nwy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 13:35:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a75bc3ba8so89141385a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304904; x=1796909704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=hWi+TkZuer3Kdam4IWlSICYURis0jnogg1VUQ1VKMaxVr9kfZi9ciUPo47srON5uoO
         7QoVUU2Il7uxh8NeZsX/MYNHCOuGej8+QJlua4RoA9qfATPLxYia4Lw4CzoYkJ9rlSRZ
         i2GQwugs61g/u2WWK6jl8QqgrmhQ7DXSWzjd2Rt+uXy6F9pKGThCuG4SEVsOBGjSOKkY
         n/nhXiJyn6EsGN/uJmNUY7lLXh6+maVnY4LunRv15x8qbHMxrcj1AcPlSrSAkLPx8QaJ
         cJQa4xU1QS/e44IG2YhgbsJWfZShN6GtsQYF+4k48jaI6apKEJRXUOkV2TZK0JOKi9hG
         N5nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304904; x=1796909704;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TdnEnizgMFNSJ4mGmtmDUBxH6HnoguS6HqpvQA39GIw=;
        b=TMOA/+QmT1iAuibB1+AlWUxx+fmCCB0KJJuwN7vy9J6MxSKjJhO7s3X1Kiey0G2HCo
         oCPW0i4iwUcL5T6XzzASIkfPZim+VKZq+DsfILqglobbbt9gozb/QmhNbiczvgJNZJma
         9B5RMrckIFNuxz2zLDG0yhZ77s2kRNcd7RdFnQ6v2bQzHKk4aIbYuEtzAUortaL5iQPj
         ChJnzOnwNAAbHpgmsG8qYSbh1SFx9y37mRCVWMKeTtMt8pH2+x/NpV5+B/hUuj7aFnzb
         mzWb/pRyqGYSO+gZynohVDELKACulSUtXSzrGhGwzkZgZg34S1vVObS6T2E93ejV5zRU
         gHRQ==
X-Forwarded-Encrypted: i=1; AL+hErF84fw0+4HDILCh0UzFiTy1IKqa9ANzVZskYLB5SeWDvKbLQfkmrdT5tNliwdVRnadXVbk2zCSefs86p1eT@vger.kernel.org
X-Gm-Message-State: APuU4Z9jp2gYLMhW03+PFx3bmupByvBDSdxKgULjwFujYMnqw75KWcbE
	UHtaaPZNvifTF0npMU4H/uzM6HwAbnTq0uFtmahudwrCtgyI+rXQs2GfRz7AbTZAAhGnJxzpb1k
	IyqK9DqITHMqNLXcZIaL49iCPcJKWR/zrw94HipU7Hw1P1mcvVxgkCp1IC3YGAPFPay3b
X-Gm-Gg: AZFdTZfd6IsWdkiqTP4HARBbVuObYDLqCjpqjwNYpg3E3TABBBGgzaFCP4AM5xMD0iA
	hXKKO1aUkzORrfgaIKcTHOrJfO3xy+Qd0mSPNr0WGzhbl0GzinDKv0dY8ODa5kh5Ya7w+c8bEg3
	o+mwkXWwG66FdcsHN5GNcB2yebXHjx5nuT4BoEmpqiLBV9c4nexJqD3PCdSouHAmE4aCi39JJOQ
	qYpc2l7ejEILyNIHfY6484GMpSCsXVOQz2Wn36pGV3/tz+Zbvy6HDWWRfTBtBcFHlctepOsN05O
	SdALkWq+tDUyM88DBYl61seQm/b+hUy2aadjQUqL5/TWi242ap6zBgpKYuwWWqnLWKMMfWdLSkx
	DLzSIVP9M33tnY2UCBcQ5ZAqKgHI4WOKiWfAnBcbdoDMsoyuTbZKGh5yva6EcWWX2oepIkxmkGl
	rX
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id af79cd13be357-949ba9a05c6mr8077630285a.36.1796304903476;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
X-Received: by 2002:a05:620a:4692:b0:93e:4e1e:aafc with SMTP id af79cd13be357-949ba9a05c6mr8077625185a.36.1796304903024;
        Thu, 03 Dec 2026 05:35:03 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbe005f3e6sm76189465e9.7.2026.12.03.05.35.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:35:02 -0800 (PST)
Message-ID: <67b8c4bb-82f4-4085-ad47-08e40212cf0c@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:35:01 +0000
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
Subject: Re: [PATCH v4 24/24] arm64: dts: qcom: x1e78100-t14s: add WSA speaker
 protection VI feedback
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261201124753.196748-25-srinivas.kandagatla@oss.qualcomm.com>
 <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <4d876f7c-7e66-48e6-ad72-8ad858070560@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXzgyC9Nck8SSH
 2dFQi00e2XZrq1fCGRM4VP2MK/n8fzrgq5Lieu/4zEAiA6B+N3+S+tpUk8t7vtgguDNuIEdB/Qu
 tqHGiPA+jC1PZqwBv7iOUh4EmAKoLIN/Q9buJN6KEU5VI8gYC9gQiC0H80cV1s8MpNnp4Ge/2Tp
 FWezjvlTlvgF+7OCbwBP86ZWwWVuZPSpAVPpAq7MzEpa3kSLV4WOu2agBhireX0EYQtWZm+XVvk
 mL1ZggKK++MH6DHZJd6L5XQUuhWHFQ1mBNdeT1VuvNYXkRswHVN4B0A6wpJIpzNMkePIAixZxr4
 lTuwHASFQTGIHY69f4HLq+WTOVmxxGOlqX0xwQbQrHAc4Mi6H/mjLIPU0b+o9BMrSE6ZAX1un+X
 20X3SoqMJmu/XIG1JbxSZFs73ONaWyRYCo6f2BrLnefBt1mU09khC7XyC50azMZoCLGASaWQQSC
 O4m6GnNlcipJ6r1yQmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXzVDFyEqKxvkf
 wM5x7o9H1EYFw5OolplWohjH8kZ5307CzTH5EOUE2U+YjD0Ng2vPA5RcxsGf0kNgND511QeHRxO
 wQ16kS9goDgB6JFTCCDQ6Ln9Qg9W6VU=
X-Proofpoint-ORIG-GUID: 2NUFFkXIjbqP6EiJQ4CXgmLo0bN_Q6Vl
X-Proofpoint-GUID: 2NUFFkXIjbqP6EiJQ4CXgmLo0bN_Q6Vl
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b117008 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=qbwID_QRwwrUub8pYvkA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 12/2/26 9:31 AM, Konrad Dybcio wrote:
> On 12/1/26 1:47 PM, Srinivas Kandagatla wrote:
>> Add the V/I sense DAIs of the two WSA8845 speakers, the SoundWire VI
>> ports and the WSA macro VI capture DAI to the WSA Playback link, for
>> speaker protection. The speakers now expose two DAIs, so give them a
>> '#sound-dai-cells' of 1 and address the playback DAI explicitly.
>>
>> The VI sense master ports (10 and 11) are picked up from the VISENSE
>> slot of the per-speaker qcom,port-mapping, which differs from the
>> mahua-t14s Gen 7 layout (12/13).
>>
>> Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> ---
>>  .../qcom/x1e78100-lenovo-thinkpad-t14s.dtsi    | 18 +++++++++++++++---
>>  1 file changed, 15 insertions(+), 3 deletions(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> index 93c7e3a02041..c5fb20ef9f1c 100644
>> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
>> @@ -477,8 +477,20 @@ cpu {
>>  				sound-dai = <&q6apmbedai WSA_CODEC_DMA_RX_0>;
>>  			};
>>  
>> +			/*
>> +			 * WSA SPKR playback-side codec DAIs plus the WSA
>> +			 * speaker-protection VI capture-side DAIs. One MM1
>> +			 * playback open brings up both chains via the
>> +			 * machine driver's multi_direction_codecs flag;
>> +			 * the SP<->SP_VI control link in the tplg handles
>> +			 * the DSP-side pairing.
>> +			 */
> 
> Other DTs didn't get this comment, so I think we could shed
> it from here as well

Will do that.

--srini
> 
> Konrad

