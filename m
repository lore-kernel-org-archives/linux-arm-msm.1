Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583599;
	b=Vm6tDiYuTvL3v1ms+JvWgPg0mtYkwKsQVTWzrTMRDdhu1TfIEKm1vKaWwbI+gqFgN9nQ
	 yd3SHHywBT42DrtmxwUheZWVnqQTnrnr7H7nK/EF2YdDhOhKrART7pw2XaZKBqRijrhZP
	 BPgy+a5vFhi8Gm7GqTI6c4HkRgRFvX2ura3CYbKu6jpxnMjFKW78lvQ+h1mfjW8arl9sR
	 SFLu7ThvElGV03nl+flRrT2hO2mW860MjTEJNssqV8uOenwfLUfj7hqvDYdajFUjaTeWb
	 qA8CJ6O5p4ZPe0Sbqm9cR7qqPEt3q+tqi2hlpdrugecjQ10gLDCNB2MKGPEGVO4zkgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583599;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=;
	b=ij9/IR6jAtRlFnVpFJcjOF7IfwTcNmeiLQrldZPJbq/kC+lTwTSAe8F0rxUJkaFevUAo
	 khimQCpI5KUFHCMGDUb3df0HupwhcQ133C/oD6RUs9Xdn3Tpe7+iQdcBriejm5jYNoAcX
	 CPgECEQ9YIN9umVQ7QjjAAAHgc4wJZCgzFPcNURGw/H07oG7lJ/siUQx8KH1TDBeQq5vx
	 to92QTP0XS8+AFFNjw4Ee1ekq7+4VFQBHJLWlCmvWw8KEVuYAZ5TRKHcHj0DXWB+89meJ
	 44l7f0HaQ5N7qz0LvLHhvTiKx2rsVfmu126pq02l4+8kTkM0BALlBBn99OipKoP8d8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ozBRqkWe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ccK7ytuA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2E1606A68B
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2E1606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ozBRqkWe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ccK7ytuA
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrUZ1844128
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:46:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=; b=ozBRqkWeEnMHwsA1
	0aGQ6yxzX2lqgL7c8TEnlqVw1v9cAS8KS2eGZ5nd8+4MEofnmQBxzCLp7Z0VpReP
	iYtmxG7gbu4z9bqZKXdAQJz8iJ44ZlONJpSx3TPiVQTQQgPLl/TN1E1e0m2svdVz
	kWp8OXmFlF4yACgVT5mmxC76M2GtN3mc7BOty8me6hZy39brCvXqnuss0adNSxCm
	W3YzrRvkUbSXq9k21Yw6nxIrivaKrL/+2Oj8KrN0JtvmwH+BvL1FYhyFegtu0WYe
	2FFMYmnfPQ64qRPZD3OXt/55t8gvnIIPgzCOFDvs3qSRpbzbnMmJT7Ivz8wypY0e
	nNfrRg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0ke9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:46:37 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so3537621cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583597; x=1798188397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=;
        b=ccK7ytuAg/n7U31Vooth7Hru4bCIrGNKzgJ59pfyU5vXXmGoVA0cZMX2Krt7q2NZkW
         UlCLjx3vP0NzONk5rTh3af3KXqEEwqUSgTorlUEpT2cMdECoHEyXph7SaishkjXeVpw0
         deWooij3niym6mHZ0x9f6p0hVPnylmIP8pe5PWcR4/fpB9bZVmrRm++VcsH53fPu+iSP
         22s/pfZ0GdRDbZan/KMo2l9BiTPJ3E7n32UYSFopvlCcAWOL2iW7N8eFKCFOvC6scxm/
         YeLVqrydzWKgjnX6vZZc8jhzM2MVq/WAGAGAtZlv+9q0GHIkc/2OCaxJmf3Cy1T89EGn
         HrEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583597; x=1798188397;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=meQYduZZjCe7wEQIwPsGUjttUIEV2s0/fpgkGbw0M/o=;
        b=gQzO77l8nAHycGWn8cmnxL0zAY1tmaQkhF3aw40k7W175tdGzFGCbDQH++q1nPy00S
         yg/Q+b6jfom0n7bShp0dIRvuNd4PfI4mDkAwujBFZ1Bid1Xn4DeVxzzaWxKc/JrCHTZ1
         +qWDe1aCCpGGK0DCP3yz6kKfOw0KPmt7cOau8L7w9/6otAA2Hn8lpKLUhkQnlmAmTcAT
         DqXMVm+MROCHOR3hOaNPJRN/OYOkC1zAJd/SjEXxfq3pxd3pCuBgxB5CZbvYXuvphsHi
         owRhdQRU9HYD8Mg62EcTC8tTpjS3Jqp8lS1T/RewQTfRNLvyc0+FEjQRu+67h8OuTqKL
         9SmA==
X-Gm-Message-State: AB4q+uGJOq1ItdkkrpqqEx5vJisZE7tSl6SMJkBXK5AME5EpRaKgJwBw
	fPjZ9ZrVkP1WJtlAOUsaTFgdlv5odK02TP2veQCAEDUMRSQv5VzMIhRN1YibcU0GxzVDFgfcOVu
	qUSksvixNGdM47GOkObonxfgQ63B5yjkTQKdfW1nD6/SyM6BolT0oblfBn0OkisktP4Et
X-Gm-Gg: AZFdTZe5tNIVPD0rHSfqEWYhErA+nK6mwdbyk2Rk1GR9TrBJkg4wC8Ayk1fGOYp26El
	WrAeV4Xezt563kC8oWNtaSqVz1m5m6vWuWZ1X1tGjXpSbeQq0uKQvFQgC2Za06SLrybhKMRjRIv
	6pw0y9al3AnkxkB3+ZtjX9Qsl36SAkYDXZvp+fvN6mDijs/RF4H1KouawelQ0tO1xIIse2WpRrA
	0IDLvGqbYun4klgG+wGN0fJ9t53bdp17LowrXuOim8RSEBFmUWYHqViu1W2w4Vz7vaoNRfWmFwV
	tEOFNSXhLTMn58AiifELFkbU1xMG9uVGL0SqER5ncINALeLvn7AL1zpIELjN3FTbf9winq3WEP5
	BdL/2h1btWlUdFWzM7mfWo4Po2i+mhgaTRd2K2yQjrfMyRxTvRh/mz0fX1rXgaAvuhjnVV9L23D
	4uBljdIQ==
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr73150431cf.1.1797583596939;
        Fri, 18 Dec 2026 00:46:36 -0800 (PST)
X-Received: by 2002:a05:622a:ea0a:10b0:55d:3123:cc62 with SMTP id d75a77b69052e-5605085ff11mr73150071cf.1.1797583596417;
        Fri, 18 Dec 2026 00:46:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56c1cf8386sm34362166b.60.2026.12.18.00.46.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 00:46:35 -0800 (PST)
Message-ID: <8a66536f-a74f-44aa-8bfd-8016cda9c403@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:46:32 +0100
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
Subject: Re: [PATCH v3 1/4] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
 <20a95d24-d112-44bf-ac99-59d0eeb371b2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20a95d24-d112-44bf-ac99-59d0eeb371b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: fbNOuVnRjcZJgYc4PA9MoeUHewoixCnX
X-Proofpoint-ORIG-GUID: fbNOuVnRjcZJgYc4PA9MoeUHewoixCnX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfXxvBuCuMRyx7W
 BNbECiRF7sKp5mwKuVr5EB4jxSlCfxuEe0mbe1SSHBUGaAQU03R6VDcE9BKePLyw/6sN7y7Xm6F
 x07gdni+w/IdS1AMGmcnmMTVj6NaXm+owvKzUgjIqF5fwqe2mrjno+JSig+D6DjCyaXN63ukcLM
 iOPSkNFniNGjyykKLq7Ipg11fsMwNlhXWDCWgxx2YCtoHMroaBbvSs3Pq91ExlSNynrzTDv8VJr
 R+bMzQmyD8JAjp28B28sObI8dLATTUaNEpR8oHaLiLOZjL2o6VZtQf7BFhr++oRVwUa6YvqP3jg
 JOueWIodErqaWtzHQJGK2rGW7waIQnZeQ1fv6bftM2+6NTcM4ATr1DLyz2hhH37D8WwNoNjMr93
 ydlOa6fNhHkDdeSV4paghPOXCyxwwK0c267L1tJk72+8ROu3d2jdyLE7x1DtkI2LiAzL2/1cFRW
 I8T1Zoyd40wM9le1g8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfXyrm0WBdhg0+o
 jvNoB08Bmx9TU1UV9M9RLo88nYZPcIkgBd1I740B/XFtFWSVJZOKKjuXGWBQ6gsKi1nrcjRR+Q6
 9OR51c4gcIa5sIqV9d/b6psxfv+7bsc=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b24f2ed cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=hmnSizhBLX7zFj-9Xz4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180034

On 12/18/26 5:59 AM, Praveen Talari wrote:
> Hi Dmitry,
> 
> On 17-12-2026 23:00, Dmitry Baryshkov wrote:
>> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
>>
>>    Bluetooth: hci0: command 0xfc00 tx timeout
>>    Bluetooth: hci0: Reading QCA version information failed (-110)
>>
>> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
>>
>> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
>> considers the default state to be selected. Selecting it again on runtime
>> resume is a no-op, so the UART doesn't receive anything until the port
>> goes through a runtime suspend.
>>
>> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
>> platform") depended on uart_add_one_port() suspending the port before
>> registering the serdev device. This is no longer the case, as probe now
>> holds a runtime PM reference across that call.
>>
>> Select the sleep state, which has RX muxed to GPIO, before requesting the
>> IRQ. The following runtime resume then switches the pins to the default
>> state.
>>
>> Without a sleep state this would silently change nothing, so don't use the
>> wakeup IRQ on such platforms, warning about it instead.
>>
>> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>> ---
>>   drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
>>   1 file changed, 13 insertions(+)
>>
>> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
>> index 123d1395c7ce..6b476b0471e3 100644
>> --- a/drivers/tty/serial/qcom_geni_serial.c
>> +++ b/drivers/tty/serial/qcom_geni_serial.c
>> @@ -20,6 +20,7 @@
>>   #include <linux/module.h>
>>   #include <linux/of.h>
>>   #include <linux/panic_notifier.h>
>> +#include <linux/pinctrl/consumer.h>
>>   #include <linux/pm_opp.h>
>>   #include <linux/platform_device.h>
>>   #include <linux/pm_runtime.h>
>> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
>>       if (ret)
>>           goto error;
>>   +    if (port->wakeup_irq > 0 &&
>> +        of_property_match_string(pdev->dev.of_node, "pinctrl-names",
>> +                     PINCTRL_STATE_SLEEP) < 0) {
>> +        dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
> Even if pinctrl is not configured (is managed by firmware), the device can still
> register its IRQ as a wakeup source. Therefore, wakeup IRQ registration should not
> depend on the availability of a pinctrl sleep state.
> 
> I suggest checking for PINCTRL_STATE_SLEEP before calling pinctrl_pm_select_sleep_state().
> 
> if (of_property_match_string(pdev->dev.of_node,
>                              "pinctrl-names", PINCTRL_STATE_SLEEP) >= 0) {
>     ret = pinctrl_pm_select_sleep_state(&pdev->dev);
>     if (ret)
>         goto error;
> }

select_sleep_state() is inert when there's no pinctrl-N/names

Where this would fail is on platforms where a "default" state is
defined, but "sleep" isn't

Konrad
