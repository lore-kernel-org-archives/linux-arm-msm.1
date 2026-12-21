Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862372;
	b=HfpiXI3zYxfPQxKMVf1JFYEF2ueoIPiMNFk7E6c9Mz36/9havZ8NXC7IIFbBz6bEeye7
	 nXl87+bbNy+CilkIVl9XEqSMNIY4OwD+0OIeBgpBVld1JFINmI8tc5kqtE6ezkmwnVdzD
	 9Tkwt6HAQqlZDc20qIZtVtcAYNHONCwKz9H19NUnFOzILhMhJlQzleVNugCasaeV52nQl
	 CURzEzZrjqlqbBWW9zxTfDBwNSjFqbQ3BB+jELuGbaRrDVmHyBxQDob0g9/+Mg1Ivhjw7
	 oGeu7AzuI5HkLvjROrD3TJrhJlO9bR+pHb01LXaQtjnmASLELTWOmcSPl72D9hsQSEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o8jMPYGnOYet8pjte3jll3Y21Z8PTmBdZiyKlCBoH5I=;
	b=0G0+BDr97Oab9rTnHrv31WvLIYwh0W+d/7NRk1YsOK70JcwrhIHE1TEvRqJeoQY5Ze19
	 pDt9V9vFnjUfc4cRrayowQ3cjsMuZ5ANJM59ZV5D36WHj5LG9FgJjilCnyFBwYW/VQBhY
	 rXqEBULAjByPUKoqo8fwlBicEaWmd2QAG7gQboIGGAqtElyveDzOT+cI5SUK/jQU6bWff
	 Vwyy8qx157ZuKxD8cjhcsy/eErXIBQA6BQCBQuIDbni5yXRwG3Eguv/gBZifJL/3kwNQN
	 bnFpBBjadgcRhfR+QPKAjlXLITeFkObjDQWHEPRCHG3b25pKoosvjxWoCiCcp22As2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qa2AlAts;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQEwhJ2s;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2F8606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE2F8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qa2AlAts;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UQEwhJ2s
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV0MH3247028
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:12:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o8jMPYGnOYet8pjte3jll3Y21Z8PTmBdZiyKlCBoH5I=; b=Qa2AlAtsi2iN3sXe
	iRAR0KE84KCW0c29vXCaZBLeLbUmsWrKvoAw2+olqojoBrt4Y70mfi9As0Rqh8Sz
	kKgt3It1sd8XsBNEvpEfD6gAYyK8S5SwnlgjC4yW8ka8/91bpdULG4SIje2SSN1p
	hEtKsB+76O7DFpeH5SPp9bsCZuLrvXb0b0IsGF92lSvFpyrm0VKi/OeViNtkyatj
	PJtFaYpOCrUj1YkGx6p5Hf2lMeulvKNfpR9zFJOg/AGltWsCBPLpoFOBpJhTzUoA
	QbZ+Rpm1bcXw7IItjdcdDQzS5/UDP3WkSxb/BRZJGoQn+uAgUQb0HEU25Zx1nzOc
	PAMeBA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy189gpk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 14:12:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9524f783ab3so59315585a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797862360; x=1798467160; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o8jMPYGnOYet8pjte3jll3Y21Z8PTmBdZiyKlCBoH5I=;
        b=UQEwhJ2sVG3IUuwPtYkNVaaSIoR7oKyIUWa+gw5/S5eii0s+3iPN3KIC8OQBiacCjj
         GiYGecYZFmrG0fBaYGkQ/atEAb9wLIb92+402lbHlPkO0B5o3Xo5tv8K0zqViwj6bCkl
         coT6Iq+aQVT1JQaSyHlzrS4iN+W8MiFJBKVpX57kR9eIbgc9jX9IqVnuH4eyEfcDFzF5
         4kZRGmXOtazJ8Y0O6hU7DBUEdoWkRmJrg64NUBsNn49TXCO2Et06JbIw8VALzOhTq+QF
         znXu3ICnnx/42IjEBSOrabkUxzy4kalIjqciXu6EJVN6LrvYiwGhIIHACVIPw/M6KcvD
         239w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797862360; x=1798467160;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o8jMPYGnOYet8pjte3jll3Y21Z8PTmBdZiyKlCBoH5I=;
        b=J3IuQvc60XFpjlMfBWSve8GHFE7dwk7lmSIzU93g3ItGEWuH0Pajw+a2CQpCvJ5ifi
         F/ZPp3cdeRqXd+EhReFGfKve2DKTGHpXBgHyorIsp6/rDNRzv2MJ6EpvjX5ZlueIGLWC
         FaajmBmlDkNZ5D5miVoOLQarInEUiBWhohvzJK5BvLJJsIdkHRmFRXXbXucXFbv50uo8
         3qsLR/0O25Pe1UDF2YE/wL38pMR9f1Nj/czZaoRidUFKAXk4VOR62srOOqBn1FHfpDgW
         KReYgpjNDYyfPIin/jdjhpwBg6Jku9YBxhpSbq9Z1D7dsnYsNOmjW2iD05UHe26zmWFe
         Ry5w==
X-Gm-Message-State: AB4q+uFe9JyBhG5e4ITVqtCRXByoll91viRs5YOyPnsglJANaTyaIzch
	pN/GPBJP0rC8W0ZPlcqNnv7PPxmoAKNQAfsNvsEDkBDWC+8dBIjMUJrDtv8amfbXn9KrhWmHdbk
	7U1nW8mbNIdebfCCyxDt4Ikx6HIUBLSA1H9W/KxGPm+6K1LPmST9/AMNJ5cCpNFAbMcVf
X-Gm-Gg: AZFdTZemQ3eQV+WT8alCnXQo5rzegOlCqBoDUC3LFFCcwj2Hot3Heq4vRDuEWXa2CRr
	BVf6oe3pvLGfIedTeiU1AfaeCwbsR4kdG7rDQwsiqST5GuCbn1IGcRz0zRuHpsy0LKrf0IZZD19
	Xms0xvtgk4o4g4f+NA6FThmyPEFQ86fyAtL+eiaglVAbW9IoUpDEmRFWStQ+XpvB4VThKYDSoyn
	iBz/0I1dFIJaj9ltAf1cMVCIiQ+1vp85+UANkR7KT5AJYFOwoQGbVeF7M6wbhkAHj7/STj3Rqsb
	nV4n2a79LI67Tmw4mnwoPAT5PH0N+vYmSUdRcFBkZzGjDDKuxdqfjoPFq+aZKP76uB4CMPNSfne
	HAVOZRdPUbqsXOff/aXEhyIJPooqGX1Hz08WBp8bljT9z6GYA9f0k4CSME7D0CM7yzL5/qkEQSz
	LoTNDLRQ==
X-Received: by 2002:a05:622a:e4ce:10b0:560:701e:3702 with SMTP id d75a77b69052e-560701e3936mr103159281cf.4.1797862359327;
        Mon, 21 Dec 2026 06:12:39 -0800 (PST)
X-Received: by 2002:a05:622a:e4ce:10b0:560:701e:3702 with SMTP id d75a77b69052e-560701e3936mr103158751cf.4.1797862358684;
        Mon, 21 Dec 2026 06:12:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbd64sm174173266b.21.2026.12.21.06.12.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:12:37 -0800 (PST)
Message-ID: <24fff5a7-4d6b-42e7-9450-d8f934ea4065@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:12:35 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: monaco-arduino-monza: Disable ASPM L0s
 for switch DSP link
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261202-monza_aer_fix-v1-1-2d919e277a31@oss.qualcomm.com>
 <e0269bab-47bb-4342-90b5-27c19e28eef7@oss.qualcomm.com>
 <31488efe-ef47-4f5b-b9a4-ddd155383179@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <31488efe-ef47-4f5b-b9a4-ddd155383179@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: zFj1mwO_YuDmvvRMhT1LNKQu8sMoL5Aq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNCBTYWx0ZWRfX+vCnRCxEcAdW
 A8SYB/FBshB89y1E6wmWt5Xruk3MjfB7OWB8IHLmf/H1mNxX7wQ4PD0lHPoGm4AE20qP3fEQPRN
 ODHtM7IwbD1grZR6xOP3aM+ZUvGJC4s=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b2933e2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=A447uNkmVIKRHmYSGiIA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: zFj1mwO_YuDmvvRMhT1LNKQu8sMoL5Aq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNCBTYWx0ZWRfX1iHsadQxEF0s
 FgAZxW+W00z7oFkh1OViq8/rWB0aUTteBrBSzFN45KbsYmW9PRZFB0N2ubshxzkaS/HFkkfyEoq
 1fv92bIzYwnHN8Bs2ei06uAHgOXYB4lE1X4ElDndhMYGHRl9ygcoiU+odLliYbZ9qXX/LCCAoyN
 PgcBsEbnq4ph8jpbnq9RPcHuz9WP0dLzHgjGT5PFoOftGYHqmDytsfUH9EBCVu4pn6kQm+TUsXk
 O7UOZmb2LcrHvqwtNEUd4PETcFAqYysBah7AifPeQQNsyjBDCBahEY8JWMoPfpCfGUcCpXrIQOD
 649DAA/MagJU4O2Js/+s9e/C8Nz5SAj2CuMq/+Pc9ADu99bhrlv63dPbxBAG4f0XFeJM4QT81k9
 qtrgwaAc032u3fdGtd3Kk8DOYu9m1PCbRFU8XqUQRHGCDm5F+HQ28ZefI/uP83Z2uUvSrshdGOO
 M+0zflP4prSYKkMiyWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210034

On 12/3/26 4:21 AM, Krishna Chaitanya Chundru wrote:
> 
> 
> On 12/2/2026 3:04 PM, Konrad Dybcio wrote:
>> On 12/2/26 7:57 AM, Krishna Chaitanya Chundru wrote:
>>> The link between the PCIe switch downstream port and the USB controller
>>> behind it reports a large number of correctable AER errors when ASPM L0s
>>> is enabled. With L0s disabled on this link, no errors are seen.
>>>
>>> Add the aspm-no-l0s property to the switch downstream port node so that
>>> the PCI core doesn't enable L0s for this link.
>>>
>>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 3 +++
>>>  1 file changed, 3 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>>> index 940a03732eef..611e3c226d83 100644
>>> --- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>>> +++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>>> @@ -549,6 +549,9 @@ pcie@2,0 {
>>>  			ranges;
>>>  			reg = <0x021000 0x00 0x00 0x00 0x00>;
>>>  
>>> +			/* L0s on the switch DSP <-> USB link causes AERs */
>>> +			aspm-no-l0s;
>> Is this related?
>>
>> https://lore.kernel.org/linux-arm-msm/20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com/
>>
>> (please also see my reply there)
> It has same signature but both are different PCIe switches. And we are seeing
> only correctable AER's that means controller is able to recover. i.e when we
> try to exist the low power state, the other end of the link is not coming up
> in time so the controller will try to replay the packet so we will see AER's
> saying timeout, replay timeout, rx error etc. Atleast on monza the switch and
> endpoint connected is 3rd party switch we don't have any way to fix this.
> 
> On the indus board we are seeing AER's in a cascade switch(two switches are
> connected one by one) here the timings going little out of sync and we see
> this issue, on single switch we are not seeing any issue.

Thanks for the explanation, maybe one day we find a fix for that switch

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
