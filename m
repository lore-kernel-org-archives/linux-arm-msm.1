Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043571;
	b=oRvoxw15TcRHtLzYSk6vJhZ/Acwl7mt6D1S4bve1atbpwic8/GB05VT6nHstVp5UOjAh
	 ASLuu521IMpeqFboZ4vEzMXqslZfHUW2YR35gygIjn9qyQdXhHXe77zcBw0GheUM9JR1f
	 XzFapMOZnYDWQrn38yWGhYiiL/nQ+gVrS1AUVPSTt09sq+rPZqABFmtR4jPAK27Oy2a4w
	 lYvGQGYlQqWdsBhiEHVnIfxlDg77ImqzTJ8LYA4rixmFm9R9BKNU5L1SW+P8frmB8TJ09
	 xo/2L8gDs0hyt9Tk2Yl+lEVlpQAzMd/yeqaRGLz822ia42ut3orRk9xhudKo0YauIGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
	b=cqfUKINXjSoZWU1TQFXXYdNN1eXfTmwoI0dR2Jdy5yTmieGx6v8MKIreuL3pQfj+BRjD
	 vOCDr4EusHwhkv3nUUOBkYXXT2nFBYB2Q9mzZsR+AxLVReHXi90MZnHk4wBmg+XXGl4ey
	 mnZkY+YyrTfsTJ/GLbLpjASlr78G7YJ7kFObaopAiscrUJ1qGSGlSZrozjM1A+Pgap0DC
	 wVmREKJyjV9tP9YIy1yjuh12jrAsWHAmwGhIMQ5RdXD07mhF+1jOyk74IfTYOTDkE0P/a
	 v4vJrcT8eQ3yNu2IsQdApWT6nWvHBcVbqqYO6N5sXcIh00fHS6GzASuoEWsHg+PoztQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIgyH698;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3oZpqbM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A23606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A23606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIgyH698;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R3oZpqbM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UpsX2283391
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:59:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=; b=JIgyH698NOHuFUk2
	Zgu8+bYMq6xvI9kxhR4UFwAti0HgZfKT7gg20WXMNlpEGJO9as+IMyQ/2uPiwXhk
	GXwTDCLz0vNRSDlfmRrMm/+is9ew9FKegDelCSOc8wUgmdeYmocW/HbRI/QCo7Gf
	3jrx/o7GvcnaPlxVQ1XLcE3UNSdIaTU5j10yq5Y4VQpSpLjkrsjRtd3j94M55hNe
	hBnQx/L1w4RLXRlizEG3BaYg/Y4fO5Qfo0p/LqeS1eXHumWDP18areWQajVJ1EOT
	kzrW82diLeobbB4DNPGybR5kcnIq2ainU3eNiPP021nwUwNssmL8pETZ6yy3Pbui
	o/RfzQ==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95nds2be-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:59:30 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b0f1c06332so149354057b3.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796043569; x=1796648369; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
        b=R3oZpqbMg05SU+I7pH/CxgelG0Ok9hWDMlgEthoJgcoLHBkHzal1h66O6DPWLEDw1e
         t0PFQtRV37uJlT4ItYK/9DQiQdAZncKDeyfdCyJviZUgxApg3a9SIy8HOuCME5jQWAUV
         v6PydoBubCg/BPybKwzFbswgj3C/zDFK899Cn1jqDR9bsvkJ2COsg1Wfl0C0CJP7NHqy
         MnMqT/D4+iThAR0doeV5yoQQdMHfsXtQTAzoBM5ouTHD10vTkaP7r7uGeI/XaVx6fGyB
         uUdPfn63llFj2TyOCCc6NwZsJJaOS+VU2ePjy+ZbLsPKgci7CZi09sCMBTdh+un06xgu
         ByGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043569; x=1796648369;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxCkV07hchGUJAXSirxYk4ScpAjhJxZlxUlMG/uCLOU=;
        b=FIjWvanuLtGFx1Mdryd8cE6wYmdfcAaCS2qsw028j2jroTqAstBeskJUU12zYPkybj
         Ef3J9KgStjRxy9hpUvdlQraFcU4EulbNWAFuB6Bw9+d2RqMTg/DB+ysn+TDreZaf+79d
         fC5v1IRy7Q20Fjivtm736rex/MbI9pTtN17I7b6LE7Yk4jAeKwjpIsjQl7dMrubXQ0Pa
         AV6yei6OsFZqWOiiNrmuTrKAIwm7GbKxig38VTfXAowiyZviEAZ3pVzO/kBcGh8QkS9U
         EQHTqWy/bHUyUVGbBGbp7LNRTRRnxpMzMUObIRPQp5UiavqYvnRAX5AKF8/C3+8//3JY
         Q0cw==
X-Forwarded-Encrypted: i=1; AL+hErG6r6QrIK8meaoJeJQiQSprY/fNu98HyNU57A54ckZlrUc4QTQTUjbMxSJcRzwshehb+UdKynGvS2WxvYa6@vger.kernel.org
X-Gm-Message-State: APuU4Z975RYJq6wLUzox8xQVlnbiz6FEUtBKrh5gbXNz0P9W6ndujFxl
	RSNRbNJRbHJLJIGteTfTIAFt0t4mqHgDn7MDZ/bVMg/QDkWQOUKUiZHJR863ktmc3Xj1WUD/Nf8
	B/X/FROn8DxFtMgWt/EFIvXAqTJLP4EeCy9pt9xeyf9XHVf/9CB6xmsPAT+GGK6KfQXuN
X-Gm-Gg: AZFdTZdaWJgs9hQIynrpZeRQNc1amd27N/B08ayF/VcPJtEBb921zZLppy3fv76kzgQ
	8sjdX4p6+tsKC/wK07TnXw+D0LzdYqW0FDVmadTP29ZC8tsWKaqbdKhK/6f/9aCN7wZRfXsMVAu
	39yfAIOGk62YaBUHk2HHfeyxod75BC5BZQy+WxBIMIXD8teL/caSOnmPGu84J7CHhftbX/AXwsV
	zE0o+Wz/vHcC5HhVmEIpXXdINlRsn4tQ5bMgGvYQjTJBuDxXvZx35OWensdARbkORl1bBzhlyOF
	Aopg8VRKWlBZLP/Pgp+KcV7ejU2Oy8cyPb/0hlqnzYfuTkwLh2/R3YD1I+2ph8CVm60Na3tVP73
	w4Y1xCC9Dlf9Za8rcyT1+zNiaL8+Jc9J2rmtHu/YRdP5uyOgN8HcDZVmdFELlooSOGXkvQHVksY
	uUK5J5
X-Received: by 2002:a05:690c:b86:b0:8b4:ed0e:7b11 with SMTP id 00721157ae682-8b52032939emr136783677b3.4.1796043569180;
        Mon, 30 Nov 2026 04:59:29 -0800 (PST)
X-Received: by 2002:a05:690c:b86:b0:8b4:ed0e:7b11 with SMTP id 00721157ae682-8b52032939emr136783397b3.4.1796043568695;
        Mon, 30 Nov 2026 04:59:28 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2050f1sm62914365f8f.38.2026.11.30.04.59.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:59:27 -0800 (PST)
Message-ID: <890e6033-dc54-4025-8d08-b0eca8fd75c3@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:59:25 +0200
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
Subject: Re: [PATCH 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Bryan O'Donoghue <bod@kernel.org>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <LeF5wj9mAGV9qktTGcFFg-rJ34vOamHo8dhvBjPSZ0bwETp_iXk-wstd0s5nBq40ORj1Q_Jt7hMFeeIGL56xkg==@protonmail.internalid>
 <20261130104955.1288089-5-atanas.filipov@oss.qualcomm.com>
 <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d7332 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=AE4ORiN3VHStGIZsChsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: 786zUZRptYCdQKQm_uJ8flNJJI2iZ-c7
X-Proofpoint-ORIG-GUID: 786zUZRptYCdQKQm_uJ8flNJJI2iZ-c7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfX9y9yX9KR2Tex
 eLAw6bA97vzrsXhYBYplhhsoRbWlg+c1KCd2EcIpd3dalX0xKZiFmaNWdYxmo5oLg4OZ9OUmh26
 dDRtehD6inYKpatmvvqIK25xU8b5tWg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MSBTYWx0ZWRfXz6cNtTFSdC+C
 MYLSfXoNod0iXw8hO30U0lu63VYg3rjGMlG/HqqYIWSXEBiqnKT3SOnnZr6/yJbjzqSSpoC7PKm
 eAYXJgMkbtQ55BG1oxfcsZ1+lVwr/7L2BQdO6zfvaqTsRe/cu2djntfJo9hsl3JtTnN8WRz3MMU
 ytqOYvEjDwNGS0hebLKk7LNvQztdySPZuu91N5OIyDONx5ZS5Cb/5+VVClWj8XkQaPez36tXqpK
 ZZnY1R+T2ENO3dcbzQQvfnFzy2KqnYE+5yeU4CLMEvoweysnWGW8qAqCdz2b3zaBP/nKAURke/e
 4VvqQ9ASRBZokxLVP9hwt/ci2JUgMmhTmE2ds+xNU7A3GQU48TsZxJoEeUIr70xSv2JdBWnrUDP
 0y6oUwt3M6nXwe1WmlJehIp37kPWf6irdKmrzFU/QDJzHLuwsdp1Jj5/KthkwXK37hYLmg2wSAD
 ZIWaWliMdOkMdjWRd5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300051

On 11/30/2026 2:16 PM, Bryan O'Donoghue wrote:
> On 30/11/2026 10:49, Atanas Filipov wrote:
>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>> aggregated votes, and the rail level through an OPP table.
>>
>> On every runtime resume the driver writes the static QoS settings and
>> enables the camera NoC error interrupt.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/Kconfig           |   1 +
>>   drivers/media/platform/qcom/Makefile          |   1 +
>>   drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>   drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 635 ++++++++++++++++++
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 142 +++
> Quick query on this design. I thought you Gjorgji and Dmitry had agreed 
> on implementing this as part of CAMCC somehow ?
> 
> I guess the conclusion here is that's not possible / undesirable. That 
> said looking at the volume of code here I don't think it should go into 
> a clock controller.
> 
> ---
> bod

I would say that mixing these things is probably not a good idea, at 
least in my opinion. I created it based on the existing code, and I 
think it's a good starting point. Of course, I'm open to hearing 
different opinions and suggestions.

Regards,
Atanas
