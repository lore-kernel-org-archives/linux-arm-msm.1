Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882399;
	b=ehsB5T0RkQ/xntGwuCr6Y5Jo1G0VIMl8eC1okIsi9Ky0bjUUhuTAd6PwxsAqxOo6vSdI
	 y/fW3t9FPv8pRaPvWi+zX+UbB0xVDqWNOFkI42wOfdYCreCaROPCl0qmMQifaO4ttKDEp
	 uluWkdDxeGTS5Q/6JinQ8WsDppy3yJP6jFl9OJHDMmURv8ygrb9r9dgMCiLvMQsSJkdCF
	 yDhfZsz1oe8aI8yYvM4aCOUDUwEr2oLTgiMkS6J7x5MyY+eUCa5z+99ohODYJmMpicS97
	 wYvy335IKZLF0oU5hTZYFUF4EM80vw0FFfYICBrwYTLK+XbDomXWwppWsI7imip+X9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kfm8V7go3zXXfy7rlY1LLr+/QEhBrPq2+ZMQesDNcIA=;
	b=ci0SlPIJ5WdvJ6jBctjE3ihnDAnFPLd93Gx2lyNLBFVDdc+/dXy4VRYTUYb+TrpsLNzy
	 nSiZTYZSSbjsE5CSeaI/uVQvu8Q4LBGC0UXNX0ta+kpWfDn5zhEcISAr6aWXjbOp++i2W
	 bk02eeeV1/OxfzBnTDaR6VvPcNUXqqea9BwEpM0h096IkHDjsOXHr2Vstbe+UVscOOiea
	 YABzCvMz3XiNxWr2oTbWqy7yO40ubSQWdnN1PGCwIaVnWMmKD1EgwEU9NMsSkqi9kAwGj
	 JNF511nsMfXADfabIL7gy8WeyonLl26cbaAQTYhy22skQ0qOTzctkkhf4gvLh7cNEkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="KBwo/NMW";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IyeDoyXv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E8A606A32F
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E8A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBwo/NMW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IyeDoyXv
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA5FimJ2095876
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:59:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kfm8V7go3zXXfy7rlY1LLr+/QEhBrPq2+ZMQesDNcIA=; b=KBwo/NMWy1pnQ1fY
	Ofvf5qwwYWgl6KaV2Tj00MISMepE61xZIFRrxHf0GaJU6nQg2Jg68wjP3C8aYFEx
	aXhVseGmjnJgmxy3UPXsO/s4ukJMZbr14p2/wPR1Hl7l1B6UjDkJXfYlPYUljNin
	ZzAQpI27i6tSxZtL/Abp2YMcdNF78yuJmCDJAOOLtRgbmyeKg9ldP7HArIVzZs/b
	7uoUUoemQLac4mSWG1RYIrcHGUSjB/G1xRGUBF0ZxjLq60AiNdtrb7B4nMmssvn0
	edSkX8gMuyuXn9dSOEUYGYN7sqGgHyyUHwYkt8RrZ82ZyI9WKhwJDggxEqXRMHi1
	ubOD2g==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mukd7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:59:58 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso349905a12.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 21:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796882397; x=1797487197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfm8V7go3zXXfy7rlY1LLr+/QEhBrPq2+ZMQesDNcIA=;
        b=IyeDoyXvUPTd25jpqTTfYTkXZa0ECHHN+/Z4G6+a6WZowH8x0HMYqrPQ5/vw90yClG
         uOcfgPCfRPoFy+6RRTAzgYMDyf1Riyyb+MqUR2TZXe2IPMFfoV9FhACg9W1a1kbzVP7s
         sTUhiHrUJ2lDAHmtrIimHN8OPt61/lS7JiZyqlkbeNWrzEs2WWnnfmanY0/uI6VXdZQR
         FW3ZLRD33nVIkNaBszVLPFA5V31lYW4b/RXa7woDrpSBsjlTTtzc3RdahEKRROjlS6Zl
         Cx2i8UEdczkgjvcmQQnlc1AteE9i7p30ix4kiSeCJfg6U3Bw0VnM02OGB/dSYWDMtp38
         6tCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882397; x=1797487197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfm8V7go3zXXfy7rlY1LLr+/QEhBrPq2+ZMQesDNcIA=;
        b=mjuuvZ7umEdkNJ4hFsmKYf3GYA+R5YrLYomCG+zKXFhEjziDVCJ00nXzgJCkyfOWSZ
         +L+a/MgI+p3rNFe+2fp8ogTo9ibTi/wcrtAPEhNV4RW3Z3D+AEYUiF/LwQn90QNlSOqa
         95U153bZd6xHUNf7LDMvjRwh5ccSHRu5bv0/H3Uzjb7rkTPRrVr43ruswE1Z0lq6sEcN
         Ltg7o6f/3Wlko4hxB27amdWOhC7Z0l/e7+4zb9Iag/2OSPXKqBH91Im7n4+figeMD9Qh
         QOmihMx/GnQWZY+0hQ7fUJHBKaqQxIgQmIFhmpjUy1HkrRbRPEJzyhCztn93pd6tLF8Y
         Yd+g==
X-Gm-Message-State: APuU4Z9mSl9SFcgG10J76RPuEfREUrD14umNI95JI9FGrUDXrNO3Pl5e
	eNtDLcKwWSxD9Gol0L+VYio/WHsaOMX8DGHKMMrL5HZNYnyoUFNrjQLdApqIwqhNWp9Dom3YIyK
	S0PWC6tMLlmGCJDEXso+T/5TNM2Cc0TbgzFhHu+RMW53H2CK2aGUt0Fuux0QREdkDReEa
X-Gm-Gg: AZFdTZdIRrMWicm+2tf2dOwvtV7zYS4iNQvO4m8lGr6yMwSm2qLtZgEO2e+BT8zUDq2
	x+uimMjkE2cwmbXr6kIStQLowh3s8d4FTOTwtFs4t4S/wWHaeayphxMM5eJNvkLVTYzcSQlohae
	QO6zjP5y1slyEcmDzfCyxG4wEy55OXSjMYV2uB2eSkdhDoRM+uFzFzOYtZz5K79f6uQ09vL3dwa
	OAeONjByEuu4+cp4XQy1Jyn1dMPN31LKhF8rQgPgorxDRHU6XEVG36AfQqXiqCSP14IYXT+W2bO
	MdoUEvEdD5ILymgKuNjV0dq41hhG5bAiI6COvo9nXl+0c0d3BX6Zr2Kxvkqvj2Uuplhs9t8y0gi
	5Ax7X9l9XuwqnJYCz6XFSHTfLz57Q0YustRTeSea20riPsDasIwELn6sRBJwmhi+S0wyXIkcG81
	HB
X-Received: by 2002:a05:6a21:468a:b0:3e1:282b:b69 with SMTP id adf61e73a8af0-41c5abff982mr5399666637.28.1796882397529;
        Wed, 09 Dec 2026 21:59:57 -0800 (PST)
X-Received: by 2002:a05:6a21:468a:b0:3e1:282b:b69 with SMTP id adf61e73a8af0-41c5abff982mr5399641637.28.1796882397017;
        Wed, 09 Dec 2026 21:59:57 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473f884sm2729362a12.20.2026.12.09.21.59.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:59:56 -0800 (PST)
Message-ID: <13ae34fc-b2a2-4c07-98d3-7392ad2abc76@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:59:49 +0800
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
Subject: Re: [PATCH v3 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT
 leak
To: Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-0-f911edd40a31@oss.qualcomm.com>
 <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-1-f911edd40a31@oss.qualcomm.com>
 <179568565555.32537.11528409319338694015@kernel.org>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <179568565555.32537.11528409319338694015@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b1a3fde cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=DytH9zaBnaumnARBFrQA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: vdeT3vxSGMAFlh6ZY_eQRiqY1tZKBKpS
X-Proofpoint-ORIG-GUID: vdeT3vxSGMAFlh6ZY_eQRiqY1tZKBKpS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfX2uCI6vs2h3aM
 2ZuznjQP3c16OO1i99vIqYA/RKi/QTfFSo4vNPWJofkHVF8hzVrSFz7haW5Vvf+GYg0NabICg0s
 5Paqg4Fh3LyySeFGmwcPGoviFXhH3vI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMyBTYWx0ZWRfX0zRRWRY7+9Q6
 42pxVxB9Dr3BUZyAhciiH9v3gjSmuI13qN80eBtgnvA5rjkjkxypAXd2ZKqL21kqB5wleS3Q/ow
 m3kUdCeOAmtm5wc7T24uyb4U5+yQNSdVFo1tE5EwvPv0oBlhs6AB7hj3tkOd65oJ2f6V9ZkDAQ9
 OOToXxy2CyPkJCtRBk64njvHIA8u8dRUebgkKAYTXktvKDUZExWrDQlbDUBjH6ZBe708tVcvFS4
 p4l/qVQqqzHWpE7wVJCClpFiqX5WJXAgOfQi9b0Hi1DQNss2ZDqoFfYlbpzq+Y2fy7714cMFk1K
 fqCprsHqRE1tlzc+dvklQNG/oJSCeWyLkOsRMq/bQfeQ9cUHBC80FGJNPg4VHLV6MMNWQsnNv90
 3uaY4mS18KF1A/q/gFnBAHLKDC7C+E3pBZjaMTdc9VrgkOtCSpxV7uwKCn22UVvS8VZ7Zvpic25
 aqN8kQOfRGbEEsPZQJw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100023



On 12/1/2026 10:23 PM, Lee Jones wrote:
> On Sun, 22 Nov 2026, Fenglin Wu wrote:
> 
>> The LUT resource cleanup path currently treats identical high and
>> low indices as an unallocated range and skips clearing the bitmap
>> allocation. However, with a 2-step palindrome pattern, the high
>> and low indices are identical, which can leak the LUT resource
>> because the bitmap allocation remains uncleared.
>>
>> Resolve this by tracking whether each channel uses a LUT separately
>> from the index range. Mark every channel using the shared allocation,
>> release the bitmap allocation once through the first channel, and clear
>> the LUT state for all channels during cleanup.
>>
>> Also, avoid ping-pong compression for two-step patterns to prevent
>> programming an unsafe single-entry LUT range.
>>
>> Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
>> Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
>> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
>> ---
>>  drivers/leds/rgb/leds-qcom-lpg.c | 30 +++++++++++++++++++-----------
>>  1 file changed, 19 insertions(+), 11 deletions(-)
>>
>> diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
>> index 24ffe079f221..5a63f3bc5dcf 100644
>> --- a/drivers/leds/rgb/leds-qcom-lpg.c
>> +++ b/drivers/leds/rgb/leds-qcom-lpg.c
>> @@ -111,6 +111,7 @@ struct lpg_data;
>>   * @ramp_hi_pause_ms: pause (in milliseconds) after iterating over pattern
>>   * @pattern_lo_idx: start index of associated pattern
>>   * @pattern_hi_idx: last index of associated pattern
>> + * @has_lut: channel uses the associated LUT allocation
>>   */
>>  struct lpg_channel {
>>  	struct lpg *lpg;
>> @@ -147,6 +148,7 @@ struct lpg_channel {
>>
>>  	unsigned int pattern_lo_idx;
>>  	unsigned int pattern_hi_idx;
>> +	bool has_lut;
>>  };
>>
>>  /**
>> @@ -393,15 +395,19 @@ static int lpg_lut_store(struct lpg *lpg, struct led_pattern *pattern,
>>  	return 0;
>>  }
>>
>> -static void lpg_lut_free(struct lpg *lpg, unsigned int lo_idx, unsigned int hi_idx)
>> +static void lpg_lut_free(struct lpg_channel *chan)
>>  {
>> +	struct lpg *lpg = chan->lpg;
>>  	int len;
>>
>> -	len = hi_idx - lo_idx + 1;
>> -	if (len == 1)
>> -		return;
>> +	if (chan->has_lut) {
>> +		len = chan->pattern_hi_idx - chan->pattern_lo_idx + 1;
>> +		bitmap_clear(lpg->lut_bitmap, chan->pattern_lo_idx, len);
>> +	}
>>
>> -	bitmap_clear(lpg->lut_bitmap, lo_idx, len);
>> +	chan->pattern_lo_idx = 0;
>> +	chan->pattern_hi_idx = 0;
>> +	chan->has_lut = false;
>>  }
>>
>>  static int lpg_lut_sync(struct lpg *lpg, unsigned int mask)
>> @@ -624,7 +630,7 @@ static void lpg_sdam_apply_lut_control(struct lpg_channel *chan)
>>  	unsigned int hi_pause, lo_pause;
>>  	struct lpg *lpg = chan->lpg;
>>
>> -	if (!chan->ramp_enabled || chan->pattern_lo_idx == chan->pattern_hi_idx)
>> +	if (!chan->ramp_enabled || !chan->has_lut)
>>  		return;
>>
>>  	hi_pause = DIV_ROUND_UP(chan->ramp_hi_pause_ms, chan->ramp_tick_ms);
>> @@ -668,7 +674,7 @@ static void lpg_apply_lut_control(struct lpg_channel *chan)
>>  	unsigned int hi_idx = chan->pattern_hi_idx;
>>  	u16 step = chan->ramp_tick_ms;
>>
>> -	if (!chan->ramp_enabled || chan->pattern_lo_idx == chan->pattern_hi_idx)
>> +	if (!chan->ramp_enabled || !chan->has_lut)
>>  		return;
>>
>>  	hi_pause = DIV_ROUND_UP(chan->ramp_hi_pause_ms, step);
>> @@ -709,7 +715,7 @@ static void lpg_apply_control(struct lpg_channel *chan)
>>  	if (chan->enabled)
>>  		ctrl |= LPG_ENABLE_CONTROL_OUTPUT;
>>
>> -	if (chan->pattern_lo_idx != chan->pattern_hi_idx)
>> +	if (chan->has_lut)
>>  		ctrl |= LPG_ENABLE_CONTROL_RAMP_GEN;
>>  	else
>>  		ctrl |= LPG_ENABLE_CONTROL_SRC_PWM;
>> @@ -818,7 +824,7 @@ static void lpg_brightness_set(struct lpg_led *led, struct led_classdev *cdev,
>>  		if (brightness == LED_OFF) {
>>  			chan->enabled = false;
>>  			chan->ramp_enabled = false;
>> -		} else if (chan->pattern_lo_idx != chan->pattern_hi_idx) {
>> +		} else if (chan->has_lut) {
>>  			lpg_calc_freq(chan, NSEC_PER_MSEC);
>>  			lpg_sdam_configure_triggers(chan, 1);
>>
>> @@ -1043,7 +1049,7 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
>>  	 */
>>
>>  	/* Detect palindromes and use "ping pong" to reduce LUT usage */
>> -	if (lpg->lut_base) {
>> +	if (lpg->lut_base && len > 2) {
> 
> A concern from AI:
> 
> Wait, if we are only detecting palindromes when 'len > 2', then 'ping_pong'
> remains initialized to 'true' for 2-step patterns when 'lpg->lut_base' is set,
> which still compresses 'actual_len' to 1 right below.  Also, once 2-step
> patterns are never compressed to a single LUT entry, is it ever possible for a
> valid pattern to have 'pattern_lo_idx == pattern_hi_idx', or is the whole
> 'has_lut' addition in this patch unnecessary?
> 

I see. It seems like the only fix needed here is adding the "len > 2"
check when detecting palindromes.

The change aims to fix the issue where a 2-step palindrome pattern would
be compressed to "len" to 1, causing "pattern_hi_idx" to equal
"pattern_lo_idx" and resulting in LUT leakage. However, the code snippet
and comment (pasted below) indicate that compressing a pattern to "len"
1 shouldn't be allowed.

        /*
         * Specifying a pattern of length 1 causes the hardware to iterate
         * through the entire LUT, so prohibit this.
         */
        if (len < 2)
                return -EINVAL;

I will drop the change but just add a minor fix to add this "len > 2" here.

>>  		for (i = 0; i < len / 2; i++) {
>>  			brightness_a = pattern[i].brightness;
>>  			brightness_b = pattern[len - i - 1].brightness;
>> @@ -1118,6 +1124,7 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
>>
>>  		chan->pattern_lo_idx = lo_idx;
>>  		chan->pattern_hi_idx = hi_idx;
>> +		chan->has_lut = true;
>>  	}
>>
>>  out_unlock:
>> @@ -1176,7 +1183,7 @@ static int lpg_pattern_clear(struct lpg_led *led)
>>  	mutex_lock(&lpg->lock);
>>
>>  	chan = led->channels[0];
>> -	lpg_lut_free(lpg, chan->pattern_lo_idx, chan->pattern_hi_idx);
>> +	lpg_lut_free(chan);
>>
>>  	for (i = 0; i < led->num_channels; i++) {
>>  		chan = led->channels[i];
>> @@ -1184,6 +1191,7 @@ static int lpg_pattern_clear(struct lpg_led *led)
>>  		lpg_clear_pbs_trigger(chan->lpg, chan->lut_mask);
>>  		chan->pattern_lo_idx = 0;
>>  		chan->pattern_hi_idx = 0;
>> +		chan->has_lut = false;
>>  	}
>>
>>  	mutex_unlock(&lpg->lock);
>>
>> -- 
>> 2.43.0
>>
>>
> 

