Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897749;
	b=qKQQRhw+r+8omlcXtNclGizVvl09Hfhvn5Nx4S4JGOzdpiGOd3PAYf5Aqz1Lo3fE5eTf
	 vudRuiclArTDfh1440kDwUCDKcv25On1nbt4eiXqhAYbiQ0Z9AObkvdhyPQzVuQ96t/Zp
	 ZoeFeaGAWdmEHlsek8IaVlBrTXeWpTnXw5ZRa7zNA7Ns1TePBOEzvZWMVVUc/hn+sZhHo
	 4cz19kVOIDGMGLELbXGYbIblTHhfgYx7tOzj+tpx8Dh2Zm6HdC028DMLgIcRevZk/l5Aq
	 DCPBmTQI0ZF3bW+hqImMmKvFp5TFtOOkcIiCSHPv7YaxDZcxJaFbJekGoynSMhTaj4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mJ4QfA2zUDMdf4M15FFQwPs4+6tx7rCErhamQJ64C9A=;
	b=PAUTVHYcFKs7nYa+89IREtyJqbPfgo/H0eEj8qVOyFmVYxRwE1UIoa7edMSRnpHSe6tW
	 Z2SHZC7ipsf0WvsxPsyepi+DbPehiUCy8hJ201ULkn3ifrTUfZyE3nPx+BzVb1codooLH
	 aB2ABx/f53wnnHU+Pe1bvkasUhDsCkXODT/uVw/STBH7WIUEYVH0QSi8hJhM8y43t5OK1
	 zCtLyk/MeTnv2+IaErbJZImZ43Qp6AGbRwe07c14aFyIVMOmmyhP4yMF9Tg4Nux8stkX8
	 bPdOlKE4+yHJURY11DCalM9blrTOOstuPnYJJ+yC/nhhYBmMseXuXwbH6Gps+JK5PGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jnSe9WI9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShsTrdLN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 186D6606A693
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 186D6606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jnSe9WI9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShsTrdLN
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J0g53177835
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:15:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mJ4QfA2zUDMdf4M15FFQwPs4+6tx7rCErhamQJ64C9A=; b=jnSe9WI9QpyAh4ut
	6iZdPT67sc8a6to8Sv8H3aRjyixT6p0t5bPPmdWbIObmkT9cILhcvDQpIrdHYLg4
	i+NTuoEpCiNIP19xqsnBhkI9RXJHl5r+quIC3CkOR8t77de5lLQoWKMCcai6SQau
	ghC8gpWnSQVws5slnQsBGdQpV1B0rfaEqzFlSJZ0VtJD0syv8YZO8fwUaAqcBpNQ
	Mvcj1frHAkniufWpCQxZ5+D0YRpDRIv59hHnw0VG/7f1xln7E9xh8D1bNPm2MA6Z
	ZqkuTcXjhG7xV/sb90SJYUQuWbXW0wrjCrB6XvZ06waEzAmsuH7lQTkcmTd5i7Ei
	UB/v9Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gngx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:15:47 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0e35f71c4so1232345a12.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796897747; x=1797502547; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJ4QfA2zUDMdf4M15FFQwPs4+6tx7rCErhamQJ64C9A=;
        b=ShsTrdLNhPMMsDGdpGTeTYPwGJn20W0QtDHqxX0jqw29rDztT0hZ/rHjrm2YlpDobj
         gkToHE7UcSIKLSeSvb1IPmrZk1uVEk7ffVKYziqVXxb+1Rdj2aCaDvggEJJwdb5CohmJ
         8Z6OhjUZ+vG1uzWi3EdAmI4bbNWUQ40wpjCoH1XGXYXYj/xGyVF2/LdLTDpGNmM+fSRl
         y5ZcE5j8wAvmobULTWUtAPe/3o7Y810kJRCbDi5hNganN6TDtQSusPs4vPuHMyiErRRG
         c8jRC8YLPKALfydXhPv1zJwmFwsCfNtPdjFNPAzVyeEgWOdiaVRBKjcppvhhvu5iagJl
         YhAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897747; x=1797502547;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJ4QfA2zUDMdf4M15FFQwPs4+6tx7rCErhamQJ64C9A=;
        b=TQWOVbi7hm74I5UtF0Tm/dk85PhKiqre9ya9GJ3Thgs+tO1r8+FdJiJNIKGUMWx1AA
         eBSRPBRGoqh4FfErLb+osel6H2u5yPOobGN7qUpJNk9gZ++JSZF79jHvT6sY6FeiCzbt
         jEJo8Oi0MUdY8HMMQqzfLUSJUEwGqgqTQzXviQqQ1EI+fU6KShp6RbRsXpI8MgWptNrG
         XBZPH2l4/cq7hylfZa0tdZGDYKpR/gdHMdd3XK/rjYwigLqQOtZWA6YTWv4LPbjVeE+u
         XHx+635U579F3zwCD/ghDgnxp8uK9yqLK5/qNVy6It9LB154M0IJ5hmkWZ+8j6hT2+Bv
         +aSA==
X-Gm-Message-State: APuU4Z+thvMGR80Vl+W++Pkg0X1gWarqEpHBDvELWo/R3wOKWX+qC4A4
	WeLCQkXm4Ak5PrzNrMmSA2Hil+cwYeSq9UKQR6s3Lk8q6rN7dPdPWDoCWsTP0Crx/aMw3xiuZWI
	2HGEDgGStGCvOe7k9U95T6DBRzPzUWZEcspPdN9vPyRJuG3OYsUhYN5SFMZ+sbuBK3lTw
X-Gm-Gg: AZFdTZdKtIDQmsZLvj1IGsAkej3C53edLgkCEb6bzshYcdRjZ+hUiFdKPkllmsU3+qX
	nxvp+awtsln/y3gsu/O5/V5xi0as8tBScIh/t93ecqV+11N7fJK0fxCeS8IGNmN0r0VVwNCb+m2
	5JQIYUNB8/bMLtbUttORAQvKnhxoJktx1Ncl64EVHJKyjnr9hd+albfKMH3j6DEq3CTaMv97Nva
	5yaiii6MVY1frVp1hxJFd91UCSVZGFsliIhuyhZGWXhoIlkM6n1bb3qLDkCVzMXnwab0hcaFnkT
	RmsF5h+nzrpQ6aIiW8lqTYQXnpU+ddpamr9Z/K/36zamaQ0PyuN0U0cdydMDkXJPXck7q8BYabM
	iYRwIILMCHcX6Kx3iLoRcicLL7WJqrcuW+h50eXd3ijId1lcCywJ9SMqYYfE4PW0zii0/HWt3Wl
	86
X-Received: by 2002:a05:6a21:7991:b0:41e:20c0:9dad with SMTP id adf61e73a8af0-41e20d0262dmr1034728637.47.1796897746620;
        Thu, 10 Dec 2026 02:15:46 -0800 (PST)
X-Received: by 2002:a05:6a21:7991:b0:41e:20c0:9dad with SMTP id adf61e73a8af0-41e20d0262dmr1034683637.47.1796897746051;
        Thu, 10 Dec 2026 02:15:46 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e7242sm3336857a12.9.2026.12.10.02.15.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:15:45 -0800 (PST)
Message-ID: <3a71fa8b-93a3-48d1-87aa-8549ff441bdb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:45:40 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: kaanapali-mtp: Add S5KJN5 camera
 enablement to base dts
To: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
References: <20261209-knp-camss-v1-1-7b7eef66e77f@oss.qualcomm.com>
 <34c67dc0-597a-46ff-a323-f5e3c4399916@oss.qualcomm.com>
 <5cdc8f7c-47b4-491e-ac4c-937619588e0d@oss.qualcomm.com>
 <1ccb4a63-2f6b-4061-920f-5a487a1204a9@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <1ccb4a63-2f6b-4061-920f-5a487a1204a9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a7bd3 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=mZYBD9t_keiX5yo2uYgA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: lA51s2Em8fgfEx_rfCucfzfz2UveqLVJ
X-Proofpoint-ORIG-GUID: lA51s2Em8fgfEx_rfCucfzfz2UveqLVJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfX4xvcnsd7IRSz
 7gQh/s9CiUiJK+2qOU1N+Vj9M/BT3AizXLnC3WwNF96UV5gXqp7bTB/2Wlofe7ZRPDd4lrd0v4k
 t+epZsnKfz3mUzyIZfkNixBvOoOhGHV2fGI9YIyLEGYKc4wSKMafvJbi1nOUZEXFOEYAEMHvO9s
 Eegedj/LTiSd37CWEnl404J9joD+KoR2nnYeUNM7mlUGVVD4EKSsfMtTuEhsTd1QlhbKDgmOuJ7
 u9IyYzMmuYeS9GpnnsiZLTEQu+FGjLUCA8dRj4/DGq+QCblYaYRNEKMFK6P4gXDypWmV6a5oIm5
 dJv/HhCmKCkrFH0gIV61ma2Bz4aVjhBMd2lL7twAGXJhJjmaV/PqQe1St8pgk071S4NuhpxTMn9
 3nuwxeZxCXqY5iz3gThLP8uqW/sqKqN5nMhTKzUVoMALJnsABK7wI1lLGRWHvCE8rYML9zfKkw7
 Ymi22gUcXjKGjONWlYA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MCBTYWx0ZWRfX7Dgh7sK/bwpE
 ghubWBwS1lnDyAxFHf4LwMMaMlUPBe8ndBSUXFAM/a27KxRM3NMkBNoZ5K5hbQ3XAfIRF59mUhA
 ik6sQKiDhGi5HG+vs/YgGtJoHaNdmBw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100040



On 09-12-2026 13:09, Hangxiang Ma wrote:
> On 12/9/2026 3:08 PM, Nihal Kumar Gupta wrote:
>>
>>
>> On 09-12-2026 12:15, Nihal Kumar Gupta wrote:
>>> On 09-12-2026 11:22, Wenmeng Liu wrote:
>>>> Add the S5KJN5 image sensor enablement nodes directly to
>>>> kaanapali-mtp.dts. The sensor is controlled over the QUP I2C bus
>>>> (i2c9, QUPv3 SE9) as wired by default on the Kaanapali MTP board,
>>>> and connected to CSIPHY2 in four lane mode.
>>>>
>>>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>>>> ---
>>> I agree. We should have enabled default QuP I2C in the first place instead of overlay.
>>>
>>
>> If JN5 must be enabled in the base MTP DTS over QUP I2C, should the
>> CCI overlay be removed instead? Why would users rework the board for
>> CCI when the sensor already works over the default QUP I2C wiring?
>> Hi Nihal,
> 
> I'd prefer to keep the CCI overlay as it is. The two setups don't conflict. The overlay doesn't affect JN5 over QUP I2C in the base DTS, and we still need it to validate the CCI bus. We also plan to add more CCI-specific features that QUP I2C can't support. Vijay is working on that now and he can clarify this for you.
> 
> Camera daughter cards also vary a lot. The overlay gives users another way to match their hardware, and that's part of what this series is meant to do.

Sure. Thanks for clarifying.

-- 
Regards,
Nihal Kumar Gupta

