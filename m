Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021092;
	b=HxMeGFVFfZ1aRybv2p5XxIOSk8g5BgbcEOcidasg4Arq8IIccZWKBtEM9zBNqgYi2QII
	 /czc3OyKYryFu3Toa1NXijm9PlFnk99ppdCHSu/LY8lQYTG1MvcpbsCIB6s1zGcqxE/Mi
	 gyfshThHBQNzQFhHAXnZwNusOBg0Pi6+ya4tUsCM4hqno2m+qV4jJ62gjP1SdQI4IlA2A
	 Hn/pqhHVYVNcG2nlfJLctpDyrd0LLuQzi509J1KM9d22zJlVKY7+nkU6hTknp8VUOa3n/
	 69IC+OZY8/qvT5FBndb0bawX4n9DbpRuQR8w2xlI/o/tJwIa4cWFUgkzKFwVCN6+N6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CoVXalNu7gMXUCBtMBY8+sSxvIHlyIRPVlz9XezIT+4=;
	b=zeozEDWxATzFOkK2HRFb0WVlCGPIwc+E/elvz2H0gEmseprE4luzJmIFb4SG7njY2++4
	 6PgDDX/4NCHocsNkrRktssycdBYJv5uodxj0Em0UlmC/tbn2z1bahNFtZjae4PEVtvYBf
	 mkswbqjeqwR3sz7kfp6rD3mtbPG/97uxMIUN65kldobrPfNJBHU39Iycie8heiuSnC4Nz
	 n2A9W/NFfAjdgNxqaKZQBQHxrYL6mnJRnc2nMt92cfcszR3AM7KIqY5PUZFjgewguSAxI
	 2+vl7awn3Tm4Oj5Bjg3LcDe5dbiiNRaDXQF9WznERZVcyNrdswjF3nUt0E0kG7fvi6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSF6hgWC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OgRv6Jjp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D761606A32A
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D761606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSF6hgWC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OgRv6Jjp
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GUGr1298862
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:44:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CoVXalNu7gMXUCBtMBY8+sSxvIHlyIRPVlz9XezIT+4=; b=dSF6hgWCVm9UDTtV
	pSKB2UZ7QrimcdtLXRdKsA+XvkjYYPsaZYQT1VmqOxRBhPMVsG2WtEIYYP6n4NcO
	SGEX251jOETqFYxM7FKo/8oLOBIZOupKf5vsOvb/37xXA77xr4AJgDjfNkmqkZK7
	23h/gEgnhIfmPvxVYkukx1uHkBQhvcvJauNA8lO6C0XMy5wKFVEL7lOxH7P6TdlX
	Xz6KnZOQodXn3Jz1Cx2K4K8pNR3VoYW5A1uC5j5cckLGG0FvCbQF7POPa7n2N+wp
	10Cla451RVK/swiaoe9GFUpxLJewzZC2stmemyjA0+zxuc/ujFGlgEzgXefNxL+o
	33WknA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7cynj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:44:49 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so58944025ad.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021088; x=1796625888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CoVXalNu7gMXUCBtMBY8+sSxvIHlyIRPVlz9XezIT+4=;
        b=OgRv6JjpkahhLkGMqaCZEY+MoumkghzUFWU66LFLDN5VxjMs3eFS4MD/bDcBcaWZmm
         d5M+HvBBTciafnAva3UnAV3dPKNjRq8foohYcskxpfoZSiRGqFessf2xW/z7nVceDJTk
         lT6GLxRjCfHjZYuTwHfjpq7am0xFeq9LKQhWj41h1uH/RdkVrnERP+4qTXSj9X+8fbvQ
         Vrb84vqg8kVZ4S623ewb7D9lKtdRA7g98GKxbMxDWkfebY8dA77CO+59e8+SvKegwgOS
         49mWnH6tKuCOePtnLyvKA9mBGnqZ4l+kV/X6F8VmPEdN5aFKc8MMjfciFw5T0VB7rc7o
         +bzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021088; x=1796625888;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CoVXalNu7gMXUCBtMBY8+sSxvIHlyIRPVlz9XezIT+4=;
        b=UZSM8diwHe6vTmEskUiIq+MWiTVOB6vOOjKzg4oVcMtMxTuiRrWmhqPVN8rLiwRIUk
         XT+05S1ATr7xDJCqtUvRYzgCAxRE4DpnEX71kDKmImenghIyhP7r6CtDfAd1kBgzh7BA
         yxjICm0K8580zyDhNDkqNG/g2mASV76j0JUpsGZJsAc9cW+kDZ62cXR9kSQ3inUjwNK2
         2/zAgEypOYSiPULDD7SQOt9X63yrj7G2UEYHgUhuYyMHVvkFAVf0aoa0/Tx0+R/jxcZJ
         6cPwucBp45aXEAofGeUlQd2gIF2UMb8Se7IGxwJXM8XHpgJIBRN90L2IrtQVAUx7TUCS
         ZdWQ==
X-Forwarded-Encrypted: i=1; AL+hErFp1LGwNhH/J4bcB3ipMtLZzZBzZ54IZjdeuMtrKLTpVm6nggek8MRhcFOn3j46LILZXcbo/KCY4dzxXXb2@vger.kernel.org
X-Gm-Message-State: APuU4Z8h5qWCJbQBUdhcy0PsLDVFo5TZ9BATkpSXq/PDlfyG4RczPwpi
	PUi+FHD8MgtBmnD2eX0bwx8NNVT1NYyzmqBDE+ZXrm40oT5M5pKN/j+sE0Y59BUkfORScFPieEK
	K3M4/EOAvuc+hu6yLAW0VcegPhk9VqvPoONZZT1d/dPNJa9PeRviD1KS4fsyrpYOvtc9W
X-Gm-Gg: AZFdTZeZ6UF0hmxs3YnR7mEG1iogOUlC+f713243L2LIL8er9dn6N/9y5/iF2D/grKB
	lnsk07dDn94R76VajxHJFoTLI8qTdup5ckd8OuA95Hc0ixjpq6zvKYoPblJ/trtVRjHw1spna7n
	BDv+B0MDuocZ/1Pv3sl6LFNFFxj+LuaiF9/JdzV2qC0Ka19mBkWG/twOyPCYD7hwv7CGy50GJmB
	SvvIVYtrrcjdySKAA85hVq5t8W5+Erjjkl2CExcwRbU2ASlgKaZmGD5BBnabsTNptfRJ6qtj4er
	x4supDuDUIY2SBuuhIZzAyCvmgI7qGH3nE2azPhiZEeDAF0QdkoTb0jpoQEOsjO7mivoY1xqzJB
	GxoJvqY8nx4U7Av4FHMdHHuYkAU+Zi2jwE0RYRypcsZV0MCTipr3Q+KIvSuTf9Yx7YROlK//Kqd
	fSjOqeGdb0gUGdyZ+AADUjfhPMnvfbYxSv/HXSCPNRvpIJLdKy8GYSzhA31xZe8fldgXqDNy0z8
	y8=
X-Received: by 2002:a17:903:2b0f:b0:2e9:5175:2eb with SMTP id d9443c01a7336-2f03ef3d695mr335549955ad.1.1796021088174;
        Sun, 29 Nov 2026 22:44:48 -0800 (PST)
X-Received: by 2002:a17:903:2b0f:b0:2e9:5175:2eb with SMTP id d9443c01a7336-2f03ef3d695mr335549835ad.1.1796021087720;
        Sun, 29 Nov 2026 22:44:47 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f07d6d4bddsm130954825ad.62.2026.11.29.22.44.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 22:44:47 -0800 (PST)
Message-ID: <ccd6fd71-d58f-49d5-a86d-582188078d26@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:14:42 +0530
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
Subject: Re: [PATCH] rtc: pm8xxx: Don't fail probe if the UEFI offset variable
 is missing
To: Johan Hovold <johan@kernel.org>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-rtc@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261126055009.758156-1-gopikrishna.garmidi@oss.qualcomm.com>
 <awfZQEs2PmbPtcHM@hovoldconsulting.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <awfZQEs2PmbPtcHM@hovoldconsulting.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 9aDsSoT1NrVdQyK8WgYQjGZ4s6ESB-Kh
X-Proofpoint-GUID: 9aDsSoT1NrVdQyK8WgYQjGZ4s6ESB-Kh
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d1b61 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=zitRP-D0AAAA:8 a=EUspDBNiAAAA:8 a=Wt2uWBaybx5j3NciLOEA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfX2c0LhNb8+QJ8
 4YsIPmTO7eRAYwjP4Vl1sveQyyWRRDMYwKaqDapSguS9zVGkHDh5qZ+4BuIht52T96qg85hd1Sa
 fJnGxYEBT2/rARmt/Ar2GgwoBTxPQU8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNiBTYWx0ZWRfX41YtWAGF9+kw
 BvWPjrtav6DJG8QsoYQ2JDxc+Hg2HE7zUfyNXrCnZ8BEWXfL/BcBfwDHotlW8nATwg4XmIT3YVv
 ia9E0WfCM3RDrAjgW1G+BTTCOplkabo80LbPKq07SW3FC+cpahtwa46ZfZMGgljswyCaZlvtbiG
 koi1cZoWI0fmPKK/0FPh7yxktlaJAzoJ4J8u4laUcHFDYXd4qagdPIOSBiu5Uema+Mao0rgE+C+
 zNDAIJlUD+c+LQyc+EQisb7gYN4uskhcoNi0wFUFrMc+AyX8BBFYtQwkO9J2OUw87OVrL3BUnpF
 XJ3ioM5J87cVRFUl6APjKkFviBznF9IVfAH/6EAi9qLIDl44zYrnDigZwVfVm8rzasqv1hpEnJU
 hyifKSLEw+Z/oMxXwMBbYU/DTWq0EnqSS1+BYnGYjIMSoiff2AcEQ8wlZHyUxYQ4gyc8dp4MGPJ
 liYk4R/Jxo8AcxspS2Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300026



On 11/26/2026 12:31 PM, Johan Hovold wrote:
> On Wed, Nov 25, 2026 at 09:50:09PM -0800, Gopikrishna Garmidi wrote:
>> On boards that set qcom,uefi-rtc-info, the RTC offset is read from the
>> RTCInfo UEFI variable at probe time. Not every firmware creates this
>> variable. On the Microsoft Surface Laptop 8th Edition the variable store
>> is accessible but RTCInfo does not exist, so the read returns
>> EFI_NOT_FOUND and the probe fails:
>>
>>    rtc-pm8xxx c426000.spmi:pmic@0:rtc@6100: probe with driver
>>    rtc-pm8xxx failed with error -2
>>
>> As no RTC device is registered, the time can never be set and the
>> variable is never created.
> 
> No, this is working as intended and the driver should not create this
> variable.
> 
> If the firmware doesn't set this variable then this platform uses some
> other means to store the RTC time. Please add support for that so that
> the time is synchronised with UEFI setup (and any other OS).
> 
> The devicetree property in question describes how the platform works,
> it's not a configuration flag.
> 
> Also see:
> 
> 	https://lore.kernel.org/all/aoxrOaY7RIFEqVr2@hovoldconsulting.com/
> 
>> Treat a missing variable as a zero offset. It gets written the first
>> time the time is set, as for any other offset update.
>>
>> Fixes: bba38b874886 ("rtc: pm8xxx: add support for uefi offset")
> 
> This is clearly not a fix in any case.
> 
>> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> 
> Johan

Understood, thanks. I'll drop this patch, and I won't set
qcom,uefi-rtc-info for this machine since the firmware doesn't create 
the RTCInfo variable.

I'll look into where the platform keeps the RTC offset (other UEFI 
variable or PMIC storage) and send support for that separately once I know.

Thanks,
Gopikrishna
