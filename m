Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507497;
	b=F+ivm1GU/XSJcuBxRAiwbt+Hdr9OykpZXbNJiuyfcYeTUujGvgaDTIRNlbx9uY8gGlx+
	 N+1EkEPBq6MU9K6epzJuKlUOYPQOnGwbPdn5gZuMs/0/Zc5L+Zh16wzmtIEJC6BnkBxL6
	 W7MHUayGpHz/MDtT9Rtbk3b4R31JMDZUvN/0KNWcfgjBSdjVUgQGdEECFDnKCw3nhFObE
	 RI2NWXFo4g/NumeO4hiv4cQUwY2JTJBnsFgOs9ppQj3ZvS6nMNmWGcnknfSWBNDIrusaO
	 iHtzesBPBIU4FbgZutiOnbqSZ+31YpPdsDyC7sdihlRNnp/8Je05Pzy0CzrR6ekZdPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k6mSBaJeEF/MkuuyfZljuhwMVCto1S5pVxvP0Gpo8dY=;
	b=SfUH5V90pCjgVGFlJut8boUKixIhgRCJcep2nlb1g/J9TWGPgQziIwkFrrWPlD0zmXmq
	 /bhM8W4ViUn8iqcqKbaq6t8ZnB/x65aBcSCu8rxVzbd6PRpXaXvx/DoaK4rOOOHHF8N/R
	 6lk0R7jzYLGl6yNNBqnGMp7aZKOpU+HBIJdk69ZwnzNPKF5UvCvlw11qU7L/PC8+XTtqO
	 HUUvE9kR5DXtMQPzkcWk76JxajGowQAesGhWEqyU1IxodN9S8rZPmZb8/2leZ/vhp+fNP
	 82ukyPt1FwbtpD8uGKGCHSgG8zsHXMWgoCS2GHuF1Pt8/2mnJmngZmmAGYosLKM+asQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="d/eotXwF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bntXKd2e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198EA606A6BE
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 198EA606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d/eotXwF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bntXKd2e
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQXJG3295426
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:38:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k6mSBaJeEF/MkuuyfZljuhwMVCto1S5pVxvP0Gpo8dY=; b=d/eotXwFCKqa8900
	Av2uKEslwPOa90we6unrVOPY/iPAsnq/C5uqT1+qqCsvHFeXjTgkXb4BrQ+vVZ6Z
	yafQgM7UGZ6r0VOSUc0U+K0nN31Fg1it1d7MBFcG4IEn5eym3Cn2QubiBkTnSEXC
	PVveOadlRInDnzaJsA9g2BojZOn3kCeOTIz1aI7H1D0EJJWB+aJ65oL+HFKh8bND
	/3avedEM9wxomTlTUzyXN6llNzzyUnw9R/YIuyoEyNlKqiQR5zXBNd8lWNgxy3nT
	C6R911a9ylXcXd+ozBGt+XwZLRxSYh0KfQR4C4LF+UfabgoGNx5/QvNluvtMz3QJ
	PWOaSw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3q67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:38:16 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f4d184de76so6712025ad.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507495; x=1798112295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k6mSBaJeEF/MkuuyfZljuhwMVCto1S5pVxvP0Gpo8dY=;
        b=bntXKd2egkilHjtpke0H2jZLdatwuUVfADrlO7M97v6Qj7iWOsdUWEnG7qGADbfxSj
         Z8CiAOYgQa2JNMpl+VReNRgH6v/Js321I7HI2lI7fjjtqNkCSWejua4Llx+UB30d6pU0
         i5NlBJZgudzILLrJcFgUfHl6qk/LAYZvp3sorQGDHO+E+uKA3WI+PAjDFt/PnG5gmYeN
         /c7LsdRFRW94PSp+u7rRlgumKQcrXZdrZUV6qKks+LOER5f8/V98N8cFRudYit1/aqHV
         CXXP8zOJWkZO27oM6Kxrs6nGX9bqvxUn/D8LOsv4OJ+ii54unc3kxzRD+Dq4dRzc+E4Z
         NBCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507495; x=1798112295;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k6mSBaJeEF/MkuuyfZljuhwMVCto1S5pVxvP0Gpo8dY=;
        b=1tQEf34+QcuZMHPGNREocra9jeHTvnw8Q+AihWkUEHkYPfHYqbrTqrc9RxnChFMbvI
         koKTy588uEq4by4Y9gPkuAXbq6lM1PQA6wu9ZaHw89TY7HesmHA1pRgrLVEURC2+6/p9
         7hkBirQD9BC0CSYnBU1BMB1M/wqgjbQtxSseJUhjJNf12t6zbhfg9WFq4mThVBbgyQxk
         6zezTsh5eOjVUEVyfijKoaTWkaVq2ldtj8Rotgb6TbjB9Hfke03OLTMEpQzBCmmezus0
         ppfSNQ1GnCdo27QU9Fu+rDs+UNt55YhwtUaqQmJssSAlm1c2e5TwfCgWo+iA6X1CuB9/
         vbiw==
X-Forwarded-Encrypted: i=1; AL+hErFtr2mjLN6ZXINv0M7SzGDUcEaVX+VohLbB8ynaLyYAxeVR9KbHDT8romingMnVZ4b1NtsNerHRkQER8w4/@vger.kernel.org
X-Gm-Message-State: AB4q+uGivZ4QPkCDKnA0S8bKN6KpxeDOHOgvyIFuU419DX/80g1+q5LS
	98U1gYzyKv89HrQT2/ImIOrTzxfVXjaY1yuNYo/xuKUugQ4Yz+gBBDOHyuFQRXDqdbZ0+/5oJKl
	af0oqofRuLRoCu/k+d1ngt+lIsVyH9TsYENkKqBFg069+CMyAdgS6vTp4XIpwLEWAgzmy
X-Gm-Gg: AZFdTZfC81H8YrGIzIjPeO942zpw4HXgYcShOrcEcBFbgodB31iG+ygKHpX/Wh9sRPc
	xaPxh7zCQgR17ajZMO7oXetc1TCT51ezbJMepvM3T60MWe9qGwz/ose/IgQWUhWD5SGETl2tfiN
	3jk7lIFGeBXAiFIIJeW1NcCTp4ji9jm3RXTZSSU33SUN7ysSI0uvxGy2RZZQ9PxMdbLTAU0evSm
	JRMb4nrivhkAXRc5iVf3v9MGtCPGvRcFElJKNOWWPuCFuQQZGV1Jx0bQb57tfytPDJdKnw/U3ZS
	oCdA6T7vnlckPXct9GqGnq/X6SDoNhEeiPiYhOdwkZyiX0iDmP0Z2rN/cINjZRaoytW6PKQE8uL
	xlH0JuBm+MWxBO05HnwY8Q3f0uTlwhU601RvaeY6gmfw22lLOvzHw+eN904uZEk3nuJ8O+wwiA+
	Q90AN/XolJQGyeHNPq5ba9yw==
X-Received: by 2002:a17:902:cf05:b0:2ed:acb:aa95 with SMTP id d9443c01a7336-2f548b716b5mr13615525ad.32.1797507495105;
        Thu, 17 Dec 2026 03:38:15 -0800 (PST)
X-Received: by 2002:a17:902:cf05:b0:2ed:acb:aa95 with SMTP id d9443c01a7336-2f548b716b5mr13615425ad.32.1797507494643;
        Thu, 17 Dec 2026 03:38:14 -0800 (PST)
Received: from [10.218.21.154] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm77396895ad.47.2026.12.17.03.38.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:38:14 -0800 (PST)
Message-ID: <4ff5a74c-302c-47b1-b80c-f32317a3b00c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 17:08:09 +0530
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
Subject: Re: [PATCH] soc: qcom: pd-mapper: add support for Seca
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org
References: <20261214-seca-pd-mapper-v1-1-727e8e001ffd@oss.qualcomm.com>
 <a8336671-696f-40af-99e7-7dc188ddb09d@oss.qualcomm.com>
 <2y3le6y2jhmhfmkdymu3in3qmhghggf2fjzzph73kixkhxv3z6@efwuzl6mmmag>
 <be3e6a0a-e7d3-4040-8c1f-5d2d2c8e3476@oss.qualcomm.com>
 <ayEsPxTSEa_Z4s1Q@QCOM-aGQu4IUr3Y>
Content-Language: en-US
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
In-Reply-To: <ayEsPxTSEa_Z4s1Q@QCOM-aGQu4IUr3Y>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23c9a8 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=EIFIXczxRJN8QX9Y5S0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: Xgd3t_O8OO9DqEObIexqHmDdyvH02Wj5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX1vIb62oMmViW
 bHSfSeP54k2Y53HvfJawbJHvUxZuYjaluUaK/s5ohASsPXVMqNRlvEp5hiMPHXssoQuPoRdf9sb
 76ZKs9ywYmkzYPAZUai5M/HnlXtllTE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX24J8I2HDVCQR
 2KmBTOB09GCZq3IUNXDbQVGBBvgRzzJrvwa5G/ayA3GTsU/4aApDYF+f7lM7EDYuM3yAJBIQJGU
 P0bnU3L/RHMdGnDUfNtP78AnAEkzRf1vfD3aAsWs3doLGWnpPjJ5LRCTA0zENaCrmwNtFz6y4d4
 mySRPYaNvEA0i6NziEBb1Bqdz6EbOjriQjLNfCERrOVspiT8CGz7dV3z1AsV1JqAbzdeutLqHSC
 KPCJrm+x2HmBOXp8qxwS2cd4IXmM0LtrcApTuUxEdSf20QpsJUWvhDZGVONnSmwseOzNP9POoT2
 J1XSYb8Dv4LrqpLef1UMWWmfq1aAoYnj5cI9d/0dGacU2jPLe3Rba4AodtZQjCRwPwVklyvLCDB
 iPJH7Fkca+X2X2dxG6DQuGHNWNRvPk2mvd6fTikZwz545Wwj/mCZguJPl25pltwQdWTn9iOwBAS
 wToHgQZnW/1pVW9gogg==
X-Proofpoint-ORIG-GUID: Xgd3t_O8OO9DqEObIexqHmDdyvH02Wj5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046



On 12/15/2026 5:32 PM, Shawn Guo wrote:
> + Rafi
> 
> On Tue, Dec 15, 2026 at 10:57:22AM +0100, Konrad Dybcio wrote:
>> On 12/15/26 10:53 AM, Bartosz Golaszewski wrote:
>>> On Mon, Dec 14, 2026 at 04:46:01PM +0100, Konrad Dybcio wrote:
>>>> On 12/14/26 4:43 PM, Bartosz Golaszewski wrote:
>>>>> List the domains published by the Seca DSP firmware. Unlike on Nord,
>>>>> the second ADSP also exposes an audio_pd.
>>>>>
>>>>> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
>>>>> ---
>>>>> Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
>>>>> slightly less powerful cousin of the Nord SoC.
>>>>
>>>> "your cousin Nord can do so many TOPS.."
>>>>
>>>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>>
>>>> Konrad
>>>>
>>>>> ---
>>>>>   drivers/soc/qcom/qcom_pd_mapper.c | 17 +++++++++++++++++
>>>>>   1 file changed, 17 insertions(+)
>>>>>
>>>>> diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
>>>>> index 9e2e7c8cf943516c13cee50202488629c06dc536..5a40a8367e41c0ae4e86c73f22df3a4698e49f39 100644
>>>>> --- a/drivers/soc/qcom/qcom_pd_mapper.c
>>>>> +++ b/drivers/soc/qcom/qcom_pd_mapper.c
>>>>> @@ -277,6 +277,12 @@ static const struct qcom_pdm_domain_data adsp_root_pd = {
>>>>>   	.services = { NULL },
>>>>>   };
>>>>>   
>>>>> +static const struct qcom_pdm_domain_data adsp1_audio_pd = {
>>>>> +	.domain = "msm/adsp1/audio_pd",
>>>>
>>>> P.S. doesn't nord need this too, for all of its ADSPs?
>>>>
>>>
>>> All ADSPs are there. Am I missing something? CDSPs are missing though,
>>> I'll send a fix.
>>
>> Right, but only adsp0 has audio_pd
> 
> IIRC, Nord has audio_pd on ADSP0 only. Rafi?

Yes, that's correct. NORD supports audio_pd only on ADSP0.

Thanks,
Rafi

> 
> Shawn

