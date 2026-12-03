Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281509;
	b=CdEJ7nRcAKIUQOoGWcMsfmi5suraIN1fuMzQuBReaQzcTc9BZ4f7a8lckYAzVnoEHa4V
	 uchJxPXVJ7bahNo6pVINZT3WVOhoFp/HAVLTh9HkAdEMflrB5jX5NBOu8spOuBl5b4YsF
	 7SpZg/9OgeNbrJzzhQ7S/6M03eIrukUnsgI3fEMNfuURFwBTYGBGmOwtSDyfnBBpCqXg9
	 hSTAfmElaMsG0M3kJx6ogtkiL1KuJvAc3DjPBUQlAZXVug7qqB2goE7KtPV/PNhdlAWX/
	 In3fjkHvS2dsgjKvWl2RJ5aDEmb//7h1uBMK9AW9LD9+gS9brvL3F4QXzepPKTXrUGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RzUTCjOmoibohtT/iolb8P/eoCa1TlOQLOa7ENGJHPU=;
	b=kA2E9G4kRXo7HgKAJZ0riKEAdstXVCkXfkpeyJZx8C2jvhpw4I7AH2D+vkjHFQQltLSP
	 LfbG0Ii47h16y4OKMDUGQTniNG+yvKOtX1vAd4Ya/syitjHPwGS16ZDN+Y/0dhu/GmsSZ
	 H0+jmeKSNJiJ5+YL0WLk0EJjm49+8srBfZh7GrG7dCt8h/9YSMbxQuvWdMFqG3NGMalaJ
	 pzBfraofjKK1VZM73NSKt3Kdw9PsXfDZkiXk+eSiJM+XaukLt3Y9W8haoPpFcKlt1XhyE
	 Vfqa68qHJfNUO4gGIkWZBks8d/6ddKBXDsUVhJBTAjswA2btTn1gBQaHrZNHq3v/0jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YIZU6qi7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fsSfrHXV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E7B606A330
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 07:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E7B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YIZU6qi7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fsSfrHXV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36kaDC1388686
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 07:05:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RzUTCjOmoibohtT/iolb8P/eoCa1TlOQLOa7ENGJHPU=; b=YIZU6qi7UDER5LUM
	O1BJZBj1BqtHC2KxmAIwmNXeWrpRagseOSIJUsQ5b4kRIuHnqkT+844Hr8/jDm8s
	qGF4M4ZsixKw8wEDcoxWwbh2CH+NwlPHLwbTv3ZX3r2YVz4T317gsXKR1T3wDgNG
	fmNAVvAlPfVIvNgYa2JYAJiYJH9F5CzE5tWBSs7mmMOLj+Zvy01yd7xwd/0CCmV+
	ZyJpmYLzUsmZeK0UtaG3KI8CPdjZ4efwKMnmIKqiOnc9vTHRpGCowA/cOe+2CN2h
	ZjXLybLocRdh7n/zlXRU62/T8JtTrwXkSUAfCt+vUpXEF0P+Xvob07UxAlvM8MA/
	SWryZA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f2823t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 07:05:08 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fc6a0083so12061739a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 23:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281508; x=1796886308; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RzUTCjOmoibohtT/iolb8P/eoCa1TlOQLOa7ENGJHPU=;
        b=fsSfrHXVw2SNVzjy322XkL9FRcdrBRXTsHhOl+9LNs67VR70c2/rPQTUvN5EWX2C07
         fYKBIcypota1IE3SKglSmktJynuqLZrylTPCIhS4rdx1iVkBBdR3AxG7z1/cBGSKxS8q
         I1+i2A7iiFR5Qu8X7c0QBT2kP0sJYJktF//eEDszHuJlVIdmx66HmrTCIa3h1x6VcWqg
         W/Qhv1bI4ZAHbjUAuFPAqykYwLpl11GofaasZvDKlReBJZ8G4kEYmzHCsKJxosHAN9Tf
         wVnnrYDxLfw4135UeTrq2ELlwCAB/fYjfNc8LxC1jKA2zdWA898ZJ3OhPCsGfXyIFbLA
         55FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281508; x=1796886308;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RzUTCjOmoibohtT/iolb8P/eoCa1TlOQLOa7ENGJHPU=;
        b=amyx1OE+H7H1P42LNMVYKcTs2BI074+lLQN7XRPS0mbWLtmOsyDUH8b6Y0p5rDdD3H
         iTuNK48OfKgkSpQvHiNravNUps+khvMLMnkaIknL+Oof/bT7D1+cfxfkVQgH8O4D5vWz
         K7xgQxv76U8cinyqui49ZMqHKXnPx6haJ6h1hGwXMnanz+U91AgUubj1LEwpXY80pg7B
         iqbeB/zRn0wJkYw3y9os8lLpHO3ySXAzmeJagLFgGL7s18lhMII7zAZgnTN8PSy8R26l
         kouZUU5aS/fJZV8AupNMjD0AYuLpN11qs+xNl5xo6d+bhP8lSB2lmvYzktinU7378Pkm
         NHUQ==
X-Forwarded-Encrypted: i=1; AL+hErEbQXJRkUGokJRN8gta8g9gvoh5hrR9BHl7lW/FsBk3lE6RZrBz+Unz+WKZDXroDId5or+XxAaOMDKwwyzb@vger.kernel.org
X-Gm-Message-State: APuU4Z93ZmjGzOg7O5euwoQIDHYjkda2FT1gJHBMelKE/aVBI3QIDRK/
	jwIACPb5+OvB4q0Wj8pRBYKMc2uyTafYzz/x2etdZEBFF2tRCVYfIZwCd7mioTPCQClf8g1w5fe
	UtVHIc2ytx6JuDYjvIc4MNRm51tlah088C6kz3YZ3uq+c6wNBb9esRhbUlFWyVLNBvB23
X-Gm-Gg: AZFdTZcvEg/+JemtcB01js+hHpINbMu6U9NByBnClR8r8GPZxqfYl1XDraaqUyQc7nR
	X55LrZwnw5hRkRmJNY/pQFWA8eFviuSTD2sDA6yeC2OyWo/eaXPV2Cs8RvHupLmTFMF7+apcUr6
	j42Q7qQF06P6VzVsTiGdz68rBichNJeEOZsioJgUFvuL9QHbiY0fgEpj6sxmMygXEGntv37U/cL
	b4341+bDBlrJGg2bo/SggeQDtsuZaBq65nhGn0l4MQGtooZfLniOFLf2RDh+gEwhh/vH9EEZISV
	fkz2isLpBmcq9jTKPAh8CB0tEY71lfJEPN5rof/g4F3OwqhSbTaPoESpmAy0gfYd8lVQGTcF1uy
	I431PvMJLaHxtzb+FSnA1PoCUHzkKNHu9IL5iUYfjIzd5pcxPsXrPC9KXc42Vp4N9ddIUmIv4t5
	qu6Q==
X-Received: by 2002:a17:90b:4a06:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b41caec8a1mr41642609a91.40.1796281507645;
        Wed, 02 Dec 2026 23:05:07 -0800 (PST)
X-Received: by 2002:a17:90b:4a06:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b41caec8a1mr41642583a91.40.1796281507151;
        Wed, 02 Dec 2026 23:05:07 -0800 (PST)
Received: from [172.20.10.2] ([223.188.104.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm2871837a91.7.2026.12.02.23.05.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:05:06 -0800 (PST)
Message-ID: <25b74357-ddab-47bd-9d8b-60fcc2059ce0@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:35:02 +0530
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
Subject: Re: [PATCH v5 03/11] usb: dwc3: qcom: Keep wakeup IRQ enable/disable
 balanced on failed resume
To: Peter Chen <peter.chen@oss.qualcomm.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com
References: <20261123104727.1539149-1-faisal.hassan@oss.qualcomm.com>
 <20261123104727.1539149-4-faisal.hassan@oss.qualcomm.com>
 <awfv5SLoUnYlJUWi@hu-petche-lv.qualcomm.com>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <awfv5SLoUnYlJUWi@hu-petche-lv.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX2qkSoEyJdNp1
 sbpKMvJFsad/k9FteypEvE7zcfVhTTZANRIxnsvs2S46MkwTMADYYP02WYCQYp07EsQMGEfSszX
 lfYu1gvVhguRFh82qk0CGa+5qCi5b6aTgBJ10zm5VIb8KTg53L95F5VOVjL+uv0O1pxQNuLcP1l
 4xAM6TGFjFsfYGLAVyMgmWsyEK8zUle7TYDOlgPFPiqAa32Y8bGgLXTpsoZZtdjEdwnUHJ1O3kJ
 IJ4u0qvJC3PBoHE3KRwBcxgm5WzQiv+lNawAwHzXPg2nrh8a2DF6WKEZGA31478hzwT1X+bFpDM
 NgTTX2BPO8rJQcXaCinT8emsQJkMg3d49gOAFGXkbAEP/PJPXzMdyFGwRCOuWRN+N9KGE+5bj5q
 vJ6ZayNANMLJgJEwJ3RhCXgboLi5an88eMmL0tV/4Gq4Ycnuf+cX1iCqkHbOdPRLtqEeL4fzEkY
 Ro8dg+89G4eo+XC1tLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfX07o9CmyLQ8ga
 R1i8e4oMJ2bXB/35k1xV7ozYh/P1DDdb8keQvS5tu1lv+uJL7eUx7DWr64fqzkJlmKwglVJw3/N
 Qq1Zx9YctU+VagR4Hn8Os28pLc9pPW0=
X-Proofpoint-ORIG-GUID: UGwDBzbcS85iSj0DcMLAIKkbr4DyjGkb
X-Proofpoint-GUID: UGwDBzbcS85iSj0DcMLAIKkbr4DyjGkb
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b1114a4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=P9BdI5F+mvP9aojgogbvCw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=WCsEc79AI33hBFpqUJsA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030027

On 26-11-2026 02:07 pm, Peter Chen wrote:
> On 26-11-23 16:17:18, Faisal Hassan wrote:
>> dwc3_qcom_resume() disables the wakeup interrupts before enabling the
>> clocks. If clk_bulk_prepare_enable() fails, it returns with them
>> disabled. The next suspend returns early
> 
> Have you run out this sequence at hardware? I find the dwc3 core suspend
> (dwc3_pm_suspend) has not guarded for is_suspended, it should run into
> some problems, eg visiting register with clocks off, etc. It is predate
> issue, not related to your patch.
> 

Hi Peter,

Thanks for the review. No, I haven't seen this fail on hardware. I 
spotted it while reading dwc3_qcom_resume(): if the clock enable fails 
after the wakeup interrupts are disabled, they stay disabled, and the 
next suspend returns early on is_suspended without arming them again.

The missing is_suspended guard in dwc3_pm_suspend() predates this patch, 
so I'd rather keep it out of this series.

Thanks,
Faisal

>> on is_suspended without
>> re-enabling them, and the next resume disables them again, so every
>> failed resume leaves the disable depth one level deeper and host-mode
>> wakeup is lost for good.
>>
>> Re-enabling them on the error path is not safe either: the
>> level-triggered ss_phy interrupt can stay asserted, and the handler
>> can't make progress while the controller is not resumed, so it would
>> fire continuously.
>>
>> Track whether the wakeup interrupts are armed and make enabling and
>> disabling them idempotent. A failed resume now leaves them disarmed and
>> balanced, and the next suspend arms them again.
>>
>> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> 
> Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
> 
> Peter
>> ---
>>   drivers/usb/dwc3/dwc3-qcom.c | 16 ++++++++++++++++
>>   1 file changed, 16 insertions(+)
>>
>> diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
>> index 18db19cf2065..e7fadad9a4e1 100644
>> --- a/drivers/usb/dwc3/dwc3-qcom.c
>> +++ b/drivers/usb/dwc3/dwc3-qcom.c
>> @@ -81,6 +81,7 @@ struct dwc3_qcom {
>>   	enum usb_dr_mode	mode;
>>   	bool			is_suspended;
>>   	bool			pm_suspended;
>> +	bool			wakeup_irqs_armed;
>>   	struct icc_path		*icc_path_ddr;
>>   	struct icc_path		*icc_path_apps;
>>   
>> @@ -323,16 +324,26 @@ static void dwc3_qcom_disable_interrupts(struct dwc3_qcom *qcom)
>>   {
>>   	int i;
>>   
>> +	if (!qcom->wakeup_irqs_armed)
>> +		return;
>> +
>>   	for (i = 0; i < qcom->num_ports; i++)
>>   		dwc3_qcom_disable_port_interrupts(&qcom->ports[i]);
>> +
>> +	qcom->wakeup_irqs_armed = false;
>>   }
>>   
>>   static void dwc3_qcom_enable_interrupts(struct dwc3_qcom *qcom)
>>   {
>>   	int i;
>>   
>> +	if (qcom->wakeup_irqs_armed)
>> +		return;
>> +
>>   	for (i = 0; i < qcom->num_ports; i++)
>>   		dwc3_qcom_enable_port_interrupts(&qcom->ports[i]);
>> +
>> +	qcom->wakeup_irqs_armed = true;
>>   }
>>   
>>   /*
>> @@ -396,6 +407,11 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
>>   	if (!qcom->is_suspended)
>>   		return 0;
>>   
>> +	/*
>> +	 * If a later step fails, the wakeup interrupts stay disarmed, as a
>> +	 * level-triggered wakeup line could otherwise keep firing while the
>> +	 * controller can't be resumed.
>> +	 */
>>   	if (dwc3_qcom_is_host(qcom) && wakeup)
>>   		dwc3_qcom_disable_interrupts(qcom);
>>   
>> -- 
>> 2.34.1
>>
> 

