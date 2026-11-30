Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024251;
	b=CkU2VEX2uGQxxqsMcR9k+oVX6pfUcKqser+2ZQvsthvHEjajtjv59GkENhWOGn2d0c+3
	 74eflvttRTq7whcKN6HW+z6/7cUjpCcU4qq0HerKL4/tUMxxSwZsDm1uFQCQMQeV+sf6M
	 macT9+0O6H1phmxx543NV9Npor9PVkZw/3mAvExd0UBY+QS91Ibw3v15hTi8IlEiTEZkf
	 uNTdXB94yjrHWD1v/qboWbOmfKESZznAyyjhm6VJyetfEl7MmjBTii772ing/87C9CfJ4
	 oIdehgA1Gcr1n7MH6ZEAWpC1iBEfXhorsbCubt/gxlq86z3p3TW31UNH3cBBpq74wZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O43t25SmulabuJzioZdcEePNRV9rbA+FhagHTwK+1Eo=;
	b=laXT9w49oNjYwTmXU0NQEdyDWSH/melgx7Dsu9lXGIbjAgJa3yXU4d5IhjgPSEAGmLAm
	 UZp8cPrwOnQMVGMqdyHHD7P04bUzkoLKhZh8TswJTPU+EBkKt4drVkpwvw6OcBnKRCBQj
	 KByYcp4OZYxHdq24PIQ8JCQ+QsfpTfPXmN1P0gvUMIaq8TWquHM4cf4HaI1rPGanVnYOT
	 2The+nqaTp5UhVTLFBd4akWV/MGJQ7GBz4AoYMKCzd6uUOS/5kCV/j4upJaP9u1KQD017
	 kEPyOqKH4U2QP3b+iVoae/ic1qJGpvrhK1ny1Y+kHkKplMIfHhqzjcbKOAZVPKaMfxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSCTFUHU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O02hiYDB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A12606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:37:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0A12606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NSCTFUHU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O02hiYDB
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU6n6xk1639887
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:37:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O43t25SmulabuJzioZdcEePNRV9rbA+FhagHTwK+1Eo=; b=NSCTFUHUFd9x2sZf
	oDyvbBwczb3Sk3Pbk2Os+6tYYEJoU4ndD4olbcnapGnFdgPFyz6bq6ToGCBle1Z/
	dH4rGK2JQyYfKFYAS2/Uw0LAeM3JyNxNFwP9wyEMTHaQn6wH4d4ciO600bz0tZjs
	QeRD7ixDoEnXCYZNFeUNzAa/RNpoRtpoiqnCXncd+jeRQRhT2Ig0/QzjL6+Z4oxp
	2gd8Pvv5KjoHsXK/UPJPk13mPr356i69SLIEkXtJH370C682kUTcnScFdzLMMyzP
	YYhWmCM4X0w2K/G/TrIWGmeUjhWGNixGpaQFujRyTiuSdRZe8m0i2VXb0Saa9DQq
	jBkmzg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477g5kd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:37:29 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16576661cf.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 23:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796024249; x=1796629049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O43t25SmulabuJzioZdcEePNRV9rbA+FhagHTwK+1Eo=;
        b=O02hiYDB6A4Z0HN2r8C81dy2bmfjuZNyAejCvG9aFvof2dNhrO0k/XKa2+d+JdTQRh
         orGG1qGc2/8Pil72Ls0AY1h2TJX23DyJB19hOw0YUhOu6jQi6vTBwMzf3vOJg7ALCUjK
         bM0FFO3FXMaeP3ldR5qLFus6GF0duFBKtkeNzjEsdhONmzqIvIhHOTM31ibYeMuqC3/C
         ifja+4/eInUvognixqw/g+o2+eNWzPmCk1Xbr4Sy0iO5waARlJssWtwQtgUqU0/VGXGo
         WMuwIlGx5pWAN6AuQ5ww8i4gmwaYjKk8Q9Ux0FyQGYBn6Sa+eFtLi9EWzpN0Co/i/vHo
         j2eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024249; x=1796629049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O43t25SmulabuJzioZdcEePNRV9rbA+FhagHTwK+1Eo=;
        b=hn2N6l9jPBMQ6aqx3cbBN8Src+kk0sFu9HJE40DZ2a/+gmUKXzquw6QdmrpCdpieY+
         aMBhSca4zx016YDqeehjxMYIXYsH3GkcOI1NJ95QY+SslTAOHHKf6TcyvFhURCoxdBhs
         NvHJFWPAYZQom5Hxa7zadupLkLDQhdto6xQJXDZu0HsHLRuU40wlE1CgJUZW1a0DncqP
         Rh/pqVgp099La3SjkJ2i8JVrlcdcSMA+c5bnrlbULVJi7HL6rYR/3GPdgtEAv+y6ujuK
         BYRj7/uD9ICW6GJkNbp0DYD3lGGjZW2rQDfdYRM8aAkx7kj4kFMBIwHj5yirTNnTtD2S
         6CHA==
X-Forwarded-Encrypted: i=1; AL+hErHvHXooIRTm/4L1FTc8GKV+KH80QW0RAkFE+E8qeprAuGAuo3PAcCtIKUXehfyhNVIE4M18XJY0Fx5L3XHU@vger.kernel.org
X-Gm-Message-State: APuU4Z+iBLeb6KhL1YzgpwH1MpNGnnKlHNsCJd0rbQhMarbx9MGbDeRc
	xMpSTirkEe+j9xuqYN4yfEOTd/N8gM3rmeBm+bPaAhANqA86X2j5HTlnZ8C/kb7eqwrP8jHQ4rM
	lmpyHwOaAec2F2pgPCHZ3YydkBd0ChkVzPvg+SRfbSVue0XZu0dFgg+iAkNWJMR4lWwbA
X-Gm-Gg: AZFdTZcvItR35U1bzAYwcQdPRwV+0xSAhreKXDQ+R8cz56itcIDg/bYq8SXK8t4eawP
	jtFP6xj76SjzxehDeLSyR89frBQQvO5n5+o4qBPNDTVv8fuv+Jtw9houMKfm+nVi/42YZIiiJiv
	mFLLkdSLVqfEsOae275CtsOgCNO54G41WoCa1JYUOxoXv6CyuC2ElghHo3f3E6yCbZ8xeTk0Xj3
	FIeYIf6YTAZ2UdCdsJJJK37d3Emg4SvBrJWb7DnWVlM5HuEryvEzlenfHhsVNTaOtPoH3cj7mQt
	mPf8FTCUfoqaEir+U2B7Vtq3Y4baO+yucQsrF+xW24yi1YJkuIDBMQsqcox/zuS4p2Wx48ljpGw
	CEyTyWDzmzDDrwcNnmyXYHRY6bSdBUiMrwGMnRRoKa5De1fnr/XKeW/w01LdPTyTeIuHreJM=
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr5076509385a.5.1796024249006;
        Sun, 29 Nov 2026 23:37:29 -0800 (PST)
X-Received: by 2002:a05:620a:8f0e:b0:949:95d6:4038 with SMTP id af79cd13be357-949bab34d21mr5076508285a.5.1796024248637;
        Sun, 29 Nov 2026 23:37:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370cbeb0sm14139385a12.10.2026.11.29.23.37.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:37:27 -0800 (PST)
Message-ID: <38425b42-04c7-4d2b-af07-9484ed164540@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 08:37:25 +0100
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
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Johan Hovold <johan@kernel.org>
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
 <ccd6fd71-d58f-49d5-a86d-582188078d26@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ccd6fd71-d58f-49d5-a86d-582188078d26@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: kUri-Ge4eXh7OQV3Ho2Kf5IzJIXxQ7Pq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfXz1Km9M5Xv/kW
 f2Dh2M2LwGojr57XjNznNyX39cUMp9DsTQ4984ST2P1lhOu9bPFnUjd3BsL8MJp7pSBXu2N/ous
 whbIMKiBuY5BedLAfC38UWoMhD4f38I=
X-Proofpoint-GUID: kUri-Ge4eXh7OQV3Ho2Kf5IzJIXxQ7Pq
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d27b9 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=zitRP-D0AAAA:8 a=EUspDBNiAAAA:8 a=knzyTbK4vNdvsvMA0SEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=xwnAI6pc5liRhupp6brZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfXyZUyHUYwCfiI
 EnfN9cFfDrZ8ovAQ4i8hxe1cPDXjQlrYtN4SsQZNUkjq0bKm5S8hYtlhrZzpwfb3Jj9mvyWZdjv
 nna+1FIbItadtjAuY1+tw7SH3ZgdDpxQU65nJ1jnp/Cxw5nIuo8y9Dm6C8F8jyMflUJC7bMFlIf
 q1x4TulE0rNiU5yg6TI8wMgTnRsSNfrXbAiq/H8F/eI4IbqG7gapxHVkhfgbJ1SHIcoHTOk81wz
 B67MLuJjgkLiwTZnPyFC+79c2m+rzy6sNdZBo/vjyzdFUYfJDyZQy53l2IMqN7D8530px5HkcS7
 XiINDiIG066UxXkAY1X7h+lJCHQEyiKMLjWm2MKMrXLYkl+0AXM61oDwxi2PNMyFxo2e0qAMOxj
 tThBQ6KMNgkIqsCKYuomWgt/ORJUmmUWp2AOkOv0biSzqaMDi601ZHEfE44vYC+aPtfEuyP8FBT
 vjV3WCqBVCEhvvaBA4Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300030

On 11/30/26 7:44 AM, Gopikrishna Garmidi wrote:
> 
> 
> On 11/26/2026 12:31 PM, Johan Hovold wrote:
>> On Wed, Nov 25, 2026 at 09:50:09PM -0800, Gopikrishna Garmidi wrote:
>>> On boards that set qcom,uefi-rtc-info, the RTC offset is read from the
>>> RTCInfo UEFI variable at probe time. Not every firmware creates this
>>> variable. On the Microsoft Surface Laptop 8th Edition the variable store
>>> is accessible but RTCInfo does not exist, so the read returns
>>> EFI_NOT_FOUND and the probe fails:
>>>
>>>    rtc-pm8xxx c426000.spmi:pmic@0:rtc@6100: probe with driver
>>>    rtc-pm8xxx failed with error -2
>>>
>>> As no RTC device is registered, the time can never be set and the
>>> variable is never created.
>>
>> No, this is working as intended and the driver should not create this
>> variable.
>>
>> If the firmware doesn't set this variable then this platform uses some
>> other means to store the RTC time. Please add support for that so that
>> the time is synchronised with UEFI setup (and any other OS).
>>
>> The devicetree property in question describes how the platform works,
>> it's not a configuration flag.
>>
>> Also see:
>>
>>     https://lore.kernel.org/all/aoxrOaY7RIFEqVr2@hovoldconsulting.com/
>>
>>> Treat a missing variable as a zero offset. It gets written the first
>>> time the time is set, as for any other offset update.
>>>
>>> Fixes: bba38b874886 ("rtc: pm8xxx: add support for uefi offset")
>>
>> This is clearly not a fix in any case.
>>
>>> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
>>
>> Johan
> 
> Understood, thanks. I'll drop this patch, and I won't set
> qcom,uefi-rtc-info for this machine since the firmware doesn't create the RTCInfo variable.
> 
> I'll look into where the platform keeps the RTC offset (other UEFI variable or PMIC storage) and send support for that separately once I know.


https://lore.kernel.org/linux-arm-msm/20261118-gio-framework-rtc-driver-2026-10-12-v3-3-52d78a8f43ee@oss.qualcomm.com/

Konrad
