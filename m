Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900586;
	b=oHyzHGeaDc1TQYi5oUTa16cGpq/0H05qfGJTqc7/28M4IlyPRpAutBr4I9WC8jiPl/HC
	 PppDqbyxbhtRmZkaUYbVBibvs5lvHk3GCeceg5D2mc3J7f7hbO3X+3YwP7vak3TCXs5xH
	 /8YoLUP0vrQZoW9WcLwJqhcTNAlqK4fC3itJyHWFQf3ToAeme0hCC526kIoBLPWN6G9Du
	 0AwTPpDgtJfAngKcE2S4qgAhFv2D6q7Y2vmeh20+rfATg7ZVsDAtWpN4vM9y94FDhEDfT
	 sXRlgC66/Lb19WOlniAx8EaMqHRQE+vsRh7zg8mJQXhIzg4nayqEeCKDZftxNpqRapw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/ilS5dFCK8V6Ra+WsYcAZ3kKy3hH0hFezoINMy9X2ho=;
	b=M1B2CFt2XAtvFO4GULRWz2kG7S6TrO26/osA+CJh8hOBoZIhpW5mo6HM1ZYdOQWm6nWX
	 k+galsJty5F0ICzUJLahQuNRR6NVqUHm3M61mHO7FTTY3oMFIwo4b+3C+DDQlBfF3RgCT
	 N0oFyHqwaHNPQom726azntw3pNob5qFpJuV4iWDi7ytriwDGX2JZIawyZFKXQ25fFjKad
	 +HKpovAfRgRKNU+z71Bh0AOsJVU7QYTSO5B4s9058aOpgk5XEEbBDn5FQXovwV2b49YYe
	 9mBBNIJvTIG0Jr30Qym/JGEHCIgd2d3HzqNP8+CQpM2s8e0/RJyyt+/3uE+hFi4SLcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hjdZdB88;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fo4sHw04;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DF9606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DF9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hjdZdB88;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fo4sHw04
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJSXe2667906
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:03:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/ilS5dFCK8V6Ra+WsYcAZ3kKy3hH0hFezoINMy9X2ho=; b=hjdZdB88CPzb1mNc
	iwpgzZ1aQtT6O205L+lV3b4bcyh/Uok6lFCcfMoAatHSKseBITXsp9377WzNUZcT
	G9CeveOoKtnCi1LyfrS6OKlIe0tvfuyYfmGBh2JdE871y3rUpMrw0Kpxsleucq+Y
	3sEuEQ5JCFduXNzqTZMGOJHU+glSLDJUlG/IwqFqnCVQVgmkSJgYN9qkN89hnCre
	eD0UERA7+jQ4J9FYe8wO7WwmNmgjh2PIz42WuT0Nf9dyA274bvpTMXBgMIbdVO1P
	uWUSJshNck23D0uCe259tyLBvCQqcdNYwqopd/Pmok4XYwbexYEEpY0dA9Edd6RS
	xTY5xQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s04n6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:03:05 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0a5868265so18680135ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900585; x=1797505385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ilS5dFCK8V6Ra+WsYcAZ3kKy3hH0hFezoINMy9X2ho=;
        b=fo4sHw04l1aNge9071HtEg6VSyXR9QkzuDQR5Q+YPF1mwJR96629v1NHUaGB9NBI67
         65ohCRnL9ALEK2D+9/m7SMiaeNVn6eO6Q9MxClU0R8mRPdv432NownhyyqlBiU+xlLwn
         UbnlBOyPgINQJ5+hOFaY9FBY5Ap5xfU35PRfej4gfed5L/ly2c5r4XqgAqd9SaoZKzsQ
         5jhIBUZz3PSs1kof4EUQFwmfCxQu9GikSmfzL1pQ9BsNDbTzgm137I9/cdDJK1oGzLSj
         nF54w49UKa7dse9muw8um/BRDwMZlP5iwhXVxDZjVMMfstMXvbpcglsNV8Nn61jhUH6R
         HY8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900585; x=1797505385;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ilS5dFCK8V6Ra+WsYcAZ3kKy3hH0hFezoINMy9X2ho=;
        b=ujG7FLRTR3FdMx7vMwQ8kdeAALpHXYSC9Dd20cx5Se2weNXRgKLsnQj8rL6yUt+rpl
         +l6CagoJRpp/P+09iwj4z8+hSX+HZWzEnaeZoALJF7livQJNc+6DboUSqcobuhj8s3Gc
         mvQCeDktEHyZ31jONZMp8bHpK8MM93Yro9imyzKUKatxr2CpV9jPf827/fG+bUMcN35s
         rlxFQlZRXcGITyp3Wp5MoARWPK2nQzSsEvKeLFf/uaQEB5n8VgVqlNoRq1WczfyFd7uR
         GmSBuF08mo00WL0TPIv91v65btkoiifXACS4UvxEBTuo2Yoash5/H48vHLte5HplbZ74
         Mmgw==
X-Gm-Message-State: AB4q+uETgqck79PYFbNquukwLP/GkTbUTY1HjaGVi/BZkr7/j8YUN2mk
	7dPpdyVx7DN+g49EyeB2FQgq0qgkA7/IVB0/SX2jXOjJY12rJcUzSP9iw+p5PcHz3xEj+H8vcWM
	fx3DjUZ8+jap3nkw4dlqWsz/9lMGLYsa+q6zyGIrcFf5cOyOInE99O2Rjy6JAso+RYH1V
X-Gm-Gg: AZFdTZcUnDm8nwS54ZoGMqaxgCRd+ONypPCUNZC7MXCjbBJGNlc6N+pI6GU34dRlAG+
	3ReKZcR3jkvCv138qqYI71NVopOEZ9Y9Yp1Md5cptolOutL6qSMBMXVUYbY+ZdcrQVx+uR/1uY8
	XMl91dFYk9jmX9ayBX0BI2h/ajHo6iJvuCGPvsAEXkBAZxd1uRcXBaCFUCmx+ho7N1ocH+ppsc+
	57wPHspbKPNQin7L21D5CxdbmLffHwRSEi6dBjI9fVVBgp/KtNXgGcLgrl+VoNSSl6Mkorid3Kc
	L4U9LzhkXM9toDzDbAiPLbYb1kn/cP2/VMp3hNRL8eel+llLkFBLTfSJJasxd3NTfeV1uURzdjE
	oV3axuL/SmYS3ZOPxINkX2x4xcUgUfyZl66DjeN/aHldBD7H/J83fSc42dzITwWNeCsI+p/SIcC
	v/
X-Received: by 2002:a17:903:287:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f42c57bb04mr55951615ad.68.1796900584635;
        Thu, 10 Dec 2026 03:03:04 -0800 (PST)
X-Received: by 2002:a17:903:287:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f42c57bb04mr55951085ad.68.1796900584026;
        Thu, 10 Dec 2026 03:03:04 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5f2bsm37417295ad.39.2026.12.10.03.02.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:03:03 -0800 (PST)
Message-ID: <0c29f126-27d9-4760-b00b-0b84aa5a205d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:02:58 +0800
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
Subject: Re: [PATCH v3 3/3] rtc: Add Qualcomm GIO RTC driver
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-3-52d78a8f43ee@oss.qualcomm.com>
 <20261205110514d8fe89b2@mail.local>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <20261205110514d8fe89b2@mail.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX2WQJnp7KU5U5
 5BnUepbOzZT0vGgPmXxztV+5bSfCSax+bF+ZS18RonLjbi/nNPbO8iJKdctBQylRhOsfSAQcrCF
 f/S3hLwLQg/cV5vqS+bZ55CYyvqKrcJMPEgOBmpWLkZo9w1jxfOXGNuk5MEaAlNlwrG+Q8CtxnO
 +Wz1XpZuJBUaYDoepvCv92oYxN2CuByLhWsoo1SuBU4FF9H4iTFE1IjUiMvpmF3ESEyM4Mh1mVC
 7kg4L7ofSGhIyVxwTSKDs/0Cx+rHj0ChM8MeiF0YzTbuTLJOhUg/+fmyoRGA+PvI4BuytSxbA5q
 ogd8EQ24rdOZdUp4Gn6ZLmv3uScG8ilxOCKWA9n1b5z06Kzq41PmEcHiIwVBFtpv6DUHiD5JU3J
 gRNizMVBbfYWHJwpVXG6Mq9+f/CaF7pdacALiEGAJSIfBg34J3M7gHs5hN7XW601OJs1GPPp0qv
 48RS41FYJjt3vCaSlAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX8m0ssgfRJNqd
 14+PuY/01ZbRjtNX37GYP1r7O7/NHeVBOp1aWDTq/lOsSx6XfhdyH6Ms8B9sEyS4tXfSYm5auJu
 5oGI6cWfTL4tk+C2v/SyLwhrEbDFR6Y=
X-Proofpoint-ORIG-GUID: wDzK11T_MFt-MdX3qYVH90nL6UUxN_Vv
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a86e9 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=lOWzw_heKBaF3dMzOvYA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: wDzK11T_MFt-MdX3qYVH90nL6UUxN_Vv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043



On 12/5/2026 7:05 PM, Alexandre Belloni wrote:

>> +static int rtc_qcom_gio_read_time(struct device *dev, struct rtc_time *tm)
>> +{
>> +	struct rtc_qcom_gio *rtc = dev_get_drvdata(dev);
>> +	struct tad_rt rt;
>> +	int ret;
>> +
>> +	ret = regmap_bulk_read(rtc->regmap, GIO_SVC_TAD_RT_ADDR, &rt,
>> +			       sizeof(rt) / PMIC_GIO_REG_GRANULARITY);
>> +	if (ret)
>> +		return ret;
>> +
>> +	/*
>> +	 * The firmware may return valid RTC values even when VALID is not set.
>> +	 * Only print out register values for potential debug if it's needed.
>> +	 */
>> +	if (!FIELD_GET(RT_HMS_VALID, rt.hms))
>> +		dev_dbg(dev, "RTC registers: ymd=%#010x hms=%#010x\n", rt.ymd, rt.hms);
> 
> Please elaborate on what is the meaning of RT_HMS_VALID.valid RTC values
> doesn't mean the time is valid e.g. when the time has never been set, we
> know it is not correct.
> 

Thanks for the comment.

Ideally,the VALID bit should be set when RTC time is set correctly.
However, according to the firmware team, the VALID flag can be
intentionally cleared at the firmware side by enabling the
force-time-valid-flag-false devicetree property which is a workaround
for fixing a time synchronization issue when handle it over from BIOS to
Windows OS.

In this case, the RTC time may have been set correctly, but the firmware
still reports it as invalid to force Windows to synchronize the time.
Therefore, a cleared VALID flag does not necessarily mean the RTC time
has never been set or that the returned time values are incorrect.

I'll update the comment for better clarification.

>> +
>> +static int rtc_qcom_gio_set_time(struct device *dev, struct rtc_time *tm)
>> +{
>> +	struct rtc_qcom_gio *rtc = dev_get_drvdata(dev);
>> +	struct tad_rt rt;
>> +	int ret;
>> +
>> +	/*
>> +	 * The firmware requires the whole TAD_RT block to be written in a
>> +	 * single transaction, so ms_tz/daylight (which this driver never
>> +	 * changes) have to be read back and carried through unmodified
>> +	 * rather than writing just the ymd/hms words we care about. This
>> +	 * leaves a small window where a concurrent firmware-side update to
>> +	 * ms_tz/daylight between the read and the write below is clobbered
>> +	 * with a stale value; accepted given the firmware doesn't support
>> +	 * partial-block writes.
>> +	 */
> 
> But if we are never using ms_tz and daylight, do we actually care about
> having them set correctly? Or rather, shouldn't we set them to know
> values so we know the time is UTC?
> 

That's a good point. The intention was to preserve the existing ms_tz
and daylight fields since the Linux RTC driver does not manage them, and
firmware requires the entire TAD_RT block to be written.

However, I agree that explicitly initializing these fields to known
values would be cleaner if zero represents UTC and no other firmware
consumers rely on them. I'll confirm the semantics with the firmware
team and update the implementation accordingly.

Thanks
Fenglin
